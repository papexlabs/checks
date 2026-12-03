# bressan1: one claim, three Comparator configs

Run on 3 December 2026 by Papex Labs (automated run). Repository: https://github.com/nitromannitol/Bressan-Mixing at commit 71096431d7207b7f39696080fdd9e3c958cf574c, Lean project in `lean/`, toolchain leanprover/lean4:v4.32.0.

## What the tools answered

| Config | Theorems compared | Build | Lean kernel (Comparator's built-in kernel, linked with Lean 4.34.0-rc1) | nanoda 68d5ca9 (the repository's pin) | nanoda 7aa17cf6 (the runner's extra pass) |
| --- | --- | --- | --- | --- | --- |
| `comparator.json` | 28 | built | accepts | accepts | accepts |
| `comparator-superexponential.json` | 17 | built | accepts | accepts | accepts |
| `comparator-double-log.json` | 2 | built | accepts | accepts | accepts |

Each config ran twice (pass 1 and pass 2). All six runs of Comparator ended with "Your solution is okay!" and exit code 0. The tools were the ones the repository's own workflow pins: comparator 5756749, lean4export v4.32.0, landrun 811cfff5, nanoda 68d5ca9 (from ammkrn/nanoda_lib). The permitted axioms in the configs are propext, Quot.sound and Classical.choice.

A control set for the same tools ran before the claim on the same machine, with the same runner script: nine small projects with a known outcome. All nine came out as expected. Its record is `out/ctl-cmp-v4.32.0-5756749-e4e79-n68d5.a1/`.

## What this run does not tell

- **The statements are the repository's own.** Comparator matches the solution against the repository's Challenge files. Whether those files state Bressan's conjecture or the paper's theorems is outside this run. In `Challenge.lean`, `LogLowerBound` is the conjectured bound restricted to exactly area-preserving flows and one mixing fraction, and the step from `Counterexample` to the negation of that bound sits on the Challenge side and is not one of the compared theorems. A separate reading of the statements is in `../readings/bressan/`.
- **Which Lean kernel.** The "Lean kernel" lines come from the kernel inside the Comparator binary, which is linked with Lean 4.34.0-rc1. The project itself was compiled with Lean 4.32.0.
- **Clean build.** Comparator assumes it builds the solution from a clean state. That holds strictly for `comparator.json` only: the two later configs found modules that the earlier runs had built. Pass 2 ran in a separate copy of the checkout, made after the Mathlib cache step and before pass 1, and produced byte-identical exports.
- **One export, two kernels.** Both kernels read the same lean4export output. A fault in lean4export that hides the same thing from both is not excluded.
- **Controls.** The control set has no case in which a definition used inside a statement is changed, and none at the size of Mathlib.
- **Not run.** The repository's own axiom scripts and its "Lean build" workflow. Only arm64 was run; the repository's CI runs on x86-64.
- **Not kept.** The export files and the tool build logs were deleted with the machine.

## Where it differs from the repository's CI

arm64 instead of x86-64; commit 71096431 instead of 9919fa00 (documentation changes in between, `lean/` unchanged); nanoda built with `--locked`; landrun built with `go install`; Comparator run inside a systemd unit with network address families restricted; pass 2 with nanoda 7aa17cf6 is the runner's own addition. The full list is under `deviations` in `out/bressan01.a1/result.json`.

## Files

`summary.md` / `summary.json` (one line per config and per control case), `results/`, `out/<id>.a1/` (`result.json`, `progress.log`, `steps/`), `runner/box/` (the scripts as they ran), `SHA256SUMS`, `ORIGINAL-SHA256SUMS`. The runner's working notes are not published yet.
