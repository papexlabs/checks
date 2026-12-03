# AI-assisted reading: Lean statements of `nitromannitol/Bressan-Mixing` against Bressan (2003)

Papex Labs. Reading done on 2026-12-03. This is a reading of statements against texts. It
does not build the Lean code, run Comparator or check any proof.

Labels used on every statement below:

- **READ**: read in the source named.
- **CHECKED**: worked out here; the working is shown next to it.
- **NOT CHECKED**: not settled here.

## Finding in one paragraph

The comparator-checked declarations `Bressan.counterexample` and `Bressan.no_logarithmic_lower_bound`
state the negation of Bressan's Conjecture 1 for one mixing fraction, κ = 1/(64π), and for smooth,
exactly area-preserving flows. Area-preserving flows meet Bressan's compression condition (2.2) for
every κ′ in (0,1]. For κ′ > 1, (2.2) cannot hold, so the conjecture says nothing there. Radii are
below 1/4 and tend to zero. With Bressan's constant C read as positive and ε as small (the reading
Crippa–De Lellis make explicit with 0 < ε < 1/4), this is exactly what a counterexample at that one
κ has to provide. CHECKED.

The Lean definitions agree with Bressan's on every item: the set A, the torus, the flow, balls of
radius exactly ε centred anywhere, the cost as a space-time L¹ integral, and the time interval [0,1].
Some differences are only null sets (the boundary lines of A, open versus closed balls). Others only
change the constant (the Frobenius matrix norm). The plane disks used in place of torus balls do not
matter at the radii used. CHECKED.

The statements are not vacuous. Smoothness, the field–flow relation, measurability of the mixed set
and integrability of the cost all follow from the fields of the structure `IncompressibleFlow`, so
`fderiv` and the integrals are never Mathlib's junk value 0. CHECKED.

- `Superexponential.Main`, stated by both `main` and `main_ambrosio`, is equivalent to the paper's
  Theorem 1.2. CHECKED.
- `Superexponential.Discrete` is the paper's Proposition 1.3 up to null sets. CHECKED.

What is not a Lean declaration:

- The refutation for every κ in (0,1/2). It follows in a few lines from the comparator-checked
  `all_small_radii` or `Superexponential.main` (working in §5). CHECKED.
- Bressan's own 2006 prize version, which fixes κ = 1/3 and so is not covered by the 1/(64π)
  statement alone. CHECKED.

## 1. What was read, and what was not

Commit read: `71096431d7207b7f39696080fdd9e3c958cf574c` ("Update README.md", 2026-12-02 19:45:53
−0500). The repository was cloned into `readings/bressan/repo/`. Nothing in it was built or run.

Sources downloaded into `readings/bressan/sources/`:

- `bressan-math0302228.pdf`: Bressan, *A lemma and a conjecture on the cost of rearrangements*,
  arXiv math/0302228v1. All 4 pages read. READ.
- `crippa-delellis-crelle2008-published-zora.pdf`: Crippa–De Lellis, J. Reine Angew. Math. 616
  (2008). This is the published version as deposited in ZORA, fetched through the Wayback Machine
  because the UZH sites block automated clients. Read: the title page, the passage of §1 on Bressan's
  conjectures, and all of §6 (journal pp. 40–42: Conjecture 6.1, Theorem 6.2 and its proof,
  Remark 6.3). READ.
- `crippa-delellis-preprint-uzh-wayback2021.pdf`: the authors' preprint. Only §6 was read, to compare
  it with the published text. The statement of Conjecture 6.1 and Theorem 6.2 is the same. READ.
- `bressan-2006-prize-note.pdf`: Bressan, *Prize offered for the solution of a problem on mixing
  flows* (2006, with an addendum dated 2011), the manuscript the paper cites as `bressan-online`. All
  4 pages read. This was not in the brief; it is Bressan's own later statement of the problem.
  READ.

Repository files read:

- `lean/Challenge.lean`, all 876 lines. READ.
- `lean/SuperexponentialChallenge.lean` and all six files of `lean/SuperexponentialChallenge/`
  (`Statement`, `Torus`, `Appendix`, `AppendixFields`, `AmbrosioStatements`, `Section2Defs`). READ.
- `lean/DoubleLogChallenge.lean`, in full. `lean/DoubleLogChallenge/Statement.lean` was diffed
  against `lean/Bressan/Statement.lean`: they are identical apart from a comment and the import
  line. READ.
- Lines 91–757 of `Challenge.lean` diffed against `lean/Bressan/Statement.lean`: identical apart from
  the import. READ.
- The three `comparator*.json`, the three `*Solution.lean`, `lean/lakefile.toml` and
  `lean/lean-toolchain`. READ.
- `paper/bressan.tex`, all 305 lines. READ.
- From the library: the first 25 lines of `lean/Bressan/Counterexample.lean` and the first 40 lines of
  `lean/Superexponential/Smoothing/Base.lean`. Ripgrep searches for `sorry`, `axiom`, the theorem
  names, and any cross-reference between `Superexponential` and `Bressan.TwoDirections`. READ.
- Second pass only: `references/formulations.md`, `lean/README.md` and the top-level `README.md`.
  READ.

Pinned Mathlib (commit `81a5d257…`), parts checked:

- `PiLp.dist_eq_of_L2` and `EuclideanSpace.dist_eq`: the distance on `EuclideanSpace` is the L²
  distance. READ.
- `EuclideanSpace.volume_ball`: in dimension 2 the volume of a ball is r²·π. READ.
- `EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp`: `volume` is Lebesgue measure. READ.

Not read:

