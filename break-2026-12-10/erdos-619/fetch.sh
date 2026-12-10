#!/bin/sh
# Fetch the statement files used for the Erdős 619 attempts, at fixed commits, into src/ under the current folder.
set -e
FC=https://raw.githubusercontent.com/google-deepmind/formal-conjectures
CL=https://raw.githubusercontent.com/nick-kuhn/erdos-619/7f65718b8c1019ecc24e6c9a6b04ec4c66a4e26f
mkdir -p src/upstream src/claim/Erdos
curl -sfL $FC/39ed548739e245ee8ac460a2ae0298a0efebd1fa/FormalConjectures/ErdosProblems/619.lean -o src/upstream/619-main-39ed5487.lean
curl -sfL $FC/1a9fbeebaa628fec9818216802298871c95b193c/FormalConjectures/ErdosProblems/619.lean -o src/upstream/619-first-1a9fbeeb.lean
curl -sfL $FC/0e4ee7afd68053cf188fbb43b0b36722d817298f/FormalConjectures/ErdosProblems/619.lean -o src/upstream/619-solved-0e4ee7af.lean
curl -sfL $CL/Challenge.lean -o src/claim/Challenge.lean
curl -sfL $CL/Erdos/FC.lean -o src/claim/Erdos/FC.lean
curl -sfL $CL/Erdos/Basic.lean -o src/claim/Erdos/Basic.lean
curl -sfL $CL/comparator/erdos_619.json -o src/claim/erdos_619.json
curl -sfL $CL/Solution.lean -o src/claim/Solution.lean
shasum -a 256 src/upstream/*.lean src/claim/Challenge.lean src/claim/Erdos/*.lean src/claim/erdos_619.json src/claim/Solution.lean
