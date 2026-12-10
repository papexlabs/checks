#!/bin/sh
# Fetch the statement files at the commits this attempt used, into src/.
# Upstream: google-deepmind/formal-conjectures main of 2026-12-09 (39ed548739e245ee8ac460a2ae0298a0efebd1fa).
# Claim: openai/ten-proofs @ 94bc0feb6a9ff12c7d31d6de640a725c9d43d2b6.
set -e
mkdir -p src/upstream src/claim
curl -sfL https://raw.githubusercontent.com/google-deepmind/formal-conjectures/39ed548739e245ee8ac460a2ae0298a0efebd1fa/FormalConjectures/ErdosProblems/183.lean -o src/upstream/183.lean
curl -sfL https://raw.githubusercontent.com/google-deepmind/formal-conjectures/39ed548739e245ee8ac460a2ae0298a0efebd1fa/FormalConjecturesForMathlib/Combinatorics/SimpleGraph/EdgeColouring.lean -o src/upstream/$(basename FormalConjecturesForMathlib/Combinatorics/SimpleGraph/EdgeColouring.lean)
curl -sfL https://raw.githubusercontent.com/openai/ten-proofs/94bc0feb6a9ff12c7d31d6de640a725c9d43d2b6/ComparatorChallenges/I_MulticolorTriangleRamsey.lean -o src/claim/I_MulticolorTriangleRamsey.lean
curl -sfL https://raw.githubusercontent.com/openai/ten-proofs/94bc0feb6a9ff12c7d31d6de640a725c9d43d2b6/ComparatorChallenges/I_MulticolorTriangleRamsey.json -o src/claim/I_MulticolorTriangleRamsey.json
curl -sfL https://raw.githubusercontent.com/openai/ten-proofs/94bc0feb6a9ff12c7d31d6de640a725c9d43d2b6/MulticolorTriangleRamsey.lean -o src/claim/MulticolorTriangleRamsey.lean
shasum -a 256 src/upstream/* src/claim/*