- The agent-generated papers in `proofs/` (`.tex` and `.pdf`).
- `history/`, `research/` and `site/`.
- `paper/AGENT-GUIDE.md`, `paper/README.md` and `references/README.md`.
- Every library proof file apart from the lines listed above.
- The published Padova version of Bressan (pp. 97–102). Only arXiv v1 was read.
- Ambrosio (2004), Cooperman (2023), Hadžić–Seeger–Smart–Street (2018), Huysmans–Said (2025) and
  Brué–Colombo–Johansson (2025).
- The Comparator source code.
- Mathlib beyond the lemmas listed above.

The blind first pass is in `first-pass.md`. It was written before `references/formulations.md`,
`lean/README.md` and the top-level `README.md` were opened.

## 2. Mapping table: Bressan's Conjecture 1 and `Bressan.Counterexample` / `Bressan.LogLowerBound`

Citations:

- **B03**: Bressan 2003, arXiv v1, §2. A and the torus are on p. 3; the rest is on p. 4.
- **CdL**: Crippa–De Lellis 2008, §6, pp. 40–41.
- **paper**: `paper/bressan.tex`, by line number.
- **Lean**: `lean/Challenge.lean`, by line number. The same definitions are copied verbatim in
  `Bressan/Statement.lean` and `DoubleLogChallenge/Statement.lean`. The definitions with the same
  names in `SuperexponentialChallenge/Statement.lean` have the same text, in namespace
  `Superexponential`.

