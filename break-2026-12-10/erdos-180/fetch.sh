#!/bin/sh
# Fetch the statement files at the commits this attempt used, into src/.
# Upstream: google-deepmind/formal-conjectures main of 2026-12-09 (39ed548739e245ee8ac460a2ae0298a0efebd1fa).
# Claim: openai/ten-proofs @ 94bc0feb6a9ff12c7d31d6de640a725c9d43d2b6.
set -e
mkdir -p src/upstream src/claim
curl -sfL https://raw.githubusercontent.com/google-deepmind/formal-conjectures/39ed548739e245ee8ac460a2ae0298a0efebd1fa/FormalConjectures/ErdosProblems/180.lean -o src/upstream/180.lean
curl -sfL https://raw.githubusercontent.com/openai/ten-proofs/94bc0feb6a9ff12c7d31d6de640a725c9d43d2b6/ComparatorChallenges/J_CompactnessConjecture.lean -o src/claim/J_CompactnessConjecture.lean
curl -sfL https://raw.githubusercontent.com/openai/ten-proofs/94bc0feb6a9ff12c7d31d6de640a725c9d43d2b6/ComparatorChallenges/J_CompactnessConjecture.json -o src/claim/J_CompactnessConjecture.json
shasum -a 256 src/upstream/* src/claim/*
