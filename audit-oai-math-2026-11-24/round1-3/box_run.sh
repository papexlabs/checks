#!/bin/bash
# box_run.sh : runs ON the box (as ubuntu, in a detached screen/nohup). Independent rerun of OpenAI's
# 23-24 Nov Comparator challenges (openai/math @ 3344da59991ed94f9ba711217b29c1d760badfa6), two passes:
#   pass "published": the config exactly as OpenAI ships it (enable_nanoda false);
#   pass "nanoda":    the same config with enable_nanoda forced true (the Palomar registry's bar:
#                     the solution must also replay in the independent nanoda kernel).
# Tool pins = the Palomar verifier pins used by anthropics/formal-math (.github/scripts/comparator-check.sh,
# Apache-2.0): comparator 5756749, nanoda 68d5ca9, landrun 811cfff, lean4export at the tag of the toolchain
# (v4.34.1 has no tag of its own -> v4.34.0 built with the project's toolchain, the same rule as theirs).
# Order: smallest import closure first. Output: ~/out (logs, per-config result lines, timings, manifest).
set -uo pipefail
OAI_COMMIT=3344da59991ed94f9ba711217b29c1d760badfa6
COMPARATOR_COMMIT=575674928e239f5bc452aab72d1dd7b0f1326494
NANODA_COMMIT=68d5ca9db226849b41a6fff59d796ff19d0a8840
LANDRUN_COMMIT=811cfff51ceaf3d9843708aa6d22e9b84ccac8b4
CONFIGS="Hirsch LinearProgramming MatrixExponent NearSquareRootMultiplication VPVNP MultitapeWeakETH Sunflower ExactFourier ArithmeticHierarchy"
OUT=$HOME/out; T=$HOME/tools; mkdir -p "$OUT" "$T/bin"
log() { echo "$(date -u +%FT%TZ) $*" | tee -a "$OUT/progress.log"; }
export PATH=$HOME/.elan/bin:$HOME/.cargo/bin:/usr/local/go/bin:$PATH

