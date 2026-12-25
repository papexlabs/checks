# Papex checks t261222c: measurements (summary.md)

Fixed vocabulary only. No cell is cut: long cells hold their full text. The same rows, with every field, are in `summary.json`. Records: results/CLAIM.json; logs and hashes under ctl_copy/out/.

**Vocabulary.** build: built | build_failed | no_answer: killed for memory (<peak>) | not_run: runner error (<what>) | not_run. 'built (pass 2)' means pass 1 ended in a runner error and pass 2 built the project. Kernels: accepts | rejects (with the kernel's own message) | no_answer (reason after the colon) | not_run (reason after the colon). A crash, a time limit or a memory kill is never a rejection. 'accepts (Comparator's per-kernel line; the run was then stopped by the runner)' means Comparator printed the kernel's accept line and the runner then stopped that pass, so the pass has no Comparator exit code. 'accepts (nanoda exited 0, read from process accounting ...)' (batch 1b, standalone Comparator only) means the runner saw nanoda exit 0 while Comparator was still running and then stopped the run; that Comparator counts exit 0 as acceptance. Every nanoda cell names the build after ' | build: '; 'per the runner's setting' means the process was not seen in the step record (or only under a name that does not identify the build); job.py v2 records the binary's path and SHA-256. statement_match / axiom_check: pass | fail | not_reached | not_run | not shown in the log. 'pass' is inferred from Comparator's order of work: Comparator compares the statements, then checks the axioms, and only after both succeed does it start a kernel and print 'Running … kernel on solution' (source lines in runs/batch1/NOTES-v2.md). The statement is matched against the repository's own Challenge file; nothing here checks that the Challenge states the claimed theorem. Class B rows check no statement: they build the project and list `#print axioms` output only, and they trust the downloaded Mathlib .olean files when cache_get ran. stopped_by_runner: true only when the runner set its stop flag and the log's last systemd lines say the main process was killed (not an oom kill); a pass that ended on its own is false.

| claim | cls | repo | config | status | result_source | build | statement_match | axiom_check | lean | nanoda_pass1 | nanoda_7aa17cf6 | nanoda_direct | stopped_by_runner | comparator_exit | axioms | note |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ctl-ax-v4.35.0-cur | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-ax-v4.37.1-cur | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-lakeexp-v4.35.0-rc2-cur | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lakeexp-v4.35.0-rc2-cur | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: no solution export from pass 1 \| build set by the runner: ammkrn/nanoda_lib 7aa17cf6 (it did not start) |  |  | {"pass1": 1, "pass2": null} |  | error: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-lakeexp-v4.35.0-rc2-cur | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: no solution export from pass 1 \| build set by the runner: ammkrn/nanoda_lib 7aa17cf6 (it did not start) |  |  | {"pass1": 1, "pass2": null} |  | error: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-lakeexp-v4.35.0-rc2-cur | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: no solution export from pass 1 \| build set by the runner: ammkrn/nanoda_lib 7aa17cf6 (it did not start) |  |  | {"pass1": 1, "pass2": null} |  | error: Illegal axiom detected: 'sorryAx' |
| ctl-lakeexp-v4.35.0-rc2-cur | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (3) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lakeexp-v4.35.0-rc2-cur | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: no solution export from pass 1 \| build set by the runner: ammkrn/nanoda_lib 7aa17cf6 (it did not start) |  |  | {"pass1": 1, "pass2": null} |  | error: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-lakeexp-v4.35.0-rc2-cur | control |  | ctl-A7.nokey.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lakeexp-v4.35.0-rc2-cur | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | rejects: thread 'thread_0' (3) panicked at src/tc.rs:955:71: \| assertion failed: self.def_eq(u, v) \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin, sha256 029631364274...) | rejects: thread 'thread_2' (5) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lakeexp-v4.35.0-rc2-cur | control |  | ctl-A9.toy-nanoda.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin, sha256 029631364274...) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lakeexp-v4.36.0-cur | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lakeexp-v4.36.0-cur | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: no solution export from pass 1 \| build set by the runner: ammkrn/nanoda_lib 7aa17cf6 (it did not start) |  |  | {"pass1": 1, "pass2": null} |  | error: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-lakeexp-v4.36.0-cur | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: no solution export from pass 1 \| build set by the runner: ammkrn/nanoda_lib 7aa17cf6 (it did not start) |  |  | {"pass1": 1, "pass2": null} |  | error: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-lakeexp-v4.36.0-cur | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: no solution export from pass 1 \| build set by the runner: ammkrn/nanoda_lib 7aa17cf6 (it did not start) |  |  | {"pass1": 1, "pass2": null} |  | error: Illegal axiom detected: 'sorryAx' |
| ctl-lakeexp-v4.36.0-cur | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_1' (4) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lakeexp-v4.36.0-cur | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: no solution export from pass 1 \| build set by the runner: ammkrn/nanoda_lib 7aa17cf6 (it did not start) |  |  | {"pass1": 1, "pass2": null} |  | error: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-lakeexp-v4.36.0-cur | control |  | ctl-A7.nokey.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lakeexp-v4.36.0-cur | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | rejects: thread 'thread_0' (3) panicked at src/tc.rs:955:71: \| assertion failed: self.def_eq(u, v) \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin, sha256 836a984eddb6...) | rejects: thread 'thread_1' (4) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lakeexp-v4.36.0-cur | control |  | ctl-A9.toy-nanoda.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin, sha256 836a984eddb6...) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| a611e652 | A | TWildberger/erdos-301-unit-fraction-free-density | comparator.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts (Comparator's per-kernel line; the run was then stopped by the runner) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | True | {"pass1": 0, "pass2": "none (stopped by the runner)"} |  |  |
| f44d4204 | A | LucasAlves8Sp/On-the-Structure-of-Countable-Hyperspaces-of-Regular-Subcontinua | comparator.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin, sha256 029631364274...) | accepts (Comparator's per-kernel line; the run was then stopped by the runner) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | True | {"pass1": 0, "pass2": "none (stopped by the runner)"} |  |  |
| 6c75a781 | B | xuxu298/nonnested-matching-gap |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | nonnested_ramsey_lower (Nonnested): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| 792fd0be | B | nonyan/triangular-ginzburg-lean-formalization |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | TriangularGinzburg.classification (TriangularGinzburg.Classification): only standard axioms [propext, Classical.choice, Quot.sound] |  |

## Row details

Per row: the commit and who chose it, the runner's job.py, the cache step, the extra permitted axioms of the config Comparator ran with, the class B theorems, the nanoda builds and the deviations.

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

### ctl-ax-v4.37.1-cur

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.37.1; result: ctl_copy/out/ctl-ax-v4.37.1-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### ctl-lakeexp-v4.35.0-rc2-cur · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lakeexp-v4.35.0-rc2-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.35.0-rc2-cur.a1/step02-leanchecker-6872.export", "sha256": "79a3a446577cc69c2468b4106aa3f7af8c16caa5b50ccb8dac158164f4f64454", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-rc2-cur · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lakeexp-v4.35.0-rc2-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: unknown (read from: not found)
- Comparator exit: pass 1 1; pass 2 None
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-rc2-cur · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lakeexp-v4.35.0-rc2-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: unknown (read from: not found)
- Comparator exit: pass 1 1; pass 2 None
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-rc2-cur · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lakeexp-v4.35.0-rc2-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: unknown (read from: not found)
- Comparator exit: pass 1 1; pass 2 None
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-rc2-cur · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lakeexp-v4.35.0-rc2-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.35.0-rc2-cur.a1/step07-leanchecker-7291.export", "sha256": "8da9ff4cdbe355f393a32d8ff4d57d55a0181fb89192964060f59a6ceb96d949", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-rc2-cur · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lakeexp-v4.35.0-rc2-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: unknown (read from: not found)
- Comparator exit: pass 1 1; pass 2 None
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-rc2-cur · ctl-A7.nokey.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lakeexp-v4.35.0-rc2-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control whose config has no enable_nanoda key (expected: accepts; a Comparator that requires the key cannot read it, so the runner adds "enable_nanoda": false and records a runner deviation)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.35.0-rc2-cur.a1/step10-leanchecker-7533.export", "sha256": "79a3a446577cc69c2468b4106aa3f7af8c16caa5b50ccb8dac158164f4f64454", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-rc2-cur · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lakeexp-v4.35.0-rc2-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.35.0-rc2-cur.a1/step12-leanchecker-7697.export", "sha256": "8da9ff4cdbe355f393a32d8ff4d57d55a0181fb89192964060f59a6ceb96d949", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin, sha256 029631364274...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-rc2-cur · ctl-A9.toy-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lakeexp-v4.35.0-rc2-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control with enable_nanoda: true (expected: the pass-1 nanoda build accepts)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.35.0-rc2-cur.a1/step14-nanoda_bin-7862.export", "sha256": "79a3a446577cc69c2468b4106aa3f7af8c16caa5b50ccb8dac158164f4f64454", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin, sha256 029631364274...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.36.0-cur · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lakeexp-v4.36.0-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.36.0-cur.a1/step02-leanchecker-11535.export", "sha256": "670d7c8b14379c811ea97235900aff017c8f2db95cd16b608eee5b43f2b52a57", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.36.0-cur · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lakeexp-v4.36.0-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: unknown (read from: not found)
- Comparator exit: pass 1 1; pass 2 None
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.36.0-cur · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lakeexp-v4.36.0-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: unknown (read from: not found)
- Comparator exit: pass 1 1; pass 2 None
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.36.0-cur · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lakeexp-v4.36.0-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: unknown (read from: not found)
- Comparator exit: pass 1 1; pass 2 None
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.36.0-cur · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lakeexp-v4.36.0-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.36.0-cur.a1/step07-leanchecker-11980.export", "sha256": "15dc951e7b7fb3da936daaf01d00171de010405dd62bfd35627845902e565f3a", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.36.0-cur · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lakeexp-v4.36.0-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: unknown (read from: not found)
- Comparator exit: pass 1 1; pass 2 None
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.36.0-cur · ctl-A7.nokey.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lakeexp-v4.36.0-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control whose config has no enable_nanoda key (expected: accepts; a Comparator that requires the key cannot read it, so the runner adds "enable_nanoda": false and records a runner deviation)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.36.0-cur.a1/step10-leanchecker-12222.export", "sha256": "670d7c8b14379c811ea97235900aff017c8f2db95cd16b608eee5b43f2b52a57", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.36.0-cur · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lakeexp-v4.36.0-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.36.0-cur.a1/step12-leanchecker-12386.export", "sha256": "15dc951e7b7fb3da936daaf01d00171de010405dd62bfd35627845902e565f3a", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin, sha256 836a984eddb6...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.36.0-cur · ctl-A9.toy-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lakeexp-v4.36.0-cur.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control with enable_nanoda: true (expected: the pass-1 nanoda build accepts)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.36.0-cur.a1/step14-leanchecker-12637.export", "sha256": "670d7c8b14379c811ea97235900aff017c8f2db95cd16b608eee5b43f2b52a57", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin, sha256 836a984eddb6...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### a611e652 · comparator.json

- repo: TWildberger/erdos-301-unit-fraction-free-density; commit: ea79499566bb4b07d49bdfa821e9a3eb1f29ea04 (pinned in the claim)
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/a611e652.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: ran (`lake exe cache get`, exit 0, 53.0 s)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/a611e652.a1/step03-leanchecker-16603.export", "sha256": "4f44d163e4020e5ff95510b778a8b072a80ce056c1f6bbb3d81dc1c2cbe1da17", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 none (stopped by the runner)
- pass 2 stopped by the runner: true (systemd: Finished with result: success; Main processes terminated with: code=killed/status=TERM)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: the runner ran no `lake build` before `lake comparator`
- deviation: pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record has exit_code null and stopped_by_runner true)
- deviation: pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record has exit_code null and stopped_by_runner true)

