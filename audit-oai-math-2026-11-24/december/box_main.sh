#!/bin/bash
# box_main.sh NAME ROLE : runs ON one fleet2 box (detached; started by launch_one.sh). Dec 2026 additions to the
# Nov 2026 re-run of OpenAI's Comparator checks (openai/math @ 3344da59, toolchain leanprover/lean4:v4.34.1),
# asked for by the referee report of 2 Dec 2026:
#   ROLE negctl : Job A, negative controls through the November pipeline (same tool builds, same invocations as
#                 fleet/box_job.sh "published" and fleet/bigstack.sh "nanoda", via run_cmp.sh), plus the Job B
#                 sanity check (current nanoda on Hirsch, which the November nanoda accepted).
#   ROLE nanoda : Job B, current nanoda (ammkrn/nanoda_lib master 7aa17cf6) on LinearProgramming,
#                 MultitapeWeakETH and ArithmeticHierarchy, where nanoda 68d5ca9 gave no verdict in November.
# Setup is fleet/box_job.sh's (checkers at the November pins, `lake update`, `lake exe cache get`, C static libraries
# built outside the sandbox because landrun refuses `cc`), plus a second nanoda build and a version record.
# At the end: out/JOB.DONE, then the box shuts down (= terminates) after 20 minutes.
set -uo pipefail
NAME=$1; ROLE=$2
OAI_COMMIT=3344da59991ed94f9ba711217b29c1d760badfa6
COMPARATOR_COMMIT=575674928e239f5bc452aab72d1dd7b0f1326494
NANODA_OLD=68d5ca9db226849b41a6fff59d796ff19d0a8840   # robsimmons/nanoda_lib, the November pin (anthropics/formal-math script)
NANODA_NEW=7aa17cf6d5aca6a298db935f5a317076db2d1e25   # ammkrn/nanoda_lib master, 30 Nov 2026 (v0.4.33), includes the issue #55 fixes
LANDRUN_COMMIT=811cfff51ceaf3d9843708aa6d22e9b84ccac8b4
L4E=076e8e57707e813375e8f9da8bf989799ace9680           # lean4export tag v4.34.0 (no v4.34.1 tag exists)
OUT=$HOME/out; T=$HOME/tools; mkdir -p "$OUT" "$T/bin"
export NAME
log() { echo "$(date -u +%FT%TZ) [$NAME] $*" | tee -a "$OUT/progress.log"; }
export PATH=$HOME/.elan/bin:$HOME/.cargo/bin:/usr/local/go/bin:$PATH

log "START role=$ROLE host=$(hostname) type=$(cat /opt/itype 2>/dev/null) nproc=$(nproc) mem=$(free -g | awk 'NR==2{print $2}')G kernel=$(uname -r)"
[ -x "$HOME/.elan/bin/elan" ] || curl -sSf https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh | sh -s -- -y --default-toolchain none > /dev/null
[ -x /usr/local/go/bin/go ] || curl -sSfL https://go.dev/dl/go1.24.4.linux-arm64.tar.gz | sudo tar -C /usr/local -xz
[ -x "$HOME/.cargo/bin/cargo" ] || curl -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal > /dev/null
log "tools: $(elan --version) | $(go version) | $(cargo --version)"

if [ ! -d "$HOME/openai-math/.git" ]; then
  git clone -q --filter=blob:none --no-checkout https://github.com/openai/math.git "$HOME/openai-math"
  git -C "$HOME/openai-math" sparse-checkout set lean
  git -C "$HOME/openai-math" checkout -q "$OAI_COMMIT"
fi
[ "$(git -C "$HOME/openai-math" rev-parse HEAD)" = "$OAI_COMMIT" ] || { log "FATAL wrong commit"; exit 1; }
P=$HOME/openai-math/lean
cd "$P"
TOOLCHAIN=$(tr -d '[:space:]' < lean-toolchain); log "repo $OAI_COMMIT toolchain $TOOLCHAIN"

co() { [ -d "$2/.git" ] || git clone -q --filter=blob:none "$1" "$2"; git -C "$2" fetch -q --depth 1 origin "$3"; git -C "$2" checkout -q --detach "$3"; }
co https://github.com/leanprover/comparator.git "$T/comparator" "$COMPARATOR_COMMIT"
(cd "$T/comparator" && lake build comparator > "$OUT/build-comparator.log" 2>&1) || { log "FATAL comparator build"; exit 1; }
co https://github.com/leanprover/lean4export.git "$T/lean4export" "$L4E"
(cd "$T/lean4export" && lake "+$TOOLCHAIN" build lean4export > "$OUT/build-lean4export.log" 2>&1) || { log "FATAL lean4export build"; exit 1; }
co https://github.com/ammkrn/nanoda_lib.git "$T/nanoda-new" "$NANODA_NEW"
cargo build --release --locked --quiet --manifest-path "$T/nanoda-new/Cargo.toml" > "$OUT/build-nanoda-new.log" 2>&1 || { log "FATAL nanoda-new build"; exit 1; }
BINS="$T/comparator/.lake/build/bin/comparator $T/lean4export/.lake/build/bin/lean4export $T/nanoda-new/target/release/nanoda_bin $T/bin/landrun"
if [ "$ROLE" = negctl ]; then
  co https://github.com/robsimmons/nanoda_lib.git "$T/nanoda-old" "$NANODA_OLD"
  cargo build --release --locked --quiet --manifest-path "$T/nanoda-old/Cargo.toml" > "$OUT/build-nanoda-old.log" 2>&1 || { log "FATAL nanoda-old build"; exit 1; }
  BINS="$BINS $T/nanoda-old/target/release/nanoda_bin"