| Item | B03 (exact quote) | CdL | paper | Lean | Relation |
|---|---|---|---|---|---|
| Torus | "consider the two-dimensional torus K ≐ ℝ²/ℤ², with coordinates x = (x1, x2) ∈ [0, 1[ × [0, 1[" (p. 3) | "torus K = ℝ²/ℤ²", "coordinates x = (x1, x2) ∈ [0,1[ × [0,1[" | "T² = ℝ²/ℤ²" (l. 48) | `abbrev Plane := EuclideanSpace ℝ (Fin 2)` (l. 100), with `periodic : ∀ t p k, velocity t (p + lattice k) = velocity t p` and `equivariant : ∀ t p k, trajectory t (p + lattice k) = trajectory t p + lattice k` (ll. 115–116). Areas are taken on `unitCell := {p \| ∀ i, p i ∈ Ico 0 1}` (l. 104). | **Equivalent.** A ℤ²-periodic field with ℤ²-equivariant trajectories is the lift of a field and flow on K. CHECKED |
| Set A | "A ≐ {(x1, x2) ; 0 ≤ x2 ≤ 1/2} ⊂ K" (p. 3) | "A = {(x1, x2) : 0 ≤ x2 ≤ 1/2} ⊂ K" | "A := {x ∈ T² : 0 ≤ x2 < 1/2}" (l. 50) | `def halfBand : Set Plane := {p \| Int.fract (p 1) ∈ Ioo 0 (1/2 : ℝ)}` (l. 106); `p 1` is x2 | **Equivalent.** The three sets differ only on the lines x2 ∈ {0, 1/2} mod 1, which have area 0. The time-one map preserves area and is a bijection, so the images differ by a set of area 0, and every area in the mixing condition is the same. CHECKED |
| Field regularity | "Let f : [0, 1] × K ↦ ℝ² be a time dependent vector field on K"; Conjecture 1: "Let f = f(t, x) be a smooth vector field on K" (p. 4) | "b : [0, 1] × K → ℝ² is a smooth time-dependent vector field" | "smooth divergence-free vector field b on [0,1] × T²" (l. 84) | `smoothVelocity : ContDiff ℝ ∞ (Function.uncurry velocity)` (l. 113): jointly C^∞ on all of ℝ × ℝ² | **Stronger on the witness.** Every Lean field, restricted to [0,1] × K, is one of Bressan's fields. For a counterexample this is the safe direction. CHECKED |
| Compression | "the associated flow Ψt is nearly incompressible so that, for some κ′ > 0, κ′meas(Ω) ≤ meas(Ψt(Ω)) ≤ (1/κ′) meas(Ω), (2.2) for all Ω ⊂ K and t ∈ [0, 1]" (p. 4) | (29), same text | divergence-free (l. 48, l. 84) | `jacobian : ∀ t ∈ Icc (0 : ℝ) 1, ∀ p, (fderiv ℝ (trajectory t) p).toLinearMap.det = 1` and `preservesArea : ∀ t ∈ Icc (0 : ℝ) 1, MeasurePreserving (trajectory t) volume volume` (ll. 120–122) | **Narrower class (κ′ = 1).** Area preservation gives (2.2) for every κ′ ∈ (0,1]. For κ′ > 1, (2.2) fails for Ω = K (|Ψt(K)| = 1, so κ′·1 ≤ 1 forces κ′ ≤ 1), so the conjecture is empty there. A counterexample in the narrower class therefore covers every κ′ for which the conjecture says anything. Jacobian one also forces div v(t,·) = 0 on [0,1]: by Liouville, d/dt det DΦt = (div v)(t, Φt)·det DΦt, and Φt is onto. CHECKED |
| Flow | "denote by t ↦ x(t) ≐ Ψt(y) the solution of the Cauchy problem ẋ(t) = f(t, x(t)), x(0) = y. (2.1) … let Ψ̂ ≐ Ψ1 be the value of the flow map at time t = 1" (p. 4) | "X(t, x) the flow of b and … Φ : K → K the value of the flow at time t = 1" | "Φ: [0,1] × T² → T² that solves D_tΦ(t,x) = b(t,Φ(t,x)) with Φ(0,x) = x" (l. 56) | `initial : trajectory 0 = id`; `solves : ∀ t ∈ Icc (0 : ℝ) 1, ∀ p, HasDerivAt (fun s => trajectory s p) (velocity t (trajectory t p)) t` (ll. 117–119) | **Equivalent on [0,1].** The velocity is C^∞ and periodic, so D_p v is bounded on [0,1] × [0,1]² and v is Lipschitz in p, uniformly in t ∈ [0,1]. By uniqueness of ODE solutions, `trajectory` is the flow of `velocity`. Field and flow cannot be chosen apart. CHECKED |
| Mixed set | Ψ̂(A) | Φ(A) | Φ(1, A) | `def finalColor (X : IncompressibleFlow) : Set Plane := X.trajectory 1 '' halfBand` (l. 140) | **Literal**: forward image at time 1. CHECKED |
| Mixing condition: balls | "for every ball B^x centered at a point x ∈ K with radius ε" (p. 4) | "for every ball B_ε(x)" | "every ball B of radius ε in T²" (l. 58) | `∀ p : Plane, let K := Metric.ball p ε` (ll. 136–137): open Euclidean disks in the plane, every centre, radius exactly ε | **Equivalent for ε < 1/2.** (i) Mathlib's distance on `EuclideanSpace` is L² (READ in pinned Mathlib), so these are round disks. (ii) Two points of an open disk of radius ε < 1/2 differ by less than 1, never by a nonzero lattice vector, so the disk projects one-to-one onto the torus ball of radius ε. (iii) Open and closed balls differ by a circle of area 0. (iv) Every centre in ℝ² is every centre in K. For ε ≥ 1/2 a plane disk wraps around and differs from a torus ball, but every Lean statement about Conjecture 1 uses ε < 1/4. CHECKED |
| Mixing condition: inequality | "κ · meas(B^x) ≤ meas(B^x ∩ Ψ̂(A)) ≤ (1 − κ) · meas(B^x)" (p. 4) | "κ\|Bε(x)\| ≤ \|Bε(x) ∩ Φ(A)\| ≤ (1 − κ)\|Bε(x)\|" | "κ\|B\| ≤ \|B ∩ Φ(1,A)\| ≤ (1−κ)\|B\|" (l. 60) | `κ * volume.real K ≤ volume.real (K ∩ A) ∧ κ * volume.real K ≤ volume.real (K \ A)` (l. 138) | **Equivalent.** `finalColor X` is the continuous image of the open, hence σ-compact, set `halfBand`, so it is σ-compact and Borel. Then vol(K \ A) = vol K − vol(K ∩ A), and the second conjunct is the upper bound. CHECKED |
| Mixing fraction κ | "For a fixed 0 < κ < 1/2" (p. 4); C may depend on κ | "For a fixed 0 < κ < 1/2" | "Fix 0 < κ < 1/2" (l. 58) | `def fraction : ℝ := 1 / (64 * Real.pi)` (l. 142), ≈ 0.00497; `theorem fraction_mem : fraction ∈ Ioo 0 (1/2 : ℝ)` (l. 157, with proof) | **One value of κ.** Enough to refute "for each κ there is C". It is the weakest such refutation (§5). CHECKED |
| Cost | "∫₀¹ ∫_K \|∇x f\| dx dt ≥ C \|log ε\|. (2.3)"; "cost (measured by the total variation)" (p. 4); the matrix norm is not stated | "∫₀¹∫_K \|D_x b\| dx dt ≥ C\|log ε\|" | "‖D_xb‖_{L¹} = ∫₀¹∫_{T²}\|D_xb(t,x)\| dx dt" (l. 54) | `def cost (X : IncompressibleFlow) : ℝ := ∫ t in (0 : ℝ)..1, ∫ p in unitCell, gradientSize (fderiv ℝ (X.velocity t) p)` (ll. 132–133), with `gradientSize L := Real.sqrt (∑ i : Fin 2, ‖L (EuclideanSpace.single i (1 : ℝ))‖ ^ 2)` (Frobenius) | **Equivalent up to a constant factor of at most 2.** On 2×2 matrices, operator ≤ Frobenius ≤ √2·operator, and entrywise ℓ¹ ≤ 2·Frobenius (Cauchy–Schwarz). So "cost / \|log ε\| → 0" does not depend on the norm, and only C changes. The cost is a space-time L¹ norm of the spatial derivative over one period cell, as in all three texts. CHECKED |
| Time interval | t ∈ [0,1]; Ψ̂ = Ψ1 | t ∈ [0,1] | [0,1] | ODE, Jacobian and area conditions on `Icc 0 1`; cost over `(0:ℝ)..1` | **Literal.** The velocity outside [0,1] does not enter. CHECKED |
| Range of ε | not stated | "for every 0 < ε < 1/4" | not stated (Conjecture 1.1 is in terms of mix(b)) | `Counterexample`: `(∀ n, ε n ∈ Ioo 0 (1/4 : ℝ)) ∧ Tendsto ε atTop (𝓝 0)`; `LogLowerBound`: `ε ∈ Ioo 0 ε₀` with `∃ ε₀ > 0` (ll. 148, 154–155) | **Matches CdL's range and the "ε small" reading.** The unrestricted literal reading is degenerate (§5). CHECKED |
| Constant | "there exists a constant C depending only on κ, κ′" (p. 4) | same | "a constant C, depending only on κ and κ′" (l. 72) | `∃ C > (0 : ℝ), ∃ ε₀ > (0 : ℝ), ∀ (X : IncompressibleFlow) (ε : ℝ), ε ∈ Ioo 0 ε₀ → mixed (finalColor X) fraction ε → C * Real.log (1/ε) ≤ cost X` (ll. 153–155) | **Literal**, with C > 0 made explicit. C ≤ 0 would make the bound trivially true. For ε < 1, log(1/ε) = \|log ε\|. CHECKED |

