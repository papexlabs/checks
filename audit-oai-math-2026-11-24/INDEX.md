# INDEX: supplement to "Re-run of nine openai/math Lean checks of 23–24 November 2026"

Written 3 December 2026 from the files in this folder. Paths are relative to this folder. All times are UTC. "kB" is GNU time's "kbytes", which are KiB (1,024 bytes). `file:N` means line N of that file.

## Notes on units and counting

- **Memory.** The logs give GNU time's "maximum resident set size" in kB, which are KiB. The record's text gives GiB (kB ÷ 1,048,576). In November this is the peak over the whole process tree of a run, build processes included; the logs do not say which process reached it.
- **Hours for the two long Lean runs.** VPVNP: 48 h 32 min 38 s counted from the end of the build, 49 h 13 min 24 s from the start of the Comparator run. MultitapeWeakETH: 80 h 14 min 51 s after the build, 80 h 52 min 16 s from the start.
- **nanoda's own time** is recorded separately only in December (`nanoda_seconds` in `results.txt`, and process accounting in `.result`). For MultitapeWeakETH the two give 942 s and 943.1 s.
- **"Exit 137 at 242 GiB".** The November log records exit status 137 and a peak of 253,808,492 kB on a machine logged with `mem=247G`. It contains no out-of-memory message from the operating system.

## (a) Layout and file kinds

The supplement has three run sets: the first machine (`round1-3/`), the fleet (`fleet/`) and the December runs (`december/`).

- **`round1-3/` (first machine, 25 November, one m7g.16xlarge, `box.txt`).**
  - The scripts for rounds 1 to 4 are `box_run.sh` (round 1) and `box_round2.sh`, `box_round3.sh` and `box_round4.sh`. `ud.sh` is the boot script with the hard stop. `sync_loop.sh` and `sync_loop.log` are the Mac-side pull.
  - `out/progress.log` holds one line per event: R1 to R4 starts, RUN and DONE lines, and prebuild results.
  - `out/results.txt` (round 1), `results2.txt` (R2) and `results3.txt` (R3) hold one line per finished run: `rc`, `okay`, `seconds`, `maxrss_kb`.
  - There is one Comparator log per run, `<Challenge>.<published|nanoda>[.r2|.r3].log`. It holds the Comparator output followed by the GNU `time -v` block.
  - The rest of `out/` holds the nanoda configs (`*.nanoda.json`), the `challenge-sha256.txt` hash list, the tool build logs (`build-*.log`), and the R2 setup logs (`r2-lake-update.log`, `r2-patches.txt`, `r2-ffi-build.log`, `r2-cache-get.log`).
- **`fleet/` (26–30 November).**
  - Controller: `controller.sh`, `controller.log`, `budget.py`, `deadline.epoch` and `BUDGET.STOP`.
  - Per-box scripts: `launch_one.sh`, `ud_<role>.sh`, `box_job.sh`, `bigstack.sh` (nanoda with `ulimit -s unlimited`) and `rerun.sh` (VPVNP nanoda repeat).
  - Output goes to `out/<role>/` for the last attempt of a role and `out/<role>.attemptN/` for earlier attempts. Each folder has `progress.log`, `results.txt`, the per-run Comparator logs, `challenge-sha256.txt`, `build-*.log`, `lake-update.log`, `patches.txt`, `cache-get.log`, `ffi-build.log`, `extern-libs.txt` and `lake-manifest.before.json`. Some also have `NOTES.txt` or `STOPPED.txt`.
  - **Warning: stale copies.** The Mac-side pull used `rsync` without `--delete` (`fleet-mac-side/mac.sh:42`), so some final `out/<role>/` folders hold files from earlier attempts:
    - `out/vpvnp/results.txt`, `VPVNP.nanoda-rerun.log` and `rerun.out` are byte-identical to those in `vpvnp.attempt3`. Attempt 8 never ran them.
    - `out/eth/LinearProgramming.nanoda-bigstack.log`, `MultitapeWeakETH.nanoda-bigstack.log` and `NOTES.txt` are identical to those in `eth.attempt3`.
    - `out/hier/` is `hier.attempt3` plus `JOB.DONE` and `STOPPED.txt`.
- **`december/` (2–3 December).**
  - Scripts and controller files: `controller.sh`, `controller.log`, `launch_one.sh`, `box_main.sh`, `run_cmp.sh`, `make_controls.py`, `pacct.py`, `budget.py` and `deadline.epoch`. The toy control sources are in `controls/*.lean`.
  - `out/negctl.a1/` holds the negative controls, and `out/nanoda.a1/`, `nanoda.a2/` and `nanoda.a3/` hold the current-nanoda attempts.
  - Each run has these files:
    - `<label>.log`: Comparator output plus GNU time.
    - `.result`: a summary with the command, config and challenge/solution SHA-256, the verdict lines, the exit status of each process from process accounting, and the export size and hash.
    - `.phases`: timestamped stages.
    - `.mem` and `.memseries`: peak RSS per process, sampled every 2 s.
    - `.json`: the config used.
    - `.nanoda-config.json`, for some runs.
  - Each box folder also has `versions.txt`, `challenge-sha256.txt`, `ENDED.txt` (the EC2 termination reason) and `progress.log`.
  - `negctl.a1/controls/` has `manifest.txt`, `diffs.txt` and `configs/`.
- **`fleet-mac-side/` and `december-mac-side/`.** Mac-side launch, pull and teardown scripts.
- **`INDEX.md`** (this file), **`READING-NOTES.md`** (the reading of the nine statements next to their papers) and **`SEARCHES.md`** (the queries used to look for earlier public checks).
- **`SHA256SUMS`.** One line per file of the supplement.

## (b) Results table and December statements, cell by cell

Paths are under `round1-3/out/`, `fleet/out/` or `december/out/` as written.

