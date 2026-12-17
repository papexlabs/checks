# Round t261217f: summary written by the trigger

Written by the trigger's public-summary step from the records in this folder (results/*.json, out/CLAIM.aN/ and their step logs). `summary.md` and `summary.json` are the batch summary script's files, copied unchanged: where they say `ctl_copy/out/X`, the file is `out/X` here; they may list a deviation a second time where the record already lists it, and their pointer for the statement-match inference names a local notes file of batch 1 that is not published (each record names its source in `inference_source`, repeated below).

Runner: `runner/box/job.py`, version "tr7 2026-12-17 (tr6 + class-A hand plans: build env, stack limit and after-cache scripts in the Comparator recipe)", SHA-256 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d (the hash every result.json here records in runner.job_py_sha256).

## Claims

### 91fb43e5 · cosecantai/graph-jacobian · commit 043d1c865258

- record: `results/91fb43e5.json` (the same record as `out/91fb43e5.a1/result.json`); logs: `out/91fb43e5.a1/steps/`
- recipe build-axioms, class B, toolchain leanprover/lean4:v4.36.0; job.py 36990dd8c35d
- deviations (0, each once): none
- statement match / axiom check inferred from Comparator's order of work; the source each mode was read from: C1 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C2 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt

Pass 3, current checkers (current Lean 4.36.0, the project's Lean 4.36.0):

- Jac8.Main: exports by leanexport of the project's toolchain: theorems SHA-256 688fb44edf6fadd3 (193543346 bytes)
- Jac8.Main: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/91fb43e5.a1/steps/07-cur-b0-C1.log`
- Jac8.Main: C2 (`lake check --paranoid` of Lean 4.36.0) printed `Uses axioms: propext, Quot.sound, Classical.choice`: the axioms referred to by any constant in the solution export (Lake Check/Axioms.lean usedAxioms), not only by the theorem; printed only after every kernel accepted. A list, not a check (see Controls). Log `out/91fb43e5.a1/steps/09-cur-b0-C2.log`
- Jac8.Main: C3 not run: the project's toolchain is the current one

| step | checker | build SHA-256 | from | answer | printed | declarations printed | other printed lines |
|---|---|---|---|---|---|---|---|
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | f00ef172a095fa1d88c5911c83f3c7ffa5f4e642968743602212ade8c7d2dd6b | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | accepts | accepted | 23817 | [anonymous]:thmDecl Jac8.SZ_harm._proof_1_3: lean4lean took 2559; [anonymous]:thmDecl Jac8.SZ_harm._proof_1_2: lean4lean took 2535; checked 23817 declarations |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 23816 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: 2 declarations hoisted ahead of the pinned Nat operations they ground: Nat.mul._f, Nat.mul; con-leche: accepted 23816 declarat |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 23816 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: 2 declarations hoisted ahead of the pinned Nat operations they ground: Nat.mul._f, Nat.mul; con-ron: accepted 23816 declarations ( |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |

### 9aec085d · xttglobal/entropy-cone-not-semialgebraic · commit 78b0ad2397a7

- record: `results/9aec085d.json` (the same record as `out/9aec085d.a1/result.json`); logs: `out/9aec085d.a1/steps/`
- recipe build-axioms, class B, toolchain leanprover/lean4:v4.32.0; job.py 36990dd8c35d
- deviations (0, each once): none
- statement match / axiom check inferred from Comparator's order of work; the source each mode was read from: C1 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C2 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt

Pass 3, current checkers (current Lean 4.36.0, the project's Lean 4.32.0):

- DiscreteEntropy.AlmostEntropicNotSemialgebraic: exports by lean4export built for the project's toolchain: theorems SHA-256 3897ea567176cd0f (300128704 bytes)
- DiscreteEntropy.AlmostEntropicNotSemialgebraic: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/9aec085d.a1/steps/07-cur-b0-C1.log`
- DiscreteEntropy.AlmostEntropicNotSemialgebraic: C2 printed no axiom list: a kernel did not accept, and lake check lists the axioms only after every kernel accepted (runKernels throws before checkUsedAxioms)
- DiscreteEntropy.AlmostEntropicNotSemialgebraic: C3 not run: the project's toolchain has no lake check --paranoid (it came with v4.35.0-rc2)

| step | checker | build SHA-256 | from | answer | printed | declarations printed | other printed lines |
|---|---|---|---|---|---|---|---|
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | f00ef172a095fa1d88c5911c83f3c7ffa5f4e642968743602212ade8c7d2dd6b | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | no_answer | no answer: unknown constant 'Decidable.intro' at Nat.mod (a Lean 4.36.0 checker on an export made by Lean 4.32.0); not counted as a refusal | - | - |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 40387 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: accepted 40387 declarations (--verified) |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 40387 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: accepted 40387 declarations (--verified) |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |

1 claim of this round is not in this copy: no row of theirs passed the publish step's checks, and their records and logs stay with the round.

## Controls

Control sets: `results/ctl-ax-v4.32.0-cur.json`, `results/ctl-ax-v4.36.0-cur.json`, `results/ctl-lakeexp-v4.37.0-rc2-cur.json`. `summary.md` lists whether each case of passes 1 and 2 matched its rule. Pass 3 on the controls, as the trigger's gate read it:

- ctl-ax-v4.32.0-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-ax-v4.32.0-cur answers per checker: Lean 4.36.0 kernel: accepts; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer; lean4lean (Lean 4.36.0 bundle): accepts/no_answer; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer; nanoda 7aa17cf: accepts/no_answer
- ctl-ax-v4.36.0-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-ax-v4.36.0-cur answers per checker: Lean 4.36.0 kernel: accepts; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer; lean4lean (Lean 4.36.0 bundle): accepts; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer; nanoda 7aa17cf: accepts/no_answer
- ctl-lakeexp-v4.37.0-rc2-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-lakeexp-v4.37.0-rc2-cur answers per checker: --paranoid checkers (Lean 4.37.0-rc2 bundle): no_answer; Lean 4.36.0 kernel: accepts/no_answer; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts/no_answer; Lean 4.37.0-rc2 paranoid kernel (leanchecker-paranoid): accepts/rejects; con-leche b3998526 (Lean 4.37.0-rc2 bundle): accepts/rejects; con-leche b46cb0e6 (Lean 4.36.0 bundle): no_answer; con-ron 45af676e (Lean 4.37.0-rc2 bundle): accepts/rejects; con-ron cb54c9a4 (Lean 4.36.0 bundle): no_answer; lean4lean (Lean 4.36.0 bundle): accepts/no_answer; lean4lean (Lean 4.37.0-rc2 bundle): accepts/no_answer; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer; nanoda 8de7e0c4 (Lean 4.37.0-rc2 bundle): accepts/rejects
- gate: pass

### What each checker build printed on the kernel-bad controls

A5.kernel and A8.kernel-nanoda add an ill-typed proof with the elaborator's kernel check skipped. The rule: A failure printed from the checker's own type-check code is a refusal (refused: type error; refused: def_eq assertion, nanoda's assert_def_eq in its type checker, which names no declaration); any other failure counts as a crash, never as a refusal: a panic outside the type check (nanoda's "declaration not found" in infer_const, tc.rs:230), lean4lean's PANIC in Lean's environment-extension code (Lake sets LEAN_ABORT_ON_PANIC=1, so it ends with signal 6), an exit status with no message. A kernel that cannot find a constant of the export ("(kernel) unknown constant", e.g. a newer bundle's lean4lean on an export made by an older toolchain) gave no answer: the export was not readable for it. Lean's own checkers print no message under --silent: the runner runs the same binary on the same export once more without --silent, and the words in the table marked "separate run" are that run's (that binary prints its verdict as "Lean default kernel rejects the solution"). A refusal counts only if the same build accepted every good control it ran on.

| build SHA-256 | checker | case | printed | counted as a refusal |
|---|---|---|---|---|
| 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | A5.kernel (C2) | exit status only, no message (exit 2): not counted as a refusal | no |
| 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2) | exit status only, no message (exit 2): not counted as a refusal | no |
| 972ec9d2caf1044e0f29eeb67a55a3836a46a8f2d1b56fb3f85a55edd31b0c69 | con-leche b3998526 (Lean 4.37.0-rc2 bundle) | A5.kernel (C3) | refused: type error: con-leche: invalid: type mismatch in theorem NegCtl.kernelBad [at theorem NegCtl.kernelBad, fold position 12] (--verified) t=0.0s | yes |
| 972ec9d2caf1044e0f29eeb67a55a3836a46a8f2d1b56fb3f85a55edd31b0c69 | con-leche b3998526 (Lean 4.37.0-rc2 bundle) | A8.kernel-nanoda (C3) | refused: type error: con-leche: invalid: type mismatch in theorem NegCtl.kernelBad [at theorem NegCtl.kernelBad, fold position 12] (--verified) t=0.0s | yes |
| 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | con-ron cb54c9a4 (Lean 4.36.0 bundle) | A5.kernel (C2) | exit status only, no message (exit 2): not counted as a refusal | no |
| 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | con-ron cb54c9a4 (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2) | exit status only, no message (exit 2): not counted as a refusal | no |
| 69e114ab61e2085b65f09e7704d06bdcaf6c1ca05cde6d22923887c58ce323f4 | con-ron 45af676e (Lean 4.37.0-rc2 bundle) | A5.kernel (C3) | refused: type error: con-ron: rejected: type mismatch in theorem [at theorem NegCtl.kernelBad, fold position 12] (--verified) t=0.040s | yes |
| 69e114ab61e2085b65f09e7704d06bdcaf6c1ca05cde6d22923887c58ce323f4 | con-ron 45af676e (Lean 4.37.0-rc2 bundle) | A8.kernel-nanoda (C3) | refused: type error: con-ron: rejected: type mismatch in theorem [at theorem NegCtl.kernelBad, fold position 12] (--verified) t=0.040s | yes |
| 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | lean4lean (Lean 4.36.0 bundle) = lean4lean (Lean 4.37.0-rc2 bundle) | A5.kernel (C2) | crashed (killed by signal 6): PANIC at _private.Lean.Environment.0.Lean.EnvExtension.getStateImpl Lean.Environment:1376:4: invalid environment extension has been accessed | no |
| 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | lean4lean (Lean 4.36.0 bundle) = lean4lean (Lean 4.37.0-rc2 bundle) | A5.kernel (C3) | crashed (killed by signal 6): PANIC at _private.Lean.Environment.0.Lean.EnvExtension.getStateImpl Lean.Environment:1376:4: invalid environment extension has been accessed | no |
| 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | lean4lean (Lean 4.36.0 bundle) = lean4lean (Lean 4.37.0-rc2 bundle) | A8.kernel-nanoda (C2) | crashed (killed by signal 6): PANIC at _private.Lean.Environment.0.Lean.EnvExtension.getStateImpl Lean.Environment:1376:4: invalid environment extension has been accessed | no |
| 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | lean4lean (Lean 4.36.0 bundle) = lean4lean (Lean 4.37.0-rc2 bundle) | A8.kernel-nanoda (C3) | crashed (killed by signal 6): PANIC at _private.Lean.Environment.0.Lean.EnvExtension.getStateImpl Lean.Environment:1376:4: invalid environment extension has been accessed | no |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A5.kernel (C1) | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A5.kernel (C2, inside --paranoid) | exit status only, no message (exit 1): not counted as a refusal | no |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A8.kernel-nanoda (C1) | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A8.kernel-nanoda (C2, inside --paranoid) | exit status only, no message (exit 1): not counted as a refusal | no |
| 9b16589118248301962af443e432b8993c65d5d7ba400bc4fc6e88505c34c607 | Lean 4.37.0-rc2 kernel (inside --paranoid) | A5.kernel (C3, inside --paranoid) | exit status only, no message (exit 1): not counted as a refusal | no |
| 9b16589118248301962af443e432b8993c65d5d7ba400bc4fc6e88505c34c607 | Lean 4.37.0-rc2 kernel (inside --paranoid) | A8.kernel-nanoda (C3, inside --paranoid) | exit status only, no message (exit 1): not counted as a refusal | no |
| 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | A5.kernel (C2) | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | A8.kernel-nanoda (C2) | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| e4e3bd70aae4596a962da9bc220fabd882ea6c53f09c7cb2103b60bfbd3eeecf | Lean 4.37.0-rc2 paranoid kernel (leanchecker-paranoid) | A5.kernel (C3) | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| e4e3bd70aae4596a962da9bc220fabd882ea6c53f09c7cb2103b60bfbd3eeecf | Lean 4.37.0-rc2 paranoid kernel (leanchecker-paranoid) | A8.kernel-nanoda (C3) | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | nanoda 4c544ed4 (Lean 4.36.0 bundle) | A5.kernel (C2) | refused: def_eq assertion failed (nanoda's type check, tc.rs:955); no declaration named | yes |
| 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | nanoda 4c544ed4 (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2) | refused: def_eq assertion failed (nanoda's type check, tc.rs:955); no declaration named | yes |
| 343766730eaddba3fa00c5e9219fdf780b2f7b61d01af958176577d87b026801 | nanoda 8de7e0c4 (Lean 4.37.0-rc2 bundle) | A5.kernel (C3) | refused: def_eq assertion failed (nanoda's type check, tc.rs:985); no declaration named | yes |
| 343766730eaddba3fa00c5e9219fdf780b2f7b61d01af958176577d87b026801 | nanoda 8de7e0c4 (Lean 4.37.0-rc2 bundle) | A8.kernel-nanoda (C3) | refused: def_eq assertion failed (nanoda's type check, tc.rs:985); no declaration named | yes |

### The axiom list

`lake check`'s axiom list named a non-standard axiom on the axiom controls: A3.axiom (C3), A4.sorry (C3), A6.native (C3).

- A3.axiom (C2): axiom list not_printed; Lake stopped at `out/ctl-lakeexp-v4.37.0-rc2-cur.a1/steps/31-cur-2-C2.log` line 27: nanoda exited with 101
- A3.axiom (C3): axiom list printed; listed beyond the standard three: NegCtl.extraAx
- A4.sorry (C2): axiom list not_printed; Lake stopped at `out/ctl-lakeexp-v4.37.0-rc2-cur.a1/steps/37-cur-3-C2.log` line 29: nanoda exited with 101
- A4.sorry (C3): axiom list printed; listed beyond the standard three: sorryAx
- A6.native (C2): axiom list not_printed; Lake stopped at `out/ctl-lakeexp-v4.37.0-rc2-cur.a1/steps/51-cur-5-C2.log` line 27: nanoda exited with 101
- A6.native (C3): axiom list printed; listed beyond the standard three: NegCtl.toy._native.native_decide.ax_1_1

Measurements only: a record says what the tools printed, never that a claim is true. Not peer review.