The two Lean propositions, verbatim (`lean/Challenge.lean` ll. 146–155; READ):

```lean
def Counterexample : Prop :=
  ∃ (X : ℕ → IncompressibleFlow) (ε : ℕ → ℝ),
    (∀ n, ε n ∈ Ioo 0 (1/4 : ℝ)) ∧ Tendsto ε atTop (𝓝 0) ∧
    (∀ n, mixed (finalColor (X n)) fraction (ε n)) ∧
    Tendsto (fun n => cost (X n) / Real.log (1 / ε n)) atTop (𝓝 0)

def LogLowerBound : Prop :=
  ∃ C > (0 : ℝ), ∃ ε₀ > (0 : ℝ), ∀ (X : IncompressibleFlow) (ε : ℝ),
    ε ∈ Ioo 0 ε₀ → mixed (finalColor X) fraction ε → C * Real.log (1/ε) ≤ cost X
```

The checked theorems are `theorem counterexample : Counterexample` and `theorem
no_logarithmic_lower_bound : ¬ LogLowerBound` (ll. 755–757). READ.

`Counterexample` and `¬ LogLowerBound` are equivalent. The file proves `Counterexample → ¬
LogLowerBound` (`counterexample_refutes_bound`, l. 165, with its proof). For the converse, apply
`¬ LogLowerBound` with C = 1/n and ε₀ = min(1/4, 1/n). This gives Xₙ and εₙ ∈ (0, 1/4) with εₙ → 0
and cost(Xₙ) < (1/n)·log(1/εₙ), where log(1/εₙ) > 0. CHECKED.

**Answer to question 1, Conjecture 1.** The two declarations state the negation of Bressan's
Conjecture 1 at κ = 1/(64π) and κ′ ∈ (0,1], in the readings where ε is restricted (CdL's
0 < ε < 1/4, or ε below some ε₀). The ratio cost/|log ε| → 0 along εₙ → 0 is more than one failing
pair per C: it also rules out every "ε < ε₀(κ, κ′)" reading. CHECKED.

Relative to the full conjecture (for every κ ∈ (0, 1/2)) the statement is narrower, because it fixes
κ. A single κ suffices to refute a "for every κ" claim, but it is the weakest such refutation (§5).
CHECKED.

### 2a. Theorem 1.2, Proposition 1.3 and Lemma A.1 of `paper/bressan.tex`

`Superexponential.main` and `Superexponential.Ambrosio.main_ambrosio` both have type `Main`
(`SuperexponentialChallenge.lean` ll. 130 and 156). As statements they are identical. READ.

| Paper (exact) | Lean (exact) | Relation |
|---|---|---|
| Thm 1.2 (ll. 83–89): "There is a constant C>0 such that, for every M ≥ 1, there is a smooth divergence-free vector field b on [0,1]×T² with ‖D_xb‖_{L¹} ≤ CM whose flow satisfies \| \|B∩Φ(1,A)\|/\|B\| − 1/2 \| ≤ ε for every ball B of radius ε, where ε := e^{−M log M}." | `def Main : Prop := ∃ C > (0 : ℝ), ∀ M : ℝ, 1 ≤ M → ∃ X : IncompressibleFlow, (∀ t ∈ Icc (0 : ℝ) 1, ∀ p, divergence (X.velocity t) p = 0) ∧ cost X ≤ C * M ∧ ∀ p : Plane, deviation X (Real.exp (-(M * Real.log M))) p ≤ Real.exp (-(M * Real.log M))`, with `deviation X r p := \|volume.real (Metric.ball p r ∩ finalColor X) / (Real.pi * r ^ 2) - 1/2\|` and `divergence f p := LinearMap.trace ℝ Plane (fderiv ℝ f p).toLinearMap` (`SuperexponentialChallenge/Statement.lean` ll. 139–169) | **Equivalent for every M ≥ 1, up to the constant set by the matrix norm.** For ε < 1/2, plane disks are torus balls (§2), and vol(ball) = πε² (`EuclideanSpace.volume_ball`, READ). For ε ≥ 1/2, that is M up to about 1.56, both conditions hold automatically: every blue fraction lies in [0,1], so the distance from 1/2 is at most 1/2 ≤ ε. The paper's own proof also divides by \|B\| = πε² (l. 257). C is existential, so the Frobenius norm only rescales it. The divergence-free clause is explicit; smoothness, the flow and the cost are as in §2. CHECKED |
| Prop 1.3 (ll. 137–139): "There is a constant C > 0 such that, for all n,J ∈ ℕ, there exists a sequence of shifts and turns of total cost at most C(n+J) that carries A to A_h for some h ≤ n^{−J}." Shift: "moves a column ([α,β]×ℝ) mod ℤ² up or down by a distance s and costs 2s"; turn: "rotates a square of side length ℓ by a quarter turn and costs ℓ²" (l. 91) | `def Discrete : Prop := ∃ C > (0 : ℝ), ∀ n J : ℕ, 1 ≤ n → ∃ ms : List Move, (∀ m ∈ ms, m.Valid) ∧ totalCost ms ≤ C * (n + J) ∧ ∃ N : ℕ, (n : ℝ) ^ J ≤ N ∧ volume ((compose ms '' stripes 1) ∆ stripes (1 / (N : ℝ))) = 0`. Shift cost is `2 * \|s\|`, turn cost is `ℓ ^ 2`; `Valid` requires column width ≤ 1 and side ℓ ∈ (0,1]; `compose` applies the first move first (ll. 64–98, 155–159) | **Equivalent up to null sets.** (i) "Carries A to A_h" becomes "the image differs from A_h by area 0". That is literally weaker, but it is all Appendix A uses (it needs only \|Φ_δ(A) △ A_h\| small). (ii) n ≥ 1, since n = 0 makes n^{−J} meaningless. (iii) h = 1/N with N ≥ n^J; the paper needs 1/h to be an integer to define A_h (l. 100). (iv) The validity constraints are stronger on the witness. The move order agrees with l. 165 ("ψ1 ψ2 … is the map ψ2∘ψ1"). CHECKED |
| Lemma A.1 (ll. 246–248): "Every shift and every turn … is the time-one map of the regular Lagrangian flow, in the sense of [Ambrosio, Definition 6.1], of a divergence-free vector field v: T²→ℝ² of bounded variation with \|Dv\|(T²) at most 8 times its cost." | `MovesAreFlows`: every valid move has a measurable, bounded, distributionally divergence-free `v` with `totalVariation v ≤ ENNReal.ofReal (8 * m.cost)` and some `X` with `IsRegularLagrangianFlow (v ∘ project) X ∧ ∀ᵐ x, project (X 1 x) = m.map (project x)` (`Appendix.lean` ll. 90–95) | **"a" regular Lagrangian flow, not "the".** Uniqueness is stated separately for these fields (`shiftUniqueness`, `turnUniqueness`, comparator-checked). Ambrosio's Definition 6.1 was not opened, so the definition `IsRegularLagrangianFlow` was not compared with it. NOT CHECKED. This does not enter the statement of `Main`. READ |

