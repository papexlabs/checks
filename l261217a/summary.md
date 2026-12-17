# Papex checks l261217a: measurements (summary.md)

Fixed vocabulary only. No cell is cut: long cells hold their full text. The same rows, with every field, are in `summary.json`. Records: results/CLAIM.json; logs and hashes under ctl_copy/out/.

**Vocabulary.** build: built | build_failed | no_answer: killed for memory (<peak>) | not_run: runner error (<what>) | not_run. 'built (pass 2)' means pass 1 ended in a runner error and pass 2 built the project. Kernels: accepts | rejects (with the kernel's own message) | no_answer (reason after the colon) | not_run (reason after the colon). A crash, a time limit or a memory kill is never a rejection. 'accepts (Comparator's per-kernel line; the run was then stopped by the runner)' means Comparator printed the kernel's accept line and the runner then stopped that pass, so the pass has no Comparator exit code. 'accepts (nanoda exited 0, read from process accounting ...)' (batch 1b, standalone Comparator only) means the runner saw nanoda exit 0 while Comparator was still running and then stopped the run; that Comparator counts exit 0 as acceptance. Every nanoda cell names the build after ' | build: '; 'per the runner's setting' means the process was not seen in the step record (or only under a name that does not identify the build); job.py v2 records the binary's path and SHA-256. statement_match / axiom_check: pass | fail | not_reached | not_run | not shown in the log. 'pass' is inferred from Comparator's order of work: Comparator compares the statements, then checks the axioms, and only after both succeed does it start a kernel and print 'Running … kernel on solution' (source lines in runs/batch1/NOTES-v2.md). The statement is matched against the repository's own Challenge file; nothing here checks that the Challenge states the claimed theorem. Class B rows check no statement: they build the project and list `#print axioms` output only, and they trust the downloaded Mathlib .olean files when cache_get ran. stopped_by_runner: true only when the runner set its stop flag and the log's last systemd lines say the main process was killed (not an oom kill); a pass that ended on its own is false.

| claim | cls | repo | config | status | result_source | build | statement_match | axiom_check | lean | nanoda_pass1 | nanoda_7aa17cf6 | nanoda_direct | stopped_by_runner | comparator_exit | axioms | note |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ctl-ax-v4.32.0-cur | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-ax-v4.35.0-rc2-cur | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-ax-v4.36.0-cur | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| 65649c2b | B | DrZhouKarl/SharpContractionCutJohnEllipsoid |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | SharpCut.Geometry.sharp_central_cut_contraction (SharpCut.Geometry.SharpTheorem): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| a0893907 | B | SamPetkov/Erdos593 |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Erdos593.TripleSystem.CanonicalAtom.atomRestriction_is_singleEdge_or_cycleBlockExpansion (Erdos593.TripleSystem.CanonicalAtomTypeDichotomy): only standard axioms [propext, Classical.choice, Quot.sound]; Erdos593.TripleSystem.CanonicalAtom.cycleBlockCore_structure (Erdos593.TripleSystem.CanonicalAtomCoreStructure): only standard axioms [propext, Classical.choice, Quot.sound]; Erdos593.TripleSystem.CanonicalAtom.atomSharedPointIncidenceGraph_isAcyclic (Erdos593.TripleSystem.CanonicalAtomForestReconstruction): only standard axioms [propext, Classical.choice, Quot.sound]; Erdos593.TripleSystem.CanonicalAtom.canonicalAtom_reconstruction (Erdos593.TripleSystem.CanonicalAtomForestReconstruction): only standard axioms [propext, Classical.choice, Quot.sound]; Erdos593.TripleSystem.isObligatory_iff_isolatedReduction_intrinsic (Erdos593.TripleSystem.ObligatoryClassification): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| 3b277cd4 | B | dingyn23/gradient-nonoscillation |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Answer.solution (Answer): only standard axioms [propext, Classical.choice, Quot.sound]; Statement.analytic_sign (Statement): only standard axioms [propext, Classical.choice, Quot.sound]; Statement.moussu (Statement): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| f72aa3ed | B | ethanlee-png/erdos36-upper-bound |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | SpikeErdos36.erdos_36_upper_spike_decimal (SpikeErdos36.Main): only standard axioms [propext, Classical.choice, Quot.sound]; SpikeErdos36.erdos_36_upper_spike (SpikeErdos36.Main): only standard axioms [propext, Classical.choice, Quot.sound]; SpikeErdos36.C1b_lt_spikeBoundDecimal (SpikeErdos36.Constant): only standard axioms [propext, Classical.choice, Quot.sound] |  |

## Row details

Per row: the commit and who chose it, the runner's job.py, the cache step, the extra permitted axioms of the config Comparator ran with, the class B theorems, the nanoda builds and the deviations.

### ctl-ax-v4.32.0-cur

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-ax-v4.32.0-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### ctl-ax-v4.35.0-rc2-cur

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-ax-v4.35.0-rc2-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### ctl-ax-v4.36.0-cur

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-ax-v4.36.0-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### 65649c2b

- repo: DrZhouKarl/SharpContractionCutJohnEllipsoid; commit: 5d3932a2740b43d3f735c83646d85c2fc714f1cd (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/65649c2b.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (plan says no)
- theorem SharpCut.Geometry.sharp_central_cut_contraction in SharpCut.Geometry.SharpTheorem: axioms beyond the standard three: none
- deviation: The repository's verifier (scripts/verify.py, scripts/check_plan.py) is not run; the run takes the build and #print axioms on the main theorem instead.
- deviation: Mathlib is built from the restored source: the repository pins no Mathlib cache, so `lake exe cache get` is not expected to apply.

### a0893907

- repo: SamPetkov/Erdos593; commit: 70675e5ce5646718df4e6fd4f93c509ef3447a77 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/a0893907.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: ran (`lake exe cache get`, exit 0, 93.9 s)
- theorem Erdos593.TripleSystem.CanonicalAtom.atomRestriction_is_singleEdge_or_cycleBlockExpansion in Erdos593.TripleSystem.CanonicalAtomTypeDichotomy: axioms beyond the standard three: none
- theorem Erdos593.TripleSystem.CanonicalAtom.cycleBlockCore_structure in Erdos593.TripleSystem.CanonicalAtomCoreStructure: axioms beyond the standard three: none
- theorem Erdos593.TripleSystem.CanonicalAtom.atomSharedPointIncidenceGraph_isAcyclic in Erdos593.TripleSystem.CanonicalAtomForestReconstruction: axioms beyond the standard three: none
- theorem Erdos593.TripleSystem.CanonicalAtom.canonicalAtom_reconstruction in Erdos593.TripleSystem.CanonicalAtomForestReconstruction: axioms beyond the standard three: none
- theorem Erdos593.TripleSystem.isObligatory_iff_isolatedReduction_intrinsic in Erdos593.TripleSystem.ObligatoryClassification: axioms beyond the standard three: none

### 3b277cd4

- repo: dingyn23/gradient-nonoscillation; commit: db531b1634bc9b68025c37593c1df02113d3f4a1 (chosen by the runner: default-branch head on 2026-12-17T22:02:10Z)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/3b277cd4.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: ran (`lake exe cache get`, exit 0, 57.6 s)
- theorem Answer.solution in Answer: axioms beyond the standard three: none
- theorem Statement.analytic_sign in Statement: axioms beyond the standard three: none
- theorem Statement.moussu in Statement: axioms beyond the standard three: none

### f72aa3ed

- repo: ethanlee-png/erdos36-upper-bound; commit: a94455ada0eaeae4cb4eadabd62f570b70da2c24 (chosen by the runner: default-branch head on 2026-12-17T22:02:11Z)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/f72aa3ed.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: ran (`lake exe cache get`, exit 0, 58.5 s)
- theorem SpikeErdos36.erdos_36_upper_spike_decimal in SpikeErdos36.Main: axioms beyond the standard three: none
- theorem SpikeErdos36.erdos_36_upper_spike in SpikeErdos36.Main: axioms beyond the standard three: none
- theorem SpikeErdos36.C1b_lt_spikeBoundDecimal in SpikeErdos36.Constant: axioms beyond the standard three: none

