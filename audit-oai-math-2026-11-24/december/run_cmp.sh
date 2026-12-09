#!/bin/bash
# run_cmp.sh MODE LABEL CONFIG PROJECT NANODA_BIN NANODA_TAG [OUTER_LIMIT_S]
# Runs ON a fleet2 box (called by box_main.sh). One Comparator run, recorded for publication.
#   MODE published : as fleet/box_job.sh's "published" pass: the config as given (enable_nanoda as in the file),
#                    `/usr/bin/time -v [timeout OUTER] lake env comparator CONFIG`, stdout block-buffered as in November.
#   MODE nanoda    : as fleet/bigstack.sh: config with `jq '.enable_nanoda = true'`, oom_score_adj 1000,
#                    `ulimit -s unlimited`, `lake env stdbuf -oL comparator`, and the comparator is stopped 5 s after
#                    nanoda's verdict line (its Lean-kernel replay after nanoda is NOT waited for).
#   nanoda gets its own time limit NANODA_LIMIT (default 43200 s = 12 h), enforced by this script's watchdog
#   (nanoda runs inside landrun as a child of the comparator, so it cannot be wrapped by `timeout`).
# Files in $OUT (LABEL is unique per run, so nothing is overwritten):
#   LABEL.json            config actually passed to the comparator
#   LABEL.log             raw comparator output (stdout+stderr) + GNU time -v of the whole tree
#   LABEL.phases          wall-clock time (UTC) at which each step's first line appeared (2-10 s resolution)
#   LABEL.mem             peak RSS per process (comparator, lean4export, nanoda_bin) from /proc/PID/status VmHWM,
#                         sampled every 2 s (a lower bound: growth in the last <2 s of a process is not seen)
#   LABEL.memseries       VmRSS/VmHWM of those processes once a minute
#   LABEL.result          key: value summary (hashes, verdict lines, exit codes, times, export size)
#   results.txt           one line per run
#   exports/LABEL.export  hard link to the exact solution export nanoda read (kept on the box only, not pulled)
# If DIRECT_FALLBACK=1 and nanoda overflowed a WORKER thread's stack (current nanoda checks in worker threads with
#   stack_size_bytes, default 32 MiB, which Comparator's config cannot set), nanoda_bin is run once more directly on
#   the same export bytes with Comparator's config plus stack_size_bytes = 1 GiB (label LABEL.direct-bigworker).
set -u
MODE=$1; LABEL=$2; CFGSRC=$3; PROJ=$4; NBIN=$5; NTAG=$6; OUTER=${7:-0}
NAME=${NAME:-box}
OUT=$HOME/out; T=$HOME/tools
NANODA_LIMIT=${NANODA_LIMIT:-43200}
log() { echo "$(date -u +%FT%TZ) [$NAME] $*" >> "$OUT/progress.log"; }
now() { date -u +%FT%TZ; }
export PATH=$HOME/.elan/bin:$HOME/.cargo/bin:/usr/local/go/bin:$PATH
cd "$PROJ" || { log "FATAL run $LABEL: no project $PROJ"; exit 1; }
export PATH="$(lean --print-prefix)/bin:$PATH"
export COMPARATOR_LANDRUN="$T/bin/landrun" COMPARATOR_LEAN4EXPORT="$T/lean4export/.lake/build/bin/lean4export" COMPARATOR_NANODA="$NBIN" LEAN_ABORT_ON_PANIC=1
CMP="$T/comparator/.lake/build/bin/comparator"
CFG=$OUT/$LABEL.json; F=$OUT/$LABEL.log; PH=$OUT/$LABEL.phases; MEM=$OUT/$LABEL.mem; MS=$OUT/$LABEL.memseries; R=$OUT/$LABEL.result
mkdir -p "$OUT/exports"
if [ "$MODE" = nanoda ]; then jq '.enable_nanoda = true' "$CFGSRC" > "$CFG"; else cp "$CFGSRC" "$CFG"; fi
CH=$(jq -r .challenge_module "$CFG"); SO=$(jq -r .solution_module "$CFG")
CHF=$(echo "$CH" | tr . /).lean; SOF=$(echo "$SO" | tr . /).lean
{
  echo "label: $LABEL"; echo "mode: $MODE"; echo "box: $NAME type=$(cat /opt/itype 2>/dev/null)"
  echo "project: $PROJ"; echo "nanoda_binary: $NBIN ($NTAG)"; echo "nanoda_limit_s: $NANODA_LIMIT"; echo "outer_limit_s: $OUTER"
  echo "config_source: $CFGSRC sha256=$(sha256sum "$CFGSRC" | cut -d' ' -f1)"
  echo "config_used: $CFG sha256=$(sha256sum "$CFG" | cut -d' ' -f1)"
  echo "challenge_file: $CHF sha256=$(sha256sum "$CHF" 2>/dev/null | cut -d' ' -f1)"
  echo "solution_file: $SOF sha256=$(sha256sum "$SOF" 2>/dev/null | cut -d' ' -f1)"
} > "$R"
if [ "$MODE" = nanoda ]; then
  echo "command: cd $PROJ && ( echo 1000 > /proc/self/oom_score_adj; ulimit -s unlimited; exec /usr/bin/time -v $([ "$OUTER" -gt 0 ] && echo "timeout $OUTER ")lake env stdbuf -oL $CMP $CFG ) > $F 2>&1" >> "$R"
