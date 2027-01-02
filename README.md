# Papex check records

Run records behind the "re-run" rows on [papex.org/ai-claims](https://papex.org/ai-claims).

Each row on that page links to two files here: a `result.json` (what was run, at which commit, with which tools, and what each tool answered) and a `progress.log` (the run as it happened). This repository holds those files and nothing else.

## What a record is, and what it is not

- A record is a measurement. A machine cloned a public repository at one commit, ran the commands that repository's own instructions give, and wrote down what the tools printed.
- It is not peer review, and it does not say that a claim is true or that a formal statement says what the announcement says.
- A crash, a time limit or a memory kill is recorded as "no answer". It is never recorded as a rejection.
- When the runner itself failed, that is the runner's fault and no row is shown for the claim until it has been run again.

## Two kinds of run

- **Comparator runs.** The repository ships a Comparator config. Comparator checks the solution against the repository's own Challenge file, checks the axioms against the config's list, and replays the proof in the Lean kernel and, where it ran, in nanoda (a second, separate kernel). "Statement match" and "axiom check" are read from Comparator's order of work; the kernel answers are Comparator's own lines.
- **Build runs.** The repository ships no Comparator config. The runner ran `lake build` and then `#print axioms` on the theorems the claim names. No statement was compared. A kernel replay is listed only where the repository's own instructions run `leanchecker`; without `--fresh` that replays one module's own declarations, with its imports loaded and not replayed.

Every place where the runner did something other than the repository's instructions is listed under `deviations` in the record.

## Layout

```
batch1/     the batch of 2 December 2026
batch1b/    3 December 2026: the claims the batch-1 runner itself spoiled, run again with a fixed runner
  NOTES*.md       what ran, what went wrong, what was changed
  summary*.md     one line per claim and per control set (`summary*.json` is the same as data)
  results/        the latest result per claim
  out/CLAIM.aN/   attempt N of a claim: result.json, progress.log, steps/ (one log per step)
  runner/box/     the scripts that ran on the machines, byte for byte (see "Runner files")
  SHA256SUMS            hashes of the files as published here
  ORIGINAL-SHA256SUMS   hashes of the files as written on the machines
```

```
bressan1/           3 December 2026: one claim (nitromannitol/Bressan-Mixing, three Comparator configs), same files as a batch; start at its README.md
t261204b/          4 December 2026: one claim (Dominik-O22/erdos424-density), run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md (the trigger's summary of the records) and PUBLIC-NOTES.md (what differs from the files written on the machines)
t261204d/           4 December 2026: five claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261206b/           6 December 2026: nine claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
tr261207/           7 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261207c/           7 December 2026: seven claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261208b/           8 December 2026: four claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
tr261209/           9 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261209c/           9 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261209d/           9 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
tr261205/           5 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
tr261206/           6 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
tr261208/           8 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261209b/           9 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261209f/           9 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261209g/           9 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261209i/           9 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261211b/           11 December 2026: four claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261212b/           12 December 2026: two claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261212e/           12 December 2026: four claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261212c/           12 December 2026: two claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
tr261211/           11 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261213b/           13 December 2026: three claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261214c/           14 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
tr261214/           14 December 2026: eight claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261215b/           15 December 2026: two claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261215c/           15 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261215d/           15 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
tr261216/           16 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261217c/           17 December 2026: two claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
tr261217/           17 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261217f/           17 December 2026: two claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
l261217a/           17 December 2026: four claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261217g/           17 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
tr261218/           18 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
l261217b/           17 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261218c/           18 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261218d/           18 December 2026: two claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261218e/           18 December 2026: two claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
tr261219/           19 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261219b/           19 December 2026: four claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
l261218a/           18 December 2026: two claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261219d/           19 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261220c/           20 December 2026: three claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
tr261221/           21 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261221c/           21 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261221g/           21 December 2026: seven claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
l261221a/           21 December 2026: four claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261221h/           21 December 2026: four claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261221e/           21 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
tr261222/           22 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261222b/           22 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261222c/           22 December 2026: three claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261222f/           22 December 2026: two claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
tr261223/           23 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261223c/           23 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
tr261224/           24 December 2026: two claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261224b/           24 December 2026: two claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261224c/           24 December 2026: two claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
tr261225/           25 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261219c/           19 December 2026: two claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261223b/           23 December 2026: two claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261215h/           15 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
l261222a/           22 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
l261219a/           19 December 2026: two claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261225c/           25 December 2026: two claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261210b/           10 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t261222h/           22 December 2026: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
l261225a/           25 December 2026: three claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
tr261226/           26 December 2026: six claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
tr261230/           30 December 2026: two claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
tr270101/           1 January 2027: four claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t270101b/           1 January 2027: seven claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t270101c/           1 January 2027: five claims run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
t270101f/           1 January 2027: one claim run by the automatic trigger; same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md
cat1/               11–12 December 2026: one claim run by hand (Catalan's constant; over the trigger's size limit); same files as a batch, plus TRIGGER-SUMMARY.md and PUBLIC-NOTES.md (one note edited before publishing; PUBLIC-NOTES says which)
audit-oai-math-2026-11-24/  re-run of the nine openai/math Lean checks of 23–24 November 2026 with Comparator, the Lean kernel and nanoda (runs 25 November to 3 December 2026); start at its INDEX.md
readings/bressan/   an AI-assisted reading of that repository's Lean statements against the papers; a reading, not a measurement
break-2026-12-09/   9 December 2026: a pilot of cheap attempts to break six listed claims (statement against its source, recomputation outside Lean, edge cases); programs, their output and a table; not a re-run and not a review
break-2026-12-10/   10 December 2026: round two of the break attempts, on seven listed claims on Erdős problems (statement against formal-conjectures and the problem's wording, definitions and edge cases in the Lean kernel, records against each other); programs, their output and a table; not a re-run and not a review
```

Batch 1b's notes file is not published yet; its summary and records are. Where both batches hold a claim, the page links to the later one. In batch 1 the summary and notes with `-v2` in the name are the corrected reading; the files without it are kept as originally written.

## Controls

Each batch also ran control sets: small projects with a known outcome (a changed statement, an extra axiom, a `sorry`, `native_decide`, an ill-typed proof added with the kernel check skipped, and plain cases that should pass) under every toolchain and Comparator build the claims used. A control "matches" when the tools answered as its rule expects. That says the tools behaved as expected on those cases; it says nothing about any claim.

## What was changed before publishing

Machine and account identifiers (instance, volume and network ids, private addresses, local folder names) are replaced by placeholders such as `i-REDACTED` and `<papex-checks>`. Nothing else is edited, with one exception: in `bressan1/` one planning note (an internal ticket number and a budget line) is left out of two records. Because replacing a string changes a file's bytes, a SHA-256 that a `result.json` gives for a log is the hash of the file on the machine: look it up in `ORIGINAL-SHA256SUMS`, not in `SHA256SUMS`.

In the records, `PRIVATE-IP/16` stands for `172.31.0.0/16`, the default network range of an AWS account: the publishing step replaced it together with the machines' own addresses.

## Runner files

The scripts under `runner/` are not edited at all: each is the file that ran, byte for byte, and `172.31.0.0/16` is left in them. A record names its runner in `runner.job_py_sha256`; that is the SHA-256 of a `job.py` here.

- `batch1/runner/box/job.py` (`1b23ed04…`) is the file named by the 36 batch-1 attempts that name a runner. The other 95 attempts (32 of claims and all 63 of control sets) carry no `runner.job_py_sha256`: they ran with earlier versions of `job.py`, which did not record their own hash and were not kept.
- The other files in `batch1/runner/box/` are the ones last changed before the batch started (2 December 2026, 18:42 UTC), and `build_tool.sh`, last changed 39 minutes into the batch. Batch 1's own `box_setup.sh` and control list were changed for batch 1b and not kept; the later versions are in `batch1b/runner/box/`.
- `batch1b/runner/box/job.py` (`97116a4f…`) ran batch 1b and `bressan1`. `batch1b/runner/job-v2/job.py` (`14d87d98…`) ran the first five batch-1b attempts, which were then run again; `pacct.py` was changed at the same time and its earlier version was not kept.

### Correction, 4 December 2026

As first published here, the runner scripts had `172.31.0.0` replaced by `PRIVATE-IP`, so their hashes did not match the records and the firewall line in `box_setup.sh` could not run as printed; and `batch1/runner/box/` held the batch-1b scripts, not batch 1's. Both are corrected in the commit that adds this note. No result, log or summary changed.

## Reading one record

1. `claim_id`, `repo`, `commit_checked_out`: what was run.
2. `steps`: each command, its exit code, how long it took, and its log under `steps/`.
3. `passes`: for Comparator runs, one entry per run of Comparator, with the kernel lines it printed and which nanoda build ran.
4. `deviations`: where the runner left the repository's instructions, and why.
5. `runner.job_py_sha256`: which version of the runner script produced the record.

## Found something wrong?

Open an issue here and name the record's path. A record that turns out to misstate what a tool answered is fixed by a new run and a new row; the old files stay.
