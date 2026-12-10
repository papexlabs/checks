#!/bin/sh
# Usage: run-attack.sh <built project folder> <Lean check file> <output file>
# Copies the check file into the project folder, runs `lake env lean` on it there, and writes what Lean printed,
# unedited except that the local project folder name is replaced by <project>. Prints Lean's exit code last.
P=$(cd "$1" && pwd); F="$2"; O="$3"; B=$(basename "$F")
cp "$F" "$P/$B"
( cd "$P" && lake env lean "$B" > "$O.raw" 2>&1; echo "lean exit code: $?" >> "$O.raw" )
sed "s#$P#<project>#g" "$O.raw" > "$O" && rm -f "$O.raw"
cat "$O"
