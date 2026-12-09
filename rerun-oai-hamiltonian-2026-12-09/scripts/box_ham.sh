#!/bin/bash
# box_ham.sh : runs ON the rented box (started detached by launch.sh). Papex Labs re-run of 9 Dec 2026 of the
# Lean proof OpenAI links for "Circuit lower bounds for Hamiltonian cycle and the permanent" (openai/math 3344da59,
# lean/OAI/Computability/VPVNP/Separation.lean, theorem OAI.Computability.VPVNP.corollary12). OpenAI ships no
# Comparator challenge for this theorem, so there is no statement match; we print the statement instead.
# Steps: 1 build per OpenAI's README (lake update; lake exe cache get; lake build of the module);
#        2 Check.lean: #check, #print axioms, #print of the definitions used;
#        3 lean4export of the theorem (same declaration list Comparator exports, with this theorem);
#        4 nanoda 7aa17cf6 on that export (Comparator's nanoda config; ulimit -s unlimited);
#        5 leanchecker (Lean's own replay tool, from the toolchain): the module's own declarations, then --fresh
#          (every declaration the module depends on, Mathlib included), each with a time limit.
# Tool pins are the 24 Nov audit's (papexlabs/checks audit-oai-math-2026-11-24, december/box_main.sh).
set -uo pipefail
OAI_COMMIT=3344da59991ed94f9ba711217b29c1d760badfa6
NANODA_NEW=7aa17cf6d5aca6a298db935f5a317076db2d1e25   # ammkrn/nanoda_lib master, 30 Nov 2026 (v0.4.33)
L4E=076e8e57707e813375e8f9da8bf989799ace9680           # lean4export tag v4.34.0 (no v4.34.1 tag exists)
MOD=OAI.Computability.VPVNP.Separation
THM=OAI.Computability.VPVNP.corollary12
FRESH_LIMIT=${FRESH_LIMIT:-14400}                     # 4 h for leanchecker --fresh (on-demand budget)
OUT=$HOME/out; T=$HOME/tools; mkdir -p "$OUT" "$T" "$HOME/exp"
log() { echo "$(date -u +%FT%TZ) $*" | tee -a "$OUT/progress.log"; }
export PATH=$HOME/.elan/bin:$HOME/.cargo/bin:$PATH
log "START host_type=$(cat /opt/itype 2>/dev/null) nproc=$(nproc) mem=$(free -g | awk 'NR==2{print $2}')G"
[ -x "$HOME/.elan/bin/elan" ] || curl -sSf https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh | sh -s -- -y --default-toolchain none > /dev/null
[ -x "$HOME/.cargo/bin/cargo" ] || curl -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal > /dev/null
log "tools: $(elan --version) | $(cargo --version)"

git clone -q --filter=blob:none --no-checkout https://github.com/openai/math.git "$HOME/openai-math"
git -C "$HOME/openai-math" sparse-checkout set lean
git -C "$HOME/openai-math" checkout -q "$OAI_COMMIT"
[ "$(git -C "$HOME/openai-math" rev-parse HEAD)" = "$OAI_COMMIT" ] || { log "FATAL wrong commit"; exit 1; }
P=$HOME/openai-math/lean; cd "$P"
TOOLCHAIN=$(tr -d '[:space:]' < lean-toolchain); log "repo $OAI_COMMIT toolchain $TOOLCHAIN"
sha256sum OAI/Computability/VPVNP/Separation.lean OAI/Computability/VPVNP/SeparationConsequences.lean \
  OAI/Computability/VPVNP/Hamiltonian.lean OAI/Computability/VPVNP/PermanentPadding.lean \
  OAI/Computability/VPVNP/CircuitSize.lean OAI/Computability/VPVNP/Circuits.lean lean-toolchain lake-manifest.json > "$OUT/source-sha256.txt"

