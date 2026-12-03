# Papex checks batch1: measurements (summary-v2.md)

Fixed vocabulary only. No cell is cut: long cells hold their full text. The same rows, with every field, are in `summary-v2.json`. Records: results/CLAIM.json; logs and hashes under ctl_copy/out/.

**Vocabulary.** build: built | build_failed | no_answer: killed for memory (<peak>) | not_run: runner error (<what>) | not_run. 'built (pass 2)' means pass 1 ended in a runner error and pass 2 built the project. Kernels: accepts | rejects (with the kernel's own message) | no_answer (reason after the colon) | not_run (reason after the colon). A crash, a time limit or a memory kill is never a rejection. 'accepts (Comparator's per-kernel line; the run was then stopped by the runner)' means Comparator printed the kernel's accept line and the runner then stopped that pass, so the pass has no Comparator exit code. 'accepts (nanoda exited 0, read from process accounting ...)' (batch 1b, standalone Comparator only) means the runner saw nanoda exit 0 while Comparator was still running and then stopped the run; that Comparator counts exit 0 as acceptance. Every nanoda cell names the build after ' | build: '; 'per the runner's setting' means the process was not seen in the step record (or only under a name that does not identify the build); job.py v2 records the binary's path and SHA-256. statement_match / axiom_check: pass | fail | not_reached | not_run | not shown in the log. 'pass' is inferred from Comparator's order of work: Comparator compares the statements, then checks the axioms, and only after both succeed does it start a kernel and print 'Running … kernel on solution' (source lines in runs/batch1/NOTES-v2.md). The statement is matched against the repository's own Challenge file; nothing here checks that the Challenge states the claimed theorem. Class B rows check no statement: they build the project and list `#print axioms` output only, and they trust the downloaded Mathlib .olean files when cache_get ran. stopped_by_runner: true only when the runner set its stop flag and the log's last systemd lines say the main process was killed (not an oom kill); a pass that ended on its own is false.

| claim | cls | repo | config | status | result_source | build | statement_match | axiom_check | lean | nanoda_pass1 | nanoda_7aa17cf6 | nanoda_direct | stopped_by_runner | comparator_exit | axioms | note |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ctl-ax-v4.27.0 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| ctl-ax-v4.30.0 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| ctl-ax-v4.31.0 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| ctl-ax-v4.32.1 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| ctl-ax-v4.33.0 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| ctl-ax-v4.33.0-rc1 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| ctl-ax-v4.33.1 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| ctl-ax-v4.34.0 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| ctl-ax-v4.34.0-rc2 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| ctl-ax-v4.35.0-rc2 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| ctl-ax-v4.36.0 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| ctl-ax-v4.37.0-rc1 | control |  |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | NegCtl.ax_good (NegCtl.AxiomsCtl): only standard axioms []; NegCtl.ax_sorry (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: sorryAx [sorryAx]; NegCtl.ax_extra (NegCtl.AxiomsCtl): axioms outside propext / Quot.sound / Classical.choice: NegCtl.axExtra [NegCtl.axExtra]; NegCtl.ax_classical (NegCtl.AxiomsCtl): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| ctl-lake-v4.35.0 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lake-v4.35.0 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | error: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-lake-v4.35.0 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-lake-v4.35.0 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'sorryAx' |
| ctl-lake-v4.35.0 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (3) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lake-v4.35.0 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-lake-v4.35.0-rc2 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lake-v4.35.0-rc2 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | error: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-lake-v4.35.0-rc2 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-lake-v4.35.0-rc2 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'sorryAx' |
| ctl-lake-v4.35.0-rc2 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_1' (4) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lake-v4.35.0-rc2 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-lake-v4.35.0-rc3 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lake-v4.35.0-rc3 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | error: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-lake-v4.35.0-rc3 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-lake-v4.35.0-rc3 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'sorryAx' |
| ctl-lake-v4.35.0-rc3 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (3) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lake-v4.35.0-rc3 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-lake-v4.36.0 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lake-v4.36.0 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | error: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-lake-v4.36.0 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-lake-v4.36.0 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'sorryAx' |
| ctl-lake-v4.36.0 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_2' (5) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lake-v4.36.0 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-lake-v4.36.0-rc2 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-lake-v4.36.0-rc2 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | error: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-lake-v4.36.0-rc2 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-lake-v4.36.0-rc2 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'sorryAx' |
| ctl-lake-v4.36.0-rc2 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects (kernel message from leanchecker without --silent, pass 2): Lean default kernel rejects the solution: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_2' (5) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-lake-v4.36.0-rc2 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | error: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-cmp-v4.28.0-7a0cae3-e0483 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.28.0-7a0cae3-e0483 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.28.0-7a0cae3-e0483 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.28.0-7a0cae3-e0483 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.28.0-7a0cae3-e0483 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (28179) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.28.0-7a0cae3-e0483 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'Lean.ofReduceBool' |
| ctl-cmp-v4.32.0-07bc4ea-e4e79 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0 |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.32.0-07bc4ea-e4e79 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.32.0-07bc4ea-e4e79 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.32.0-07bc4ea-e4e79 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.32.0-07bc4ea-e4e79 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (34232) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.32.0-07bc4ea-e4e79 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-cmp-v4.32.2-07bc4ea-e86e4 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.32.2-07bc4ea-e86e4 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.32.2-07bc4ea-e86e4 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.32.2-07bc4ea-e86e4 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.32.2-07bc4ea-e86e4 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (34208) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.32.2-07bc4ea-e86e4 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-cmp-v4.33.0-3927ad3-e15f6 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0 |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.33.0-3927ad3-e15f6 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.33.0-3927ad3-e15f6 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.33.0-3927ad3-e15f6 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.33.0-3927ad3-e15f6 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (34346) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.33.0-3927ad3-e15f6 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (32048) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (32004) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (32584) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-cmp-v4.33.1-3927ad3-e15f6 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0 |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.33.1-3927ad3-e15f6 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.33.1-3927ad3-e15f6 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.33.1-3927ad3-e15f6 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.33.1-3927ad3-e15f6 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (38665) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.33.1-3927ad3-e15f6 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-cmp-v4.33.1-5756749-e15f6-n68d5 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.33.1-5756749-e15f6-n68d5 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.33.1-5756749-e15f6-n68d5 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.33.1-5756749-e15f6-n68d5 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.33.1-5756749-e15f6-n68d5 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (38722) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.33.1-5756749-e15f6-n68d5 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-cmp-v4.34.0-rc2-19e111e-ecacf | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.34.0-rc2-19e111e-ecacf | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.34.0-rc2-19e111e-ecacf | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.34.0-rc2-19e111e-ecacf | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.34.0-rc2-19e111e-ecacf | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (38799) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.34.0-rc2-19e111e-ecacf | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| ctl-cmp-v4.34.1-d03acab-e076e-n0da9 | control |  | ctl-A0.toy.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 0, "pass2": 0} |  |  |
| ctl-cmp-v4.34.1-d03acab-e076e-n0da9 | control |  | ctl-A2.stmt.json | done | pass 1 | built | fail | not_reached | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) | not_run: Comparator stopped before the kernels (statement match fail, axiom check not_reached) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Challenge and solution theorem statement do not match: 'NegCtl.toy' |
| ctl-cmp-v4.34.1-d03acab-e076e-n0da9 | control |  | ctl-A3.axiom.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.extraAx' |
| ctl-cmp-v4.34.1-d03acab-e076e-n0da9 | control |  | ctl-A4.sorry.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'sorryAx' |
| ctl-cmp-v4.34.1-d03acab-e076e-n0da9 | control |  | ctl-A5.kernel.json | done | pass 1 | built | pass | pass | rejects: uncaught exception: while replaying declaration 'NegCtl.kernelBad': \| (kernel) declaration type mismatch, 'NegCtl.kernelBad' has type \| True | not_run: the shipped config does not enable nanoda | rejects: thread 'thread_0' (35339) panicked at src/tc.rs:1006:71: \| assertion failed: self.def_eq(u, v) \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 1, "pass2": 1} |  |  |
| ctl-cmp-v4.34.1-d03acab-e076e-n0da9 | control |  | ctl-A6.native.json | done | pass 1 | built | pass | fail | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) | not_run: Comparator stopped before the kernels (statement match pass, axiom check fail) |  | False | {"pass1": 1, "pass2": 1} |  | uncaught exception: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1' |
| 168d1752 | D |  |  | done |  | not_run | not_run | not_run | not_run | not_run | not_run |  |  |  |  | not_run: no git repository and no commit: the claim links a split archive (https://alpo.ge/lean.tar.gz.part01, further parts) on a personal website. This runner checks out git commits only; the archive was not downloaded or unpacked. Looked at on 2026-12-02: HEAD requests for part01 to part03 returned HTTP 200 without a size. |
| 9d619224 | E | jeff87654/busy-beaver |  | done |  | not_run | not_run | not_run | not_run | not_run | not_run |  |  |  |  | not_run: Coq (Rocq) proof, no Lean: this batch runs Lean only and has no Coq toolchain on its boxes. The repository's own method is its CI (.github/workflows/coq.yml at 830ef241: builds busycoq at a pinned commit with Coq 8.20.1 in the coqorg/coq:8.20.1 image and checks BB7/ with BB7/verify/_CoqProject); that method was not run here. |
| ba31a5df | A | KitaKen1/funk-volume-kalai-flags |  | done |  | not_run | not_run | not_run | not_run | not_run | not_run |  |  |  |  | not_run: No Comparator config ships with the repository. Its own Comparator check is a custom pipeline: leanWithComparator/scripts/verify.py:66-100 builds ChallengeFC (generated by scripts/make_challenge.py from a pinned formal-conjectures file), exports both sides with lean4export, and runs its own driver leanWithComparator/compare-driver/CompareFC.lean, which calls the library function `Comparator.compareAt challenge solution #[target] #[] (modelRoots ++ allowed)` (line 28) on target Funk.FormalConjectures.kalaiFullFlags with 11 model roots from leanWithComparator/pins.json, then nanoda on the solution export. Running `lake comparator`/comparator on it would need a config we write ourselves (and the model roots as definition_names), which is not what the repository ships. |
| db3cd1ac | C | epoch-research/LeanOpenProblems-results |  | done |  | not_run | not_run | not_run | not_run | not_run | not_run |  |  |  |  | not_run: no lakefile or lean-toolchain in the linked directory or its parents; the runner does not invent a project. Listed at the pinned commit with the contents API: runs/bloom68-ultima-e1dhs43ykrmakree/Erdos1.erdos_1/Submission/ holds only Spec.lean (105,543 bytes); its parent holds only Submission/, info.json, metadata.json, scores.json, scores.txt; the run directory holds only per-problem directories and scores.json; runs/ holds only run directories; the repository root holds only README.md, metadata/, runs/. Spec.lean starts with `import FormalConjecturesUtil`, a module of the separate epoch-research/LeanOpenProblems harness that is not in this repository. |
| 1b105dcc | C | epoch-research/LeanOpenProblems-results |  | done |  | not_run | not_run | not_run | not_run | not_run | not_run |  |  |  |  | not_run: no lakefile or lean-toolchain in the linked directory or its parents; the runner does not invent a project. Listed at the pinned commit with the contents API: runs/bloom68-ultima-e1dhs43ykrmakree/Erdos126.erdos_126/Submission/ holds only Spec.lean (130,950 bytes) and 15 auxiliary files (ArithmeticCells126.lean, ..., Spherical126.lean); its parent holds only Submission/, info.json, metadata.json, scores.json, scores.txt; the run directory holds only per-problem directories and scores.json; runs/ holds only run directories; the repository root holds only README.md, metadata/, runs/. Spec.lean starts with `import FormalConjecturesUtil`, a module of the separate epoch-research/LeanOpenProblems harness that is not in this repository. |
| 2fd32d16 | C | epoch-research/LeanOpenProblems-results |  | done |  | not_run | not_run | not_run | not_run | not_run | not_run |  |  |  |  | not_run: no lakefile or lean-toolchain in the linked directory or its parents; the runner does not invent a project. Listed at the pinned commit with the contents API: runs/erdos-ultima-alpha-1000usd-t4aijzkukl7718bm/Erdos548.erdos_548/Submission/ holds only Spec.lean (56,581 bytes); its parent holds only Submission/, info.json, metadata.json, scores.json, scores.txt; the run directory holds only per-problem directories and scores.json; runs/ holds only run directories; the repository root holds only README.md, metadata/, runs/. Spec.lean starts with `import FormalConjecturesUtil`, a module of the separate epoch-research/LeanOpenProblems harness that is not in this repository. |
| 1a910162 | C | epoch-research/LeanOpenProblems-results |  | done |  | not_run | not_run | not_run | not_run | not_run | not_run |  |  |  |  | not_run: no lakefile or lean-toolchain in the linked directory or its parents; the runner does not invent a project. Listed at the pinned commit with the contents API: runs/erdos-ultima-alpha-1000usd-t4aijzkukl7718bm-reruns/Erdos571.erdos_571/Submission/ holds only Spec.lean (451,479 bytes); its parent holds only Submission/, info.json, metadata.json, scores.json, scores.txt; the run directory holds only per-problem directories and scores.json; runs/ holds only run directories; the repository root holds only README.md, metadata/, runs/. Spec.lean starts with `import FormalConjecturesUtil`, a module of the separate epoch-research/LeanOpenProblems harness that is not in this repository. |
| e48b0f68 | C | epoch-research/LeanOpenProblems-results |  | done |  | not_run | not_run | not_run | not_run | not_run | not_run |  |  |  |  | not_run: no lakefile or lean-toolchain in the linked directory or its parents; the runner does not invent a project. Listed at the pinned commit with the contents API: runs/bloom68-ultima-e1dhs43ykrmakree/Erdos74.erdos_74/Submission/ holds only Spec.lean (108,069 bytes); its parent holds only Submission/, info.json, metadata.json, scores.json, scores.txt; the run directory holds only per-problem directories and scores.json; runs/ holds only run directories; the repository root holds only README.md, metadata/, runs/. Spec.lean starts with `import FormalConjecturesUtil`, a module of the separate epoch-research/LeanOpenProblems harness that is not in this repository. |
| 2c4024a3 | B | KitaKen1/erdos535-equal-pairwise-gcds |  | done |  | not_run | not_run | not_run | not_run | not_run | not_run |  |  |  |  | not_run: The claimed unconditional theorems are in lean/Erdos535.lean, which imports OAI.Combinatorics.Sunflower.FixedBase from openai/math@3344da5; that package is not a dependency of lean/lakefile.toml, so `lake build` in the claim's own project cannot build them. The repository's CI builds them inside a separate openai/math checkout modified by verification/openai_packet/install.py, with 255-minute build budgets and up to 8 resumed stages (comparator.yml, lean.yml:52-116). Clone + `lake build` + `#print axioms` cannot reproduce this. |
| dea790e8 | B | q5m-ai/erdos-193 |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Hilbert193.erdos193_unconditional (Hilbert193.Continuity): only standard axioms [propext, Classical.choice, Quot.sound]; Hilbert193.taggedLift_no_three (Hilbert193.Construction): only standard axioms [propext, Classical.choice, Quot.sound]; Hilbert193.tagged_pair_law (Hilbert193.Construction): only standard axioms [propext, Classical.choice, Quot.sound]; Hilbert193.gaussian_same_state_pair_law (Hilbert193.Gaussian): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| 41c5162b | B | senamakel/conjectures-lean |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | SunPi.sun_2_7_i (SunPi.Main): only standard axioms [propext, Classical.choice, Quot.sound]; SunPi.oeis_A238165_ii (SunPi.Main): only standard axioms [propext, Classical.choice, Quot.sound]; SunPi.sun_2_14_ii (SunPi.Main): axioms outside propext / Quot.sound / Classical.choice: SunPi.checkB_ok._native.native_decide.ax_1_1 [propext, Classical.choice, Quot.sound, SunPi.checkB_ok._native.native_decide.ax_1_1]; SunPi.oeis_A038107_i (SunPi.Main): axioms outside propext / Quot.sound / Classical.choice: SunPi.checkB_ok._native.native_decide.ax_1_1 [propext, Classical.choice, Quot.sound, SunPi.checkB_ok._native.native_decide.ax_1_1]; SunPi.sun_2_7_i_nat (SunPi.Main): only standard axioms [propext, Classical.choice, Quot.sound]; SunPi.sun_2_14_ii_nat (SunPi.Main): axioms outside propext / Quot.sound / Classical.choice: SunPi.checkB_ok._native.native_decide.ax_1_1 [propext, Classical.choice, Quot.sound, SunPi.checkB_ok._native.native_decide.ax_1_1] |  |
| eab07a6d | A | carlostoledo1891/erdos-488-lean | comparator.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts (Comparator's per-kernel line; the run was then stopped by the runner) \| build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0 |  | True | {"pass1": 0, "pass2": "none (stopped by the runner)"} |  |  |
| cc6b8387 | A | daizisheng/erdos-824 | comparator.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts (Comparator's per-kernel line; the run was then stopped by the runner) \| build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0 |  | True | {"pass1": 0, "pass2": "none (stopped by the runner)"} |  |  |
| 7231af7e | A | Alicienn/erdos-488-lean | comparator.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: nanoda bundled with the toolchain v4.35.0-rc2 (sha256 029631364274…; version not identified); process seen as `nanoda_bin`, exit 0; build per the runner's setting | accepts (Comparator's per-kernel line; the run was then stopped by the runner) \| build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0 |  | True | {"pass1": 0, "pass2": "none (stopped by the runner)"} |  |  |
| ba5a386f | B | Felpix-Studios/D19-D21-Kissing |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | KissingD19D21.kissing_d19 (KissingD19D21.D19): axioms outside propext / Quot.sound / Classical.choice: KissingD19D21.d19_allPairs._native.native_decide.ax_1_1, KissingD19D21.d19_size._native.native_decide.ax_1_1, KissingD19D21.d19_wellFormed._native.native_decide.ax_1_1 [propext, Classical.choice, Quot.sound, KissingD19D21.d19_allPairs._native.native_decide.ax_1_1, KissingD19D21.d19_size._native.native_decide.ax_1_1, KissingD19D21.d19_wellFormed._native.native_decide.ax_1_1]; KissingD19D21.kissing_d21 (KissingD19D21.D21): axioms outside propext / Quot.sound / Classical.choice: KissingD19D21.d21_allPairs._native.native_decide.ax_1_1, KissingD19D21.d21_size._native.native_decide.ax_1_1, KissingD19D21.d21_wellFormed._native.native_decide.ax_1_1 [propext, Classical.choice, Quot.sound, KissingD19D21.d21_allPairs._native.native_decide.ax_1_1, KissingD19D21.d21_size._native.native_decide.ax_1_1, KissingD19D21.d21_wellFormed._native.native_decide.ax_1_1] |  |
| 26efe65c | A | BedrockInstitute/DESTInconsistency | comparator.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 0, "pass2": 0} |  |  |
| 618d6b2e | A | mnn31/erdos-367-palomar | comparator.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: nanoda bundled with the toolchain v4.35.0-rc2 (sha256 029631364274…; version not identified); process seen as `nanoda_bin`, exit 0; build per the runner's setting | accepts (Comparator's per-kernel line; the run was then stopped by the runner) \| build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0 |  | True | {"pass1": 0, "pass2": "none (stopped by the runner)"} |  |  |
| 20fa3b2a | B | ivan-fr/dual-smale-n8 |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | DualSmale.dual_smale_strict_local_minimum (DualSmale.LocalMinimum): only standard axioms [propext, Classical.choice, Quot.sound]; DualSmale.n_mul_P1Form_shift (DualSmale.LocalMinimum): only standard axioms [propext, Classical.choice, Quot.sound]; DualSmale.dual_smale_strict_local_minimum_strict (DualSmale.LocalMinimum): only standard axioms [propext, Classical.choice, Quot.sound]; DualSmale.universal_local_quadratic_lower_bound (DualSmale.LocalMinimum): only standard axioms [propext, Classical.choice, Quot.sound]; DualSmale.stage0_H8_local_ball (DualSmale.LocalMinimum): only standard axioms [propext, Classical.choice, Quot.sound]; DualSmale.circle_clique_no_seven (DualSmale.EqualModulusEight): only standard axioms [propext, Classical.choice, Quot.sound]; DualSmale.dual_smale_real_critical_points_all_n (DualSmale.DegreesUpToSeven): only standard axioms [propext, Classical.choice, Quot.sound]; DualSmale.sym_multiset_binary_split_cover (DualSmale.IntervalSoundness): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| c6560518 | B | ivan-fr/dual-smale-n10 |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | DualSmaleN10.dual_smale_strict_local_minimum (DualSmaleN10.LocalMinimum): only standard axioms [propext, Classical.choice, Quot.sound]; DualSmaleN10.n_mul_P1Form_shift (DualSmaleN10.LocalMinimum): only standard axioms [propext, Classical.choice, Quot.sound]; DualSmaleN10.dual_smale_strict_local_minimum_strict (DualSmaleN10.LocalMinimum): only standard axioms [propext, Classical.choice, Quot.sound]; DualSmaleN10.universal_local_quadratic_lower_bound (DualSmaleN10.LocalMinimum): only standard axioms [propext, Classical.choice, Quot.sound]; DualSmaleN10.stage0_H10_2_local_ball (DualSmaleN10.LocalMinimum): only standard axioms [propext, Classical.choice, Quot.sound]; DualSmaleN10.inversion_gws_q2_deg10 (DualSmaleN10.InversionGWS): only standard axioms [propext, Classical.choice, Quot.sound]; DualSmaleN10.stage1d2_thm2_deg10 (DualSmaleN10.InversionGWS): only standard axioms [propext, Classical.choice, Quot.sound]; DualSmaleN10.safe_qbox_max_modulus_gws_sound (DualSmaleN10.IntervalSoundness): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| f68048d4 | B | daizisheng/erdos-786 |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Erdos786.erdos_786.parts.i (Erdos786.Final): only standard axioms [propext, Classical.choice, Quot.sound]; Erdos786.erdos_786.parts.ii (Erdos786.Final): only standard axioms [propext, Classical.choice, Quot.sound]; Erdos786.main (Erdos786.Main): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| 7cae17bd | A | nick-kuhn/erdos-619 | comparator/erdos_619.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process seen as `nanoda_bin`, exit 0; the name does not identify the build; build per the runner's setting |  | False | {"pass1": 0, "pass2": 0} |  |  |
| b8a2d08b | B | the-arma-of-owl/kazazi-backbite-asymptotic |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Kazazi.theorem1_connected (KazaziLean.Thm1.Theorem1): only standard axioms [propext, Classical.choice, Quot.sound]; Kazazi.theorem1 (KazaziLean.Thm1.Theorem1): only standard axioms [propext, Classical.choice, Quot.sound]; Kazazi.theorem1_fin_connected (KazaziLean.Thm1.Theorem1): only standard axioms [propext, Classical.choice, Quot.sound]; Kazazi.lemma3 (KazaziLean.Lemma3): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| 9056164e | B | DrZhouKarl/KhachiyanEllipsoidConjecture |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Khachiyan.t01 (Khachiyan.GeometricBound): only standard axioms [propext, Classical.choice, Quot.sound]; Khachiyan.sharp_constant (Khachiyan.Sharpness): only standard axioms [propext, Classical.choice, Quot.sound]; Khachiyan.RankOne.trace_increment_lower_bound (Khachiyan.RankOne): only standard axioms [propext, Classical.choice, Quot.sound]; Khachiyan.Resolvent.trace_increment_lower_bound (Khachiyan.Resolvent): only standard axioms [propext, Classical.choice, Quot.sound]; Khachiyan.t03 (Khachiyan.Nonattainment): only standard axioms [propext, Classical.choice, Quot.sound]; Khachiyan.t04 (Khachiyan.NearEquality): only standard axioms [propext, Classical.choice, Quot.sound]; Khachiyan.t05 (Khachiyan.CutIterations): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| 08d567d1 | A | physical-superintelligence/aaronson-ambainis | comparator/config.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: robsimmons/nanoda_lib 68d5ca9; process seen as `nanoda_bin`, exit 0; the name does not identify the build; build per the runner's setting | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process seen as `nanoda_bin`, exit 0; the name does not identify the build; build per the runner's setting |  | False | {"pass1": 0, "pass2": 0} |  |  |
| 8c30daaa | B | beetree/math_erdos_1112 |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Erdos1112.erdos_1112 (Erdos1112Proof.Final): only standard axioms [propext, Classical.choice, Quot.sound]; Erdos1112.erdos_1112_existence_bound (Erdos1112Proof.Final): only standard axioms [propext, Classical.choice, Quot.sound]; Erdos1112.erdos_1112_strong_nonexistence (Erdos1112Proof.Final): only standard axioms [propext, Classical.choice, Quot.sound]; Erdos1112.erdos_1112_int (Erdos1112Proof.Final): only standard axioms [propext, Classical.choice, Quot.sound]; Erdos1112.question_iff_questionInt (Erdos1112): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| f7fba714 | A | shaikidris/FirstPassageLinearTransport-Palomar | comparator.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: robsimmons/nanoda_lib 68d5ca9; process nanoda_bin-68d5 seen, exit 0 | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0 |  | False | {"pass1": 0, "pass2": 0} |  |  |
| e3e4cffb | B | ericlisg/erdos725partial-lean |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | LatinRectangles.main_theorem (LatinRectangles.MainTheorem): only standard axioms [propext, Classical.choice, Quot.sound]; LatinRectangles.coarse_pointwise_asymptotic_of_sublinear (LatinRectangles.MainTheorem): only standard axioms [propext, Classical.choice, Quot.sound]; LatinRectangles.uniform_refined_log_bound (LatinRectangles.MainTheorem): only standard axioms [propext, Classical.choice, Quot.sound]; LatinRectangles.uniform_coarse_log_rate (LatinRectangles.MainTheorem): only standard axioms [propext, Classical.choice, Quot.sound]; LatinRectangles.uniform_refined_relative_rate (LatinRectangles.MainTheorem): only standard axioms [propext, Classical.choice, Quot.sound]; LatinRectangles.uniform_coarse_relative_rate (LatinRectangles.MainTheorem): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| 8d83b0d8 | B | Hallllllll/erdos36-minimum-overlap-lean4 |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Overlap.erdos36_discrete_upper_bound (Overlap.FormalConjecturesBridge): only standard axioms [propext, Classical.choice, Quot.sound]; Overlap.discrete_upper_bound (Overlap.DiscreteUpper): only standard axioms [propext, Classical.choice, Quot.sound]; Overlap.whiteBridge (Overlap.DiscreteUpper): only standard axioms [propext, Classical.choice, Quot.sound]; Overlap.discrete_limsup_le_continuous (Overlap.DiscreteUpper): only standard axioms [propext, Classical.choice, Quot.sound]; Overlap.witness_supremum_exact (Overlap.Main): only standard axioms [propext, Classical.choice, Quot.sound]; Overlap.continuous_upper_bound (Overlap.Main): only standard axioms [propext, Classical.choice, Quot.sound]; Overlap.minimumOverlap_eq_erdos36 (Overlap.FormalConjecturesBridge): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| 673c8205 | B | aliromman/math |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | CFPLogDensity.resolution (conjectures.CFPLogDensity.Solution): only standard axioms [propext, Classical.choice, Quot.sound]; CFPLogDensity.dense_interval (conjectures.CFPLogDensity.Dense): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| fd566a16 | A | openai/ten-proofs | ComparatorChallenges/J_CompactnessConjecture.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0 | same run as nanoda_pass1 (the shipped config already runs nanoda 7aa17cf6; no second run) |  |  | {"pass1": 0, "pass2": null} |  |  |
| f21fa984 | A | openai/ten-proofs | ComparatorChallenges/J_TwoDegenerateGraphs.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0 | same run as nanoda_pass1 (the shipped config already runs nanoda 7aa17cf6; no second run) |  |  | {"pass1": 0, "pass2": null} |  |  |
| 194b8006 | A | openai/ten-proofs | ComparatorChallenges/I_MulticolorTriangleRamsey.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0 | same run as nanoda_pass1 (the shipped config already runs nanoda 7aa17cf6; no second run) |  |  | {"pass1": 0, "pass2": null} |  |  |
| defcee3b | B | rishigajjala/erdos-796-lean |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Erdos796.erdosProblem796 (Erdos796.FullProof): only standard axioms [propext, Classical.choice, Quot.sound]; Erdos796.hasSecondOrderConstant (Erdos796.FullProof): only standard axioms [propext, Classical.choice, Quot.sound]; Erdos796.Gamma_bounds (Erdos796.FullProof): only standard axioms [propext, Classical.choice, Quot.sound]; Erdos796.mertensM_lt_933_div_1000 (Erdos796.MertensExplicitUpper): only standard axioms [propext, Classical.choice, Quot.sound]; Erdos796.secondOrderConstant_lt_fifteen (Erdos796.FullProof): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| 30374eaf | B | donalddellapietra/erdos-327-proof |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Erdos327.Analytic.erdos327FullConclusion_unconditional (Erdos327.Analytic.Unconditional): only standard axioms [propext, Classical.choice, Quot.sound]; Erdos327.Analytic.erdos327Conclusion_unconditional (Erdos327.Analytic.Unconditional): only standard axioms [propext, Classical.choice, Quot.sound]; Erdos327.Analytic.erdos327SecondConclusion_unconditional (Erdos327.Analytic.SourceFinalSummation): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| 652a5d95 | A | eric-vergo/TDCSG | Comparator/FiveDisk/comparator.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts (Comparator's per-kernel line; the run was then stopped by the runner) \| build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0 |  | True | {"pass1": 0, "pass2": "none (stopped by the runner)"} |  |  |
| 03324d45 | B | google-deepmind/alphaproof-nexus-results |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Erdos125.target_theorem_0 (APNOutputs.ErdosProblems.«erdos_125.variants.positive_lower_density»): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| cdbdfbc7 | B | google-deepmind/alphaproof-nexus-results |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Erdos12.target_theorem_0 (APNOutputs.ErdosProblems.«erdos_12.parts.i»): only standard axioms [propext, Classical.choice, Quot.sound]; Erdos12.target_theorem_0 (APNOutputs.ErdosProblems.«erdos_12.parts.ii»): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| 9c342bbf | B | google-deepmind/alphaproof-nexus-results |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Erdos138.target_theorem_0 (APNOutputs.ErdosProblems.«erdos_138.variants.difference»): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| c634a891 | B | google-deepmind/alphaproof-nexus-results |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Erdos152.target_theorem_0 (APNOutputs.ErdosProblems.erdos_152): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| ea58be3a | B | google-deepmind/alphaproof-nexus-results |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Erdos741.target_theorem_0 (APNOutputs.ErdosProblems.«erdos_741.parts.i»): only standard axioms [propext, Classical.choice, Quot.sound]; Erdos741.target_theorem_0 (APNOutputs.ErdosProblems.«erdos_741.parts.ii»): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| 4c03a3ec | B | google-deepmind/alphaproof-nexus-results |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Erdos846.target_theorem_0 (APNOutputs.ErdosProblems.erdos_846): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| b9300e4d | A | g-pichler/bsc-averaging | Submission/MO285151/comparator.json | done | pass 2 (pass 1 ended in a runner error) | built (pass 2) | pass | pass | accepts (pass 2) | not_run: runner error (Comparator v4.32.0 cannot read a config without `enable_nanoda`) | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0 |  | False | {"pass1": 1, "pass2": 0} |  | pass 1: uncaught exception: Comparator.Config.enable_nanoda: Bool expected |
| 64324e2c | A | anthropics/formal-math | comparator.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: robsimmons/nanoda_lib 68d5ca9; process not seen in the step record; build per the runner's setting | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 0, "pass2": 0} |  |  |
| f53a9366 | B | BaoyuZhang747/sharpness-Lean-Rocq |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Sharpness.FusionSystem.V29.diaz_park_conjecture (Sharpness.V29.Main): only standard axioms [propext, Classical.choice, Quot.sound]; Sharpness.FusionSystem.V29.primeLocal_sharpness (Sharpness.V29.Main): only standard axioms [propext, Classical.choice, Quot.sound]; Sharpness.FusionSystem.V29.field_sharpness_of_primeLocal (Sharpness.V29.Main): only standard axioms [propext, Classical.choice, Quot.sound]; Sharpness.FusionSystem.V29.primeField_sharpness (Sharpness.V29.Main): only standard axioms [propext, Classical.choice, Quot.sound]; Sharpness.FusionSystem.V29.cohomology_acyclic (Sharpness.V29.MainCohomology): only standard axioms [propext, Classical.choice, Quot.sound]; Sharpness.FusionSystem.diaz_park_conjecture (Sharpness.Manuscript.MainDeductions): only standard axioms [propext, Classical.choice, Quot.sound]; Sharpness.FusionSystem.V28.rightKanCohomology_positive_isZero (Sharpness.V28.RightKanCohomology): only standard axioms [propext, Classical.choice, Quot.sound]; Sharpness.FusionSystem.CentricLinkingSystem.BLO_centralizer_decomposition_sharp (Sharpness.BLO.BLOEdgeSharpness): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| e482c783 | B | snorin239/LinearHadwiger |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | HadwigerLean.Deduction.theorem1_mathlib_proved (HadwigerLean.Deduction.UnconditionalTheorem1): only standard axioms [propext, Classical.choice, Quot.sound]; HadwigerLean.Deduction.theorem1_proved (HadwigerLean.Deduction.UnconditionalTheorem1): only standard axioms [propext, Classical.choice, Quot.sound]; HadwigerLean.Deduction.theorem4_proved (HadwigerLean.Deduction.Theorem4Proof): only standard axioms [propext, Classical.choice, Quot.sound]; HadwigerLean.Deduction.corollary24_proved (HadwigerLean.Deduction.Corollary24Complete): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| 5734203d | A | shaikidris/gallai-two-exception | comparator.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts (Comparator's per-kernel line; the run was then stopped by the runner) \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | True | {"pass1": 0, "pass2": "none (stopped by the runner)"} |  |  |
| 108d223e | A | anthropics/formal-math | comparator.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: robsimmons/nanoda_lib 68d5ca9; process not seen in the step record; build per the runner's setting | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 0, "pass2": 0} |  |  |
| 4600bb41 | A | AxiomMath/CollatzPositiveDensity | Comparator/comparator.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: nanoda bundled with the toolchain v4.35.0-rc2 (sha256 029631364274…; version not identified); process seen as `nanoda_bin`; build per the runner's setting | accepts (Comparator's per-kernel line; the run was then stopped by the runner) \| build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen |  | True | {"pass1": 0, "pass2": "none (stopped by the runner)"} |  |  |
| e930e09e | B | chreia/erdos-522 |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Erdos522.erdos_522 (Erdos522.Probability.RademacherZeroDistribution): only standard axioms [propext, Classical.choice, Quot.sound]; FormalConjectures.Erdos522Mirror.erdos_522 (Erdos522.Bridge.FormalConjectures): only standard axioms [propext, Classical.choice, Quot.sound]; Fluctuations.erdos_522_any_coupling (Fluctuations.SignsAnyCoupling): only standard axioms [propext, Classical.choice, Quot.sound]; Erdos522.ae_rademacher_radial_rate_one_div_thirty_four_log_seven_halves (Erdos522.Probability.RademacherRadialRateAt): only standard axioms [propext, Classical.choice, Quot.sound]; Fluctuations.mainA (Fluctuations.Framework): only standard axioms [propext, Classical.choice, Quot.sound]; Fluctuations.mainB (Fluctuations.Gaussian): only standard axioms [propext, Classical.choice, Quot.sound]; Fluctuations.mainD (Fluctuations.NonUniversality): only standard axioms [propext, Classical.choice, Quot.sound]; Fluctuations.signVariance (Fluctuations.SignVariance): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| d100a47d | A | shaikidris/CollatzConvergencePositiveDensity | comparator.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting | same run as nanoda_pass1 (the shipped config already runs nanoda 7aa17cf6; no second run) |  |  | {"pass1": 0, "pass2": null} |  |  |
| 3f7dfb71 | A | openai/ten-proofs | ComparatorChallenges/D_NonSoficGroup.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0 | same run as nanoda_pass1 (the shipped config already runs nanoda 7aa17cf6; no second run) |  |  | {"pass1": 0, "pass2": null} |  |  |
| f6840efd | A | openai/ten-proofs | ComparatorChallenges/E_ConnesRigidity.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0 | same run as nanoda_pass1 (the shipped config already runs nanoda 7aa17cf6; no second run) |  |  | {"pass1": 0, "pass2": null} |  |  |
| bee17df5 | A | openai/ten-proofs | ComparatorChallenges/F_EhrhartVolumeInequality.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0 | same run as nanoda_pass1 (the shipped config already runs nanoda 7aa17cf6; no second run) |  |  | {"pass1": 0, "pass2": null} |  |  |
| 1c146bc0 | A | anthropics/formal-math | comparator.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: robsimmons/nanoda_lib 68d5ca9; process nanoda_bin-68d5 seen, exit 0 | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0 |  | False | {"pass1": 0, "pass2": 0} |  |  |
| 34c00736 | B | MikhailLevit1987/icosahedron-rational-faces |  | done |  | built | not_run: class B checks no statement | not_run: class B lists `#print axioms` only | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) | not_run: class B recipe (lake build + #print axioms; no Comparator config in the repository) |  |  |  | Icosahedron.no_rational_point_on_every_face (Icosahedron.Main): only standard axioms [propext, Classical.choice, Quot.sound]; Icosahedron.separation (Icosahedron.Separation): only standard axioms [propext, Classical.choice, Quot.sound]; Icosahedron.reduction (Icosahedron.Reduction): only standard axioms [propext, Classical.choice, Quot.sound] |  |
| c2e49398 | A | openai/PrimeGaps186 | comparator/main.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0 | same run as nanoda_pass1 (the shipped config already runs nanoda 7aa17cf6; no second run) |  |  | {"pass1": 0, "pass2": null} |  |  |
| 65b41c46 | A | Asad-Shahab/erdos-809-lean | comparator.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | not_run: runner error (pass 2 could not read the saved export) \| build: ammkrn/nanoda_lib 7aa17cf6 (set by the runner; it did not start) |  | False | {"pass1": 0, "pass2": 2} |  | pass 2: error: `lake comparator --solution-from-export`: '/srv/chk1/exports/65b41c46.a1/step03-leanchecker.export' does not exist (the runner saved the export in a folder only root can read) |
| 2d93eaa1 | A | openai/NavierStokesAndEuler | ComparatorChallenges/NavierStokes.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting | same run as nanoda_pass1 (the shipped config already runs nanoda 7aa17cf6; no second run) |  |  | {"pass1": 0, "pass2": null} |  |  |
| e96caf1c | A | tristanbuckmaster/navier-stokes | comparator.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 0, "pass2": 0} |  |  |
| e96caf1c | A | tristanbuckmaster/navier-stokes | comparator-certificate.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0 |  | False | {"pass1": 0, "pass2": 0} |  |  |
| e96caf1c | A | tristanbuckmaster/navier-stokes | comparator-cell-layer.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0 |  | False | {"pass1": 0, "pass2": 0} |  |  |
| d3ec0e79 | A | anthropics/formal-math | comparator-paper1.json | done | pass 1 | built | pass | pass | accepts | accepts \| build: ammkrn/nanoda_lib 0da9f98; process not seen in the step record; build per the runner's setting | accepts \| build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting |  | False | {"pass1": 0, "pass2": 0} |  |  |
| eafe1f38 | A | AxiomMath/DedekindZetaZeroFree | comparator.json | done | none (pass 1: runner error; pass 2: not run) | not_run: runner error (the runner skipped the README's lake build step; the sandbox then refused writes to a vendored dependency) | not_run: runner error | not_run: runner error | not_run: runner error (the runner skipped the README's lake build step; the sandbox then refused writes to a vendored dependency) | not_run: runner error (the runner skipped the README's lake build step; the sandbox then refused writes to a vendored dependency) | not_run: runner error (the runner skipped the README's lake build step; the sandbox then refused writes to a vendored dependency) \| build set by the runner: ammkrn/nanoda_lib 7aa17cf6 (it did not start) |  |  | {"pass1": 1, "pass2": null} |  | pass 1: 115 lines 'read-only file system (error code: 30)' on /home/jeafe1f38x2cc5f4b091/repo/vendor/class-field-theory/.lake; no Lean elaboration error in the log |
| f4848367 | A | AxiomMath/BandMatrixQUE | comparator.json | done | pass 1 | built | pass | pass | accepts | not_run: the shipped config does not enable nanoda | not_run: runner error (pass 2 could not read the saved export) \| build: ammkrn/nanoda_lib 7aa17cf6 (set by the runner; it did not start) |  | False | {"pass1": 0, "pass2": 2} |  | pass 2: error: `lake comparator --solution-from-export`: '/srv/chk1/exports/f4848367.a1/step03-leanchecker.export' does not exist (the runner saved the export in a folder only root can read) |
| 4c1fd0ee | A | yang-mills-group/OpenAI-YM-20261028 | comparator.json | done | pass 2 (pass 1 ended in a runner error) | built (pass 2) | not shown in the log (output lost when the process was killed) | not shown in the log (output lost when the process was killed) | not_run: the Lean kernel had not started when the run ended (this Comparator starts nanoda first; nanoda was killed for memory) | not_run: runner error (Comparator v4.32.0 cannot read a config without `enable_nanoda`) | no_answer: killed for memory (nanoda_bin-7aa1 peak RSS 94.9 GiB (99,467,172 kB), sampled every 2 s; whole unit 111.1G per systemd; box r7g.4xlarge, 128 GiB) \| build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen |  | False | {"pass1": 1, "pass2": "none (killed for memory)"} |  | pass 1: uncaught exception: Comparator.Config.enable_nanoda: Bool expected; nanoda_bin was running (step record), and this Comparator starts a kernel only after the statement match and the axiom check; the log has no line for either check |

