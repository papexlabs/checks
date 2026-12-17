# Round tr261217: summary written by the trigger

Written by the trigger's public-summary step from the records in this folder (results/*.json, out/CLAIM.aN/ and their step logs). `summary.md` and `summary.json` are the batch summary script's files, copied unchanged: where they say `ctl_copy/out/X`, the file is `out/X` here; they may list a deviation a second time where the record already lists it, and their pointer for the statement-match inference names a local notes file of batch 1 that is not published (each record names its source in `inference_source`, repeated below).

Runner: `runner/box/job.py`, version "tr4 2026-12-04 (tr3 + group plans: the repository's prepare steps, per-config step limits)", SHA-256 b9d543ff49bb2c47c2247809a459934d1027ca0ff00505f34db10cdd8fa6bdf4 (the hash every result.json here records in runner.job_py_sha256).

## Claims

### 14c7d895 · H0W4RD-dev/erdos-617-proof · commit 609ef9b72d6d

- record: `results/14c7d895.json` (the same record as `out/14c7d895.a1/result.json`); logs: `out/14c7d895.a1/steps/`
- recipe build-axioms, class B, toolchain leanprover/lean4:v4.35.0-rc2; job.py b9d543ff49bb
- deviations (0, each once): none
- statement match / axiom check inferred from Comparator's order of work; the source each mode was read from: C1 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C2 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C3 (lake check of Lean 4.35.0-rc2): Lake's src/lake/Lake/CLI/Check.lean at v4.35.0-rc2: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt

Pass 3, current checkers (current Lean 4.36.0, the project's Lean 4.35.0-rc2):

- Erdos617: exports by leanexport of the project's toolchain: theorems SHA-256 dbb2f0953c773f1c (1011782155 bytes)
- Erdos617: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/14c7d895.a1/steps/07-cur-b0-C1.log`
- Erdos617: C2 printed no axiom list: the run was ended before every kernel had answered (kernel phase time limit 5400 s reached; SIGTERM by the runner)
- Erdos617: C3 printed no axiom list: the run was ended before every kernel had answered (kernel phase time limit 5400 s reached; SIGTERM by the runner)

| step | checker | build SHA-256 | from | answer | printed | declarations printed | other printed lines |
|---|---|---|---|---|---|---|---|
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | f00ef172a095fa1d88c5911c83f3c7ffa5f4e642968743602212ade8c7d2dd6b | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | no_answer | crashed (killed by signal 15) | - | [anonymous]:thmDecl Bounty.Packet617.Kite.plot422r19RLLRLRL._proof_1: lean4lean took 2200; [anonymous]:thmDecl Bounty.Packet617.Kite.plot422r19RLLRLLL._proof_1: lean4lean took 2145; [anonymous]:thmDecl Bounty.Packet617.Kite.plot422r19RLLRLLRLL._proof_1: lean4lean took 2354; [anonymous]:thmDecl Bount |
| C3 | Lean 4.35.0-rc2 paranoid kernel (leanchecker-paranoid) | e1e3163f5d25eb910e9c1bf2b05e18570d8a29b400035a2f8aa893e70cb44df4 | Lean 4.35.0-rc2 bundle | accepts | accepted | - | - |
| C3 | lean4lean (Lean 4.35.0-rc2 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.35.0-rc2 bundle | no_answer | crashed (killed by signal 15) | - | [anonymous]:thmDecl Bounty.Packet617.Kite.plot422r19RLLRLRL._proof_1: lean4lean took 2229; [anonymous]:thmDecl Bounty.Packet617.Kite.plot422r19RLLRLLL._proof_1: lean4lean took 2123; [anonymous]:thmDecl Bounty.Packet617.Kite.plot422r19RLLRLLRLL._proof_1: lean4lean took 2355; [anonymous]:thmDecl Bount |

2 claims of this round are not in this copy: no row of theirs passed the publish step's checks, and their records and logs stay with the round.

## Controls

Control sets: `results/ctl-ax-v4.34.0-cur.json`, `results/ctl-ax-v4.34.1-cur.json`, `results/ctl-ax-v4.35.0-rc2-cur.json`. `summary.md` lists whether each case of passes 1 and 2 matched its rule. Pass 3 on the controls, as the trigger's gate read it:

- ctl-ax-v4.34.0-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-ax-v4.34.0-cur answers per checker: Lean 4.36.0 kernel: accepts; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer; lean4lean (Lean 4.36.0 bundle): accepts/no_answer; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer; nanoda 7aa17cf: accepts/no_answer
- ctl-ax-v4.34.1-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-ax-v4.34.1-cur answers per checker: Lean 4.36.0 kernel: accepts; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer; lean4lean (Lean 4.36.0 bundle): accepts/no_answer; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer; nanoda 7aa17cf: accepts/no_answer
- ctl-ax-v4.35.0-rc2-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-ax-v4.35.0-rc2-cur answers per checker: Lean 4.35.0-rc2 paranoid kernel (leanchecker-paranoid): accepts; Lean 4.36.0 kernel: accepts; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts; con-leche (Lean 4.35.0-rc2 bundle): accepts/no_answer; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer; con-ron (Lean 4.35.0-rc2 bundle): accepts/no_answer; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer; lean4lean (Lean 4.35.0-rc2 bundle): accepts; lean4lean (Lean 4.36.0 bundle): accepts; nanoda (pin unknown) (Lean 4.35.0-rc2 bundle): accepts/no_answer; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer; nanoda 7aa17cf: accepts/no_answer
- gate: pass

### What each checker build printed on the kernel-bad controls

A5.kernel and A8.kernel-nanoda add an ill-typed proof with the elaborator's kernel check skipped. The rule: A failure printed from the checker's own type-check code is a refusal (refused: type error; refused: def_eq assertion, nanoda's assert_def_eq in its type checker, which names no declaration); any other failure counts as a crash, never as a refusal: a panic outside the type check (nanoda's "declaration not found" in infer_const, tc.rs:230), lean4lean's PANIC in Lean's environment-extension code (Lake sets LEAN_ABORT_ON_PANIC=1, so it ends with signal 6), an exit status with no message. A kernel that cannot find a constant of the export ("(kernel) unknown constant", e.g. a newer bundle's lean4lean on an export made by an older toolchain) gave no answer: the export was not readable for it. Lean's own checkers print no message under --silent: the runner runs the same binary on the same export once more without --silent, and the words in the table marked "separate run" are that run's (that binary prints its verdict as "Lean default kernel rejects the solution"). A refusal counts only if the same build accepted every good control it ran on.

No kernel-bad control case ran with pass 3.

### The axiom list

No axiom control case ran with `lake check`: its printed axiom list is not control-tested.


Measurements only: a record says what the tools printed, never that a claim is true. Not peer review.