### f44d4204 · comparator.json

- repo: LucasAlves8Sp/On-the-Structure-of-Countable-Hyperspaces-of-Regular-Subcontinua; commit: 48a29c33f399d7959a4724ab275e41ffe2927391 (pinned in the claim)
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/f44d4204.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: ran (`lake exe cache get`, exit 0, 63.2 s)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/f44d4204.a1/step03-nanoda_bin-7776.export", "sha256": "6e90747c1cc84d9d12d841e2ad956585291811aa381adf0e0b0fed2a5bb9406a", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 none (stopped by the runner)
- pass 2 stopped by the runner: true (systemd: Finished with result: success; Main processes terminated with: code=killed/status=TERM)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin, sha256 029631364274...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: the runner ran no `lake build` before `lake comparator`
- deviation: pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record has exit_code null and stopped_by_runner true)
- deviation: pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record has exit_code null and stopped_by_runner true)

### 6c75a781

- repo: xuxu298/nonnested-matching-gap; commit: a2806853c6e5881992a6af638affd5b87b9ee23f (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.37.1; result: ctl_copy/out/6c75a781.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem nonnested_ramsey_lower in Nonnested: axioms beyond the standard three: none

### 792fd0be

- repo: nonyan/triangular-ginzburg-lean-formalization; commit: 18c321108c47ee960805d9f1506d997535602e68 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/792fd0be.a1
- runner job.py sha256: 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692
- cache_get: ran (`lake exe cache get`, exit 0, 93.0 s)
- theorem TriangularGinzburg.classification in TriangularGinzburg.Classification: axioms beyond the standard three: none

