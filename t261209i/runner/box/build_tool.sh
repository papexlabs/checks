#!/bin/bash
# build_tool.sh KIND COMMIT DEST [ARG] : runs as root on a chk1 box (called by job.py under a lock). Builds one
# checker tool from its upstream repository at a pinned commit (trusted upstream code, never a claim's code).
#   comparator  COMMIT DIR            leanprover/comparator, `lake build comparator` with its own lean-toolchain
#   lean4export COMMIT DIR TOOLCHAIN  leanprover/lean4export, `lake +TOOLCHAIN build lean4export`
#   nanoda      COMMIT BINPATH REPO   nanoda_lib, `cargo build --release --locked`, binary copied to BINPATH
set -uo pipefail
export HOME=/root CARGO_HOME=/root/.cargo RUSTUP_HOME=/root/.rustup ELAN_HOME=/opt/elan PATH=/opt/elan/bin:/root/.cargo/bin:/usr/local/go/bin:$PATH
KIND=$1; COMMIT=$2; DEST=$3; ARG=${4:-}
co() { [ -d "$2/.git" ] || git clone -q --filter=blob:none "$1" "$2"; git -C "$2" fetch -q --depth 1 origin "$3" && git -C "$2" checkout -q --detach "$3"; }
case "$KIND" in
  comparator)
    co https://github.com/leanprover/comparator.git "$DEST" "$COMMIT" || exit 1
    TC=$(tr -d '[:space:]' < "$DEST/lean-toolchain")
    elan toolchain install "$TC" > /dev/null 2>&1
    (cd "$DEST" && lake build comparator) ;;
  lean4export)
    co https://github.com/leanprover/lean4export.git "$DEST" "$COMMIT" || exit 1
    (cd "$DEST" && lake "+$ARG" build lean4export) ;;
  nanoda)
    SRC=/opt/chk1/src/nanoda-$COMMIT
    co "${ARG:-https://github.com/ammkrn/nanoda_lib.git}" "$SRC" "$COMMIT" || exit 1
    cargo build --release --locked --quiet --manifest-path "$SRC/Cargo.toml" && install -m 755 "$SRC/target/release/nanoda_bin" "$DEST" ;;
  landrun)
    export GOPATH=/root/go GOMODCACHE=/root/go/pkg/mod GOCACHE=/root/.cache/go-build
    D=/opt/chk1/src/landrun-$COMMIT; mkdir -p "$D"
    GOBIN="$D" CGO_ENABLED=0 go install "github.com/zouuup/landrun/cmd/landrun@$COMMIT" && install -m 755 "$D/landrun" "$DEST" ;;
  *) echo "unknown tool $KIND"; exit 1 ;;
esac
