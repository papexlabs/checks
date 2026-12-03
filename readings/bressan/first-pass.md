# First pass (blind to the authors' own comparison)

Written 2026-12-03, before opening `references/formulations.md`, `lean/README.md` or the top-level
`README.md`. Repository `nitromannitol/Bressan-Mixing` at commit
`71096431d7207b7f39696080fdd9e3c958cf574c` (2026-12-02 19:45:53 -0500, "Update README.md").

Read for this pass: Bressan arXiv math/0302228v1 (all 4 pages); Crippa–De Lellis, Crelle 616
(2008), published version from ZORA via the Wayback Machine, Section 6 (pp. 40–42) plus the
preprint's Section 6 for comparison; `lean/Challenge.lean` (all 876 lines);
`lean/SuperexponentialChallenge.lean` and all six files in `lean/SuperexponentialChallenge/`;
`lean/DoubleLogChallenge.lean` and a diff of `lean/DoubleLogChallenge/Statement.lean` against
`lean/Bressan/Statement.lean`; the three `comparator*.json`; the three `*Solution.lean`;
`lean/lakefile.toml`, `lean/lean-toolchain`; `paper/bressan.tex` (all 305 lines);
`lean/Bressan/Counterexample.lean` (head only).

Labels: READ = read in the source; CHECKED = worked out here, working shown; NOT CHECKED.

## Self-containment

- `Challenge.lean` imports only `Mathlib` (line 1). READ.
- `SuperexponentialChallenge.lean` imports three files; the six files of
  `SuperexponentialChallenge/` import each other in a chain that ends at `Statement.lean`, which
  imports only `Mathlib`. READ (grep of `^import`).
- `DoubleLogChallenge.lean` imports `DoubleLogChallenge/Statement.lean`, which differs from
  `Bressan/Statement.lean` only by a three-line comment and the missing `import Mathlib` line
  (diff). READ.
- The definitions block of `Challenge.lean` (lines 91–757) is textually identical to
  `Bressan/Statement.lean` apart from the import (diff). READ.
- No `sorry` and no `axiom` declaration in `lean/Bressan/` or `lean/Superexponential/` (ripgrep).
  READ. Whether everything builds and passes Comparator is NOT CHECKED here (separate run).

## Mapping table: Bressan's Conjecture 1 against `Bressan.Counterexample` / `Bressan.LogLowerBound`