| Cell | Text of the record | Evidence: file:line, key fields | Raw value | Check |
|---|---|---|---|---|
| Hirsch, Lean kernel | accepts | `round1-3/out/Hirsch.published.log:206` "Lean default kernel accepts the solution", `:207` "Your solution is okay!"; `results.txt:1` rc=0 okay=1 | — | matches |
| Hirsch, nanoda | accepts | `round1-3/out/Hirsch.nanoda.log:48` "nanoda kernel accepts the solution"; `results.txt:2` | — | matches |
| Hirsch, Lean run | 8 min, 3.2 GiB | `round1-3/out/results.txt:1` seconds=483 maxrss_kb=3336984; `Hirsch.published.log:212` 8:03.47, `:217` | 483 s; 3,336,984 kB | time matches |
| Hirsch, nanoda run | 2 min | `round1-3/out/results.txt:2` seconds=124; `Hirsch.nanoda.log:56` 2:03.85 | 124 s | matches |
| MatrixExponent, Lean | accepts | `round1-3/out/MatrixExponent.published.log:640`, `:641`; `results.txt:5` | — | matches |
| MatrixExponent, nanoda | accepts | `round1-3/out/MatrixExponent.nanoda.log:49`; `results.txt:6` | — | matches |
| MatrixExponent, Lean run | 21 min, 8.5 GiB | `round1-3/out/results.txt:5` seconds=1271 maxrss_kb=8933044; log `:646` 21:10.96, `:651` | 1,271 s; 8,933,044 kB | time matches |
| MatrixExponent, nanoda run | 33 min | `round1-3/out/results.txt:6` seconds=1960; log `:57` 32:40.01 | 1,960 s | matches |
| LinearProgramming, Lean | accepts | `round1-3/out/LinearProgramming.published.r2.log:357`, `:358`; `results2.txt:1` rc=0 okay=1 | — | matches. The Lean kernel also accepts in the R2 nanoda run (`LinearProgramming.nanoda.r2.log:94`) |
| LinearProgramming, nanoda | no answer: exit 137 at 242 GiB on a 247 GiB machine; with an unlimited stack, a panic at an index conversion | `round1-3/out/LinearProgramming.nanoda.r2.log:92` "nanoda kernel rejected the solution", `:95` "uncaught exception: nanoda exited with 137", `:106` 253808492; `results2.txt:2` rc=1 okay=0. Larger stack: `fleet/out/eth.attempt3/LinearProgramming.nanoda-bigstack.log:1931` "thread 'main' (161481) panicked at src/util.rs:54:40:", `:1934`; `eth.attempt3/progress.log:27` "TryFromIntError(PosOverflow)"; `results.txt:3` verdict=crash-panic | 253,808,492 kB = 242.05 GiB | matches |
| LinearProgramming, Lean run | 11 min, 8.1 GiB | `round1-3/out/results2.txt:1` seconds=667 maxrss_kb=8450244; log `:363` 11:07.26, `:368` | 667 s; 8,450,244 kB | time matches |
| LinearProgramming, nanoda run | 49 and 52 min until the crash | `round1-3/out/results2.txt:2` seconds=2928 (log `:101` 48:48.34); `fleet/out/eth.attempt3/results.txt:3` seconds=3125 (`progress.log:25`–`:26`, 23:17:34 to 00:09:39) | 2,928 s; 3,125 s | matches |
| NearSquareRootMultiplication, Lean | accepts | `round1-3/out/NearSquareRootMultiplication.published.r3.log:1101`, `:1102`; `results3.txt:1` | — | matches |
| NearSquareRootMultiplication, nanoda | accepts twice, on two machines | `fleet/out/eth.attempt3/NearSquareRootMultiplication.nanoda.log:92` (r8g.12xlarge); `fleet/out/eth/NearSquareRootMultiplication.nanoda.log:92` (attempt 4, r7g.12xlarge) | — | matches |
| NearSquareRootMultiplication, Lean run | 40 min, 9.5 GiB | `round1-3/out/results3.txt:1` seconds=2425 maxrss_kb=10008160; log `:1107` 40:24.77, `:1112` | 2,425 s; 10,008,160 kB | time matches |
| NearSquareRootMultiplication, nanoda run | 23 and 28 min | `fleet/out/eth.attempt3/results.txt:1` seconds=1389 (log `:100` 23:08.72); `fleet/out/eth/results.txt:1` seconds=1704 (log `:100` 28:23.54) | 1,389 s; 1,704 s | matches |
| Sunflower, Lean | accepts | `fleet/out/sunflower/Sunflower.published.log:7408`, `:7409`; `results.txt:1` rc=0 okay=1 | — | matches |
| Sunflower, nanoda | accepts with an unlimited stack; overflow at the default stack | `fleet/out/sunflower/Sunflower.nanoda-bigstack.log:95` accepts; `progress.log:23`–`:24`. Default: `Sunflower.nanoda.log:96` "thread 'main' (151003) has overflowed its stack", `:98` rejected, `:101` "nanoda exited with 134"; `results.txt:2` rc=1 | — | matches |
| Sunflower, Lean run | 21.8 h (build 4.5 h), 29.4 GiB | `fleet/out/sunflower/results.txt:1` seconds=78420 maxrss_kb=30805908; log `:7414` 21:46:59; build `progress.log:14` 12:18:06 to `:15` 16:44:56 | 78,420 s = 21.78 h; build 4 h 26 min 50 s | time matches |
| Sunflower, nanoda run | 19.7 h | `fleet/out/sunflower/results.txt:3` seconds=71087 (`progress.log:18` 19:40:46 to `:24` 15:25:33 on 27 Nov) | 71,087 s = 19.75 h | matches |
| ExactFourier, Lean | accepts | `fleet/out/fourier/ExactFourier.published.log:8294`, `:8295`; `results.txt:1` | — | matches |
| ExactFourier, nanoda | as Sunflower | `fleet/out/fourier/ExactFourier.nanoda-bigstack.log:97` accepts; `progress.log:23`–`:24`. Default: `ExactFourier.nanoda.log:98` "thread 'main' (166340) has overflowed its stack", `:100`, `:103` "nanoda exited with 134" | — | matches |
| ExactFourier, Lean run | 22.0 h (build 4.5 h), 29.4 GiB | `fleet/out/fourier/results.txt:1` seconds=79353 maxrss_kb=30810056; log `:8300` 22:02:32; build `progress.log:14` 12:25:59 to `:15` 16:55:09 | 79,353 s = 22.04 h; build 4 h 29 min 10 s | time matches |
| ExactFourier, nanoda run | 20.6 h | `fleet/out/fourier/results.txt:3` seconds=74028 (`progress.log:18` 19:40:54 to `:24` 16:14:42) | 74,028 s = 20.56 h | matches |
| VPVNP, Lean | no answer 48.5 h after the build; machine lost | `fleet/out/vpvnp.attempt3/VPVNP.published.log` ends at `:3335` "Build completed successfully (12173 jobs)" with no verdict; `progress.log:14` RUN 12:24:41 on 26 Nov, `:15` build finished 13:05:27; `fleet/controller.log:55` "2026-11-28T13:38:05Z vpvnp box gone (state shutting-down)" | 48 h 32 min 38 s after the build; 49 h 13 min 24 s after the start | matches, counted from the build; no reason recorded for the loss |
| VPVNP, nanoda | accepts | `fleet/out/vpvnp.attempt3/VPVNP.nanoda-rerun.log:91`; `results.txt:2` verdict=accepts | — | matches |
| VPVNP, Lean run | not finished | as above | — | matches |
| VPVNP, nanoda run | 16 min | `fleet/out/vpvnp.attempt3/results.txt:2` seconds=966 (`progress.log:20` 19:20:29 to `:22` 19:36:35 on 27 Nov). The first nanoda pass timed out: `results.txt:1` rc=124 seconds=108000 (`progress.log:18`) | 966 s | matches |
| MultitapeWeakETH, Lean | no answer 80 h after the build; machine lost | `fleet/out/eth.attempt3/MultitapeWeakETH.published.log` ends at `:5722` "Build completed successfully (14560 jobs)"; `progress.log:14` RUN 12:16:16 on 26 Nov, `:15` build finished 12:53:41; `fleet/controller.log:67` "2026-11-29T21:08:32Z eth box gone (state terminated)" | 80 h 52 min 16 s from the start; 80 h 14 min 51 s after the build | matches; no reason recorded for the loss |
| MultitapeWeakETH, nanoda | no answer: stack overflow; with an unlimited stack, a panic at an index conversion after 3.5 h | `fleet/out/eth.attempt3/MultitapeWeakETH.nanoda.log:93` "thread 'main' (115956) has overflowed its stack" (no "rejected" line; `progress.log:29`–`:30` stopped by hand, 86,071 s). Unlimited stack: `MultitapeWeakETH.nanoda-bigstack.log:93` "thread 'main' (123269) panicked at src/util.rs:54:40:", `:96`; `NOTES.txt` | — | matches |
| MultitapeWeakETH, Lean run | not finished | — | — | matches |
| MultitapeWeakETH, nanoda run | 3.5 h until the crash | `fleet/out/eth.attempt3/results.txt:2` seconds=12456 (`progress.log:22` 19:41:03 to `:24` 23:08:39) | 12,456 s = 3.46 h | matches |
| ArithmeticHierarchy, Lean | no answer: machine taken back 4.3 h after a 10 h 47 min build | `fleet/out/hier.attempt3/ArithmeticHierarchy.published.log` ends at `:21568` "Build completed successfully (30404 jobs)"; `progress.log:14` RUN 12:15:28, `:15` build finished 23:02:45; `fleet/out/hier/STOPPED.txt` "reclaimed by AWS at 03:22:29 UTC ("Server.SpotInstanceTermination")"; `fleet/controller.log:44` box gone 03:26:18, `:47` stopped by hand | build 10 h 47 min 17 s; 4 h 19 min 44 s to 03:22:29 | matches |
| ArithmeticHierarchy, nanoda | no answer: stack overflow; not repeated with an unlimited stack | `fleet/out/hier.attempt3/ArithmeticHierarchy.nanoda.log:96` "thread 'main' (401096) has overflowed its stack"; the log ends with "fatal runtime error: stack overflow, aborting"; no "rejected" line | — | matches |
| ArithmeticHierarchy, Lean run | not finished | — | — | matches |
| ArithmeticHierarchy, nanoda run | not recorded | `fleet/out/hier.attempt3/results.txt` is empty | — | matches |
| Dec. MultitapeWeakETH accepts (current nanoda) | accepts; export 52,402,852 lines, 2.87 GB; nanoda 942 s, 3.7 GiB; "16 minutes" | `december/out/nanoda.a1/B.MultitapeWeakETH.nanoda-new.log:5725` "nanoda kernel accepts the solution"; `results.txt:3` nanoda_seconds=942 export_bytes=2869654911 export_lines=52402852 export_sha256=5e34ea88…e826; `.result:40` pacct nanoda_bin elapsed_s=943.1 status=[exit 0]; `.mem:4` nanoda_bin peak_rss_kb=3929984 | 942 s / 943.1 s; 3,929,984 kB | matches (942 s in results.txt; 943.1 s in process accounting) |
| Dec. LinearProgramming, overflow inside Comparator | stack overflow in a worker thread | `december/out/nanoda.a1/B.LinearProgramming.nanoda-new.log:1931` "thread 'thread_0' (61976) has overflowed its stack", `:1932`, `:1933` rejected; `results.txt:1` "crash: stack overflow in thread 'thread_0' (not a verdict)" nanoda_seconds=261; `.result:42` pacct nanoda_bin elapsed_s=261.7 "killed by signal 6" | 261 s | matches |
| Dec. LinearProgramming, direct run accepts | 5 min, 1.3 GiB, 1 GiB worker stack, three axioms; export 15,198,743 lines, 817 MB | `december/out/nanoda.a1/B.LinearProgramming.nanoda-new.direct-bigworker.result:5`–`:8` exit 0, "accepts (exit 0)", seconds 307, max RSS 1343244; `.direct-bigworker.log:5` 5:07.16, `:23` Exit status 0; `.direct-bigworker.json` `stack_size_bytes: 1073741824`, `permitted_axioms` propext, Quot.sound, Classical.choice; `results.txt:2` export_bytes=816728609 export_lines=15198743 | 307 s; 1,343,244 kB | matches |
| Dec. LinearProgramming, second machine | same two outcomes, same export SHA-256, direct 207 s | `december/out/nanoda.a2/B.LinearProgramming.nanoda-new.log:1931` "thread 'thread_0' (55903) has overflowed its stack", `:1933`; `results.txt:1`–`:2`, export_sha256=bbe3d730…04b7ff on both machines; `.direct-bigworker.result:7` seconds 207 | 207 s; 1,343,728 kB | matches |
| Dec. ArithmeticHierarchy | no answer; one machine reached it and was taken back 7.6 h into the build; two replacements were taken back 43 and 10 min after launch | `december/controller.log:6`, `:8`, `:10`, `:11`, `:13`, `:14`, `:15`; `nanoda.a1/progress.log:23`; `nanoda.a2/progress.log:17`; `nanoda.a3/progress.log:4` | a1 7 h 34 min 59 s into the AH run; a2 42 min 32 s; a3 9 min 48 s | matches the revised text: one machine reached ArithmeticHierarchy |