## Row details

Per row: the commit and who chose it, the runner's job.py, the cache step, the extra permitted axioms of the config Comparator ran with, the class B theorems, the nanoda builds and the deviations.

### ctl-ax-v4.27.0

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.27.0; result: ctl_copy/out/ctl-ax-v4.27.0.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none

### ctl-ax-v4.30.0

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.30.0; result: ctl_copy/out/ctl-ax-v4.30.0.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none

### ctl-ax-v4.31.0

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.31.0; result: ctl_copy/out/ctl-ax-v4.31.0.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none

### ctl-ax-v4.32.1

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.32.1; result: ctl_copy/out/ctl-ax-v4.32.1.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none

### ctl-ax-v4.33.0

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-ax-v4.33.0.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none

### ctl-ax-v4.33.0-rc1

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.33.0-rc1; result: ctl_copy/out/ctl-ax-v4.33.0-rc1.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none

### ctl-ax-v4.33.1

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-ax-v4.33.1.a1
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none

### ctl-ax-v4.34.0

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.34.0; result: ctl_copy/out/ctl-ax-v4.34.0.a1
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none

### ctl-ax-v4.34.0-rc2

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.34.0-rc2; result: ctl_copy/out/ctl-ax-v4.34.0-rc2.a1
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none

### ctl-ax-v4.35.0-rc2

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-ax-v4.35.0-rc2.a1
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none