log "START host=$(hostname) nproc=$(nproc) mem=$(free -g | awk 'NR==2{print $2}')G kernel=$(uname -r)"
# --- toolchains: elan, Go, Rust ---
[ -x "$HOME/.elan/bin/elan" ] || curl -sSf https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh | sh -s -- -y --default-toolchain none > /dev/null
[ -x /usr/local/go/bin/go ] || { curl -sSfL https://go.dev/dl/go1.24.4.linux-arm64.tar.gz | sudo tar -C /usr/local -xz; }
[ -x "$HOME/.cargo/bin/cargo" ] || curl -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal > /dev/null
log "tools: $(elan --version) | $(go version) | $(cargo --version)"

# --- the repository, lean/ only, at the pinned commit ---
if [ ! -d "$HOME/openai-math/.git" ]; then
  git clone -q --filter=blob:none --no-checkout https://github.com/openai/math.git "$HOME/openai-math"
  git -C "$HOME/openai-math" sparse-checkout set lean
  git -C "$HOME/openai-math" checkout -q "$OAI_COMMIT"
fi
[ "$(git -C "$HOME/openai-math" rev-parse HEAD)" = "$OAI_COMMIT" ] || { log "FATAL wrong commit"; exit 1; }
cd "$HOME/openai-math/lean"
TOOLCHAIN=$(tr -d '[:space:]' < lean-toolchain); log "repo $OAI_COMMIT toolchain $TOOLCHAIN"

# --- checker tools at the pins ---
co() { [ -d "$2/.git" ] || git clone -q --filter=blob:none "$1" "$2"; git -C "$2" fetch -q --depth 1 origin "$3"; git -C "$2" checkout -q --detach "$3"; }
co https://github.com/leanprover/comparator.git "$T/comparator" "$COMPARATOR_COMMIT"
(cd "$T/comparator" && lake build comparator > "$OUT/build-comparator.log" 2>&1) || { log "FATAL comparator build"; exit 1; }
L4E=076e8e57707e813375e8f9da8bf989799ace9680   # lean4export tag v4.34.0 (no v4.34.1 tag exists; checked 25 Nov 2026)
co https://github.com/leanprover/lean4export.git "$T/lean4export" "$L4E"
(cd "$T/lean4export" && lake "+$TOOLCHAIN" build lean4export > "$OUT/build-lean4export.log" 2>&1) || { log "FATAL lean4export build"; exit 1; }
co https://github.com/robsimmons/nanoda_lib.git "$T/nanoda" "$NANODA_COMMIT"
cargo build --release --locked --quiet --manifest-path "$T/nanoda/Cargo.toml" > "$OUT/build-nanoda.log" 2>&1 || { log "FATAL nanoda build"; exit 1; }
[ -x "$T/bin/landrun" ] || GOBIN="$T/bin" CGO_ENABLED=0 go install "github.com/zouuup/landrun/cmd/landrun@$LANDRUN_COMMIT" > "$OUT/build-landrun.log" 2>&1
for b in "$T/comparator/.lake/build/bin/comparator" "$T/lean4export/.lake/build/bin/lean4export" "$T/nanoda/target/release/nanoda_bin" "$T/bin/landrun"; do
  [ -x "$b" ] || { log "FATAL missing $b"; exit 1; }; done
log "checkers built: comparator $COMPARATOR_COMMIT lean4export $L4E nanoda $NANODA_COMMIT landrun $LANDRUN_COMMIT"

# --- dependencies + Mathlib cache. The README says `lake update` then `lake exe cache get`; `lake update`
# may move dependencies off the committed manifest, so first try the committed manifest as is and fall
# back to `lake update` only if that fails (the manifest diff is kept either way).
cp lake-manifest.json "$OUT/lake-manifest.before.json"
/usr/bin/time -v lake exe cache get > "$OUT/cache-get.log" 2>&1; rc=$?; log "cache get (committed manifest) rc=$rc"
if [ $rc -ne 0 ]; then
  /usr/bin/time -v lake update > "$OUT/lake-update.log" 2>&1; log "FALLBACK lake update rc=$?"
  /usr/bin/time -v lake exe cache get > "$OUT/cache-get-2.log" 2>&1; log "cache get after update rc=$?"
fi
cp lake-manifest.json "$OUT/lake-manifest.after.json"
if cmp -s "$OUT/lake-manifest.before.json" lake-manifest.json; then log "manifest unchanged by lake update"; else log "WARNING manifest changed by lake update (see diff)"; diff "$OUT/lake-manifest.before.json" lake-manifest.json > "$OUT/lake-manifest.diff"; fi
git -C "$HOME/openai-math" status --porcelain > "$OUT/git-status-after-update.txt"

# --- comparator, toolchain binaries first on PATH (as in the Palomar script) ---
export PATH="$(lean --print-prefix)/bin:$PATH"
export COMPARATOR_LANDRUN="$T/bin/landrun" COMPARATOR_LEAN4EXPORT="$T/lean4export/.lake/build/bin/lean4export" COMPARATOR_NANODA="$T/nanoda/target/release/nanoda_bin" LEAN_ABORT_ON_PANIC=1
CMP="$T/comparator/.lake/build/bin/comparator"
for c in $CONFIGS; do
  cfg=ComparatorChallenges/$c.json; sha256sum "$cfg" "ComparatorChallenges/$c.lean" >> "$OUT/challenge-sha256.txt"
  for pass in published nanoda; do
    if [ $pass = nanoda ]; then jq '.enable_nanoda = true' "$cfg" > "$OUT/$c.nanoda.json"; use="$OUT/$c.nanoda.json"; else use=$cfg; fi
    log "RUN $c $pass"
    s=$(date +%s)
    /usr/bin/time -v lake env "$CMP" "$use" > "$OUT/$c.$pass.log" 2>&1; rc=$?
    secs=$(( $(date +%s) - s )); rss=$(awk -F': ' '/Maximum resident/{print $2}' "$OUT/$c.$pass.log" | tail -1)
    ok=$(grep -cxF 'Your solution is okay!' "$OUT/$c.$pass.log")
    echo "$c $pass rc=$rc okay=$ok seconds=$secs maxrss_kb=$rss" | tee -a "$OUT/results.txt"
    log "DONE $c $pass rc=$rc okay=$ok ${secs}s"
  done
done
du -sh .lake "$HOME/openai-math/lean/.lake/packages" > "$OUT/disk.txt" 2>&1
log "ALL DONE"
touch "$OUT/ALL.DONE"
