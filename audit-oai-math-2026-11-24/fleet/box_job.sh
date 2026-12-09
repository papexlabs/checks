#!/bin/bash
# box_job.sh NAME "JOB JOB ..." : runs ON one fleet box (detached). Independent Comparator rerun of
# openai/math @ 3344da59 for the given jobs (CONFIG:published = config as shipped; CONFIG:nanoda = same config
# with enable_nanoda forced true, the Palomar registry's bar; WAIT = wait until all running jobs end).
# Setup as in round 2/3 of 25 Nov: checkers at the Palomar pins used by anthropics/formal-math
# (.github/scripts/comparator-check.sh, Apache-2.0); `lake update` as the repository's README says (applies the
# compatibility patches; the manifest is compared before/after); `lake exe cache get`; recorded deviation:
# the packages' C static libraries are built OUTSIDE the sandbox because landrun refuses `cc`.
# Jobs are pipelined: the next job starts once the previous one has finished both sandboxed builds, so builds
# never overlap while the long single-threaded post-build steps run in parallel.
# At the end: out/JOB.DONE, then the box terminates itself after 20 minutes (time for the final pull).
set -uo pipefail
NAME=$1; JOBS=$2
OAI_COMMIT=3344da59991ed94f9ba711217b29c1d760badfa6
COMPARATOR_COMMIT=575674928e239f5bc452aab72d1dd7b0f1326494
NANODA_COMMIT=68d5ca9db226849b41a6fff59d796ff19d0a8840
LANDRUN_COMMIT=811cfff51ceaf3d9843708aa6d22e9b84ccac8b4
L4E=076e8e57707e813375e8f9da8bf989799ace9680   # lean4export tag v4.34.0 (no v4.34.1 tag exists)
NANODA_LIMIT=${NANODA_LIMIT:-108000}            # 30 h per nanoda job
OUT=$HOME/out; T=$HOME/tools; mkdir -p "$OUT" "$T/bin"
log() { echo "$(date -u +%FT%TZ) [$NAME] $*" | tee -a "$OUT/progress.log"; }
export PATH=$HOME/.elan/bin:$HOME/.cargo/bin:/usr/local/go/bin:$PATH

log "START host=$(hostname) type=$(cat /opt/itype 2>/dev/null) nproc=$(nproc) mem=$(free -g | awk 'NR==2{print $2}')G kernel=$(uname -r) jobs: $JOBS"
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
cd "$HOME/openai-math/lean"
TOOLCHAIN=$(tr -d '[:space:]' < lean-toolchain); log "repo $OAI_COMMIT toolchain $TOOLCHAIN"

co() { [ -d "$2/.git" ] || git clone -q --filter=blob:none "$1" "$2"; git -C "$2" fetch -q --depth 1 origin "$3"; git -C "$2" checkout -q --detach "$3"; }
co https://github.com/leanprover/comparator.git "$T/comparator" "$COMPARATOR_COMMIT"
(cd "$T/comparator" && lake build comparator > "$OUT/build-comparator.log" 2>&1) || { log "FATAL comparator build"; exit 1; }
co https://github.com/leanprover/lean4export.git "$T/lean4export" "$L4E"
(cd "$T/lean4export" && lake "+$TOOLCHAIN" build lean4export > "$OUT/build-lean4export.log" 2>&1) || { log "FATAL lean4export build"; exit 1; }
co https://github.com/robsimmons/nanoda_lib.git "$T/nanoda" "$NANODA_COMMIT"
cargo build --release --locked --quiet --manifest-path "$T/nanoda/Cargo.toml" > "$OUT/build-nanoda.log" 2>&1 || { log "FATAL nanoda build"; exit 1; }
[ -x "$T/bin/landrun" ] || GOBIN="$T/bin" CGO_ENABLED=0 go install "github.com/zouuup/landrun/cmd/landrun@$LANDRUN_COMMIT" > "$OUT/build-landrun.log" 2>&1
for b in "$T/comparator/.lake/build/bin/comparator" "$T/lean4export/.lake/build/bin/lean4export" "$T/nanoda/target/release/nanoda_bin" "$T/bin/landrun"; do
  [ -x "$b" ] || { log "FATAL missing $b"; exit 1; }; done
log "checkers built: comparator $COMPARATOR_COMMIT lean4export $L4E nanoda $NANODA_COMMIT landrun $LANDRUN_COMMIT"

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

export PATH="$(lean --print-prefix)/bin:$PATH"
export COMPARATOR_LANDRUN="$T/bin/landrun" COMPARATOR_LEAN4EXPORT="$T/lean4export/.lake/build/bin/lean4export" COMPARATOR_NANODA="$T/nanoda/target/release/nanoda_bin" LEAN_ABORT_ON_PANIC=1
CMP="$T/comparator/.lake/build/bin/comparator"

record() {  # <config> <pass> <logfile> <start-epoch> <rc>
  local secs rss ok
  secs=$(( $(date +%s) - $4 )); rss=$(awk -F': ' '/Maximum resident/{print $2}' "$3" | tail -1)
  ok=$(grep -cxF 'Your solution is okay!' "$3")
  echo "$1 $2 rc=$5 okay=$ok seconds=$secs maxrss_kb=$rss box=$NAME type=$(cat /opt/itype 2>/dev/null)" >> "$OUT/results.txt"
  log "DONE $1 $2 rc=$5 okay=$ok ${secs}s"
}
start_job() {  # <config> <pass>
  local c=$1 pass=$2 f=$OUT/$1.$2.log use n
  sha256sum "ComparatorChallenges/$c.json" "ComparatorChallenges/$c.lean" >> "$OUT/challenge-sha256.txt"
  if [ "$pass" = nanoda ]; then jq '.enable_nanoda = true' "ComparatorChallenges/$c.json" > "$OUT/$c.nanoda.json"; use=$OUT/$c.nanoda.json
  else use=ComparatorChallenges/$c.json; fi
  : > "$f"; log "RUN $c $pass"
  ( s=$(date +%s)
    if [ "$pass" = nanoda ]; then /usr/bin/time -v timeout "$NANODA_LIMIT" lake env "$CMP" "$use" > "$f" 2>&1; rc=$?
      [ "$rc" -eq 124 ] && log "TIMEOUT $c nanoda after ${NANODA_LIMIT}s"
    else /usr/bin/time -v lake env "$CMP" "$use" > "$f" 2>&1; rc=$?; fi
    record "$c" "$pass" "$f" "$s" "$rc" ) &
  sleep 5
  while true; do   # gate: both sandboxed builds finished, or the job already ended
    n=$(grep -c '^Build completed successfully' "$f" 2>/dev/null); n=${n:-0}
    [ "$n" -ge 2 ] && break
    grep -q 'Exit status:' "$f" 2>/dev/null && break
    sleep 20
  done
  log "builds of $c $pass finished"
}
for j in $JOBS; do
  if [ "$j" = WAIT ]; then log "WAIT for running jobs"; wait; continue; fi
  start_job "${j%%:*}" "${j#*:}"
done
wait
du -sh .lake .lake/packages > "$OUT/disk.txt" 2>&1
log "JOB DONE"; touch "$OUT/JOB.DONE"
sudo shutdown -h +20 "fleet box $NAME finished" > /dev/null 2>&1
