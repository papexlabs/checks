# Batch 1: summary version 2 (3 Dec 2026)

This note explains `summary-v2.json` and `summary-v2.md`.
They replace nothing on disk. They sit next to `summary.json` and `summary.md`.
The second read (`second-read-2026-12-03.md`) found that version 1 showed some runner failures as the claim's own failures.
Version 2 fixes the table. It does not change the record.

## What was not touched

- `results/`, `ctl_copy/`, `summary.json` and `summary.md` are unchanged.
- I hashed all 2,633 files there before and after the new script ran. The two lists are identical.
- The new script reads the record. It does not write `results/` unless it is given `--write-results` (only for batch 1b).

To rebuild:

```
cd <papex-checks>/runner
python3 -I summarize.py --runs <papex-checks>/runs/batch1 --out summary-v2
```

The batch-1 copy of the old script is `runner/archive-batch1/summarize.py.batch1`.

## Changes in every row

- A runner failure is never shown as the claim's `build_failed`. It is `not_run: runner error (<what>)`.
- A memory kill is `no_answer: killed for memory (<peak>)`. It is never a rejection.
- When pass 1 ended in a runner error and pass 2 ran, build, checks and the Lean kernel come from pass 2. The cell says "(pass 2)". The field `result_source` says which pass.
- A kernel cell is not `not_run` when the step record shows that kernel's process.
- Every nanoda cell names the build after " | build: ". It says how the build was seen: by the process name, by size, or "per the runner's setting" when the process was not seen.
- When pass 2 is the same run as pass 1, the row shows one result. The pass-2 cell says "same run as nanoda_pass1".
- `stopped_by_runner` is new. It is true only when the runner set its stop flag AND the log's last systemd lines say the main process was killed. A pass that ended on its own is false.
- `comparator_exit` is new. A stopped pass has no Comparator exit code. Version 1 showed 0 there, which was systemd's "success" for a SIGTERM stop.
- New per-row fields: `commit_source`, `permitted_axioms_beyond_standard` (with `permitted_axioms_source`), `theorems` (class B), `cache_get`, `deviations`, `runner_job_py_sha256`.
- `deviations` adds the runner's own departures: no `lake build` before `lake comparator`, the added `enable_nanoda` key, and the runner's stop.
- No cell in the .md file is cut. Long cells hold their full text. Version 1 cut cells at 160 characters.
- The vocabulary now says that statement match and axiom check are inferred from Comparator's order of work, and that the match is against the repository's own Challenge file.

## Changes per claim

Only rows whose cells changed are listed. Class B rows changed only in wording.