## 3. Non-vacuity, item by item

1. **Smoothness.** This is a field of the structure:
   `smoothVelocity : ContDiff ℝ ∞ (Function.uncurry velocity)`, and the same for `trajectory`.
   With `open scoped ContDiff`, `∞` is C^∞ (not analytic). READ.
2. **Relation between field and flow.** Guaranteed by the fields `initial` and `solves`. Uniqueness of
   ODE solutions makes `trajectory` the flow of `velocity` on [0,1], so the cost and the mixing
   condition refer to the same motion. CHECKED (argument in §2, Flow row).
3. **`fderiv` is genuine.** For each t, p ↦ velocity(t, p) is the C^∞ map `uncurry velocity`
   composed with p ↦ (t, p), so it is differentiable everywhere and `fderiv` is the true spatial
   derivative, never the junk 0. The same holds for `fderiv ℝ (trajectory t) p` in `jacobian` and for
   `divergence` in `Main`. CHECKED.
4. **Integrability of the cost.** (t, p) ↦ Frobenius norm of D_p v(t, p) is continuous on ℝ × ℝ²
   and bounded on [0,1] × [0,1]². `unitCell` is bounded and measurable. So the inner Bochner integral
   is a genuine integral, continuous in t, and the interval integral over [0,1] is genuine. The cost
   cannot be an artificial 0. CHECKED.
5. **Measurability of the mixed set.** `halfBand` is open (a union of open strips). Its image under
   the continuous map `trajectory 1` is σ-compact, hence Borel, so the areas in `mixed` and
   `deviation` are genuine. `MeasurePreserving` includes measurability of `trajectory t`. CHECKED.
6. **Areas of disks.** `volume` on `EuclideanSpace ℝ (Fin 2)` is Lebesgue measure, and the volume of
   a ball is πr² (pinned Mathlib). READ. All `volume.real` values here are finite. CHECKED.
7. **Mixing is not trivially true.** For ε > 0 the disk is nonempty. For the identity flow, the disk
   of radius below 1/4 centred at height 1/4 lies inside the band, so `mixed` fails. The radii in the
   statements are at least positive (`Ioo 0 _`). CHECKED.
8. **The "no lower bound" theorems.** `¬ LogLowerBound`, `¬ SeparationBound …` and `¬ Conjecture2`
   are negations of universal statements, so their proofs must exhibit witnesses that meet every
   hypothesis (an `IncompressibleFlow` or a smooth flow, mixing, area preservation). Their
   hypotheses are therefore satisfiable, provided the proofs check (separate run). The conclusions
   they violate use genuine quantities (items 3–6). For `SeparationBound`, `totalVariation` is a
   lower Lebesgue integral in [0, ∞], so integrability does not arise.
   `ContDiffOn ℝ ∞ (uncurry f) (Icc 0 T ×ˢ univ)` makes `f t` differentiable for t ∈ [0,T]: compose
   with x ↦ (t, x), which maps into that set. CHECKED.
9. **Hypotheses of the lower-bound theorems are satisfiable.**
   - `DoubleLog.DoubleLogBound` concerns flows mixed with fraction 1/4 at radius ε < 1/16.
     `all_small_radii` (comparator-checked) supplies such flows for every r with log(1/r) ≥ 4
     (r ≤ e⁻⁴ ≈ 0.018). CHECKED.
   - `TwoDirections.LowerBound` needs a measurable κ-mixed E within area κ/8 of the image.
     `TwoDirections.sharpness` supplies words whose image is itself κ-mixed. That the image is
     measurable is the README's claim. NOT CHECKED.
   - `Turns.LowerBound` and `StripesLowerBound` are met by the stripes A_h, which are measurable, and
     the words of `construction_cost`. CHECKED, as a reading of the statements.