| Item | Bressan 2003 | Crippa–De Lellis 2008 §6 | paper/bressan.tex | Lean | Relation |
|---|---|---|---|---|---|
| Torus | "K ≐ ℝ²/ℤ², with coordinates x = (x1, x2) ∈ [0,1[×[0,1[" (§2, p.3) | same | T² = ℝ²/ℤ² | `Plane := EuclideanSpace ℝ (Fin 2)` with ℤ²-periodic velocity (`periodic`) and ℤ²-equivariant trajectories (`equivariant`); areas taken on `unitCell = {p \| ∀ i, p i ∈ Ico 0 1}` | equivalent (periodic lift); CHECKED |
| Set A | "A ≐ {(x1,x2); 0 ≤ x2 ≤ 1/2} ⊂ K" (p.3) | same | {0 ≤ x2 < 1/2} | `halfBand = {p \| Int.fract (p 1) ∈ Ioo 0 (1/2)}` (open band) | equivalent: differs by the lines x2 ∈ {0, 1/2} mod 1, a null set; the time-one map is measure-preserving and bijective, so the images differ by a null set and every measure in the mixing condition is unchanged. CHECKED |
| Field regularity | "f : [0,1]×K → ℝ² … time dependent"; Conj. 1: "f = f(t,x) be a smooth vector field on K" (p.4) | "b : [0,1]×K → ℝ² is a smooth time-dependent vector field" | smooth, on [0,1]×T² | `smoothVelocity : ContDiff ℝ ∞ (Function.uncurry velocity)` on all of ℝ×ℝ² | stronger requirement on the witness (smooth on ℝ×ℝ², not only [0,1]×K); a witness of the Lean kind restricts to an admissible field of Bressan's kind. For a counterexample this is the safe direction. CHECKED |
| Compression | "nearly incompressible … κ′ meas(Ω) ≤ meas(Ψt(Ω)) ≤ (1/κ′) meas(Ω) (2.2) for all Ω ⊂ K and t ∈ [0,1]" | same, (29) | divergence-free | `jacobian : ∀ t ∈ Icc 0 1, ∀ p, (fderiv ℝ (trajectory t) p).toLinearMap.det = 1` and `preservesArea : ∀ t ∈ Icc 0 1, MeasurePreserving (trajectory t) volume volume` | narrower class: exactly area-preserving, i.e. (2.2) with κ′ = 1, which implies (2.2) for every κ′ ∈ (0,1]. For κ′ > 1, (2.2) fails for Ω = K, so the conjecture is vacuous there. A counterexample in the narrower class refutes the conjecture for every κ′ for which it says anything. CHECKED |
| Flow | "t ↦ x(t) ≐ Ψt(y) the solution of the Cauchy problem ẋ(t) = f(t, x(t)), x(0) = y (2.1)"; "Ψ̂ ≐ Ψ1" (p.4) | "X(t,x) the flow of b and … Φ : K → K the value of the flow at time t = 1" | D_tΦ(t,x) = b(t,Φ(t,x)), Φ(0,x) = x | `initial : trajectory 0 = id`; `solves : ∀ t ∈ Icc 0 1, ∀ p, HasDerivAt (fun s => trajectory s p) (velocity t (trajectory t p)) t`; `smoothTrajectory` | equivalent on [0,1]: the velocity is C^∞ and periodic, so it is Lipschitz in p uniformly for t ∈ [0,1]; by uniqueness for the ODE, `trajectory` is the flow of `velocity` on [0,1]. Field and flow cannot be decoupled. CHECKED |
| Mixed set | Ψ̂(A) | Φ(A) | Φ(1,A) | `finalColor X = X.trajectory 1 '' halfBand` | literal. CHECKED |
| Mixing condition | "For a fixed 0 < κ < 1/2, … for every ball B^x centered at a point x ∈ K with radius ε, one has κ·meas(B^x) ≤ meas(B^x ∩ Ψ̂(A)) ≤ (1 − κ)·meas(B^x)" (p.4) | "for every ball B_ε(x) … κ\|B_ε(x)\| ≤ \|B_ε(x) ∩ Φ(A)\| ≤ (1 − κ)\|B_ε(x)\|" | same, "every ball B of radius ε in T²" | `mixed A κ ε := ∀ p : Plane, let K := Metric.ball p ε; κ * volume.real K ≤ volume.real (K ∩ A) ∧ κ * volume.real K ≤ volume.real (K \ A)` | equivalent for ε < 1/2: (i) `finalColor X` is Borel (image of an open, σ-compact set under a continuous map), so vol(K \ A) = vol K − vol(K ∩ A) and the second conjunct is the upper bound; (ii) an open Euclidean disk of radius ε < 1/2 in ℝ² projects one-to-one onto the torus ball of radius ε (two points of the disk differ by less than 1, so not by a nonzero lattice vector); (iii) open vs closed ball differ by a circle of area 0; (iv) centres: all p ∈ ℝ² = all x ∈ K. For ε ≥ 1/2 the plane disk wraps around and the two definitions differ; the counterexample only uses ε < 1/4. CHECKED |
| Cost | "∫₀¹∫_K \|∇x f\| dx dt" (2.3); matrix norm not specified | "∫₀¹∫_K \|D_x b\| dx dt" | ‖D_xb‖_{L¹} = ∫₀¹∫_{T²}\|D_xb\| | `cost X = ∫ t in (0:ℝ)..1, ∫ p in unitCell, gradientSize (fderiv ℝ (X.velocity t) p)`, `gradientSize L = √(Σ_i ‖L e_i‖²)` (Frobenius) | equivalent up to a constant factor ≤ 2 between any two of the usual matrix norms on 2×2 matrices (operator ≤ Frobenius ≤ √2·operator; entrywise ℓ¹ ≤ 2·Frobenius), so "cost / \|log ε\| → 0" does not depend on the choice. Integral is genuine (see non-vacuity). CHECKED |
| Time | t ∈ [0,1] | t ∈ [0,1] | [0,1] | ODE, Jacobian and area on `Icc 0 1`; cost over `(0:ℝ)..1` | literal. CHECKED |
| Range of ε | not stated ("as ε → 0" is the motivation from the Lemma) | "for every 0 < ε < 1/4" | "mix(b) ≥ exp(−C‖D_xb‖)" | `Counterexample`: `ε n ∈ Ioo 0 (1/4)`, `ε → 0`; `LogLowerBound`: `ε ∈ Ioo 0 ε₀` for some `ε₀ > 0` | matches CdL's range and the "ε below some ε₀" reading. The literal unrestricted statement is degenerate (see quantifiers). CHECKED |
| Constant C | "there exists a constant C depending only on κ, κ′" (C > 0 implicit) | same | "constant C, depending only on κ and κ′" in the exponent | `∃ C > (0 : ℝ), ∃ ε₀ > (0 : ℝ), …` | literal (C > 0 made explicit; ε₀ added, which only makes the bound easier to hold and its negation harder). CHECKED |
| κ | fixed 0 < κ < 1/2, C may depend on it | same | fixed 0 < κ < 1/2 | `fraction = 1 / (64 * Real.pi)` ≈ 0.00497 only; `fraction_mem` proves it lies in (0, 1/2) | one value of κ. Enough to refute "for every κ there is C"; see quantifier analysis for what follows for other κ. CHECKED |

