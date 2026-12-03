# Papex checks batch1b: measurements (summary.md)

Fixed vocabulary only. No cell is cut: long cells hold their full text. The same rows, with every field, are in `summary.json`. Records: results/CLAIM.json; logs and hashes under ctl_copy/out/.

**Vocabulary.** build: built | build_failed | no_answer: killed for memory (<peak>) | not_run: runner error (<what>) | not_run. 'built (pass 2)' means pass 1 ended in a runner error and pass 2 built the project. Kernels: accepts | rejects (with the kernel's own message) | no_answer (reason after the colon) | not_run (reason after the colon). A crash, a time limit or a memory kill is never a rejection. 'accepts (Comparator's per-kernel line; the run was then stopped by the runner)' means Comparator printed the kernel's accept line and the runner then stopped that pass, so the pass has no Comparator exit code. 'accepts (nanoda exited 0, read from process accounting ...)' (batch 1b, standalone Comparator only) means the runner saw nanoda exit 0 while Comparator was still running and then stopped the run; that Comparator counts exit 0 as acceptance. Every nanoda cell names the build after ' | build: '; 'per the runner's setting' means the process was not seen in the step record (or only under a name that does not identify the build); job.py v2 records the binary's path and SHA-256. statement_match / axiom_check: pass | fail | not_reached | not_run | not shown in the log. 'pass' is inferred from Comparator's order of work: Comparator compares the statements, then checks the axioms, and only after both succeed does it start a kernel and print 'Running … kernel on solution' (source lines in runs/batch1/NOTES-v2.md). The statement is matched against the repository's own Challenge file; nothing here checks that the Challenge states the claimed theorem. Class B rows check no statement: they build the project and list `#print axioms` output only, and they trust the downloaded Mathlib .olean files when cache_get ran. stopped_by_runner: true only when the runner set its stop flag and the log's last systemd lines say the main process was killed (not an oom kill); a pass that ended on its own is false.

| claim | cls | repo | config | status | result_source | build | statement_match | axiom_check | lean | nanoda_pass1 | nanoda_7aa17cf6 | nanoda_direct | stopped_by_runner | comparator_exit | axioms | note |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 4c1fd0ee | A | yang-mills-group/OpenAI-YM-20261028 | comparator.json | done | pass 1 | built | pass | pass | accepts | not_run: the config as run has enable_nanoda: false (the runner's minimal key; the shipped config has no enable_nanoda key, see deviations) | no_answer: killed for memory (nanoda_bin-7aa1 peak RSS 94.9 GiB (99,497,120 kB), sampled every 2 s; whole unit 111.1G per systemd; box r7g.4xlarge, 128 GiB) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": "none (killed for memory)"} |  |  |
| eafe1f38 | A | AxiomMath/DedekindZetaZeroFree | comparator.json | done | pass 1 | built | pass | pass | no_answer: killed for memory (leanchecker peak RSS 107.1 GiB (112,259,104 kB), sampled every 2 s; whole unit 111.1G per systemd; box r7g.4xlarge, 128 GiB) | not_run: the shipped config does not enable nanoda | accepts (Comparator's per-kernel line; the run was then stopped by the runner) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | True | {"pass1": "none (killed for memory)", "pass2": "none (stopped by the runner)"} |  |  |
| 65b41c46 | A | Asad-Shahab/erdos-809-lean | comparator.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts (Comparator's per-kernel line; the run was then stopped by the runner) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | True | {"pass1": 0, "pass2": "none (stopped by the runner)"} |  |  |
| f4848367 | A | AxiomMath/BandMatrixQUE | comparator.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts (Comparator's per-kernel line; the run was then stopped by the runner) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | True | {"pass1": 0, "pass2": "none (stopped by the runner)"} |  |  |
| b9300e4d | A | g-pichler/bsc-averaging | Submission/MO285151/comparator.json | done | pass 1 | built | pass | pass | accepts | not_run: the config as run has enable_nanoda: false (the runner's minimal key; the shipped config has no enable_nanoda key, see deviations) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-vendor-pre-v4.36.0 | control |  | ctl-V0.vendor.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-vendor-nopre-v4.36.0 | control |  | ctl-V0.vendor.json | done | none (pass 1: runner error; pass 2: not run) | not_run: runner error (the runner ran no `lake build` before `lake comparator`; the sandbox then refused writes to a vendored dependency) | not_run: runner error | not_run: runner error | not_run: runner error (the runner ran no `lake build` before `lake comparator`; the sandbox then refused writes to a vendored dependency) | not_run: runner error (the runner ran no `lake build` before `lake comparator`; the sandbox then refused writes to a vendored dependency) | not_run: runner error (the runner ran no `lake build` before `lake comparator`; the sandbox then refused writes to a vendored dependency) \| build set by the runner: ammkrn/nanoda_lib 7aa17cf6 (it did not start) |  |  | {"pass1": 1, "pass2": null} |  | pass 1: 1 lines 'read-only file system (error code: 30)' on /home/jctlvendornoprexac5ae99172/repo/vendor/venddep/.lake; no Lean elaboration error in the log |
| ctl-lakeexp-v4.36.0 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lakeexp-v4.36.0 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_2' (5) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lakeexp-v4.36.0 | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | rejects: thread 'thread_0' (3) panicked at src/tc.rs:955:71: \| assertion failed: self.def_eq(u, v) \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin, sha256 836a984eddb6...) | rejects: thread 'thread_1' (4) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lakeexp-v4.35.0-rc2 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lakeexp-v4.35.0-rc2 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (3) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lakeexp-v4.35.0-rc2 | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | rejects: thread 'thread_1' (4) panicked at src/tc.rs:955:71: \| assertion failed: self.def_eq(u, v) \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin, sha256 029631364274...) | rejects: thread 'thread_2' (5) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.32.0-07bc4ea-e4e79 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.32.0-07bc4ea-e4e79 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.32.0-07bc4ea-e4e79 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.32.0-07bc4ea-e4e79 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.32.0-07bc4ea-e4e79 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (26030) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.32.0-07bc4ea-e4e79 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-cmp-v4.32.0-07bc4ea-e4e79 | control |  | ctl-A7.nokey.json | done | pass 1 | built | pass | pass | accepts | not_run: the config as run has enable_nanoda: false (the runner's minimal key; the shipped config has no enable_nanoda key, see deviations) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.32.0-07bc4ea-e4e79 | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | not_run: this Comparator stops at the first kernel that rejects (nanoda rejected) | rejects: thread 'thread_0' (26535) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) | same run as nanoda_pass1 (the shipped config already runs nanoda 7aa17cf6; no second run) |  |  | {"pass1": 1, "pass2": null} |  |  |
| ctl-cmp-v4.32.0-07bc4ea-e4e79 | control |  | ctl-A9.toy-nanoda.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) | same run as nanoda_pass1 (the shipped config already runs nanoda 7aa17cf6; no second run) |  |  | {"pass1": 0, "pass2": null} |  |  |
| ctl-cmp-v4.32.2-07bc4ea-e86e4 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.32.2-07bc4ea-e86e4 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.32.2-07bc4ea-e86e4 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.32.2-07bc4ea-e86e4 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.32.2-07bc4ea-e86e4 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (28320) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.32.2-07bc4ea-e86e4 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-cmp-v4.32.2-07bc4ea-e86e4 | control |  | ctl-A7.nokey.json | done | pass 1 | built | pass | pass | accepts | not_run: the config as run has enable_nanoda: false (the runner's minimal key; the shipped config has no enable_nanoda key, see deviations) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.32.2-07bc4ea-e86e4 | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | not_run: this Comparator stops at the first kernel that rejects (nanoda rejected) | rejects: thread 'thread_0' (28816) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) | same run as nanoda_pass1 (the shipped config already runs nanoda 7aa17cf6; no second run) |  |  | {"pass1": 1, "pass2": null} |  |  |
| ctl-cmp-v4.32.2-07bc4ea-e86e4 | control |  | ctl-A9.toy-nanoda.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) | same run as nanoda_pass1 (the shipped config already runs nanoda 7aa17cf6; no second run) |  |  | {"pass1": 0, "pass2": null} |  |  |
| ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (31069) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 | control |  | ctl-A7.nokey.json | done | pass 1 | built | pass | pass | accepts | not_run: the config as run has enable_nanoda: false (the runner's minimal key; the shipped config has no enable_nanoda key, see deviations) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | not_run: this Comparator stops at the first kernel that rejects (nanoda rejected) | rejects: thread 'main' (31581) panicked at src/tc.rs:926:71: \| assertion failed: self.def_eq(u, v) \| build: robsimmons/nanoda_lib 68d5ca9; matches the runner's setting: robsimmons/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...) | rejects: thread 'thread_0' (31688) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 | control |  | ctl-A9.toy-nanoda.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: robsimmons/nanoda_lib 68d5ca9; matches the runner's setting: robsimmons/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (33494) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 | control |  | ctl-A7.nokey.json | done | pass 1 | built | pass | pass | accepts | not_run: the config as run has enable_nanoda: false (the runner's minimal key; the shipped config has no enable_nanoda key, see deviations) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | not_run: this Comparator stops at the first kernel that rejects (nanoda rejected) | rejects: thread 'main' (34006) panicked at src/tc.rs:926:71: \| assertion failed: self.def_eq(u, v) \| build: robsimmons/nanoda_lib 68d5ca9; matches the runner's setting: robsimmons/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...) | rejects: thread 'thread_0' (34111) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 | control |  | ctl-A9.toy-nanoda.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: robsimmons/nanoda_lib 68d5ca9; matches the runner's setting: robsimmons/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (38453) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 | control |  | ctl-A7.nokey.json | done | pass 1 | built | pass | pass | accepts | not_run: the config as run has enable_nanoda: false (the runner's minimal key; the shipped config has no enable_nanoda key, see deviations) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | not_run: this Comparator stops at the first kernel that rejects (nanoda rejected) | rejects: thread 'main' (39998) panicked at src/tc.rs:926:71: \| assertion failed: self.def_eq(u, v) \| build: robsimmons/nanoda_lib 68d5ca9; matches the runner's setting: robsimmons/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...) | rejects: thread 'thread_0' (40301) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 | control |  | ctl-A9.toy-nanoda.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: robsimmons/nanoda_lib 68d5ca9; matches the runner's setting: robsimmons/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.33.1-5756749-e15f6-n68d5 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.33.1-5756749-e15f6-n68d5 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.33.1-5756749-e15f6-n68d5 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.33.1-5756749-e15f6-n68d5 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.33.1-5756749-e15f6-n68d5 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (38430) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.33.1-5756749-e15f6-n68d5 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-cmp-v4.33.1-5756749-e15f6-n68d5 | control |  | ctl-A7.nokey.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.33.1-5756749-e15f6-n68d5 | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | rejects (Comparator's per-kernel line 'Lean default kernel rejects the solution'; no kernel message: this Comparator reports only the first failing kernel's error, here nanoda's) | rejects: thread 'main' (39923) panicked at src/tc.rs:926:71: \| assertion failed: self.def_eq(u, v) \| build: robsimmons/nanoda_lib 68d5ca9; matches the runner's setting: robsimmons/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...) | rejects: thread 'thread_0' (40267) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.33.1-5756749-e15f6-n68d5 | control |  | ctl-A9.toy-nanoda.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: robsimmons/nanoda_lib 68d5ca9; matches the runner's setting: robsimmons/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.34.1-d03acab-e076e-n0da9 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.34.1-d03acab-e076e-n0da9 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.34.1-d03acab-e076e-n0da9 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.34.1-d03acab-e076e-n0da9 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.34.1-d03acab-e076e-n0da9 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (41222) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.34.1-d03acab-e076e-n0da9 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-cmp-v4.34.1-d03acab-e076e-n0da9 | control |  | ctl-A7.nokey.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.34.1-d03acab-e076e-n0da9 | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | rejects (Comparator's per-kernel line 'Lean default kernel rejects the solution'; no kernel message: this Comparator reports only the first failing kernel's error, here nanoda's) | rejects: thread 'thread_1' (41755) panicked at src/tc.rs:988:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 0da9f98; matches the runner's setting: ammkrn/nanoda_lib 0da9f98 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-0da9f98f, sha256 725dcbd5c010...) | rejects: thread 'thread_1' (41864) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.34.1-d03acab-e076e-n0da9 | control |  | ctl-A9.toy-nanoda.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: ammkrn/nanoda_lib 0da9f98; matches the runner's setting: ammkrn/nanoda_lib 0da9f98 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-0da9f98f, sha256 725dcbd5c010...) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lake-v4.35.0-rc2 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lake-v4.35.0-rc2 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | error: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-lake-v4.35.0-rc2 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-lake-v4.35.0-rc2 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'sorryAx' |
| ctl-lake-v4.35.0-rc2 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (3) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lake-v4.35.0-rc2 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-lake-v4.35.0-rc2 | control |  | ctl-A7.nokey.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lake-v4.35.0-rc2 | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | rejects: thread 'thread_1' (4) panicked at src/tc.rs:955:71: \| assertion failed: self.def_eq(u, v) \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin, sha256 029631364274...) | rejects: thread 'thread_2' (5) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lake-v4.35.0-rc2 | control |  | ctl-A9.toy-nanoda.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin, sha256 029631364274...) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-ax-v4.27.0 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: Lean.ofReduceBool, Lean.trustCompiler [Lean.ofReduceBool, Lean.trustCompiler] |  |
| ctl-ax-v4.30.0 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-ax-v4.31.0 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-ax-v4.32.1 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-ax-v4.33.0 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-ax-v4.33.0-rc1 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-ax-v4.33.1 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-ax-v4.34.0 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-ax-v4.34.0-rc2 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-ax-v4.35.0-rc2 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-ax-v4.36.0 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-ax-v4.37.0-rc1 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound]; NegCtl.ax_native (NegCtl.AxiomsNative): axioms outside propext / Quot.sound / Classical.choice: NegCtl.ax_native._native.native_decide.ax_1_1 [NegCtl.ax_native._native.native_decide.ax_1_1] |  |
| ctl-cmp-v4.28.0-7a0cae3-e0483 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.28.0-7a0cae3-e0483 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.28.0-7a0cae3-e0483 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.28.0-7a0cae3-e0483 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.28.0-7a0cae3-e0483 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (62526) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.28.0-7a0cae3-e0483 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'Lean.ofReduceBool' |
| ctl-cmp-v4.28.0-7a0cae3-e0483 | control |  | ctl-A7.nokey.json | done | pass 1 | built | pass | pass | accepts | not_run: the config as run has enable_nanoda: false (the runner's minimal key; the shipped config has no enable_nanoda key, see deviations) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.28.0-7a0cae3-e0483 | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | not_run: this Comparator stops at the first kernel that rejects (nanoda rejected) | rejects: thread 'thread_0' (62995) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) | same run as nanoda_pass1 (the shipped config already runs nanoda 7aa17cf6; no second run) |  |  | {"pass1": 1, "pass2": null} |  |  |
| ctl-cmp-v4.28.0-7a0cae3-e0483 | control |  | ctl-A9.toy-nanoda.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) | same run as nanoda_pass1 (the shipped config already runs nanoda 7aa17cf6; no second run) |  |  | {"pass1": 0, "pass2": null} |  |  |
| ctl-cmp-v4.33.0-3927ad3-e15f6 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.33.0-3927ad3-e15f6 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.33.0-3927ad3-e15f6 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.33.0-3927ad3-e15f6 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.33.0-3927ad3-e15f6 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (67020) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.33.0-3927ad3-e15f6 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-cmp-v4.33.0-3927ad3-e15f6 | control |  | ctl-A7.nokey.json | done | pass 1 | built | pass | pass | accepts | not_run: the config as run has enable_nanoda: false (the runner's minimal key; the shipped config has no enable_nanoda key, see deviations) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.33.0-3927ad3-e15f6 | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | rejects (Comparator's per-kernel line 'Lean default kernel rejects the solution'; no kernel message: this Comparator reports only the first failing kernel's error, here nanoda's) | rejects: thread 'thread_0' (68465) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) | same run as nanoda_pass1 (the shipped config already runs nanoda 7aa17cf6; no second run) |  |  | {"pass1": 1, "pass2": null} |  |  |
| ctl-cmp-v4.33.0-3927ad3-e15f6 | control |  | ctl-A9.toy-nanoda.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) | same run as nanoda_pass1 (the shipped config already runs nanoda 7aa17cf6; no second run) |  |  | {"pass1": 0, "pass2": null} |  |  |
| ctl-cmp-v4.33.1-3927ad3-e15f6 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.33.1-3927ad3-e15f6 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.33.1-3927ad3-e15f6 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.33.1-3927ad3-e15f6 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.33.1-3927ad3-e15f6 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (67089) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.33.1-3927ad3-e15f6 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-cmp-v4.33.1-3927ad3-e15f6 | control |  | ctl-A7.nokey.json | done | pass 1 | built | pass | pass | accepts | not_run: the config as run has enable_nanoda: false (the runner's minimal key; the shipped config has no enable_nanoda key, see deviations) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.33.1-3927ad3-e15f6 | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | rejects (Comparator's per-kernel line 'Lean default kernel rejects the solution'; no kernel message: this Comparator reports only the first failing kernel's error, here nanoda's) | rejects: thread 'thread_0' (68535) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) | same run as nanoda_pass1 (the shipped config already runs nanoda 7aa17cf6; no second run) |  |  | {"pass1": 1, "pass2": null} |  |  |
| ctl-cmp-v4.33.1-3927ad3-e15f6 | control |  | ctl-A9.toy-nanoda.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) | same run as nanoda_pass1 (the shipped config already runs nanoda 7aa17cf6; no second run) |  |  | {"pass1": 0, "pass2": null} |  |  |
| ctl-cmp-v4.34.0-rc2-19e111e-ecacf | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.34.0-rc2-19e111e-ecacf | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.34.0-rc2-19e111e-ecacf | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.34.0-rc2-19e111e-ecacf | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.34.0-rc2-19e111e-ecacf | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (68421) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.34.0-rc2-19e111e-ecacf | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-cmp-v4.34.0-rc2-19e111e-ecacf | control |  | ctl-A7.nokey.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.34.0-rc2-19e111e-ecacf | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | rejects (Comparator's per-kernel line 'Lean default kernel rejects the solution'; no kernel message: this Comparator reports only the first failing kernel's error, here nanoda's) | rejects: thread 'thread_0' (69192) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) | same run as nanoda_pass1 (the shipped config already runs nanoda 7aa17cf6; no second run) |  |  | {"pass1": 1, "pass2": null} |  |  |
| ctl-cmp-v4.34.0-rc2-19e111e-ecacf | control |  | ctl-A9.toy-nanoda.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) | same run as nanoda_pass1 (the shipped config already runs nanoda 7aa17cf6; no second run) |  |  | {"pass1": 0, "pass2": null} |  |  |
| ctl-lake-v4.35.0 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lake-v4.35.0 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | error: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-lake-v4.35.0 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-lake-v4.35.0 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'sorryAx' |
| ctl-lake-v4.35.0 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (3) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lake-v4.35.0 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-lake-v4.35.0 | control |  | ctl-A7.nokey.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lake-v4.35.0 | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | rejects: thread 'thread_0' (3) panicked at src/tc.rs:955:71: \| assertion failed: self.def_eq(u, v) \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin, sha256 c240b74c152a...) | rejects: thread 'thread_1' (4) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lake-v4.35.0 | control |  | ctl-A9.toy-nanoda.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin, sha256 c240b74c152a...) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lake-v4.35.0-rc3 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lake-v4.35.0-rc3 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | error: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-lake-v4.35.0-rc3 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-lake-v4.35.0-rc3 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'sorryAx' |
| ctl-lake-v4.35.0-rc3 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_3' (6) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lake-v4.35.0-rc3 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-lake-v4.35.0-rc3 | control |  | ctl-A7.nokey.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lake-v4.35.0-rc3 | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | rejects: thread 'thread_0' (3) panicked at src/tc.rs:955:71: \| assertion failed: self.def_eq(u, v) \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc3/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc3/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0-rc3/bin/nanoda_bin, sha256 029631364274...) | rejects: thread 'thread_3' (6) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lake-v4.35.0-rc3 | control |  | ctl-A9.toy-nanoda.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc3/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc3/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0-rc3/bin/nanoda_bin, sha256 029631364274...) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lake-v4.36.0 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lake-v4.36.0 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | error: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-lake-v4.36.0 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-lake-v4.36.0 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'sorryAx' |
| ctl-lake-v4.36.0 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_2' (5) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lake-v4.36.0 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-lake-v4.36.0 | control |  | ctl-A7.nokey.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lake-v4.36.0 | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | rejects: thread 'thread_0' (3) panicked at src/tc.rs:955:71: \| assertion failed: self.def_eq(u, v) \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin, sha256 836a984eddb6...) | rejects: thread 'thread_2' (5) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lake-v4.36.0 | control |  | ctl-A9.toy-nanoda.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin, sha256 836a984eddb6...) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lake-v4.36.0-rc2 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lake-v4.36.0-rc2 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | error: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-lake-v4.36.0-rc2 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-lake-v4.36.0-rc2 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'sorryAx' |
| ctl-lake-v4.36.0-rc2 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (3) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lake-v4.36.0-rc2 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-lake-v4.36.0-rc2 | control |  | ctl-A7.nokey.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lake-v4.36.0-rc2 | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | rejects: thread 'thread_1' (4) panicked at src/tc.rs:955:71: \| assertion failed: self.def_eq(u, v) \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0-rc2/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0-rc2/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.36.0-rc2/bin/nanoda_bin, sha256 a3a26cd8d1c6...) | rejects: thread 'thread_2' (5) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lake-v4.36.0-rc2 | control |  | ctl-A9.toy-nanoda.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0-rc2/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0-rc2/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.36.0-rc2/bin/nanoda_bin, sha256 a3a26cd8d1c6...) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |

## Row details

Per row: the commit and who chose it, the runner's job.py, the cache step, the extra permitted axioms of the config Comparator ran with, the class B theorems, the nanoda builds and the deviations.

### 4c1fd0ee · comparator.json

- repo: yang-mills-group/OpenAI-YM-20261028; commit: 3456e5e75cf8d4cd558955a5c7638fba2d68f464 (pinned in the claim)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/4c1fd0ee.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: ran (`lake exe cache get`, exit 0, 85.6 s)
- config key the runner added for pass 1: {"enable_nanoda": false}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 none (killed for memory)
- pass 2 stopped by the runner: false (systemd: Finished with result: oom-kill; Main processes terminated with: code=killed/status=TERM)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: the repository's own verification is VerifyJoint.lean / Verify.lean (its own Lean scripts that compare types, audit axioms and replay declarations); its 'COMPARATOR_PASS' lines (verification/build.log, verification/su2-check.log) come from verification/Comparator.lean, not from leanprover/comparator. Here leanprover/comparator runs on comparator.json with the runner defaults for v4.32.0 (comparator 07bc4ea4, lean4export 4e791520)
- deviation: VerifyJoint.lean, Usage.lean and CompactCheck.lean are not run
- deviation: the repository's instructions run `lake build` before Comparator; the runner did not (Comparator builds the modules it needs inside its own sandbox)
- deviation: pass 2 runs in pass 1's checkout (plan: pass2=same-checkout), so it reuses the modules pass 1 built instead of building them again in a fresh copy; the kernels still check the whole export
- deviation: runner deviation: the repository pins no Comparator, and the runner's pick (Comparator v4.32.0) cannot read the shipped config comparator.json without `enable_nanoda` ('uncaught exception: Comparator.Config.enable_nanoda: Bool expected'); the runner added `"enable_nanoda": false` (the minimal key, keeping the shipped behaviour) and ran pass 1 again