fi
[ -x "$T/bin/landrun" ] || GOBIN="$T/bin" CGO_ENABLED=0 go install "github.com/zouuup/landrun/cmd/landrun@$LANDRUN_COMMIT" > "$OUT/build-landrun.log" 2>&1
for b in $BINS; do [ -x "$b" ] || { log "FATAL missing $b"; exit 1; }; done
log "checkers built: comparator $COMPARATOR_COMMIT lean4export $L4E nanoda-new $NANODA_NEW $([ "$ROLE" = negctl ] && echo "nanoda-old $NANODA_OLD ")landrun $LANDRUN_COMMIT"
NNEW=$T/nanoda-new/target/release/nanoda_bin; NOLD=$T/nanoda-old/target/release/nanoda_bin

cp lake-manifest.json "$OUT/lake-manifest.before.json"
/usr/bin/time -v lake update > "$OUT/lake-update.log" 2>&1; rc=$?; log "lake update rc=$rc"
grep -E "applied compatibility patch|already applied|patch verified" "$OUT/lake-update.log" > "$OUT/patches.txt"
log "patch lines: $(wc -l < "$OUT/patches.txt")"
if cmp -s "$OUT/lake-manifest.before.json" lake-manifest.json; then log "manifest unchanged by lake update"
else diff "$OUT/lake-manifest.before.json" lake-manifest.json > "$OUT/lake-manifest.diff"; log "WARNING manifest changed by lake update"; fi
[ $rc -eq 0 ] || { log "FATAL lake update"; exit 1; }
/usr/bin/time -v lake exe cache get > "$OUT/cache-get.log" 2>&1; log "cache get rc=$?"
sudo DEBIAN_FRONTEND=noninteractive apt-get -qq install -y libgmp-dev > /dev/null 2>&1; log "libgmp-dev rc=$?"
for f in .lake/packages/*/lakefile.lean; do
  p=$(basename "$(dirname "$f")")
  for l in $(grep -o -E '^extern_lib +[A-Za-z0-9_]+' "$f" | awk '{print $2}'); do echo "$p/$l"; done
done > "$OUT/extern-libs.txt"
while read -r t; do
  /usr/bin/time -v lake build "$t:static" >> "$OUT/ffi-build.log" 2>&1; log "prebuilt $t:static rc=$?"
done < "$OUT/extern-libs.txt"
git -C "$HOME/openai-math" status --porcelain > "$OUT/git-status.txt"
sha256sum ComparatorChallenges/{Hirsch,LinearProgramming,MultitapeWeakETH,ArithmeticHierarchy}.{json,lean} > "$OUT/challenge-sha256.txt"

# ---- version record (for publication) ----
{
  echo "date_utc: $(date -u +%FT%TZ)"; echo "box: $NAME role=$ROLE type=$(cat /opt/itype 2>/dev/null) ami=$(cat /opt/ami 2>/dev/null) nproc=$(nproc) mem_gb=$(free -g | awk 'NR==2{print $2}')"
  echo "kernel: $(uname -srvm)"; echo "os: $(. /etc/os-release; echo "$PRETTY_NAME")"; echo "tmp_fs: $(findmnt -no FSTYPE -T /tmp)"
  echo "openai_math: $(git -C "$HOME/openai-math" rev-parse HEAD) lean-toolchain $TOOLCHAIN"
  echo "project_lean: $(lean --version)"
  echo "comparator: $(git -C "$T/comparator" remote get-url origin) $(git -C "$T/comparator" rev-parse HEAD); built with $(cat "$T/comparator/lean-toolchain") = the Lean version of the kernel inside the comparator binary: $(cd "$T/comparator" && lean --version)"
  echo "lean4export: $(git -C "$T/lean4export" remote get-url origin) $(git -C "$T/lean4export" rev-parse HEAD); built with +$TOOLCHAIN"
  echo "nanoda_new: $(git -C "$T/nanoda-new" remote get-url origin) $(git -C "$T/nanoda-new" rev-parse HEAD) version $(grep -m1 '^version' "$T/nanoda-new/Cargo.toml")"
  [ "$ROLE" = negctl ] && echo "nanoda_old: $(git -C "$T/nanoda-old" remote get-url origin) $(git -C "$T/nanoda-old" rev-parse HEAD) version $(grep -m1 '^version' "$T/nanoda-old/Cargo.toml")"
  echo "landrun: github.com/zouuup/landrun/cmd/landrun@$LANDRUN_COMMIT"
  echo "rust: $(rustc --version) | $(cargo --version)"; echo "go: $(go version)"; echo "elan: $(elan --version)"
  echo "binaries_sha256:"; sha256sum $BINS | sed 's/^/  /'
  echo "process_accounting: $(sudo -n test -f /var/log/account/pacct && echo on || echo off)"
} > "$OUT/versions.txt" 2>&1
log "versions recorded"

gate() {  # LABEL : wait until both sandboxed builds of the run finished, or the run ended
  local f=$OUT/$1.log n
  sleep 5
  while true; do
    n=$(grep -c '^Build completed successfully' "$f" 2>/dev/null); n=${n:-0}
    [ "$n" -ge 2 ] && break
    [ -f "$OUT/$1.result" ] && grep -q "^seconds_total" "$OUT/$1.result" && break
    sleep 20
  done
  log "builds of $1 finished (or the run ended)"
}
RUN="bash $HOME/run_cmp.sh"

if [ "$ROLE" = negctl ]; then
  CFGS=$OUT/controls/configs
  # 1. in the project used for the real runs: positive control (published pass, as shipped), the Job B sanity
  #    check (current nanoda on Hirsch) and the November nanoda pass on Hirsch
  $RUN published A1.Hirsch.published ComparatorChallenges/Hirsch.json "$P" "$NOLD" old-68d5ca9 7200
  $RUN nanoda B0.Hirsch.nanoda-new ComparatorChallenges/Hirsch.json "$P" "$NNEW" new-7aa17cf6 7200
  $RUN nanoda A1.Hirsch.nanoda-old ComparatorChallenges/Hirsch.json "$P" "$NOLD" old-68d5ca9 7200
  # 2. a copy of the project; the control modules are written only into the copy
  log "copying $P to $HOME/lean-controls"
  cp -a "$P" "$HOME/lean-controls" || { log "FATAL copy"; exit 1; }
  python3 -I "$HOME/make_controls.py" "$HOME/lean-controls" "$HOME/controls-src" "$OUT/controls" >> "$OUT/progress.log" 2>&1 || { log "FATAL make_controls"; exit 1; }
  git -C "$HOME/openai-math" status --porcelain > "$OUT/git-status-after-copy.txt"
  C=$HOME/lean-controls
  $RUN published A1c.Hirsch.copy.published ComparatorChallenges/Hirsch.json "$C" "$NOLD" old-68d5ca9 7200
  for k in A2.stmt A2b.def A3.axiom A4.sorry A6.native; do
    $RUN published "$k.published" "$CFGS/$k.json" "$C" "$NOLD" old-68d5ca9 7200
    $RUN nanoda "$k.nanoda-old" "$CFGS/$k.json" "$C" "$NOLD" old-68d5ca9 7200
  done
  for k in A0.toy A5.kernel; do
    $RUN published "$k.published" "$CFGS/$k.json" "$C" "$NOLD" old-68d5ca9 7200
    $RUN nanoda "$k.nanoda-old" "$CFGS/$k.json" "$C" "$NOLD" old-68d5ca9 7200
    $RUN nanoda "$k.nanoda-new" "$CFGS/$k.json" "$C" "$NNEW" new-7aa17cf6 7200
  done
  git -C "$HOME/openai-math" status --porcelain > "$OUT/git-status-end.txt"
else
  # Job B: pipelined as in box_job.sh: the next run starts once the previous one finished both sandboxed builds
  for c in LinearProgramming MultitapeWeakETH ArithmeticHierarchy; do
    DIRECT_FALLBACK=1 NANODA_LIMIT=43200 $RUN nanoda "B.$c.nanoda-new" "ComparatorChallenges/$c.json" "$P" "$NNEW" new-7aa17cf6 0 &
    gate "B.$c.nanoda-new"
  done
  wait
  git -C "$HOME/openai-math" status --porcelain > "$OUT/git-status-end.txt"
fi
sudo dmesg -T 2>/dev/null | grep -iE "out of memory|killed process|oom" > "$OUT/dmesg-oom.txt"
sudo -n cat /var/log/account/pacct* 2>/dev/null | zstd -q -19 > "$OUT/pacct.zst"
du -sh "$P/.lake" "$HOME/lean-controls/.lake" > "$OUT/disk.txt" 2>/dev/null
log "JOB DONE"; touch "$OUT/JOB.DONE"
sudo shutdown -h +20 "fleet2 box $NAME finished" > /dev/null 2>&1