## (c) Negative controls (`december/out/negctl.a1/`, box r6g.2xlarge)

Every row ran after `lake update rc=0` (`progress.log:5`). The changes are listed in `controls/manifest.txt` and `controls/diffs.txt`, and the toy sources are in `december/controls/`.

| Label | What was changed | Exact message line | File:line | `results.txt` |
|---|---|---|---|---|
| A1.Hirsch.published | Nothing (the Hirsch challenge as shipped, in the original tree) | "Lean default kernel accepts the solution" / "Your solution is okay!" | `A1.Hirsch.published.log:254`, `:255` | `:1` rc=0, 707 s, 3,331,328 kB |
| A1.Hirsch.nanoda-old | Nothing; nanoda `68d5ca9d` switched on | "nanoda kernel accepts the solution" | `A1.Hirsch.nanoda-old.log:96` | `:3` (stopped after the verdict, rc=143) |
| B0.Hirsch.nanoda-new | Nothing; nanoda `7aa17cf6` switched on | "nanoda kernel accepts the solution" | `B0.Hirsch.nanoda-new.log:96` | `:2` (rc=143) |
| A1c.Hirsch.copy.published | Nothing; Hirsch run in the copied tree `/home/ubuntu/lean-controls` | "Lean default kernel accepts the solution" / "Your solution is okay!" | `A1c.Hirsch.copy.published.log:96`, `:97` | `:4` rc=0, 144 s |
| A2.stmt (published; nanoda-old) | Challenge statement `theorem_1_2` changed: `poly.facetCount = d + excess` became `d + excess + 1` (`controls/diffs.txt:13`–`:14`) | "uncaught exception: Challenge and solution theorem statement do not match: 'OAI.Geometry.Hirsch.theorem_1_2'" | `A2.stmt.published.log:95`; `A2.stmt.nanoda-old.log:95` | `:5`, `:6` rc=1 |
| A2b.def (published; nanoda-old) | Definition `Subpolynomial`: `≤` became `<` (`diffs.txt:31`–`:32`) | "uncaught exception: Const does not match between challenge and target 'OAI.Geometry.Hirsch.Subpolynomial'" | `A2b.def.published.log:95`; `A2b.def.nanoda-old.log:95` | `:7`, `:8` rc=1 |
| A3.axiom (published; nanoda-old) | Solution adds `axiom negCtlExtra : False` and uses `negCtlExtra.elim` (`diffs.txt:50`, `:58`–`:59`) | "uncaught exception: Illegal axiom detected: 'OAI.Geometry.Hirsch.negCtlExtra'" | `A3.axiom.published.log:96`; `A3.axiom.nanoda-old.log:95` | `:9`, `:10` rc=1 |
| A4.sorry (published; nanoda-old) | One proof step replaced by `by sorry` (`diffs.txt:75`–`:76`) | "uncaught exception: Illegal axiom detected: 'sorryAx'" | `A4.sorry.published.log:97`; `A4.sorry.nanoda-old.log:97` | `:11`, `:12` rc=1 |
| A6.native (published; nanoda-old) | Toy `2 + 2 = 4` proved by `native_decide` (`december/controls/ToyNativeSol.lean:2`) | "uncaught exception: Illegal axiom detected: 'NegCtl.toy._native.native_decide.ax_1_1'" | `A6.native.published.log:91`; `A6.native.nanoda-old.log:90` | `:13`, `:14` rc=1. The axiom named is an auxiliary one, not `Lean.ofReduceBool` as `manifest.txt:16` and the source comment say |
| A0.toy (published; nanoda-old; nanoda-new) | Nothing broken: toy `2 + 2 = 4` by `decide` (`ToyGoodSol.lean:2`) | "Lean default kernel accepts the solution"; with nanoda also "nanoda kernel accepts the solution" | `A0.toy.published.log:92`, `:93`; `A0.toy.nanoda-old.log:91`, `:93`, `:94`; `A0.toy.nanoda-new.log:91`, `:93`, `:94` | `:15`–`:17` rc=0 |
| A5.kernel, published | `NegCtl.kernelBad : False` with proof `True.intro`, added with `debug.skipKernelTC` (`KernelBadSol.lean:8`–`:11`) | "Lean default kernel rejects the solution" / "uncaught exception: while replaying declaration 'NegCtl.kernelBad':" / "(kernel) declaration type mismatch, 'NegCtl.kernelBad' has type" | `A5.kernel.published.log:92`–`:94` | `:18` rc=1 |
| A5.kernel, nanoda-old | same | "thread 'main' (43968) panicked at src/tc.rs:926:71:" / "assertion failed: self.def_eq(u, v)" / "nanoda kernel rejected the solution" / "Lean default kernel rejects the solution" / "uncaught exception: nanoda exited with 101" | `A5.kernel.nanoda-old.log:92`, `:93`, `:95`, `:97`, `:98` | `:19` rc=1 |
| A5.kernel, nanoda-new | same | "thread 'thread_0' (45084) panicked at src/tc.rs:1006:71:" / "assertion failed: self.def_eq(u, v)" / `:95` rejected / `:97` Lean rejects / `:98` "nanoda exited with 101" | `A5.kernel.nanoda-new.log:92`, `:93`, `:95`, `:97`, `:98` | `:20` rc=1 |