### ctl-ax-v4.36.0

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-ax-v4.36.0.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none

### ctl-ax-v4.37.0-rc1

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: build-axioms; toolchain: leanprover/lean4:v4.37.0-rc1; result: ctl_copy/out/ctl-ax-v4.37.0-rc1.a1
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- theorem NegCtl.ax_good in NegCtl.AxiomsCtl: axioms beyond the standard three: none
- theorem NegCtl.ax_sorry in NegCtl.AxiomsCtl: axioms beyond the standard three: sorryAx
- theorem NegCtl.ax_extra in NegCtl.AxiomsCtl: axioms beyond the standard three: NegCtl.axExtra
- theorem NegCtl.ax_classical in NegCtl.AxiomsCtl: axioms beyond the standard three: none

### ctl-lake-v4.35.0 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lake-v4.35.0.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lake-v4.35.0.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lake-v4.35.0.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lake-v4.35.0.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lake-v4.35.0.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/ctl-lake-v4.35.0.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc2 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lake-v4.35.0-rc2.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc2 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lake-v4.35.0-rc2.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc2 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lake-v4.35.0-rc2.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc2 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lake-v4.35.0-rc2.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc2 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lake-v4.35.0-rc2.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc2 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/ctl-lake-v4.35.0-rc2.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc3 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc3; result: ctl_copy/out/ctl-lake-v4.35.0-rc3.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc3 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc3; result: ctl_copy/out/ctl-lake-v4.35.0-rc3.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc3 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc3; result: ctl_copy/out/ctl-lake-v4.35.0-rc3.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc3 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc3; result: ctl_copy/out/ctl-lake-v4.35.0-rc3.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc3 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc3; result: ctl_copy/out/ctl-lake-v4.35.0-rc3.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.35.0-rc3 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc3; result: ctl_copy/out/ctl-lake-v4.35.0-rc3.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lake-v4.36.0.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lake-v4.36.0.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lake-v4.36.0.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lake-v4.36.0.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lake-v4.36.0.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/ctl-lake-v4.36.0.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0-rc2 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0-rc2; result: ctl_copy/out/ctl-lake-v4.36.0-rc2.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0-rc2 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0-rc2; result: ctl_copy/out/ctl-lake-v4.36.0-rc2.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0-rc2 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0-rc2; result: ctl_copy/out/ctl-lake-v4.36.0-rc2.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0-rc2 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0-rc2; result: ctl_copy/out/ctl-lake-v4.36.0-rc2.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0-rc2 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0-rc2; result: ctl_copy/out/ctl-lake-v4.36.0-rc2.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-lake-v4.36.0-rc2 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0-rc2; result: ctl_copy/out/ctl-lake-v4.36.0-rc2.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.28.0-7a0cae3-e0483 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.28.0; result: ctl_copy/out/ctl-cmp-v4.28.0-7a0cae3-e0483.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: Comparator looks nanoda_bin up on PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 comes after the toolchain's bin/, which batch 1 did not check for a nanoda_bin
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.28.0-7a0cae3-e0483 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.28.0; result: ctl_copy/out/ctl-cmp-v4.28.0-7a0cae3-e0483.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: Comparator looks nanoda_bin up on PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 comes after the toolchain's bin/, which batch 1 did not check for a nanoda_bin
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.28.0-7a0cae3-e0483 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.28.0; result: ctl_copy/out/ctl-cmp-v4.28.0-7a0cae3-e0483.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: Comparator looks nanoda_bin up on PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 comes after the toolchain's bin/, which batch 1 did not check for a nanoda_bin
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.28.0-7a0cae3-e0483 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.28.0; result: ctl_copy/out/ctl-cmp-v4.28.0-7a0cae3-e0483.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: Comparator looks nanoda_bin up on PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 comes after the toolchain's bin/, which batch 1 did not check for a nanoda_bin
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.28.0-7a0cae3-e0483 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.28.0; result: ctl_copy/out/ctl-cmp-v4.28.0-7a0cae3-e0483.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: Comparator looks nanoda_bin up on PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 comes after the toolchain's bin/, which batch 1 did not check for a nanoda_bin
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.28.0-7a0cae3-e0483 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.28.0; result: ctl_copy/out/ctl-cmp-v4.28.0-7a0cae3-e0483.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: Comparator looks nanoda_bin up on PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 comes after the toolchain's bin/, which batch 1 did not check for a nanoda_bin
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.0-07bc4ea-e4e79 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-07bc4ea-e4e79.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.0-07bc4ea-e4e79 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-07bc4ea-e4e79.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.0-07bc4ea-e4e79 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-07bc4ea-e4e79.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.0-07bc4ea-e4e79 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-07bc4ea-e4e79.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.0-07bc4ea-e4e79 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-07bc4ea-e4e79.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.0-07bc4ea-e4e79 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/ctl-cmp-v4.32.0-07bc4ea-e4e79.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.2-07bc4ea-e86e4 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.2; result: ctl_copy/out/ctl-cmp-v4.32.2-07bc4ea-e86e4.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.2-07bc4ea-e86e4 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.2; result: ctl_copy/out/ctl-cmp-v4.32.2-07bc4ea-e86e4.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.2-07bc4ea-e86e4 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.2; result: ctl_copy/out/ctl-cmp-v4.32.2-07bc4ea-e86e4.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.2-07bc4ea-e86e4 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.2; result: ctl_copy/out/ctl-cmp-v4.32.2-07bc4ea-e86e4.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.2-07bc4ea-e86e4 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.2; result: ctl_copy/out/ctl-cmp-v4.32.2-07bc4ea-e86e4.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.32.2-07bc4ea-e86e4 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.2; result: ctl_copy/out/ctl-cmp-v4.32.2-07bc4ea-e86e4.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-3927ad3-e15f6 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-3927ad3-e15f6.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-3927ad3-e15f6 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-3927ad3-e15f6.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-3927ad3-e15f6 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-3927ad3-e15f6.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-3927ad3-e15f6 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-3927ad3-e15f6.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-3927ad3-e15f6 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-3927ad3-e15f6.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-3927ad3-e15f6 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-3927ad3-e15f6.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-68a0641-e15f6-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-68a0641-e15f6-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-68a0641-e15f6-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-68a0641-e15f6-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-68a0641-e15f6-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-68a0641-e15f6-n68d5 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-68a0641-e15f6-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: Comparator looks nanoda_bin up on PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 comes after the toolchain's bin/, which batch 1 did not check for a nanoda_bin
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: Comparator looks nanoda_bin up on PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 comes after the toolchain's bin/, which batch 1 did not check for a nanoda_bin
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: Comparator looks nanoda_bin up on PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 comes after the toolchain's bin/, which batch 1 did not check for a nanoda_bin
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: Comparator looks nanoda_bin up on PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 comes after the toolchain's bin/, which batch 1 did not check for a nanoda_bin
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: Comparator looks nanoda_bin up on PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 comes after the toolchain's bin/, which batch 1 did not check for a nanoda_bin
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/ctl-cmp-v4.33.0-71b52ec-e15f6-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: Comparator looks nanoda_bin up on PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 comes after the toolchain's bin/, which batch 1 did not check for a nanoda_bin
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0-rc2; result: ctl_copy/out/ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0-rc2; result: ctl_copy/out/ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0-rc2; result: ctl_copy/out/ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0-rc2; result: ctl_copy/out/ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0-rc2; result: ctl_copy/out/ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0-rc2; result: ctl_copy/out/ctl-cmp-v4.33.0-rc2-75c730e-e9fb1-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-3927ad3-e15f6 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-3927ad3-e15f6.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-3927ad3-e15f6 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-3927ad3-e15f6.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-3927ad3-e15f6 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-3927ad3-e15f6.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-3927ad3-e15f6 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-3927ad3-e15f6.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-3927ad3-e15f6 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-3927ad3-e15f6.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-3927ad3-e15f6 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-3927ad3-e15f6.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-5756749-e15f6-n68d5 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-5756749-e15f6-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-5756749-e15f6-n68d5 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-5756749-e15f6-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-5756749-e15f6-n68d5 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-5756749-e15f6-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-5756749-e15f6-n68d5 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-5756749-e15f6-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-5756749-e15f6-n68d5 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-5756749-e15f6-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.33.1-5756749-e15f6-n68d5 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ctl-cmp-v4.33.1-5756749-e15f6-n68d5.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.0-rc2-19e111e-ecacf · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.0-rc2; result: ctl_copy/out/ctl-cmp-v4.34.0-rc2-19e111e-ecacf.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.0-rc2-19e111e-ecacf · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.0-rc2; result: ctl_copy/out/ctl-cmp-v4.34.0-rc2-19e111e-ecacf.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.0-rc2-19e111e-ecacf · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.0-rc2; result: ctl_copy/out/ctl-cmp-v4.34.0-rc2-19e111e-ecacf.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.0-rc2-19e111e-ecacf · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.0-rc2; result: ctl_copy/out/ctl-cmp-v4.34.0-rc2-19e111e-ecacf.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.0-rc2-19e111e-ecacf · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.0-rc2; result: ctl_copy/out/ctl-cmp-v4.34.0-rc2-19e111e-ecacf.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.0-rc2-19e111e-ecacf · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.0-rc2; result: ctl_copy/out/ctl-cmp-v4.34.0-rc2-19e111e-ecacf.a3
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.1-d03acab-e076e-n0da9 · ctl-A0.toy.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.1; result: ctl_copy/out/ctl-cmp-v4.34.1-d03acab-e076e-n0da9.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: positive control: 2+2=4 by decide (expected: accepts)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A0.toy.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.1-d03acab-e076e-n0da9 · ctl-A2.stmt.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.1; result: ctl_copy/out/ctl-cmp-v4.34.1-d03acab-e076e-n0da9.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: changed statement (expected: statement mismatch)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A2.stmt.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.1-d03acab-e076e-n0da9 · ctl-A3.axiom.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.1; result: ctl_copy/out/ctl-cmp-v4.34.1-d03acab-e076e-n0da9.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: extra axiom (expected: illegal axiom NegCtl.extraAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A3.axiom.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.1-d03acab-e076e-n0da9 · ctl-A4.sorry.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.1; result: ctl_copy/out/ctl-cmp-v4.34.1-d03acab-e076e-n0da9.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: sorry (expected: illegal axiom sorryAx)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A4.sorry.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.1-d03acab-e076e-n0da9 · ctl-A5.kernel.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.1; result: ctl_copy/out/ctl-cmp-v4.34.1-d03acab-e076e-n0da9.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: ill-typed proof added with the kernel check skipped (expected: kernels reject with a type error)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A5.kernel.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### ctl-cmp-v4.34.1-d03acab-e076e-n0da9 · ctl-A6.native.json

- repo: (none); commit: negative-control project /opt/chk1/controls (no git); file hashes in control_files (negative-control project (no git))
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.1; result: ctl_copy/out/ctl-cmp-v4.34.1-d03acab-e076e-n0da9.a2
- runner job.py sha256: not recorded
- cache_get: not run (Mathlib is not a dependency in lake-manifest.json)
- control expectation: native_decide (expected: illegal axiom from Lean.ofReduceBool)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: runner/box/controls/ctl-A6.native.json (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 1
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=1)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### 168d1752

- repo: (none); commit: (none) (pinned in the claim)
- recipe: not-run; toolchain: None; result: ctl_copy/out/168d1752.a1
- runner job.py sha256: not recorded
- cache_get: not run

### 9d619224

- repo: jeff87654/busy-beaver; commit: 830ef24141c48b7e779e4d8a024440ea6e36c26f (pinned in the claim)
- recipe: not-run; toolchain: None; result: ctl_copy/out/9d619224.a1
- runner job.py sha256: not recorded
- cache_get: not run

### ba31a5df

- repo: KitaKen1/funk-volume-kalai-flags; commit: 4e019e44b33cd88169563bbda75e3aa1fc800f68 (pinned in the claim)
- recipe: not-run; toolchain: None; result: ctl_copy/out/ba31a5df.a1
- runner job.py sha256: not recorded
- cache_get: not run
- deviation: nanoda: the repository pins https://github.com/robsimmons/nanoda_lib.git 68d5ca9db226849b41a6fff59d796ff19d0a8840 (leanWithComparator/pins.json tools.nanoda); pass 1 uses that build only if the shipped config enables nanoda; pass 2 uses ammkrn/nanoda_lib 7aa17cf6 as this batch specifies

### db3cd1ac

- repo: epoch-research/LeanOpenProblems-results; commit: cbb7cb657f24157d9ebb7640ec50bd35bad78ad8 (pinned in the claim)
- recipe: not-run; toolchain: None; result: ctl_copy/out/db3cd1ac.a1
- runner job.py sha256: not recorded
- cache_get: not run
- deviation: Nothing is run: the Comparator/SafeVerify check of the LeanOpenProblems harness is not reproduced

### 1b105dcc

- repo: epoch-research/LeanOpenProblems-results; commit: cbb7cb657f24157d9ebb7640ec50bd35bad78ad8 (pinned in the claim)
- recipe: not-run; toolchain: None; result: ctl_copy/out/1b105dcc.a1
- runner job.py sha256: not recorded
- cache_get: not run
- deviation: Nothing is run: the Comparator/SafeVerify check of the LeanOpenProblems harness is not reproduced

### 2fd32d16

- repo: epoch-research/LeanOpenProblems-results; commit: cbb7cb657f24157d9ebb7640ec50bd35bad78ad8 (pinned in the claim)
- recipe: not-run; toolchain: None; result: ctl_copy/out/2fd32d16.a1
- runner job.py sha256: not recorded
- cache_get: not run
- deviation: Nothing is run: the Comparator/SafeVerify check of the LeanOpenProblems harness is not reproduced

### 1a910162

- repo: epoch-research/LeanOpenProblems-results; commit: cbb7cb657f24157d9ebb7640ec50bd35bad78ad8 (pinned in the claim)
- recipe: not-run; toolchain: None; result: ctl_copy/out/1a910162.a1
- runner job.py sha256: not recorded
- cache_get: not run
- deviation: Nothing is run: the Comparator/SafeVerify check of the LeanOpenProblems harness is not reproduced

### e48b0f68

- repo: epoch-research/LeanOpenProblems-results; commit: cbb7cb657f24157d9ebb7640ec50bd35bad78ad8 (pinned in the claim)
- recipe: not-run; toolchain: None; result: ctl_copy/out/e48b0f68.a1
- runner job.py sha256: not recorded
- cache_get: not run
- deviation: Nothing is run: the Comparator/SafeVerify check of the LeanOpenProblems harness is not reproduced

### 2c4024a3

- repo: KitaKen1/erdos535-equal-pairwise-gcds; commit: e98df24dbb6033eaf4ba4e90153ed12931607a04 (pinned in the claim)
- recipe: not-run; toolchain: None; result: ctl_copy/out/2c4024a3.a1
- runner job.py sha256: not recorded
- cache_get: not run
- deviation: The unconditional proof (README.md:90-100, comparator.yml, frontier.yml, registered-packet.yml) is not reproducible by the runner: it needs a second repository (openai/math@3344da5) patched by verification/openai_packet/install.py, a `lake update`, and a multi-hour build of the OpenAI sunflower development
- deviation: verification/verify.sh (bash) and verification/check_against_fc.py (Python: generates Audit.lean / Comparator challenge files from the pinned FC source and checks the types by rfl) not run
- deviation: Lean Comparator comparison of the three FC declarations (verify.sh:59-81) and the leanchecker replays it runs not done

### dea790e8

- repo: q5m-ai/erdos-193; commit: e5ceac4bf1be27fff297c18be379ae9da4efff83 (chosen by the runner: default-branch head on 2026-12-02T18:31:46Z)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/dea790e8.a1
- runner job.py sha256: not recorded
- cache_get: ran (`lake exe cache get`, exit 0, 100.6 s)
- theorem Hilbert193.erdos193_unconditional in Hilbert193.Continuity: axioms beyond the standard three: none
- theorem Hilbert193.taggedLift_no_three in Hilbert193.Construction: axioms beyond the standard three: none
- theorem Hilbert193.tagged_pair_law in Hilbert193.Construction: axioms beyond the standard three: none
- theorem Hilbert193.gaussian_same_state_pair_law in Hilbert193.Gaussian: axioms beyond the standard three: none
- deviation: `python3 viz/gaussian_walk_demo.py` finite checks (README.md:65-69) not run; README.md:71 says they are not a premise of the theorem
- deviation: .github/workflows/research-checkpoint.yml (Node/C++/Python checks of the separate unit-step follow-up) not run; not this claim

### 41c5162b

- repo: senamakel/conjectures-lean; commit: f34a5482921096c7f0a7c40e43aca1dc21987635 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/41c5162b.a2
- runner job.py sha256: not recorded
- cache_get: ran (`lake exe cache get`, exit 0, 73.9 s)
- theorem SunPi.sun_2_7_i in SunPi.Main: axioms beyond the standard three: none
- theorem SunPi.oeis_A238165_ii in SunPi.Main: axioms beyond the standard three: none
- theorem SunPi.sun_2_14_ii in SunPi.Main: axioms beyond the standard three: SunPi.checkB_ok._native.native_decide.ax_1_1
- theorem SunPi.oeis_A038107_i in SunPi.Main: axioms beyond the standard three: SunPi.checkB_ok._native.native_decide.ax_1_1
- theorem SunPi.sun_2_7_i_nat in SunPi.Main: axioms beyond the standard three: none
- theorem SunPi.sun_2_14_ii_nat in SunPi.Main: axioms beyond the standard three: SunPi.checkB_ok._native.native_decide.ax_1_1

### eab07a6d · comparator.json

- repo: carlostoledo1891/erdos-488-lean; commit: d5aaeda332b14acea4f181bb7aeae1505c590673 (pinned in the claim)
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0; result: ctl_copy/out/eab07a6d.a1
- runner job.py sha256: not recorded
- cache_get: ran (`lake exe cache get`, exit 0, 148.0 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 none (stopped by the runner)
- pass 2 stopped by the runner: true (systemd: Finished with result: success; Main processes terminated with: code=killed/status=TERM)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: the repo's script adds con-ron as a second external kernel (verify-comparator.sh:53-56); pass 2 here adds nanoda 7aa17cf6 only
- deviation: the repo's other checks (leanchecker --fresh, forged-export control, tests/controls) are not run
- deviation: the runner skipped the README's `lake build` step: it ran `lake comparator` straight after the cache step
- deviation: pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record's exit_code 0 is systemd's 'success' for a SIGTERM stop)

### cc6b8387 · comparator.json

- repo: daizisheng/erdos-824; commit: b4b7099bb8ab9c1c7fc61dae18a73cdbe503fe5a (pinned in the claim)
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/cc6b8387.a1
- runner job.py sha256: not recorded
- cache_get: ran (`lake exe cache get`, exit 0, 167.7 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 none (stopped by the runner)
- pass 2 stopped by the runner: true (systemd: Finished with result: success; Main processes terminated with: code=killed/status=TERM)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: the repo's Comparator route is the hosted Palomar pipeline (Lean checker plus bundled NanoDa and con-ron, README.md:79-81); here `lake comparator`, pass 2 adds nanoda 7aa17cf6 only, no con-ron
- deviation: the runner skipped the README's `lake build` step: it ran `lake comparator` straight after the cache step
- deviation: pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record's exit_code 0 is systemd's 'success' for a SIGTERM stop)

### 7231af7e · comparator.json

- repo: Alicienn/erdos-488-lean; commit: 96b5360fc220ef583b0455b9392b21af442f8b06 (pinned in the claim)
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/7231af7e.a1
- runner job.py sha256: not recorded
- cache_get: ran (`lake exe cache get`, exit 0, 162.6 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 none (stopped by the runner)
- pass 2 stopped by the runner: true (systemd: Finished with result: success; Main processes terminated with: code=killed/status=TERM)
- nanoda_pass1_build: nanoda bundled with the toolchain v4.35.0-rc2 (sha256 029631364274…; version not identified); process seen as `nanoda_bin`, exit 0; build per the runner's setting; how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ is the only folder on PATH with one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: the repository never runs Comparator; the run is `lake comparator --config comparator.json` with the toolchain's bundled nanoda_bin in pass 1 (enable_nanoda=true)
- deviation: the repo's leanchecker and CheckAxioms steps are not run
- deviation: the runner skipped the README's `lake build` step: it ran `lake comparator` straight after the cache step
- deviation: pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record's exit_code 0 is systemd's 'success' for a SIGTERM stop)

### ba5a386f

- repo: Felpix-Studios/D19-D21-Kissing; commit: 5cec83161d2ed017ad4f43e359ea691f3f39ebcf (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/ba5a386f.a2
- runner job.py sha256: not recorded
- cache_get: ran (`lake exe cache get`, exit 0, 96.2 s)
- theorem KissingD19D21.kissing_d19 in KissingD19D21.D19: axioms beyond the standard three: KissingD19D21.d19_allPairs._native.native_decide.ax_1_1, KissingD19D21.d19_size._native.native_decide.ax_1_1, KissingD19D21.d19_wellFormed._native.native_decide.ax_1_1
- theorem KissingD19D21.kissing_d21 in KissingD19D21.D21: axioms beyond the standard three: KissingD19D21.d21_allPairs._native.native_decide.ax_1_1, KissingD19D21.d21_size._native.native_decide.ax_1_1, KissingD19D21.d21_wellFormed._native.native_decide.ax_1_1
- deviation: `lake exe dumprays` (README.md:96) is not run: it only rewrites lean/out/*.txt; its comparison partner scripts/compare_with_witness.py is Python
- deviation: Python checks README.md:34-39 not run: scripts/verify_d19_orbits.py, scripts/verify_d21_orbits.py, scripts/check_pairs.py (x3), scripts/compare_with_witness.py

### 26efe65c · comparator.json

- repo: BedrockInstitute/DESTInconsistency; commit: b0c169aa689c090f32eb62eee1e05a872b882b5b (pinned in the claim)
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0-rc2; result: ctl_copy/out/26efe65c.a1
- runner job.py sha256: not recorded
- cache_get: not run (plan says no)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: no Mathlib and no dependencies (lean/lake-manifest.json is empty, README.md:23): `lake exe cache get` is not run (cache_get=false)
- deviation: the repo calls `lake comparator` with the default config path; the runner passes `--config comparator.json` explicitly (same file)
- deviation: the repo's leanchecker steps (README.md:27-28) are not run
- deviation: the runner skipped the README's `lake build` step: it ran `lake comparator` straight after the cache step

### 618d6b2e · comparator.json

- repo: mnn31/erdos-367-palomar; commit: 9f8decc54a5d0697f7b6d6a92c547a429c02cb19 (chosen by the runner: default-branch head on 2026-12-02T18:22:30Z)
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/618d6b2e.a1
- runner job.py sha256: not recorded
- cache_get: ran (`lake exe cache get`, exit 0, 67.4 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 none (stopped by the runner)
- pass 2 stopped by the runner: true (systemd: Finished with result: success; Main processes terminated with: code=killed/status=TERM)
- nanoda_pass1_build: nanoda bundled with the toolchain v4.35.0-rc2 (sha256 029631364274…; version not identified); process seen as `nanoda_bin`, exit 0; build per the runner's setting; how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ is the only folder on PATH with one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: the repo's only Comparator run is the hosted Palomar pipeline (palomar-preflight.yml:13); here `lake comparator --config comparator.json` with the toolchain's built-in Comparator and its bundled nanoda_bin for pass 1 (config has enable_nanoda=true)
- deviation: the runner skipped the README's `lake build` step: it ran `lake comparator` straight after the cache step
- deviation: pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record's exit_code 0 is systemd's 'success' for a SIGTERM stop)

### 20fa3b2a

- repo: ivan-fr/dual-smale-n8; commit: d6102f4fde96a299eff15fcb662fb799918c09e7 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/20fa3b2a.a1
- runner job.py sha256: not recorded
- cache_get: ran (`lake exe cache get`, exit 0, 93.9 s)
- theorem DualSmale.dual_smale_strict_local_minimum in DualSmale.LocalMinimum: axioms beyond the standard three: none
- theorem DualSmale.n_mul_P1Form_shift in DualSmale.LocalMinimum: axioms beyond the standard three: none
- theorem DualSmale.dual_smale_strict_local_minimum_strict in DualSmale.LocalMinimum: axioms beyond the standard three: none
- theorem DualSmale.universal_local_quadratic_lower_bound in DualSmale.LocalMinimum: axioms beyond the standard three: none
- theorem DualSmale.stage0_H8_local_ball in DualSmale.LocalMinimum: axioms beyond the standard three: none
- theorem DualSmale.circle_clique_no_seven in DualSmale.EqualModulusEight: axioms beyond the standard three: none
- theorem DualSmale.dual_smale_real_critical_points_all_n in DualSmale.DegreesUpToSeven: axioms beyond the standard three: none
- theorem DualSmale.sym_multiset_binary_split_cover in DualSmale.IntervalSoundness: axioms beyond the standard three: none
- deviation: CI ci.yml:30-33 shell grep for `sorry|admit|native_decide` not run (the runner reports axioms instead)
- deviation: CI ci.yml:35-38 grep of axioms.log against the standard-axiom allow-list not run as such; the runner's own axiom report covers it
- deviation: README.md:35-38 and CI ci.yml:41-54 Rust certifier (`cargo test --release`, `cargo run --release`) not run: the runner runs only Lean, so the degree-8 covering on which the claim rests is NOT checked
- deviation: Paper (paper/Dual_Smale_Degree_Eight.tex) not built

### c6560518

- repo: ivan-fr/dual-smale-n10; commit: 432fbbcaabd325f67e9206f978d8b9a4808f4c72 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/c6560518.a1
- runner job.py sha256: not recorded
- cache_get: ran (`lake exe cache get`, exit 0, 91.4 s)
- theorem DualSmaleN10.dual_smale_strict_local_minimum in DualSmaleN10.LocalMinimum: axioms beyond the standard three: none
- theorem DualSmaleN10.n_mul_P1Form_shift in DualSmaleN10.LocalMinimum: axioms beyond the standard three: none
- theorem DualSmaleN10.dual_smale_strict_local_minimum_strict in DualSmaleN10.LocalMinimum: axioms beyond the standard three: none
- theorem DualSmaleN10.universal_local_quadratic_lower_bound in DualSmaleN10.LocalMinimum: axioms beyond the standard three: none
- theorem DualSmaleN10.stage0_H10_2_local_ball in DualSmaleN10.LocalMinimum: axioms beyond the standard three: none
- theorem DualSmaleN10.inversion_gws_q2_deg10 in DualSmaleN10.InversionGWS: axioms beyond the standard three: none
- theorem DualSmaleN10.stage1d2_thm2_deg10 in DualSmaleN10.InversionGWS: axioms beyond the standard three: none
- theorem DualSmaleN10.safe_qbox_max_modulus_gws_sound in DualSmaleN10.IntervalSoundness: axioms beyond the standard three: none
- deviation: CI ci.yml:27 shell grep for `sorry|admit|native_decide|axiom ` in the sources not run (the runner reports axioms instead)
- deviation: CI ci.yml:28-29 grep of axioms.log for sorryAx / Lean.ofReduceBool / Lean.trustCompiler not run as such; the runner's own axiom report covers it
- deviation: README.md:60-68 Rust outward-rounded certifier (`cargo test --release`, `cargo run --release`, about 16.6 min) not run: the runner runs only Lean, so the global D^8 covering on which the claim rests is NOT checked
- deviation: README.md:70-74 paper build with tectonic not run

### f68048d4

- repo: daizisheng/erdos-786; commit: 496a7cc69e5d2c5c113e08ca184b706e1dd7d76f (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/f68048d4.a1
- runner job.py sha256: not recorded
- cache_get: ran (`lake exe cache get`, exit 0, 91.9 s)
- theorem Erdos786.erdos_786.parts.i in Erdos786.Final: axioms beyond the standard three: none
- theorem Erdos786.erdos_786.parts.ii in Erdos786.Final: axioms beyond the standard three: none
- theorem Erdos786.main in Erdos786.Main: axioms beyond the standard three: none
- deviation: computations/ (fN_cpsat.py, Rust fn_rs) are not run; they are exact values for N <= 60, not part of the Lean check

### 7cae17bd · comparator/erdos_619.json

- repo: nick-kuhn/erdos-619; commit: 7f65718b8c1019ecc24e6c9a6b04ec4c66a4e26f (pinned in the claim)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.28.0; result: ctl_copy/out/7cae17bd.a1
- runner job.py sha256: not recorded
- cache_get: ran (`lake exe cache get`, exit 0, 106.8 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process seen as `nanoda_bin`, exit 0; the name does not identify the build; build per the runner's setting; how the runner set it: Comparator looks nanoda_bin up on PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 comes after the toolchain's bin/, which batch 1 did not check for a nanoda_bin
- deviation: the repo's script puts lean4export on PATH through a shim dir (check-erdos-619-solution.sh:57-61); the runner passes COMPARATOR_LEAN4EXPORT
- deviation: scripts/AxiomCheck.lean (redundant axiom audit, verify.yml:32-33) is not run

### b8a2d08b

- repo: the-arma-of-owl/kazazi-backbite-asymptotic; commit: 57096f4a034f448ebb54f1287557a8e1d0ea3b06 (chosen by the runner: default-branch head on 2026-12-02T18:22:45Z)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.37.0-rc1; result: ctl_copy/out/b8a2d08b.a1
- runner job.py sha256: not recorded
- cache_get: ran (`lake exe cache get`, exit 0, 182.1 s)
- theorem Kazazi.theorem1_connected in KazaziLean.Thm1.Theorem1: axioms beyond the standard three: none
- theorem Kazazi.theorem1 in KazaziLean.Thm1.Theorem1: axioms beyond the standard three: none
- theorem Kazazi.theorem1_fin_connected in KazaziLean.Thm1.Theorem1: axioms beyond the standard three: none
- theorem Kazazi.lemma3 in KazaziLean.Lemma3: axioms beyond the standard three: none
- deviation: Python / C verifiers elsewhere in the repository (kd/, research/, code/, VERIFICATION.md) cover the finite computations of the paper and are not run; they are not part of the Lean proof of Theorem 1
- deviation: lean-anchored/ (a separate Lean project `ConjLean` for the anchored conjecture, same toolchain) is not built: the claim links lean/

### 9056164e

- repo: DrZhouKarl/KhachiyanEllipsoidConjecture; commit: db91b9742869b6000d925eb0b04126ac6014a3d3 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/9056164e.a1
- runner job.py sha256: not recorded
- cache_get: ran (`lake exe cache get`, exit 0, 192.1 s)
- theorem Khachiyan.t01 in Khachiyan.GeometricBound: axioms beyond the standard three: none
- theorem Khachiyan.sharp_constant in Khachiyan.Sharpness: axioms beyond the standard three: none
- theorem Khachiyan.RankOne.trace_increment_lower_bound in Khachiyan.RankOne: axioms beyond the standard three: none
- theorem Khachiyan.Resolvent.trace_increment_lower_bound in Khachiyan.Resolvent: axioms beyond the standard three: none
- theorem Khachiyan.t03 in Khachiyan.Nonattainment: axioms beyond the standard three: none
- theorem Khachiyan.t04 in Khachiyan.NearEquality: axioms beyond the standard three: none
- theorem Khachiyan.t05 in Khachiyan.CutIterations: axioms beyond the standard three: none
- deviation: scripts/verify.py is not run: it checks dependency revisions, Lean search paths, that the checkout and dependencies are unchanged, requires 'PASS: ...' strings in the outputs and rejects any axiom outside {propext, Classical.choice, Quot.sound} for all 598 audit entries (lean_guide.md:37-40, scripts/verify.py:16,136-160); the runner only reports the raw Lean outputs
- deviation: The optional source-only cold build (`--require-cold`, lean_guide.md:53-55) is not done; the runner uses the Mathlib cache

### 08d567d1 · comparator/config.json

- repo: physical-superintelligence/aaronson-ambainis; commit: 2a6ceaef872ae993708950f951989134084b851a (pinned in the claim)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/08d567d1.a1
- runner job.py sha256: not recorded
- cache_get: ran (`lake exe cache get`, exit 0, 169.7 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: robsimmons/nanoda_lib 68d5ca9; process seen as `nanoda_bin`, exit 0; the name does not identify the build; build per the runner's setting; how the runner set it: Comparator looks nanoda_bin up on PATH; the runner's link tbin-p1/nanoda_bin -> /opt/chk1/bin/nanoda_bin-68d5ca9d comes after the toolchain's bin/, which batch 1 did not check for a nanoda_bin
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process seen as `nanoda_bin`, exit 0; the name does not identify the build; build per the runner's setting; how the runner set it: Comparator looks nanoda_bin up on PATH; the runner's link tbin-p2/nanoda_bin -> /opt/chk1/bin/nanoda_bin-7aa17cf6 comes after the toolchain's bin/, which batch 1 did not check for a nanoda_bin
- deviation: the repo's sandbox self-test scripts/check_sandbox.sh and its five Comparator controls (make comparator-controls) are not run; the runner has its own negative controls per tool setup
- deviation: nanoda: the repository pins https://github.com/robsimmons/nanoda_lib.git 68d5ca9db226849b41a6fff59d796ff19d0a8840 (comparator/PINS.env:12); pass 1 uses that build only if the shipped config enables nanoda; pass 2 uses ammkrn/nanoda_lib 7aa17cf6 as this batch specifies

### 8c30daaa

- repo: beetree/math_erdos_1112; commit: 531f06c6f8d4b432f1cffd43a52f6afcc17d4072 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.27.0; result: ctl_copy/out/8c30daaa.a1
- runner job.py sha256: not recorded
- cache_get: ran (`lake exe cache get`, exit 0, 207.9 s)
- theorem Erdos1112.erdos_1112 in Erdos1112Proof.Final: axioms beyond the standard three: none
- theorem Erdos1112.erdos_1112_existence_bound in Erdos1112Proof.Final: axioms beyond the standard three: none
- theorem Erdos1112.erdos_1112_strong_nonexistence in Erdos1112Proof.Final: axioms beyond the standard three: none
- theorem Erdos1112.erdos_1112_int in Erdos1112Proof.Final: axioms beyond the standard three: none
- theorem Erdos1112.question_iff_questionInt in Erdos1112: axioms beyond the standard three: none
- deviation: paper/scripts/check_axioms.py (verify.yml:41) not run: it requires every #print axioms line of AxiomsCheck.lean and allows only propext/Classical.choice/Quot.sound
- deviation: paper/scripts/check_short_proof.py --max 150 and paper/scripts/check_correspondence.py (README.md:33-34, verify.yml:15-19) and `make -C paper` not run

### f7fba714 · comparator.json

- repo: shaikidris/FirstPassageLinearTransport-Palomar; commit: dcd32c0fa96a58e02b30cd295a1ec724777607a7 (pinned in the claim)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/f7fba714.a1
- runner job.py sha256: not recorded
- cache_get: ran (`lake exe cache get`, exit 0, 105.4 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: robsimmons/nanoda_lib 68d5ca9; process nanoda_bin-68d5 seen, exit 0; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-68d5ca9d
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: scripts/check-submission.sh and validate-formalization.rb are not run
- deviation: the repository calls landrun through its scripts/landrun-wrapper.sh; this runner gives Comparator landrun 5ed4a3db directly, without a wrapper
- deviation: landrun: the repository pins 811cfff51ceaf3d9843708aa6d22e9b84ccac8b4 (scripts/verify-comparator.sh:13); this runner uses landrun 5ed4a3db because this Comparator passes the command to landrun without a `--` in front; landrun 811cfff then swallows the command's own `--` (tested on a chk1 box: `landrun ... echo A -- B` prints `A B`), landrun 5ed4a3db passes it through (prints `A -- B`)
- deviation: nanoda: the repository pins https://github.com/robsimmons/nanoda_lib.git 68d5ca9db226849b41a6fff59d796ff19d0a8840 (scripts/verify-comparator.sh:14, :76); pass 1 uses that build only if the shipped config enables nanoda; pass 2 uses ammkrn/nanoda_lib 7aa17cf6 as this batch specifies

### e3e4cffb

- repo: ericlisg/erdos725partial-lean; commit: 211dd5f28e15c0d3c323f39548bb246c2e18a0d0 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.27.0; result: ctl_copy/out/e3e4cffb.a1
- runner job.py sha256: not recorded
- cache_get: ran (`lake exe cache get`, exit 0, 208.0 s)
- theorem LatinRectangles.main_theorem in LatinRectangles.MainTheorem: axioms beyond the standard three: none
- theorem LatinRectangles.coarse_pointwise_asymptotic_of_sublinear in LatinRectangles.MainTheorem: axioms beyond the standard three: none
- theorem LatinRectangles.uniform_refined_log_bound in LatinRectangles.MainTheorem: axioms beyond the standard three: none
- theorem LatinRectangles.uniform_coarse_log_rate in LatinRectangles.MainTheorem: axioms beyond the standard three: none
- theorem LatinRectangles.uniform_refined_relative_rate in LatinRectangles.MainTheorem: axioms beyond the standard three: none
- theorem LatinRectangles.uniform_coarse_relative_rate in LatinRectangles.MainTheorem: axioms beyond the standard three: none
- deviation: The runner's own build step is plain `lake build`; `--wfail` is applied only through the repo_commands entry `lake build --wfail` (README.md:140, ci.yml:21)
- deviation: Source-level trust-boundary scan (README.md:154-157 rg command; ci.yml:22-40 grep) not run; not a Lean command
- deviation: Example direct module compile `lake env lean ... LatinRectangles/SublinearFixedT.lean` (README.md:146-150) not run; the build already compiles it

### 8d83b0d8

- repo: Hallllllll/erdos36-minimum-overlap-lean4; commit: 06476b584422c4826c092654c80cbdc2c6402eb0 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/8d83b0d8.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 97.0 s)
- theorem Overlap.erdos36_discrete_upper_bound in Overlap.FormalConjecturesBridge: axioms beyond the standard three: none
- theorem Overlap.discrete_upper_bound in Overlap.DiscreteUpper: axioms beyond the standard three: none
- theorem Overlap.whiteBridge in Overlap.DiscreteUpper: axioms beyond the standard three: none
- theorem Overlap.discrete_limsup_le_continuous in Overlap.DiscreteUpper: axioms beyond the standard three: none
- theorem Overlap.witness_supremum_exact in Overlap.Main: axioms beyond the standard three: none
- theorem Overlap.continuous_upper_bound in Overlap.Main: axioms beyond the standard three: none
- theorem Overlap.minimumOverlap_eq_erdos36 in Overlap.FormalConjecturesBridge: axioms beyond the standard three: none
- deviation: README.md:74 / verify.yml:37-41 `bash scripts/check_formal_conjectures.sh` (byte-for-byte comparison of the four Erdos36 definitions against google-deepmind/formal-conjectures@ea8e3e19) not run: shell script that downloads the upstream file
- deviation: README.md:77-78 / verify.yml:14,60 `ulimit -s unlimited` and `LEAN_NUM_THREADS=1` are not applied by the runner; a leanchecker crash (e.g. exit 139 on Overlap.Data) would then be a runner-environment difference, not a proof failure
- deviation: verify.yml:49-56 import-only root module check and verify.yml:66-82 replay-list completeness check (shell) not run
- deviation: verify.yml:89 `diff -u paper/validation/axioms.txt` of the axiom output not run as such (compare the runner's report with README.md:107-130 by hand)
- deviation: README.md:86-87 / verify.yml:91-94 Python verifiers `verify.py` and `audit_verify.py` not run; verify.yml:96-102 `paper/metrics.py --check` and `scripts/generate.py` + git diff not run
- deviation: README.md:90-94 optional full replay `lake env leanchecker --fresh Overlap` (528 s, needs `ulimit -s 131072`) not included

### 673c8205

- repo: aliromman/math; commit: 6316731b7a3707f5a207e0c983188d60c34a20df (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/673c8205.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 96.5 s)
- theorem CFPLogDensity.resolution in conjectures.CFPLogDensity.Solution: axioms beyond the standard three: none
- theorem CFPLogDensity.dense_interval in conjectures.CFPLogDensity.Dense: axioms beyond the standard three: none
- deviation: scripts/verify.py (Python orchestration: git-diff scope selection, import-graph check, `replaying <module>` stdout check) not run; its Lean steps are reproduced as build_targets + theorem-module build + repo_commands (reconstructed from verify.py:127, 164, 169, 177, not quoted verbatim from a README)
- deviation: README asks to run at the merge commit of PR #59 with `--base HEAD^`; the runner checks the CFPLogDensity group at the claim's pinned commit 6316731b instead
- deviation: verify.py:166 full mode (plain `lake build` of all 104 notes, about 3.3 MB of Lean) not run: only ResearchLint:shared and the import closure of conjectures.CFPLogDensity.Solution (which covers all 17 files of the group) are built
- deviation: verify.py:161 fetches only the needed Mathlib modules; the runner's `lake exe cache get` fetches all of Mathlib (no effect on the proof)
- deviation: CI lean.yml:44-47 Python tests scripts/test_verify.py and scripts/test_selection.py not run

### fd566a16 · ComparatorChallenges/J_CompactnessConjecture.json

- repo: openai/ten-proofs; commit: 94bc0feb6a9ff12c7d31d6de640a725c9d43d2b6 (pinned in the claim)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/fd566a16.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 115.4 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 None
- nanoda_pass1_build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: the repo runs Comparator as `lake exe comparator` (the Comparator Lake dependency at v4.32.0 = 07bc4ea4, built with the project toolchain); the runner builds the same commit 07bc4ea4 standalone with its own lean-toolchain and calls it as `lake env COMPARATOR CFG`
- deviation: the repo pins no nanoda and no landrun: pass 1 uses nanoda 7aa17cf6 (the shipped config already has enable_nanoda=true), so pass 2 repeats pass 1 with the same nanoda; landrun is 5ed4a3db (tools.landrun.why)

### f21fa984 · ComparatorChallenges/J_TwoDegenerateGraphs.json

- repo: openai/ten-proofs; commit: 94bc0feb6a9ff12c7d31d6de640a725c9d43d2b6 (pinned in the claim)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/f21fa984.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 105.9 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 None
- nanoda_pass1_build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: the repo runs Comparator as `lake exe comparator` (the Comparator Lake dependency at v4.32.0 = 07bc4ea4, built with the project toolchain); the runner builds the same commit 07bc4ea4 standalone with its own lean-toolchain and calls it as `lake env COMPARATOR CFG`
- deviation: the repo pins no nanoda and no landrun: pass 1 uses nanoda 7aa17cf6 (the shipped config already has enable_nanoda=true), so pass 2 repeats pass 1 with the same nanoda; landrun is 5ed4a3db (tools.landrun.why)

### 194b8006 · ComparatorChallenges/I_MulticolorTriangleRamsey.json

- repo: openai/ten-proofs; commit: 94bc0feb6a9ff12c7d31d6de640a725c9d43d2b6 (pinned in the claim)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/194b8006.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 130.9 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 None
- nanoda_pass1_build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: the repo runs Comparator as `lake exe comparator` (the Comparator Lake dependency at v4.32.0 = 07bc4ea4, built with the project toolchain); the runner builds the same commit 07bc4ea4 standalone with its own lean-toolchain and calls it as `lake env COMPARATOR CFG`
- deviation: the repo pins no nanoda and no landrun: pass 1 uses nanoda 7aa17cf6 (the shipped config already has enable_nanoda=true), so pass 2 repeats pass 1 with the same nanoda; landrun is 5ed4a3db (tools.landrun.why)

### defcee3b

- repo: rishigajjala/erdos-796-lean; commit: 37f72e245ffec2bc31326d2388547f05ab02f13c (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.30.0; result: ctl_copy/out/defcee3b.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 102.2 s)
- theorem Erdos796.erdosProblem796 in Erdos796.FullProof: axioms beyond the standard three: none
- theorem Erdos796.hasSecondOrderConstant in Erdos796.FullProof: axioms beyond the standard three: none
- theorem Erdos796.Gamma_bounds in Erdos796.FullProof: axioms beyond the standard three: none
- theorem Erdos796.mertensM_lt_933_div_1000 in Erdos796.MertensExplicitUpper: axioms beyond the standard three: none
- theorem Erdos796.secondOrderConstant_lt_fifteen in Erdos796.FullProof: axioms beyond the standard three: none
- deviation: scripts/audit.sh itself is not run: its grep for sorry/admit/axiom/unsafe/native_decide/interval_decide (audit.sh:7-12) and its check that exactly seven lines read [propext, Classical.choice, Quot.sound] (audit.sh:23-31) are shell, not Lean
- deviation: CI's lean-action `leanchecker: true` step (lean.yml:30) is not run

### 30374eaf

- repo: donalddellapietra/erdos-327-proof; commit: a7201442f71af90a8e7b930f993c8eec69f685cf (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.33.0-rc1; result: ctl_copy/out/30374eaf.a2
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 1, 51.3 s)
- theorem Erdos327.Analytic.erdos327FullConclusion_unconditional in Erdos327.Analytic.Unconditional: axioms beyond the standard three: none
- theorem Erdos327.Analytic.erdos327Conclusion_unconditional in Erdos327.Analytic.Unconditional: axioms beyond the standard three: none
- theorem Erdos327.Analytic.erdos327SecondConclusion_unconditional in Erdos327.Analytic.SourceFinalSummation: axioms beyond the standard three: none
- deviation: The README axiom audit (lean/README.md:59-66) is a printf pipe into `lake env lean /dev/stdin`, not an argv command; it is not run verbatim, but the runner's own `#print axioms` file covers the same three names
- deviation: Python verifiers paper/supplement/verify_certificate.py and variants/paper/supplement/verify_certificate.py (README.md:100-104) and `make pdf` not run
- deviation: attempt 2: before `lake build` the runner fetches the mathlib commit pinned in lake-manifest.json by its SHA into .lake/packages/mathlib, checks it out and runs `lake exe cache get` again; no other change

### 652a5d95 · Comparator/FiveDisk/comparator.json

- repo: eric-vergo/TDCSG; commit: 16d98d63ab9fd344e82dc123e1ba3c399fa075ff (pinned in the claim)
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/652a5d95.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 111.7 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 none (stopped by the runner)
- pass 2 stopped by the runner: true (systemd: Finished with result: success; Main processes terminated with: code=killed/status=TERM)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: the repo fetches only the imported Mathlib modules (scripts/get-mathlib-cache.sh:4-11 passes them to `lake exe cache get`); the runner runs plain `lake exe cache get` (all of Mathlib)
- deviation: the repo's negative check scripts/check-comparator-negative.sh (two mutated challenges that must be rejected), `lake test` and `lake exe vbp comparator-check` are not run
- deviation: the runner does not run `lake build` before Comparator
- deviation: pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record's exit_code 0 is systemd's 'success' for a SIGTERM stop)

### 03324d45

- repo: google-deepmind/alphaproof-nexus-results; commit: 0647711a71183c1ea492ad60860776617ce1ea88 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.27.0; result: ctl_copy/out/03324d45.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 96.9 s)
- theorem Erdos125.target_theorem_0 in APNOutputs.ErdosProblems.«erdos_125.variants.positive_lower_density»: axioms beyond the standard three: none
- deviation: docgen-action documentation build (lean_action_ci.yml:21) not run
- deviation: NaturalLanguageProofs/*.pdf prose proofs are not checked

### cdbdfbc7

- repo: google-deepmind/alphaproof-nexus-results; commit: 0647711a71183c1ea492ad60860776617ce1ea88 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.27.0; result: ctl_copy/out/cdbdfbc7.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 107.9 s)
- theorem Erdos12.target_theorem_0 in APNOutputs.ErdosProblems.«erdos_12.parts.i»: axioms beyond the standard three: none
- theorem Erdos12.target_theorem_0 in APNOutputs.ErdosProblems.«erdos_12.parts.ii»: axioms beyond the standard three: none
- deviation: docgen-action documentation build (lean_action_ci.yml:21) not run
- deviation: NaturalLanguageProofs/*.pdf prose proofs are not checked

### 9c342bbf

- repo: google-deepmind/alphaproof-nexus-results; commit: 0647711a71183c1ea492ad60860776617ce1ea88 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.27.0; result: ctl_copy/out/9c342bbf.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 96.9 s)
- theorem Erdos138.target_theorem_0 in APNOutputs.ErdosProblems.«erdos_138.variants.difference»: axioms beyond the standard three: none
- deviation: docgen-action documentation build (lean_action_ci.yml:21) not run
- deviation: NaturalLanguageProofs/*.pdf prose proofs are not checked

### c634a891

- repo: google-deepmind/alphaproof-nexus-results; commit: 0647711a71183c1ea492ad60860776617ce1ea88 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.27.0; result: ctl_copy/out/c634a891.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 107.1 s)
- theorem Erdos152.target_theorem_0 in APNOutputs.ErdosProblems.erdos_152: axioms beyond the standard three: none
- deviation: docgen-action documentation build (lean_action_ci.yml:21) not run
- deviation: NaturalLanguageProofs/*.pdf prose proofs are not checked

### ea58be3a

- repo: google-deepmind/alphaproof-nexus-results; commit: 0647711a71183c1ea492ad60860776617ce1ea88 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.27.0; result: ctl_copy/out/ea58be3a.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 96.8 s)
- theorem Erdos741.target_theorem_0 in APNOutputs.ErdosProblems.«erdos_741.parts.i»: axioms beyond the standard three: none
- theorem Erdos741.target_theorem_0 in APNOutputs.ErdosProblems.«erdos_741.parts.ii»: axioms beyond the standard three: none
- deviation: docgen-action documentation build (lean_action_ci.yml:21) not run
- deviation: NaturalLanguageProofs/*.pdf prose proofs are not checked

### 4c03a3ec

- repo: google-deepmind/alphaproof-nexus-results; commit: 0647711a71183c1ea492ad60860776617ce1ea88 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.27.0; result: ctl_copy/out/4c03a3ec.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 92.5 s)
- theorem Erdos846.target_theorem_0 in APNOutputs.ErdosProblems.erdos_846: axioms beyond the standard three: none
- deviation: docgen-action documentation build (lean_action_ci.yml:21) not run
- deviation: NaturalLanguageProofs/*.pdf prose proofs are not checked

### b9300e4d · Submission/MO285151/comparator.json

- repo: g-pichler/bsc-averaging; commit: 288a1d8787c68010534969b53dcf01ba223e085e (pinned in the claim)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.2; result: ctl_copy/out/b9300e4d.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 122.0 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: no Comparator command or pins in the repo: runner defaults for v4.32.2 (no comparator tag v4.32.2, so comparator v4.32.0 = 07bc4ea4; lean4export tag v4.32.2 = 86e4a339)
- deviation: the runner added `enable_nanoda: true`; Comparator v4.32.0 cannot read a config without that key

### 64324e2c · comparator.json

- repo: anthropics/formal-math; commit: 487d55985d80f85f6b749248c513ec43eae38336 (pinned in the claim)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/64324e2c.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 88.0 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: robsimmons/nanoda_lib 68d5ca9; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-68d5ca9d
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: comparator-check.sh:136 forces enable_nanoda=true on a copy of the config; the shipped config already has it, so pass 1 equals the repo's run
- deviation: nanoda: the repository pins https://github.com/robsimmons/nanoda_lib.git 68d5ca9db226849b41a6fff59d796ff19d0a8840 (.github/scripts/comparator-check.sh:30-31 defaults); pass 1 uses that build only if the shipped config enables nanoda; pass 2 uses ammkrn/nanoda_lib 7aa17cf6 as this batch specifies

### f53a9366

- repo: BaoyuZhang747/sharpness-Lean-Rocq; commit: b0af032a5ba8f29364a298969989956de2206683 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.31.0; result: ctl_copy/out/f53a9366.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 88.8 s)
- theorem Sharpness.FusionSystem.V29.diaz_park_conjecture in Sharpness.V29.Main: axioms beyond the standard three: none
- theorem Sharpness.FusionSystem.V29.primeLocal_sharpness in Sharpness.V29.Main: axioms beyond the standard three: none
- theorem Sharpness.FusionSystem.V29.field_sharpness_of_primeLocal in Sharpness.V29.Main: axioms beyond the standard three: none
- theorem Sharpness.FusionSystem.V29.primeField_sharpness in Sharpness.V29.Main: axioms beyond the standard three: none
- theorem Sharpness.FusionSystem.V29.cohomology_acyclic in Sharpness.V29.MainCohomology: axioms beyond the standard three: none
- theorem Sharpness.FusionSystem.diaz_park_conjecture in Sharpness.Manuscript.MainDeductions: axioms beyond the standard three: none
- theorem Sharpness.FusionSystem.V28.rightKanCohomology_positive_isZero in Sharpness.V28.RightKanCohomology: axioms beyond the standard three: none
- theorem Sharpness.FusionSystem.CentricLinkingSystem.BLO_centralizer_decomposition_sharp in Sharpness.BLO.BLOEdgeSharpness: axioms beyond the standard three: none
- deviation: README.md:44-46 `python -I -B scripts/check_sources.py` (SHA-256 / inventory check of the 2,205 proof files) not run
- deviation: REPRODUCE.md:50-81 Rocq build (1,248 modules, Rocq 9.1.0 + MathComp) not run: the Rocq half of the claim is NOT checked

### e482c783

- repo: snorin239/LinearHadwiger; commit: 9ef0db5fbaba0c4bc15248b9ea83933c262559c1 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.32.1; result: ctl_copy/out/e482c783.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 116.4 s)
- theorem HadwigerLean.Deduction.theorem1_mathlib_proved in HadwigerLean.Deduction.UnconditionalTheorem1: axioms beyond the standard three: none
- theorem HadwigerLean.Deduction.theorem1_proved in HadwigerLean.Deduction.UnconditionalTheorem1: axioms beyond the standard three: none
- theorem HadwigerLean.Deduction.theorem4_proved in HadwigerLean.Deduction.Theorem4Proof: axioms beyond the standard three: none
- theorem HadwigerLean.Deduction.corollary24_proved in HadwigerLean.Deduction.Corollary24Complete: axioms beyond the standard three: none
- deviation: CI linux.yml:17-20 and :29-33 fresh-checkout and post-build `git status --porcelain` cleanliness checks not run

### 5734203d · comparator.json

- repo: shaikidris/gallai-two-exception; commit: 5f4130a2e14b836cfaa86cad6ae59beb9768b9ea (pinned in the claim)
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc3; result: ctl_copy/out/5734203d.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 82.4 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 none (stopped by the runner)
- pass 2 stopped by the runner: true (systemd: Finished with result: success; Main processes terminated with: code=killed/status=TERM)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: the repo gives no local commands; its only Comparator route is the hosted Palomar rehearsal
- deviation: the runner ran no `lake build` before `lake comparator`
- deviation: pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record's exit_code 0 is systemd's 'success' for a SIGTERM stop)

### 108d223e · comparator.json

- repo: anthropics/formal-math; commit: 487d55985d80f85f6b749248c513ec43eae38336 (pinned in the claim)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/108d223e.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 89.4 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: robsimmons/nanoda_lib 68d5ca9; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-68d5ca9d
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: comparator-check.sh:136 forces enable_nanoda=true on a copy; the shipped config already has it, so pass 1 equals the repo's run
- deviation: nanoda: the repository pins https://github.com/robsimmons/nanoda_lib.git 68d5ca9db226849b41a6fff59d796ff19d0a8840 (.github/scripts/comparator-check.sh:30-31 defaults); pass 1 uses that build only if the shipped config enables nanoda; pass 2 uses ammkrn/nanoda_lib 7aa17cf6 as this batch specifies

### 4600bb41 · Comparator/comparator.json

- repo: AxiomMath/CollatzPositiveDensity; commit: c2e1f71e5ac8f54292d633cda70d23853c4e2c42 (pinned in the claim)
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/4600bb41.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 75.2 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 none (stopped by the runner)
- pass 2 stopped by the runner: true (systemd: Finished with result: success; Main processes terminated with: code=killed/status=TERM)
- nanoda_pass1_build: nanoda bundled with the toolchain v4.35.0-rc2 (sha256 029631364274…; version not identified); process seen as `nanoda_bin`; build per the runner's setting; how the runner set it: lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ is the only folder on PATH with one
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: toolchain >= v4.35.0-rc2: the run is `lake comparator --config Comparator/comparator.json` with the toolchain's bundled nanoda_bin, not the standalone comparator the README describes (no version given)
- deviation: the runner ran no `lake build` before `lake comparator`
- deviation: pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code (the step record's exit_code 0 is systemd's 'success' for a SIGTERM stop)

### e930e09e

- repo: chreia/erdos-522; commit: c261d2e4754f4eacf7548f4cde346199dede6454 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.34.0; result: ctl_copy/out/e930e09e.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 89.8 s)
- theorem Erdos522.erdos_522 in Erdos522.Probability.RademacherZeroDistribution: axioms beyond the standard three: none
- theorem FormalConjectures.Erdos522Mirror.erdos_522 in Erdos522.Bridge.FormalConjectures: axioms beyond the standard three: none
- theorem Fluctuations.erdos_522_any_coupling in Fluctuations.SignsAnyCoupling: axioms beyond the standard three: none
- theorem Erdos522.ae_rademacher_radial_rate_one_div_thirty_four_log_seven_halves in Erdos522.Probability.RademacherRadialRateAt: axioms beyond the standard three: none
- theorem Fluctuations.mainA in Fluctuations.Framework: axioms beyond the standard three: none
- theorem Fluctuations.mainB in Fluctuations.Gaussian: axioms beyond the standard three: none
- theorem Fluctuations.mainD in Fluctuations.NonUniversality: axioms beyond the standard three: none
- theorem Fluctuations.signVariance in Fluctuations.SignVariance: axioms beyond the standard three: none
- deviation: CI lean.yml:23 build flag `--wfail` not passed by the runner (lakefile.toml already sets warningAsError = true for the package)
- deviation: Erdos522Web.lean at the repository root (3.2 MB single-file web-editor version, README.md:69) not checked; it is outside the lean/ project
- deviation: data/ (certified counts of Appendix A) not checked

### d100a47d · comparator.json

- repo: shaikidris/CollatzConvergencePositiveDensity; commit: f805c8c65c472f7e0761bb141e0e1d743262de55 (pinned in the claim)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0; result: ctl_copy/out/d100a47d.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 87.8 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 None
- nanoda_pass1_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: the repo's Comparator route is the hosted Palomar pipeline only; here standalone comparator with the runner defaults for v4.33.0 (comparator 3927ad38, lean4export 15f6055e)

### 3f7dfb71 · ComparatorChallenges/D_NonSoficGroup.json

- repo: openai/ten-proofs; commit: 94bc0feb6a9ff12c7d31d6de640a725c9d43d2b6 (pinned in the claim)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/3f7dfb71.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 93.6 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 None
- nanoda_pass1_build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: the repo runs Comparator as `lake exe comparator` (the Comparator Lake dependency at v4.32.0 = 07bc4ea4, built with the project toolchain); the runner builds the same commit 07bc4ea4 standalone with its own lean-toolchain and calls it as `lake env COMPARATOR CFG`
- deviation: the repo pins no nanoda and no landrun: pass 1 uses nanoda 7aa17cf6 (the shipped config already has enable_nanoda=true), so pass 2 repeats pass 1 with the same nanoda; landrun is 5ed4a3db (tools.landrun.why)

### f6840efd · ComparatorChallenges/E_ConnesRigidity.json

- repo: openai/ten-proofs; commit: 94bc0feb6a9ff12c7d31d6de640a725c9d43d2b6 (pinned in the claim)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/f6840efd.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 93.9 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 None
- nanoda_pass1_build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: the repo runs Comparator as `lake exe comparator` (the Comparator Lake dependency at v4.32.0 = 07bc4ea4, built with the project toolchain); the runner builds the same commit 07bc4ea4 standalone with its own lean-toolchain and calls it as `lake env COMPARATOR CFG`
- deviation: the repo pins no nanoda and no landrun: pass 1 uses nanoda 7aa17cf6 (the shipped config already has enable_nanoda=true), so pass 2 repeats pass 1 with the same nanoda; landrun is 5ed4a3db (tools.landrun.why)

### bee17df5 · ComparatorChallenges/F_EhrhartVolumeInequality.json

- repo: openai/ten-proofs; commit: 94bc0feb6a9ff12c7d31d6de640a725c9d43d2b6 (pinned in the claim)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/bee17df5.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 99.8 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 None
- nanoda_pass1_build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: the repo runs Comparator as `lake exe comparator` (the Comparator Lake dependency at v4.32.0 = 07bc4ea4, built with the project toolchain); the runner builds the same commit 07bc4ea4 standalone with its own lean-toolchain and calls it as `lake env COMPARATOR CFG`
- deviation: the repo pins no nanoda and no landrun: pass 1 uses nanoda 7aa17cf6 (the shipped config already has enable_nanoda=true), so pass 2 repeats pass 1 with the same nanoda; landrun is 5ed4a3db (tools.landrun.why)

### 1c146bc0 · comparator.json

- repo: anthropics/formal-math; commit: 6bb031d7ecd6f25331359cd20e5d4333f389da9b (chosen by the runner: default-branch head on 2026-12-02T18:33:56Z)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.0-rc2; result: ctl_copy/out/1c146bc0.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 92.5 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: robsimmons/nanoda_lib 68d5ca9; process nanoda_bin-68d5 seen, exit 0; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-68d5ca9d
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: the project script runs landrun through scripts/landrun-wrapper.sh (verify-comparator.sh:102-105); the runner gives Comparator landrun 811cfff directly
- deviation: nanoda: the repository pins https://github.com/robsimmons/nanoda_lib.git 68d5ca9db226849b41a6fff59d796ff19d0a8840 (zeta23/scripts/verify-comparator.sh:30, :92); pass 1 uses that build only if the shipped config enables nanoda; pass 2 uses ammkrn/nanoda_lib 7aa17cf6 as this batch specifies

### 34c00736

- repo: MikhailLevit1987/icosahedron-rational-faces; commit: f2539dbc4000b5168711fa2155bf1d13a2bf2a33 (pinned in the claim)
- recipe: build-axioms; toolchain: leanprover/lean4:v4.34.0-rc2; result: ctl_copy/out/34c00736.a2
- runner job.py sha256: not recorded
- cache_get: ran (`lake exe cache get`, exit 0, 84.2 s)
- theorem Icosahedron.no_rational_point_on_every_face in Icosahedron.Main: axioms beyond the standard three: none
- theorem Icosahedron.separation in Icosahedron.Separation: axioms beyond the standard three: none
- theorem Icosahedron.reduction in Icosahedron.Reduction: axioms beyond the standard three: none
- deviation: tools/check_faces.py (Python check that faceIdx lists exactly the 20 faces) not run
- deviation: verification/ (a prompt for checking that the Lean statement matches the theorem) not used

### c2e49398 · comparator/main.json

- repo: openai/PrimeGaps186; commit: 61340d0b74163003b32756bb16e91d9209a5e330 (pinned in the claim)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.0-rc2; result: ctl_copy/out/c2e49398.a2
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 90.4 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: PrimeGap186.kloosterman2_correlation_bound, PrimeGap186.kloosterman3_bound, PrimeGap186.physical_integral_bounds (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 None
- nanoda_pass1_build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: the repo runs Comparator as a Lake exe of the project; the runner builds comparator 19e111e2 standalone with its own lean-toolchain
- deviation: the repo pins no nanoda and no landrun: pass 1 uses nanoda 7aa17cf6 (enable_nanoda=true), so pass 2 repeats pass 1
- deviation: the Python numerical certificate (README.md:76-93) is not run

### 65b41c46 · comparator.json

- repo: Asad-Shahab/erdos-809-lean; commit: 78c7f1a3b0476312576f868a45f02997dd4182cf (pinned in the claim)
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc2; result: ctl_copy/out/65b41c46.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 63.4 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 2
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=2)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: the repo's script always adds the bundled nanoda_bin and con-ron as external kernels (verify-comparator.sh:21-25); pass 1 here runs the shipped config (Lean kernel only), pass 2 adds nanoda 7aa17cf6 only, no con-ron
- deviation: the repo's Python certificate verifier (README.md:116-134) is not run
- deviation: the runner ran no `lake build` before `lake comparator`

### 2d93eaa1 · ComparatorChallenges/NavierStokes.json

- repo: openai/NavierStokesAndEuler; commit: f9e8bc5b38b6e212696e8a30e3e91517af887bbd (pinned in the claim)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.0-rc2; result: ctl_copy/out/2d93eaa1.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 89.7 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 None
- nanoda_pass1_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: the repo runs Comparator as a Lake exe of the project (built with the project toolchain); the runner builds comparator 19e111e2 standalone with its own lean-toolchain
- deviation: the repo pins no nanoda and no landrun: pass 1 uses nanoda 7aa17cf6 (config has enable_nanoda=true), so pass 2 repeats pass 1; landrun is the runner's 811cfff

### e96caf1c · comparator.json

- repo: tristanbuckmaster/navier-stokes; commit: ad53419de079eb8f95f60313473374624a348546 (pinned in the claim)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/e96caf1c.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 88.4 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: the repo gives no Comparator command or tool pins: comparator and lean4export are the runner's defaults for v4.33.1 (no v4.33.1 tag of either: v4.33.0 = comparator 3927ad38, lean4export 15f6055e)
- deviation: all six configs have enable_nanoda=false, so pass 1 is Lean kernel only
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### e96caf1c · comparator-certificate.json

- repo: tristanbuckmaster/navier-stokes; commit: ad53419de079eb8f95f60313473374624a348546 (pinned in the claim)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/e96caf1c.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 88.4 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: the repo gives no Comparator command or tool pins: comparator and lean4export are the runner's defaults for v4.33.1 (no v4.33.1 tag of either: v4.33.0 = comparator 3927ad38, lean4export 15f6055e)
- deviation: all six configs have enable_nanoda=false, so pass 1 is Lean kernel only
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### e96caf1c · comparator-cell-layer.json

- repo: tristanbuckmaster/navier-stokes; commit: ad53419de079eb8f95f60313473374624a348546 (pinned in the claim)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.33.1; result: ctl_copy/out/e96caf1c.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 88.4 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen, exit 0; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: the repo gives no Comparator command or tool pins: comparator and lean4export are the runner's defaults for v4.33.1 (no v4.33.1 tag of either: v4.33.0 = comparator 3927ad38, lean4export 15f6055e)
- deviation: all six configs have enable_nanoda=false, so pass 1 is Lean kernel only
- deviation: several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: configs after the first find the modules the earlier Comparator runs built (Comparator's assumption 2 holds strictly only for the first config)

### d3ec0e79 · comparator-paper1.json

- repo: anthropics/formal-math; commit: 487d55985d80f85f6b749248c513ec43eae38336 (pinned in the claim)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.34.1; result: ctl_copy/out/d3ec0e79.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 69.2 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 0
- pass 2 stopped by the runner: false (systemd: Finished with result: success; Main processes terminated with: code=exited/status=0)
- nanoda_pass1_build: ammkrn/nanoda_lib 0da9f98; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-0da9f98f
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: the repo checks all three lattices configs in one CI run (comparator-check.sh:61); only comparator-paper1.json is run here
- deviation: comparator-check.sh:131-136 rejects configs whose permitted_axioms exceed the standard three and forces enable_nanoda=true; the shipped config already satisfies both, so pass 1 equals the repo's run
- deviation: the runner always uses landrun 811cfff (same as the repo default)
- deviation: nanoda: the repository pins https://github.com/ammkrn/nanoda_lib.git 0da9f98feadd3a0a2ef4b3dbcf52a298a6fef929 (.github/pins/lattices.env:4-6 ('nanoda_lib 0.4.32')); pass 1 uses that build only if the shipped config enables nanoda; pass 2 uses ammkrn/nanoda_lib 7aa17cf6 as this batch specifies

### eafe1f38 · comparator.json

- repo: AxiomMath/DedekindZetaZeroFree; commit: 15f9d0d31f2336fbc38f8c111e8d3b46e337bfe4 (pinned in the claim)
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.36.0; result: ctl_copy/out/eafe1f38.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 95.8 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 None
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: the runner skipped the README's `lake build` step: it ran `lake comparator` straight after the cache step

### f4848367 · comparator.json

- repo: AxiomMath/BandMatrixQUE; commit: ad59520033d1ed202d582b256232d5ead86fa735 (pinned in the claim)
- recipe: lake-comparator; toolchain: leanprover/lean4:v4.35.0-rc3; result: ctl_copy/out/f4848367.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 84.5 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 0; pass 2 2
- pass 2 stopped by the runner: false (systemd: Finished with result: exit-code; Main processes terminated with: code=exited/status=2)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process not seen in the step record; build per the runner's setting; how the runner set it: lake comparator: external kernel `nanoda` = /opt/chk1/bin/nanoda_bin-7aa17cf6 (absolute path)
- deviation: toolchain >= v4.35.0-rc2, so the recipe is the toolchain's `lake comparator --config comparator.json` (bwrap), not the standalone comparator v4.35.0-rc3 + landrun the repo used; a standalone run at fd5d5bcf (= tag v4.35.0-rc3) with lean4export v4.35.0-rc3 (66f1fb4b) would match the repo exactly
- deviation: the runner skipped the README's `lake build` step: it ran `lake comparator` straight after the cache step

### 4c1fd0ee · comparator.json

- repo: yang-mills-group/OpenAI-YM-20261028; commit: 3456e5e75cf8d4cd558955a5c7638fba2d68f464 (pinned in the claim)
- recipe: standalone-comparator; toolchain: leanprover/lean4:v4.32.0; result: ctl_copy/out/4c1fd0ee.a1
- runner job.py sha256: 1b23ed04c8b0bba14927acde00c75399af9c26d929e68559f27969b2eb085aec
- cache_get: ran (`lake exe cache get`, exit 0, 88.2 s)
- permitted axioms beyond propext, Quot.sound, Classical.choice: none (read from: prep copy of the shipped config (SHA-256 matches the box's record))
- Comparator exit: pass 1 1; pass 2 none (killed for memory)
- pass 2 stopped by the runner: false (systemd: Finished with result: oom-kill; Main processes terminated with: code=killed/status=TERM)
- nanoda_7aa17cf6_build: ammkrn/nanoda_lib 7aa17cf6; process nanoda_bin-7aa1 seen; how the runner set it: COMPARATOR_NANODA=/opt/chk1/bin/nanoda_bin-7aa17cf6
- deviation: the repository's own verification is VerifyJoint.lean / Verify.lean (its own Lean scripts that compare types, audit axioms and replay declarations); its 'COMPARATOR_PASS' lines (verification/build.log, verification/su2-check.log) come from verification/Comparator.lean, not from leanprover/comparator. Here leanprover/comparator runs on comparator.json with the runner defaults for v4.32.0 (comparator 07bc4ea4, lean4export 4e791520)
- deviation: VerifyJoint.lean, Usage.lean and CompactCheck.lean are not run
- deviation: the runner added `enable_nanoda: true`; Comparator v4.32.0 cannot read a config without that key

