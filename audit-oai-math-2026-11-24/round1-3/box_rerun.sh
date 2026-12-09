#!/bin/bash
# box_rerun.sh : runs ON the box after box_run.sh has finished (waits for ~/out/ALL.DONE).
# Some solutions depend on packages with C code (extern_lib, e.g. HexArith/hexarithffi, HexLLL/hexlllffi).
# Comparator's landrun sandbox may only execute the Lean toolchain, so `cc` is refused and the build stops
# before any proof is checked. Deviation, recorded in the report: build ONLY those C static libraries
# outside the sandbox first (C compilation, nothing from the solution is executed), then rerun Comparator
# unchanged, both passes, for every configuration that was not accepted in the first round.
set -uo pipefail
OUT=$HOME/out
log() { echo "$(date -u +%FT%TZ) $*" | tee -a "$OUT/progress.log"; }
while [ ! -f "$OUT/ALL.DONE" ]; do sleep 30; done
export PATH=$HOME/.elan/bin:$HOME/.cargo/bin:/usr/local/go/bin:$PATH
cd "$HOME/openai-math/lean"
sudo DEBIAN_FRONTEND=noninteractive apt-get -qq install -y libgmp-dev > /dev/null 2>&1; log "R2 libgmp-dev installed rc=$?"
failed=$(awk '$4=="okay=0"{print $1}' "$OUT/results.txt" | sort -u)
[ -n "$failed" ] || { log "R2 nothing to rerun"; touch "$OUT/R2.DONE"; exit 0; }
# every extern_lib in the packages, built outside the sandbox
for f in .lake/packages/*/lakefile.lean; do
  p=$(basename "$(dirname "$f")")
  for l in $(grep -o -E '^extern_lib +[A-Za-z0-9_]+' "$f" | awk '{print $2}'); do
    echo "$p/$l"; done
done > "$OUT/r2-extern-libs.txt"
log "R2 extern libs: $(tr '\n' ' ' < "$OUT/r2-extern-libs.txt")"
while read -r t; do
  /usr/bin/time -v lake build "$t:static" >> "$OUT/r2-ffi-build.log" 2>&1; log "R2 prebuilt $t:static rc=$?"
done < "$OUT/r2-extern-libs.txt"
export PATH="$(lean --print-prefix)/bin:$PATH"
T=$HOME/tools
export COMPARATOR_LANDRUN="$T/bin/landrun" COMPARATOR_LEAN4EXPORT="$T/lean4export/.lake/build/bin/lean4export" COMPARATOR_NANODA="$T/nanoda/target/release/nanoda_bin" LEAN_ABORT_ON_PANIC=1
CMP="$T/comparator/.lake/build/bin/comparator"
for c in $failed; do
  cfg=ComparatorChallenges/$c.json
  for pass in published nanoda; do
    if [ $pass = nanoda ]; then jq '.enable_nanoda = true' "$cfg" > "$OUT/$c.nanoda.json"; use="$OUT/$c.nanoda.json"; else use=$cfg; fi
    log "R2 RUN $c $pass"; s=$(date +%s)
    /usr/bin/time -v lake env "$CMP" "$use" > "$OUT/$c.$pass.r2.log" 2>&1; rc=$?
    secs=$(( $(date +%s) - s )); rss=$(awk -F': ' '/Maximum resident/{print $2}' "$OUT/$c.$pass.r2.log" | tail -1)
    ok=$(grep -cxF 'Your solution is okay!' "$OUT/$c.$pass.r2.log")
    echo "$c $pass rc=$rc okay=$ok seconds=$secs maxrss_kb=$rss round=2" | tee -a "$OUT/results.txt"
    log "R2 DONE $c $pass rc=$rc okay=$ok ${secs}s"
  done
done
log "R2 ALL DONE"; touch "$OUT/R2.DONE"
