# Round t261219b: summary written by the trigger

Written by the trigger's public-summary step from the records in this folder (results/*.json, out/CLAIM.aN/ and their step logs). `summary.md` and `summary.json` are the batch summary script's files, copied unchanged: where they say `ctl_copy/out/X`, the file is `out/X` here; they may list a deviation a second time where the record already lists it, and their pointer for the statement-match inference names a local notes file of batch 1 that is not published (each record names its source in `inference_source`, repeated below).

Runner: `runner/box/job.py`, version "tr7 2026-12-17 (tr6 + class-A hand plans: build env, stack limit and after-cache scripts in the Comparator recipe)", SHA-256 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d (the hash every result.json here records in runner.job_py_sha256).

## Claims

### 1794b579 · Galuisss/generalized-star-height-lean · commit 5454a8513b9d

- record: `results/1794b579.json` (the same record as `out/1794b579.a1/result.json`); logs: `out/1794b579.a1/steps/`
- recipe build-axioms, class B, toolchain leanprover/lean4:v4.35.0; job.py 36990dd8c35d
- deviations (0, each once): none
- statement match / axiom check inferred from Comparator's order of work; the source each mode was read from: C1 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C2 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C3 (lake check of Lean 4.35.0): Lake's src/lake/Lake/CLI/Check.lean at v4.35.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt

Pass 3, current checkers (current Lean 4.36.0, the project's Lean 4.35.0):

- StarHeight.Main: exports by leanexport of the project's toolchain: theorems SHA-256 75f143c0d3af9867 (308283995 bytes)
- StarHeight.Main: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/1794b579.a1/steps/07-cur-b0-C1.log`
- StarHeight.Main: C2 (`lake check --paranoid` of Lean 4.36.0) printed `Uses axioms: propext, Quot.sound, Classical.choice`: the axioms referred to by any constant in the solution export (Lake Check/Axioms.lean usedAxioms), not only by the theorem; printed only after every kernel accepted. A list, not a check (see Controls). Log `out/1794b579.a1/steps/09-cur-b0-C2.log`
- StarHeight.Main: C3 (`lake check --paranoid` of Lean 4.35.0) printed `Uses axioms: propext, Quot.sound, Classical.choice`: the axioms referred to by any constant in the solution export (Lake Check/Axioms.lean usedAxioms), not only by the theorem; printed only after every kernel accepted. A list, not a check (see Controls). Log `out/1794b579.a1/steps/10-cur-b0-C3.log`

| step | checker | build SHA-256 | from | answer | printed | declarations printed | other printed lines |
|---|---|---|---|---|---|---|---|
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | f00ef172a095fa1d88c5911c83f3c7ffa5f4e642968743602212ade8c7d2dd6b | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | accepts | accepted | 35647 | [anonymous]:thmDecl StarHeight.EarlyPlan.Scheme.Chart.compare: lean4lean took 1436; checked 35647 declarations |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 35646 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: accepted 35646 declarations (--verified) |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 35646 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: accepted 35646 declarations (--verified) |
| C3 | Lean 4.35.0 paranoid kernel (leanchecker-paranoid) | 75faa63ffbbaf94aa4e15a24477eff8069e314123093b5812a362fb78fcadc9f | Lean 4.35.0 bundle | accepts | accepted | - | - |
| C3 | lean4lean (Lean 4.35.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.35.0 bundle | accepts | accepted | 35647 | [anonymous]:thmDecl StarHeight.EarlyPlan.Scheme.Chart.compare: lean4lean took 1443; checked 35647 declarations |
| C3 | nanoda 3a240721 (Lean 4.35.0 bundle) | c240b74c152a6b5f5a3abc51045d325effff746b6db40d2fe46b84a10bd63610 | Lean 4.35.0 bundle | accepts | accepted | - | - |
| C3 | con-leche 67f04630 (Lean 4.35.0 bundle) | 1e65ffc8b0b3028741ed18750b6938d3a0eb11f67ae42aea4bcea85ecbb3bd8f | Lean 4.35.0 bundle | accepts | accepted | 35650 | con-leche: accepted 35650 declarations (--verified) |
| C3 | con-ron dd8d8218 (Lean 4.35.0 bundle) | dffb74c9f1ef654d69948beacd7865746a2144d560fe37fcfb84d4d374ad52c8 | Lean 4.35.0 bundle | accepts | accepted | 35650 | con-ron: accepted 35650 declarations (--verified) |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |
| C3 | Lean 4.35.0 kernel (inside --paranoid) | 525f3825e509584271babe5dfc397197ff703153de9d227e26e5b8d0b8a8904c | Lean 4.35.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |

### 5f9f14cb · Galuisss/fomega-typability-lean · commit 2225cccf2680

- record: `results/5f9f14cb.json` (the same record as `out/5f9f14cb.a1/result.json`); logs: `out/5f9f14cb.a1/steps/`
- recipe build-axioms, class B, toolchain leanprover/lean4:v4.36.0; job.py 36990dd8c35d
- deviations (0, each once): none
- statement match / axiom check inferred from Comparator's order of work; the source each mode was read from: C1 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C2 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt

Pass 3, current checkers (current Lean 4.36.0, the project's Lean 4.36.0):

- FomegaCollapse: exports by leanexport of the project's toolchain: theorems SHA-256 7152fe0893250412 (21500889 bytes)
- FomegaCollapse: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/5f9f14cb.a1/steps/06-cur-b0-C1.log`
- FomegaCollapse: C2 (`lake check --paranoid` of Lean 4.36.0) printed `Uses axioms: propext, Quot.sound, Classical.choice`: the axioms referred to by any constant in the solution export (Lake Check/Axioms.lean usedAxioms), not only by the theorem; printed only after every kernel accepted. A list, not a check (see Controls). Log `out/5f9f14cb.a1/steps/08-cur-b0-C2.log`
- FomegaCollapse: C3 not run: the project's toolchain is the current one
- FomegaCollapse: exports by leanexport of the project's toolchain: theorems SHA-256 56c29962f93f0b8e (20302079 bytes)
- FomegaCollapse: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/5f9f14cb.a1/steps/10-cur-b1-C1.log`
- FomegaCollapse: C2 (`lake check --paranoid` of Lean 4.36.0) printed `Uses axioms: propext, Quot.sound, Classical.choice`: the axioms referred to by any constant in the solution export (Lake Check/Axioms.lean usedAxioms), not only by the theorem; printed only after every kernel accepted. A list, not a check (see Controls). Log `out/5f9f14cb.a1/steps/12-cur-b1-C2.log`
- FomegaCollapse: C3 not run: the project's toolchain is the current one

| step | checker | build SHA-256 | from | answer | printed | declarations printed | other printed lines |
|---|---|---|---|---|---|---|---|
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | f00ef172a095fa1d88c5911c83f3c7ffa5f4e642968743602212ade8c7d2dd6b | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | accepts | accepted | 3004 | checked 3004 declarations |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 3003 | con-leche: 2 inductive blocks modelled in-process: FomegaCollapse.Token, Lean.Syntax (53 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: 2 declarations hoisted ahead of the pinned Nat operations they ground: Nat.mul._f, Nat.mul; con-leche: a |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 3003 | con-ron: 2 inductive blocks modelled in-process: FomegaCollapse.Token, Lean.Syntax (53 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: 2 declarations hoisted ahead of the pinned Nat operations they ground: Nat.mul._f, Nat.mul; con-ron: accepte |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | f00ef172a095fa1d88c5911c83f3c7ffa5f4e642968743602212ade8c7d2dd6b | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | accepts | accepted | 2860 | checked 2860 declarations |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 2859 | con-leche: 2 inductive blocks modelled in-process: FomegaCollapse.Token, Lean.Syntax (53 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: 2 declarations hoisted ahead of the pinned Nat operations they ground: Nat.mul._f, Nat.mul; con-leche: a |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 2859 | con-ron: 2 inductive blocks modelled in-process: FomegaCollapse.Token, Lean.Syntax (53 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: 2 declarations hoisted ahead of the pinned Nat operations they ground: Nat.mul._f, Nat.mul; con-ron: accepte |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |

### a9f5d0d0 · Galuisss/double-fixed-points-and-uniform-universal-generators · commit 075d307f1acc

- record: `results/a9f5d0d0.json` (the same record as `out/a9f5d0d0.a1/result.json`); logs: `out/a9f5d0d0.a1/steps/`
- recipe build-axioms, class B, toolchain leanprover/lean4:v4.36.0; job.py 36990dd8c35d
- deviations (0, each once): none
- statement match / axiom check inferred from Comparator's order of work; the source each mode was read from: C1 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C2 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt

Pass 3, current checkers (current Lean 4.36.0, the project's Lean 4.36.0):

- Statman: exports by leanexport of the project's toolchain: theorems SHA-256 78cc3941dddcd0d4 (11708909 bytes)
- Statman: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/a9f5d0d0.a1/steps/06-cur-b0-C1.log`
- Statman: C2 (`lake check --paranoid` of Lean 4.36.0) printed `Uses axioms: propext, Quot.sound, Classical.choice`: the axioms referred to by any constant in the solution export (Lake Check/Axioms.lean usedAxioms), not only by the theorem; printed only after every kernel accepted. A list, not a check (see Controls). Log `out/a9f5d0d0.a1/steps/08-cur-b0-C2.log`
- Statman: C3 not run: the project's toolchain is the current one

| step | checker | build SHA-256 | from | answer | printed | declarations printed | other printed lines |
|---|---|---|---|---|---|---|---|
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | f00ef172a095fa1d88c5911c83f3c7ffa5f4e642968743602212ade8c7d2dd6b | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | accepts | accepted | 2241 | checked 2241 declarations |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 2240 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: 2 declarations hoisted ahead of the pinned Nat operations they ground: Nat.mul._f, Nat.mul; con-leche: accepted 2240 declarati |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 2240 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: 2 declarations hoisted ahead of the pinned Nat operations they ground: Nat.mul._f, Nat.mul; con-ron: accepted 2240 declarations (- |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |

### d8a64f17 · Galuisss/selinger-lean · commit 9606f4ddf677

- record: `results/d8a64f17.json` (the same record as `out/d8a64f17.a1/result.json`); logs: `out/d8a64f17.a1/steps/`
- recipe build-axioms, class B, toolchain leanprover/lean4:v4.36.0; job.py 36990dd8c35d
- deviations (0, each once): none
- statement match / axiom check inferred from Comparator's order of work; the source each mode was read from: C1 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C2 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt

Pass 3, current checkers (current Lean 4.36.0, the project's Lean 4.36.0):

- Selinger: exports by leanexport of the project's toolchain: theorems SHA-256 8be25c1a5ad09963 (6950157 bytes)
- Selinger: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/d8a64f17.a1/steps/06-cur-b0-C1.log`
- Selinger: C2 (`lake check --paranoid` of Lean 4.36.0) printed `Uses axioms: propext, Quot.sound, Classical.choice`: the axioms referred to by any constant in the solution export (Lake Check/Axioms.lean usedAxioms), not only by the theorem; printed only after every kernel accepted. A list, not a check (see Controls). Log `out/d8a64f17.a1/steps/08-cur-b0-C2.log`
- Selinger: C3 not run: the project's toolchain is the current one
- Selinger: exports by leanexport of the project's toolchain: theorems SHA-256 4429e24900c282c0 (6834032 bytes)
- Selinger: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/d8a64f17.a1/steps/10-cur-b1-C1.log`
- Selinger: C2 (`lake check --paranoid` of Lean 4.36.0) printed `Uses axioms: propext, Quot.sound, Classical.choice`: the axioms referred to by any constant in the solution export (Lake Check/Axioms.lean usedAxioms), not only by the theorem; printed only after every kernel accepted. A list, not a check (see Controls). Log `out/d8a64f17.a1/steps/12-cur-b1-C2.log`
- Selinger: C3 not run: the project's toolchain is the current one

| step | checker | build SHA-256 | from | answer | printed | declarations printed | other printed lines |
|---|---|---|---|---|---|---|---|
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | f00ef172a095fa1d88c5911c83f3c7ffa5f4e642968743602212ade8c7d2dd6b | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | accepts | accepted | 1786 | checked 1786 declarations |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 1785 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: 2 declarations hoisted ahead of the pinned Nat operations they ground: Nat.mul._f, Nat.mul; con-leche: accepted 1785 declarati |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 1785 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: 2 declarations hoisted ahead of the pinned Nat operations they ground: Nat.mul._f, Nat.mul; con-ron: accepted 1785 declarations (- |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | f00ef172a095fa1d88c5911c83f3c7ffa5f4e642968743602212ade8c7d2dd6b | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | accepts | accepted | 1763 | checked 1763 declarations |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 1762 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: 2 declarations hoisted ahead of the pinned Nat operations they ground: Nat.mul._f, Nat.mul; con-leche: accepted 1762 declarati |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 1762 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: 2 declarations hoisted ahead of the pinned Nat operations they ground: Nat.mul._f, Nat.mul; con-ron: accepted 1762 declarations (- |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |

### ff7f65c6 · esonde/unfair-polynomials-conjecture · commit eb51634eb8a7

- record: `results/ff7f65c6.json` (the same record as `out/ff7f65c6.a1/result.json`); logs: `out/ff7f65c6.a1/steps/`
- recipe lake-comparator, class A, toolchain leanprover/lean4:v4.35.0-rc2; job.py 36990dd8c35d
- pass1 (`comparator.json`): config as shipped: Lean default accepts (Lean default kernel accepts the solution); binaries: leanexport c45b64c047a9, leanchecker 56498ef44562
- pass2 (`comparator.json`, run as `tmp/pass2-0.json`): nanoda on, `lake comparator --solution-from-export` with the solution export pass 1 built: nanoda accepts (nanoda kernel accepts the solution); Lean default not_run; binaries: leanexport c45b64c047a9, nanoda_bin-7aa1 f00ef172a095, leanchecker 56498ef44562
- deviations (2, each once): the runner ran no `lake build` before `lake comparator`; pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record has exit_code null and stopped_by_runner true)
- statement match / axiom check inferred from Comparator's order of work; the source each mode was read from: passes 1 and 2: source: Lake's src/lake/Lake/CLI/Check.lean at v4.35.0-rc2, verifyCompare (:517) before runKernels (:518); verifyCompare runs compareAt (:526), then checkAxioms (:527), each through IO.ofExcept, so a failure stops the run; 'Running … kernel on solution' is printed at :409; C1 (lake comparator of Lean 4.36.0): source: Lake's src/lake/Lake/CLI/Check.lean at v4.36.0, verifyCompare (:517) before runKernels (:518); verifyCompare runs compareAt (:526), then checkAxioms (:527), each through IO.ofExcept, so a failure stops the run; 'Running … kernel on solution' is printed at :409; C2 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C3 (lake check of Lean 4.35.0-rc2): Lake's src/lake/Lake/CLI/Check.lean at v4.35.0-rc2: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt

Pass 3, current checkers (current Lean 4.36.0, the project's Lean 4.35.0-rc2):

- comparator.json: exports by leanexport of the project's toolchain: challenge SHA-256 79ad3ec7eb6f1b0d (68158413 bytes, no pass-1 copy to compare); solution SHA-256 eda93cfafd4bcfb9 (394379116 bytes, byte-identical to pass 1's capture)
- comparator.json: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match pass, axiom check pass; log `out/ff7f65c6.a1/steps/07-cur-0-C1.log`
- comparator.json: C2 (`lake check --paranoid` of Lean 4.36.0) printed `Uses axioms: propext, Quot.sound, Classical.choice`: the axioms referred to by any constant in the solution export (Lake Check/Axioms.lean usedAxioms), not only by the theorem; printed only after every kernel accepted. A list, not a check (see Controls). Log `out/ff7f65c6.a1/steps/08-cur-0-C2.log`
- comparator.json: C3 (`lake check --paranoid` of Lean 4.35.0-rc2) printed `Uses axioms: propext, Quot.sound, Classical.choice`: the axioms referred to by any constant in the solution export (Lake Check/Axioms.lean usedAxioms), not only by the theorem; printed only after every kernel accepted. A list, not a check (see Controls). Log `out/ff7f65c6.a1/steps/09-cur-0-C3.log`

| step | checker | build SHA-256 | from | answer | printed | declarations printed | other printed lines |
|---|---|---|---|---|---|---|---|
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | accepts | accepted | 55126 | checked 55126 declarations |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 55125 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: accepted 55125 declarations (--verified) |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 55125 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: accepted 55125 declarations (--verified) |
| C3 | Lean 4.35.0-rc2 paranoid kernel (leanchecker-paranoid) | e1e3163f5d25eb910e9c1bf2b05e18570d8a29b400035a2f8aa893e70cb44df4 | Lean 4.35.0-rc2 bundle | accepts | accepted | - | - |
| C3 | lean4lean (Lean 4.35.0-rc2 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.35.0-rc2 bundle | accepts | accepted | 55126 | checked 55126 declarations |
| C3 | nanoda (pin unknown) (Lean 4.35.0-rc2 bundle) | 0296313642743674f9529837ab2b4f4639a293b3d68b70f43d145a1af3dc46ce | Lean 4.35.0-rc2 bundle | accepts | accepted | - | - |
| C3 | con-leche (Lean 4.35.0-rc2 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.35.0-rc2 bundle | accepts | accepted | 55125 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: accepted 55125 declarations (--verified) |
| C3 | con-ron (Lean 4.35.0-rc2 bundle) | b7c0da6c6dc11209b49dde4513125fdf3ebf0a3a65f0b51b02619646a52f6690 | Lean 4.35.0-rc2 bundle | accepts | accepted | 55125 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: accepted 55125 declarations (--verified) |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |
| C3 | Lean 4.35.0-rc2 kernel (inside --paranoid) | 56498ef44562dea791751d32b20876b0f07afb0c0e9eacbbbc79567eb592a7b4 | Lean 4.35.0-rc2 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |

## Controls

Control sets: `results/ctl-ax-v4.35.0-cur.json`, `results/ctl-ax-v4.36.0-cur.json`, `results/ctl-lakeexp-v4.35.0-rc2-cur.json`. `summary.md` lists whether each case of passes 1 and 2 matched its rule. Pass 3 on the controls, as the trigger's gate read it:

- ctl-ax-v4.35.0-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-ax-v4.35.0-cur answers per checker: Lean 4.35.0 paranoid kernel (leanchecker-paranoid): accepts; Lean 4.36.0 kernel: accepts; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts; con-leche 67f04630 (Lean 4.35.0 bundle): accepts/no_answer; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer; con-ron dd8d8218 (Lean 4.35.0 bundle): accepts/no_answer; lean4lean (Lean 4.35.0 bundle): accepts; lean4lean (Lean 4.36.0 bundle): accepts; nanoda 3a240721 (Lean 4.35.0 bundle): accepts/no_answer; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer; nanoda 7aa17cf: accepts/no_answer
- ctl-ax-v4.36.0-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-ax-v4.36.0-cur answers per checker: Lean 4.36.0 kernel: accepts; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer; lean4lean (Lean 4.36.0 bundle): accepts; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer; nanoda 7aa17cf: accepts/no_answer
- ctl-lakeexp-v4.35.0-rc2-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-lakeexp-v4.35.0-rc2-cur answers per checker: Lean 4.35.0-rc2 paranoid kernel (leanchecker-paranoid): accepts/rejects; Lean 4.36.0 kernel: accepts/no_answer; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts/no_answer; con-leche (Lean 4.35.0-rc2 bundle): accepts/no_answer/rejects; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer; con-ron (Lean 4.35.0-rc2 bundle): accepts/no_answer/rejects; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer; lean4lean (Lean 4.35.0-rc2 bundle): accepts/no_answer; lean4lean (Lean 4.36.0 bundle): accepts/no_answer; nanoda (pin unknown) (Lean 4.35.0-rc2 bundle): accepts/no_answer/rejects; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer
- gate: pass

### What each checker build printed on the kernel-bad controls

A5.kernel and A8.kernel-nanoda add an ill-typed proof with the elaborator's kernel check skipped. The rule: A failure printed from the checker's own type-check code is a refusal (refused: type error; refused: def_eq assertion, nanoda's assert_def_eq in its type checker, which names no declaration); any other failure counts as a crash, never as a refusal: a panic outside the type check (nanoda's "declaration not found" in infer_const, tc.rs:230), lean4lean's PANIC in Lean's environment-extension code (Lake sets LEAN_ABORT_ON_PANIC=1, so it ends with signal 6), an exit status with no message. A kernel that cannot find a constant of the export ("(kernel) unknown constant", e.g. a newer bundle's lean4lean on an export made by an older toolchain) gave no answer: the export was not readable for it. Lean's own checkers print no message under --silent: the runner runs the same binary on the same export once more without --silent, and the words in the table marked "separate run" are that run's (that binary prints its verdict as "Lean default kernel rejects the solution"). A refusal counts only if the same build accepted every good control it ran on.

| build SHA-256 | checker | case | printed | counted as a refusal |
|---|---|---|---|---|
| 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | con-leche b46cb0e6 (Lean 4.36.0 bundle) = con-leche (Lean 4.35.0-rc2 bundle) | A5.kernel (C2), ctl-lakeexp-v4.35.0-rc2-cur | refused: type error: con-leche: invalid: type mismatch in theorem NegCtl.kernelBad [at theorem NegCtl.kernelBad, fold position 9] (--verified) t=4.3s | yes |
| 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | con-leche b46cb0e6 (Lean 4.36.0 bundle) = con-leche (Lean 4.35.0-rc2 bundle) | A5.kernel (C3), ctl-lakeexp-v4.35.0-rc2-cur | refused: type error: con-leche: invalid: type mismatch in theorem NegCtl.kernelBad [at theorem NegCtl.kernelBad, fold position 9] (--verified) t=4.3s | yes |
| 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | con-leche b46cb0e6 (Lean 4.36.0 bundle) = con-leche (Lean 4.35.0-rc2 bundle) | A8.kernel-nanoda (C2), ctl-lakeexp-v4.35.0-rc2-cur | refused: type error: con-leche: invalid: type mismatch in theorem NegCtl.kernelBad [at theorem NegCtl.kernelBad, fold position 9] (--verified) t=4.3s | yes |
| 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | con-leche b46cb0e6 (Lean 4.36.0 bundle) = con-leche (Lean 4.35.0-rc2 bundle) | A8.kernel-nanoda (C3), ctl-lakeexp-v4.35.0-rc2-cur | refused: type error: con-leche: invalid: type mismatch in theorem NegCtl.kernelBad [at theorem NegCtl.kernelBad, fold position 9] (--verified) t=4.3s | yes |
| b7c0da6c6dc11209b49dde4513125fdf3ebf0a3a65f0b51b02619646a52f6690 | con-ron (Lean 4.35.0-rc2 bundle) | A5.kernel (C3), ctl-lakeexp-v4.35.0-rc2-cur | refused: type error: con-ron: rejected: type mismatch in declaration [at thm NegCtl.kernelBad, fold position 9] (--verified) t=7.553s | yes |
| b7c0da6c6dc11209b49dde4513125fdf3ebf0a3a65f0b51b02619646a52f6690 | con-ron (Lean 4.35.0-rc2 bundle) | A8.kernel-nanoda (C3), ctl-lakeexp-v4.35.0-rc2-cur | refused: type error: con-ron: rejected: type mismatch in declaration [at thm NegCtl.kernelBad, fold position 9] (--verified) t=7.542s | yes |
| 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | con-ron cb54c9a4 (Lean 4.36.0 bundle) | A5.kernel (C2), ctl-lakeexp-v4.35.0-rc2-cur | refused: type error: con-ron: rejected: type mismatch in declaration [at thm NegCtl.kernelBad, fold position 9] (--verified) t=7.393s | yes |
| 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | con-ron cb54c9a4 (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2), ctl-lakeexp-v4.35.0-rc2-cur | refused: type error: con-ron: rejected: type mismatch in declaration [at thm NegCtl.kernelBad, fold position 9] (--verified) t=7.415s | yes |
| 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | lean4lean (Lean 4.36.0 bundle) = lean4lean (Lean 4.35.0-rc2 bundle) | A5.kernel (C2), ctl-lakeexp-v4.35.0-rc2-cur | crashed (killed by signal 6): PANIC at _private.Lean.Environment.0.Lean.EnvExtension.getStateImpl Lean.Environment:1376:4: invalid environment extension has been accessed | no |
| 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | lean4lean (Lean 4.36.0 bundle) = lean4lean (Lean 4.35.0-rc2 bundle) | A5.kernel (C3), ctl-lakeexp-v4.35.0-rc2-cur | crashed (killed by signal 6): PANIC at _private.Lean.Environment.0.Lean.EnvExtension.getStateImpl Lean.Environment:1376:4: invalid environment extension has been accessed | no |
| 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | lean4lean (Lean 4.36.0 bundle) = lean4lean (Lean 4.35.0-rc2 bundle) | A8.kernel-nanoda (C2), ctl-lakeexp-v4.35.0-rc2-cur | crashed (killed by signal 6): PANIC at _private.Lean.Environment.0.Lean.EnvExtension.getStateImpl Lean.Environment:1376:4: invalid environment extension has been accessed | no |
| 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | lean4lean (Lean 4.36.0 bundle) = lean4lean (Lean 4.35.0-rc2 bundle) | A8.kernel-nanoda (C3), ctl-lakeexp-v4.35.0-rc2-cur | crashed (killed by signal 6): PANIC at _private.Lean.Environment.0.Lean.EnvExtension.getStateImpl Lean.Environment:1376:4: invalid environment extension has been accessed | no |
| 56498ef44562dea791751d32b20876b0f07afb0c0e9eacbbbc79567eb592a7b4 | Lean 4.35.0-rc2 kernel (inside --paranoid) | A5.kernel (C3, inside --paranoid), ctl-lakeexp-v4.35.0-rc2-cur | exit status only, no message (exit 1): not counted as a refusal | no |
| 56498ef44562dea791751d32b20876b0f07afb0c0e9eacbbbc79567eb592a7b4 | Lean 4.35.0-rc2 kernel (inside --paranoid) | A8.kernel-nanoda (C3, inside --paranoid), ctl-lakeexp-v4.35.0-rc2-cur | exit status only, no message (exit 1): not counted as a refusal | no |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A5.kernel (C1), ctl-lakeexp-v4.35.0-rc2-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A5.kernel (C2, inside --paranoid), ctl-lakeexp-v4.35.0-rc2-cur | exit status only, no message (exit 1): not counted as a refusal | no |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A8.kernel-nanoda (C1), ctl-lakeexp-v4.35.0-rc2-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A8.kernel-nanoda (C2, inside --paranoid), ctl-lakeexp-v4.35.0-rc2-cur | exit status only, no message (exit 1): not counted as a refusal | no |
| e1e3163f5d25eb910e9c1bf2b05e18570d8a29b400035a2f8aa893e70cb44df4 | Lean 4.35.0-rc2 paranoid kernel (leanchecker-paranoid) | A5.kernel (C3), ctl-lakeexp-v4.35.0-rc2-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| e1e3163f5d25eb910e9c1bf2b05e18570d8a29b400035a2f8aa893e70cb44df4 | Lean 4.35.0-rc2 paranoid kernel (leanchecker-paranoid) | A8.kernel-nanoda (C3), ctl-lakeexp-v4.35.0-rc2-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | A5.kernel (C2), ctl-lakeexp-v4.35.0-rc2-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | A8.kernel-nanoda (C2), ctl-lakeexp-v4.35.0-rc2-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| f00ef172a095fa1d88c5911c83f3c7ffa5f4e642968743602212ade8c7d2dd6b | nanoda (Comparator's pass 2) | A5.kernel (pass 2), ctl-lakeexp-v4.35.0-rc2-cur | refused the bad proof (Comparator's pass 2) | yes |
| f00ef172a095fa1d88c5911c83f3c7ffa5f4e642968743602212ade8c7d2dd6b | nanoda (Comparator's pass 2) | A8.kernel-nanoda (pass 2), ctl-lakeexp-v4.35.0-rc2-cur | refused the bad proof (Comparator's pass 2) | yes |
| 0296313642743674f9529837ab2b4f4639a293b3d68b70f43d145a1af3dc46ce | nanoda (pin unknown) (Lean 4.35.0-rc2 bundle) | A5.kernel (C3), ctl-lakeexp-v4.35.0-rc2-cur | refused: def_eq assertion failed (nanoda's type check, tc.rs:955); no declaration named | yes |
| 0296313642743674f9529837ab2b4f4639a293b3d68b70f43d145a1af3dc46ce | nanoda (pin unknown) (Lean 4.35.0-rc2 bundle) | A8.kernel-nanoda (C3), ctl-lakeexp-v4.35.0-rc2-cur | refused: def_eq assertion failed (nanoda's type check, tc.rs:955); no declaration named | yes |
| 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | nanoda 4c544ed4 (Lean 4.36.0 bundle) | A5.kernel (C2), ctl-lakeexp-v4.35.0-rc2-cur | refused: def_eq assertion failed (nanoda's type check, tc.rs:955); no declaration named | yes |
| 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | nanoda 4c544ed4 (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2), ctl-lakeexp-v4.35.0-rc2-cur | refused: def_eq assertion failed (nanoda's type check, tc.rs:955); no declaration named | yes |

### The axiom list

No control shows `lake check`'s axiom list naming a non-standard axiom: on A3.axiom, A4.sorry, A6.native `lake check` stopped before the list (nanoda failed first; Lake's error line in the step logs 31:27, 32:27, 37:27, 38:27, 51:27, 52:27); Lake prints the list only after every kernel accepted. Only Comparator's axiom check is control-tested.

- A3.axiom (C2): axiom list not_printed; Lake stopped at `out/ctl-lakeexp-v4.35.0-rc2-cur.a1/steps/31-cur-2-C2.log` line 27: nanoda exited with 101
- A3.axiom (C3): axiom list not_printed; Lake stopped at `out/ctl-lakeexp-v4.35.0-rc2-cur.a1/steps/32-cur-2-C3.log` line 27: nanoda exited with 101
- A4.sorry (C2): axiom list not_printed; Lake stopped at `out/ctl-lakeexp-v4.35.0-rc2-cur.a1/steps/37-cur-3-C2.log` line 27: nanoda exited with 101
- A4.sorry (C3): axiom list not_printed; Lake stopped at `out/ctl-lakeexp-v4.35.0-rc2-cur.a1/steps/38-cur-3-C3.log` line 27: nanoda exited with 101
- A6.native (C2): axiom list not_printed; Lake stopped at `out/ctl-lakeexp-v4.35.0-rc2-cur.a1/steps/51-cur-5-C2.log` line 27: nanoda exited with 101
- A6.native (C3): axiom list not_printed; Lake stopped at `out/ctl-lakeexp-v4.35.0-rc2-cur.a1/steps/52-cur-5-C3.log` line 27: nanoda exited with 101

Measurements only: a record says what the tools printed, never that a claim is true. Not peer review.