else
  echo "command: cd $PROJ && /usr/bin/time -v $([ "$OUTER" -gt 0 ] && echo "timeout $OUTER ")lake env $CMP $CFG > $F 2>&1" >> "$R"
fi
echo "env: COMPARATOR_LANDRUN=$COMPARATOR_LANDRUN COMPARATOR_LEAN4EXPORT=$COMPARATOR_LEAN4EXPORT COMPARATOR_NANODA=$COMPARATOR_NANODA LEAN_ABORT_ON_PANIC=1 PATH starts with $(lean --print-prefix)/bin" >> "$R"

TO=(); [ "$OUTER" -gt 0 ] && TO=(timeout "$OUTER")
: > "$F"; : > "$PH"
log "RUN $LABEL ($MODE, nanoda $NTAG) in $PROJ"
S=$(date +%s); echo "$(now) start" >> "$PH"
if [ "$MODE" = nanoda ]; then
  ( echo 1000 > /proc/self/oom_score_adj; ulimit -s unlimited
    exec /usr/bin/time -v "${TO[@]}" lake env stdbuf -oL "$CMP" "$CFG" ) > "$F" 2>&1 &
else
  ( exec /usr/bin/time -v "${TO[@]}" lake env "$CMP" "$CFG" ) > "$F" 2>&1 &
fi
JOB=$!

PATS=("Building $CH" "Building $SO" "Build completed successfully" "Exporting" "Running nanoda kernel on solution"
      "nanoda kernel accepts the solution" "nanoda kernel rejected the solution" "Error while interacting with nanoda"
      "Running Lean default kernel on solution." "Lean default kernel accepts the solution" "Lean default kernel rejects the solution"
      "Quotient post-check rejects" "Your solution is okay!" "uncaught exception")