### eafe1f38 · comparator.json

- repo: AxiomMath/DedekindZetaZeroFree; commit: 15f9d0d31f2336fbc38f8c111e8d3b46e337bfe4 (pinned in the claim)
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/eafe1f38.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: ran (`lake exe cache get`, exit 0, 94.9 s)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/eafe1f38.a1/step04-leanchecker-85666.export", "sha256": "dec3331c683e84d69baf1308a1ed1e6aaec80bf456e3eb8b13ced04ddfa0900a", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 none (killed for memory); pass 2 none (stopped by the runner)
- pass 2 stopped by the runner: true (systemd: Finished with result: success; Main processes terminated with: code=killed/status=TERM)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record has exit_code null and stopped_by_runner true)

### 65b41c46 · comparator.json

- repo: Asad-Shahab/erdos-809-lean; commit: 78c7f1a3b0476312576f868a45f02997dd4182cf (pinned in the claim)
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/65b41c46.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: ran (`lake exe cache get`, exit 0, 62.6 s)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/65b41c46.a1/step04-leanchecker-38408.export", "sha256": "88820824bf28ff74cc104966c477312b214aa26d7863e201b67b36dd2b386565", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 none (stopped by the runner)
- pass 2 stopped by the runner: true (systemd: Finished with result: success; Main processes terminated with: code=killed/status=TERM)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: the repo's script always adds the bundled nanoda_bin and con-ron as external kernels (verify-comparator.sh:21-25); pass 1 here runs the shipped config (Lean kernel only), pass 2 adds nanoda 7aa17cf6 only, no con-ron
- deviation: the repo's Python certificate verifier (README.md:116-134) is not run
- deviation: pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record has exit_code null and stopped_by_runner true)

