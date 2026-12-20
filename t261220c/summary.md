# Papex checks t261220c: measurements (summary.md)

Fixed vocabulary only. No cell is cut: long cells hold their full text. The same rows, with every field, are in `summary.json`. Records: results/CLAIM.json; logs and hashes under ctl_copy/out/.

**Vocabulary.** build: built | build_failed | no_answer: killed for memory (<peak>) | not_run: runner error (<what>) | not_run. 'built (pass 2)' means pass 1 ended in a runner error and pass 2 built the project. Kernels: accepts | rejects (with the kernel's own message) | no_answer (reason after the colon) | not_run (reason after the colon). A crash, a time limit or a memory kill is never a rejection. 'accepts (Comparator's per-kernel line; the run was then stopped by the runner)' means Comparator printed the kernel's accept line and the runner then stopped that pass, so the pass has no Comparator exit code. 'accepts (nanoda exited 0, read from process accounting ...)' (batch 1b, standalone Comparator only) means the runner saw nanoda exit 0 while Comparator was still running and then stopped the run; that Comparator counts exit 0 as acceptance. Every nanoda cell names the build after ' | build: '; 'per the runner's setting' means the process was not seen in the step record (or only under a name that does not identify the build); job.py v2 records the binary's path and SHA-256. statement_match / axiom_check: pass | fail | not_reached | not_run | not shown in the log. 'pass' is inferred from Comparator's order of work: Comparator compares the statements, then checks the axioms, and only after both succeed does it start a kernel and print 'Running … kernel on solution' (source lines in runs/batch1/NOTES-v2.md). The statement is matched against the repository's own Challenge file; nothing here checks that the Challenge states the claimed theorem. Class B rows check no statement: they build the project and list `#print axioms` output only, and they trust the downloaded Mathlib .olean files when cache_get ran. stopped_by_runner: true only when the runner set its stop flag and the log's last systemd lines say the main process was killed (not an oom kill); a pass that ended on its own is false.

| claim | cls | repo | config | status | result_source | build | statement_match | axiom_check | lean | nanoda_pass1 | nanoda_7aa17cf6 | nanoda_direct | stopped_by_runner | comparator_exit | axioms | note |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ctl-ax-v4.36.0-rc2-cur | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-lakeexp-v4.35.0-cur | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lakeexp-v4.35.0-cur | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: no solution export from pass 1 \| build set by the runner: ammkrn/nanoda_lib 7aa17cf6 (it did not start) |  |  | {"pass1": 1, "pass2": null} |  | error: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-lakeexp-v4.35.0-cur | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: no solution export from pass 1 \| build set by the runner: ammkrn/nanoda_lib 7aa17cf6 (it did not start) |  |  | {"pass1": 1, "pass2": null} |  | error: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-lakeexp-v4.35.0-cur | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: no solution export from pass 1 \| build set by the runner: ammkrn/nanoda_lib 7aa17cf6 (it did not start) |  |  | {"pass1": 1, "pass2": null} |  | error: Illegal axiom detected: 'sorryAx' |
| ctl-lakeexp-v4.35.0-cur | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_1' (4) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lakeexp-v4.35.0-cur | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: no solution export from pass 1 \| build set by the runner: ammkrn/nanoda_lib 7aa17cf6 (it did not start) |  |  | {"pass1": 1, "pass2": null} |  | error: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-lakeexp-v4.35.0-cur | control |  | ctl-A7.nokey.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lakeexp-v4.35.0-cur | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | rejects: thread 'thread_0' (3) panicked at src/tc.rs:955:71: \| assertion failed: self.def_eq(u, v) \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin, sha256 c240b74c152a...) | rejects: thread 'thread_0' (3) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lakeexp-v4.35.0-cur | control |  | ctl-A9.toy-nanoda.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin, sha256 c240b74c152a...) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lakeexp-v4.35.0-rc2-cur | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lakeexp-v4.35.0-rc2-cur | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: no solution export from pass 1 \| build set by the runner: ammkrn/nanoda_lib 7aa17cf6 (it did not start) |  |  | {"pass1": 1, "pass2": null} |  | error: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-lakeexp-v4.35.0-rc2-cur | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: no solution export from pass 1 \| build set by the runner: ammkrn/nanoda_lib 7aa17cf6 (it did not start) |  |  | {"pass1": 1, "pass2": null} |  | error: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-lakeexp-v4.35.0-rc2-cur | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: no solution export from pass 1 \| build set by the runner: ammkrn/nanoda_lib 7aa17cf6 (it did not start) |  |  | {"pass1": 1, "pass2": null} |  | error: Illegal axiom detected: 'sorryAx' |
| ctl-lakeexp-v4.35.0-rc2-cur | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_1' (4) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lakeexp-v4.35.0-rc2-cur | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: no solution export from pass 1 \| build set by the runner: ammkrn/nanoda_lib 7aa17cf6 (it did not start) |  |  | {"pass1": 1, "pass2": null} |  | error: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-lakeexp-v4.35.0-rc2-cur | control |  | ctl-A7.nokey.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lakeexp-v4.35.0-rc2-cur | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | rejects: thread 'thread_1' (4) panicked at src/tc.rs:955:71: \| assertion failed: self.def_eq(u, v) \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin, sha256 029631364274...) | rejects: thread 'thread_1' (4) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lakeexp-v4.35.0-rc2-cur | control |  | ctl-A9.toy-nanoda.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin, sha256 029631364274...) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lakeexp-v4.36.0-cur | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lakeexp-v4.36.0-cur | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: no solution export from pass 1 \| build set by the runner: ammkrn/nanoda_lib 7aa17cf6 (it did not start) |  |  | {"pass1": 1, "pass2": null} |  | error: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-lakeexp-v4.36.0-cur | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: no solution export from pass 1 \| build set by the runner: ammkrn/nanoda_lib 7aa17cf6 (it did not start) |  |  | {"pass1": 1, "pass2": null} |  | error: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-lakeexp-v4.36.0-cur | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: no solution export from pass 1 \| build set by the runner: ammkrn/nanoda_lib 7aa17cf6 (it did not start) |  |  | {"pass1": 1, "pass2": null} |  | error: Illegal axiom detected: 'sorryAx' |
| ctl-lakeexp-v4.36.0-cur | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_3' (6) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lakeexp-v4.36.0-cur | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: no solution export from pass 1 \| build set by the runner: ammkrn/nanoda_lib 7aa17cf6 (it did not start) |  |  | {"pass1": 1, "pass2": null} |  | error: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-lakeexp-v4.36.0-cur | control |  | ctl-A7.nokey.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lakeexp-v4.36.0-cur | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | rejects: thread 'thread_0' (3) panicked at src/tc.rs:955:71: \| assertion failed: self.def_eq(u, v) \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin, sha256 836a984eddb6...) | rejects: thread 'thread_1' (4) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lakeexp-v4.36.0-cur | control |  | ctl-A9.toy-nanoda.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin, sha256 836a984eddb6...) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| 07b7d4e8 | A | atodorov284/carlitz-independence | comparator.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts (Comparator's per-kernel line; the run was then stopped by the runner) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | True | {"pass1": 0, "pass2": "none (stopped by the runner)"} |  |  |
| 82f1e9a8 | A | lixiviant-ai/palomar-spatial-uniform-relaxation | comparator.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts (Comparator's per-kernel line; the run was then stopped by the runner) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | True | {"pass1": 0, "pass2": "none (stopped by the runner)"} |  |  |
| 2f134447 | A | QuanyuTang/zalcman-large-n-formalization-Palomar-version | comparator.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts (Comparator's per-kernel line; the run was then stopped by the runner) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...) |  | True | {"pass1": 0, "pass2": "none (stopped by the runner)"} |  |  |

## Row details

Per row: the commit and who chose it, the runner's job.py, the cache step, the extra permitted axioms of the config Comparator ran with, the class B theorems, the nanoda builds and the deviations.

### ctl-ax-v4.36.0-rc2-cur

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0-rc2; result: ctl_copy/out/ctl-ax-v4.36.0-rc2-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### ctl-lakeexp-v4.35.0-cur · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lakeexp-v4.35.0-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.35.0-cur.a1/step02-leanchecker-6796.export", "sha256": "2e27e01ebf70356ebd30844342fc207f5afe802e2c50b3565f0f8f44d8c16269", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-cur · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lakeexp-v4.35.0-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: unknown (read from: not found)
- Comparator exit: pass 1 1; pass 2 None
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-cur · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lakeexp-v4.35.0-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: unknown (read from: not found)
- Comparator exit: pass 1 1; pass 2 None
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-cur · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lakeexp-v4.35.0-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: unknown (read from: not found)
- Comparator exit: pass 1 1; pass 2 None
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-cur · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lakeexp-v4.35.0-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.35.0-cur.a1/step07-leanchecker-7637.export", "sha256": "1cfb0ffd0ef00cc48e6b144ccb2aa23ec96338c4fe0be47d64e19186747c451c", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-cur · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lakeexp-v4.35.0-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: unknown (read from: not found)
- Comparator exit: pass 1 1; pass 2 None
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-cur · ctl-A7.nokey.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lakeexp-v4.35.0-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control whose config has no enable_nanoda key (expected: accepts; a Comparator that requires the key cannot read it, so the runner adds "enable_nanoda": false and records a runner deviation)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.35.0-cur.a1/step10-leanchecker-8126.export", "sha256": "2e27e01ebf70356ebd30844342fc207f5afe802e2c50b3565f0f8f44d8c16269", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-cur · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lakeexp-v4.35.0-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.35.0-cur.a1/step12-leanchecker-8448.export", "sha256": "1cfb0ffd0ef00cc48e6b144ccb2aa23ec96338c4fe0be47d64e19186747c451c", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin, sha256 c240b74c152a...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-cur · ctl-A9.toy-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lakeexp-v4.35.0-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control with enable_nanoda: true (expected: the pass-1 nanoda build accepts)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.35.0-cur.a1/step14-nanoda_bin-8793.export", "sha256": "2e27e01ebf70356ebd30844342fc207f5afe802e2c50b3565f0f8f44d8c16269", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin, sha256 c240b74c152a...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-rc2-cur · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lakeexp-v4.35.0-rc2-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.35.0-rc2-cur.a1/step02-leanchecker-6815.export", "sha256": "79a3a446577cc69c2468b4106aa3f7af8c16caa5b50ccb8dac158164f4f64454", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-rc2-cur · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lakeexp-v4.35.0-rc2-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: unknown (read from: not found)
- Comparator exit: pass 1 1; pass 2 None
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-rc2-cur · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lakeexp-v4.35.0-rc2-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: unknown (read from: not found)
- Comparator exit: pass 1 1; pass 2 None
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-rc2-cur · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lakeexp-v4.35.0-rc2-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: unknown (read from: not found)
- Comparator exit: pass 1 1; pass 2 None
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-rc2-cur · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lakeexp-v4.35.0-rc2-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.35.0-rc2-cur.a1/step07-leanchecker-7627.export", "sha256": "8da9ff4cdbe355f393a32d8ff4d57d55a0181fb89192964060f59a6ceb96d949", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-rc2-cur · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lakeexp-v4.35.0-rc2-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: unknown (read from: not found)
- Comparator exit: pass 1 1; pass 2 None
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-rc2-cur · ctl-A7.nokey.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lakeexp-v4.35.0-rc2-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control whose config has no enable_nanoda key (expected: accepts; a Comparator that requires the key cannot read it, so the runner adds "enable_nanoda": false and records a runner deviation)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.35.0-rc2-cur.a1/step10-leanchecker-8110.export", "sha256": "79a3a446577cc69c2468b4106aa3f7af8c16caa5b50ccb8dac158164f4f64454", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-rc2-cur · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lakeexp-v4.35.0-rc2-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.35.0-rc2-cur.a1/step12-leanchecker-8429.export", "sha256": "8da9ff4cdbe355f393a32d8ff4d57d55a0181fb89192964060f59a6ceb96d949", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin, sha256 029631364274...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-rc2-cur · ctl-A9.toy-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lakeexp-v4.35.0-rc2-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control with enable_nanoda: true (expected: the pass-1 nanoda build accepts)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.35.0-rc2-cur.a1/step14-leanchecker-8777.export", "sha256": "79a3a446577cc69c2468b4106aa3f7af8c16caa5b50ccb8dac158164f4f64454", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin, sha256 029631364274...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.36.0-cur · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lakeexp-v4.36.0-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.36.0-cur.a1/step02-leanchecker-12482.export", "sha256": "670d7c8b14379c811ea97235900aff017c8f2db95cd16b608eee5b43f2b52a57", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.36.0-cur · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lakeexp-v4.36.0-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: unknown (read from: not found)
- Comparator exit: pass 1 1; pass 2 None
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.36.0-cur · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lakeexp-v4.36.0-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: unknown (read from: not found)
- Comparator exit: pass 1 1; pass 2 None
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.36.0-cur · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lakeexp-v4.36.0-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: unknown (read from: not found)
- Comparator exit: pass 1 1; pass 2 None
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.36.0-cur · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lakeexp-v4.36.0-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.36.0-cur.a1/step07-leanchecker-13107.export", "sha256": "15dc951e7b7fb3da936daaf01d00171de010405dd62bfd35627845902e565f3a", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.36.0-cur · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lakeexp-v4.36.0-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: unknown (read from: not found)
- Comparator exit: pass 1 1; pass 2 None
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.36.0-cur · ctl-A7.nokey.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lakeexp-v4.36.0-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control whose config has no enable_nanoda key (expected: accepts; a Comparator that requires the key cannot read it, so the runner adds "enable_nanoda": false and records a runner deviation)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.36.0-cur.a1/step10-leanchecker-13349.export", "sha256": "670d7c8b14379c811ea97235900aff017c8f2db95cd16b608eee5b43f2b52a57", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.36.0-cur · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lakeexp-v4.36.0-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.36.0-cur.a1/step12-nanoda_bin-13504.export", "sha256": "15dc951e7b7fb3da936daaf01d00171de010405dd62bfd35627845902e565f3a", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin, sha256 836a984eddb6...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.36.0-cur · ctl-A9.toy-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lakeexp-v4.36.0-cur.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control with enable_nanoda: true (expected: the pass-1 nanoda build accepts)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.36.0-cur.a1/step14-leanchecker-13689.export", "sha256": "670d7c8b14379c811ea97235900aff017c8f2db95cd16b608eee5b43f2b52a57", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: pass 2's config (the shipped config with the runner's nanoda change; permitted_axioms unchanged))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin, sha256 836a984eddb6...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### 07b7d4e8 · comparator.json

- repo: atodorov284/carlitz-independence; commit: 98695f3c21f88c106dc7fc9ddb0394b47ce4c701 (pinned in the claim)
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/07b7d4e8.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: ran (`lake exe cache get`, exit 0, 52.4 s)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/07b7d4e8.a1/step03-leanchecker-21421.export", "sha256": "cab6b2aac4fc8369ba33cc6854ea2988d952a88b89f094b03547413d648cbef5", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 none (stopped by the runner)
- pass 2 stopped by the runner: true (systemd: Finished with result: success; Main processes terminated with: code=killed/status=TERM)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: the runner ran no `lake build` before `lake comparator`
- deviation: pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record has exit_code null and stopped_by_runner true)
- deviation: pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record has exit_code null and stopped_by_runner true)

### 82f1e9a8 · comparator.json

- repo: lixiviant-ai/palomar-spatial-uniform-relaxation; commit: ea1a68548503c881d15778604a70408075cbcc3a (pinned in the claim)
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/82f1e9a8.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: ran (`lake exe cache get`, exit 0, 56.3 s)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/82f1e9a8.a1/step03-leanchecker-17429.export", "sha256": "58289412015cbb6b05892b3dc5260798522881ffdd215e6786d29a7614189ed7", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 none (stopped by the runner)
- pass 2 stopped by the runner: true (systemd: Finished with result: success; Main processes terminated with: code=killed/status=TERM)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: the runner ran no `lake build` before `lake comparator`
- deviation: pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record has exit_code null and stopped_by_runner true)
- deviation: pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record has exit_code null and stopped_by_runner true)

### 2f134447 · comparator.json

- repo: QuanyuTang/zalcman-large-n-formalization-Palomar-version; commit: b1eb404ef9a21dd27d12d5d32a84c26fd61e3600 (pinned in the claim)
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/2f134447.a1
- runner job.py sha256: 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d
- cache_get: ran (`lake exe cache get`, exit 0, 59.5 s)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/2f134447.a1/step03-leanchecker-9185.export", "sha256": "0e5fe8efda3c060f72163957bc5bbc6c4b7c0091349136e16dcc918fc6d7cdbc", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 none (stopped by the runner)
- pass 2 stopped by the runner: true (systemd: Finished with result: success; Main processes terminated with: code=killed/status=TERM)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 f00ef172a095...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: the runner ran no `lake build` before `lake comparator`
- deviation: pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record has exit_code null and stopped_by_runner true)
- deviation: pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record has exit_code null and stopped_by_runner true)
