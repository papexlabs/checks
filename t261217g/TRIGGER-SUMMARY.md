# Round t261217g: summary written by the trigger

Written by the trigger's public-summary step from the records in this folder (results/*.json, out/CLAIM.aN/ and their step logs). `summary.md` and `summary.json` are the batch summary script's files, copied unchanged: where they say `ctl_copy/out/X`, the file is `out/X` here; they may list a deviation a second time where the record already lists it, and their pointer for the statement-match inference names a local notes file of batch 1 that is not published (each record names its source in `inference_source`, repeated below).

Runner: `runner/box/job.py`, version "tr7 2026-12-17 (tr6 + class-A hand plans: build env, stack limit and after-cache scripts in the Comparator recipe)", SHA-256 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d (the hash every result.json here records in runner.job_py_sha256).

## Claims

### c9d19759 · wingsyuyi-satori/nonfree-G24r · commit 6c41501305f2

- record: `results/c9d19759.json` (the same record as `out/c9d19759.a1/result.json`); logs: `out/c9d19759.a1/steps/`
- recipe build-axioms, class B, toolchain leanprover/lean4:v4.24.0; job.py 36990dd8c35d
- deviations (0, each once): none
- statement match / axiom check inferred from Comparator's order of work; the source each mode was read from: C1 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C2 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt

Pass 3, current checkers (current Lean 4.36.0, the project's Lean 4.24.0):

- Solution: exports by lean4export built for the project's toolchain: theorems SHA-256 87c9818abdb9951f (86924402 bytes)
- Solution: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/c9d19759.a1/steps/07-cur-b0-C1.log`
- Solution: C2 printed no axiom list: a kernel did not accept, and lake check lists the axioms only after every kernel accepted (runKernels throws before checkUsedAxioms)
- Solution: C3 not run: the project's toolchain has no lake check --paranoid (it came with v4.35.0-rc2)

| step | checker | build SHA-256 | from | answer | printed | declarations printed | other printed lines |
|---|---|---|---|---|---|---|---|
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | f00ef172a095fa1d88c5911c83f3c7ffa5f4e642968743602212ade8c7d2dd6b | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | no_answer | no answer: unknown constant 'String.ofList' at Monoid.npow_zero._autoParam (a Lean 4.36.0 checker on an export made by Lean 4.24.0); not counted as a refusal | - | - |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | no_answer | exit status only, no message (exit 2): not counted as a refusal | - | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: not implemented yet: nonstandard structural Nat operation (Nat.ble) [at def Nat.ble, fold position 157] (--verified) t=0.6s |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | no_answer | exit status only, no message (exit 2): not counted as a refusal | - | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: declined: nonstandard structural Nat operation [at def Nat.ble, fold position 157] (--verified) t=0.501s |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |

1 claim of this round is not in this copy: no row of theirs passed the publish step's checks, and their records and logs stay with the round.

## Controls

Control sets: `results/ctl-ax-v4.24.0-cur.json`, `results/ctl-ax-v4.36.0-cur.json`. `summary.md` lists whether each case of passes 1 and 2 matched its rule. Pass 3 on the controls, as the trigger's gate read it:

- ctl-ax-v4.24.0-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-ax-v4.24.0-cur current checkers, NegCtl.ax_native: the project's Lean proves it through Lean.ofReduceBool (native evaluation in the kernel), which a replay of the export does not run; answers listed, not gated: Lean 4.36.0 kernel no_answer, nanoda 7aa17cf no_answer, Lean 4.36.0 paranoid kernel (leanchecker-paranoid) no_answer, lean4lean (Lean 4.36.0 bundle) no_answer, nanoda 4c544ed4 (Lean 4.36.0 bundle) no_answer, con-leche b46cb0e6 (Lean 4.36.0 bundle) no_answer, con-ron cb54c9a4 (Lean 4.36.0 bundle) no_answer
- ctl-ax-v4.24.0-cur answers per checker: Lean 4.36.0 kernel: accepts/no_answer; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts/no_answer; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer; lean4lean (Lean 4.36.0 bundle): accepts/no_answer; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer; nanoda 7aa17cf: accepts/no_answer
- ctl-ax-v4.36.0-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-ax-v4.36.0-cur answers per checker: Lean 4.36.0 kernel: accepts; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer; lean4lean (Lean 4.36.0 bundle): accepts; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer; nanoda 7aa17cf: accepts/no_answer
- gate: pass

### What each checker build printed on the kernel-bad controls

A5.kernel and A8.kernel-nanoda add an ill-typed proof with the elaborator's kernel check skipped. The rule: A failure printed from the checker's own type-check code is a refusal (refused: type error; refused: def_eq assertion, nanoda's assert_def_eq in its type checker, which names no declaration); any other failure counts as a crash, never as a refusal: a panic outside the type check (nanoda's "declaration not found" in infer_const, tc.rs:230), lean4lean's PANIC in Lean's environment-extension code (Lake sets LEAN_ABORT_ON_PANIC=1, so it ends with signal 6), an exit status with no message. A kernel that cannot find a constant of the export ("(kernel) unknown constant", e.g. a newer bundle's lean4lean on an export made by an older toolchain) gave no answer: the export was not readable for it. Lean's own checkers print no message under --silent: the runner runs the same binary on the same export once more without --silent, and the words in the table marked "separate run" are that run's (that binary prints its verdict as "Lean default kernel rejects the solution"). A refusal counts only if the same build accepted every good control it ran on.

No kernel-bad control case ran with pass 3.

### The axiom list

No axiom control case ran with `lake check`: its printed axiom list is not control-tested.


Measurements only: a record says what the tools printed, never that a claim is true. Not peer review.