10. **Lemma A.1 and the Ambrosio statements.**
   - In `DivergenceFree` and `totalVariation`, v is required bounded and measurable and the test
     fields are C^∞ and periodic, so the integrals over `unitCell` are genuine.
     `IsRegularLagrangianFlow` states `IntervalIntegrable` explicitly.
   - `mollify` is a genuine convolution: the field is bounded and measurable, the bump is continuous
     with compact support.
   - `MollifiedFlowsConverge` quantifies over all flows of the mollified field. A smooth, bounded,
     periodic field has a global flow, so it is not empty. CHECKED.
   - The existence of that flow (`SmoothFlows`) is defined in the challenge but is not among the
     comparator-checked theorems. READ.

## 4. Comparator coverage

- `comparator.json` lists 28 names. Among them are `Bressan.counterexample` and
  `Bressan.no_logarithmic_lower_bound`, so the "Conjecture 1 fails at κ = 1/(64π)" statement itself is
  comparator-checked, not only in the library. READ.
- The same file lists `all_small_radii`, `joint_accuracy`, `superpolynomial_accuracy`,
  `band_theorem`, all Conjecture 2 names, the `Turns`, `TwoDirections` and `ShortPaper` names. READ.
- `comparator-superexponential.json` lists 17 names: `main`, `discrete`, `movesAreFlows`, the nine
  Section 2 claims, `main_ambrosio` and the four Ambrosio cases. These cover Theorem 1.2,
  Proposition 1.3, Lemma A.1 and Section 2 as attributed in the README. READ.
- `comparator-double-log.json` lists `doubleLogBound` and `scaleBound`. READ.

Not a comparator-checked declaration, and found nowhere in the library by search:

- The negation of the conjecture for every κ ∈ (0, 1/2).
- Bressan's 2006 version (κ = 1/3, left half).
- Any link between `Superexponential.Move` and `Bressan.TwoDirections.Move`, which the paper's claim
  "optimal among compositions of turns, half turns of rectangles, and horizontal and vertical shears,
  which include the shifts" (l. 149) relies on. (CHECKED informally: a shift by s of a column of
  width < 1 is a vertical shear by s·1_[α,β], with variation 2|s|, and a quarter turn of a square is
  a `Turns.Move.turn`, so the costs agree.)
- The negation of the paper's Conjecture 1.1.

READ (ripgrep).

`main` and `main_ambrosio` state the same `Main`, so Comparator cannot distinguish them. That
`main_ambrosio` follows Appendix A's route is a property of its proof, visible only in
`Superexponential/Ambrosio/Main.lean` (one line seen: `main_of_turn turnUniqueness turnStability`).
READ; the route itself was NOT CHECKED.

How Comparator uses `"definition_names": []` comes from the repository's description (Comparator
checks that every definition used in the statements is identical). The Comparator source was not
read. NOT CHECKED.

## 5. Quantifier analysis

**Bressan 2003, as written.** For a fixed κ ∈ (0, 1/2) and κ′ > 0: ∃ C (depending only on κ, κ′)
∀ smooth f satisfying (2.2): Ψ̂ mixes A up to scale ε ⇒ ∫∫|∇f| ≥ C|log ε|. The range of ε and the
sign of C are not stated. READ.

**The literal reading is degenerate.** Take f ≡ 0 (cost 0, area-preserving).

- Its image A mixes at radius 0.26 with κ = 1/(64π). Numerically, the smallest colour fraction over
  disk centres is 0.009 ≥ 0.00497.
- For every κ < 1/2 it mixes at every radius ε ∈ (√2/2, 1): a torus ball of that radius is the whole
  torus, which is exactly half blue.
- There |log ε| > 0, so cost 0 < C|log ε| for every C > 0.

So the bound "at every ε" with C > 0 is false for trivial reasons. The meaningful readings restrict
ε. CHECKED (numeric script in the session; geometry as stated).

**Crippa–De Lellis.** Same, with "for every 0 < ε < 1/4" (Conjecture 6.1). Their Remark 6.3 explains
that 1/4 is where translations stop mixing. READ.

**Bressan 2006 (prize note).** "There exists a constant β > 0 such that … For any ε ∈ ]0, 1/4] and
T > 0, if f … is a smooth, divergence-free vector field on Q whose flow Ψ_T mixes the sets A, A′ up
to scale ε, then ∫₀ᵀ∫_Q |∇x f| dxdt ≥ β · |ln ε|". Here A = {0 ≤ x1 < 1/2}, and mixing means each
of A and A′ fills at least 1/3 of every open ball of radius ε, which is κ = 1/3. Remark 1 calls the
2003 statement "a slightly more general form". READ.

**What a counterexample must give** (CdL reading): one κ ∈ (0,1/2) and one κ′ ∈ (0,1] such that for
every C > 0 there are a smooth f satisfying (2.2) and an ε ∈ (0,1/4) with Ψ̂ mixing A at scale ε
(fraction κ) and cost < C|log ε|. CHECKED.

**What the Lean theorem gives.** κ = 1/(64π), κ′ = 1, hence every κ′ ≤ 1. A sequence εₙ → 0 in
(0,1/4) with cost/|log εₙ| → 0. That is more than required: it also defeats any ε₀(κ,κ′). CHECKED.

**What does not follow from `counterexample` alone.** Mixing with fraction κ₂ implies mixing with any
smaller κ₁, so Conjecture(κ₁) implies Conjecture(κ₂) when κ₁ < κ₂. A refutation at a small κ is
therefore the weakest. `counterexample` by itself leaves open κ = 1/4, κ = 1/3, and so leaves open
Bressan's 2006 prize statement. Smallest separating example: a family that is 1/(64π)-mixed but has,
at each radius, one disk only 10% blue. The statement of `Counterexample` does not exclude its flows
being like that. Confidence: high. CHECKED.

**What does follow for every κ, and is not a Lean declaration.**

