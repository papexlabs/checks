#!/bin/sh
# Check Attack146.lean and Control146.lean inside the built claim project; save what Lean prints.
# usage (from this folder): ./run-lean.sh <path to the openai/ten-proofs clone @ 94bc0feb6a9f, built>
set -u
repo="$1"; here="$(pwd)"
cp Attack146.lean Control146.lean "$repo/"
cd "$repo"
lake env lean Attack146.lean > "$here/out/lean-attack.txt" 2>&1; echo "exit $?" >> "$here/out/lean-attack.txt"
lake env lean Control146.lean > "$here/out/lean-control.txt" 2>&1; echo "exit $?" >> "$here/out/lean-control.txt"
