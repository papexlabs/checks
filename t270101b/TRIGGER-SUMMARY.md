# Round t270101b: summary written by the trigger

Written by the trigger's public-summary step from the records in this folder (results/*.json, out/CLAIM.aN/ and their step logs). `summary.md` and `summary.json` are the batch summary script's files, copied unchanged: where they say `ctl_copy/out/X`, the file is `out/X` here; they may list a deviation a second time where the record already lists it, and their pointer for the statement-match inference names a local notes file of batch 1 that is not published (each record names its source in `inference_source`, repeated below).

Runner: `runner/box/job.py`, version "tr8 2026-12-22 (tr7 + a class-B hand plan may let the build go on after a Lean PANIC, as Lean does by default)", SHA-256 8e709394f577aec83caa964b96dd745a047d36f760976c190870fd9e819f4c5c (the hash every result.json here records in runner.job_py_sha256).

## Claims

### 2be1f745 · 6/clank-lab · commit 207038beef7e

- record: `results/2be1f745.json` (the same record as `out/2be1f745.a1/result.json`); logs: `out/2be1f745.a1/steps/`
- recipe build-axioms, class B, toolchain leanprover/lean4:v4.34.0; job.py 8e709394f577
- deviations (0, each once): none
- statement match / axiom check inferred from Comparator's order of work; the source each mode was read from: C1 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C2 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt

Pass 3, current checkers (current Lean 4.36.0, the project's Lean 4.34.0):

- Challenge: exports by lean4export built for the project's toolchain: theorems SHA-256 9d69d0e2cecb8828 (158688511 bytes)
- Challenge: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/2be1f745.a1/steps/07-cur-b0-C1.log`
- Challenge: C2 printed no axiom list: a kernel did not accept, and lake check lists the axioms only after every kernel accepted (runKernels throws before checkUsedAxioms)
- Challenge: C3 not run: the project's toolchain has no lake check --paranoid (it came with v4.35.0-rc2)
- Challenge: exports by lean4export built for the project's toolchain: theorems SHA-256 34088d481197a36e (70833700 bytes)
- Challenge: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/2be1f745.a1/steps/11-cur-b1-C1.log`
- Challenge: C2 printed no axiom list: a kernel did not accept, and lake check lists the axioms only after every kernel accepted (runKernels throws before checkUsedAxioms)
- Challenge: C3 not run: the project's toolchain has no lake check --paranoid (it came with v4.35.0-rc2)

| step | checker | build SHA-256 | from | answer | printed | declarations printed | other printed lines |
|---|---|---|---|---|---|---|---|
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | 321e5f06e5fde62561eaf69bf73dbdbd6665ffb19b074ec1d98fea5e35042921 | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | no_answer | no answer: unknown constant 'Decidable.intro' at Nat.mod (a Lean 4.36.0 checker on an export made by Lean 4.34.0); not counted as a refusal | - | - |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 27230 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: accepted 27230 declarations (--verified) |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 27230 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: accepted 27230 declarations (--verified) |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | 321e5f06e5fde62561eaf69bf73dbdbd6665ffb19b074ec1d98fea5e35042921 | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | no_answer | no answer: unknown constant 'Decidable.intro' at Nat.mod (a Lean 4.36.0 checker on an export made by Lean 4.34.0); not counted as a refusal | - | - |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 14813 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: accepted 14813 declarations (--verified) |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 14813 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: accepted 14813 declarations (--verified) |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |

### 319763f1 · RayjunWang/EPPAtournaments · commit 44bb477c26e7

- record: `results/319763f1.json` (the same record as `out/319763f1.a1/result.json`); logs: `out/319763f1.a1/steps/`
- recipe build-axioms, class B, toolchain leanprover/lean4:v4.33.1; job.py 8e709394f577
- deviations (0, each once): none
- statement match / axiom check inferred from Comparator's order of work; the source each mode was read from: C1 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C2 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt

Pass 3, current checkers (current Lean 4.36.0, the project's Lean 4.33.1):

- EPPATournaments: exports by lean4export built for the project's toolchain: theorems SHA-256 ec90739585e196e1 (131856757 bytes)
- EPPATournaments: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/319763f1.a1/steps/07-cur-b0-C1.log`
- EPPATournaments: C2 printed no axiom list: a kernel did not accept, and lake check lists the axioms only after every kernel accepted (runKernels throws before checkUsedAxioms)
- EPPATournaments: C3 not run: the project's toolchain has no lake check --paranoid (it came with v4.35.0-rc2)

| step | checker | build SHA-256 | from | answer | printed | declarations printed | other printed lines |
|---|---|---|---|---|---|---|---|
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | 321e5f06e5fde62561eaf69bf73dbdbd6665ffb19b074ec1d98fea5e35042921 | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | no_answer | no answer: unknown constant 'Decidable.intro' at Nat.mod (a Lean 4.36.0 checker on an export made by Lean 4.33.1); not counted as a refusal | - | - |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 24099 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: accepted 24099 declarations (--verified) |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 24099 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: accepted 24099 declarations (--verified) |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |

### 6cd77686 · tomabou/edmonds-2r · commit 36c97e059077

- record: `results/6cd77686.json` (the same record as `out/6cd77686.a1/result.json`); logs: `out/6cd77686.a1/steps/`
- recipe build-axioms, class B, toolchain leanprover/lean4:v4.28.0; job.py 8e709394f577
- deviations (0, each once): none
- statement match / axiom check inferred from Comparator's order of work; the source each mode was read from: C1 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C2 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt

Pass 3, current checkers (current Lean 4.36.0, the project's Lean 4.28.0):

- Edmonds: exports by lean4export built for the project's toolchain: theorems SHA-256 9ee3cbc06faa58ae (172892478 bytes)
- Edmonds: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/6cd77686.a1/steps/07-cur-b0-C1.log`
- Edmonds: C2 printed no axiom list: a kernel did not accept, and lake check lists the axioms only after every kernel accepted (runKernels throws before checkUsedAxioms)
- Edmonds: C3 not run: the project's toolchain has no lake check --paranoid (it came with v4.35.0-rc2)

| step | checker | build SHA-256 | from | answer | printed | declarations printed | other printed lines |
|---|---|---|---|---|---|---|---|
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | 321e5f06e5fde62561eaf69bf73dbdbd6665ffb19b074ec1d98fea5e35042921 | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | no_answer | no answer: unknown constant 'Decidable.intro' at Nat.mod (a Lean 4.36.0 checker on an export made by Lean 4.28.0); not counted as a refusal | - | - |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | no_answer | exit status only, no message (exit 2): not counted as a refusal | - | con-leche: 2 inductive blocks modelled in-process: SymbolicRank.Indexed.Word, Lean.Syntax (60 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: 1 declarations hoisted ahead of the pinned Nat operations they ground: Nat.mul; con-leche: not impl |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | no_answer | exit status only, no message (exit 2): not counted as a refusal | - | con-ron: 2 inductive blocks modelled in-process: SymbolicRank.Indexed.Word, Lean.Syntax (60 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: 1 declarations hoisted ahead of the pinned Nat operations they ground: Nat.mul; con-ron: declined: unsu |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |

### 6e1fb230 · aravindkarthigeyan/eulerian-chip-firing-lean · commit cf79ee16db71

- record: `results/6e1fb230.json` (the same record as `out/6e1fb230.a1/result.json`); logs: `out/6e1fb230.a1/steps/`
- recipe build-axioms, class B, toolchain leanprover/lean4:v4.35.0; job.py 8e709394f577
- deviations (0, each once): none
- statement match / axiom check inferred from Comparator's order of work; the source each mode was read from: C1 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C2 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C3 (lake check of Lean 4.35.0): Lake's src/lake/Lake/CLI/Check.lean at v4.35.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt

Pass 3, current checkers (current Lean 4.36.0, the project's Lean 4.35.0):

- ChipFiring.Halting: exports by leanexport of the project's toolchain: theorems SHA-256 83f3e7aed2e5dd4c (189032102 bytes)
- ChipFiring.Halting: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/6e1fb230.a1/steps/07-cur-b0-C1.log`
- ChipFiring.Halting: C2 printed no axiom list: no 'Uses …' line in the log (exit None)
- ChipFiring.Halting: C3 printed no axiom list: no 'Uses …' line in the log (exit None)
- ChipFiring.Halting: exports by leanexport of the project's toolchain: theorems SHA-256 b79c4b9f32ce59ea (189083687 bytes)
- ChipFiring.Halting: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/6e1fb230.a1/steps/12-cur-b1-C1.log`
- ChipFiring.Halting: C2 printed no axiom list: no 'Uses …' line in the log (exit None)
- ChipFiring.Halting: C3 printed no axiom list: no 'Uses …' line in the log (exit None)
- ChipFiring.Halting: exports by leanexport of the project's toolchain: theorems SHA-256 aee160abe8041045 (189084650 bytes)
- ChipFiring.Halting: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/6e1fb230.a1/steps/17-cur-b2-C1.log`
- ChipFiring.Halting: C2 printed no axiom list: no 'Uses …' line in the log (exit None)
- ChipFiring.Halting: C3 printed no axiom list: no 'Uses …' line in the log (exit None)

| step | checker | build SHA-256 | from | answer | printed | declarations printed | other printed lines |
|---|---|---|---|---|---|---|---|
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | 321e5f06e5fde62561eaf69bf73dbdbd6665ffb19b074ec1d98fea5e35042921 | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | accepts | accepted | 27420 | checked 27420 declarations |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | no_answer | no verdict | - | - |
| C3 | Lean 4.35.0 paranoid kernel (leanchecker-paranoid) | 75faa63ffbbaf94aa4e15a24477eff8069e314123093b5812a362fb78fcadc9f | Lean 4.35.0 bundle | accepts | accepted | - | - |
| C3 | lean4lean (Lean 4.35.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.35.0 bundle | accepts | accepted | 27420 | checked 27420 declarations |
| C3 | nanoda 3a240721 (Lean 4.35.0 bundle) | c240b74c152a6b5f5a3abc51045d325effff746b6db40d2fe46b84a10bd63610 | Lean 4.35.0 bundle | no_answer | no verdict | - | - |
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | 321e5f06e5fde62561eaf69bf73dbdbd6665ffb19b074ec1d98fea5e35042921 | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | accepts | accepted | 27419 | checked 27419 declarations |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | no_answer | no verdict | - | - |
| C3 | Lean 4.35.0 paranoid kernel (leanchecker-paranoid) | 75faa63ffbbaf94aa4e15a24477eff8069e314123093b5812a362fb78fcadc9f | Lean 4.35.0 bundle | accepts | accepted | - | - |
| C3 | lean4lean (Lean 4.35.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.35.0 bundle | accepts | accepted | 27419 | checked 27419 declarations |
| C3 | nanoda 3a240721 (Lean 4.35.0 bundle) | c240b74c152a6b5f5a3abc51045d325effff746b6db40d2fe46b84a10bd63610 | Lean 4.35.0 bundle | no_answer | no verdict | - | - |
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | 321e5f06e5fde62561eaf69bf73dbdbd6665ffb19b074ec1d98fea5e35042921 | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | accepts | accepted | 27420 | checked 27420 declarations |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | no_answer | no verdict | - | - |
| C3 | Lean 4.35.0 paranoid kernel (leanchecker-paranoid) | 75faa63ffbbaf94aa4e15a24477eff8069e314123093b5812a362fb78fcadc9f | Lean 4.35.0 bundle | accepts | accepted | - | - |
| C3 | lean4lean (Lean 4.35.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.35.0 bundle | accepts | accepted | 27420 | checked 27420 declarations |
| C3 | nanoda 3a240721 (Lean 4.35.0 bundle) | c240b74c152a6b5f5a3abc51045d325effff746b6db40d2fe46b84a10bd63610 | Lean 4.35.0 bundle | no_answer | no verdict | - | - |

### 7f942420 · mathdiscoveries/grunbaum-affine-diameters-conjecture · commit fa857f41767e

- record: `results/7f942420.json` (the same record as `out/7f942420.a1/result.json`); logs: `out/7f942420.a1/steps/`
- recipe lake-comparator, class A, toolchain leanprover/lean4:v4.35.0; job.py 8e709394f577
- pass1 (`comparator.json`): config as shipped: Lean default accepts (Lean default kernel accepts the solution); binaries: leanexport 51fbcd9a90f1, leanchecker 525f3825e509
- pass2 (`comparator.json`, run as `tmp/pass2-0.json`): nanoda on, `lake comparator --solution-from-export` with the solution export pass 1 built: nanoda accepts (nanoda kernel accepts the solution); Lean default not_run; binaries: leanexport 51fbcd9a90f1, nanoda_bin-7aa1 321e5f06e5fd, leanchecker 525f3825e509
- deviations (2, each once): the runner ran no `lake build` before `lake comparator`; pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record has exit_code null and stopped_by_runner true)
- statement match / axiom check inferred from Comparator's order of work; the source each mode was read from: passes 1 and 2: source: Lake's src/lake/Lake/CLI/Check.lean at v4.35.0, verifyCompare (:517) before runKernels (:518); verifyCompare runs compareAt (:526), then checkAxioms (:527), each through IO.ofExcept, so a failure stops the run; 'Running … kernel on solution' is printed at :409; C1 (lake comparator of Lean 4.36.0): source: Lake's src/lake/Lake/CLI/Check.lean at v4.36.0, verifyCompare (:517) before runKernels (:518); verifyCompare runs compareAt (:526), then checkAxioms (:527), each through IO.ofExcept, so a failure stops the run; 'Running … kernel on solution' is printed at :409; C2 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C3 (lake check of Lean 4.35.0): Lake's src/lake/Lake/CLI/Check.lean at v4.35.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt

Pass 3, current checkers (current Lean 4.36.0, the project's Lean 4.35.0):

- comparator.json: exports by leanexport of the project's toolchain: challenge SHA-256 f9bad3805ef4c363 (40458867 bytes, no pass-1 copy to compare); solution SHA-256 fd577f0c51632edb (205186478 bytes, byte-identical to pass 1's capture)
- comparator.json: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match pass, axiom check pass; log `out/7f942420.a1/steps/07-cur-0-C1.log`
- comparator.json: C2 (`lake check --paranoid` of Lean 4.36.0) printed `Uses axioms: propext, Quot.sound, Classical.choice`: the axioms referred to by any constant in the solution export (Lake Check/Axioms.lean usedAxioms), not only by the theorem; printed only after every kernel accepted. A list, not a check (see Controls). Log `out/7f942420.a1/steps/08-cur-0-C2.log`
- comparator.json: C3 (`lake check --paranoid` of Lean 4.35.0) printed `Uses axioms: propext, Quot.sound, Classical.choice`: the axioms referred to by any constant in the solution export (Lake Check/Axioms.lean usedAxioms), not only by the theorem; printed only after every kernel accepted. A list, not a check (see Controls). Log `out/7f942420.a1/steps/09-cur-0-C3.log`

| step | checker | build SHA-256 | from | answer | printed | declarations printed | other printed lines |
|---|---|---|---|---|---|---|---|
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | accepts | accepted | 30174 | checked 30174 declarations |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 30173 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: accepted 30173 declarations (--verified) |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 30173 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: accepted 30173 declarations (--verified) |
| C3 | Lean 4.35.0 paranoid kernel (leanchecker-paranoid) | 75faa63ffbbaf94aa4e15a24477eff8069e314123093b5812a362fb78fcadc9f | Lean 4.35.0 bundle | accepts | accepted | - | - |
| C3 | lean4lean (Lean 4.35.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.35.0 bundle | accepts | accepted | 30174 | checked 30174 declarations |
| C3 | nanoda 3a240721 (Lean 4.35.0 bundle) | c240b74c152a6b5f5a3abc51045d325effff746b6db40d2fe46b84a10bd63610 | Lean 4.35.0 bundle | accepts | accepted | - | - |
| C3 | con-leche 67f04630 (Lean 4.35.0 bundle) | 1e65ffc8b0b3028741ed18750b6938d3a0eb11f67ae42aea4bcea85ecbb3bd8f | Lean 4.35.0 bundle | accepts | accepted | 30177 | con-leche: accepted 30177 declarations (--verified) |
| C3 | con-ron dd8d8218 (Lean 4.35.0 bundle) | dffb74c9f1ef654d69948beacd7865746a2144d560fe37fcfb84d4d374ad52c8 | Lean 4.35.0 bundle | accepts | accepted | 30177 | con-ron: accepted 30177 declarations (--verified) |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |
| C3 | Lean 4.35.0 kernel (inside --paranoid) | 525f3825e509584271babe5dfc397197ff703153de9d227e26e5b8d0b8a8904c | Lean 4.35.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |

### 8313791e · x-jn/invertible-operator-shifts · commit a9bd069c8432

- record: `results/8313791e.json` (the same record as `out/8313791e.a1/result.json`); logs: `out/8313791e.a1/steps/`
- recipe lake-comparator, class A, toolchain leanprover/lean4:v4.37.1; job.py 8e709394f577
- pass1 (`comparator.json`): config as shipped: Lean default accepts (Lean default kernel accepts the solution); binaries: leanexport fe84fd4fe88f, leanchecker 9b1658911824
- pass2 (`comparator.json`, run as `tmp/pass2-0.json`): nanoda on, `lake comparator --solution-from-export` with the solution export pass 1 built: nanoda accepts (nanoda kernel accepts the solution); Lean default not_run; binaries: leanexport fe84fd4fe88f, nanoda_bin-7aa1 321e5f06e5fd, leanchecker 9b1658911824
- deviations (2, each once): the runner ran no `lake build` before `lake comparator`; pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record has exit_code null and stopped_by_runner true)
- statement match / axiom check inferred from Comparator's order of work; the source each mode was read from: passes 1 and 2: source: Lake's src/lake/Lake/CLI/Check.lean at v4.37.1, verifyCompare (:676) before runKernels (:677); verifyCompare runs compareAt (:686), then checkAxioms (:689), each through IO.ofExcept, so a failure stops the run; 'Running … kernel on solution' is printed at :561; C1 (lake comparator of Lean 4.36.0): source: Lake's src/lake/Lake/CLI/Check.lean at v4.36.0, verifyCompare (:517) before runKernels (:518); verifyCompare runs compareAt (:526), then checkAxioms (:527), each through IO.ofExcept, so a failure stops the run; 'Running … kernel on solution' is printed at :409; C2 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C3 (lake check of Lean 4.37.1): source: Lake's src/lake/Lake/CLI/Check.lean at v4.37.1, verifyCompare (:676) before runKernels (:677); verifyCompare runs compareAt (:686), then checkAxioms (:689), each through IO.ofExcept, so a failure stops the run; 'Running … kernel on solution' is printed at :561

Pass 3, current checkers (current Lean 4.36.0, the project's Lean 4.37.1):

- comparator.json: exports by leanexport of the project's toolchain: challenge SHA-256 dc1a8c46e9f089ed (361903366 bytes, no pass-1 copy to compare); solution SHA-256 6f65d61371dba717 (500509946 bytes, byte-identical to pass 1's capture)
- comparator.json: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match pass, axiom check pass; log `out/8313791e.a1/steps/07-cur-0-C1.log`
- comparator.json: C2 printed no axiom list: a kernel did not accept, and lake check lists the axioms only after every kernel accepted (runKernels throws before checkUsedAxioms)
- comparator.json: C3 (`lake check --paranoid` of Lean 4.37.1) printed `Uses axioms: propext, Classical.choice, Quot.sound`: the axioms referred to by any constant in the solution export (Lake Check/Axioms.lean usedAxioms), not only by the theorem; printed only after every kernel accepted. A list, not a check (see Controls). Log `out/8313791e.a1/steps/09-cur-0-C3.log`

| step | checker | build SHA-256 | from | answer | printed | declarations printed | other printed lines |
|---|---|---|---|---|---|---|---|
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | accepts | accepted | 64518 | checked 64518 declarations |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | no_answer | exit status only, no message (exit 2): not counted as a refusal | - | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: not implemented yet: unsupported Nat.div/mod spelling (Nat.land: no pin variant matched — leanprover/lean4:v4.33.0: pin or cer |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | no_answer | exit status only, no message (exit 2): not counted as a refusal | - | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: declined: unsupported Nat.div/mod spelling: no pin variant matched [at def Nat.land, fold position 1705] (--verified) t=4.169s |
| C3 | Lean 4.37.1 paranoid kernel (leanchecker-paranoid) | 267684d6121f86c178b2382e59c935c7c0f8112c930e2be68929ca9487b34fac | Lean 4.37.1 bundle | accepts | accepted | - | - |
| C3 | lean4lean (Lean 4.37.1 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.37.1 bundle | accepts | accepted | 64518 | checked 64518 declarations |
| C3 | nanoda (pin unknown) (Lean 4.37.1 bundle) | 343766730eaddba3fa00c5e9219fdf780b2f7b61d01af958176577d87b026801 | Lean 4.37.1 bundle | accepts | accepted | - | - |
| C3 | con-leche (Lean 4.37.1 bundle) | 972ec9d2caf1044e0f29eeb67a55a3836a46a8f2d1b56fb3f85a55edd31b0c69 | Lean 4.37.1 bundle | accepts | accepted | 64521 | con-leche: stats: phases: parse 0.8s (index 0.0s), check 6.9s; con-leche: stats: check pool: 6.944s wall, 8 workers, 64521 records, busy 55.184s (99.3%); tail 0.057s after the last start, 8 busy then, 0.153s worker-time in it (33.3%); con-leche: stats: peak RSS 0.75 GiB; con-leche: accepted 64521 de |
| C3 | con-ron (Lean 4.37.1 bundle) | 69e114ab61e2085b65f09e7704d06bdcaf6c1ca05cde6d22923887c58ce323f4 | Lean 4.37.1 bundle | accepts | accepted | 64521 | con-ron: accepted 64521 declarations (--verified) |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |
| C3 | Lean 4.37.1 kernel (inside --paranoid) | 9b16589118248301962af443e432b8993c65d5d7ba400bc4fc6e88505c34c607 | Lean 4.37.1 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |

### e9a58a59 · F1Justin/MathLab · commit 5bd50398a4d0

- record: `results/e9a58a59.json` (the same record as `out/e9a58a59.a1/result.json`); logs: `out/e9a58a59.a1/steps/`
- recipe build-axioms, class B, toolchain leanprover/lean4:v4.36.0; job.py 8e709394f577
- deviations (0, each once): none
- statement match / axiom check inferred from Comparator's order of work; the source each mode was read from: C1 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C2 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt

Pass 3, current checkers (current Lean 4.36.0, the project's Lean 4.36.0):

- Lubell: exports by leanexport of the project's toolchain: theorems SHA-256 c312033e917fb560 (132454528 bytes)
- Lubell: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/e9a58a59.a1/steps/07-cur-b0-C1.log`
- Lubell: C2 (`lake check --paranoid` of Lean 4.36.0) printed `Uses axioms: propext, Quot.sound, Classical.choice`: the axioms referred to by any constant in the solution export (Lake Check/Axioms.lean usedAxioms), not only by the theorem; printed only after every kernel accepted. A list, not a check (see Controls). Log `out/e9a58a59.a1/steps/09-cur-b0-C2.log`
- Lubell: C3 not run: the project's toolchain is the current one

| step | checker | build SHA-256 | from | answer | printed | declarations printed | other printed lines |
|---|---|---|---|---|---|---|---|
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | 321e5f06e5fde62561eaf69bf73dbdbd6665ffb19b074ec1d98fea5e35042921 | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | accepts | accepted | 25323 | checked 25323 declarations |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 25322 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: accepted 25322 declarations (--verified) |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 25322 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: accepted 25322 declarations (--verified) |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |

1 claim of this round is not in this copy: no row of theirs passed the publish step's checks, and their records and logs stay with the round.

## Controls

Control sets: `results/ctl-ax-v4.24.0-cur.json`, `results/ctl-ax-v4.28.0-cur.json`, `results/ctl-ax-v4.33.1-cur.json`, `results/ctl-ax-v4.34.0-cur.json`, `results/ctl-ax-v4.35.0-cur.json`, `results/ctl-ax-v4.36.0-cur.json`, `results/ctl-lakeexp-v4.35.0-cur.json`, `results/ctl-lakeexp-v4.37.1-cur.json`. `summary.md` lists whether each case of passes 1 and 2 matched its rule. Pass 3 on the controls, as the trigger's gate read it:

- ctl-ax-v4.24.0-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-ax-v4.24.0-cur current checkers, NegCtl.ax_native: the project's Lean proves it through Lean.ofReduceBool (native evaluation in the kernel), which a replay of the export does not run; answers listed, not gated: Lean 4.36.0 kernel no_answer, nanoda 7aa17cf no_answer, Lean 4.36.0 paranoid kernel (leanchecker-paranoid) no_answer, lean4lean (Lean 4.36.0 bundle) no_answer, nanoda 4c544ed4 (Lean 4.36.0 bundle) no_answer, con-leche b46cb0e6 (Lean 4.36.0 bundle) no_answer, con-ron cb54c9a4 (Lean 4.36.0 bundle) no_answer
- ctl-ax-v4.24.0-cur answers per checker: Lean 4.36.0 kernel: accepts/no_answer; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts/no_answer; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer; lean4lean (Lean 4.36.0 bundle): accepts/no_answer; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer; nanoda 7aa17cf: accepts/no_answer
- ctl-ax-v4.28.0-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-ax-v4.28.0-cur current checkers, NegCtl.ax_native: the project's Lean proves it through Lean.ofReduceBool (native evaluation in the kernel), which a replay of the export does not run; answers listed, not gated: Lean 4.36.0 kernel no_answer, nanoda 7aa17cf no_answer, Lean 4.36.0 paranoid kernel (leanchecker-paranoid) no_answer, lean4lean (Lean 4.36.0 bundle) no_answer, nanoda 4c544ed4 (Lean 4.36.0 bundle) no_answer, con-leche b46cb0e6 (Lean 4.36.0 bundle) no_answer, con-ron cb54c9a4 (Lean 4.36.0 bundle) no_answer
- ctl-ax-v4.28.0-cur answers per checker: Lean 4.36.0 kernel: accepts/no_answer; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts/no_answer; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer; lean4lean (Lean 4.36.0 bundle): accepts/no_answer; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer; nanoda 7aa17cf: accepts/no_answer
- ctl-ax-v4.33.1-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-ax-v4.33.1-cur answers per checker: Lean 4.36.0 kernel: accepts; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer; lean4lean (Lean 4.36.0 bundle): accepts/no_answer; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer; nanoda 7aa17cf: accepts/no_answer
- ctl-ax-v4.34.0-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-ax-v4.34.0-cur answers per checker: Lean 4.36.0 kernel: accepts; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer; lean4lean (Lean 4.36.0 bundle): accepts/no_answer; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer; nanoda 7aa17cf: accepts/no_answer
- ctl-ax-v4.35.0-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-ax-v4.35.0-cur answers per checker: Lean 4.35.0 paranoid kernel (leanchecker-paranoid): accepts; Lean 4.36.0 kernel: accepts; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts; con-leche 67f04630 (Lean 4.35.0 bundle): accepts/no_answer; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer; con-ron dd8d8218 (Lean 4.35.0 bundle): accepts/no_answer; lean4lean (Lean 4.35.0 bundle): accepts; lean4lean (Lean 4.36.0 bundle): accepts; nanoda 3a240721 (Lean 4.35.0 bundle): accepts/no_answer; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer; nanoda 7aa17cf: accepts/no_answer
- ctl-ax-v4.36.0-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-ax-v4.36.0-cur answers per checker: Lean 4.36.0 kernel: accepts; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer; lean4lean (Lean 4.36.0 bundle): accepts; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer; nanoda 7aa17cf: accepts/no_answer
- ctl-lakeexp-v4.35.0-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-lakeexp-v4.35.0-cur answers per checker: Lean 4.35.0 paranoid kernel (leanchecker-paranoid): accepts/rejects; Lean 4.36.0 kernel: accepts/no_answer; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts/no_answer; con-leche 67f04630 (Lean 4.35.0 bundle): accepts/no_answer/rejects; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer; con-ron dd8d8218 (Lean 4.35.0 bundle): accepts/no_answer/rejects; lean4lean (Lean 4.35.0 bundle): accepts/no_answer; lean4lean (Lean 4.36.0 bundle): accepts/no_answer; nanoda 3a240721 (Lean 4.35.0 bundle): accepts/no_answer/rejects; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer
- ctl-lakeexp-v4.37.1-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-lakeexp-v4.37.1-cur answers per checker: --paranoid checkers (Lean 4.37.1 bundle): no_answer; Lean 4.36.0 kernel: accepts/no_answer; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts/no_answer; Lean 4.37.1 paranoid kernel (leanchecker-paranoid): accepts/rejects; con-leche (Lean 4.37.1 bundle): accepts/rejects; con-leche b46cb0e6 (Lean 4.36.0 bundle): no_answer; con-ron (Lean 4.37.1 bundle): accepts/rejects; con-ron cb54c9a4 (Lean 4.36.0 bundle): no_answer; lean4lean (Lean 4.36.0 bundle): accepts/no_answer; lean4lean (Lean 4.37.1 bundle): accepts/no_answer; nanoda (pin unknown) (Lean 4.37.1 bundle): accepts/rejects; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer
- gate: pass

### What each checker build printed on the kernel-bad controls

A5.kernel and A8.kernel-nanoda add an ill-typed proof with the elaborator's kernel check skipped. The rule: A failure printed from the checker's own type-check code is a refusal (refused: type error; refused: def_eq assertion, nanoda's assert_def_eq in its type checker, which names no declaration); any other failure counts as a crash, never as a refusal: a panic outside the type check (nanoda's "declaration not found" in infer_const, tc.rs:230), lean4lean's PANIC in Lean's environment-extension code (Lake sets LEAN_ABORT_ON_PANIC=1, so it ends with signal 6), an exit status with no message. A kernel that cannot find a constant of the export ("(kernel) unknown constant", e.g. a newer bundle's lean4lean on an export made by an older toolchain) gave no answer: the export was not readable for it. Lean's own checkers print no message under --silent: the runner runs the same binary on the same export once more without --silent, and the words in the table marked "separate run" are that run's (that binary prints its verdict as "Lean default kernel rejects the solution"). A refusal counts only if the same build accepted every good control it ran on.

| build SHA-256 | checker | case | printed | counted as a refusal |
|---|---|---|---|---|
| 1e65ffc8b0b3028741ed18750b6938d3a0eb11f67ae42aea4bcea85ecbb3bd8f | con-leche 67f04630 (Lean 4.35.0 bundle) | A5.kernel (C3), ctl-lakeexp-v4.35.0-cur | refused: type error: con-leche: invalid: type mismatch in theorem NegCtl.kernelBad [at theorem NegCtl.kernelBad, fold position 12] (--verified) t=0.8s | yes |
| 1e65ffc8b0b3028741ed18750b6938d3a0eb11f67ae42aea4bcea85ecbb3bd8f | con-leche 67f04630 (Lean 4.35.0 bundle) | A8.kernel-nanoda (C3), ctl-lakeexp-v4.35.0-cur | refused: type error: con-leche: invalid: type mismatch in theorem NegCtl.kernelBad [at theorem NegCtl.kernelBad, fold position 12] (--verified) t=0.8s | yes |
| 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | A5.kernel (C2), ctl-lakeexp-v4.35.0-cur | refused: type error: con-leche: invalid: type mismatch in theorem NegCtl.kernelBad [at theorem NegCtl.kernelBad, fold position 9] (--verified) t=4.4s | yes |
| 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | A5.kernel (C2), ctl-lakeexp-v4.37.1-cur | declined the export: unsupported Nat.div/mod spelling | no |
| 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2), ctl-lakeexp-v4.35.0-cur | refused: type error: con-leche: invalid: type mismatch in theorem NegCtl.kernelBad [at theorem NegCtl.kernelBad, fold position 9] (--verified) t=4.4s | yes |
| 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2), ctl-lakeexp-v4.37.1-cur | declined the export: unsupported Nat.div/mod spelling | no |
| 972ec9d2caf1044e0f29eeb67a55a3836a46a8f2d1b56fb3f85a55edd31b0c69 | con-leche (Lean 4.37.1 bundle) | A5.kernel (C3), ctl-lakeexp-v4.37.1-cur | refused: type error: con-leche: invalid: type mismatch in theorem NegCtl.kernelBad [at theorem NegCtl.kernelBad, fold position 12] (--verified) t=0.0s | yes |
| 972ec9d2caf1044e0f29eeb67a55a3836a46a8f2d1b56fb3f85a55edd31b0c69 | con-leche (Lean 4.37.1 bundle) | A8.kernel-nanoda (C3), ctl-lakeexp-v4.37.1-cur | refused: type error: con-leche: invalid: type mismatch in theorem NegCtl.kernelBad [at theorem NegCtl.kernelBad, fold position 12] (--verified) t=0.0s | yes |
| dffb74c9f1ef654d69948beacd7865746a2144d560fe37fcfb84d4d374ad52c8 | con-ron dd8d8218 (Lean 4.35.0 bundle) | A5.kernel (C3), ctl-lakeexp-v4.35.0-cur | refused: type error: con-ron: rejected: type mismatch in theorem [at theorem NegCtl.kernelBad, fold position 12] (--verified) t=0.298s | yes |
| dffb74c9f1ef654d69948beacd7865746a2144d560fe37fcfb84d4d374ad52c8 | con-ron dd8d8218 (Lean 4.35.0 bundle) | A8.kernel-nanoda (C3), ctl-lakeexp-v4.35.0-cur | refused: type error: con-ron: rejected: type mismatch in theorem [at theorem NegCtl.kernelBad, fold position 12] (--verified) t=0.293s | yes |
| 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | con-ron cb54c9a4 (Lean 4.36.0 bundle) | A5.kernel (C2), ctl-lakeexp-v4.35.0-cur | refused: type error: con-ron: rejected: type mismatch in declaration [at thm NegCtl.kernelBad, fold position 9] (--verified) t=7.481s | yes |
| 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | con-ron cb54c9a4 (Lean 4.36.0 bundle) | A5.kernel (C2), ctl-lakeexp-v4.37.1-cur | declined the export: unsupported Nat.div/mod spelling | no |
| 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | con-ron cb54c9a4 (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2), ctl-lakeexp-v4.35.0-cur | refused: type error: con-ron: rejected: type mismatch in declaration [at thm NegCtl.kernelBad, fold position 9] (--verified) t=7.448s | yes |
| 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | con-ron cb54c9a4 (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2), ctl-lakeexp-v4.37.1-cur | declined the export: unsupported Nat.div/mod spelling | no |
| 69e114ab61e2085b65f09e7704d06bdcaf6c1ca05cde6d22923887c58ce323f4 | con-ron (Lean 4.37.1 bundle) | A5.kernel (C3), ctl-lakeexp-v4.37.1-cur | refused: type error: con-ron: rejected: type mismatch in theorem [at theorem NegCtl.kernelBad, fold position 12] (--verified) t=0.040s | yes |
| 69e114ab61e2085b65f09e7704d06bdcaf6c1ca05cde6d22923887c58ce323f4 | con-ron (Lean 4.37.1 bundle) | A8.kernel-nanoda (C3), ctl-lakeexp-v4.37.1-cur | refused: type error: con-ron: rejected: type mismatch in theorem [at theorem NegCtl.kernelBad, fold position 12] (--verified) t=0.039s | yes |
| 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | lean4lean (Lean 4.36.0 bundle) = lean4lean (Lean 4.35.0 bundle) = lean4lean (Lean 4.37.1 bundle) | A5.kernel (C2), ctl-lakeexp-v4.35.0-cur | crashed (killed by signal 6): PANIC at _private.Lean.Environment.0.Lean.EnvExtension.getStateImpl Lean.Environment:1376:4: invalid environment extension has been accessed | no |
| 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | lean4lean (Lean 4.36.0 bundle) = lean4lean (Lean 4.35.0 bundle) = lean4lean (Lean 4.37.1 bundle) | A5.kernel (C2), ctl-lakeexp-v4.37.1-cur | crashed (killed by signal 6): PANIC at _private.Lean.Environment.0.Lean.EnvExtension.getStateImpl Lean.Environment:1376:4: invalid environment extension has been accessed | no |
| 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | lean4lean (Lean 4.36.0 bundle) = lean4lean (Lean 4.35.0 bundle) = lean4lean (Lean 4.37.1 bundle) | A5.kernel (C3), ctl-lakeexp-v4.35.0-cur | crashed (killed by signal 6): PANIC at _private.Lean.Environment.0.Lean.EnvExtension.getStateImpl Lean.Environment:1376:4: invalid environment extension has been accessed | no |
| 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | lean4lean (Lean 4.36.0 bundle) = lean4lean (Lean 4.35.0 bundle) = lean4lean (Lean 4.37.1 bundle) | A5.kernel (C3), ctl-lakeexp-v4.37.1-cur | crashed (killed by signal 6): PANIC at _private.Lean.Environment.0.Lean.EnvExtension.getStateImpl Lean.Environment:1376:4: invalid environment extension has been accessed | no |
| 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | lean4lean (Lean 4.36.0 bundle) = lean4lean (Lean 4.35.0 bundle) = lean4lean (Lean 4.37.1 bundle) | A8.kernel-nanoda (C2), ctl-lakeexp-v4.35.0-cur | crashed (killed by signal 6): PANIC at _private.Lean.Environment.0.Lean.EnvExtension.getStateImpl Lean.Environment:1376:4: invalid environment extension has been accessed | no |
| 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | lean4lean (Lean 4.36.0 bundle) = lean4lean (Lean 4.35.0 bundle) = lean4lean (Lean 4.37.1 bundle) | A8.kernel-nanoda (C2), ctl-lakeexp-v4.37.1-cur | crashed (killed by signal 6): PANIC at _private.Lean.Environment.0.Lean.EnvExtension.getStateImpl Lean.Environment:1376:4: invalid environment extension has been accessed | no |
| 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | lean4lean (Lean 4.36.0 bundle) = lean4lean (Lean 4.35.0 bundle) = lean4lean (Lean 4.37.1 bundle) | A8.kernel-nanoda (C3), ctl-lakeexp-v4.35.0-cur | crashed (killed by signal 6): PANIC at _private.Lean.Environment.0.Lean.EnvExtension.getStateImpl Lean.Environment:1376:4: invalid environment extension has been accessed | no |
| 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | lean4lean (Lean 4.36.0 bundle) = lean4lean (Lean 4.35.0 bundle) = lean4lean (Lean 4.37.1 bundle) | A8.kernel-nanoda (C3), ctl-lakeexp-v4.37.1-cur | crashed (killed by signal 6): PANIC at _private.Lean.Environment.0.Lean.EnvExtension.getStateImpl Lean.Environment:1376:4: invalid environment extension has been accessed | no |
| 525f3825e509584271babe5dfc397197ff703153de9d227e26e5b8d0b8a8904c | Lean 4.35.0 kernel (inside --paranoid) | A5.kernel (C3, inside --paranoid), ctl-lakeexp-v4.35.0-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | yes |
| 525f3825e509584271babe5dfc397197ff703153de9d227e26e5b8d0b8a8904c | Lean 4.35.0 kernel (inside --paranoid) | A8.kernel-nanoda (C3, inside --paranoid), ctl-lakeexp-v4.35.0-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | yes |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A5.kernel (C1), ctl-lakeexp-v4.35.0-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A5.kernel (C1), ctl-lakeexp-v4.37.1-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A5.kernel (C2, inside --paranoid), ctl-lakeexp-v4.35.0-cur | exit status only, no message (exit 1): not counted as a refusal | no |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A5.kernel (C2, inside --paranoid), ctl-lakeexp-v4.37.1-cur | exit status only, no message (exit 1): not counted as a refusal | no |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A8.kernel-nanoda (C1), ctl-lakeexp-v4.35.0-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A8.kernel-nanoda (C1), ctl-lakeexp-v4.37.1-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A8.kernel-nanoda (C2, inside --paranoid), ctl-lakeexp-v4.35.0-cur | exit status only, no message (exit 1): not counted as a refusal | no |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A8.kernel-nanoda (C2, inside --paranoid), ctl-lakeexp-v4.37.1-cur | exit status only, no message (exit 1): not counted as a refusal | no |
| 9b16589118248301962af443e432b8993c65d5d7ba400bc4fc6e88505c34c607 | Lean 4.37.1 kernel (inside --paranoid) | A5.kernel (C3, inside --paranoid), ctl-lakeexp-v4.37.1-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | yes |
| 9b16589118248301962af443e432b8993c65d5d7ba400bc4fc6e88505c34c607 | Lean 4.37.1 kernel (inside --paranoid) | A8.kernel-nanoda (C3, inside --paranoid), ctl-lakeexp-v4.37.1-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | yes |
| 75faa63ffbbaf94aa4e15a24477eff8069e314123093b5812a362fb78fcadc9f | Lean 4.35.0 paranoid kernel (leanchecker-paranoid) | A5.kernel (C3), ctl-lakeexp-v4.35.0-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| 75faa63ffbbaf94aa4e15a24477eff8069e314123093b5812a362fb78fcadc9f | Lean 4.35.0 paranoid kernel (leanchecker-paranoid) | A8.kernel-nanoda (C3), ctl-lakeexp-v4.35.0-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | A5.kernel (C2), ctl-lakeexp-v4.35.0-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | A5.kernel (C2), ctl-lakeexp-v4.37.1-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | A8.kernel-nanoda (C2), ctl-lakeexp-v4.35.0-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | A8.kernel-nanoda (C2), ctl-lakeexp-v4.37.1-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| 267684d6121f86c178b2382e59c935c7c0f8112c930e2be68929ca9487b34fac | Lean 4.37.1 paranoid kernel (leanchecker-paranoid) | A5.kernel (C3), ctl-lakeexp-v4.37.1-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| 267684d6121f86c178b2382e59c935c7c0f8112c930e2be68929ca9487b34fac | Lean 4.37.1 paranoid kernel (leanchecker-paranoid) | A8.kernel-nanoda (C3), ctl-lakeexp-v4.37.1-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| 321e5f06e5fde62561eaf69bf73dbdbd6665ffb19b074ec1d98fea5e35042921 | nanoda (Comparator's pass 2) | A5.kernel (pass 2), ctl-lakeexp-v4.35.0-cur | refused the bad proof (Comparator's pass 2) | yes |
| 321e5f06e5fde62561eaf69bf73dbdbd6665ffb19b074ec1d98fea5e35042921 | nanoda (Comparator's pass 2) | A5.kernel (pass 2), ctl-lakeexp-v4.37.1-cur | refused the bad proof (Comparator's pass 2) | yes |
| 321e5f06e5fde62561eaf69bf73dbdbd6665ffb19b074ec1d98fea5e35042921 | nanoda (Comparator's pass 2) | A8.kernel-nanoda (pass 2), ctl-lakeexp-v4.35.0-cur | refused the bad proof (Comparator's pass 2) | yes |
| 321e5f06e5fde62561eaf69bf73dbdbd6665ffb19b074ec1d98fea5e35042921 | nanoda (Comparator's pass 2) | A8.kernel-nanoda (pass 2), ctl-lakeexp-v4.37.1-cur | refused the bad proof (Comparator's pass 2) | yes |
| c240b74c152a6b5f5a3abc51045d325effff746b6db40d2fe46b84a10bd63610 | nanoda 3a240721 (Lean 4.35.0 bundle) | A5.kernel (C3), ctl-lakeexp-v4.35.0-cur | refused: def_eq assertion failed (nanoda's type check, tc.rs:955); no declaration named | yes |
| c240b74c152a6b5f5a3abc51045d325effff746b6db40d2fe46b84a10bd63610 | nanoda 3a240721 (Lean 4.35.0 bundle) | A8.kernel-nanoda (C3), ctl-lakeexp-v4.35.0-cur | refused: def_eq assertion failed (nanoda's type check, tc.rs:955); no declaration named | yes |
| 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | nanoda 4c544ed4 (Lean 4.36.0 bundle) | A5.kernel (C2), ctl-lakeexp-v4.35.0-cur | refused: def_eq assertion failed (nanoda's type check, tc.rs:955); no declaration named | yes |
| 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | nanoda 4c544ed4 (Lean 4.36.0 bundle) | A5.kernel (C2), ctl-lakeexp-v4.37.1-cur | refused: def_eq assertion failed (nanoda's type check, tc.rs:955); no declaration named | yes |
| 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | nanoda 4c544ed4 (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2), ctl-lakeexp-v4.35.0-cur | refused: def_eq assertion failed (nanoda's type check, tc.rs:955); no declaration named | yes |
| 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | nanoda 4c544ed4 (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2), ctl-lakeexp-v4.37.1-cur | refused: def_eq assertion failed (nanoda's type check, tc.rs:955); no declaration named | yes |
| 343766730eaddba3fa00c5e9219fdf780b2f7b61d01af958176577d87b026801 | nanoda (pin unknown) (Lean 4.37.1 bundle) | A5.kernel (C3), ctl-lakeexp-v4.37.1-cur | refused: def_eq assertion failed (nanoda's type check, tc.rs:985); no declaration named | yes |
| 343766730eaddba3fa00c5e9219fdf780b2f7b61d01af958176577d87b026801 | nanoda (pin unknown) (Lean 4.37.1 bundle) | A8.kernel-nanoda (C3), ctl-lakeexp-v4.37.1-cur | refused: def_eq assertion failed (nanoda's type check, tc.rs:985); no declaration named | yes |

### The axiom list

`lake check`'s axiom list named a non-standard axiom on the axiom controls: A3.axiom (C3), A4.sorry (C3), A6.native (C3).

- A3.axiom (C2): axiom list not_printed; Lake stopped at `out/ctl-lakeexp-v4.35.0-cur.a1/steps/31-cur-2-C2.log` line 27: nanoda exited with 101
- A3.axiom (C3): axiom list not_printed; Lake stopped at `out/ctl-lakeexp-v4.35.0-cur.a1/steps/32-cur-2-C3.log` line 25: nanoda exited with 101
- A4.sorry (C2): axiom list not_printed; Lake stopped at `out/ctl-lakeexp-v4.35.0-cur.a1/steps/37-cur-3-C2.log` line 27: nanoda exited with 101
- A4.sorry (C3): axiom list not_printed; Lake stopped at `out/ctl-lakeexp-v4.35.0-cur.a1/steps/38-cur-3-C3.log` line 25: nanoda exited with 101
- A6.native (C2): axiom list not_printed; Lake stopped at `out/ctl-lakeexp-v4.35.0-cur.a1/steps/51-cur-5-C2.log` line 27: nanoda exited with 101
- A6.native (C3): axiom list not_printed; Lake stopped at `out/ctl-lakeexp-v4.35.0-cur.a1/steps/52-cur-5-C3.log` line 25: nanoda exited with 101
- A3.axiom (C2): axiom list not_printed; Lake stopped at `out/ctl-lakeexp-v4.37.1-cur.a1/steps/31-cur-2-C2.log` line 27: nanoda exited with 101
- A3.axiom (C3): axiom list printed; listed beyond the standard three: NegCtl.extraAx
- A4.sorry (C2): axiom list not_printed; Lake stopped at `out/ctl-lakeexp-v4.37.1-cur.a1/steps/37-cur-3-C2.log` line 29: nanoda exited with 101
- A4.sorry (C3): axiom list printed; listed beyond the standard three: sorryAx
- A6.native (C2): axiom list not_printed; Lake stopped at `out/ctl-lakeexp-v4.37.1-cur.a1/steps/51-cur-5-C2.log` line 27: nanoda exited with 101
- A6.native (C3): axiom list printed; listed beyond the standard three: NegCtl.toy._native.native_decide.ax_1_1

Measurements only: a record says what the tools printed, never that a claim is true. Not peer review.