The record's control paragraph matches these lines, including "the unchanged Hirsch challenge passes (707 s)".

## (d) Each time in the table: cold or built tree, shared machine, machine type

"Built lines" counts the lines of the form `] Built <module>` in that run's log. A cold run is one where the Comparator run built the solution itself. "Alone" means no other Comparator run on the box at the time, according to `progress.log`.

| Time | Run | Tree | Other Comparator runs on the box at the time | Machine | nanoda's own time |
|---|---|---|---|---|---|
| Hirsch Lean 483 s | round 1 (`round1-3/out/progress.log:7`–`:8`) | cold: 159 Built lines, first run on the box (Mathlib from cache) | alone | m7g.16xlarge, 64 vCPU, mem=247G | — |
| Hirsch nanoda 124 s | round 1 (`:9`–`:10`) | built: 0 Built lines, `Hirsch.nanoda.log:24` "Replayed ComparatorChallenges.Hirsch" | alone | same | not recorded |
| MatrixExponent Lean 1,271 s | round 1 (`:15`–`:16`) | cold: 593 Built lines | alone | same | — |
| MatrixExponent nanoda 1,960 s | round 1 (`:17`–`:18`) | built: 0 Built lines | alone | same | not recorded |
| LinearProgramming Lean 667 s | R2 (`:35`–`:36`) | partly built: 265 Built lines; the failed round-1 run had built 1,574 (`LinearProgramming.published.log`); 1,839 in total | alone | same | — |
| LinearProgramming nanoda 2,928 s | R2 (`:37`–`:38`) | built: 0 Built lines | alone | same | not recorded |
| LinearProgramming nanoda 3,125 s (unlimited stack) | `fleet/out/eth.attempt3/progress.log:25`–`:28` | cold: 1,839 Built lines | MultitapeWeakETH published (kernel step) and MultitapeWeakETH nanoda (default stack, until 27 Nov 12:48:12) | r8g.12xlarge, 48 vCPU, mem=371G | not recorded |
| NearSquareRootMultiplication Lean 2,425 s | R3 (`round1-3/out/progress.log:42`–`:43`) | partly built: 1,009 Built lines; the failed round-1 run had built 2,336 | alone | m7g.16xlarge | — |
| NearSquareRootMultiplication nanoda 1,389 s | `eth.attempt3/progress.log:18`–`:21` | built: 1 Built line (the challenge module); builds done 45 s after the start, on the tree the MultitapeWeakETH build had made | MultitapeWeakETH published and MultitapeWeakETH nanoda | r8g.12xlarge | not recorded |
| NearSquareRootMultiplication nanoda 1,704 s | `fleet/out/eth/progress.log:18`–`:21` (attempt 4) | built: 1 Built line; builds done 65 s after the start | MultitapeWeakETH published and MultitapeWeakETH nanoda (attempt 4) | r7g.12xlarge, 48 vCPU, mem=371G | not recorded |
| Sunflower Lean 78,420 s | `fleet/out/sunflower/progress.log:14`, `:19` | cold: 7,315 Built lines; build 4 h 26 min 50 s | from 16:44:56 Sunflower nanoda (default stack); from 19:40:46 the unlimited-stack nanoda run | m6g.12xlarge, 48 vCPU, mem=184G | — |
| Sunflower nanoda 71,087 s (unlimited stack) | `:18`, `:24` | built: 0 Built lines (Replayed) | Sunflower published until 10:05:06 and default nanoda until 10:28:44 on 27 Nov (about 14.4 h and 14.8 h of its 19.75 h) | same | not recorded |
| ExactFourier Lean 79,353 s | `fleet/out/fourier/progress.log:14`, `:19` | cold: 8,199 Built lines; build 4 h 29 min 10 s | from 16:55:09 ExactFourier nanoda; from 19:40:54 the unlimited-stack run | m6g.12xlarge, 48 vCPU, mem=184G | — |
| ExactFourier nanoda 74,028 s (unlimited stack) | `:18`, `:24` | built: 0 Built lines | ExactFourier published until 10:28:32 and default nanoda until 11:17:48 on 27 Nov | same | not recorded |
| VPVNP Lean (lost after 48 h 33 min) | `fleet/out/vpvnp.attempt3/progress.log:14`–`:15` | cold: 3,248 Built lines; build 40 min 46 s | VPVNP nanoda (13:05:27 on 26 Nov to 19:05:27 on 27 Nov), then the rerun (19:20:29–19:36:35 on 27 Nov) | m6g.12xlarge, 48 vCPU, mem=184G | — |
| VPVNP nanoda 966 s | rerun, `:20`–`:22` | built: 0 Built lines, `VPVNP.nanoda-rerun.log:56` Replayed | VPVNP published (kernel step) | same | not recorded |
| MultitapeWeakETH Lean (lost after 80 h 52 min) | `fleet/out/eth.attempt3/progress.log:14`–`:15` | cold: 5,634 Built lines; build 37 min 25 s | MultitapeWeakETH nanoda (to 27 Nov 12:48:12), NearSquareRootMultiplication nanoda (12:54:26–13:17:35), MultitapeWeakETH unlimited-stack run (19:41:03–23:08:39), LinearProgramming unlimited-stack run (23:17:34–00:09:39) | r8g.12xlarge, 48 vCPU, mem=371G | — |
| MultitapeWeakETH nanoda 12,456 s (unlimited stack) | `:22`–`:24` | built: 0 Built lines | MultitapeWeakETH published and MultitapeWeakETH nanoda (default stack) | same | not recorded |
| ArithmeticHierarchy Lean (lost 4 h 20 min after the build) | `fleet/out/hier.attempt3/progress.log:14`–`:15` | cold: 21,478 Built lines; build 10 h 47 min 17 s | ArithmeticHierarchy nanoda from 23:02:45 | m7g.16xlarge, 64 vCPU, mem=247G | — |
| Dec. MultitapeWeakETH 6,094 s run | `december/out/nanoda.a1/progress.log:17`, `:25` | cold: 5,634 Built lines; solution build 14:40:23 to 15:56:20 (`.phases:7`–`:8`) | LinearProgramming Comparator run (to 14:46:24), LinearProgramming direct run (14:46:26–14:51:33), ArithmeticHierarchy run from 15:56:37, building during nanoda's 16:05:15–16:20:57 | r6gd.8xlarge, 32 vCPU, mem=248G | 942 s (`results.txt:3`); pacct 943.1 s |
| Dec. LinearProgramming 1,219 s run (a1) | `nanoda.a1/progress.log:15`, `:19` | cold: 1,839 Built lines | MultitapeWeakETH run from 14:39:30 | r6gd.8xlarge | 261 s; pacct 261.7 s, killed by signal 6 |
| Dec. LinearProgramming direct 307 s (a1) | `:20`–`:21` | runs on the export, no build | MultitapeWeakETH run (building) | r6gd.8xlarge | 307 s is nanoda's own time (GNU time on `nanoda_bin`) |
| Dec. LinearProgramming 690 s run (a2) | `nanoda.a2/progress.log:15`, `:19` | cold: 1,839 Built lines | MultitapeWeakETH run from 23:51:13 | r8g.8xlarge, 32 vCPU, mem=247G | 175 s; pacct 176.0 s, killed by signal 6 |
| Dec. LinearProgramming direct 207 s (a2) | `:20`–`:21` | on the export | MultitapeWeakETH run (building) | r8g.8xlarge | 207 s is nanoda's own time |
| Dec. Hirsch 707 s (A1) | `negctl.a1/progress.log:15`–`:16` | cold: 159 Built lines | alone | r6g.2xlarge, 8 vCPU, mem=62G | — |
| Dec. B0 121 s; A1 nanoda-old 127 s | `negctl.a1/progress.log:17`–`:22` | built (Replayed) | alone | r6g.2xlarge | B0 31 s (pacct 30.9 s); A1 nanoda-old 39 s (pacct 37.6 s) |

