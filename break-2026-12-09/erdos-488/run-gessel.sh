#!/bin/sh
# Usage: run-gessel.sh <built clone of Alicienn/erdos-488-lean @ 96b5360f> <clone of carlostoledo1891/erdos-488-lean @ d5aaeda3>
# Compiles the first claim's Challenge.lean (a byte-for-byte copy under the module name GesselChallenge),
# then checks AttackGessel.lean against it, both with the second claim's toolchain and Mathlib.
set -e
HERE=$(cd "$(dirname "$0")" && pwd); A=$1; G=$(cd "$2" && pwd); T=$(mktemp -d)
cp "$G/Challenge.lean" "$T/GesselChallenge.lean"
shasum -a 256 "$G/Challenge.lean" | cut -c1-64
cd "$A"
HERE="$HERE" T="$T" lake env sh -c 'cd "$T" && lean -o GesselChallenge.olean GesselChallenge.lean && LEAN_PATH="$LEAN_PATH:$T" lean "$HERE/AttackGessel.lean"'
