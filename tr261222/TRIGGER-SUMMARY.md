# Round tr261222: summary written by the trigger

Written by the trigger's public-summary step from the records in this folder (results/*.json, out/CLAIM.aN/ and their step logs). `summary.md` and `summary.json` are the batch summary script's files, copied unchanged: where they say `ctl_copy/out/X`, the file is `out/X` here; they may list a deviation a second time where the record already lists it, and their pointer for the statement-match inference names a local notes file of batch 1 that is not published (each record names its source in `inference_source`, repeated below).

Runner: `runner/box/job.py`, version "tr7 2026-12-17 (tr6 + class-A hand plans: build env, stack limit and after-cache scripts in the Comparator recipe)", SHA-256 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692 (the hash every result.json here records in runner.job_py_sha256).

## Claims

### e1d3b353 · telaviv/lucas-zeta3-irrationality · commit daf7bd64b7b9

- record: `results/e1d3b353.json` (the same record as `out/e1d3b353.a1/result.json`); logs: `out/e1d3b353.a1/steps/`
- recipe build-axioms, class B, toolchain leanprover/lean4:v4.35.0; job.py 40fdf55207bc
- deviations (0, each once): none
- statement match / axiom check inferred from Comparator's order of work; the source each mode was read from: C1 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C2 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C3 (lake check of Lean 4.35.0): Lake's src/lake/Lake/CLI/Check.lean at v4.35.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt

Pass 3, current checkers (current Lean 4.36.0, the project's Lean 4.35.0):

- LucasU.Final: exports by leanexport of the project's toolchain: theorems SHA-256 eb0628346c905c8b (429308951 bytes)
- LucasU.Final: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/e1d3b353.a1/steps/07-cur-b0-C1.log`
- LucasU.Final: C2 (`lake check --paranoid` of Lean 4.36.0) printed `Uses axioms: propext, Quot.sound, Classical.choice`: the axioms referred to by any constant in the solution export (Lake Check/Axioms.lean usedAxioms), not only by the theorem; printed only after every kernel accepted. A list, not a check (see Controls). Log `out/e1d3b353.a1/steps/09-cur-b0-C2.log`
- LucasU.Final: C3 (`lake check --paranoid` of Lean 4.35.0) printed `Uses axioms: propext, Quot.sound, Classical.choice`: the axioms referred to by any constant in the solution export (Lake Check/Axioms.lean usedAxioms), not only by the theorem; printed only after every kernel accepted. A list, not a check (see Controls). Log `out/e1d3b353.a1/steps/10-cur-b0-C3.log`
- LucasU.Final: exports by leanexport of the project's toolchain: theorems SHA-256 66f1854f46965d5c (429423186 bytes)
- LucasU.Final: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/e1d3b353.a1/steps/12-cur-b1-C1.log`
- LucasU.Final: C2 (`lake check --paranoid` of Lean 4.36.0) printed `Uses axioms: propext, Quot.sound, Classical.choice`: the axioms referred to by any constant in the solution export (Lake Check/Axioms.lean usedAxioms), not only by the theorem; printed only after every kernel accepted. A list, not a check (see Controls). Log `out/e1d3b353.a1/steps/14-cur-b1-C2.log`
- LucasU.Final: C3 (`lake check --paranoid` of Lean 4.35.0) printed `Uses axioms: propext, Quot.sound, Classical.choice`: the axioms referred to by any constant in the solution export (Lake Check/Axioms.lean usedAxioms), not only by the theorem; printed only after every kernel accepted. A list, not a check (see Controls). Log `out/e1d3b353.a1/steps/15-cur-b1-C3.log`
- LucasU.Final: exports by leanexport of the project's toolchain: theorems SHA-256 11be00cebd6ac19f (430392413 bytes)
- LucasU.Final: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/e1d3b353.a1/steps/17-cur-b2-C1.log`
- LucasU.Final: C2 (`lake check --paranoid` of Lean 4.36.0) printed `Uses axioms: propext, Quot.sound, Classical.choice`: the axioms referred to by any constant in the solution export (Lake Check/Axioms.lean usedAxioms), not only by the theorem; printed only after every kernel accepted. A list, not a check (see Controls). Log `out/e1d3b353.a1/steps/19-cur-b2-C2.log`
- LucasU.Final: C3 (`lake check --paranoid` of Lean 4.35.0) printed `Uses axioms: propext, Quot.sound, Classical.choice`: the axioms referred to by any constant in the solution export (Lake Check/Axioms.lean usedAxioms), not only by the theorem; printed only after every kernel accepted. A list, not a check (see Controls). Log `out/e1d3b353.a1/steps/20-cur-b2-C3.log`

| step | checker | build SHA-256 | from | answer | printed | declarations printed | other printed lines |
|---|---|---|---|---|---|---|---|
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | f00ef172a095fa1d88c5911c83f3c7ffa5f4e642968743602212ade8c7d2dd6b | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | accepts | accepted | 57711 | checked 57711 declarations |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 57710 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: accepted 57710 declarations (--verified) |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 57710 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: accepted 57710 declarations (--verified) |
| C3 | Lean 4.35.0 paranoid kernel (leanchecker-paranoid) | 75faa63ffbbaf94aa4e15a24477eff8069e314123093b5812a362fb78fcadc9f | Lean 4.35.0 bundle | accepts | accepted | - | - |
| C3 | lean4lean (Lean 4.35.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.35.0 bundle | accepts | accepted | 57711 | checked 57711 declarations |
| C3 | nanoda 3a240721 (Lean 4.35.0 bundle) | c240b74c152a6b5f5a3abc51045d325effff746b6db40d2fe46b84a10bd63610 | Lean 4.35.0 bundle | accepts | accepted | - | - |
| C3 | con-leche 67f04630 (Lean 4.35.0 bundle) | 1e65ffc8b0b3028741ed18750b6938d3a0eb11f67ae42aea4bcea85ecbb3bd8f | Lean 4.35.0 bundle | accepts | accepted | 57714 | con-leche: accepted 57714 declarations (--verified) |
| C3 | con-ron dd8d8218 (Lean 4.35.0 bundle) | dffb74c9f1ef654d69948beacd7865746a2144d560fe37fcfb84d4d374ad52c8 | Lean 4.35.0 bundle | accepts | accepted | 57714 | con-ron: accepted 57714 declarations (--verified) |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |
| C3 | Lean 4.35.0 kernel (inside --paranoid) | 525f3825e509584271babe5dfc397197ff703153de9d227e26e5b8d0b8a8904c | Lean 4.35.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | f00ef172a095fa1d88c5911c83f3c7ffa5f4e642968743602212ade8c7d2dd6b | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | accepts | accepted | 57715 | checked 57715 declarations |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 57714 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: accepted 57714 declarations (--verified) |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 57714 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: accepted 57714 declarations (--verified) |
| C3 | Lean 4.35.0 paranoid kernel (leanchecker-paranoid) | 75faa63ffbbaf94aa4e15a24477eff8069e314123093b5812a362fb78fcadc9f | Lean 4.35.0 bundle | accepts | accepted | - | - |
| C3 | lean4lean (Lean 4.35.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.35.0 bundle | accepts | accepted | 57715 | checked 57715 declarations |
| C3 | nanoda 3a240721 (Lean 4.35.0 bundle) | c240b74c152a6b5f5a3abc51045d325effff746b6db40d2fe46b84a10bd63610 | Lean 4.35.0 bundle | accepts | accepted | - | - |
| C3 | con-leche 67f04630 (Lean 4.35.0 bundle) | 1e65ffc8b0b3028741ed18750b6938d3a0eb11f67ae42aea4bcea85ecbb3bd8f | Lean 4.35.0 bundle | accepts | accepted | 57718 | con-leche: accepted 57718 declarations (--verified) |
| C3 | con-ron dd8d8218 (Lean 4.35.0 bundle) | dffb74c9f1ef654d69948beacd7865746a2144d560fe37fcfb84d4d374ad52c8 | Lean 4.35.0 bundle | accepts | accepted | 57718 | con-ron: accepted 57718 declarations (--verified) |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |
| C3 | Lean 4.35.0 kernel (inside --paranoid) | 525f3825e509584271babe5dfc397197ff703153de9d227e26e5b8d0b8a8904c | Lean 4.35.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | f00ef172a095fa1d88c5911c83f3c7ffa5f4e642968743602212ade8c7d2dd6b | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | accepts | accepted | 57805 | checked 57805 declarations |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 57804 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: accepted 57804 declarations (--verified) |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 57804 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: accepted 57804 declarations (--verified) |
| C3 | Lean 4.35.0 paranoid kernel (leanchecker-paranoid) | 75faa63ffbbaf94aa4e15a24477eff8069e314123093b5812a362fb78fcadc9f | Lean 4.35.0 bundle | accepts | accepted | - | - |
| C3 | lean4lean (Lean 4.35.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.35.0 bundle | accepts | accepted | 57805 | checked 57805 declarations |
| C3 | nanoda 3a240721 (Lean 4.35.0 bundle) | c240b74c152a6b5f5a3abc51045d325effff746b6db40d2fe46b84a10bd63610 | Lean 4.35.0 bundle | accepts | accepted | - | - |
| C3 | con-leche 67f04630 (Lean 4.35.0 bundle) | 1e65ffc8b0b3028741ed18750b6938d3a0eb11f67ae42aea4bcea85ecbb3bd8f | Lean 4.35.0 bundle | accepts | accepted | 57808 | con-leche: accepted 57808 declarations (--verified) |
| C3 | con-ron dd8d8218 (Lean 4.35.0 bundle) | dffb74c9f1ef654d69948beacd7865746a2144d560fe37fcfb84d4d374ad52c8 | Lean 4.35.0 bundle | accepts | accepted | 57808 | con-ron: accepted 57808 declarations (--verified) |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |
| C3 | Lean 4.35.0 kernel (inside --paranoid) | 525f3825e509584271babe5dfc397197ff703153de9d227e26e5b8d0b8a8904c | Lean 4.35.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |

## Controls

Control sets: `results/ctl-ax-v4.35.0-cur.json`. `summary.md` lists whether each case of passes 1 and 2 matched its rule. Pass 3 on the controls, as the trigger's gate read it:

- ctl-ax-v4.35.0-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-ax-v4.35.0-cur answers per checker: Lean 4.35.0 paranoid kernel (leanchecker-paranoid): accepts; Lean 4.36.0 kernel: accepts; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts; con-leche 67f04630 (Lean 4.35.0 bundle): accepts/no_answer; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer; con-ron dd8d8218 (Lean 4.35.0 bundle): accepts/no_answer; lean4lean (Lean 4.35.0 bundle): accepts; lean4lean (Lean 4.36.0 bundle): accepts; nanoda 3a240721 (Lean 4.35.0 bundle): accepts/no_answer; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer; nanoda 7aa17cf: accepts/no_answer
- gate: pass

### What each checker build printed on the kernel-bad controls

A5.kernel and A8.kernel-nanoda add an ill-typed proof with the elaborator's kernel check skipped. The rule: A failure printed from the checker's own type-check code is a refusal (refused: type error; refused: def_eq assertion, nanoda's assert_def_eq in its type checker, which names no declaration); any other failure counts as a crash, never as a refusal: a panic outside the type check (nanoda's "declaration not found" in infer_const, tc.rs:230), lean4lean's PANIC in Lean's environment-extension code (Lake sets LEAN_ABORT_ON_PANIC=1, so it ends with signal 6), an exit status with no message. A kernel that cannot find a constant of the export ("(kernel) unknown constant", e.g. a newer bundle's lean4lean on an export made by an older toolchain) gave no answer: the export was not readable for it. Lean's own checkers print no message under --silent: the runner runs the same binary on the same export once more without --silent, and the words in the table marked "separate run" are that run's (that binary prints its verdict as "Lean default kernel rejects the solution"). A refusal counts only if the same build accepted every good control it ran on.

No kernel-bad control case ran with pass 3.

### The axiom list

No axiom control case ran with `lake check`: its printed axiom list is not control-tested.


Measurements only: a record says what the tools printed, never that a claim is true. Not peer review.