In November no log records nanoda's own time separately. The Comparator logs have no timestamps, and the fleet `progress.log` times cover the whole Comparator run.

## (e) Tool versions and challenge hashes

**Tool versions.**
- **First machine.** `round1-3/out/progress.log:4` gives the commits: comparator `575674928e23…`, lean4export `076e8e57707e…`, nanoda `68d5ca9db226…` and landrun `811cfff51cea…`. `:2` gives elan, go and cargo, and `:3` gives the repo commit `3344da59…` and toolchain v4.34.1.
  - `round1-3/out/build-comparator.log:1` downloads Lean v4.34.0-rc1, which comparator is built with.
  - `build-lean4export.log:1` uses v4.34.1.
  - `build-landrun.log:1` shows landrun `v0.1.18-0.20260723122309-811cfff51cea`.
  - `round1-3/box_run.sh:42` has the lean4export pin and its comment.
- **Fleet.** The same fields are on line 4 of every `fleet/out/<role>[.attemptN]/progress.log` ("checkers built: …"). Each folder also has its own `build-*.log`.
- **December.**
  - `december/out/{negctl.a1,nanoda.a1,nanoda.a2}/versions.txt` hold the comparator, lean4export, landrun and nanoda commits. They also hold the nanoda versions: 0.4.33 for `7aa17cf6` and 0.4.6-beta for `68d5ca9d`, in `negctl.a1/versions.txt:10`–`:11`.
  - The same files hold the Lean version, kernel, OS, the SHA-256 of each tool binary, and "process_accounting: on".
  - `nanoda.a3` has only `progress.log:4`.

**Challenge hashes.**
- `round1-3/out/challenge-sha256.txt` holds 10 lines: Hirsch, LinearProgramming, MatrixExponent, NearSquareRootMultiplication and VPVNP. They were written in round 1 (`box_run.sh:70`).
- Each `fleet/out/<role>[.attemptN]/challenge-sha256.txt` was written by `box_job.sh:82` when each job started.
- `december/out/{negctl.a1,nanoda.a1,nanoda.a2}/challenge-sha256.txt` hold 8 lines each, for ArithmeticHierarchy, Hirsch, LinearProgramming and MultitapeWeakETH. Each December `.result` also gives `config_source`, `challenge_file` and `solution_file` SHA-256 values.
- The control files are hashed in `december/out/negctl.a1/controls/manifest.txt`. The export hashes are in `results.txt` and `.result`.
- All files together hold 18 names and 18 distinct values, with no conflict. MatrixExponent is hashed only once, in round 1.

