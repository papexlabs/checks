# Papex checks t261221g: measurements (summary.md)

Fixed vocabulary only. No cell is cut: long cells hold their full text. The same rows, with every field, are in `summary.json`. Records: results/CLAIM.json; logs and hashes under ctl_copy/out/.

**Vocabulary.** build: built | build_failed | no_answer: killed for memory (<peak>) | not_run: runner error (<what>) | not_run. 'built (pass 2)' means pass 1 ended in a runner error and pass 2 built the project. Kernels: accepts | rejects (with the kernel's own message) | no_answer (reason after the colon) | not_run (reason after the colon). A crash, a time limit or a memory kill is never a rejection. 'accepts (Comparator's per-kernel line; the run was then stopped by the runner)' means Comparator printed the kernel's accept line and the runner then stopped that pass, so the pass has no Comparator exit code. 'accepts (nanoda exited 0, read from process accounting ...)' (batch 1b, standalone Comparator only) means the runner saw nanoda exit 0 while Comparator was still running and then stopped the run; that Comparator counts exit 0 as acceptance. Every nanoda cell names the build after ' | build: '; 'per the runner's setting' means the process was not seen in the step record (or only under a name that does not identify the build); job.py v2 records the binary's path and SHA-256. statement_match / axiom_check: pass | fail | not_reached | not_run | not shown in the log. 'pass' is inferred from Comparator's order of work: Comparator compares the statements, then checks the axioms, and only after both succeed does it start a kernel and print 'Running … kernel on solution' (source lines in runs/batch1/NOTES-v2.md). The statement is matched against the repository's own Challenge file; nothing here checks that the Challenge states the claimed theorem. Class B rows check no statement: they build the project and list `#print axioms` output only, and they trust the downloaded Mathlib .olean files when cache_get ran. stopped_by_runner: true only when the runner set its stop flag and the log's last systemd lines say the main process was killed (not an oom kill); a pass that ended on its own is false.

| claim | cls | repo | config | status | result_source | build | statement_match | axiom_check | lean | nanoda_pass1 | nanoda_7aa17cf6 | nanoda_direct | stopped_by_runner | comparator_exit | axioms | note |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ctl-ax-v4.34.0-cur | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-ax-v4.34.1-cur | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-ax-v4.35.0-cur | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-ax-v4.36.0-cur | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| 104c220f | B | wray-lee/oeis-conjectures-lean |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | JIS1763.general (Proofs.JIS_17_6_3_General): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| f1108181 | B | F1Justin/MathLab |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Erdos66.prescribed_ncard (Erdos66): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| b1840a6e | B | TomaszHoogendijk/lean-proofs |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Arxiv.«2603.04909».properHatGuessingNumber_completeGraphMinusEdge (HatGuessing): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| fb75c6e4 | B | wray-lee/oeis-conjectures-lean |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | HyperZeck.conjecture43_1 (Proofs.Involve_12_7): only standard axioms [propext, Classical.choice, Quot.sound]; HyperZeck.conjecture43_2 (Proofs.Involve_12_7): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| b8943051 | B | wray-lee/oeis-conjectures-lean |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | SobolewskiConj3.sobolewski_conjecture_3 (Proofs.SobolewskiConj3): only standard axioms [propext, Classical.choice, Quot.sound]; SobolewskiConj3.thueMorse_ap_le_add_four_of_not_even_mersenne (Proofs.SobolewskiConj3): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| 9ab406db | B | jvvk/mathematics |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | AlignmentKSet.solution (LeanProofs.AlignmentKSet.Main): only standard axioms [propext, Classical.choice, Quot.sound]; AlignmentKSet.solution_compl (LeanProofs.AlignmentKSet.Main): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| 5940397c | B | wray-lee/oeis-conjectures-lean |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | ZSFlow.mainTheorems (Proofs.ZSF_Main): only standard axioms [propext, Classical.choice, Quot.sound] |  |

## Row details

Per row: the commit and who chose it, the runner's job.py, the cache step, the extra permitted axioms of the config Comparator ran with, the class B theorems, the nanoda builds and the deviations.

### ctl-ax-v4.34.0-cur

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.34.0; result: ctl_copy/out/ctl-ax-v4.34.0-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### ctl-ax-v4.34.1-cur

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.34.1; result: ctl_copy/out/ctl-ax-v4.34.1-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### ctl-ax-v4.35.0-cur

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-ax-v4.35.0-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### ctl-ax-v4.36.0-cur

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-ax-v4.36.0-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### 104c220f

- repo: wray-lee/oeis-conjectures-lean; commit: bd4dc019bcbd9837a8ba94c120d4d1eacef8456c (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/104c220f.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: ran (`lake exe cache get`, exit 0, 56.1 s)
- theorem JIS1763.general in Proofs.JIS_17_6_3_General: axioms beyond the standard three: none

### f1108181

- repo: F1Justin/MathLab; commit: ca827f257368c80c404b1eeae616ad51a79a193f (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/f1108181.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: ran (`lake exe cache get`, exit 0, 58.9 s)
- theorem Erdos66.prescribed_ncard in Erdos66: axioms beyond the standard three: none
- deviation: verify.sh itself is not run: its `lake build` and its check of Verify.lean are run directly; the source hashes, the word scan and the Mathlib-only StatementCheck.lean pass are left out (StatementCheck is a default build target and is compiled by `lake build`).

### b1840a6e

- repo: TomaszHoogendijk/lean-proofs; commit: 569d82900c1aa722591c755d376810d7a8b2f673 (chosen by the runner: default-branch head on 2026-12-21T21:14:04Z)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.34.1; result: ctl_copy/out/b1840a6e.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: ran (`lake exe cache get`, exit 0, 72.1 s)
- theorem Arxiv.«2603.04909».properHatGuessingNumber_completeGraphMinusEdge in HatGuessing: axioms beyond the standard three: none
- deviation: `lake env leanchecker -v HatGuessing` is not run as a repository command: the runner's own kernel replays cover it.
- deviation: The repository's Python checks (check_source.py, small_cases.py, check_construction.py) are not run.

### fb75c6e4

- repo: wray-lee/oeis-conjectures-lean; commit: bd4dc019bcbd9837a8ba94c120d4d1eacef8456c (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/fb75c6e4.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: ran (`lake exe cache get`, exit 0, 66.8 s)
- theorem HyperZeck.conjecture43_1 in Proofs.Involve_12_7: axioms beyond the standard three: none
- theorem HyperZeck.conjecture43_2 in Proofs.Involve_12_7: axioms beyond the standard three: none

### b8943051

- repo: wray-lee/oeis-conjectures-lean; commit: a468d97c3f0dd5fdf2b957be62a0f5ea679dc377 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/b8943051.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: ran (`lake exe cache get`, exit 0, 53.3 s)
- theorem SobolewskiConj3.sobolewski_conjecture_3 in Proofs.SobolewskiConj3: axioms beyond the standard three: none
- theorem SobolewskiConj3.thueMorse_ap_le_add_four_of_not_even_mersenne in Proofs.SobolewskiConj3: axioms beyond the standard three: none

### 9ab406db

- repo: jvvk/mathematics; commit: 4189be2178e975b6c4817067d1770f483ab2872d (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.34.0; result: ctl_copy/out/9ab406db.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: ran (`lake exe cache get`, exit 0, 82.6 s)
- theorem AlignmentKSet.solution in LeanProofs.AlignmentKSet.Main: axioms beyond the standard three: none
- theorem AlignmentKSet.solution_compl in LeanProofs.AlignmentKSet.Main: axioms beyond the standard three: none
- deviation: The repository's mutation tests (scripts/mutate.py) and its Python checks (verify/) are not run.

### 5940397c

- repo: wray-lee/oeis-conjectures-lean; commit: bd4dc019bcbd9837a8ba94c120d4d1eacef8456c (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/5940397c.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: ran (`lake exe cache get`, exit 0, 57.3 s)
- theorem ZSFlow.mainTheorems in Proofs.ZSF_Main: axioms beyond the standard three: none

