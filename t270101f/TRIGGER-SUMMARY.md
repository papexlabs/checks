# Round t270101f: summary written by the trigger

Written by the trigger's public-summary step from the records in this folder (results/*.json, out/CLAIM.aN/ and their step logs). `summary.md` and `summary.json` are the batch summary script's files, copied unchanged: where they say `ctl_copy/out/X`, the file is `out/X` here; they may list a deviation a second time where the record already lists it, and their pointer for the statement-match inference names a local notes file of batch 1 that is not published (each record names its source in `inference_source`, repeated below).

Runner: `runner/box/job.py`, version "tr8 2026-12-22 (tr7 + a class-B hand plan may let the build go on after a Lean PANIC, as Lean does by default)", SHA-256 8e709394f577aec83caa964b96dd745a047d36f760976c190870fd9e819f4c5c (the hash every result.json here records in runner.job_py_sha256).

## Claims

### oaimath-a2bbc6f · openai/math · commit a2bbc6fd79ca

- record: `results/oaimath-a2bbc6f.json` (the same record as `out/oaimath-a2bbc6f.a1/result.json`); logs: `out/oaimath-a2bbc6f.a1/steps/`
- recipe standalone-comparator, class A, toolchain leanprover/lean4:v4.34.1; job.py 8e709394f577
- one record for 1 claims (one checkout and one build; the configs ran one after another, cheapest first, each with its own step limits): claim c14465de (simon-almost-global-existence-newtonian-gravity): `ComparatorChallenges/NewtonianEscapeThreshold.json`
- the repository's own step before the cache step: `lake update` exit 0, 337.6 s; lake-manifest.json unchanged (SHA-256 before and after); log `out/oaimath-a2bbc6f.a1/steps/02-prepare-0.log`
- pass1 (`ComparatorChallenges/NewtonianEscapeThreshold.json`): config as shipped: nanoda accepts (nanoda kernel accepts the solution); Lean default accepts (Lean default kernel accepts the solution); binaries: comparator 33e3a03de3c8, lean4export cf5d18bcb62e, comparator 6c8f25b9533b, nanoda_bin-7aa1 321e5f06e5fd
- pass2 (`ComparatorChallenges/NewtonianEscapeThreshold.json`): not run separately: the config already enables nanoda and pass 1 ran ammkrn/nanoda_lib 7aa17cf6, so a second pass would repeat pass 1; the nanoda cell is pass 1's: nanoda accepts (nanoda kernel accepts the solution)
- deviations (1, each once): pass 2 runs in pass 1's checkout (plan: pass2=same-checkout), so it reuses the modules pass 1 built instead of building them again in a fresh copy; the kernels still check the whole export
- statement match / axiom check inferred from Comparator's order of work; the source each mode was read from: passes 1 and 2: source: Comparator's Main.lean at commit d03acab154, compareAt (:295), then checkAxioms (:296), each through IO.ofExcept, before the first kernel call (:299); 'Running … kernel on solution' is printed at :154; C1 (lake comparator of Lean 4.36.0): source: Lake's src/lake/Lake/CLI/Check.lean at v4.36.0, verifyCompare (:517) before runKernels (:518); verifyCompare runs compareAt (:526), then checkAxioms (:527), each through IO.ofExcept, so a failure stops the run; 'Running … kernel on solution' is printed at :409; C2 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt

Pass 3, current checkers (current Lean 4.36.0, the project's Lean 4.34.1):

- ComparatorChallenges/NewtonianEscapeThreshold.json: exports by lean4export built for the project's toolchain (the one pass 1 used): challenge SHA-256 ecec8a65397624a4 (163537318 bytes, no pass-1 copy to compare); solution SHA-256 a8484fac7f53c8b7 (2266112802 bytes, byte-identical to pass 1's capture)
- ComparatorChallenges/NewtonianEscapeThreshold.json: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match pass, axiom check pass; log `out/oaimath-a2bbc6f.a1/steps/07-cur-0-C1.log`
- ComparatorChallenges/NewtonianEscapeThreshold.json: C2 printed no axiom list: no 'Uses …' line in the log (exit None)
- ComparatorChallenges/NewtonianEscapeThreshold.json: C3 not run: the project's toolchain has no lake check --paranoid (it came with v4.35.0-rc2)

| step | checker | build SHA-256 | from | answer | printed | declarations printed | other printed lines |
|---|---|---|---|---|---|---|---|
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | no_answer | no answer: unknown constant 'Decidable.intro' at Nat.mod (a Lean 4.36.0 checker on an export made by Lean 4.34.1); not counted as a refusal | - | - |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | no_answer | crashed: thread 'thread_2' (5) has overflowed its stack | - | fatal runtime error: stack overflow, aborting |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 176502 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: accepted 176502 declarations (--verified) |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | no_answer | no verdict | - | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file) |

## Controls

Control sets: `results/ctl-cmp-v4.34.1-d03acab-e076e-cur.json`. `summary.md` lists whether each case of passes 1 and 2 matched its rule. Pass 3 on the controls, as the trigger's gate read it:

- ctl-cmp-v4.34.1-d03acab-e076e-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-cmp-v4.34.1-d03acab-e076e-cur answers per checker: Lean 4.36.0 kernel: accepts/no_answer; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts/no_answer; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer; lean4lean (Lean 4.36.0 bundle): no_answer; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer
- gate: pass

### What each checker build printed on the kernel-bad controls

A5.kernel and A8.kernel-nanoda add an ill-typed proof with the elaborator's kernel check skipped. The rule: A failure printed from the checker's own type-check code is a refusal (refused: type error; refused: def_eq assertion, nanoda's assert_def_eq in its type checker, which names no declaration); any other failure counts as a crash, never as a refusal: a panic outside the type check (nanoda's "declaration not found" in infer_const, tc.rs:230), lean4lean's PANIC in Lean's environment-extension code (Lake sets LEAN_ABORT_ON_PANIC=1, so it ends with signal 6), an exit status with no message. A kernel that cannot find a constant of the export ("(kernel) unknown constant", e.g. a newer bundle's lean4lean on an export made by an older toolchain) gave no answer: the export was not readable for it. Lean's own checkers print no message under --silent: the runner runs the same binary on the same export once more without --silent, and the words in the table marked "separate run" are that run's (that binary prints its verdict as "Lean default kernel rejects the solution"). A refusal counts only if the same build accepted every good control it ran on.

| build SHA-256 | checker | case | printed | counted as a refusal |
|---|---|---|---|---|
| 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | A5.kernel (C2) | refused: type error: con-leche: invalid: type mismatch in theorem NegCtl.kernelBad [at theorem NegCtl.kernelBad, fold position 9] (--verified) t=2.6s | yes |
| 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2) | refused: type error: con-leche: invalid: type mismatch in theorem NegCtl.kernelBad [at theorem NegCtl.kernelBad, fold position 9] (--verified) t=2.5s | yes |
| 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | con-ron cb54c9a4 (Lean 4.36.0 bundle) | A5.kernel (C2) | refused: type error: con-ron: rejected: type mismatch in declaration [at thm NegCtl.kernelBad, fold position 9] (--verified) t=3.983s | yes |
| 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | con-ron cb54c9a4 (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2) | refused: type error: con-ron: rejected: type mismatch in declaration [at thm NegCtl.kernelBad, fold position 9] (--verified) t=3.965s | yes |
| 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | lean4lean (Lean 4.36.0 bundle) | A5.kernel (C2) | no answer: unknown constant 'Decidable.intro' at Nat.mod (a Lean 4.36.0 checker on an export made by Lean 4.34.1); not counted as a refusal | no |
| 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | lean4lean (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2) | no answer: unknown constant 'Decidable.intro' at Nat.mod (a Lean 4.36.0 checker on an export made by Lean 4.34.1); not counted as a refusal | no |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A5.kernel (C1) | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A5.kernel (C2, inside --paranoid) | exit status only, no message (exit 1): not counted as a refusal | no |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A8.kernel-nanoda (C1) | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A8.kernel-nanoda (C2, inside --paranoid) | exit status only, no message (exit 1): not counted as a refusal | no |
| 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | A5.kernel (C2) | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | A8.kernel-nanoda (C2) | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| 321e5f06e5fde62561eaf69bf73dbdbd6665ffb19b074ec1d98fea5e35042921 | nanoda (Comparator's pass 2) | A5.kernel (pass 2), ctl-cmp-v4.34.1-d03acab-e076e-cur | refused the bad proof (Comparator's pass 2) | yes |
| 321e5f06e5fde62561eaf69bf73dbdbd6665ffb19b074ec1d98fea5e35042921 | nanoda (Comparator's pass 2) | A8.kernel-nanoda (pass 2), ctl-cmp-v4.34.1-d03acab-e076e-cur | refused the bad proof (Comparator's pass 2) | yes |
| 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | nanoda 4c544ed4 (Lean 4.36.0 bundle) | A5.kernel (C2) | refused: def_eq assertion failed (nanoda's type check, tc.rs:955); no declaration named | yes |
| 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | nanoda 4c544ed4 (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2) | refused: def_eq assertion failed (nanoda's type check, tc.rs:955); no declaration named | yes |

### The axiom list

No control shows `lake check`'s axiom list naming a non-standard axiom: on A3.axiom, A4.sorry, A6.native `lake check` stopped before the list (lean4lean failed first; Lake's error line in the step logs 31:27, 36:27, 47:27); Lake prints the list only after every kernel accepted. Only Comparator's axiom check is control-tested.

- A3.axiom (C2): axiom list not_printed; Lake stopped at `out/ctl-cmp-v4.34.1-d03acab-e076e-cur.a1/steps/31-cur-2-C2.log` line 27: lean4lean exited with 1
- A4.sorry (C2): axiom list not_printed; Lake stopped at `out/ctl-cmp-v4.34.1-d03acab-e076e-cur.a1/steps/36-cur-3-C2.log` line 27: lean4lean exited with 1
- A6.native (C2): axiom list not_printed; Lake stopped at `out/ctl-cmp-v4.34.1-d03acab-e076e-cur.a1/steps/47-cur-5-C2.log` line 27: lean4lean exited with 1

Measurements only: a record says what the tools printed, never that a claim is true. Not peer review.