**Runs that recorded NO challenge hashes.**
- **Round 2** (`box_round2.sh` writes none):
  - LinearProgramming published, 667 s (a table cell).
  - LinearProgramming nanoda, 2,928 s (a table cell).
  - NearSquareRootMultiplication published r2, stopped after 2 min.

  Both challenges had been hashed in round 1 on the same machine.
- **Round 3** (`box_round3.sh` writes none):
  - NearSquareRootMultiplication published, 2,425 s (a table cell).
  - VPVNP published r3.

  Both had been hashed in round 1.
- **Round 4** (`box_round4.sh` writes none): the published runs of MultitapeWeakETH, Sunflower, ExactFourier, ArithmeticHierarchy, Hirsch (r3) and MatrixExponent (r3). MultitapeWeakETH, Sunflower, ExactFourier and ArithmeticHierarchy were never hashed on the first machine.
- **`fleet/bigstack.sh` and `fleet/rerun.sh`** write none.
  - The LinearProgramming unlimited-stack run on `eth.attempt3` (3,125 s, a table cell) has no LinearProgramming hash in any file of that box.
  - The Sunflower, ExactFourier and MultitapeWeakETH unlimited-stack runs and the VPVNP rerun used challenges that `box_job.sh` had hashed on the same box.
- **`december/out/nanoda.a3`**: no run and no hashes.

## Attempts, failures and machines, with evidence

**1. December: which machine reached ArithmeticHierarchy, how long each machine lived, what each was doing.**
Only `nanoda.a1` reached ArithmeticHierarchy.

| Attempt | Machine | Launched | Terminated | Lifetime | Doing at termination | Evidence |
|---|---|---|---|---|---|---|
| a1 | r6gd.8xlarge | 14:16:54 (2 Dec) | 23:31:36 | 9 h 14 min 42 s | Building ArithmeticHierarchy. The run started 15:56:37 (`progress.log:23`) and the solution build 15:57:24 (`.phases:7`). The log's last line is `[30297/30404] Built OAI.Hierarchy.DescentNamedFallbackObservation` (`B.ArithmeticHierarchy.nanoda-new.log:19562`), 7 h 34 min 59 s into the run | `december/controller.log:6`, `:8`; `out/nanoda.a1/ENDED.txt` (Server.SpotInstanceTermination) |
| a2 | r8g.8xlarge | 23:36:52 | 00:19:24 (3 Dec) | 42 min 32 s | Re-ran LinearProgramming: overflow inside Comparator, then a direct accept in 207 s (`progress.log:15`–`:21`). From 23:51:13 it was building MultitapeWeakETH, last line `[14471/14560]` (`B.MultitapeWeakETH.nanoda-new.log:5632`) | `controller.log:10`, `:11`; `out/nanoda.a2/ENDED.txt` |
| a3 | r6gd.8xlarge | 00:23:54 | 00:33:42 | 9 min 48 s | No run started. `progress.log` stops at `:4` (checkers built, 00:27:09), and `lake-update.log:49` is cloning TauCeti | `controller.log:13`, `:14`, `:15` "nanoda: gave up after 3 attempts" (`december/controller.sh`: MAXA=3); `out/nanoda.a3/ENDED.txt` |

**2. November: why VPVNP, MultitapeWeakETH and ArithmeticHierarchy have no Lean-kernel answer.** Times are run start (the RUN line in `progress.log`) to end, and lines are in `fleet/controller.log` unless noted. The November controller records only "box gone (state terminated / shutting-down)", not why.
- Two causes can be excluded for the two long boxes (`vpvnp.attempt3`, `eth.attempt3`):
  - The fleet hard stop: `fleet/deadline.epoch` = 1796119550 = 2026-12-01T10:05:50Z.
  - `box_job.sh:107`'s 20-minute shutdown after `JOB.DONE`: neither folder has `JOB.DONE`.

VPVNP (8 fleet boxes):

| Attempt | Box | Run start | Build finished | End | How it ended | Run length |
|---|---|---|---|---|---|---|
| a1 | r7g.12xlarge (`:3`) | 26 Nov 10:15:50 | 10:44:15 | 11:50:06 | box gone (state terminated) (`:24`) | 1 h 34 min 16 s |
| a2 | r7g.12xlarge (`:26`) | 11:58:20 | — | 12:14:48 | box gone (state terminated) (`:37`) | 16 min 28 s |
| a3 | m6g.12xlarge (`:39`) | 12:24:41 | 13:05:27 | 28 Nov 13:38:05 | box gone (state shutting-down) (`:55`) | **49 h 13 min 24 s (longest)** |
| a4 | r6g.12xlarge (`:57`) | 28 Nov 13:48:51 | 14:29:37 | 14:35:19 | box gone (state shutting-down) (`:58`) | 46 min 28 s |
| a5 | r7g.12xlarge (`:60`) | 14:43:47 | 15:12:12 | 29 Nov 01:26:59 | box gone (state terminated) (`:61`) | 10 h 43 min 12 s |
| a6 | m6g.12xlarge (`:63`) | 29 Nov 01:37:20 | 02:18:26 | 11:43:17 | box gone (state terminated) (`:64`) | 10 h 05 min 57 s |
| a7 | r7g.12xlarge (`:66`) | 11:51:44 | 12:20:30 | 30 Nov 04:11:41 | box gone (state terminated) (`:70`) | 16 h 19 min 57 s |
| a8 (`out/vpvnp`) | r7g.12xlarge (`:72`) | 30 Nov 04:20:16 | 04:48:41 | 10:34:17 | **budget guard** (`:73`) | 6 h 14 min 01 s |

The first machine also ran VPVNP:
- R1 started 25 Nov 12:16:44 and was stopped with R1 at 12:17:19 (`round1-3/out/progress.log:23`, `:25`).
- R3 started 14:01:47 (`:44`). Its log ends at the build (`VPVNP.published.r3.log:3335`), and no end is recorded.

MultitapeWeakETH (4 fleet boxes):

| Attempt | Box | Run start | Build finished | End | How it ended | Run length |
|---|---|---|---|---|---|---|
| a1 | r7g.16xlarge (`:11`) | 26 Nov 10:19:40 | 11:09:06 | 11:37:33 | box gone (state terminated) (`:14`) | 1 h 17 min 53 s |
| a2 | r7g.16xlarge (`:16`) | 11:46:30 | — | 12:08:49 | box gone (state terminated) (`:34`) | 22 min 19 s |
| a3 | r8g.12xlarge (`:36`) | 12:16:16 | 12:53:41 | 29 Nov 21:08:32 | box gone (state terminated) (`:67`) | **80 h 52 min 16 s (longest)** |
| a4 (`out/eth`) | r7g.12xlarge (`:69`) | 29 Nov 21:17:25 | 22:07:31 | 30 Nov 10:34:17 | **budget guard** (`:73`) | 13 h 16 min 52 s |

