# Round t261213b: summary written by the trigger

Written by the trigger's public-summary step from the records in this folder (results/*.json, out/CLAIM.aN/ and their step logs). `summary.md` and `summary.json` are the batch summary script's files, copied unchanged: where they say `ctl_copy/out/X`, the file is `out/X` here; they may list a deviation a second time where the record already lists it, and their pointer for the statement-match inference names a local notes file of batch 1 that is not published (each record names its source in `inference_source`, repeated below).

Runner: `runner/box/job.py`, version "tr4 2026-12-04 (tr3 + group plans: the repository's prepare steps, per-config step limits)", SHA-256 b9d543ff49bb2c47c2247809a459934d1027ca0ff00505f34db10cdd8fa6bdf4 (the hash every result.json here records in runner.job_py_sha256).

## Claims

### oaimath-0a7d702 · openai/math · commit 0a7d702ba75d

- record: `results/oaimath-0a7d702.json` (the same record as `out/oaimath-0a7d702.a1/result.json`); logs: `out/oaimath-0a7d702.a1/steps/`
- recipe standalone-comparator, class A, toolchain leanprover/lean4:v4.34.1; job.py b9d543ff49bb
- one record for 3 claims (one checkout and one build; the configs ran one after another, cheapest first, each with its own step limits): claim 0a4bfde8 (ryser-conjecture): `ComparatorChallenges/BalancedRyser.json`; claim 06ccaf72 (kadison-ringrose-conjecture): `ComparatorChallenges/KadisonRingrose.json`; claim a1b4cc66 (borsuk-problem): `ComparatorChallenges/BorsukNine.json`
- the repository's own step before the cache step: `lake update` exit 0, 286.9 s; lake-manifest.json unchanged (SHA-256 before and after); log `out/oaimath-0a7d702.a1/steps/02-prepare-0.log`
- pass1 (`ComparatorChallenges/BalancedRyser.json`): config as shipped: Lean default accepts (Lean default kernel accepts the solution); binaries: comparator 33e3a03de3c8, lean4export cf5d18bcb62e
- pass2 (`ComparatorChallenges/BalancedRyser.json`, run as `tmp/pass2-0.json`): nanoda on (ammkrn/nanoda_lib 7aa17cf6), in pass 1's checkout (plan: pass2=same-checkout): nanoda accepts; binaries: comparator 33e3a03de3c8, lean4export cf5d18bcb62e, nanoda_bin-7aa1 f00ef172a095
- pass1 (`ComparatorChallenges/KadisonRingrose.json`): config as shipped: Lean default accepts (Lean default kernel accepts the solution); binaries: comparator 33e3a03de3c8, lean4export cf5d18bcb62e
- pass2 (`ComparatorChallenges/KadisonRingrose.json`, run as `tmp/pass2-1.json`): nanoda on (ammkrn/nanoda_lib 7aa17cf6), in pass 1's checkout (plan: pass2=same-checkout): nanoda accepts; binaries: comparator 33e3a03de3c8, lean4export cf5d18bcb62e, nanoda_bin-7aa1 f00ef172a095
- pass1 (`ComparatorChallenges/BorsukNine.json`): config as shipped: Lean default accepts (Lean default kernel accepts the solution); binaries: comparator 33e3a03de3c8, lean4export cf5d18bcb62e
- pass2 (`ComparatorChallenges/BorsukNine.json`, run as `tmp/pass2-2.json`): nanoda on (ammkrn/nanoda_lib 7aa17cf6), in pass 1's checkout (plan: pass2=same-checkout): nanoda accepts; binaries: comparator 33e3a03de3c8, lean4export cf5d18bcb62e, comparator 6c8f25b9533b, nanoda_bin-7aa1 f00ef172a095
- deviations (3, each once): several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config); pass 2 runs in pass 1's checkout (plan: pass2=same-checkout), so it reuses the modules pass 1 built instead of building them again in a fresh copy; the kernels still check the whole export; pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record has exit_code null and stopped_by_runner true)
- statement match / axiom check inferred from Comparator's order of work; the source each mode was read from: passes 1 and 2: source: Comparator's Main.lean at commit d03acab154, compareAt (:295), then checkAxioms (:296), each through IO.ofExcept, before the first kernel call (:299); 'Running … kernel on solution' is printed at :154; C1 (lake comparator of Lean 4.36.0): source: Lake's src/lake/Lake/CLI/Check.lean at v4.36.0, verifyCompare (:517) before runKernels (:518); verifyCompare runs compareAt (:526), then checkAxioms (:527), each through IO.ofExcept, so a failure stops the run; 'Running … kernel on solution' is printed at :409; C2 (lake check of Lean 4.36.0): Lake's src/lake/Lake/CLI/Check.lean at v4.36.0: checkProject runs runKernels (:682), then checkUsedAxioms (:684); it has no compareAt