### f4848367 · comparator.json

- repo: AxiomMath/BandMatrixQUE; commit: ad59520033d1ed202d582b256232d5ead86fa735 (pinned in the claim)
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc3; result: ctl_copy/out/f4848367.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: ran (`lake exe cache get`, exit 0, 59.8 s)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/f4848367.a1/step04-leanchecker-112729.export", "sha256": "c3489541ab39d7270a9d9abc17b3b4d3e9043d5aa5c79d2dac5ecd2704f95eda", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 none (stopped by the runner)
- pass 2 stopped by the runner: true (systemd: Finished with result: success; Main processes terminated with: code=killed/status=TERM)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: toolchain >= v4.35.0-rc2, so the recipe is the toolchain's `lake comparator --config comparator.json` (bwrap), not the standalone comparator v4.35.0-rc3 + landrun the repo used; a standalone run at fd5d5bcf (= tag v4.35.0-rc3) with lean4export v4.35.0-rc3 (66f1fb4b) would match the repo exactly
- deviation: pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record has exit_code null and stopped_by_runner true)

### b9300e4d · Submission/MO285151/comparator.json

- repo: g-pichler/bsc-averaging; commit: 288a1d8787c68010534969b53dcf01ba223e085e (pinned in the claim)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.2; result: ctl_copy/out/b9300e4d.a2
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: ran (`lake exe cache get`, exit 0, 121.8 s)
- config key the runner added for pass 1: {"enable_nanoda": false}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: no Comparator command or pins in the repo: runner defaults for v4.32.2 (no comparator tag v4.32.2, so comparator v4.32.0 = 07bc4ea4; lean4export tag v4.32.2 = 86e4a339)
- deviation: the repository's instructions run `lake build` before Comparator; the runner did not (Comparator builds the modules it needs inside its own sandbox)
- deviation: runner deviation: the repository pins no Comparator, and the runner's pick (Comparator v4.32.0) cannot read the shipped config Submission/MO285151/comparator.json without `enable_nanoda` ('uncaught exception: Comparator.Config.enable_nanoda: Bool expected'); the runner added `"enable_nanoda": false` (the minimal key, keeping the shipped behaviour) and ran pass 1 again

### ctl-vendor-pre-v4.36.0 · ctl-V0.vendor.json

