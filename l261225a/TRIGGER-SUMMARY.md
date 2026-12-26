# Round l261225a: summary written by the trigger

Written by the trigger's public-summary step from the records in this folder (results/*.json, out/CLAIM.aN/ and their step logs). `summary.md` and `summary.json` are the batch summary script's files, copied unchanged: where they say `ctl_copy/out/X`, the file is `out/X` here; they may list a deviation a second time where the record already lists it, and their pointer for the statement-match inference names a local notes file of batch 1 that is not published (each record names its source in `inference_source`, repeated below).

Runner: `runner/box/job.py`, version "tr8 2026-12-22 (tr7 + a class-B hand plan may let the build go on after a Lean PANIC, as Lean does by default)", SHA-256 8e709394f577aec83caa964b96dd745a047d36f760976c190870fd9e819f4c5c (the hash every result.json here records in runner.job_py_sha256).

## Claims

### 1f44c221 · Apsiape/kaplansky-conjectures-hyperbolic-groups · commit a3b05d9107e6

- record: `results/1f44c221.json` (the same record as `out/1f44c221.a1/result.json`); logs: `out/1f44c221.a1/steps/`
- recipe build-axioms, class B, toolchain leanprover/lean4:v4.34.1; job.py 8e709394f577
- deviations (0, each once): none
- statement match / axiom check inferred from Comparator's order of work; the source each mode was read from: C1 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C2 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt

Pass 3, current checkers (current Lean 4.36.0, the project's Lean 4.34.1):

- Kaplansky.Final.Main: exports by lean4export built for the project's toolchain: theorems SHA-256 72b03581024086a8 (523286005 bytes)
- Kaplansky.Final.Main: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/1f44c221.a1/steps/08-cur-b0-C1.log`
- Kaplansky.Final.Main: C2 printed no axiom list: a kernel did not accept, and lake check lists the axioms only after every kernel accepted (runKernels throws before checkUsedAxioms)
- Kaplansky.Final.Main: C3 not run: the project's toolchain has no lake check --paranoid (it came with v4.35.0-rc2)
- Kaplansky.Final.Main: exports by lean4export built for the project's toolchain: theorems SHA-256 9238058f9360e3ff (544365846 bytes)
- Kaplansky.Final.Main: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/1f44c221.a1/steps/12-cur-b1-C1.log`
- Kaplansky.Final.Main: C2 printed no axiom list: a kernel did not accept, and lake check lists the axioms only after every kernel accepted (runKernels throws before checkUsedAxioms)
- Kaplansky.Final.Main: C3 not run: the project's toolchain has no lake check --paranoid (it came with v4.35.0-rc2)

| step | checker | build SHA-256 | from | answer | printed | declarations printed | other printed lines |
|---|---|---|---|---|---|---|---|
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | 321e5f06e5fde62561eaf69bf73dbdbd6665ffb19b074ec1d98fea5e35042921 | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | no_answer | no answer: unknown constant 'Decidable.intro' at Nat.mod (a Lean 4.36.0 checker on an export made by Lean 4.34.1); not counted as a refusal | - | - |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 64635 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: accepted 64635 declarations (--verified) |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 64635 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: accepted 64635 declarations (--verified) |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | 321e5f06e5fde62561eaf69bf73dbdbd6665ffb19b074ec1d98fea5e35042921 | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | no_answer | no answer: unknown constant 'Decidable.intro' at Nat.mod (a Lean 4.36.0 checker on an export made by Lean 4.34.1); not counted as a refusal | - | - |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 66898 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: accepted 66898 declarations (--verified) |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 66898 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: accepted 66898 declarations (--verified) |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |

### 4403f8e0 · jsamar/erdos36-lower-bound-lean4 · commit 6cd32947f507

- record: `results/4403f8e0.json` (the same record as `out/4403f8e0.a1/result.json`); logs: `out/4403f8e0.a1/steps/`
- recipe lake-comparator, class A, toolchain leanprover/lean4:v4.36.0; job.py 8e709394f577
- pass1 (`comparator.json`): config as shipped: nanoda accepts (nanoda kernel accepts the solution); Lean default accepts (Lean default kernel accepts the solution); binaries: leanexport 0d918179573e, nanoda_bin 836a984eddb6, leanchecker a9c9e6e08e00
- pass2 (`comparator.json`, run as `tmp/pass2-0.json`): nanoda on, `lake comparator --solution-from-export` with the solution export pass 1 built: nanoda accepts (nanoda kernel accepts the solution); Lean default not_run; binaries: leanexport 0d918179573e, nanoda_bin-7aa1 321e5f06e5fd, leanchecker a9c9e6e08e00
- deviations (2, each once): The build runs with LEAN_NUM_THREADS=2 on a 128 GiB box, the README's lower-parallelism advice.; pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record has exit_code null and stopped_by_runner true)
- statement match / axiom check inferred from Comparator's order of work; the source each mode was read from: passes 1 and 2: source: Lake's src/lake/Lake/CLI/Check.lean at v4.36.0, verifyCompare (:517) before runKernels (:518); verifyCompare runs compareAt (:526), then checkAxioms (:527), each through IO.ofExcept, so a failure stops the run; 'Running … kernel on solution' is printed at :409; C1 (lake comparator of Lean 4.36.0): source: Lake's src/lake/Lake/CLI/Check.lean at v4.36.0, verifyCompare (:517) before runKernels (:518); verifyCompare runs compareAt (:526), then checkAxioms (:527), each through IO.ofExcept, so a failure stops the run; 'Running … kernel on solution' is printed at :409; C2 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt

Pass 3, current checkers (current Lean 4.36.0, the project's Lean 4.36.0):

- comparator.json: exports by leanexport of the project's toolchain: challenge SHA-256 514718cfe3702ed3 (32923920 bytes, no pass-1 copy to compare); solution SHA-256 1ad97c715af22c54 (435738974 bytes, byte-identical to pass 1's capture)
- comparator.json: C2 printed no axiom list: the run was ended before every kernel had answered (kernel phase time limit 9720 s reached; SIGTERM by the runner)
- comparator.json: C3 not run: the project's toolchain is the current one

| step | checker | build SHA-256 | from | answer | printed | declarations printed | other printed lines |
|---|---|---|---|---|---|---|---|
| pass 1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | no_answer | crashed (killed by signal 15) | - | - |

### afac87f4 · IulianRobert94/erdos367-rfull-consecutive · commit 6cfe6aa39ddd

- record: `results/afac87f4.json` (the same record as `out/afac87f4.a1/result.json`); logs: `out/afac87f4.a1/steps/`
- recipe build-axioms, class B, toolchain leanprover/lean4:v4.33.1; job.py 8e709394f577
- deviations (1, each once): The repository has no Lean project: Papex wrote the project file (lean-toolchain, lakefile.toml) around the author's four unchanged files in lean/, with the toolchain and Mathlib revision README.md:112 names. The full Mathlib SHA is GitHub's expansion of the README's 12-character 0df444a360ea; Lake must resolve exactly it, else the run stops as a runner failure.
- statement match / axiom check inferred from Comparator's order of work; the source each mode was read from: C1 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt; C2 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt

Pass 3, current checkers (current Lean 4.36.0, the project's Lean 4.33.1):

- RFullLadder: exports by lean4export built for the project's toolchain: theorems SHA-256 b78d4252cf845d54 (34206159 bytes)
- RFullLadder: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/afac87f4.a1/steps/11-cur-b0-C1.log`
- RFullLadder: C2 printed no axiom list: a kernel did not accept, and lake check lists the axioms only after every kernel accepted (runKernels throws before checkUsedAxioms)
- RFullLadder: C3 not run: the project's toolchain has no lake check --paranoid (it came with v4.35.0-rc2)
- RFullLadder2: exports by lean4export built for the project's toolchain: theorems SHA-256 26e9236417239c3f (35689037 bytes)
- RFullLadder2: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/afac87f4.a1/steps/15-cur-b1-C1.log`
- RFullLadder2: C2 printed no axiom list: a kernel did not accept, and lake check lists the axioms only after every kernel accepted (runKernels throws before checkUsedAxioms)
- RFullLadder2: C3 not run: the project's toolchain has no lake check --paranoid (it came with v4.35.0-rc2)
- CubeLadder: exports by lean4export built for the project's toolchain: theorems SHA-256 cdb6a2b2e3ffbc5c (58392213 bytes)
- CubeLadder: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/afac87f4.a1/steps/19-cur-b2-C1.log`
- CubeLadder: C2 printed no axiom list: a kernel did not accept, and lake check lists the axioms only after every kernel accepted (runKernels throws before checkUsedAxioms)
- CubeLadder: C3 not run: the project's toolchain has no lake check --paranoid (it came with v4.35.0-rc2)
- OddLongBlock: exports by lean4export built for the project's toolchain: theorems SHA-256 84c913ea7c3c1943 (32496835 bytes)
- OddLongBlock: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match not_applicable, axiom check not_applicable; log `out/afac87f4.a1/steps/23-cur-b3-C1.log`
- OddLongBlock: C2 printed no axiom list: a kernel did not accept, and lake check lists the axioms only after every kernel accepted (runKernels throws before checkUsedAxioms)
- OddLongBlock: C3 not run: the project's toolchain has no lake check --paranoid (it came with v4.35.0-rc2)

| step | checker | build SHA-256 | from | answer | printed | declarations printed | other printed lines |
|---|---|---|---|---|---|---|---|
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | 321e5f06e5fde62561eaf69bf73dbdbd6665ffb19b074ec1d98fea5e35042921 | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | no_answer | no answer: unknown constant 'Decidable.intro' at Nat.mod (a Lean 4.36.0 checker on an export made by Lean 4.33.1); not counted as a refusal | - | - |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 7920 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: accepted 7920 declarations (--verified) |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 7920 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: accepted 7920 declarations (--verified) |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | 321e5f06e5fde62561eaf69bf73dbdbd6665ffb19b074ec1d98fea5e35042921 | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | no_answer | no answer: unknown constant 'Decidable.intro' at Nat.mod (a Lean 4.36.0 checker on an export made by Lean 4.33.1); not counted as a refusal | - | - |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 8151 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: accepted 8151 declarations (--verified) |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 8151 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: accepted 8151 declarations (--verified) |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | 321e5f06e5fde62561eaf69bf73dbdbd6665ffb19b074ec1d98fea5e35042921 | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | no_answer | no answer: unknown constant 'Decidable.intro' at Nat.mod (a Lean 4.36.0 checker on an export made by Lean 4.33.1); not counted as a refusal | - | - |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 13455 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: accepted 13455 declarations (--verified) |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 13455 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: accepted 13455 declarations (--verified) |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| direct | nanoda 7aa17cf | 321e5f06e5fde62561eaf69bf73dbdbd6665ffb19b074ec1d98fea5e35042921 | nanoda_lib 7aa17cf6 (pinned, run directly) | accepts | - | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | no_answer | no answer: unknown constant 'Decidable.intro' at Nat.mod (a Lean 4.36.0 checker on an export made by Lean 4.33.1); not counted as a refusal | - | - |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 7591 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: accepted 7591 declarations (--verified) |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 7591 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: accepted 7591 declarations (--verified) |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |

1 claim of this round is not in this copy: no row of theirs passed the publish step's checks, and their records and logs stay with the round.

## Controls

Control sets: `results/ctl-ax-v4.33.1-cur.json`, `results/ctl-ax-v4.34.1-cur.json`, `results/ctl-lakeexp-v4.36.0-cur.json`. `summary.md` lists whether each case of passes 1 and 2 matched its rule. Pass 3 on the controls, as the trigger's gate read it:

- ctl-ax-v4.33.1-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-ax-v4.33.1-cur answers per checker: Lean 4.36.0 kernel: accepts; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer; lean4lean (Lean 4.36.0 bundle): accepts/no_answer; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer; nanoda 7aa17cf: accepts/no_answer
- ctl-ax-v4.34.1-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-ax-v4.34.1-cur answers per checker: Lean 4.36.0 kernel: accepts; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer; lean4lean (Lean 4.36.0 bundle): accepts/no_answer; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer; nanoda 7aa17cf: accepts/no_answer
- ctl-lakeexp-v4.36.0-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-lakeexp-v4.36.0-cur answers per checker: Lean 4.36.0 kernel: accepts/no_answer; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts/rejects; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer/rejects; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer/rejects; lean4lean (Lean 4.36.0 bundle): accepts/no_answer; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer/rejects
- gate: pass

### What each checker build printed on the kernel-bad controls

A5.kernel and A8.kernel-nanoda add an ill-typed proof with the elaborator's kernel check skipped. The rule: A failure printed from the checker's own type-check code is a refusal (refused: type error; refused: def_eq assertion, nanoda's assert_def_eq in its type checker, which names no declaration); any other failure counts as a crash, never as a refusal: a panic outside the type check (nanoda's "declaration not found" in infer_const, tc.rs:230), lean4lean's PANIC in Lean's environment-extension code (Lake sets LEAN_ABORT_ON_PANIC=1, so it ends with signal 6), an exit status with no message. A kernel that cannot find a constant of the export ("(kernel) unknown constant", e.g. a newer bundle's lean4lean on an export made by an older toolchain) gave no answer: the export was not readable for it. Lean's own checkers print no message under --silent: the runner runs the same binary on the same export once more without --silent, and the words in the table marked "separate run" are that run's (that binary prints its verdict as "Lean default kernel rejects the solution"). A refusal counts only if the same build accepted every good control it ran on.

| build SHA-256 | checker | case | printed | counted as a refusal |
|---|---|---|---|---|
| 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | A5.kernel (C2), ctl-lakeexp-v4.36.0-cur | refused: type error: con-leche: invalid: type mismatch in theorem NegCtl.kernelBad [at theorem NegCtl.kernelBad, fold position 9] (--verified) t=4.7s | yes |
| 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2), ctl-lakeexp-v4.36.0-cur | refused: type error: con-leche: invalid: type mismatch in theorem NegCtl.kernelBad [at theorem NegCtl.kernelBad, fold position 9] (--verified) t=4.6s | yes |
| 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | con-ron cb54c9a4 (Lean 4.36.0 bundle) | A5.kernel (C2), ctl-lakeexp-v4.36.0-cur | refused: type error: con-ron: rejected: type mismatch in declaration [at thm NegCtl.kernelBad, fold position 9] (--verified) t=7.559s | yes |
| 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | con-ron cb54c9a4 (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2), ctl-lakeexp-v4.36.0-cur | refused: type error: con-ron: rejected: type mismatch in declaration [at thm NegCtl.kernelBad, fold position 9] (--verified) t=7.553s | yes |
| 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | lean4lean (Lean 4.36.0 bundle) | A5.kernel (C2), ctl-lakeexp-v4.36.0-cur | crashed (killed by signal 6): PANIC at _private.Lean.Environment.0.Lean.EnvExtension.getStateImpl Lean.Environment:1376:4: invalid environment extension has been accessed | no |
| 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | lean4lean (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2), ctl-lakeexp-v4.36.0-cur | crashed (killed by signal 6): PANIC at _private.Lean.Environment.0.Lean.EnvExtension.getStateImpl Lean.Environment:1376:4: invalid environment extension has been accessed | no |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A5.kernel (C2, inside --paranoid), ctl-lakeexp-v4.36.0-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | yes |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A5.kernel (pass 1), ctl-lakeexp-v4.36.0-cur | no verdict | no |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A8.kernel-nanoda (C2, inside --paranoid), ctl-lakeexp-v4.36.0-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | yes |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A8.kernel-nanoda (pass 1), ctl-lakeexp-v4.36.0-cur | no verdict | no |
| 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | A5.kernel (C2), ctl-lakeexp-v4.36.0-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | A8.kernel-nanoda (C2), ctl-lakeexp-v4.36.0-cur | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| 321e5f06e5fde62561eaf69bf73dbdbd6665ffb19b074ec1d98fea5e35042921 | nanoda (Comparator's pass 2) | A5.kernel (pass 2), ctl-lakeexp-v4.36.0-cur | refused the bad proof (Comparator's pass 2) | yes |
| 321e5f06e5fde62561eaf69bf73dbdbd6665ffb19b074ec1d98fea5e35042921 | nanoda (Comparator's pass 2) | A8.kernel-nanoda (pass 2), ctl-lakeexp-v4.36.0-cur | refused the bad proof (Comparator's pass 2) | yes |
| 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | nanoda 4c544ed4 (Lean 4.36.0 bundle) | A5.kernel (C2), ctl-lakeexp-v4.36.0-cur | refused: def_eq assertion failed (nanoda's type check, tc.rs:955); no declaration named | yes |
| 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | nanoda 4c544ed4 (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2), ctl-lakeexp-v4.36.0-cur | refused: def_eq assertion failed (nanoda's type check, tc.rs:955); no declaration named | yes |

### The axiom list

No control shows `lake check`'s axiom list naming a non-standard axiom: on A3.axiom, A4.sorry, A6.native `lake check` stopped before the list (nanoda failed first; Lake's error line in the step logs 24:27, 27:27, 34:27); Lake prints the list only after every kernel accepted. Only Comparator's axiom check is control-tested.

- A3.axiom (C2): axiom list not_printed; Lake stopped at `out/ctl-lakeexp-v4.36.0-cur.a1/steps/24-cur-2-C2.log` line 27: nanoda exited with 101
- A4.sorry (C2): axiom list not_printed; Lake stopped at `out/ctl-lakeexp-v4.36.0-cur.a1/steps/27-cur-3-C2.log` line 27: nanoda exited with 101
- A6.native (C2): axiom list not_printed; Lake stopped at `out/ctl-lakeexp-v4.36.0-cur.a1/steps/34-cur-5-C2.log` line 27: nanoda exited with 101

Measurements only: a record says what the tools printed, never that a claim is true. Not peer review.