declare -A SEEN HWM COMM
CPID=""; NPID=""; NSTART=0; NEND=0; VERD=""; it=0; lastser=0; CPJ=""; NCFG=""; EXPSRC=""; BUILDS=0; TIMEDOUT=0
sample() {  # pid comm
  local hw rs
  read -r hw rs < <(awk '/^VmHWM/{h=$2} /^VmRSS/{r=$2} END{print h+0, r+0}' "/proc/$1/status" 2>/dev/null) || return
  [ -n "$hw" ] || return
  COMM[$1]=$2; [ "${HWM[$1]:-0}" -lt "$hw" ] && HWM[$1]=$hw
  [ "$SER" = 1 ] && echo "$(now) $2 pid=$1 rss_kb=$rs hwm_kb=$hw" >> "$MS"
}
while kill -0 "$JOB" 2>/dev/null; do
  it=$((it+1)); SER=0
  if [ $(( $(date +%s) - lastser )) -ge 60 ]; then SER=1; lastser=$(date +%s); echo "$(now) heartbeat comparator=${CPID:-none} nanoda=${NPID:-none}" >> "$MS"; fi
  if [ -z "$CPID" ]; then
    for p in $(pgrep -x comparator); do grep -qaF "$CFG" "/proc/$p/cmdline" 2>/dev/null && CPID=$p; done
    [ -n "$CPID" ] && echo "$(now) comparator pid $CPID" >> "$PH"
  fi
  if [ -n "$CPID" ] && [ -d "/proc/$CPID" ]; then
    sample "$CPID" comparator
    for p in $(pgrep -P "$CPID" -x lean4export); do
      [ -z "${COMM[$p]:-}" ] && echo "$(now) lean4export pid $p started" >> "$PH"; sample "$p" lean4export; done
    p=$(pgrep -P "$CPID" -x nanoda_bin | head -1)
    if [ -n "$p" ]; then
      if [ "$p" != "$NPID" ]; then
        NPID=$p; NSTART=$(date +%s); echo "$(now) nanoda_bin pid $NPID started" >> "$PH"
        NCFG=$(tr '\0' '\n' < "/proc/$NPID/cmdline" | grep . | tail -1)
        cp "$NCFG" "$OUT/$LABEL.nanoda-config.json" 2>/dev/null
        EXPSRC=$(jq -r '.export_file_path // empty' "$OUT/$LABEL.nanoda-config.json" 2>/dev/null)
        if [ -n "$EXPSRC" ] && ln "$EXPSRC" "$OUT/exports/$LABEL.export" 2>/dev/null; then
          echo "$(now) export hard-linked from $EXPSRC" >> "$PH"
        elif [ -n "$EXPSRC" ]; then
          ( cp "$EXPSRC" "$OUT/exports/$LABEL.export" && echo "$(now) export copied from $EXPSRC" >> "$PH" ) & CPJ=$!
        fi
      fi
      sample "$NPID" nanoda_bin
      if [ $(( $(date +%s) - NSTART )) -ge "$NANODA_LIMIT" ] && [ "$TIMEDOUT" = 0 ]; then
        TIMEDOUT=1; echo "nanoda_bin pid $NPID exceeded ${NANODA_LIMIT}s at $(now); sent SIGTERM" > "$OUT/$LABEL.nanoda-timeout"
        echo "$(now) watchdog: nanoda time limit ${NANODA_LIMIT}s reached, SIGTERM to $NPID" >> "$PH"
        log "$LABEL: nanoda time limit ${NANODA_LIMIT}s reached; SIGTERM"
        kill -TERM "$NPID" 2>/dev/null; ( sleep 30; kill -KILL "$NPID" 2>/dev/null ) &
      fi
    elif [ -n "$NPID" ] && [ "$NEND" = 0 ]; then NEND=$(date +%s); echo "$(now) nanoda_bin pid $NPID gone" >> "$PH"; fi
  fi
  if [ $((it % 3)) -eq 0 ]; then
    for pat in "${PATS[@]}"; do
      [ -n "${SEEN[$pat]:-}" ] && [ "$pat" != "Build completed successfully" ] && continue
      if [ "$pat" = "Build completed successfully" ]; then
        n=$(grep -c "^Build completed successfully" "$F" 2>/dev/null); n=${n:-0}
        while [ "$BUILDS" -lt "$n" ]; do BUILDS=$((BUILDS+1)); echo "$(now) Build completed successfully (#$BUILDS)" >> "$PH"; done
      elif grep -qF "$pat" "$F" 2>/dev/null; then SEEN[$pat]=1; echo "$(now) $pat" >> "$PH"; fi
    done
    if [ "$MODE" = nanoda ] && [ -z "$VERD" ]; then
      grep -q "nanoda kernel accepts the solution" "$F" && VERD=accepts
      grep -q "nanoda kernel rejected the solution" "$F" && VERD=rejected
      grep -q "Error while interacting with nanoda" "$F" && VERD=error
      if [ -n "$VERD" ]; then
        sleep 5
        # stop only the comparator process (bigstack.sh used pkill -f on the whole command line, which also killed
        # GNU time and so lost its statistics); lake env and GNU time then exit normally and print the tree's max RSS
        if kill -0 "$JOB" 2>/dev/null; then
          if [ -n "$CPID" ] && kill -0 "$CPID" 2>/dev/null; then kill -TERM "$CPID"; else pkill -f "compa[r]ator $CFG"; fi
          echo "$(now) stopped the comparator 5 s after nanoda's verdict line ($VERD); its Lean-kernel step is not waited for" >> "$PH"
          log "$LABEL: nanoda verdict line seen ($VERD); stopped the comparator before its Lean-kernel step"; fi
      fi
    fi
    if [ $((it % 15)) -eq 0 ]; then
      { for p in "${!HWM[@]}"; do echo "${COMM[$p]} pid=$p peak_rss_kb=${HWM[$p]}"; done; } > "$MEM"
    fi
  fi
  sleep 2
