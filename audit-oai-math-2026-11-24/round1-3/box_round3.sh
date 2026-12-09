#!/bin/bash
# box_round3.sh : runs ON the box after round 2's setup. Round 3 (reordered; was round 2), following the repository's README exactly for dependencies:
#   1. `lake update` (README: "fetch dependencies and apply the patches"; its post_update hook applies 16
#      compatibility patches and checks every dependency is still at its pinned commit). Round 1 skipped it,
#      so modules added by patches (e.g. StrongPNT/Erdos970/...) were missing.
#   2. Deviation (recorded): build only the packages' C static libraries (extern_lib) OUTSIDE the sandbox,
#      because Comparator's landrun sandbox may execute only the Lean toolchain and refuses `cc`.
#   3. Comparator on all 9 configurations, as published and with nanoda forced on (Palomar's bar).
set -uo pipefail
OUT=$HOME/out; T=$HOME/tools
log() { echo "$(date -u +%FT%TZ) $*" | tee -a "$OUT/progress.log"; }
export PATH=$HOME/.elan/bin:$HOME/.cargo/bin:/usr/local/go/bin:$PATH
cd "$HOME/openai-math/lean"
log "R3 START (round 2 setup kept: lake update + patches + prebuilt C libs). Order: all published passes, then nanoda passes with a 75-minute limit each."
export PATH="$(lean --print-prefix)/bin:$PATH"
export COMPARATOR_LANDRUN="$T/bin/landrun" COMPARATOR_LEAN4EXPORT="$T/lean4export/.lake/build/bin/lean4export" COMPARATOR_NANODA="$T/nanoda/target/release/nanoda_bin" LEAN_ABORT_ON_PANIC=1
CMP="$T/comparator/.lake/build/bin/comparator"
run() {  # <config> <pass> <timeout-seconds or 0>
  c=$1; pass=$2; lim=$3; cfg=ComparatorChallenges/$c.json
  if [ $pass = nanoda ]; then jq '.enable_nanoda = true' "$cfg" > "$OUT/$c.nanoda.json"; use="$OUT/$c.nanoda.json"; else use=$cfg; fi
  log "R3 RUN $c $pass"; s=$(date +%s)
  if [ "$lim" -gt 0 ]; then /usr/bin/time -v timeout "$lim" lake env "$CMP" "$use" > "$OUT/$c.$pass.r3.log" 2>&1; rc=$?
  else /usr/bin/time -v lake env "$CMP" "$use" > "$OUT/$c.$pass.r3.log" 2>&1; rc=$?; fi
  if [ "$rc" -eq 124 ]; then pkill -f "[n]anoda_bin"; pkill -f "[c]omparator/.lake/build/bin/comparator"; sleep 5; log "R3 TIMEOUT $c $pass after ${lim}s"; fi
  secs=$(( $(date +%s) - s )); rss=$(awk -F': ' '/Maximum resident/{print $2}' "$OUT/$c.$pass.r3.log" | tail -1)
  ok=$(grep -cxF 'Your solution is okay!' "$OUT/$c.$pass.r3.log")
  echo "$c $pass rc=$rc okay=$ok seconds=$secs maxrss_kb=$rss round=3" | tee -a "$OUT/results3.txt"
  log "R3 DONE $c $pass rc=$rc okay=$ok ${secs}s"
}
for c in NearSquareRootMultiplication VPVNP MultitapeWeakETH Sunflower ExactFourier ArithmeticHierarchy Hirsch MatrixExponent; do run $c published 0; done
log "R3 PUBLISHED PASSES DONE"
for c in Hirsch VPVNP NearSquareRootMultiplication MatrixExponent MultitapeWeakETH Sunflower ExactFourier ArithmeticHierarchy; do run $c nanoda 4500; done
du -sh .lake .lake/packages > "$OUT/disk.txt" 2>&1
log "R3 ALL DONE"; touch "$OUT/R3.DONE"
