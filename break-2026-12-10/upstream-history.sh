#!/bin/sh
# Commits used and the history of the three upstream files; the pull request that added them.
gh api repos/openai/ten-proofs/commits/94bc0feb6a -q '"ten-proofs pinned: " + .sha + " " + .commit.committer.date'
gh api repos/openai/ten-proofs/commits/main -q '"ten-proofs main today: " + .sha'
echo "formal-conjectures main used: 39ed548739e245ee8ac460a2ae0298a0efebd1fa"
for n in 183 146 180; do echo "== history of FormalConjectures/ErdosProblems/$n.lean"
gh api "repos/google-deepmind/formal-conjectures/commits?path=FormalConjectures/ErdosProblems/$n.lean&sha=39ed548739e245ee8ac460a2ae0298a0efebd1fa&per_page=30" -q '.[] | .sha + " " + .commit.committer.date + " " + (.commit.message|split("\n")[0])'; done
echo "== pull request 4715 (added all three files)"
gh api repos/google-deepmind/formal-conjectures/pulls/4715 -q '"merged " + .merged_at + "\n" + .title + "\n" + .body'