co() { git clone -q --filter=blob:none "$1" "$2"; git -C "$2" fetch -q --depth 1 origin "$3"; git -C "$2" checkout -q --detach "$3"; }
co https://github.com/leanprover/lean4export.git "$T/lean4export" "$L4E"
(cd "$T/lean4export" && lake "+$TOOLCHAIN" build lean4export > "$OUT/build-lean4export.log" 2>&1) || { log "FATAL lean4export build"; exit 1; }
co https://github.com/ammkrn/nanoda_lib.git "$T/nanoda" "$NANODA_NEW"
cargo build --release --locked --quiet --manifest-path "$T/nanoda/Cargo.toml" > "$OUT/build-nanoda.log" 2>&1 || { log "FATAL nanoda build"; exit 1; }
L4EB=$T/lean4export/.lake/build/bin/lean4export; NB=$T/nanoda/target/release/nanoda_bin
log "checkers built: lean4export $L4E nanoda $NANODA_NEW"

# ---- 1. build, as OpenAI's README says (lake update; lake exe cache get), then the module ----
cp lake-manifest.json "$OUT/lake-manifest.before.json"
/usr/bin/time -v lake update > "$OUT/lake-update.log" 2>&1; rc=$?; log "lake update rc=$rc"
if cmp -s "$OUT/lake-manifest.before.json" lake-manifest.json; then log "manifest unchanged by lake update"
else diff "$OUT/lake-manifest.before.json" lake-manifest.json > "$OUT/lake-manifest.diff"; log "WARNING manifest changed by lake update"; fi
[ $rc -eq 0 ] || { log "FATAL lake update"; exit 1; }
/usr/bin/time -v lake exe cache get > "$OUT/cache-get.log" 2>&1; log "cache get rc=$?"
export PATH="$(lean --print-prefix)/bin:$PATH"
{
  echo "date_utc: $(date -u +%FT%TZ)"; echo "type: $(cat /opt/itype 2>/dev/null) ami: $(cat /opt/ami 2>/dev/null) nproc: $(nproc) mem_gb: $(free -g | awk 'NR==2{print $2}')"
  echo "kernel: $(uname -srvm)"; echo "os: $(. /etc/os-release; echo "$PRETTY_NAME")"
  echo "openai_math: $(git -C "$HOME/openai-math" rev-parse HEAD) lean-toolchain $TOOLCHAIN"
  echo "lean: $(lean --version)"; echo "lake: $(lake --version)"
  echo "leanchecker: $(command -v leanchecker)"
  echo "lean4export: $(git -C "$T/lean4export" remote get-url origin) $(git -C "$T/lean4export" rev-parse HEAD); built with +$TOOLCHAIN"
  echo "nanoda: $(git -C "$T/nanoda" remote get-url origin) $(git -C "$T/nanoda" rev-parse HEAD) $(grep -m1 '^version' "$T/nanoda/Cargo.toml")"
  echo "rust: $(rustc --version)"; echo "elan: $(elan --version)"
  echo "binaries_sha256:"; sha256sum "$L4EB" "$NB" "$(command -v leanchecker)" "$(command -v lean)" | sed 's/^/  /'
} > "$OUT/versions.txt" 2>&1
log "versions recorded"
log "BUILD $MOD start"
/usr/bin/time -v lake build "$MOD" > "$OUT/build-module.log" 2>&1; rc=$?
log "BUILD $MOD rc=$rc built_lines=$(grep -c 'Built ' "$OUT/build-module.log") $(grep -m1 '^Build completed' "$OUT/build-module.log")"
[ $rc -eq 0 ] || { log "FATAL build"; touch "$OUT/JOB.DONE"; exit 1; }
git -C "$HOME/openai-math" status --porcelain > "$OUT/git-status-after-build.txt"

# ---- 5b. start leanchecker --fresh now (it runs alone on one core; the other steps run beside it) ----
( s=$(date +%s); /usr/bin/time -v timeout "$FRESH_LIMIT" lake env leanchecker --fresh "$MOD" > "$OUT/leanchecker-fresh.log" 2>&1; rc=$?
  echo "rc=$rc seconds=$(( $(date +%s) - s )) limit_s=$FRESH_LIMIT" > "$OUT/leanchecker-fresh.result"
  log "leanchecker --fresh $MOD rc=$rc ($(( $(date +%s) - s )) s; 124 = time limit, not a verdict)" ) &
