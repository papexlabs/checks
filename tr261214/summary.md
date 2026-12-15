# Papex checks tr261214: measurements (summary.md)

Fixed vocabulary only. No cell is cut: long cells hold their full text. The same rows, with every field, are in `summary.json`. Records: results/CLAIM.json; logs and hashes under ctl_copy/out/.

**Vocabulary.** build: built | build_failed | no_answer: killed for memory (<peak>) | not_run: runner error (<what>) | not_run. 'built (pass 2)' means pass 1 ended in a runner error and pass 2 built the project. Kernels: accepts | rejects (with the kernel's own message) | no_answer (reason after the colon) | not_run (reason after the colon). A crash, a time limit or a memory kill is never a rejection. 'accepts (Comparator's per-kernel line; the run was then stopped by the runner)' means Comparator printed the kernel's accept line and the runner then stopped that pass, so the pass has no Comparator exit code. 'accepts (nanoda exited 0, read from process accounting ...)' (batch 1b, standalone Comparator only) means the runner saw nanoda exit 0 while Comparator was still running and then stopped the run; that Comparator counts exit 0 as acceptance. Every nanoda cell names the build after ' | build: '; 'per the runner's setting' means the process was not seen in the step record (or only under a name that does not identify the build); job.py v2 records the binary's path and SHA-256. statement_match / axiom_check: pass | fail | not_reached | not_run | not shown in the log. 'pass' is inferred from Comparator's order of work: Comparator compares the statements, then checks the axioms, and only after both succeed does it start a kernel and print 'Running … kernel on solution' (source lines in runs/batch1/NOTES-v2.md). The statement is matched against the repository's own Challenge file; nothing here checks that the Challenge states the claimed theorem. Class B rows check no statement: they build the project and list `#print axioms` output only, and they trust the downloaded Mathlib .olean files when cache_get ran. stopped_by_runner: true only when the runner set its stop flag and the log's last systemd lines say the main process was killed (not an oom kill); a pass that ended on its own is false.

| claim | cls | repo | config | status | result_source | build | statement_match | axiom_check | lean | nanoda_pass1 | nanoda_7aa17cf6 | nanoda_direct | stopped_by_runner | comparator_exit | axioms | note |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ctl-ax-v4.31.0-rc1-cur | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-ax-v4.32.1-cur | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-ax-v4.34.0-cur | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-ax-v4.35.0-cur | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-ax-v4.36.0-cur | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| 28c90260 | B | wray-lee/oeis-conjectures-lean |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | PFDyck.dyck_length_iff (Proofs.CM_33_2_P5): only standard axioms [propext, Classical.choice, Quot.sound]; PFDyck.complement_length_iff (Proofs.CM_33_2_P5_Complement): only standard axioms [propext, Classical.choice, Quot.sound]; PFDyck.literal_false (Proofs.CM_33_2_P5): only standard axioms [propext, Classical.choice, Quot.sound]; PFDyck.complement_ten (Proofs.CM_33_2_P5): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| e6f81516 | B | antonborisov571/cerny-lean |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Cerny.StatementCheck.check_raw_below_7_48 (Cerny.StatementCheck): only standard axioms [propext, Classical.choice, Quot.sound]; Cerny.exists_strictly_below_seven_forty_eight (Cerny.BelowSevenFortyEight): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| e791e445 | B | jjtripodo-lgtm/symconf59-checker |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Symconf59.no_unrestricted_incidence59 (Symconf59.Unrestricted59): only standard axioms [propext, Classical.choice, Quot.sound]; Symconf59.no_symconf_59_8 (Symconf59.Unrestricted59): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| 35d8380f | B | YueMa0/r1212-1661 |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | RamseyIncrement.R1661.r1212_lower_bound (RamseyIncrement.R1661.Main): only standard axioms [propext, Classical.choice, Quot.sound]; RamseyIncrement.R1661.r1212_hasRamseyColoring (RamseyIncrement.R1661.Main): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| 21ca8791 | B | totallyunknown/alon-tarsi-2p-plus-1 |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | AlonTarsiTwoPPlusOne.main_theorem (AlonTarsiTwoPPlusOne.Main): only standard axioms [propext, Classical.choice, Quot.sound]; AlonTarsiTwoPPlusOne.corollary (AlonTarsiTwoPPlusOne.Main): only standard axioms [propext, Classical.choice, Quot.sound]; AlonTarsiTwoPPlusOne.AT_eq_normalisedCount (AlonTarsiTwoPPlusOne.Defs): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| 99946df5 | B | vinnor/erdos-18 |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Erdos18.erdos18_alpha3_loglog1 (Erdos18.PrimeFieldMain): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| 13b0330b | B | LucasAlves8Sp/THE-INVERSE-PROBLEM-FOR-THE-NUMBER-OF-CONNECTED-INDUCED-SUBGRAPHS |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | ConnectedSets.Paper.theorem_1_1 (ConnectedSets.Paper): only standard axioms [propext, Classical.choice, Quot.sound]; ConnectedSets.Paper.theorem_1_1_type (ConnectedSets.Paper): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| bcad3483 | B | ivan-fr/ssr-k3-lower-bounds-v2 |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | SSRK3.k3_lower_bound_all_n (SSRK3.K3LowerBound): only standard axioms [propext, Classical.choice, Quot.sound]; SSRK3.k3_lower_bound_even_parity (SSRK3.K3LowerBound): only standard axioms [propext, Classical.choice, Quot.sound]; SSRK3.Phi3_global_max_exact (SSRK3.Phi3GlobalMax): only standard axioms [propext, Classical.choice, Quot.sound]; SSRK3.all_k_parseval_lower_bound (SSRK3.AllKParseval): only standard axioms [propext, Classical.choice, Quot.sound] |  |

## Row details

Per row: the commit and who chose it, the runner's job.py, the cache step, the extra permitted axioms of the config Comparator ran with, the class B theorems, the nanoda builds and the deviations.

### ctl-ax-v4.31.0-rc1-cur

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.31.0-rc1; result: ctl_copy/out/ctl-ax-v4.31.0-rc1-cur.a1
- runner job.py sha256: b9d543ff49bb2c47c2247809a459934d1027ca0ff00505f34db10cdd8fa6bdf4
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### ctl-ax-v4.32.1-cur

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.32.1; result: ctl_copy/out/ctl-ax-v4.32.1-cur.a1
- runner job.py sha256: b9d543ff49bb2c47c2247809a459934d1027ca0ff00505f34db10cdd8fa6bdf4
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### ctl-ax-v4.34.0-cur

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.34.0; result: ctl_copy/out/ctl-ax-v4.34.0-cur.a1
- runner job.py sha256: b9d543ff49bb2c47c2247809a459934d1027ca0ff00505f34db10cdd8fa6bdf4
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### ctl-ax-v4.35.0-cur

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-ax-v4.35.0-cur.a1
- runner job.py sha256: b9d543ff49bb2c47c2247809a459934d1027ca0ff00505f34db10cdd8fa6bdf4
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### ctl-ax-v4.36.0-cur

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-ax-v4.36.0-cur.a1
- runner job.py sha256: b9d543ff49bb2c47c2247809a459934d1027ca0ff00505f34db10cdd8fa6bdf4
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### 28c90260

- repo: wray-lee/oeis-conjectures-lean; commit: d332b189f2558cdebd9215e943d0b0b72e0893ba (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/28c90260.a1
- runner job.py sha256: b9d543ff49bb2c47c2247809a459934d1027ca0ff00505f34db10cdd8fa6bdf4
- cache_get: ran (`lake exe cache get`, exit 0, 54.6 s)
- theorem PFDyck.dyck_length_iff in Proofs.CM_33_2_P5: axioms beyond the standard three: none
- theorem PFDyck.complement_length_iff in Proofs.CM_33_2_P5_Complement: axioms beyond the standard three: none
- theorem PFDyck.literal_false in Proofs.CM_33_2_P5: axioms beyond the standard three: none
- theorem PFDyck.complement_ten in Proofs.CM_33_2_P5: axioms beyond the standard three: none

### e6f81516

- repo: antonborisov571/cerny-lean; commit: cce904976550e15a378a13e424f2bf3ca7eea9c2 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/e6f81516.a1
- runner job.py sha256: b9d543ff49bb2c47c2247809a459934d1027ca0ff00505f34db10cdd8fa6bdf4
- cache_get: ran (`lake exe cache get`, exit 0, 55.9 s)
- theorem Cerny.StatementCheck.check_raw_below_7_48 in Cerny.StatementCheck: axioms beyond the standard three: none
- theorem Cerny.exists_strictly_below_seven_forty_eight in Cerny.BelowSevenFortyEight: axioms beyond the standard three: none

### e791e445

- repo: jjtripodo-lgtm/symconf59-checker; commit: 71db581317719397e01fa182cdce91358a444b0b (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.31.0-rc1; result: ctl_copy/out/e791e445.a1
- runner job.py sha256: b9d543ff49bb2c47c2247809a459934d1027ca0ff00505f34db10cdd8fa6bdf4
- cache_get: ran (`lake exe cache get`, exit 0, 90.6 s)
- theorem Symconf59.no_unrestricted_incidence59 in Symconf59.Unrestricted59: axioms beyond the standard three: none
- theorem Symconf59.no_symconf_59_8 in Symconf59.Unrestricted59: axioms beyond the standard three: none

### 35d8380f

- repo: YueMa0/r1212-1661; commit: 21b8e73134264db20f23def8462657eaba5cb7f9 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.32.1; result: ctl_copy/out/35d8380f.a1
- runner job.py sha256: b9d543ff49bb2c47c2247809a459934d1027ca0ff00505f34db10cdd8fa6bdf4
- cache_get: ran (`lake exe cache get`, exit 0, 131.9 s)
- theorem RamseyIncrement.R1661.r1212_lower_bound in RamseyIncrement.R1661.Main: axioms beyond the standard three: none
- theorem RamseyIncrement.R1661.r1212_hasRamseyColoring in RamseyIncrement.R1661.Main: axioms beyond the standard three: none

### 21ca8791

- repo: totallyunknown/alon-tarsi-2p-plus-1; commit: 3d27445c64eebad0ab3a136ab0d7f76571515188 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.34.0; result: ctl_copy/out/21ca8791.a1
- runner job.py sha256: b9d543ff49bb2c47c2247809a459934d1027ca0ff00505f34db10cdd8fa6bdf4
- cache_get: ran (`lake exe cache get`, exit 0, 76.4 s)
- theorem AlonTarsiTwoPPlusOne.main_theorem in AlonTarsiTwoPPlusOne.Main: axioms beyond the standard three: none
- theorem AlonTarsiTwoPPlusOne.corollary in AlonTarsiTwoPPlusOne.Main: axioms beyond the standard three: none
- theorem AlonTarsiTwoPPlusOne.AT_eq_normalisedCount in AlonTarsiTwoPPlusOne.Defs: axioms beyond the standard three: none

### 99946df5

- repo: vinnor/erdos-18; commit: 92de2ab5d5025fc5bb20edaa04705f958e517d11 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/99946df5.a1
- runner job.py sha256: b9d543ff49bb2c47c2247809a459934d1027ca0ff00505f34db10cdd8fa6bdf4
- cache_get: ran (`lake exe cache get`, exit 0, 56.5 s)
- theorem Erdos18.erdos18_alpha3_loglog1 in Erdos18.PrimeFieldMain: axioms beyond the standard three: none

### 13b0330b

- repo: LucasAlves8Sp/THE-INVERSE-PROBLEM-FOR-THE-NUMBER-OF-CONNECTED-INDUCED-SUBGRAPHS; commit: 2f401452146e4a1f9963b607b1d1b40fe340991c (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/13b0330b.a1
- runner job.py sha256: b9d543ff49bb2c47c2247809a459934d1027ca0ff00505f34db10cdd8fa6bdf4
- cache_get: ran (`lake exe cache get`, exit 0, 67.2 s)
- theorem ConnectedSets.Paper.theorem_1_1 in ConnectedSets.Paper: axioms beyond the standard three: none
- theorem ConnectedSets.Paper.theorem_1_1_type in ConnectedSets.Paper: axioms beyond the standard three: none

### bcad3483

- repo: ivan-fr/ssr-k3-lower-bounds-v2; commit: 9c4e4ab0aa8907f8dd980d627b53cfe2ec3ad36b (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/bcad3483.a1
- runner job.py sha256: b9d543ff49bb2c47c2247809a459934d1027ca0ff00505f34db10cdd8fa6bdf4
- cache_get: ran (`lake exe cache get`, exit 0, 54.6 s)
- theorem SSRK3.k3_lower_bound_all_n in SSRK3.K3LowerBound: axioms beyond the standard three: none
- theorem SSRK3.k3_lower_bound_even_parity in SSRK3.K3LowerBound: axioms beyond the standard three: none
- theorem SSRK3.Phi3_global_max_exact in SSRK3.Phi3GlobalMax: axioms beyond the standard three: none
- theorem SSRK3.all_k_parseval_lower_bound in SSRK3.AllKParseval: axioms beyond the standard three: none