Lean texts (READ, `lean/Challenge.lean` lines 146–155):

```
def Counterexample : Prop :=
  ∃ (X : ℕ → IncompressibleFlow) (ε : ℕ → ℝ),
    (∀ n, ε n ∈ Ioo 0 (1/4 : ℝ)) ∧ Tendsto ε atTop (𝓝 0) ∧
    (∀ n, mixed (finalColor (X n)) fraction (ε n)) ∧
    Tendsto (fun n => cost (X n) / Real.log (1 / ε n)) atTop (𝓝 0)

def LogLowerBound : Prop :=
  ∃ C > (0 : ℝ), ∃ ε₀ > (0 : ℝ), ∀ (X : IncompressibleFlow) (ε : ℝ),
    ε ∈ Ioo 0 ε₀ → mixed (finalColor X) fraction ε → C * Real.log (1/ε) ≤ cost X
```

## Verdict on question 1 (first pass)

- `Bressan.counterexample` / `Bressan.no_logarithmic_lower_bound` say the negation of Bressan's
  Conjecture 1 (read as CdL state it, ε ∈ (0, 1/4), or with "ε small") **at the single fraction
  κ = 1/(64π)** and for exactly area-preserving flows (hence for every κ′ ∈ (0,1]). Relative to the
  full conjecture ("for every κ ∈ (0,1/2) and κ′ > 0 …") this is exactly what a refutation needs:
  one (κ, κ′) where no C works. CHECKED.
- `Counterexample` and `¬ LogLowerBound` are equivalent: the file proves `Counterexample →
  ¬ LogLowerBound` (`counterexample_refutes_bound`); conversely, from `¬ LogLowerBound` with
  C = 1/n and ε₀ = min(1/4, 1/n) one gets flows X n and radii ε n ∈ (0, 1/4), ε n → 0, with
  cost(X n) < (1/n)·log(1/ε n). CHECKED.
- Paper Theorem 1.2 vs `Superexponential.Main` (both `main` and `main_ambrosio` state the same
  `Main`): equivalent for every M with ε = e^{−M log M} < 1/2 (M > about 1.56); for
  1 ≤ M ≤ about 1.56 the Lean version speaks of plane disks of area πε² rather than torus balls,
  which is a different (not weaker, not stronger) statement in a regime irrelevant to the
  conjecture. The paper's own proof also uses |B| = πε². Matrix norm: any choice gives the same
  statement with another C. CHECKED.
- Paper Proposition 1.3 vs `Superexponential.Discrete`: equivalent up to (i) "carries A to A_h"
  read as equality up to a null set, (ii) n ≥ 1 required (0^{−J} is meaningless), (iii) h = 1/N
  with N ≥ n^J (the paper needs 1/h an integer to define A_h), (iv) moves restricted to columns of
  width ≤ 1 and squares of side in (0,1] (stronger on the witness). CHECKED.
- Paper Conjecture 1.1 ("mix(b) ≥ exp(−C‖D_xb‖_{L¹})") is a restatement of Bressan's (2.3) as
  ε ≥ exp(−cost/C), and it inherits the degenerate edge: the zero field has cost 0 and mixes A at
  some radius below 1 (for small κ, any radius a little above 1/4; for radius > √2/2 the torus
  ball is the whole torus), so the literal "mix(b) ≥ exp(−C·0) = 1" fails. It is not stated in
  Lean. Not a problem for the Lean statements, which use C > 0 and ε → 0. CHECKED.