Pass 3, current checkers (current Lean 4.36.0, the project's Lean 4.34.1):

- ComparatorChallenges/BalancedRyser.json: exports by lean4export built for the project's toolchain (the one pass 1 used): challenge SHA-256 c16acc5879070447 (5875505 bytes, no pass-1 copy to compare); solution SHA-256 c11c456810db1494 (525107961 bytes)
- ComparatorChallenges/BalancedRyser.json: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match pass, axiom check pass; log `out/oaimath-0a7d702.a1/steps/12-cur-0-C1.log`
- ComparatorChallenges/BalancedRyser.json: C2 printed no axiom list: a kernel did not accept, and lake check lists the axioms only after every kernel accepted (runKernels throws before checkUsedAxioms)
- ComparatorChallenges/BalancedRyser.json: C3 not run: the project's toolchain has no lake check --paranoid (it came with v4.35.0-rc2)
- ComparatorChallenges/KadisonRingrose.json: exports by lean4export built for the project's toolchain (the one pass 1 used): challenge SHA-256 ff58b39b44d04638 (65156384 bytes, no pass-1 copy to compare); solution SHA-256 d1c6d3c9aa835bb5 (684273329 bytes)
- ComparatorChallenges/KadisonRingrose.json: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match pass, axiom check pass; log `out/oaimath-0a7d702.a1/steps/16-cur-1-C1.log`
- ComparatorChallenges/KadisonRingrose.json: C2 printed no axiom list: a kernel did not accept, and lake check lists the axioms only after every kernel accepted (runKernels throws before checkUsedAxioms)
- ComparatorChallenges/KadisonRingrose.json: C3 not run: the project's toolchain has no lake check --paranoid (it came with v4.35.0-rc2)
- ComparatorChallenges/BorsukNine.json: exports by lean4export built for the project's toolchain (the one pass 1 used): challenge SHA-256 b2bd624f0c8cd22a (77813099 bytes, no pass-1 copy to compare); solution SHA-256 bbdff23606712429 (523157332 bytes)
- ComparatorChallenges/BorsukNine.json: C1 (`lake comparator` of Lean 4.36.0 on those exports): statement match pass, axiom check pass; log `out/oaimath-0a7d702.a1/steps/20-cur-2-C1.log`
- ComparatorChallenges/BorsukNine.json: C2 printed no axiom list: a kernel did not accept, and lake check lists the axioms only after every kernel accepted (runKernels throws before checkUsedAxioms)
- ComparatorChallenges/BorsukNine.json: C3 not run: the project's toolchain has no lake check --paranoid (it came with v4.35.0-rc2)

| step | checker | build SHA-256 | from | answer | printed | declarations printed | other printed lines |
|---|---|---|---|---|---|---|---|
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | no_answer | no answer: unknown constant 'Decidable.intro' at Nat.mod (a Lean 4.36.0 checker on an export made by Lean 4.34.1); not counted as a refusal | - | - |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 66556 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: accepted 66556 declarations (--verified) |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 66556 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: accepted 66556 declarations (--verified) |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | no_answer | no answer: unknown constant 'Decidable.intro' at Nat.mod (a Lean 4.36.0 checker on an export made by Lean 4.34.1); not counted as a refusal | - | - |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 76518 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: accepted 76518 declarations (--verified) |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 76518 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: accepted 76518 declarations (--verified) |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |
| C1 | Lean 4.36.0 kernel | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 toolchain | accepts | accepted | - | - |
| C2 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | lean4lean (Lean 4.36.0 bundle) | 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | Lean 4.36.0 bundle | no_answer | no answer: unknown constant 'Decidable.intro' at Nat.mod (a Lean 4.36.0 checker on an export made by Lean 4.34.1); not counted as a refusal | - | - |
| C2 | nanoda 4c544ed4 (Lean 4.36.0 bundle) | 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | Lean 4.36.0 bundle | accepts | accepted | - | - |
| C2 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | Lean 4.36.0 bundle | accepts | accepted | 68372 | con-leche: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-leche: accepted 68372 declarations (--verified) |
| C2 | con-ron cb54c9a4 (Lean 4.36.0 bundle) | 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | Lean 4.36.0 bundle | accepts | accepted | 68372 | con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file); con-ron: accepted 68372 declarations (--verified) |
| C2 | Lean 4.36.0 kernel (inside --paranoid) | a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 bundle (Lean's default kernel, inside --paranoid) | accepts | accepted | - | - |

## Controls

Control sets: `results/ctl-cmp-v4.34.1-d03acab-e076e-cur.json`. `summary.md` lists whether each case of passes 1 and 2 matched its rule. Pass 3 on the controls, as the trigger's gate read it:

- ctl-cmp-v4.34.1-d03acab-e076e-cur current checkers (Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)): as expected
- ctl-cmp-v4.34.1-d03acab-e076e-cur answers per checker: Lean 4.36.0 kernel: accepts/no_answer; Lean 4.36.0 paranoid kernel (leanchecker-paranoid): accepts/no_answer; con-leche b46cb0e6 (Lean 4.36.0 bundle): accepts/no_answer; con-ron cb54c9a4 (Lean 4.36.0 bundle): accepts/no_answer; lean4lean (Lean 4.36.0 bundle): no_answer; nanoda 4c544ed4 (Lean 4.36.0 bundle): accepts/no_answer
- gate: pass