- repo: (none); commit: negative-control project /opt/chk1/controls-vendor (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-vendor-pre-v4.36.0.a2
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control in a project with a vendored path dependency (vendor/venddep). Expected with the README-order `lake build` before `lake comparator`: built and accepted. Expected without it: lake comparator's sandbox may write only the project's own .lake, so building the vendored package fails with 'read-only file system (error code: 30)' (a runner error, as in batch 1's eafe1f38)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-vendor-pre-v4.36.0.a2/step03-leanchecker-21236.export", "sha256": "e52ad4e58364e60af20fa34b022d7f7af37212a70065abf0653136c66109434a", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls-vendor/ctl-V0.vendor.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)

### ctl-vendor-nopre-v4.36.0 · ctl-V0.vendor.json

- repo: (none); commit: negative-control project /opt/chk1/controls-vendor (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-vendor-nopre-v4.36.0.a2
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control in a project with a vendored path dependency (vendor/venddep). Expected with the README-order `lake build` before `lake comparator`: built and accepted. Expected without it: lake comparator's sandbox may write only the project's own .lake, so building the vendored package fails with 'read-only file system (error code: 30)' (a runner error, as in batch 1's eafe1f38)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls-vendor/ctl-V0.vendor.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 None
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)

### ctl-lakeexp-v4.36.0 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lakeexp-v4.36.0.a2
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.36.0.a2/step02-leanchecker-22894.export", "sha256": "670d7c8b14379c811ea97235900aff017c8f2db95cd16b608eee5b43f2b52a57", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.36.0 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lakeexp-v4.36.0.a2
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.36.0.a2/step04-leanchecker-23093.export", "sha256": "15dc951e7b7fb3da936daaf01d00171de010405dd62bfd35627845902e565f3a", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.36.0 · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lakeexp-v4.36.0.a2
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.36.0.a2/step06-leanchecker-23286.export", "sha256": "15dc951e7b7fb3da936daaf01d00171de010405dd62bfd35627845902e565f3a", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A8.kernel-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin, sha256 836a984eddb6...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-rc2 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lakeexp-v4.35.0-rc2.a2
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.35.0-rc2.a2/step02-leanchecker-23918.export", "sha256": "79a3a446577cc69c2468b4106aa3f7af8c16caa5b50ccb8dac158164f4f64454", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-rc2 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lakeexp-v4.35.0-rc2.a2
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.35.0-rc2.a2/step04-leanchecker-24088.export", "sha256": "8da9ff4cdbe355f393a32d8ff4d57d55a0181fb89192964060f59a6ceb96d949", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lakeexp-v4.35.0-rc2 · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lakeexp-v4.35.0-rc2.a2
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- saved export checked before pass 2: {"path": "/srv/chk1/exports/ctl-lakeexp-v4.35.0-rc2.a2/step06-leanchecker-24263.export", "sha256": "8da9ff4cdbe355f393a32d8ff4d57d55a0181fb89192964060f59a6ceb96d949", "sha256_matches_capture": true, "readable_by_job_user": true}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A8.kernel-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin, sha256 029631364274...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.0-07bc4ea-e4e79 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-07bc4ea-e4e79.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.0-07bc4ea-e4e79 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-07bc4ea-e4e79.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.0-07bc4ea-e4e79 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-07bc4ea-e4e79.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.0-07bc4ea-e4e79 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-07bc4ea-e4e79.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.0-07bc4ea-e4e79 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-07bc4ea-e4e79.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.0-07bc4ea-e4e79 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-07bc4ea-e4e79.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.0-07bc4ea-e4e79 · ctl-A7.nokey.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-07bc4ea-e4e79.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control whose config has no enable_nanoda key (expected: accepts; a Comparator that requires the key cannot read it, so the runner adds "enable_nanoda": false and records a runner deviation)
- config key the runner added for pass 1: {"enable_nanoda": false}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A7.nokey.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)
- deviation: runner deviation: the repository pins no Comparator, and the runner's pick (Comparator 07bc4ea) cannot read the shipped config ctl-A7.nokey.json without `enable_nanoda` ('uncaught exception: Comparator.Config.enable_nanoda: Bool expected'); the runner added `"enable_nanoda": false` (the minimal key, keeping the shipped behaviour) and ran pass 1 again

### ctl-cmp-v4.32.0-07bc4ea-e4e79 · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-07bc4ea-e4e79.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A8.kernel-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 None
- nanoda_pass1_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.0-07bc4ea-e4e79 · ctl-A9.toy-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-07bc4ea-e4e79.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control with enable_nanoda: true (expected: the pass-1 nanoda build accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A9.toy-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 None
- nanoda_pass1_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.2-07bc4ea-e86e4 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.2; result: ctl_copy/out/ctl-cmp-v4.32.2-07bc4ea-e86e4.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.2-07bc4ea-e86e4 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.2; result: ctl_copy/out/ctl-cmp-v4.32.2-07bc4ea-e86e4.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.2-07bc4ea-e86e4 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.2; result: ctl_copy/out/ctl-cmp-v4.32.2-07bc4ea-e86e4.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.2-07bc4ea-e86e4 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.2; result: ctl_copy/out/ctl-cmp-v4.32.2-07bc4ea-e86e4.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.2-07bc4ea-e86e4 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.2; result: ctl_copy/out/ctl-cmp-v4.32.2-07bc4ea-e86e4.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.2-07bc4ea-e86e4 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.2; result: ctl_copy/out/ctl-cmp-v4.32.2-07bc4ea-e86e4.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.2-07bc4ea-e86e4 · ctl-A7.nokey.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.2; result: ctl_copy/out/ctl-cmp-v4.32.2-07bc4ea-e86e4.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control whose config has no enable_nanoda key (expected: accepts; a Comparator that requires the key cannot read it, so the runner adds "enable_nanoda": false and records a runner deviation)
- config key the runner added for pass 1: {"enable_nanoda": false}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A7.nokey.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)
- deviation: runner deviation: the repository pins no Comparator, and the runner's pick (Comparator 07bc4ea) cannot read the shipped config ctl-A7.nokey.json without `enable_nanoda` ('uncaught exception: Comparator.Config.enable_nanoda: Bool expected'); the runner added `"enable_nanoda": false` (the minimal key, keeping the shipped behaviour) and ran pass 1 again

### ctl-cmp-v4.32.2-07bc4ea-e86e4 · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.2; result: ctl_copy/out/ctl-cmp-v4.32.2-07bc4ea-e86e4.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A8.kernel-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 None
- nanoda_pass1_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.2-07bc4ea-e86e4 · ctl-A9.toy-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.2; result: ctl_copy/out/ctl-cmp-v4.32.2-07bc4ea-e86e4.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control with enable_nanoda: true (expected: the pass-1 nanoda build accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A9.toy-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 None
- nanoda_pass1_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-68a0641-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-68a0641-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-68a0641-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-68a0641-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-68a0641-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-68a0641-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 · ctl-A7.nokey.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-68a0641-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control whose config has no enable_nanoda key (expected: accepts; a Comparator that requires the key cannot read it, so the runner adds "enable_nanoda": false and records a runner deviation)
- config key the runner added for pass 1: {"enable_nanoda": false}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A7.nokey.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)
- deviation: runner deviation: the repository pins no Comparator, and the runner's pick (Comparator 68a0641) cannot read the shipped config ctl-A7.nokey.json without `enable_nanoda` ('uncaught exception: Comparator.Config.enable_nanoda: Bool expected'); the runner added `"enable_nanoda": false` (the minimal key, keeping the shipped behaviour) and ran pass 1 again

### ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-68a0641-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A8.kernel-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_pass1_build: robsimmons/nanoda_lib 68d5ca9; matches the runner's setting: robsimmons/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-68d5ca9d
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 · ctl-A9.toy-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-68a0641-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control with enable_nanoda: true (expected: the pass-1 nanoda build accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A9.toy-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: robsimmons/nanoda_lib 68d5ca9; matches the runner's setting: robsimmons/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-68d5ca9d
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: this Comparator runs `nanoda_bin` from PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 (the toolchain's bin/ holds none)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: this Comparator runs `nanoda_bin` from PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 (the toolchain's bin/ holds none)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: this Comparator runs `nanoda_bin` from PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 (the toolchain's bin/ holds none)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: this Comparator runs `nanoda_bin` from PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 (the toolchain's bin/ holds none)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: this Comparator runs `nanoda_bin` from PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 (the toolchain's bin/ holds none)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: this Comparator runs `nanoda_bin` from PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 (the toolchain's bin/ holds none)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 · ctl-A7.nokey.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control whose config has no enable_nanoda key (expected: accepts; a Comparator that requires the key cannot read it, so the runner adds "enable_nanoda": false and records a runner deviation)
- config key the runner added for pass 1: {"enable_nanoda": false}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A7.nokey.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: this Comparator runs `nanoda_bin` from PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 (the toolchain's bin/ holds none)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)
- deviation: runner deviation: the repository pins no Comparator, and the runner's pick (Comparator 71b52ec) cannot read the shipped config ctl-A7.nokey.json without `enable_nanoda` ('uncaught exception: Comparator.Config.enable_nanoda: Bool expected'); the runner added `"enable_nanoda": false` (the minimal key, keeping the shipped behaviour) and ran pass 1 again

### ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A8.kernel-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_pass1_build: robsimmons/nanoda_lib 68d5ca9; matches the runner's setting: robsimmons/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...); how the runner set it: this Comparator runs `nanoda_bin` from PATH; the runner's link tbin-p1/nanoda_bin -> /opt/chk1/bin/nanoda_bin-68d5ca9d (the toolchain's bin/ holds none)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: this Comparator runs `nanoda_bin` from PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 (the toolchain's bin/ holds none)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 · ctl-A9.toy-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control with enable_nanoda: true (expected: the pass-1 nanoda build accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A9.toy-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: robsimmons/nanoda_lib 68d5ca9; matches the runner's setting: robsimmons/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...); how the runner set it: this Comparator runs `nanoda_bin` from PATH; the runner's link tbin-p1/nanoda_bin -> /opt/chk1/bin/nanoda_bin-68d5ca9d (the toolchain's bin/ holds none)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: this Comparator runs `nanoda_bin` from PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 (the toolchain's bin/ holds none)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0-rc2; result: ctl_copy/out/ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0-rc2; result: ctl_copy/out/ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0-rc2; result: ctl_copy/out/ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0-rc2; result: ctl_copy/out/ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0-rc2; result: ctl_copy/out/ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0-rc2; result: ctl_copy/out/ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 · ctl-A7.nokey.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0-rc2; result: ctl_copy/out/ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control whose config has no enable_nanoda key (expected: accepts; a Comparator that requires the key cannot read it, so the runner adds "enable_nanoda": false and records a runner deviation)
- config key the runner added for pass 1: {"enable_nanoda": false}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A7.nokey.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)
- deviation: runner deviation: the repository pins no Comparator, and the runner's pick (Comparator 75c730e) cannot read the shipped config ctl-A7.nokey.json without `enable_nanoda` ('uncaught exception: Comparator.Config.enable_nanoda: Bool expected'); the runner added `"enable_nanoda": false` (the minimal key, keeping the shipped behaviour) and ran pass 1 again

### ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0-rc2; result: ctl_copy/out/ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A8.kernel-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_pass1_build: robsimmons/nanoda_lib 68d5ca9; matches the runner's setting: robsimmons/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-68d5ca9d
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 · ctl-A9.toy-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0-rc2; result: ctl_copy/out/ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control with enable_nanoda: true (expected: the pass-1 nanoda build accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A9.toy-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: robsimmons/nanoda_lib 68d5ca9; matches the runner's setting: robsimmons/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-68d5ca9d
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-5756749-e15f6-n68d5 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-5756749-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-5756749-e15f6-n68d5 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-5756749-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-5756749-e15f6-n68d5 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-5756749-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-5756749-e15f6-n68d5 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-5756749-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-5756749-e15f6-n68d5 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-5756749-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-5756749-e15f6-n68d5 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-5756749-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-5756749-e15f6-n68d5 · ctl-A7.nokey.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-5756749-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control whose config has no enable_nanoda key (expected: accepts; a Comparator that requires the key cannot read it, so the runner adds "enable_nanoda": false and records a runner deviation)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A7.nokey.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-5756749-e15f6-n68d5 · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-5756749-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A8.kernel-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_pass1_build: robsimmons/nanoda_lib 68d5ca9; matches the runner's setting: robsimmons/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-68d5ca9d
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-5756749-e15f6-n68d5 · ctl-A9.toy-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-5756749-e15f6-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control with enable_nanoda: true (expected: the pass-1 nanoda build accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A9.toy-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: robsimmons/nanoda_lib 68d5ca9; matches the runner's setting: robsimmons/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-68d5ca9d
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.1-d03acab-e076e-n0da9 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.1; result: ctl_copy/out/ctl-cmp-v4.34.1-d03acab-e076e-n0da9.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.1-d03acab-e076e-n0da9 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.1; result: ctl_copy/out/ctl-cmp-v4.34.1-d03acab-e076e-n0da9.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.1-d03acab-e076e-n0da9 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.1; result: ctl_copy/out/ctl-cmp-v4.34.1-d03acab-e076e-n0da9.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.1-d03acab-e076e-n0da9 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.1; result: ctl_copy/out/ctl-cmp-v4.34.1-d03acab-e076e-n0da9.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.1-d03acab-e076e-n0da9 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.1; result: ctl_copy/out/ctl-cmp-v4.34.1-d03acab-e076e-n0da9.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.1-d03acab-e076e-n0da9 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.1; result: ctl_copy/out/ctl-cmp-v4.34.1-d03acab-e076e-n0da9.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.1-d03acab-e076e-n0da9 · ctl-A7.nokey.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.1; result: ctl_copy/out/ctl-cmp-v4.34.1-d03acab-e076e-n0da9.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control whose config has no enable_nanoda key (expected: accepts; a Comparator that requires the key cannot read it, so the runner adds "enable_nanoda": false and records a runner deviation)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A7.nokey.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.1-d03acab-e076e-n0da9 · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.1; result: ctl_copy/out/ctl-cmp-v4.34.1-d03acab-e076e-n0da9.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A8.kernel-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_pass1_build: ammkrn/nanoda_lib 0da9f98; matches the runner's setting: ammkrn/nanoda_lib 0da9f98 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-0da9f98f, sha256 725dcbd5c010...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-0da9f98f
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.1-d03acab-e076e-n0da9 · ctl-A9.toy-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.1; result: ctl_copy/out/ctl-cmp-v4.34.1-d03acab-e076e-n0da9.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control with enable_nanoda: true (expected: the pass-1 nanoda build accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A9.toy-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: ammkrn/nanoda_lib 0da9f98; matches the runner's setting: ammkrn/nanoda_lib 0da9f98 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-0da9f98f, sha256 725dcbd5c010...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-0da9f98f
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc2 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lake-v4.35.0-rc2.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc2 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lake-v4.35.0-rc2.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc2 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lake-v4.35.0-rc2.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc2 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lake-v4.35.0-rc2.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc2 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lake-v4.35.0-rc2.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc2 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lake-v4.35.0-rc2.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc2 · ctl-A7.nokey.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lake-v4.35.0-rc2.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control whose config has no enable_nanoda key (expected: accepts; a Comparator that requires the key cannot read it, so the runner adds "enable_nanoda": false and records a runner deviation)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A7.nokey.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc2 · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lake-v4.35.0-rc2.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A8.kernel-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin, sha256 029631364274...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc2 · ctl-A9.toy-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lake-v4.35.0-rc2.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control with enable_nanoda: true (expected: the pass-1 nanoda build accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A9.toy-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0-rc2/bin/nanoda_bin, sha256 029631364274...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-ax-v4.27.0

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.27.0; result: ctl_copy/out/ctl-ax-v4.27.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: Lean.ofReduceBool, Lean.trustCompiler

### ctl-ax-v4.30.0

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.30.0; result: ctl_copy/out/ctl-ax-v4.30.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### ctl-ax-v4.31.0

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.31.0; result: ctl_copy/out/ctl-ax-v4.31.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### ctl-ax-v4.32.1

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.32.1; result: ctl_copy/out/ctl-ax-v4.32.1.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### ctl-ax-v4.33.0

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-ax-v4.33.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### ctl-ax-v4.33.0-rc1

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.33.0-rc1; result: ctl_copy/out/ctl-ax-v4.33.0-rc1.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### ctl-ax-v4.33.1

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-ax-v4.33.1.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### ctl-ax-v4.34.0

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.34.0; result: ctl_copy/out/ctl-ax-v4.34.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### ctl-ax-v4.34.0-rc2

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.34.0-rc2; result: ctl_copy/out/ctl-ax-v4.34.0-rc2.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### ctl-ax-v4.35.0-rc2

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-ax-v4.35.0-rc2.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### ctl-ax-v4.36.0

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-ax-v4.36.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### ctl-ax-v4.37.0-rc1

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.37.0-rc1; result: ctl_copy/out/ctl-ax-v4.37.0-rc1.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_native in NegCtl.AxiomsNative: axioms beyond the standard three: NegCtl.ax_native._native.native_decide.ax_1_1

### ctl-cmp-v4.28.0-7a0cae3-e0483 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.28.0; result: ctl_copy/out/ctl-cmp-v4.28.0-7a0cae3-e0483.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: this Comparator runs `nanoda_bin` from PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 (the toolchain's bin/ holds none)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.28.0-7a0cae3-e0483 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.28.0; result: ctl_copy/out/ctl-cmp-v4.28.0-7a0cae3-e0483.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: this Comparator runs `nanoda_bin` from PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 (the toolchain's bin/ holds none)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.28.0-7a0cae3-e0483 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.28.0; result: ctl_copy/out/ctl-cmp-v4.28.0-7a0cae3-e0483.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: this Comparator runs `nanoda_bin` from PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 (the toolchain's bin/ holds none)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.28.0-7a0cae3-e0483 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.28.0; result: ctl_copy/out/ctl-cmp-v4.28.0-7a0cae3-e0483.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: this Comparator runs `nanoda_bin` from PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 (the toolchain's bin/ holds none)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.28.0-7a0cae3-e0483 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.28.0; result: ctl_copy/out/ctl-cmp-v4.28.0-7a0cae3-e0483.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: this Comparator runs `nanoda_bin` from PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 (the toolchain's bin/ holds none)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.28.0-7a0cae3-e0483 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.28.0; result: ctl_copy/out/ctl-cmp-v4.28.0-7a0cae3-e0483.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: this Comparator runs `nanoda_bin` from PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 (the toolchain's bin/ holds none)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.28.0-7a0cae3-e0483 · ctl-A7.nokey.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.28.0; result: ctl_copy/out/ctl-cmp-v4.28.0-7a0cae3-e0483.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control whose config has no enable_nanoda key (expected: accepts; a Comparator that requires the key cannot read it, so the runner adds "enable_nanoda": false and records a runner deviation)
- config key the runner added for pass 1: {"enable_nanoda": false}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A7.nokey.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: this Comparator runs `nanoda_bin` from PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 (the toolchain's bin/ holds none)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)
- deviation: runner deviation: the repository pins no Comparator, and the runner's pick (Comparator 7a0cae3) cannot read the shipped config ctl-A7.nokey.json without `enable_nanoda` ('uncaught exception: Comparator.Config.enable_nanoda: Bool expected'); the runner added `"enable_nanoda": false` (the minimal key, keeping the shipped behaviour) and ran pass 1 again

### ctl-cmp-v4.28.0-7a0cae3-e0483 · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.28.0; result: ctl_copy/out/ctl-cmp-v4.28.0-7a0cae3-e0483.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A8.kernel-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 None
- nanoda_pass1_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: this Comparator runs `nanoda_bin` from PATH; the runner's link tbin-p1/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 (the toolchain's bin/ holds none)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.28.0-7a0cae3-e0483 · ctl-A9.toy-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.28.0; result: ctl_copy/out/ctl-cmp-v4.28.0-7a0cae3-e0483.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control with enable_nanoda: true (expected: the pass-1 nanoda build accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A9.toy-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 None
- nanoda_pass1_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: this Comparator runs `nanoda_bin` from PATH; the runner's link tbin-p1/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 (the toolchain's bin/ holds none)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-3927ad3-e15f6 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-3927ad3-e15f6.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-3927ad3-e15f6 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-3927ad3-e15f6.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-3927ad3-e15f6 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-3927ad3-e15f6.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-3927ad3-e15f6 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-3927ad3-e15f6.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-3927ad3-e15f6 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-3927ad3-e15f6.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-3927ad3-e15f6 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-3927ad3-e15f6.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-3927ad3-e15f6 · ctl-A7.nokey.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-3927ad3-e15f6.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control whose config has no enable_nanoda key (expected: accepts; a Comparator that requires the key cannot read it, so the runner adds "enable_nanoda": false and records a runner deviation)
- config key the runner added for pass 1: {"enable_nanoda": false}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A7.nokey.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)
- deviation: runner deviation: the repository pins no Comparator, and the runner's pick (Comparator 3927ad3) cannot read the shipped config ctl-A7.nokey.json without `enable_nanoda` ('uncaught exception: Comparator.Config.enable_nanoda: Bool expected'); the runner added `"enable_nanoda": false` (the minimal key, keeping the shipped behaviour) and ran pass 1 again

### ctl-cmp-v4.33.0-3927ad3-e15f6 · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-3927ad3-e15f6.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A8.kernel-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 None
- nanoda_pass1_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-3927ad3-e15f6 · ctl-A9.toy-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-3927ad3-e15f6.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control with enable_nanoda: true (expected: the pass-1 nanoda build accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A9.toy-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 None
- nanoda_pass1_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-3927ad3-e15f6 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-3927ad3-e15f6.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-3927ad3-e15f6 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-3927ad3-e15f6.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-3927ad3-e15f6 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-3927ad3-e15f6.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-3927ad3-e15f6 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-3927ad3-e15f6.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-3927ad3-e15f6 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-3927ad3-e15f6.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-3927ad3-e15f6 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-3927ad3-e15f6.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-3927ad3-e15f6 · ctl-A7.nokey.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-3927ad3-e15f6.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control whose config has no enable_nanoda key (expected: accepts; a Comparator that requires the key cannot read it, so the runner adds "enable_nanoda": false and records a runner deviation)
- config key the runner added for pass 1: {"enable_nanoda": false}
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A7.nokey.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)
- deviation: runner deviation: the repository pins no Comparator, and the runner's pick (Comparator 3927ad3) cannot read the shipped config ctl-A7.nokey.json without `enable_nanoda` ('uncaught exception: Comparator.Config.enable_nanoda: Bool expected'); the runner added `"enable_nanoda": false` (the minimal key, keeping the shipped behaviour) and ran pass 1 again

### ctl-cmp-v4.33.1-3927ad3-e15f6 · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-3927ad3-e15f6.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A8.kernel-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 None
- nanoda_pass1_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-3927ad3-e15f6 · ctl-A9.toy-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-3927ad3-e15f6.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control with enable_nanoda: true (expected: the pass-1 nanoda build accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A9.toy-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 None
- nanoda_pass1_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.0-rc2-19e111e-ecacf · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.0-rc2; result: ctl_copy/out/ctl-cmp-v4.34.0-rc2-19e111e-ecacf.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.0-rc2-19e111e-ecacf · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.0-rc2; result: ctl_copy/out/ctl-cmp-v4.34.0-rc2-19e111e-ecacf.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.0-rc2-19e111e-ecacf · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.0-rc2; result: ctl_copy/out/ctl-cmp-v4.34.0-rc2-19e111e-ecacf.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.0-rc2-19e111e-ecacf · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.0-rc2; result: ctl_copy/out/ctl-cmp-v4.34.0-rc2-19e111e-ecacf.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.0-rc2-19e111e-ecacf · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.0-rc2; result: ctl_copy/out/ctl-cmp-v4.34.0-rc2-19e111e-ecacf.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.0-rc2-19e111e-ecacf · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.0-rc2; result: ctl_copy/out/ctl-cmp-v4.34.0-rc2-19e111e-ecacf.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.0-rc2-19e111e-ecacf · ctl-A7.nokey.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.0-rc2; result: ctl_copy/out/ctl-cmp-v4.34.0-rc2-19e111e-ecacf.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control whose config has no enable_nanoda key (expected: accepts; a Comparator that requires the key cannot read it, so the runner adds "enable_nanoda": false and records a runner deviation)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A7.nokey.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.0-rc2-19e111e-ecacf · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.0-rc2; result: ctl_copy/out/ctl-cmp-v4.34.0-rc2-19e111e-ecacf.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A8.kernel-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 None
- nanoda_pass1_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.0-rc2-19e111e-ecacf · ctl-A9.toy-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.0-rc2; result: ctl_copy/out/ctl-cmp-v4.34.0-rc2-19e111e-ecacf.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control with enable_nanoda: true (expected: the pass-1 nanoda build accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A9.toy-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 None
- nanoda_pass1_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lake-v4.35.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lake-v4.35.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lake-v4.35.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lake-v4.35.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lake-v4.35.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lake-v4.35.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0 · ctl-A7.nokey.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lake-v4.35.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control whose config has no enable_nanoda key (expected: accepts; a Comparator that requires the key cannot read it, so the runner adds "enable_nanoda": false and records a runner deviation)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A7.nokey.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0 · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lake-v4.35.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A8.kernel-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin, sha256 c240b74c152a...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0 · ctl-A9.toy-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lake-v4.35.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control with enable_nanoda: true (expected: the pass-1 nanoda build accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A9.toy-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0/bin/nanoda_bin, sha256 c240b74c152a...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc3 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc3; result: ctl_copy/out/ctl-lake-v4.35.0-rc3.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc3 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc3; result: ctl_copy/out/ctl-lake-v4.35.0-rc3.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc3 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc3; result: ctl_copy/out/ctl-lake-v4.35.0-rc3.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc3 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc3; result: ctl_copy/out/ctl-lake-v4.35.0-rc3.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc3 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc3; result: ctl_copy/out/ctl-lake-v4.35.0-rc3.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc3 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc3; result: ctl_copy/out/ctl-lake-v4.35.0-rc3.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc3 · ctl-A7.nokey.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc3; result: ctl_copy/out/ctl-lake-v4.35.0-rc3.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control whose config has no enable_nanoda key (expected: accepts; a Comparator that requires the key cannot read it, so the runner adds "enable_nanoda": false and records a runner deviation)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A7.nokey.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc3 · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc3; result: ctl_copy/out/ctl-lake-v4.35.0-rc3.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A8.kernel-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc3/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc3/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0-rc3/bin/nanoda_bin, sha256 029631364274...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc3 · ctl-A9.toy-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc3; result: ctl_copy/out/ctl-lake-v4.35.0-rc3.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control with enable_nanoda: true (expected: the pass-1 nanoda build accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A9.toy-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc3/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.35.0-rc3/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.35.0-rc3/bin/nanoda_bin, sha256 029631364274...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lake-v4.36.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lake-v4.36.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lake-v4.36.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lake-v4.36.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lake-v4.36.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lake-v4.36.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0 · ctl-A7.nokey.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lake-v4.36.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control whose config has no enable_nanoda key (expected: accepts; a Comparator that requires the key cannot read it, so the runner adds "enable_nanoda": false and records a runner deviation)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A7.nokey.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0 · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lake-v4.36.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A8.kernel-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin, sha256 836a984eddb6...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0 · ctl-A9.toy-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lake-v4.36.0.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control with enable_nanoda: true (expected: the pass-1 nanoda build accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A9.toy-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin, sha256 836a984eddb6...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0-rc2 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0-rc2; result: ctl_copy/out/ctl-lake-v4.36.0-rc2.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0-rc2 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0-rc2; result: ctl_copy/out/ctl-lake-v4.36.0-rc2.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0-rc2 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0-rc2; result: ctl_copy/out/ctl-lake-v4.36.0-rc2.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0-rc2 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0-rc2; result: ctl_copy/out/ctl-lake-v4.36.0-rc2.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0-rc2 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0-rc2; result: ctl_copy/out/ctl-lake-v4.36.0-rc2.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0-rc2 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0-rc2; result: ctl_copy/out/ctl-lake-v4.36.0-rc2.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0-rc2 · ctl-A7.nokey.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0-rc2; result: ctl_copy/out/ctl-lake-v4.36.0-rc2.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control whose config has no enable_nanoda key (expected: accepts; a Comparator that requires the key cannot read it, so the runner adds "enable_nanoda": false and records a runner deviation)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A7.nokey.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0-rc2 · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0-rc2; result: ctl_copy/out/ctl-lake-v4.36.0-rc2.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A8.kernel-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0-rc2/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0-rc2/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.36.0-rc2/bin/nanoda_bin, sha256 a3a26cd8d1c6...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0-rc2 · ctl-A9.toy-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0-rc2; result: ctl_copy/out/ctl-lake-v4.36.0-rc2.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control with enable_nanoda: true (expected: the pass-1 nanoda build accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A9.toy-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0-rc2/bin/nanoda_bin); matches the runner's setting: nanoda bundled with the toolchain (/opt/elan/toolchains/leanprover--lean4---v4.36.0-rc2/bin/nanoda_bin) (exec log: 1 exec(s) of /opt/elan/toolchains/leanprover--lean4---v4.36.0-rc2/bin/nanoda_bin, sha256 a3a26cd8d1c6...); how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

