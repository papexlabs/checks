#!/bin/sh
# Fetch the statement files used for the Erdős 583 attempts, at fixed commits, into src/ under the current folder.
set -e
FC=https://raw.githubusercontent.com/google-deepmind/formal-conjectures/39ed548739e245ee8ac460a2ae0298a0efebd1fa
CL=https://raw.githubusercontent.com/shaikidris/gallai-two-exception/5f4130a2e14b836cfaa86cad6ae59beb9768b9ea
mkdir -p src/upstream src/claim src/palomar
curl -sfL $FC/FormalConjectures/ErdosProblems/583.lean -o src/upstream/583.lean
curl -sfL $FC/FormalConjecturesForMathlib/Combinatorics/SimpleGraph/Decomposition.lean -o src/upstream/Decomposition.lean
for f in Challenge.lean Solution.lean comparator.json README.md; do curl -sfL $CL/$f -o src/claim/$f; done
curl -sfL -A "Mozilla/5.0" https://data.palomar-registry.org/entries/PALOMAR-2026-10-04-000006-v1.json -o src/palomar/PALOMAR-2026-10-04-000006-v1.json
shasum -a 256 src/upstream/*.lean src/claim/* src/palomar/*
