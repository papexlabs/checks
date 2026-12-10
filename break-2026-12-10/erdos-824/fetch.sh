#!/bin/sh
# Fetch the statement files used for the Erdős 824 attempts, at fixed commits, into src/ under the current folder.
set -e
FC=https://raw.githubusercontent.com/google-deepmind/formal-conjectures/39ed548739e245ee8ac460a2ae0298a0efebd1fa
CL=https://raw.githubusercontent.com/daizisheng/erdos-824/b4b7099bb8ab9c1c7fc61dae18a73cdbe503fe5a
mkdir -p src/upstream src/claim/lean/Erdos824 src/claim/paper
curl -sfL $FC/FormalConjectures/ErdosProblems/824.lean -o src/upstream/824.lean
curl -sfL $CL/lean/Challenge.lean -o src/claim/lean/Challenge.lean
curl -sfL $CL/lean/Solution.lean -o src/claim/lean/Solution.lean
curl -sfL $CL/lean/Erdos824/Defs.lean -o src/claim/lean/Erdos824/Defs.lean
curl -sfL $CL/lean/comparator.json -o src/claim/lean/comparator.json
curl -sfL $CL/paper/erdos824.tex -o src/claim/paper/erdos824.tex
mkdir -p src/palomar
curl -sfL -A "Mozilla/5.0" https://data.palomar-registry.org/repositories/daizisheng/erdos-824.json -o src/palomar/repository.json
curl -sfL -A "Mozilla/5.0" https://data.palomar-registry.org/entries/PALOMAR-2026-10-11-000021-v1.json -o src/palomar/PALOMAR-2026-10-11-000021-v1.json
shasum -a 256 src/palomar/* src/upstream/824.lean src/claim/lean/Challenge.lean src/claim/lean/Solution.lean src/claim/lean/Erdos824/Defs.lean src/claim/lean/comparator.json src/claim/paper/erdos824.tex
