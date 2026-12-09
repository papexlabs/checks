#!/bin/bash
# box_round2.sh : runs ON the box. Round 2, following the repository's README exactly for dependencies:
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
log "R2 START"
cp lake-manifest.json "$OUT/lake-manifest.r2-before.json"
/usr/bin/time -v lake update > "$OUT/r2-lake-update.log" 2>&1; rc=$?; log "R2 lake update rc=$rc"
grep -E "applied compatibility patch|already applied|patch verified" "$OUT/r2-lake-update.log" > "$OUT/r2-patches.txt"
log "R2 patch lines: $(wc -l < "$OUT/r2-patches.txt")"
if cmp -s "$OUT/lake-manifest.r2-before.json" lake-manifest.json; then log "R2 manifest unchanged by lake update"
else diff "$OUT/lake-manifest.r2-before.json" lake-manifest.json > "$OUT/r2-lake-manifest.diff"; log "WARNING R2 manifest changed by lake update"; fi
[ $rc -eq 0 ] || { log "FATAL R2 lake update failed"; exit 1; }
/usr/bin/time -v lake exe cache get > "$OUT/r2-cache-get.log" 2>&1; log "R2 cache get rc=$?"
sudo DEBIAN_FRONTEND=noninteractive apt-get -qq install -y libgmp-dev > /dev/null 2>&1; log "R2 libgmp-dev rc=$?"
for f in .lake/packages/*/lakefile.lean; do
  p=$(basename "$(dirname "$f")")
  for l in $(grep -o -E '^extern_lib +[A-Za-z0-9_]+' "$f" | awk '{print $2}'); do echo "$p/$l"; done
done > "$OUT/r2-extern-libs.txt"
while read -r t; do
  /usr/bin/time -v lake build "$t:static" >> "$OUT/r2-ffi-build.log" 2>&1; log "R2 prebuilt $t:static rc=$?"
done < "$OUT/r2-extern-libs.txt"

export PATH="$(lean --print-prefix)/bin:$PATH"
export COMPARATOR_LANDRUN="$T/bin/landrun" COMPARATOR_LEAN4EXPORT="$T/lean4export/.lake/build/bin/lean4export" COMPARATOR_NANODA="$T/nanoda/target/release/nanoda_bin" LEAN_ABORT_ON_PANIC=1
CMP="$T/comparator/.lake/build/bin/comparator"
for c in LinearProgramming NearSquareRootMultiplication VPVNP MultitapeWeakETH Sunflower ExactFourier ArithmeticHierarchy Hirsch MatrixExponent; do
  cfg=ComparatorChallenges/$c.json
  for pass in published nanoda; do
    if [ $pass = nanoda ]; then jq '.enable_nanoda = true' "$cfg" > "$OUT/$c.nanoda.json"; use="$OUT/$c.nanoda.json"; else use=$cfg; fi
    log "R2 RUN $c $pass"; s=$(date +%s)
    /usr/bin/time -v lake env "$CMP" "$use" > "$OUT/$c.$pass.r2.log" 2>&1; rc=$?
    secs=$(( $(date +%s) - s )); rss=$(awk -F': ' '/Maximum resident/{print $2}' "$OUT/$c.$pass.r2.log" | tail -1)
    ok=$(grep -cxF 'Your solution is okay!' "$OUT/$c.$pass.r2.log")
    echo "$c $pass rc=$rc okay=$ok seconds=$secs maxrss_kb=$rss round=2" | tee -a "$OUT/results2.txt"
    log "R2 DONE $c $pass rc=$rc okay=$ok ${secs}s"
  done
done
du -sh .lake .lake/packages > "$OUT/disk.txt" 2>&1
log "R2 ALL DONE"; touch "$OUT/R2.DONE"
