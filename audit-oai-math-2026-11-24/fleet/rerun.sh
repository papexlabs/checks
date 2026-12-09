#!/bin/bash
# rerun.sh CONFIG DEADLINE_EPOCH NAME : runs ON a fleet box, next to box_job.sh. Copy of bigstack.sh with the
#   DEFAULT stack (no ulimit change) and a 12 h timeout.
# Why: on 27 Nov 19:05 UTC box_job's VPVNP nanoda pass hit its 30 h timeout (rc 124). nanoda_bin itself had exited
#   on 26 Nov without any crash text, but the comparator buffers stdout, so the timeout's SIGTERM lost nanoda's
#   verdict line along with the Lean-kernel step that followed it. This reruns the SAME comparator with the SAME
#   nanoda config (copied to CONFIG.nanoda-rerun.json); the only change is how stdout is written (line-buffered).
# The comparator runs the Lean kernel after the external kernel and buffers stdout, so it runs under
#   `stdbuf -oL` and is stopped as soon as nanoda's verdict line appears (the Lean kernel verdict comes from the
#   published run). The rerun has oom_score_adj 1000, so under memory pressure the OOM killer takes it first.
# Box keep-alive: touches out/HOLD; the controller does not terminate a box with out/HOLD until out/HOLD.released.
#   If box_job.sh finishes first, its 20-minute self-shutdown is replaced by the fleet-deadline one.
# Result line in out/results.txt: "CONFIG nanoda-rerun verdict=... rc=... seconds=... maxrss_kb=... box= type=".
set -u
C=$1; DEADLINE=$2; NAME=$3
OUT=$HOME/out; T=$HOME/tools
log() { echo "$(date -u +%FT%TZ) [$NAME] $*" >> "$OUT/progress.log"; }
cd "$HOME/openai-math/lean" || exit 1
export PATH=$HOME/.elan/bin:$HOME/.cargo/bin:/usr/local/go/bin:$PATH
export PATH="$(lean --print-prefix)/bin:$PATH"
export COMPARATOR_LANDRUN="$T/bin/landrun" COMPARATOR_LEAN4EXPORT="$T/lean4export/.lake/build/bin/lean4export" COMPARATOR_NANODA="$T/nanoda/target/release/nanoda_bin" LEAN_ABORT_ON_PANIC=1
CMP="$T/comparator/.lake/build/bin/comparator"
CFG=$OUT/$C.nanoda-rerun.json; F=$OUT/$C.nanoda-rerun.log
[ -f "$OUT/$C.nanoda.json" ] || jq '.enable_nanoda = true' "ComparatorChallenges/$C.json" > "$OUT/$C.nanoda.json"
cp "$OUT/$C.nanoda.json" "$CFG" || exit 1
touch "$OUT/HOLD"
( while [ ! -f "$OUT/JOB.DONE" ]; do sleep 60; done; sleep 10
  if [ ! -f "$OUT/HOLD.released" ]; then sudo shutdown -c > /dev/null 2>&1
    sudo shutdown -h +$(( (DEADLINE - $(date +%s)) / 60 )) "oai fleet hard stop" > /dev/null 2>&1; log "kept the box up for the $C nanoda rerun"; fi ) &
KEEP=$!
log "RUN $C nanoda-rerun (default stack, stdbuf -oL: the 30 h run lost its buffered nanoda verdict)"
s=$(date +%s)
( echo 1000 > /proc/self/oom_score_adj
  exec /usr/bin/time -v timeout 43200 lake env stdbuf -oL "$CMP" "$CFG" ) > "$F" 2>&1 &
JOB=$!
verdict=none
while kill -0 "$JOB" 2>/dev/null; do
  if grep -q "nanoda kernel accepts the solution" "$F"; then verdict=accepts; break; fi
  if grep -q "nanoda kernel rejected the solution" "$F"; then verdict=rejected; break; fi
  if grep -q "Error while interacting with nanoda" "$F"; then verdict=error; break; fi
  sleep 30
done
if [ "$verdict" != none ]; then sleep 5; pkill -f "compa[r]ator $CFG"; log "$C rerun: nanoda verdict line seen ($verdict); stopped the comparator before its Lean-kernel step"; fi
wait "$JOB"; rc=$?
[ "$verdict" = none ] && { grep -q "nanoda kernel accepts the solution" "$F" && verdict=accepts; grep -q "nanoda kernel rejected the solution" "$F" && verdict=rejected; }
# "rejected" only means nanoda exited non-zero: name a crash as a crash (26 Nov: MultitapeWeakETH hit nanoda's 32-bit index limit)
if [ "$verdict" = rejected ]; then
  grep -q "overflowed its stack" "$F" && verdict=crash-stack-overflow
  grep -q "panicked at" "$F" && { verdict=crash-panic; log "$C rerun: nanoda panic: $(grep -A1 'panicked at' "$F" | tr '\n' ' ' | cut -c1-200)"; }
fi
rss=$(awk -F': ' '/Maximum resident/{print $2}' "$F" | tail -1)
echo "$C nanoda-rerun verdict=$verdict rc=$rc seconds=$(( $(date +%s) - s )) maxrss_kb=$rss box=$NAME type=$(cat /opt/itype 2>/dev/null)" >> "$OUT/results.txt"
log "DONE $C nanoda-rerun verdict=$verdict rc=$rc"
touch "$OUT/HOLD.released"; kill "$KEEP" 2>/dev/null
[ -f "$OUT/JOB.DONE" ] && sudo shutdown -h +20 "fleet box $NAME finished" > /dev/null 2>&1
exit 0
