#!/bin/sh
# The formal-conjectures issues that PR #4715 closes: their creation dates and the problem wording they quote,
# and the date of their first comment that mentions the claim. Also the three commits of PR #4715.
for i in 382 407 409; do echo "=== issue #$i"
gh api repos/google-deepmind/formal-conjectures/issues/$i -q '.title + " | created " + .created_at + "\n" + .body'
echo "-- first comment:"
gh api repos/google-deepmind/formal-conjectures/issues/$i/comments -q '.[0] | .created_at + " " + (.body | split("\n")[0])'
done
echo "=== commits of PR #4715"
gh api repos/google-deepmind/formal-conjectures/pulls/4715 -q '"opened " + .created_at + ", merged " + .merged_at'
gh api repos/google-deepmind/formal-conjectures/pulls/4715/commits -q '.[] | .sha + " " + .commit.committer.date + " " + (.commit.message|split("\n")[0])'
echo "=== upstream main used"
gh api repos/google-deepmind/formal-conjectures/commits/39ed548739e245ee8ac460a2ae0298a0efebd1fa -q '.sha + " " + .commit.committer.date'
echo "=== edit history of the issue bodies"
for i in 382 407 409; do
gh api graphql -f query="{ repository(owner:\"google-deepmind\", name:\"formal-conjectures\") { issue(number:$i) { lastEditedAt userContentEdits(first:5){ totalCount nodes { editedAt diff } } } } }" -q '.data.repository.issue | "issue '$i': edits " + (.userContentEdits.totalCount|tostring) + "\n" + ([.userContentEdits.nodes[] | "-- version of " + .editedAt + "\n" + (.diff // "")] | join("\n"))'
done