done
wait "$JOB"; RC=$?
E=$(date +%s); echo "$(now) end rc=$RC" >> "$PH"
[ -n "$NPID" ] && [ "$NEND" = 0 ] && NEND=$E
# final pass over the phase patterns (published mode prints the comparator's own lines only at exit)
n=$(grep -c "^Build completed successfully" "$F" 2>/dev/null); n=${n:-0}
while [ "$BUILDS" -lt "$n" ]; do BUILDS=$((BUILDS+1)); echo "$(now) Build completed successfully (#$BUILDS) [seen at exit]" >> "$PH"; done
for pat in "${PATS[@]}"; do [ "$pat" = "Build completed successfully" ] && continue; [ -z "${SEEN[$pat]:-}" ] && grep -qF "$pat" "$F" && echo "$(now) $pat [seen at exit]" >> "$PH"; done
{ for p in "${!HWM[@]}"; do echo "${COMM[$p]} pid=$p peak_rss_kb=${HWM[$p]}"; done; } > "$MEM"
[ -n "$CPJ" ] && wait "$CPJ"

# ---- classification: name every outcome; a crash is never called a rejection ----
has() { grep -qF "$1" "$F"; }
LEAN=not-reached; has "Lean default kernel accepts the solution" && LEAN=accepts; has "Lean default kernel rejects the solution" && LEAN=rejects
has "Quotient post-check rejects" && LEAN="$LEAN;quotient-post-check-rejects"
OKAY=$(grep -cxF 'Your solution is okay!' "$F")
NAN=not-run
if has "Running nanoda kernel on solution"; then
  NAN=no-verdict-line
  has "nanoda kernel accepts the solution" && NAN=accepts
  has "Error while interacting with nanoda" && NAN="comparator-could-not-run-nanoda"
  if has "nanoda kernel rejected the solution"; then
    NAN="nonzero-exit"
    if [ -f "$OUT/$LABEL.nanoda-timeout" ]; then NAN="time-limit-${NANODA_LIMIT}s (stopped by this script's watchdog; not a verdict)"
    elif grep -q "has overflowed its stack" "$F"; then
      TH=$(grep -o "thread '[^']*' ([0-9]*) has overflowed\|thread '[^']*' has overflowed" "$F" | head -1 | cut -d"'" -f2)
      NAN="crash: stack overflow in thread '$TH' (not a verdict)"
    elif grep -q "panicked at" "$F"; then
      pm=$(grep -A1 -m1 "panicked at" "$F" | tr '\n' ' ' | cut -c1-300)
      if echo "$pm" | grep -qE "exceeds 31-bit capacity|TryFromIntError|capacity overflow|memory allocation|out of memory"; then NAN="crash: resource panic: $pm (not a verdict)"
      else NAN="panic (read the message: nanoda reports type errors through assert/panic): $pm"; fi
    elif [ -n "$NPID" ] && sudo dmesg 2>/dev/null | grep -qE "Killed process $NPID \(nanoda_bin\)"; then NAN="killed by the OOM killer (exit 137; not a verdict)"
    else
      el=$(sed -n '/^Running nanoda kernel on solution/,/nanoda kernel rejected the solution/p' "$F" | grep -m1 -E "^Error|error" | cut -c1-300)
      NAN="nonzero-exit (see process_exit_status)${el:+; nanoda printed: $el}"
    fi
  fi
fi
PRE=$(grep -m1 "uncaught exception" "$F" | cut -c1-400)
# exit status of nanoda_bin, lean4export, comparator from process accounting (exact, incl. signals)
ACCT=$(sudo -n python3 -I "$HOME/pacct.py" "$S" ${!COMM[@]} 2>/dev/null | tr '\n' ';')
SECS=$((E - S)); NSECS=0; [ -n "$NPID" ] && NSECS=$((NEND - NSTART))
RSS=$(awk -F': ' '/Maximum resident/{print $2}' "$F" | tail -1)
EXPI=""
if [ -f "$OUT/exports/$LABEL.export" ]; then
  EB=$(stat -c %s "$OUT/exports/$LABEL.export"); EL=$(wc -l < "$OUT/exports/$LABEL.export"); EH=$(sha256sum "$OUT/exports/$LABEL.export" | cut -d' ' -f1)
  EXPI="export_bytes=$EB export_lines=$EL export_sha256=$EH"
