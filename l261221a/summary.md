# Papex checks l261221a: measurements (summary.md)

Fixed vocabulary only. No cell is cut: long cells hold their full text. The same rows, with every field, are in `summary.json`. Records: results/CLAIM.json; logs and hashes under ctl_copy/out/.

**Vocabulary.** build: built | build_failed | no_answer: killed for memory (<peak>) | not_run: runner error (<what>) | not_run. 'built (pass 2)' means pass 1 ended in a runner error and pass 2 built the project. Kernels: accepts | rejects (with the kernel's own message) | no_answer (reason after the colon) | not_run (reason after the colon). A crash, a time limit or a memory kill is never a rejection. 'accepts (Comparator's per-kernel line; the run was then stopped by the runner)' means Comparator printed the kernel's accept line and the runner then stopped that pass, so the pass has no Comparator exit code. 'accepts (nanoda exited 0, read from process accounting ...)' (batch 1b, standalone Comparator only) means the runner saw nanoda exit 0 while Comparator was still running and then stopped the run; that Comparator counts exit 0 as acceptance. Every nanoda cell names the build after ' | build: '; 'per the runner's setting' means the process was not seen in the step record (or only under a name that does not identify the build); job.py v2 records the binary's path and SHA-256. statement_match / axiom_check: pass | fail | not_reached | not_run | not shown in the log. 'pass' is inferred from Comparator's order of work: Comparator compares the statements, then checks the axioms, and only after both succeed does it start a kernel and print 'Running … kernel on solution' (source lines in runs/batch1/NOTES-v2.md). The statement is matched against the repository's own Challenge file; nothing here checks that the Challenge states the claimed theorem. Class B rows check no statement: they build the project and list `#print axioms` output only, and they trust the downloaded Mathlib .olean files when cache_get ran. stopped_by_runner: true only when the runner set its stop flag and the log's last systemd lines say the main process was killed (not an oom kill); a pass that ended on its own is false.

| claim | cls | repo | config | status | result_source | build | statement_match | axiom_check | lean | nanoda_pass1 | nanoda_7aa17cf6 | nanoda_direct | stopped_by_runner | comparator_exit | axioms | note |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ctl-ax-v4.34.0-rc2-cur | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-ax-v4.36.0-cur | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| 6ed4ba3c | B | wray-lee/oeis-conjectures-lean |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | EJC28P12.sc_eq (Proofs.EJC_28_3_P12_General): only standard axioms [propext, Classical.choice, Quot.sound]; EJC28P12.conjecture_prime_base (Proofs.EJC_28_3_P12_General): only standard axioms [propext, Classical.choice, Quot.sound]; EJC28P12.conjecture_prime_power_of_dvd (Proofs.EJC_28_3_P12_General): only standard axioms [propext, Classical.choice, Quot.sound]; EJC28P12.counterexample_zero_digit (Proofs.EJC_28_3_P12): only standard axioms [propext, Classical.choice, Quot.sound]; EJC28P12.counterexample_prime_power (Proofs.EJC_28_3_P12): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| efe56d8d | B | wray-lee/oeis-conjectures-lean |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Singmaster.ncard_sol_27744 (Proofs.Singmaster_27744): only standard axioms [propext, Classical.choice, Quot.sound]; Singmaster.sol_eq_pair (Proofs.Singmaster_27744): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| 6677cf03 | B | ivan-fr/hadamard-maxdet-records-lean4 |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | OrrickSolomon.exists_record_n81 (HadamardMaxDet.EndToEnd): only standard axioms [propext, Classical.choice, Quot.sound]; OrrickSolomon.exists_record_n89 (HadamardMaxDet.EndToEnd): only standard axioms [propext, Classical.choice, Quot.sound]; OrrickSolomon.exists_record_n93 (HadamardMaxDet.EndToEnd): only standard axioms [propext, Classical.choice, Quot.sound]; OrrickSolomon.exists_record_n97 (HadamardMaxDet.EndToEnd): only standard axioms [propext, Classical.choice, Quot.sound]; OrrickSolomon.exists_record_n105 (HadamardMaxDet.EndToEnd): only standard axioms [propext, Classical.choice, Quot.sound]; OrrickSolomon.exists_record_n109 (HadamardMaxDet.EndToEnd): only standard axioms [propext, Classical.choice, Quot.sound]; OrrickSolomon.exists_record_n117 (HadamardMaxDet.EndToEnd): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| c047eed5 | B | mcoiculescu/EulerBlowupPublic |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | TorusEuler.theorem11 (TorusEuler.MainTheorem): only standard axioms [propext, Classical.choice, Quot.sound] |  |

## Row details

Per row: the commit and who chose it, the runner's job.py, the cache step, the extra permitted axioms of the config Comparator ran with, the class B theorems, the nanoda builds and the deviations.

### ctl-ax-v4.34.0-rc2-cur

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.34.0-rc2; result: ctl_copy/out/ctl-ax-v4.34.0-rc2-cur.a1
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

### 6ed4ba3c

- repo: wray-lee/oeis-conjectures-lean; commit: bd4dc019bcbd9837a8ba94c120d4d1eacef8456c (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/6ed4ba3c.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: ran (`lake exe cache get`, exit 0, 53.8 s)
- theorem EJC28P12.sc_eq in Proofs.EJC_28_3_P12_General: axioms beyond the standard three: none
- theorem EJC28P12.conjecture_prime_base in Proofs.EJC_28_3_P12_General: axioms beyond the standard three: none
- theorem EJC28P12.conjecture_prime_power_of_dvd in Proofs.EJC_28_3_P12_General: axioms beyond the standard three: none
- theorem EJC28P12.counterexample_zero_digit in Proofs.EJC_28_3_P12: axioms beyond the standard three: none
- theorem EJC28P12.counterexample_prime_power in Proofs.EJC_28_3_P12: axioms beyond the standard three: none

### efe56d8d

- repo: wray-lee/oeis-conjectures-lean; commit: bd4dc019bcbd9837a8ba94c120d4d1eacef8456c (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/efe56d8d.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: ran (`lake exe cache get`, exit 0, 56.7 s)
- theorem Singmaster.ncard_sol_27744 in Proofs.Singmaster_27744: axioms beyond the standard three: none
- theorem Singmaster.sol_eq_pair in Proofs.Singmaster_27744: axioms beyond the standard three: none

### 6677cf03

- repo: ivan-fr/hadamard-maxdet-records-lean4; commit: 37360c4582eaf82947a2079c5b46da425e86c6fb (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/6677cf03.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: ran (`lake exe cache get`, exit 0, 57.3 s)
- theorem OrrickSolomon.exists_record_n81 in HadamardMaxDet.EndToEnd: axioms beyond the standard three: none
- theorem OrrickSolomon.exists_record_n89 in HadamardMaxDet.EndToEnd: axioms beyond the standard three: none
- theorem OrrickSolomon.exists_record_n93 in HadamardMaxDet.EndToEnd: axioms beyond the standard three: none
- theorem OrrickSolomon.exists_record_n97 in HadamardMaxDet.EndToEnd: axioms beyond the standard three: none
- theorem OrrickSolomon.exists_record_n105 in HadamardMaxDet.EndToEnd: axioms beyond the standard three: none
- theorem OrrickSolomon.exists_record_n109 in HadamardMaxDet.EndToEnd: axioms beyond the standard three: none
- theorem OrrickSolomon.exists_record_n117 in HadamardMaxDet.EndToEnd: axioms beyond the standard three: none
- deviation: The repository's Python and C99 verifiers (verifiers/) are not run: they are not part of the Lean proof.

### c047eed5

- repo: mcoiculescu/EulerBlowupPublic; commit: fd3a1588967810b9abe42a1dcf46ee662d6434e2 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.34.0-rc2; result: ctl_copy/out/c047eed5.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: ran (`lake exe cache get`, exit 0, 135.0 s)
- theorem TorusEuler.theorem11 in TorusEuler.MainTheorem: axioms beyond the standard three: none
- deviation: VerifyPaper.lean (the coverage ledger of the older, frozen manuscript; it needs an environment variable) and check.py (the authors' fallback for hosts where Lake fails) are not run.