- `all_small_radii` (comparator-checked): for every r < 1/4 with L = log(1/r) ≥ 4, a flow of cost
  ≤ C·L/log L whose every disk of radius r has blue fraction within 2/√L of 1/2. READ.
- Given κ ∈ (0,1/2), take r so small that 2/√L ≤ 1/2 − κ. Each disk is then at least κ blue, and,
  because vol(ball) = πr² and the blue set is measurable, at least κ white. So the flow is κ-mixed,
  with cost/L ≤ C/log L → 0. That is the CdL-reading refutation for every κ ∈ (0,1/2) and
  κ′ ∈ (0,1]. CHECKED.
- The same works from `Superexponential.main` (distance from 1/2 ≤ ε at radius ε = e^{−M log M},
  cost ≤ CM = O(L/log M)), from `ShortPaper.theorem_1_1`, and from
  `Consequences.superpolynomial_accuracy`. CHECKED.
- For the 2006 statement, also swap the coordinates (x1, x2) ↦ (x2, x1). This isometry of the torus
  takes the lower half to the left half and conjugates the field. It changes neither the Frobenius
  norm of D_x f nor any ball, so the 1/3 version fails too once 2/√L ≤ 1/6. CHECKED.
- None of these steps is a Lean declaration. `Superexponential.IncompressibleFlow` and
  `Bressan.IncompressibleFlow` are distinct types with the same text, so even the `main` route would
  need a small bridge. READ.

**The paper's own restatement (Conjecture 1.1, ll. 67–76).** "mix(b) ≥ exp(−C‖D_xb‖_{L¹})", with
mix(b) "the smallest scale ε that Φ(1,·) mixes A down to". By the f ≡ 0 example above, mix(0) ≤ 0.26
for small κ, and mix(0) ≤ 0.71 for every κ, which is below exp(0) = 1. So this restatement, read
literally on the unit torus, fails for the zero field. It would need a constant factor or a range of
ε. It is not formalized, and Theorem 1.2 refutes every version with such a factor. This is a point
about the paper's wording, not about the Lean code. CHECKED.

## 6. "Further results" table of the top-level README: what each Lean statement covers

The README says the natural-language proofs of these were generated by AI agents and not read by
the authors. READ. One sentence per row:

1. **"Bressan's Conjecture 1 fails … cost O(log(1/ε)/log log(1/ε))".** Lean covers this for smooth,
   exactly area-preserving flows: at fraction 1/(64π) no C > 0 and ε₀ > 0 give cost ≥ C·log(1/ε)
   (`no_logarithmic_lower_bound`, `counterexample`), and `all_small_radii` gives cost ≤ C·L/log L
   with every disk of radius r between 1/4 and 3/4 blue and within 2/√L of 1/2. Other fractions
   follow by the unformalized step of §5. READ / CHECKED.
2. **"Bressan's Conjecture 2 … fails".** `separation_bound_fails_dimension` and
   `compact_separation_bound_fails` state that for every m ≥ 2, every c > 0 and arbitrarily small ε,
   the inequality (2.4) fails with κ′ = 1, also for compact X and Y. `not_conjecture2` refutes the
   reading where c depends only on m and κ′ and the bound is required for all ε ∈ (0,1); Bressan did
   not say what C may depend on. READ / CHECKED (reading of `SeparationBound` against B03 p. 4).
3. **"Among compositions of turns of rectangles and vertical shears, the rate … is optimal".**
   `Turns.lower_bound` covers finite words of rectangle turns (half turns, or ±π/2 of squares, sides
   in (0,1]) and vertical shears by 1-periodic BV profiles, costed as Σ(longer side)² + Σ variation.
   It states ρ + σ ≥ κL/(32(6 + log(1 + 32L))) − 1 when the image is within κ/8 of a measurable
   κ-mixed set and ε < (κ/16)². `construction_cost` gives words of cost ≤ 2B + 15J + 3. These
   concern a discrete class of maps with the papers' cost convention, not smooth flows. READ.
4. **"The same rate is optimal when shears act in both coordinate directions".**
   `TwoDirections.lower_bound` states cost ≥ (κ/6400)·L/log L for 0 < κ < 1/2 and 0 < ε ≤ e⁻¹⁶,
   for words that also include horizontal shears. `sharpness` gives, for each κ, words of cost
   O(L/log L) whose image is κ-mixed. Again a discrete class, and no Lean declaration places the
   paper's shifts in it (§4). READ.
5. **"Every smooth area-preserving flow that mixes at scale ε costs at least a constant times
   log log(1/ε)".** `DoubleLogBound` covers smooth, exactly area-preserving flows (κ′ = 1) mixed with
   fraction exactly 1/4 at radius ε < 1/16, which also covers κ ≥ 1/4. It gives
   cost ≥ 10⁻¹⁵·log log(1/ε). It says nothing about fractions below 1/4, nor about nearly
   incompressible flows; the README row omits the fraction, the Lean README states it. READ / CHECKED.

## 7. Second pass: where my reading and the authors' notes differ

The authors' notes are `references/formulations.md` and `lean/README.md`, read after `first-pass.md`.

Points where they and I agree:

- Their quotation of Bressan's Conjecture 1 in `formulations.md` matches the arXiv text I read. READ.
- They disclose that other fractions "follow from this bound but are not stated as separate
  declarations". This is my §5. READ.
- Their treatment of the matrix norm, the null-set difference in A, κ′ ∈ (0,1], one-to-one
  projection of disks of radius ≤ 1/2, and continuity of the cost integrand matches mine. READ.

Differences, and points they disclosed that I had missed:

1. **Every-ε reading.** `lean/README.md` says Conjecture 1 asks "for the bound at every ε" and that
   `LogLowerBound` is "therefore weaker … and its negation is stronger". That is true as logic, but
   the every-ε reading is already false for the zero field (§5). The meaningful comparison is with
   CdL's 0 < ε < 1/4, which `formulations.md` does mention. They make the "fails trivially for
   large ε" point for Conjecture 2 but not for Conjecture 1. The Lean statements are not affected.
   CHECKED.
2. **Bressan's 2006 prize statement** (κ = 1/3, left half, divergence-free, ε ∈ (0,1/4]) is not
   discussed in either note, although the paper cites it. The comparator-checked 1/(64π) statement
   does not reach it by itself. `all_small_radii` or `main` does, through the unformalized step and
   a coordinate swap (§5). CHECKED.
3. **Theorem 1.2 at ε ≥ 1/2.** In my first pass I called the Lean statement "different" from the
   paper's for 1 ≤ M ≤ about 1.56, because plane disks wrap around. On reflection both conditions
   are automatically true there (distance from 1/2 ≤ 1/2 ≤ ε), so `Main` and Theorem 1.2 are
   equivalent for every M ≥ 1. The authors' note says the Lean statement "holds … also when ε > 1/2
   and the disk wraps around". This corrects my first pass. CHECKED.
4. **`main` and `main_ambrosio`.** They present these as two proofs. I add that the two carry the
   identical statement `Main`, so Comparator certifies one statement twice and says nothing about
   which proof route each follows. READ.
5. **The paper's Conjecture 1.1.** The paper's own restatement, mix(b) ≥ exp(−C‖D_xb‖), is
   degenerate for b = 0 on the unit torus (§5). The notes discuss Cooperman's version (2π-torus,
   supremum of bad radii) but not this one. This concerns the paper text only. CHECKED.
6. **Section 1.2 optimality claim.** The claim "optimal among … shears, which include the shifts"
   relies on placing the paper's moves inside `Bressan.TwoDirections` words. No declaration does
   this (§4), and the README table does not say so. Minor. CHECKED (ripgrep).
7. **README row 5** omits the fraction 1/4; `lean/README.md` states it. Minor wording. READ.
8. **Disclosed by them, missed in my first pass** (READ):
   - The files `Schedule*`, `Pairs*`, `Repair*`, `Parameters.lean` and `Conclusion.lean` prove
     `counterexample_of_finite_construction` from a hypothesis that no declaration proves. They are
     not a second proof of `Counterexample`, and the statements are not affected.
   - The paper's footnote that CdL's proof "works in L log L" (the Orlicz extension) is not
     formalized.
   - The library has `IncompressibleFlow.divergence_free`, which I had derived by hand from
     Liouville.
   - `IsRegularLagrangianFlow` states Ambrosio's condition "in measure form".
   - Lean applies Ambrosio's theorems to each move's autonomous field rather than once to the
     time-dependent field. They argue this is equivalent because the time profiles have disjoint
     supports (NOT CHECKED).
   - The proof of `Discrete` uses aspect ratio 2n.
   - In `SeparationBound`, X and Y are arbitrary sets of outer measure one.
   - `joint_accuracy` drops ε < 1/4 and uses M ≥ 4.
9. **A point they make that I accept without checking.** The images in `TwoDirections.sharpness`
   are Borel. NOT CHECKED.

## 8. Open questions not settled here

- Whether the three Lean targets build and Comparator accepts them. A separate machine run does
  this. NOT CHECKED.
- Whether Comparator, with `"definition_names": []`, compares the bodies of all definitions used in
  the statements. The repository says it does; the Comparator source was not read. NOT CHECKED.
- Whether `IsRegularLagrangianFlow` matches Ambrosio (2004) Definition 6.1, and whether the four
  Ambrosio statements are the cases the paper uses. Ambrosio was not opened. This does not affect
  `Main`'s statement. NOT CHECKED.
- Whether the published Padova text of Bressan (pp. 97–102) differs from arXiv v1. Only arXiv v1
  was read. NOT CHECKED.
- Whether `Conjecture2` (the bound for every ε ∈ (0,1)) can fail cheaply for ε close to 1. Not
  needed, since `separation_bound_fails` covers arbitrarily small ε. NOT CHECKED.
- The paper's other prior-work statements: HSSS Corollary 1.2 and Theorem 7.1, BCJ, Cooperman
  Theorem 1, Huysmans–Said, and "nearly identical to Figure 2 of bressan-online". Only CdL
  Theorem 6.2 was read; it is an L^p (p > 1) statement, as the paper says. NOT CHECKED.
- Whether the "every κ" corollary is meant to be part of the claim "Bressan's Conjecture 1 fails".
  If it is, a one-screen Lean declaration would close the gap between the 1/(64π) statement and
  Bressan's 2006 κ = 1/3 statement. NOT CHECKED (an observation, not a test).

## 9. Draft `scope` sentence for a public check row (562 characters)

> AI-assisted reading by Papex Labs of the Lean statements of nitromannitol/Bressan-Mixing at commit
> 71096431, against Bressan 2003 §2, Crippa–De Lellis 2008 §6 and paper/bressan.tex:
> Bressan.counterexample states the negation of Conjecture 1 for smooth area-preserving flows at the
> single mixing fraction 1/(64π) and radii below 1/4; other fractions follow from all_small_radii or
> Superexponential.main by a short step that is not a Lean declaration. Main and Discrete agree with
> Theorem 1.2 and Proposition 1.3 up to null sets. Build and Comparator not run here.

(Character count, with the line breaks of the quote removed: 562. It contains none of the words
verified, correct, refuted, confirmed or wrong.)