- **b9300e4d** (g-pichler/bsc-averaging). Was build_failed. Now: built (pass 2), statement match pass, axiom check pass, Lean accepts (pass 2), nanoda 7aa17cf6 accepts. Pass 2 ended on its own: systemd `code=exited/status=0`, so `stopped_by_runner` is false and Comparator's exit is 0. Pass 1 is `not_run: runner error`. Its log says `uncaught exception: Comparator.Config.enable_nanoda: Bool expected`. The repository pins no Comparator. The runner picked v4.32.0 (07bc4ea), which requires that key. Deviation added: "the runner added `enable_nanoda: true`; Comparator v4.32.0 cannot read a config without that key". Permitted axioms: the standard three only.
- **4c1fd0ee** (yang-mills-group/OpenAI-YM-20261028). Was build_failed. Now: built (pass 2). Both builds finished ("Build completed successfully", the solution after 8,802 s). nanoda 7aa17cf6 is `no_answer: killed for memory`. The Lean kernel is `not_run`: it had not started, because Comparator 07bc4ea starts nanoda first. Statement match and axiom check: "not shown in the log (output lost when the process was killed)". The note adds that nanoda was running, and this Comparator starts a kernel only after both checks. Pass 1 is `not_run: runner error` (same missing key as b9300e4d).
- **eafe1f38** (AxiomMath/DedekindZetaZeroFree). Was build_failed. Now every cell is `not_run: runner error (the runner skipped the README's lake build step; the sandbox then refused writes to a vendored dependency)`. Evidence: 115 lines "read-only file system (error code: 30)" on `repo/vendor/class-field-theory/.lake`, and no Lean error in the log. The README (lines 54-65) runs `lake exe cache get`, then `lake build`, then `lake comparator`. The runner ran no `lake build`. `lake comparator` builds in a sandbox that can write only to the project's own `.lake` (lake `Check.lean:356-376`), not to the vendored package's `.lake`.
- **65b41c46** (Asad-Shahab/erdos-809-lean). nanoda 7aa17cf6 was `not_run: build_failed`. Now `not_run: runner error (pass 2 could not read the saved export)`. Pass 2's log: "`lake comparator --solution-from-export`: '/srv/chk1/exports/65b41c46.a1/step03-leanchecker.export' does not exist". The runner saved the export in a folder only root can read. Lake checks the path as the job user (lake `Check.lean:582-594`). Pass 1 (build, checks, Lean accepts) is unchanged.
- **f4848367** (AxiomMath/BandMatrixQUE). Same change and same cause as 65b41c46.
- **eab07a6d, cc6b8387, 7231af7e, 618d6b2e, 652a5d95, 5734203d, 4600bb41**. nanoda 7aa17cf6 was "accepts". Now "accepts (Comparator's per-kernel line; the run was then stopped by the runner)". systemd shows `code=killed/status=TERM` for each. `stopped_by_runner` is true. Comparator's pass-2 exit is "none (stopped by the runner)". The step records are not rewritten. A deviation says so.
- **26efe65c, 7cae17bd, 08d567d1, f7fba714, 64324e2c, 108d223e, 1c146bc0, e96caf1c (3 configs), d3ec0e79**. The runner's record marks pass 2 as stopped. systemd shows `code=exited/status=0`, so the pass ended on its own. `stopped_by_runner` is false. The cell stays "accepts".
- **fd566a16, f21fa984, 194b8006, 3f7dfb71, f6840efd, bee17df5, d100a47d, c2e49398, 2d93eaa1**. nanoda 7aa17cf6 was a second "accepts". Now: "same run as nanoda_pass1 (the shipped config already runs nanoda 7aa17cf6; no second run)".
- **c2e49398**. Unchanged verdicts. The new field shows its config permits three extra axioms: `PrimeGap186.kloosterman2_correlation_bound`, `PrimeGap186.kloosterman3_bound`, `PrimeGap186.physical_integral_bounds`.
- **Rows with nanoda in pass 1**, named by build:
  - robsimmons 68d5ca9: 08d567d1, f7fba714, 64324e2c, 108d223e, 1c146bc0.
  - ammkrn 0da9f98: d3ec0e79.
  - nanoda bundled with toolchain v4.35.0-rc2 (sha256 029631364274…): 7231af7e, 618d6b2e, 4600bb41.
  - 7aa17cf6: the nine "same run" rows above.
  - Where the process name shows the build (`nanoda_bin-68d5`, `nanoda_bin-7aa1`), the cell says so. Where it does not, the cell says "per the runner's setting".
  - 08d567d1 (Comparator 71b52ec) finds `nanoda_bin` on PATH. Its pass-1 process had a 40 MB virtual size at exit, like the 68d5ca9 builds (13-37 MB). Its pass-2 process had 120 MB, like 7aa17cf6 (116-129 MB). This fits the runner's setting, but it does not prove it.
- **Pass-1 nanoda cells that said "(pass 2 runs nanoda …)"** lost that tail. The pass-2 cell carries it.
- **Class B rows** (dea790e8, 41c5162b, ba5a386f and 21 more). Statement match is now "not_run: class B checks no statement". Axiom check is now "not_run: class B lists `#print axioms` only". The new `theorems` field lists module, theorem and axioms beyond the standard three. `commit_source` for dea790e8 and b8a2d08b is "chosen by the runner: default-branch head on 2026-12-02T18:31:46Z" (dea790e8) and "…18:22:45Z" (b8a2d08b). 618d6b2e and 1c146bc0 are also runner-chosen.
- **Controls**. Verdicts are unchanged. Every control row has `runner_job_py_sha256: "not recorded"`, because they ran before job.py recorded its own hash.

## Where the Comparator-order inference comes from

"statement match: pass" and "axiom check: pass" are not printed by Comparator. They are inferred from its order of work. Comparator compares the statements, then checks the axioms, and only then starts a kernel. Each check throws on failure, so a "Running … kernel on solution" line means both checks passed. I checked this in the source of three standalone versions and of the toolchain's `lake comparator`. It holds in each.

Standalone Comparator (github.com/leanprover/comparator):