FRESH=$!

# ---- 2. print the statement, axioms and definitions ----
/usr/bin/time -v lake env lean "$HOME/Check.lean" > "$OUT/check.log" 2>&1; log "Check.lean rc=$?"
sha256sum "$HOME/Check.lean" >> "$OUT/source-sha256.txt"

# ---- 3. export (Comparator's declaration list for VPVNP, with this theorem in place of vp_ne_vnp) ----
DECLS="Nat String String.mk Char Quot Quot.mk Quot.lift Quot.ind $THM propext Quot.sound Classical.choice Nat.add Nat.sub Nat.mul Nat.pow Nat.gcd Nat.div Nat.mod Nat.beq Nat.ble Nat.land Nat.lor Nat.xor Nat.shiftLeft Nat.shiftRight String.ofList Char.ofNat List eagerReduce"
echo "lake env $L4EB $MOD -- $DECLS > \$HOME/exp/ham.export" > "$OUT/export.command"
/usr/bin/time -v lake env "$L4EB" "$MOD" -- $DECLS > "$HOME/exp/ham.export" 2> "$OUT/export.log"; rc=$?
EB=$(stat -c %s "$HOME/exp/ham.export"); EL=$(wc -l < "$HOME/exp/ham.export"); EH=$(sha256sum "$HOME/exp/ham.export" | cut -d' ' -f1)
echo "rc=$rc export_bytes=$EB export_lines=$EL export_sha256=$EH" > "$OUT/export.result"; log "export rc=$rc $EB bytes $EL lines sha256 $EH"

# ---- 4. nanoda on the export: Comparator's config; if a worker thread overflows, once more with a 1 GiB worker stack ----
cat > "$OUT/nanoda.json" <<J
{"export_file_path":"$HOME/exp/ham.export","nat_extension":true,"permitted_axioms":["propext","Quot.sound","Classical.choice"],"string_extension":true,"unpermitted_axiom_hard_error":true,"use_stdin":false}
J
s=$(date +%s); ( ulimit -s unlimited; exec /usr/bin/time -v timeout 10800 "$NB" "$OUT/nanoda.json" ) > "$OUT/nanoda.log" 2>&1; rc=$?
echo "rc=$rc seconds=$(( $(date +%s) - s ))" > "$OUT/nanoda.result"; log "nanoda rc=$rc ($(( $(date +%s) - s )) s)"
if [ $rc -ne 0 ] && grep -q "has overflowed its stack" "$OUT/nanoda.log"; then
  jq '.stack_size_bytes = 1073741824' "$OUT/nanoda.json" > "$OUT/nanoda-bigworker.json"
  s=$(date +%s); ( ulimit -s unlimited; exec /usr/bin/time -v timeout 10800 "$NB" "$OUT/nanoda-bigworker.json" ) > "$OUT/nanoda-bigworker.log" 2>&1; rc=$?
  echo "rc=$rc seconds=$(( $(date +%s) - s ))" > "$OUT/nanoda-bigworker.result"; log "nanoda 1 GiB worker stack rc=$rc ($(( $(date +%s) - s )) s)"
fi

# ---- 5a. leanchecker on the module's own declarations ----
timeout 60 leanchecker --help > "$OUT/leanchecker-help.txt" 2>&1
s=$(date +%s); /usr/bin/time -v timeout 7200 lake env leanchecker "$MOD" > "$OUT/leanchecker-module.log" 2>&1; rc=$?
echo "rc=$rc seconds=$(( $(date +%s) - s ))" > "$OUT/leanchecker-module.result"; log "leanchecker $MOD rc=$rc ($(( $(date +%s) - s )) s)"
touch "$OUT/MAIN.DONE"
wait "$FRESH"
sudo dmesg -T 2>/dev/null | grep -iE "out of memory|killed process|oom" > "$OUT/dmesg-oom.txt"
du -sh "$P/.lake" > "$OUT/disk.txt" 2>/dev/null
log "JOB DONE"; touch "$OUT/JOB.DONE"
sudo shutdown -h +30 "papex hamiltonian re-run finished" > /dev/null 2>&1
