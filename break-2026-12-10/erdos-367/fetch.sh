#!/bin/sh
# Fetch the statement files used for the Erdős 367 attempts, at fixed commits, into src/ under the current folder.
set -e
FC=https://raw.githubusercontent.com/google-deepmind/formal-conjectures
CL=https://raw.githubusercontent.com/mnn31/erdos-367-palomar
mkdir -p src/upstream src/pr8897 src/claim-9f8decc src/claim-bcf9ae1 src/palomar
curl -sfL $FC/39ed548739e245ee8ac460a2ae0298a0efebd1fa/FormalConjectures/ErdosProblems/367.lean -o src/upstream/367.lean
curl -sfL $FC/39ed548739e245ee8ac460a2ae0298a0efebd1fa/FormalConjectures/Wikipedia/ABC.lean -o src/upstream/ABC.lean
curl -sfL $FC/0c2708565857ff38ea0d2be50e7898a569f88364/FormalConjectures/ErdosProblems/367.lean -o src/pr8897/367.lean
for c in 9f8decc54a5d0697f7b6d6a92c547a429c02cb19:claim-9f8decc bcf9ae18bedad3d86c31417c0e99a2101e365e4c:claim-bcf9ae1; do
  for f in Challenge.lean Solution.lean comparator.json README.md; do curl -sfL $CL/${c%%:*}/$f -o src/${c##*:}/$f; done
done
curl -sfL -A "Mozilla/5.0" https://data.palomar-registry.org/entries/PALOMAR-2026-12-09-000004-v1.json -o src/palomar/PALOMAR-2026-12-09-000004-v1.json
curl -sfL -A "Mozilla/5.0" https://data.palomar-registry.org/repositories/mnn31/erdos-367-palomar.json -o src/palomar/repository.json
shasum -a 256 src/upstream/*.lean src/pr8897/367.lean src/claim-*/* src/palomar/*
curl -sfL -A "Mozilla/5.0" https://oeis.org/A057521/b057521.txt -o src/b057521.txt
shasum -a 256 src/b057521.txt
# Round-two additions (referee): the abc theorem's new repository, and OEIS A360540 (cubefull part of n).
AB=https://raw.githubusercontent.com/mnn31/erdos-367-abc-palomar/5bedfdfb8b43f1647f3f7203bbcd271f40f1a0d5
mkdir -p src/abc-5bedfdf
for f in Challenge.lean Solution.lean comparator.json README.md Erdos367Abc/Defs.lean; do curl -sfL $AB/$f -o src/abc-5bedfdf/$(echo $f | tr / _); done
shasum -a 256 src/abc-5bedfdf/*
curl -sfL -A "Mozilla/5.0" https://oeis.org/A360540/b360540.txt -o src/b360540.txt
shasum -a 256 src/b360540.txt