## Non-vacuity (first pass)

1. Smoothness: field `smoothVelocity` of `IncompressibleFlow`. READ.
2. Field–flow relation: fields `initial` and `solves`; uniqueness argument above. CHECKED.
3. `fderiv` genuine: `velocity t` is C^∞ in p for each t (composition of the C^∞ uncurried map with
   p ↦ (t, p)), so `fderiv ℝ (X.velocity t) p` is the true spatial derivative, never the junk 0.
   Same for `fderiv ℝ (trajectory t) p` in `jacobian`. CHECKED.
4. Integrability: (t, p) ↦ Frobenius norm of D_p v(t,p) is continuous on ℝ×ℝ²; `unitCell` is
   bounded and measurable, so the inner integral is a genuine integral and continuous in t; the
   outer interval integral over [0,1] is genuine. No junk-0 Bochner integral. CHECKED.
5. Measurability of the mixed set: `halfBand` is open (a union of open strips); its image under
   the continuous `trajectory 1` is σ-compact, hence Borel. `volume.real` of K ∩ A and K \ A are
   finite and genuine. CHECKED.
6. Mixing not trivially true: for ε > 0 the disk is nonempty; for the identity flow the disk centred
   at height 1/4 with radius < 1/4 lies inside the band, so `mixed` fails there. CHECKED.
7. Hypotheses satisfiable in universal statements: `DoubleLogBound` quantifies over flows mixed at
   fraction 1/4 at radius ε < 1/16; `all_small_radii` (comparator-checked name) supplies such
   flows for every r ∈ (0, 1/4) with log(1/r) ≥ 4, so the hypothesis class is nonempty at small ε.
   CHECKED (as a reading of the two statements; relies on the proof of `all_small_radii`).
8. `Separation.SeparationBound`: `totalVariation` is a lower Lebesgue integral in [0, ∞] (no
   integrability junk); `ContDiffOn ℝ ∞ (uncurry f) (Icc 0 T ×ˢ univ)` makes `f t` differentiable
   in x for t ∈ [0,T] (compose with x ↦ (t, x), which maps into the set), so `fderiv` is genuine
   where it is integrated. CHECKED.

## Quantifiers (first pass)

Bressan, as CdL make it precise: ∀ κ ∈ (0,1/2) ∀ κ′ > 0 ∃ C > 0 ∀ smooth f satisfying (2.2)
∀ ε ∈ (0,1/4): Ψ̂ mixes A at scale ε with fraction κ ⇒ cost(f) ≥ C|log ε|.

A counterexample must give one κ and one κ′ ∈ (0,1] such that for every C > 0 there are f and
ε ∈ (0,1/4) with mixing and cost(f) < C|log ε|. `Counterexample` gives that with κ = 1/(64π),
κ′ = 1 (hence every κ′ ≤ 1), and more: ε n → 0 with cost/|log ε| → 0, which also refutes every
"ε < ε₀" reading. CHECKED.

What it does not give: since mixing with fraction κ₂ implies mixing with any κ₁ < κ₂, a
refutation at a small κ is the weakest refutation; it says nothing directly about, say, κ = 1/4.
For every κ ∈ (0,1/2) the refutation follows in a few lines from `all_small_radii` (fraction 1/4
and every-disk deviation ≤ 2/√L → 0), from `Superexponential.main` (deviation ≤ ε at radius ε),
from `ShortPaper.theorem_1_1`, or from `Consequences.superpolynomial_accuracy`: once the
deviation bound δ ≤ 1/2 − κ, the disk fraction lies in [κ, 1 − κ]. That "every κ" corollary is
not itself a Lean declaration in any of the three comparator lists (search of the library found
none). CHECKED.

## Comparator coverage (first pass)

`Bressan.counterexample` and `Bressan.no_logarithmic_lower_bound` are in `comparator.json`.
`Superexponential.main`, `Superexponential.discrete` and `Superexponential.Ambrosio.main_ambrosio`
are in `comparator-superexponential.json`. `main` and `main_ambrosio` have the same statement
`Main`; Comparator checks statements, so it cannot tell that `main_ambrosio` is proved "the way
Appendix A proves it" — that is a fact about the proof term, visible only in the library source.
READ.