fi
{
  echo "nanoda_pid: ${NPID:-none} nanoda_seconds: $NSECS"
  echo "comparator_pid: ${CPID:-none}"
  echo "rc_of_time_wrapper: $RC (143 = we stopped the comparator after nanoda's verdict; 124 = outer timeout)"
  echo "verdict_okay_line: $OKAY"
  echo "verdict_nanoda: $NAN"
  echo "verdict_lean_kernel: $LEAN"
  echo "error_before_or_after_kernels: ${PRE:-none}"
  echo "verdict_lines:"; grep -nE "kernel (accepts|rejects|rejected)|Error while interacting|Your solution is okay!|uncaught exception|panicked at|overflowed its stack|fatal runtime error|post-check" "$F" | cut -c1-400 | sed 's/^/  /'
  echo "nanoda_output (log lines after 'Running nanoda kernel on solution', first 15):"
  sed -n '/^Running nanoda kernel on solution/,+15p' "$F" | cut -c1-400 | sed 's/^/  /'
  echo "process_exit_status (pacct): ${ACCT:-unavailable}"
  echo "seconds_total: $SECS"
  echo "max_rss_kb_whole_tree (GNU time, largest single process incl. builds): ${RSS:-none}"
  echo "peak_rss_per_process (VmHWM sampled every 2 s):"; sed 's/^/  /' "$MEM"
  echo "export: ${EXPI:-not captured}"
  echo "phases:"; sed 's/^/  /' "$PH"
} >> "$R"
echo "$LABEL mode=$MODE nanoda=$NTAG okay=$OKAY nanoda_verdict=[$NAN] lean_kernel=$LEAN rc=$RC seconds=$SECS nanoda_seconds=$NSECS max_rss_kb=${RSS:-} $EXPI pre_kernel_error=[${PRE:-none}] box=$NAME type=$(cat /opt/itype 2>/dev/null)" >> "$OUT/results.txt"
log "DONE $LABEL okay=$OKAY nanoda=[$NAN] lean=$LEAN rc=$RC ${SECS}s"

# ---- optional: direct rerun with a bigger WORKER stack after a worker-thread stack overflow ----
if [ "${DIRECT_FALLBACK:-0}" = 1 ] && echo "$NAN" | grep -q "stack overflow in thread 'thread_" && [ -f "$OUT/exports/$LABEL.export" ] && [ -f "$OUT/$LABEL.nanoda-config.json" ]; then
  L2=$LABEL.direct-bigworker; C2=$OUT/$L2.json; F2=$OUT/$L2.log
  jq --arg p "$OUT/exports/$LABEL.export" '.export_file_path = $p | .stack_size_bytes = 1073741824' "$OUT/$LABEL.nanoda-config.json" > "$C2"
  log "RUN $L2: nanoda_bin directly on the same export, Comparator's config + stack_size_bytes=1 GiB, ulimit -s unlimited"
  s2=$(date +%s)
  ( echo 1000 > /proc/self/oom_score_adj; ulimit -s unlimited; exec /usr/bin/time -v timeout "$NANODA_LIMIT" "$NBIN" "$C2" ) > "$F2" 2>&1; rc2=$?
  e2=$(date +%s)
  v2="exit $rc2"; [ $rc2 -eq 0 ] && v2="accepts (exit 0)"; [ $rc2 -eq 124 ] && v2="time-limit-${NANODA_LIMIT}s (exit 124; not a verdict)"
  [ $rc2 -eq 137 ] && v2="killed, exit 137 (memory; not a verdict)"
  grep -q "has overflowed its stack" "$F2" && v2="crash: stack overflow in $(grep -o "thread '[^']*'" "$F2" | head -1) (exit $rc2; not a verdict)"
  grep -q "panicked at" "$F2" && v2="panic (exit $rc2): $(grep -A1 -m1 'panicked at' "$F2" | tr '\n' ' ' | cut -c1-300)"
  rss2=$(awk -F': ' '/Maximum resident/{print $2}' "$F2" | tail -1)
  { echo "label: $L2"; echo "command: ( echo 1000 > /proc/self/oom_score_adj; ulimit -s unlimited; exec /usr/bin/time -v timeout $NANODA_LIMIT $NBIN $C2 ) > $F2 2>&1"
    echo "config_sha256: $(sha256sum "$C2" | cut -d' ' -f1)"; echo "export: $EXPI"; echo "exit: $rc2"; echo "verdict: $v2"
    echo "seconds: $((e2 - s2))"; echo "nanoda_bin_max_rss_kb (GNU time, nanoda_bin itself): $rss2"; } > "$OUT/$L2.result"
  echo "$L2 mode=direct nanoda=$NTAG verdict=[$v2] rc=$rc2 seconds=$((e2 - s2)) nanoda_max_rss_kb=$rss2 $EXPI box=$NAME type=$(cat /opt/itype 2>/dev/null)" >> "$OUT/results.txt"
  log "DONE $L2 verdict=[$v2]"
fi
exit 0
