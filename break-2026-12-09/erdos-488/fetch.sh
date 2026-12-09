#!/bin/sh
# Fetch the three statement files at the commits this record used, into src/.
set -e
mkdir -p src/upstream src/gessel src/alicienn
curl -sfL https://raw.githubusercontent.com/google-deepmind/formal-conjectures/0cb682b5a0116c2b3d387e0edcfc0e5de5377534/FormalConjectures/ErdosProblems/488.lean -o src/upstream/488.lean
curl -sfL https://raw.githubusercontent.com/carlostoledo1891/erdos-488-lean/d5aaeda332b1/Challenge.lean -o src/gessel/Challenge.lean
curl -sfL https://raw.githubusercontent.com/Alicienn/erdos-488-lean/96b5360fc220/Challenge.lean -o src/alicienn/Challenge.lean
shasum -a 256 src/upstream/488.lean src/gessel/Challenge.lean src/alicienn/Challenge.lean