On the first machine, a MultitapeWeakETH run started 25 Nov 15:50:56 (`round1-3/out/progress.log:61`). Its log ends at the build (`MultitapeWeakETH.published.r3.log:601`), and no end is recorded.

ArithmeticHierarchy (4 fleet boxes):

| Attempt | Box | Run start | Build finished | End | How it ended | Run length |
|---|---|---|---|---|---|---|
| a1 | r7g.16xlarge (`:5`) | 26 Nov 10:16:24 | — | 11:43:36 | box gone (state shutting-down) (`:17`) | 1 h 27 min 12 s |
| a2 | r7g.16xlarge (`:23`) | 11:52:38 | — | 12:06:36 | box gone (state terminated) (`:28`) | 13 min 58 s |
| a3 | m7g.16xlarge (`:30`) | 12:15:28 | 23:02:45 | 27 Nov 03:22:29 per `out/hier/STOPPED.txt` (controller saw it gone at 03:26:18, `:44`) | spot reclaim per STOPPED.txt ("Server.SpotInstanceTermination") | **15 h 07 min 01 s (longest)** |
| a4 | m7g.16xlarge (`:46`) | no run | — | stopped by hand 03:31:22 (`:47`), terminated 03:32:39 (`:48`) | stopped by hand. STOPPED.txt says that a new 11 h build could not finish before the 45 USD budget guard (estimate 33.2 USD at 03:27) | — |

On the first machine, an ArithmeticHierarchy run started 25 Nov 19:41:55 (`round1-3/out/progress.log:67`). Its log ends at `[28179/30404]` (`ArithmeticHierarchy.published.r3.log:9396`).

The guard line is `fleet/controller.log:73`: "2026-11-30T10:34:17Z BUDGET GUARD: estimate 100.02 USD >= 100; terminating every fleet box". The guard had been raised from 45 to 47 USD (`:49`) and from 47 to 100 USD (`:51`).

**3. Round 1 failures, C libraries, UnicodeBasic.**
- **LinearProgramming** published: `round1-3/out/results.txt:3`, rc=1 okay=0, 269 s.
  - `LinearProgramming.published.log:608` "✖ [9500/10215] Building HexArith/hexarithffi.static", then `:611` "could not execute external process 'cc'" and `:612` "error: external command 'cc' exited with code 255".
  - `:621` is the same failure for HexLLL/hexlllffi.static.
  - The run ends with `:1628` "Some required targets logged failures:", `:1631` "error: build failed" and `:1632` "uncaught exception: Child exited with 1".
  - The nanoda pass failed the same way: `results.txt:4`, 43 s; `LinearProgramming.nanoda.log:41`, `:50`, `:59`.
- **NearSquareRootMultiplication** published: `results.txt:7`, rc=1 okay=0, 1,561 s.
  - `NearSquareRootMultiplication.published.log:41`–`:42` "✖ [8923/10131] Running PrimeNumberTheoremAnd.Erdos970.MertensClassical" / "error: no such file or directory (error code: 2)", and `:44`–`:45` the same for `StrongPNT.Erdos970.PNT5_Strong`.
  - The run ends with `:5711` "error: build failed" and `:5712` "uncaught exception: Child exited with 1".
  - The nanoda pass: `results.txt:8`, 43 s; `NearSquareRootMultiplication.nanoda.log:3378`–`:3379`.
  - `progress.log:25` "R1 STOPPED by operator … (missing patched modules; see R2)".
  - Round 1 ran no `lake update`. `box_run.sh:56`–`:60` runs it only if `lake exe cache get` fails, and that returned rc=0 (`progress.log:5`); there is no "FALLBACK lake update" line. `progress.log:6` ("manifest unchanged by lake update") is printed in either case (`box_run.sh:62`).
  - The two missing files are created as new files by `lake update`'s patches `PrimeNumberTheoremAnd-lean4341.patch` and `StrongPNT-lean4341.patch`, which R2 applied (`r2-patches.txt:17`, `:21`). Checked in the local clone at `3344da59`: `+++ b/PrimeNumberTheoremAnd/Erdos970/MertensClassical.lean` and `+++ b/StrongPNT/Erdos970/PNT5_Strong.lean`, both from `/dev/null`.
- **C libraries.** Only LinearProgramming's Comparator logs mention any of the four pre-built libraries:
  - `round1-3/out/LinearProgramming.published.r2.log:89`–`:90` "Built hexarithffi.static:shared", "Built hexlllffi.static:shared".
  - `fleet/out/eth.attempt3/LinearProgramming.nanoda-bigstack.log`.
  - `december/out/nanoda.a1/B.LinearProgramming.nanoda-new.log:862`, `:864`.

  No other challenge's log names hexarithffi, hexlllffi, libunicodeclib or leansqlite.
- **UnicodeBasic prebuild.** `prebuilt UnicodeBasic/libunicodeclib:static rc=1` appears in every one of the 24 `progress.log` lines that record it: `round1-3/out/progress.log:33`, every fleet folder, and December `negctl.a1`, `nanoda.a1` and `nanoda.a2` at `:12`. The message is `round1-3/out/r2-ffi-build.log:132` "error: package 'UnicodeBasic' has no target 'libunicodeclib'". Round 1 ran no prebuild.

**4. The five long runs of 25 November on the first machine.**

| Challenge | Start | Log ends at | Length to the last recorded pull |
|---|---|---|---|
| VPVNP | 14:01:47 (`round1-3/out/progress.log:44`) | `VPVNP.published.r3.log:3335` "Build completed successfully (12173 jobs)" | 6 h 15 min 43 s |
| MultitapeWeakETH | 15:50:56 (`:61`) | `MultitapeWeakETH.published.r3.log:601` "Build completed successfully (14560 jobs)" | 4 h 26 min 34 s |
| Sunflower | 16:15:21 (`:63`) | `Sunflower.published.r3.log:6745` "Build completed successfully (16239 jobs)" | 4 h 02 min 09 s |
| ExactFourier | 19:34:10 (`:65`) | `ExactFourier.published.r3.log:766` "Build completed successfully (17125 jobs)" | 43 min 20 s |
| ArithmeticHierarchy | 19:41:55 (`:67`) | `ArithmeticHierarchy.published.r3.log:9396` "[28179/30404] Built …" (mid-build) | 35 min 35 s |

No end time or reason is recorded for any of them.
- `progress.log` ends at `:67`.
- The only pull logged is `round1-3/sync_loop.log:2` "2026-11-25T20:17:30Z pulled; 1 result lines in round 3". It comes after `:1` "nohup: setsid: No such file or directory".
- The box had a hard stop of 600 minutes from boot (`round1-3/ud.sh:2`). The box started at 10:34:08 (`progress.log:1`).
- `sync_loop.sh:3` says, in a comment, that the box would terminate at 12:30 UTC.
- The fleet controller started on 26 Nov at 10:07:01 (`fleet/controller.log:1`).

