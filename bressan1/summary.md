# Papex checks bressan1: measurements (summary.md)

Fixed vocabulary only. No cell is cut: long cells hold their full text. The same rows, with every field, are in `summary.json`. Records: results/CLAIM.json; logs and hashes under ctl_copy/out/.

**Vocabulary.** build: built | build_failed | no_answer: killed for memory (<peak>) | not_run: runner error (<what>) | not_run. 'built (pass 2)' means pass 1 ended in a runner error and pass 2 built the project. Kernels: accepts | rejects (with the kernel's own message) | no_answer (reason after the colon) | not_run (reason after the colon). A crash, a time limit or a memory kill is never a rejection. 'accepts (Comparator's per-kernel line; the run was then stopped by the runner)' means Comparator printed the kernel's accept line and the runner then stopped that pass, so the pass has no Comparator exit code. 'accepts (nanoda exited 0, read from process accounting ...)' (batch 1b, standalone Comparator only) means the runner saw nanoda exit 0 while Comparator was still running and then stopped the run; that Comparator counts exit 0 as acceptance. Every nanoda cell names the build after ' | build: '; 'per the runner's setting' means the process was not seen in the step record (or only under a name that does not identify the build); job.py v2 records the binary's path and SHA-256. statement_match / axiom_check: pass | fail | not_reached | not_run | not shown in the log. 'pass' is inferred from Comparator's order of work: Comparator compares the statements, then checks the axioms, and only after both succeed does it start a kernel and print 'Running … kernel on solution' (source lines in runs/batch1/NOTES-v2.md). The statement is matched against the repository's own Challenge file; nothing here checks that the Challenge states the claimed theorem. Class B rows check no statement: they build the project and list `#print axioms` output only, and they trust the downloaded Mathlib .olean files when cache_get ran. stopped_by_runner: true only when the runner set its stop flag and the log's last systemd lines say the main process was killed (not an oom kill); a pass that ended on its own is false.

| claim | cls | repo | config | status | result_source | build | statement_match | axiom_check | lean | nanoda_pass1 | nanoda_7aa17cf6 | nanoda_direct | stopped_by_runner | comparator_exit | axioms | note |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ctl-cmp-v4.32.0-5756749-e4e79-n68d5 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.32.0-5756749-e4e79-n68d5 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.32.0-5756749-e4e79-n68d5 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.32.0-5756749-e4e79-n68d5 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.32.0-5756749-e4e79-n68d5 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (7848) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.32.0-5756749-e4e79-n68d5 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-cmp-v4.32.0-5756749-e4e79-n68d5 | control |  | ctl-A7.nokey.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.32.0-5756749-e4e79-n68d5 | control |  | ctl-A8.kernel-nanoda.json | done | pass 1 | built | pass | pass | rejects (Comparator's per-kernel line 'Lean default kernel rejects the solution'; no kernel message: this Comparator reports only the first failing kernel's error, here nanoda's) | rejects: thread 'main' (8356) panicked at src/tc.rs:926:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 68d5ca9; matches the runner's setting: ammkrn/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...) | rejects: thread 'thread_0' (8464) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.32.0-5756749-e4e79-n68d5 | control |  | ctl-A9.toy-nanoda.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: ammkrn/nanoda_lib 68d5ca9; matches the runner's setting: ammkrn/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| bressan01 | A | nitromannitol/Bressan-Mixing | comparator.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: ammkrn/nanoda_lib 68d5ca9; matches the runner's setting: ammkrn/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| bressan01 | A | nitromannitol/Bressan-Mixing | comparator-superexponential.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: ammkrn/nanoda_lib 68d5ca9; matches the runner's setting: ammkrn/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |
| bressan01 | A | nitromannitol/Bressan-Mixing | comparator-double-log.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: ammkrn/nanoda_lib 68d5ca9; matches the runner's setting: ammkrn/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...) |  | False | {"pass1": 0, "pass2": 0} |  |  |

## Row details

Per row: the commit and who chose it, the runner's job.py, the cache step, the extra permitted axioms of the config Comparator ran with, the class B theorems, the nanoda builds and the deviations.

### ctl-cmp-v4.32.0-5756749-e4e79-n68d5 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-5756749-e4e79-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.0-5756749-e4e79-n68d5 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-5756749-e4e79-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.0-5756749-e4e79-n68d5 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-5756749-e4e79-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.0-5756749-e4e79-n68d5 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-5756749-e4e79-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.0-5756749-e4e79-n68d5 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-5756749-e4e79-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.0-5756749-e4e79-n68d5 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-5756749-e4e79-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll; process accounting lists none (nanoda did not run); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.0-5756749-e4e79-n68d5 · ctl-A7.nokey.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-5756749-e4e79-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control whose config has no enable_nanoda key (expected: accepts; a Comparator that requires the key cannot read it, so the runner adds "enable_nanoda": false and records a runner deviation)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A7.nokey.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.0-5756749-e4e79-n68d5 · ctl-A8.kernel-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-5756749-e4e79-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: the A5 kernel-bad solution with enable_nanoda: true (expected: the pass-1 nanoda build rejects it; the Lean kernel rejects it where it runs)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A8.kernel-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_pass1_build: ammkrn/nanoda_lib 68d5ca9; matches the runner's setting: ammkrn/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-68d5ca9d
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.0-5756749-e4e79-n68d5 · ctl-A9.toy-nanoda.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-5756749-e4e79-n68d5.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control with enable_nanoda: true (expected: the pass-1 nanoda build accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A9.toy-nanoda.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: ammkrn/nanoda_lib 68d5ca9; matches the runner's setting: ammkrn/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-68d5ca9d
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### bressan01 · comparator.json

- repo: nitromannitol/Bressan-Mixing; commit: 71096431d7207b7f39696080fdd9e3c958cf574c (chosen by the runner: the claim pins none; HEAD of main on 2026-12-03 (2026-12-03T00:45:53Z). lean/ last changed in 9919fa00976f09e6d2fa82363422e98240334250; 9919fa00..71096431 changes only README.md, paper/AGENT-GUIDE.md and paper/README.md (GitHub compare))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/bressan01.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: ran (`lake exe cache get`, exit 0, 114.5 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: ammkrn/nanoda_lib 68d5ca9; matches the runner's setting: ammkrn/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-68d5ca9d
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: pass 1 runs the shipped configs, which enable nanoda: the repository's pinned nanoda ammkrn/nanoda_lib 68d5ca9d (built by the runner with `cargo build --release --locked`; comparator.yml runs `cargo build --release`, same commit and Cargo.lock). Pass 2 is the runner's own extra pass with ammkrn/nanoda_lib 7aa17cf6 in a fresh copy of the checkout; the repository does not run it
- deviation: landrun 811cfff5 is built with `go install github.com/zouuup/landrun/cmd/landrun@811cfff...` (Go 1.24.4, CGO_ENABLED=0); comparator.yml builds it with `go build ./cmd/landrun` (Go 1.24) from a clone of github.com/Zouuup/landrun at the same commit
- deviation: lean4export: comparator.yml clones tag v4.32.0 (a lightweight tag on commit 4e7915201d3f9f04470d9eae002fa695f7cdc589) and runs `lake build` with lean4export's own lean-toolchain (leanprover/lean4:v4.32.0); the runner checks out that commit and runs `lake +leanprover/lean4:v4.32.0 build lean4export`, the same toolchain
- deviation: Comparator runs under systemd-run with RestrictAddressFamilies=~AF_UNIX (the Comparator README's recommendation, cited in lean/README.md:382); comparator.yml runs it without systemd-run (lean/README.md:386)
- deviation: the Lean build workflow (.github/workflows/lean.yml: lake build of the default targets, its sorry/admit/axiom grep, lean/scripts/Axioms.lean and lean/scripts/AxiomsSuperexponential.lean) is not run; Comparator's own axiom check (permitted_axioms propext, Quot.sound, Classical.choice) is the only axiom check here
- deviation: machine: AWS r7g.2xlarge (Graviton3, arm64, 8 vCPU, 64 GiB, Ubuntu 24.04); comparator.yml runs on a GitHub-hosted ubuntu-latest x86-64 runner
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### bressan01 · comparator-superexponential.json

- repo: nitromannitol/Bressan-Mixing; commit: 71096431d7207b7f39696080fdd9e3c958cf574c (chosen by the runner: the claim pins none; HEAD of main on 2026-12-03 (2026-12-03T00:45:53Z). lean/ last changed in 9919fa00976f09e6d2fa82363422e98240334250; 9919fa00..71096431 changes only README.md, paper/AGENT-GUIDE.md and paper/README.md (GitHub compare))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/bressan01.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: ran (`lake exe cache get`, exit 0, 114.5 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: ammkrn/nanoda_lib 68d5ca9; matches the runner's setting: ammkrn/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-68d5ca9d
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: pass 1 runs the shipped configs, which enable nanoda: the repository's pinned nanoda ammkrn/nanoda_lib 68d5ca9d (built by the runner with `cargo build --release --locked`; comparator.yml runs `cargo build --release`, same commit and Cargo.lock). Pass 2 is the runner's own extra pass with ammkrn/nanoda_lib 7aa17cf6 in a fresh copy of the checkout; the repository does not run it
- deviation: landrun 811cfff5 is built with `go install github.com/zouuup/landrun/cmd/landrun@811cfff...` (Go 1.24.4, CGO_ENABLED=0); comparator.yml builds it with `go build ./cmd/landrun` (Go 1.24) from a clone of github.com/Zouuup/landrun at the same commit
- deviation: lean4export: comparator.yml clones tag v4.32.0 (a lightweight tag on commit 4e7915201d3f9f04470d9eae002fa695f7cdc589) and runs `lake build` with lean4export's own lean-toolchain (leanprover/lean4:v4.32.0); the runner checks out that commit and runs `lake +leanprover/lean4:v4.32.0 build lean4export`, the same toolchain
- deviation: Comparator runs under systemd-run with RestrictAddressFamilies=~AF_UNIX (the Comparator README's recommendation, cited in lean/README.md:382); comparator.yml runs it without systemd-run (lean/README.md:386)
- deviation: the Lean build workflow (.github/workflows/lean.yml: lake build of the default targets, its sorry/admit/axiom grep, lean/scripts/Axioms.lean and lean/scripts/AxiomsSuperexponential.lean) is not run; Comparator's own axiom check (permitted_axioms propext, Quot.sound, Classical.choice) is the only axiom check here
- deviation: machine: AWS r7g.2xlarge (Graviton3, arm64, 8 vCPU, 64 GiB, Ubuntu 24.04); comparator.yml runs on a GitHub-hosted ubuntu-latest x86-64 runner
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### bressan01 · comparator-double-log.json

- repo: nitromannitol/Bressan-Mixing; commit: 71096431d7207b7f39696080fdd9e3c958cf574c (chosen by the runner: the claim pins none; HEAD of main on 2026-12-03 (2026-12-03T00:45:53Z). lean/ last changed in 9919fa00976f09e6d2fa82363422e98240334250; 9919fa00..71096431 changes only README.md, paper/AGENT-GUIDE.md and paper/README.md (GitHub compare))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/bressan01.a1
- runner job.py sha256: 97116a4ff76ff84f10364b41e12967142dbc69a55bdbf5bcd722dcda48bdc62a
- cache_get: ran (`lake exe cache get`, exit 0, 114.5 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: ammkrn/nanoda_lib 68d5ca9; matches the runner's setting: ammkrn/nanoda_lib 68d5ca9 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-68d5ca9d, sha256 d32c9cfa7c6d...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-68d5ca9d
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; matches the runner's setting: ammkrn/nanoda_lib 7aa17cf6 (exec log: 1 exec(s) of /opt/chk1/bin/nanoda_bin-7aa17cf6, sha256 65a3d1e117dc...); how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: pass 1 runs the shipped configs, which enable nanoda: the repository's pinned nanoda ammkrn/nanoda_lib 68d5ca9d (built by the runner with `cargo build --release --locked`; comparator.yml runs `cargo build --release`, same commit and Cargo.lock). Pass 2 is the runner's own extra pass with ammkrn/nanoda_lib 7aa17cf6 in a fresh copy of the checkout; the repository does not run it
- deviation: landrun 811cfff5 is built with `go install github.com/zouuup/landrun/cmd/landrun@811cfff...` (Go 1.24.4, CGO_ENABLED=0); comparator.yml builds it with `go build ./cmd/landrun` (Go 1.24) from a clone of github.com/Zouuup/landrun at the same commit
- deviation: lean4export: comparator.yml clones tag v4.32.0 (a lightweight tag on commit 4e7915201d3f9f04470d9eae002fa695f7cdc589) and runs `lake build` with lean4export's own lean-toolchain (leanprover/lean4:v4.32.0); the runner checks out that commit and runs `lake +leanprover/lean4:v4.32.0 build lean4export`, the same toolchain
- deviation: Comparator runs under systemd-run with RestrictAddressFamilies=~AF_UNIX (the Comparator README's recommendation, cited in lean/README.md:382); comparator.yml runs it without systemd-run (lean/README.md:386)
- deviation: the Lean build workflow (.github/workflows/lean.yml: lake build of the default targets, its sorry/admit/axiom grep, lean/scripts/Axioms.lean and lean/scripts/AxiomsSuperexponential.lean) is not run; Comparator's own axiom check (permitted_axioms propext, Quot.sound, Classical.choice) is the only axiom check here
- deviation: machine: AWS r7g.2xlarge (Graviton3, arm64, 8 vCPU, 64 GiB, Ubuntu 24.04); comparator.yml runs on a GitHub-hosted ubuntu-latest x86-64 runner
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

