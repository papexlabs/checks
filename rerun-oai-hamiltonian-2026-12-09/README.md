# Re-run of the Lean proof for "Circuit lower bounds for Hamiltonian cycle and the permanent" (openai/math, 9 Dec 2026)

Papex Labs, 9 December 2026. Only Lean code was run. This is not peer review, and it says nothing about the paper's unformalized results.

## What was checked

OpenAI's README for the paper (openai/math at commit `3344da59991ed94f9ba711217b29c1d760badfa6`, `preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026/README.md`) links "Proof for the two polynomials" to `lean/OAI/Computability/VPVNP/Separation.lean#L31-L38`: the theorem `OAI.Computability.VPVNP.corollary12`. `lean/docs/379.md` ("Hamiltonian cycle and the permanent") describes the same result.

OpenAI ships **no Comparator challenge** for this theorem, so there is no statement match against a challenge file. Instead we printed the statement as Lean elaborates it (`out/check.log:34-39`):

```
OAI.Computability.VPVNP.corollary12.{u} (q C : ℕ) :
  ∃ N,
    ∀ m ≥ N,
      ∀ (F : Type u) [inst : Field F] [CharP F q],
        m ^ C < OAI.Computability.VPVNP.circuitSize (OAI.Computability.VPVNP.hamiltonianCyclePolynomial F m) ∧
          (q ≠ 2 → m ^ C < OAI.Computability.VPVNP.circuitSize (OAI.Computability.VPVNP.permanentPolynomial F m))
```

The definitions it uses are printed below it (`out/check.log:41-86`). `circuitSize p` is the least number of binary addition, subtraction and multiplication gates in a circuit whose output is `p` as a formal polynomial, with variables and field constants free. `hamiltonianCyclePolynomial F m` sums `∏ i, X (i, π i)` over the permutations of `Fin m` that are a single cycle. `permanentPolynomial F m` is the permanent of the generic `m × m` matrix.

## Steps and results

| Step | Tool | Result | Where |
| --- | --- | --- | --- |
| Build | `lake update`, `lake exe cache get`, `lake build OAI.Computability.VPVNP.Separation` (Lean v4.34.1) | built, 12,131 jobs, 33 min 22 s | `out/progress.log:9-10`; `out/build-module.log:3234-3235`, `:3240` |
| Statement | `lake env lean Check.lean` | printed (above) | `out/check.log:28-39` |
| Axioms | `#print axioms` | propext, Classical.choice, Quot.sound | `out/check.log:40` |
| Export | lean4export `076e8e57` (tag v4.34.0) | 33,323,960 lines, 1,820,040,772 bytes, sha256 `14a76c1b…3cfc` | `out/export.result`; command in `out/export.command` |
| Kernel | nanoda `7aa17cf6` (ammkrn/nanoda_lib, v0.4.33), Comparator's nanoda config | exit 0 in 362 s | `out/nanoda.log:23`; `out/nanoda.result` |
| Kernel | the same nanoda, same export, `print_success_message` on | "Checked 135057 declarations with no typechecker errors", exit 0 | `out/nanoda-msg.log:1`, `:26` |
| Kernel | `leanchecker OAI.Computability.VPVNP.Separation` (Lean v4.34.1 toolchain) | exit 0 in 33 s; replays only the declarations of that one module | `out/leanchecker-module.log:50` |
| Kernel | `leanchecker --fresh OAI.Computability.VPVNP.Separation` | exit 0 in 1 h 06 min 33 s, 4 h limit; replays every constant of the module's environment, Mathlib included, into an empty environment | `out/leanchecker-fresh.log:32`, `:50`; `out/leanchecker-fresh.result` |

nanoda's config is the one Comparator writes (`out/nanoda.json`): permitted axioms propext, Quot.sound and Classical.choice, `unpermitted_axiom_hard_error: true`, Nat and String extensions. The export was asked for the theorem plus the same primitive declarations Comparator exports for the VPVNP challenge.

## Reading against the paper and the claim

The paper's Theorem 1.1 (`build/intro.tex:22-31`) gives a lower bound of exp(c(log N)²/(log log N)²) on the *degree-component border size* of the directed Hamiltonian cycle polynomial over every field, with an absolute c > 0 and a threshold depending only on the characteristic; the same for the permanent outside characteristic two. The Papex claim quotes this bound.

The Lean statement is **narrower**:
- it gives a superpolynomial bound (more than m^C gates for every fixed C), not the quasi-polynomial rate;
- it is about exact circuits (`circuitSize`), not border or approximating circuits;
- its threshold N depends on C and the characteristic.

It keeps the paper's quantifier order: one threshold per characteristic, before the field is chosen. `lean/docs/379.md` says the same: the stronger bound "remains unformalized".

## Deviations and notes

- A first machine (spot, started 11:46 UTC) was taken back before its output was copied off; nothing from it is used. This run is from a second, on-demand machine (r7g.4xlarge, 16 vCPU, 123 GB), 16:16–18:05 UTC. `launched.log` lists both. `scripts/launch.sh` is the on-demand version. The first launch used spot pricing and a 14 h stop timer.
- `lake update` applied OpenAI's compatibility patches to 38 dependencies (`out/lake-update.log`). This is why the build and `check.log` warn "has local changes" for those packages. The openai/math checkout itself had no changes after the build (`out/git-status-after-build.txt` is empty). The manifest was unchanged by `lake update` (`out/progress.log:6`).
- `out/leanchecker-help.txt` holds no help text. `leanchecker` reads `--help` as a flag, not a request for help, and was run outside `lake env`, so it found no oleans. The real leanchecker runs above used `lake env`.
- In the second nanoda run, nanoda also reports "1 pretty printer errors: Unable to print axioms". As we read nanoda's source, this comes from its optional printing step after the type check, because no print destination was configured. It is not a type-checker result.
- In the 24 Nov audit, Comparator's built-in Lean kernel gave no answer within 48.5 h on the VPVNP challenge, which builds on the same lower-bound proof (`../audit-oai-math-2026-11-24/RECORD.md`). Here `leanchecker --fresh` on this module finished in 66 min. That audit run and this one used different tools, Lean versions and solution modules. We did not look into the difference.
- Machine and account identifiers are replaced in `scripts/` and `launched.log` (`PROFILE`, `KEYPAIR`, `KEY.pem`, `sg-REDACTED`, `subnet-REDACTED`, `i-REDACTED`). Nothing else is changed. The AMI id is public.
- Cost: about US$1.6 for the on-demand machine and at most about US$0.5 for the lost spot machine. These are estimates from list prices, not a bill.

## Files

- `scripts/`: `launch.sh` (Mac side), `box_ham.sh` (on the machine), `Check.lean`, `pull.sh`, `pull_loop.sh`.
- `out/`: everything the machine wrote, as pulled. `out/nanoda-msg.command` records the hand-started second nanoda run.
- `SHA256SUMS`: every file in this folder except itself.