**5. Hirsch and MatrixExponent with and without `lake update`.**
- **Without `lake update`:** round 1 Hirsch published (483 s) and nanoda (124 s), and MatrixExponent published (1,271 s) and nanoda (1,960 s). See `round1-3/out/progress.log:5`–`:18` and `box_run.sh:56`–`:60`: no fallback `lake update` ran.
  - Their logs have Built lines only for `OAI` and `ComparatorChallenges` modules: Hirsch 158 + 1, MatrixExponent 592 + 1. No dependency package module was compiled.
  - The R2 patch log has 16 "applied" lines and 11 "verified after dependency resolution" lines (`r2-patches.txt`, 27 lines). A fresh fleet or December box logs 38 lines, including 11 "applied … before dependency resolution" (for example `fleet/out/sunflower/patches.txt`).
- **With `lake update` on the first machine:** Hirsch r3 and MatrixExponent r3 started 15:48:19 (`progress.log:55`, `:57`). They were stopped at 15:48:44 with R4 (`:59`), and their logs end in the build (`Hirsch.published.r3.log` 65 lines, `MatrixExponent.published.r3.log` 60 lines).
- **With `lake update` in December:** after `december/out/negctl.a1/progress.log:5` "lake update rc=0", these runs passed:
  - A1.Hirsch.published: 707 s, `:16`.
  - B0.Hirsch.nanoda-new: accepts, `:19`.
  - A1.Hirsch.nanoda-old: accepts, `:22`.
  - A1c.Hirsch.copy.published: 144 s, `:26`.
- **MatrixExponent** has no finished run with `lake update`.

**6. Machine types and sizes.** nproc and mem are from the START line, `progress.log:1` of each folder.

| Box | Type | vCPU | mem | Used for |
|---|---|---|---|---|
| first machine (`round1-3`) | m7g.16xlarge (`box.txt`) | 64 | 247G | rounds 1–4: Hirsch, MatrixExponent, LinearProgramming and NearSquareRootMultiplication cells |
| `vpvnp.attempt1`, `.attempt2`, `.attempt5`, `.attempt7`, `out/vpvnp` | r7g.12xlarge | 48 | 371G | VPVNP, no answer |
| `vpvnp.attempt3`, `.attempt6` | m6g.12xlarge | 48 | 184G | a3: the VPVNP cells |
| `vpvnp.attempt4` | r6g.12xlarge | 48 | 373G | — |
| `eth.attempt1`, `.attempt2` | **r7g.16xlarge** | 64 | **494G** | discarded |
| `eth.attempt3` | r8g.12xlarge | 48 | 371G | MultitapeWeakETH cells, NearSquareRootMultiplication 1,389 s, LinearProgramming 3,125 s |
| `out/eth` (attempt 4) | r7g.12xlarge | 48 | 371G | NearSquareRootMultiplication 1,704 s |
| `hier.attempt1`, `.attempt2` | **r7g.16xlarge** | 64 | **494G** | discarded |
| `hier.attempt3` (= `out/hier`) | m7g.16xlarge | 64 | 247G | ArithmeticHierarchy cells |
| hier attempt 4 | m7g.16xlarge (`controller.log:46`) | — | — | no run, no folder |
| `sunflower.attempt1`, `fourier.attempt1` | r7g.12xlarge | 48 | 371G | discarded |
| `out/sunflower`, `out/fourier` | m6g.12xlarge | 48 | 184G | Sunflower and ExactFourier cells |
| `december/out/negctl.a1` | r6g.2xlarge | 8 | 62G | controls |
| `december/out/nanoda.a1`, `.a3` | r6gd.8xlarge | 32 | 248G | December nanoda |
| `december/out/nanoda.a2` | r8g.8xlarge | 32 | 247G | December nanoda |

**7. Every "nanoda kernel rejected the solution" line (11 lines, 9 distinct runs).**

| File:line | What precedes it |
|---|---|
| `round1-3/out/LinearProgramming.nanoda.r2.log:92` | nothing from nanoda. `:95` "uncaught exception: nanoda exited with 137"; peak 253,808,492 kB (`:106`) |
| `fleet/out/sunflower/Sunflower.nanoda.log:98` | `:96` "thread 'main' (151003) has overflowed its stack"; then `:101` "exited with 134" |
| `fleet/out/fourier/ExactFourier.nanoda.log:100` | `:98` "thread 'main' (166340) has overflowed its stack"; then `:103` "exited with 134" |
| `fleet/out/eth.attempt3/MultitapeWeakETH.nanoda-bigstack.log:96` (stale copy: `fleet/out/eth/…:96`) | `:93` "thread 'main' (123269) panicked at src/util.rs:54:40:" (TryFromIntError(PosOverflow), `NOTES.txt`) |
| `fleet/out/eth.attempt3/LinearProgramming.nanoda-bigstack.log:1934` (stale copy: `fleet/out/eth/…:1934`) | `:1931` "thread 'main' (161481) panicked at src/util.rs:54:40:" |
| `december/out/nanoda.a1/B.LinearProgramming.nanoda-new.log:1933` | `:1931` "thread 'thread_0' (61976) has overflowed its stack"; pacct "killed by signal 6" |
| `december/out/nanoda.a2/B.LinearProgramming.nanoda-new.log:1933` | `:1931` "thread 'thread_0' (55903) has overflowed its stack"; pacct "killed by signal 6" |
| `december/out/negctl.a1/A5.kernel.nanoda-old.log:95` | `:92`–`:93` "panicked at src/tc.rs:926:71:" / "assertion failed: self.def_eq(u, v)"; `:98` "exited with 101" |
| `december/out/negctl.a1/A5.kernel.nanoda-new.log:95` | `:92`–`:93` "panicked at src/tc.rs:1006:71:" / "assertion failed: self.def_eq(u, v)"; `:98` "exited with 101" |

Three nanoda crashes have no "rejected" line, because the log ends at the crash:
- `fleet/out/eth.attempt3/MultitapeWeakETH.nanoda.log:93` (overflow; the Comparator was stopped by hand).
- `fleet/out/eth/MultitapeWeakETH.nanoda.log:93` (attempt 4, overflow).
- `fleet/out/hier.attempt3/ArithmeticHierarchy.nanoda.log:96` (overflow).

**8. B0.Hirsch.nanoda-new.** Yes, the newer nanoda (`7aa17cf6`) accepts Hirsch: `december/out/negctl.a1/B0.Hirsch.nanoda-new.log:96` "nanoda kernel accepts the solution".
- `results.txt:2`: `nanoda_verdict=[accepts]` with export_sha256 `95f6a4fff9c10aa2217147cbe539cf4767978e21fe217d7caa57bf1c3b1c4176`, 240,439,863 bytes, 4,486,072 lines.
- This is the same hash, size and line count as the older nanoda's run `A1.Hirsch.nanoda-old` (`results.txt:3`; both `.result:48`).
- nanoda's own time: 31 s new against 39 s old (`.result:14`); pacct 30.9 s against 37.6 s.
- The Lean kernel step was not reached: the Comparator was stopped after the nanoda line, rc=143 (`progress.log:18`–`:19`).