### What each checker build printed on the kernel-bad controls

A5.kernel and A8.kernel-nanoda add an ill-typed proof with the elaborator's kernel check skipped. The rule: A failure printed from the checker's own type-check code is a refusal (refused: type error; refused: def_eq assertion, nanoda's assert_def_eq in its type checker, which names no declaration); any other failure counts as a crash, never as a refusal: a panic outside the type check (nanoda's "declaration not found" in infer_const, tc.rs:230), lean4lean's PANIC in Lean's environment-extension code (Lake sets LEAN_ABORT_ON_PANIC=1, so it ends with signal 6), an exit status with no message. A kernel that cannot find a constant of the export ("(kernel) unknown constant", e.g. a newer bundle's lean4lean on an export made by an older toolchain) gave no answer: the export was not readable for it. Lean's own checkers print no message under --silent: the runner runs the same binary on the same export once more without --silent, and the words in the table marked "separate run" are that run's (that binary prints its verdict as "Lean default kernel rejects the solution"). A refusal counts only if the same build accepted every good control it ran on.

| build SHA-256 | checker | case | printed | counted as a refusal |
|---|---|---|---|---|
| 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | A5.kernel (C2) | refused: type error: con-leche: invalid: type mismatch in theorem NegCtl.kernelBad [at theorem NegCtl.kernelBad, fold position 9] (--verified) t=2.5s | yes |
| 693af3d33db20de2ed6ea945d45ded97c7a7a9ffcd8c88d90b40c837d5a85a98 | con-leche b46cb0e6 (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2) | refused: type error: con-leche: invalid: type mismatch in theorem NegCtl.kernelBad [at theorem NegCtl.kernelBad, fold position 9] (--verified) t=2.5s | yes |
| 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | con-ron cb54c9a4 (Lean 4.36.0 bundle) | A5.kernel (C2) | refused: type error: con-ron: rejected: type mismatch in declaration [at thm NegCtl.kernelBad, fold position 9] (--verified) t=3.952s | yes |
| 79cea62c1a96e4b11320e8e8c08319e4f332fb82c073c53347f75e75d57c03ff | con-ron cb54c9a4 (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2) | refused: type error: con-ron: rejected: type mismatch in declaration [at thm NegCtl.kernelBad, fold position 9] (--verified) t=3.950s | yes |
| 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | lean4lean (Lean 4.36.0 bundle) | A5.kernel (C2) | no answer: unknown constant 'Decidable.intro' at Nat.mod (a Lean 4.36.0 checker on an export made by Lean 4.34.1); not counted as a refusal | no |
| 4ab53d0ecba43b6b30ac4e7b481addd3eba6b3d4363e2565a7c33d411d3c8285 | lean4lean (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2) | no answer: unknown constant 'Decidable.intro' at Nat.mod (a Lean 4.36.0 checker on an export made by Lean 4.34.1); not counted as a refusal | no |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A5.kernel (C1) | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A5.kernel (C2, inside --paranoid) | exit status only, no message (exit 1): not counted as a refusal | no |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A8.kernel-nanoda (C1) | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| a9c9e6e08e0070bdee5235a5426a5911ef2572cc0dd6c8d77911e3152a6c7a06 | Lean 4.36.0 kernel = Lean 4.36.0 kernel (inside --paranoid) | A8.kernel-nanoda (C2, inside --paranoid) | exit status only, no message (exit 1): not counted as a refusal | no |
| 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | A5.kernel (C2) | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| 6f816aaf66c8d2299530cc63c288bf90dbed9b627478da61c51988f1deccf268 | Lean 4.36.0 paranoid kernel (leanchecker-paranoid) | A8.kernel-nanoda (C2) | refused: type error, printed by a separate run of the same binary on the same export without --silent (inside the checking run it printed no message); that run printed: Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type | yes |
| 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | nanoda 4c544ed4 (Lean 4.36.0 bundle) | A5.kernel (C2) | refused: def_eq assertion failed (nanoda's type check, tc.rs:955); no declaration named | yes |
| 836a984eddb61a853b5a41ec5e71434ad7753fcfa2fa21d3e8237c56fa16974c | nanoda 4c544ed4 (Lean 4.36.0 bundle) | A8.kernel-nanoda (C2) | refused: def_eq assertion failed (nanoda's type check, tc.rs:955); no declaration named | yes |

### The axiom list

No control shows `lake check`'s axiom list naming a non-standard axiom: on A3.axiom, A4.sorry, A6.native `lake check` stopped before the list (lean4lean failed first; Lake's error line in the step logs 31:27, 36:27, 47:27); Lake prints the list only after every kernel accepted. Only Comparator's axiom check is control-tested.

- A3.axiom (C2): axiom list not_printed; Lake stopped at `out/ctl-cmp-v4.34.1-d03acab-e076e-cur.a1/steps/31-cur-2-C2.log` line 27: lean4lean exited with 1
- A4.sorry (C2): axiom list not_printed; Lake stopped at `out/ctl-cmp-v4.34.1-d03acab-e076e-cur.a1/steps/36-cur-3-C2.log` line 27: lean4lean exited with 1
- A6.native (C2): axiom list not_printed; Lake stopped at `out/ctl-cmp-v4.34.1-d03acab-e076e-cur.a1/steps/47-cur-5-C2.log` line 27: lean4lean exited with 1

Measurements only: a record says what the tools printed, never that a claim is true. Not peer review.
