#!/bin/bash
# box_round4.sh : runs ON the box; replaces box_round3.sh's sequential loop after VPVNP.
# Comparator's post-build steps (export, comparison, kernel replay) are single-threaded and long, so the
# published passes are pipelined: the next configuration starts as soon as the previous one has finished
# BOTH of its sandboxed builds (challenge + solution); builds never overlap, post-build steps run in parallel.
# The VPVNP published run started by round 3 keeps running untouched; its result is recorded here when it ends.
# Nanoda passes come last, one at a time, each limited to 75 minutes.
set -uo pipefail
OUT=$HOME/out; T=$HOME/tools
log() { echo "$(date -u +%FT%TZ) $*" | tee -a "$OUT/progress.log"; }
export PATH=$HOME/.elan/bin:$HOME/.cargo/bin:/usr/local/go/bin:$PATH
cd "$HOME/openai-math/lean"
export PATH="$(lean --print-prefix)/bin:$PATH"
export COMPARATOR_LANDRUN="$T/bin/landrun" COMPARATOR_LEAN4EXPORT="$T/lean4export/.lake/build/bin/lean4export" COMPARATOR_NANODA="$T/nanoda/target/release/nanoda_bin" LEAN_ABORT_ON_PANIC=1
CMP="$T/comparator/.lake/build/bin/comparator"
log "R4 START (pipelined published passes; gate fixed)"

record() {  # <config> <pass> <logfile> <start-epoch> <rc>
  local c=$1 pass=$2 f=$3 s=$4 rc=$5
  secs=$(( $(date +%s) - s )); rss=$(awk -F': ' '/Maximum resident/{print $2}' "$f" | tail -1)
  ok=$(grep -cxF 'Your solution is okay!' "$f")
  echo "$c $pass rc=$rc okay=$ok seconds=$secs maxrss_kb=$rss round=3" >> "$OUT/results3.txt"
  log "R3 DONE $c $pass rc=$rc okay=$ok ${secs}s"
}

# 1. the VPVNP published run left by round 3: wait for /usr/bin/time's footer, then record it
( f=$OUT/VPVNP.published.r3.log; s=$(date -d 2026-11-25T14:01:47Z +%s)
  while ! grep -q 'Exit status:' "$f"; do sleep 30; done
  rc=$(awk -F': ' '/Exit status/{print $2}' "$f" | tail -1); record VPVNP published "$f" "$s" "$rc" ) &

# 2. pipelined published passes
start_run() {  # <config>
  local c=$1 f=$OUT/$1.published.r3.log
  log "R3 RUN $c published (pipelined)"
  ( s=$(date +%s); /usr/bin/time -v lake env "$CMP" "ComparatorChallenges/$c.json" > "$f" 2>&1; rc=$?
    record "$c" published "$f" "$s" "$rc" ) &
  # gate: both sandboxed builds finished (two "Build completed" lines) or the run already ended
  sleep 5
  while true; do
    n=$(grep -c '^Build completed successfully' "$f" 2>/dev/null); n=${n:-0}
    [ "$n" -ge 2 ] && break
    grep -q 'Exit status:' "$f" 2>/dev/null && break
    sleep 20
  done
  log "R4 builds of $c finished; next may start"
}
for c in MultitapeWeakETH Sunflower ExactFourier ArithmeticHierarchy Hirsch MatrixExponent; do start_run $c; done
wait
log "R3 PUBLISHED PASSES DONE"

# 3. nanoda passes, one at a time, 75 minutes each
for c in Hirsch VPVNP NearSquareRootMultiplication MatrixExponent MultitapeWeakETH Sunflower ExactFourier ArithmeticHierarchy; do
  f=$OUT/$c.nanoda.r3.log; jq '.enable_nanoda = true' "ComparatorChallenges/$c.json" > "$OUT/$c.nanoda.json"
  log "R3 RUN $c nanoda"; s=$(date +%s)
  /usr/bin/time -v timeout 4500 lake env "$CMP" "$OUT/$c.nanoda.json" > "$f" 2>&1; rc=$?
  if [ "$rc" -eq 124 ]; then pkill -f "[n]anoda_bin"; pkill -f "[c]omparator/.lake/build/bin/comparator $OUT/$c"; sleep 5; log "R3 TIMEOUT $c nanoda after 4500s"; fi
  record "$c" nanoda "$f" "$s" "$rc"
done
du -sh .lake .lake/packages > "$OUT/disk.txt" 2>&1
log "R3 ALL DONE"; touch "$OUT/R3.DONE"