- **07bc4ea** (tag v4.32.0; used by 8 claims), `Main.lean`:
  - `verifyMatch` starts at :244.
  - `compareAt` is at :251. `checkAxioms` is at :252. Both are wrapped in `IO.ofExcept`, so a failure throws.
  - :253-254: `if ← getNanodaEnabled then runNanoda solutionExport`.
  - :255: `runKernel solution`.
  - `runNanoda` prints "Running nanoda kernel on solution" at :155. `runKernel` prints "Running Lean default kernel on solution." at :195.
  - `Config` requires `enable_nanoda : Bool` at :279. This is why b9300e4d and 4c1fd0ee failed to parse. `COMPARATOR_NANODA` is read at :288.
  - The throws: "Challenge and solution theorem statement do not match" at `Comparator/Compare.lean:83`, and "Illegal axiom detected" at `Comparator/Axioms.lean:45`.
- **71b52ec** (08d567d1), `Main.lean`: `compareAt` :244, `checkAxioms` :245, `runNanoda` :247, `runKernel` :248. The nanoda command is the bare name `nanoda_bin` (:161), found on PATH.
- **5756749** (64324e2c, 108d223e and one control set), `Main.lean`:
  - `compareAt` is at :286. `checkAxioms` is at :287.
  - :288-290: external kernels run first. :291: the builtin kernel runs after them.
  - `runExternalKernel` prints "Running {kernelName} kernel on solution" at :154. `runBuiltinKernel` prints at :212.
  - `enable_nanoda?` is optional from this version on (:317).
- The same order holds in the other versions used: 7a0cae3 (:239/:240), 68a0641 (:250/:251), 75c730e (:253/:254), 3927ad3 (:261/:262), 19e111e (:286/:287), d03acab (:295/:296). I did not read every line of those.

Toolchain `lake comparator` (github.com/leanprover/lean4, `src/lake/Lake/CLI/Check.lean`; identical at v4.35.0-rc2 = 11acb17 and v4.36.0 = 611c117):

- `verifyMatch` (:515) calls `verifyCompare` (:517), then `runKernels` (:518).
- `verifyCompare` runs `compareAt` (:526), then `checkAxioms` (:527), each through `IO.ofExcept`.
- `runKernels` (:464-472) runs the external kernels first, then the bundled ones, then the builtin Lean kernel last.
- `runExternalKernel` prints "Running {kernelName} kernel on solution" at :409. The builtin kernel is `leanchecker --silent` through the same function (:459-461).
- The throws: `src/lake/Lake/Check/Compare.lean:85` and `src/lake/Lake/Check/Axioms.lean:50` (v4.36.0).
- `safeLakeBuild` (:356-376) makes only the project's `.lake` writable (:373). This explains eafe1f38.
- `--solution-from-export` checks that the path exists (:582-594; message at :589). This explains 65b41c46 and f4848367.

Two limits remain:

- The inference shows that both checks passed against the repository's own Challenge file. Nothing here checks that the Challenge file states the claimed theorem.
- For 4c1fd0ee the log has no "Running" line at all. The step record shows that nanoda was running, and Comparator 07bc4ea starts nanoda only after both checks (:251-254). So the checks very likely passed. But the log does not show it, and the cell says so.

## Units for 4c1fd0ee

- The step record gives nanoda's peak as `VmHWM` 99,467,172 kB. Linux counts these kB as KiB (1,024 bytes).
- That is 94.9 GiB, or 101.9 GB in decimal units.
- The second read wrote "99.5 GB", which reads the kB figure as decimal. The summary gives "94.9 GiB (99,467,172 kB)".
- systemd's unit memory peak was 111.1G. The box was r7g.4xlarge with 128 GiB.

## What version 2 still cannot tell

- Batch 1 did not record which nanoda binary ran: no path and no hash. The build in each nanoda cell is the runner's setting, checked only by process name or size where the step record has one. Batch 1b's job.py records the binary's path and sha256.
- Batch 1 did not check whether the standalone toolchains (v4.28-v4.34.1) ship a `nanoda_bin`. Comparator 7a0cae3 and 71b52ec find `nanoda_bin` on PATH, and the toolchain's `bin/` comes first. Batch 1b's job.py records this per toolchain.
- The step records keep at most 200 process exits and 40 memory entries. Where a list was full, a process may be missing.
