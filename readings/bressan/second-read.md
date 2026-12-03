# Second reading: Lean statements of `nitromannitol/Bressan-Mixing` at 71096431

Papex Labs, 2026-12-03. Independent second reader of `reading.md`. Read-only work: nothing in the
repository was built or run, and nothing was downloaded. One small Python script of my own (zero-field
numbers, character count) ran in a scratch folder outside the repository.

Labels:

- **READ**: read in the source named.
- **CHECKED**: worked out here; the working is shown.
- **NOT CHECKED**: not settled here.

## 0. Verdict

**Publish with two word changes.** Every clause of the sentence holds as a reading of the statements.
Two phrases are looser than the texts:

1. "radii below 1/4": `Counterexample` gives one sequence of radii in (0, 1/4) that tends to zero.
   It says nothing about every radius below 1/4. Add "tending to zero".
2. "up to null sets": true for `Discrete`. For `Main`, the other difference is the matrix norm.
   `reading.md`'s own table says "up to the constant set by the matrix norm". Add "and the matrix norm".

Corrected sentence (598 characters; none of the five excluded words):

> AI-assisted reading by Papex Labs of the Lean statements of nitromannitol/Bressan-Mixing at commit
> 71096431, against Bressan 2003 §2, Crippa–De Lellis 2008 §6 and paper/bressan.tex:
> Bressan.counterexample states the negation of Conjecture 1 for smooth area-preserving flows at the
> single mixing fraction 1/(64π) and radii below 1/4 tending to zero; other fractions follow from
> all_small_radii or Superexponential.main by a short step that is not a Lean declaration. Main and
> Discrete agree with Theorem 1.2 and Proposition 1.3 up to null sets and the matrix norm. Build and
> Comparator not run here.

## 1. What I read and what I did not read

Repository at `readings/bressan/repo/`: HEAD is `71096431d7207b7f39696080fdd9e3c958cf574c` ("Update
README.md"), and the working tree is clean (`git status --short` is empty). READ.

Read in full before opening `reading.md`:

- `lean/Challenge.lean` (876 lines). READ.
- `lean/SuperexponentialChallenge.lean` and all six files under `lean/SuperexponentialChallenge/`.
  READ.
- The three `lean/comparator*.json`, the three `*Solution.lean`, `lakefile.toml` and
  `lean-toolchain`. READ.
- `paper/bressan.tex` (305 lines). READ.
- Bressan 2003, arXiv math/0302228v1, all four pages. I viewed p. 4 as an image to confirm the
  absolute-value bars in (2.3). READ.
- Bressan 2006 prize note, all four pages. READ.
- Crippa–De Lellis 2008, published version: §6 only (journal pp. 40–42 = PDF pp. 27–29), and the
  §1 lines that name Bressan. In the preprint, only Conjecture 6.1. READ.

Also, before `reading.md`:

- `lean/DoubleLogChallenge.lean`. READ.
- Diffs of the challenge copies against the library originals. READ.
- About ten lines each of `lean/Bressan/Counterexample.lean` and `lean/Superexponential/Main.lean`.
  READ.
- Ripgrep for other flow statements at a general fraction. READ.

Not read:

- `first-pass.md`.
- `lean/DoubleLogChallenge/Statement.lean`.
- `README.md`, `lean/README.md`, `references/`, `proofs/`, `history/`, `research/`, `site/`,
  `paper/AGENT-GUIDE.md` and `paper/bressan.pdf`.
- Every library proof file beyond the lines named above.
- The rest of Crippa–De Lellis and Ambrosio (2004).
- The Comparator source.
- Mathlib. No Mathlib checkout exists on this machine, so every Mathlib fact below (L² distance on
  `EuclideanSpace`, `volume` = Lebesgue, area of a disk = πr², `∞` = C^∞ under
  `open scoped ContDiff`) is standard knowledge and NOT CHECKED in the pinned commit `81a5d257…`.

## 2. Working done before opening `reading.md`

### 2a. Bressan's Conjecture 1 against `Bressan.Counterexample`

Bressan 2003, arXiv v1. The section heading and the set A are on p. 3; the rest is on p. 4. READ.

- p. 3: "consider the two-dimensional torus K ≐ ℝ²/ℤ², with coordinates x = (x1, x2) ∈ [0,1[ ×
  [0,1[. Consider the set A ≐ {(x1, x2) ; 0 ≤ x2 ≤ 1/2} ⊂ K."
- p. 4, the flow and mixing: "Let f : [0,1] × K ↦ ℝ² be a time dependent vector field on K. For any
  initial point y, denote by t ↦ x(t) ≐ Ψt(y) the solution of the Cauchy problem ẋ(t) = f(t, x(t)),
  x(0) = y. (2.1) For notational convenience, let Ψ̂ ≐ Ψ1 be the value of the flow map at time t = 1.
  For a fixed 0 < κ < 1/2, we say that Ψ̂ mixes the set A up to scale ε if, for every ball B^x
  centered at a point x ∈ K with radius ε, one has κ · meas(B^x) ≤ meas(B^x ∩ Ψ̂(A)) ≤ (1 − κ) ·
  meas(B^x)."
- p. 4, the conjecture: "**Conjecture 1.** Let f = f(t, x) be a smooth vector field on K, and assume
  that the associated flow Ψt is nearly incompressible so that, for some κ′ > 0, κ′meas(Ω) ≤
  meas(Ψt(Ω)) ≤ (1/κ′) meas(Ω), (2.2) for all Ω ⊂ K and t ∈ [0, 1]. Then there exists a constant C
  depending only on κ, κ′ such that, if f mixes the set A up to scale ε, then ∫₀¹ ∫_K |∇x f| dxdt ≥
  C |log ε|. (2.3)"

Crippa–De Lellis 2008, Conjecture 6.1 (journal p. 40), has the same text and adds "for every
0 < ε < 1/4". Their Remark 6.3 (p. 42) explains that 1/4 is where a translation stops mixing. READ.

Item by item, all CHECKED from the Lean text of `Challenge.lean` ll. 100–175:

| Ingredient | Bressan | Lean | Relation |
|---|---|---|---|
| Space | torus K | `Plane = EuclideanSpace ℝ (Fin 2)`; `periodic` velocity and `equivariant` trajectory for every t | The lift of a field and flow on K. Same thing. |
| Set A | {0 ≤ x2 ≤ 1/2} (closed) | `halfBand = {p \| Int.fract (p 1) ∈ Ioo 0 (1/2)}` (open); `p 1` is x2 | The sets differ by the lines x2 ∈ {0, 1/2} mod 1, of area 0. `trajectory 1` is C^∞, so it is locally Lipschitz and maps that null set to a null set. The mixed sets therefore differ by area 0. |
| Field | smooth f on [0,1] × K | `ContDiff ℝ ∞ (uncurry velocity)` on ℝ × ℝ², periodic | The Lean class is smaller. That is the right direction for an existence statement. |
| Flow tied to field | Cauchy problem (2.1) | `initial : trajectory 0 = id`; `solves`: `HasDerivAt (fun s => trajectory s p) (velocity t (trajectory t p)) t` for t ∈ [0,1] | A smooth periodic field is globally Lipschitz in p on [0,1], so ODE solutions are unique and `trajectory` is the flow. Field and flow cannot be chosen apart. |
| Compression | (2.2) for some κ′ > 0 | `jacobian` (det = 1) and `preservesArea`, both on [0,1] | κ′ = 1. Area-preserving flows satisfy (2.2) for every κ′ ∈ (0,1]. For κ′ > 1, (2.2) fails at Ω = K, because \|Ψt(K)\| = 1 forces κ′ ≤ 1, so the conjecture is empty there. A counterexample with κ′ = 1 therefore covers every κ′ for which the conjecture says anything. |
| Balls | every ball of radius ε centred in K; open or closed not stated | `Metric.ball p ε`: open Euclidean disk, every centre p ∈ ℝ² | For ε < 1/2 a disk projects one-to-one onto the torus ball. A circle has area 0. Periodicity of the mixed set makes centres in ℝ² the same as centres in K. `Counterexample` uses ε < 1/4. |
| Mixing inequality | κ\|B\| ≤ \|B ∩ Ψ̂(A)\| ≤ (1−κ)\|B\| | `κ * vol K ≤ vol (K ∩ A) ∧ κ * vol K ≤ vol (K \ A)` | Same, once A is measurable. `finalColor X = trajectory 1 '' halfBand`. `trajectory 1` has Jacobian determinant 1 everywhere, so it is a local diffeomorphism and an open map, and the image of the open set `halfBand` is open. Then vol(K \ A) = vol K − vol(K ∩ A). |
| Fraction | fixed κ ∈ (0, 1/2); C may depend on κ | `fraction = 1/(64π)` ≈ 0.004974; `fraction_mem` (proved in the file) | One κ. A conjecture of the form "for each κ there is C" is false as soon as it fails at one κ. |
| Cost | ∫₀¹∫_K \|∇x f\|; matrix norm not stated | `∫ t in 0..1, ∫ p in unitCell, gradientSize (fderiv …)`, Frobenius norm | All matrix norms on 2×2 matrices are equivalent. Frobenius versus operator norm and versus the entrywise ℓ¹ norm differ by a factor of at most 2. "cost / log(1/ε) → 0" does not depend on the norm. |
| Time | [0,1] | ODE, Jacobian and area conditions on `Icc 0 1`; cost over 0..1 | Same. |
| Range of ε | not stated (Crippa–De Lellis: 0 < ε < 1/4) | `Counterexample`: ε n ∈ (0, 1/4), ε n → 0. `LogLowerBound`: ε ∈ (0, ε₀) for some ε₀ > 0 | See §2b, last item. |
| Quantifiers | for fixed κ and κ′: ∃ C (κ, κ′ only) ∀ smooth f with (2.2) ∀ ε: mixing at ε ⇒ cost ≥ C\|log ε\| | `LogLowerBound`: ∃ C > 0 ∃ ε₀ > 0 ∀ X ∀ ε ∈ (0, ε₀): mixed ⇒ C log(1/ε) ≤ cost X | C is uniform over flows and ε, as in Bressan. C > 0 is made explicit; with C ≤ 0 the bound is empty. The ε₀ makes `LogLowerBound` the weakest of the small-ε readings, so its negation is the strongest. Crippa–De Lellis's version (ε₀ = 1/4) implies `LogLowerBound`. |

`Counterexample` implies `¬ LogLowerBound`; the file proves this (`counterexample_refutes_bound`,
with a proof). The converse also holds. From `¬ LogLowerBound`, take C = 1/(n+1) and
ε₀ = min(1/4, 1/(n+1)). This gives Xₙ and εₙ ∈ (0, 1/4) with Xₙ mixed at εₙ and
0 ≤ cost(Xₙ) < log(1/εₙ)/(n+1). So `counterexample` "states the negation" in an equivalent form. The
literal negation is `no_logarithmic_lower_bound`. CHECKED.

**Zero field, as a test of the readings.** CHECKED numerically: f ≡ 0, so the mixed set is the band
itself. Method: exact area of a disk inside horizontal strips, from the chord integral
S(y) = r²(asin(y/r) + π/2) + y√(r² − y²), scanning 20,001 centre heights.

| radius r | smallest colour fraction over centres | mixed at 1/(64π) = 0.004974? |
|---|---|---|
| 0.24, 0.249, 0.25 | 0 | no |
| 0.2501 | 0.000010 | no |
| 0.251 | 0.000302 | no |
| 0.255 | 0.003286 | no |
| 0.26 | 0.009002 (centre at height 1/4) | yes |
| 0.27 | 0.023930 | yes |

Two circular caps of height 0.01 give the same 0.009002 in closed form. Bisection puts the threshold
at r ≈ 0.25664.

So the identity flow, at cost 0, is 1/(64π)-mixed at r = 0.26, 0.27 and 0.3. The threshold of about
0.2566 comes from a bisection on the disk centred at height 1/4, which the scan found to be the worst
centre. For ε ∈ (√2/2, 1), a torus ball is the whole torus, which is exactly half blue, so the
zero field mixes at every κ < 1/2. In both cases |log ε| > 0. The literal "every ε" reading of
Conjecture 1 is therefore false for a trivial reason. Only readings with small ε mean anything, and
`Counterexample` (εₙ → 0) defeats all of them. CHECKED.

Below 1/4, a disk centred at height 1/4 lies inside the open band, so the identity is never mixed
there. This is why "radii below 1/4" matters. CHECKED.

### 2b. Mathlib junk values

All CHECKED from the Lean text. They rely on the standard Mathlib facts listed as NOT CHECKED in §1.

- **`fderiv`.** `velocity t` and `trajectory t` are C^∞, so `fderiv` is the true derivative in
  `cost`, `jacobian`, `divergence` and `gradientSize`, never the junk value 0.
- **Integrals in `cost`.** (t, p) ↦ ‖D_p v(t, p)‖_F is continuous, because the partial derivative of a
  jointly C^∞ map is continuous. It is bounded on [0,1] × closure(unitCell), which is compact, and
  `unitCell` has measure 1. So the inner Bochner integral is genuine and continuous in t, and the
  outer interval integral is genuine. The cost cannot be the junk 0, and it is ≥ 0.
- **`volume.real`.** In `mixed` and `deviation` it is applied only to `ball ∩ A` or `ball \ A`.
  Both lie in a disk of area πε² < ∞, so they are finite whatever the infinite measure of the periodic
  set. In `Discrete`, the torus has mass 1.
- **`Real.log`.**
  - `Counterexample`: ε n < 1/4, so log(1/ε n) > log 4 > 0. The division is safe.
  - `LogLowerBound`: if someone picks ε₀ > 1, then log(1/ε) ≤ 0 for ε ≥ 1 and the bound is trivially
    true there. That cannot make `¬ LogLowerBound` easier, because the negation must hold for every
    ε₀, including ε₀ ≤ 1/4.
  - `AllRadiusBandCorollary`: L = log(1/r) ≥ 4, so log L > 0 and √L ≥ 2.
  - `Main`: M ≥ 1, so log M ≥ 0 and ε = M^(−M) ∈ (0, 1].
- **Division.** `deviation` divides by πr² with r > 0. In `Discrete`, N ≥ n^J ≥ 1, so `1/(N:ℝ)` is
  never the junk value `1/0 = 0`. (`stripes 0` would be the whole torus.)
- **`⨆ p, deviation …`** in `AllRadiusBandCorollary`. For r > 0 the blue fraction lies in [0,1], so
  `deviation` ≤ 1/2 is bounded above, and `⨆` is a true supremum, not the junk `sSup` of an
  unbounded set. The `Tendsto` clause follows from the bound 2/√L, so it is redundant, but true.
- **Non-emptiness of the class.** The zero field with `trajectory t = id` is an `IncompressibleFlow`,
  so no universal statement over the class is empty. `mixed` with an unmixed band fails (§2a), so the
  existence statements need real constructions.
- **No hidden redefinitions.** The challenge files contain no `axiom`, `instance`, `notation`,
  `macro`, `opaque` or `attribute` line (ripgrep). So `volume`, `dist` and `∞` keep their Mathlib
  meaning. READ.

### 2c. Other fractions: the step written out

**From `all_small_radii`.** Its text: ∃ C > 0, ∃ X : ℝ → IncompressibleFlow such that every r with
0 < r < 1/4 and L = log(1/r) ≥ 4 has

- cost(X r) ≤ C·L/log L,
- `mixed (finalColor (X r)) (1/4) r`,
- ∀ p, deviation(X r, r, p) ≤ 2/√L.

Step, for κ ∈ (0, 1/2):

1. Put δ = 1/2 − κ, L₀ = max(4, 4/δ²) and rₙ = exp(−(L₀ + n + 1)). Then Lₙ = L₀ + n + 1 > 4, so rₙ
   is a good radius, rₙ < e⁻⁴ < 1/4, rₙ → 0, and 2/√Lₙ < δ.
2. Fix any centre p, the disk B = ball(p, rₙ) and F = finalColor(X rₙ). From |B|_real = πrₙ²
   (Mathlib) and deviation < δ: |B ∩ F| ≥ (1/2 − δ)|B| = κ|B| and |B ∩ F| ≤ (1 − κ)|B|.
3. Subadditivity, which needs no measurability: |B \ F| ≥ |B| − |B ∩ F| ≥ κ|B|. So
   `mixed F κ rₙ` holds.
4. cost(X rₙ)/log(1/rₙ) ≤ C/log Lₙ → 0.

This is `Counterexample` with κ in place of 1/(64π). The file's own proof of
`counterexample_refutes_bound` never uses the value of the fraction, so it gives the negation of
`LogLowerBound` at κ.

For κ ≤ 1/4 the clause "mixed at 1/4" already suffices, because mixing at a fraction implies mixing
at any smaller one. For κ ≤ 1/(64π), `counterexample` alone suffices by the same monotonicity.
CHECKED.

**From `Superexponential.main`.** `Main`: ∃ C > 0 ∀ M ≥ 1 ∃ X divergence-free with cost X ≤ CM and
deviation ≤ ε at radius ε = e^(−M log M) = M^(−M).

1. M ↦ M^(−M) decreases to 0 on [1, ∞). Pick M₀ ≥ 3 with M₀^(−M₀) ≤ δ, and put Mₙ = M₀ + n and
   εₙ = Mₙ^(−Mₙ). Then εₙ ≤ 1/27 < 1/4 and εₙ → 0.
2. As in step 2 above, Xₙ is κ-mixed at εₙ.
3. log(1/εₙ) = Mₙ log Mₙ, so cost/log(1/εₙ) ≤ C/log Mₙ → 0.

There is one bridge: `Superexponential.IncompressibleFlow` and `Bressan.IncompressibleFlow` are
different types with the same fields, and `cost`, `finalColor` and `deviation` have the same text. A
reader moves between them for free; Lean would need a short conversion. CHECKED.

`ShortPaper.theorem_1_1`, `Consequences.joint_accuracy` and `Consequences.superpolynomial_accuracy`
(all comparator-listed) give the same result by the same step. Ripgrep found no flow-level
declaration at a general fraction in the challenge files or the library. So "not a Lean declaration"
holds as far as that search goes. READ.

**Bressan's 2006 prize version** (note, p. 1, READ):

- A = {0 ≤ x1 < 1/2} and A′ = {1/2 ≤ x1 < 1}: the *left* half, not the lower half.
- Balls are open, in the geodesic distance.
- Mixing means "at least 1/3 of its points coming from A and at least 1/3 … from A′", which is
  κ = 1/3.
- The conjecture: "There exists a constant β > 0 such that … For any ε ∈ ]0, 1/4] and T > 0, if
  f : [0,T] × Q ↦ TQ is a smooth, divergence-free vector field on Q whose flow Ψ_T mixes the sets A,
  A′ up to scale ε, then ∫₀ᵀ∫_Q |∇x f(t,x)| dxdt ≥ β · |ln ε|."

The 1/(64π) statement does not reach this: 1/(64π) < 1/3, and the band is horizontal. CHECKED.

The step that does reach it:

1. Take δ = 1/6 above (Lₙ ≥ 144 for `all_small_radii`, or εₙ ≤ 1/6 for `Main`), with T = 1.
2. Conjugate by the swap S(x1, x2) = (x2, x1). It is an isometry of the torus, preserves area, maps
   the lower half onto the left half, and maps balls to balls.
   - The new field is g(t, x) = S f(t, Sx). Its derivative is S·Df·S, which has the same Frobenius
     norm and the same trace.
   - So g is smooth, divergence-free and of the same cost, and its time-one map is S Ψ₁ S.
3. Divergence-free: `Main` states it. From `all_small_radii` it needs Liouville. The Jacobian
   determinant is 1 on [0,1], so d/dt det DΦt = (div v)(t, Φt)·det DΦt gives div v = 0 on the image
   of Φt, which is the whole plane because the flow map is onto.

So the prize version also fails, again by an unformalized step. CHECKED.

### 2d. `Main` against Theorem 1.2, and `Discrete` against Proposition 1.3

**Theorem 1.2** (`bressan.tex` ll. 83–89). Word by word against `Main`
(`SuperexponentialChallenge/Statement.lean` ll. 164–169), CHECKED:

- "There is a constant C>0" = `∃ C > 0`.
- "for every M ≥ 1" = `∀ M : ℝ, 1 ≤ M`.
- "a smooth divergence-free vector field b on [0,1]×T²" = `∃ X : IncompressibleFlow` with the
  divergence clause on [0,1]. The Lean field is smooth on all of ℝ × ℝ², so the Lean class is
  narrower; that is the safe direction for `Main ⇒ Theorem 1.2`. The converse needs a standard
  extension in time that nobody wrote.
- "‖D_x b‖_{L¹} ≤ CM" = `cost X ≤ C * M`. The norm is Frobenius; the paper does not name one. Only C
  changes.
- "| |B∩Φ(1,A)|/|B| − 1/2 | ≤ ε for every ball B of radius ε" = `∀ p, deviation X ε p ≤ ε`, with
  `deviation = |vol(ball p ε ∩ trajectory 1 '' halfBand)/(π ε²) − 1/2|`. The differences:
  - A = {0 ≤ x2 < 1/2} against the open band: a null set.
  - Plane disks against torus balls: the same for ε < 1/2. For ε ≥ 1/2 (M up to about 1.56) both
    conditions hold automatically, because the fraction lies in [0,1].
  - |B| = πε² (Mathlib).
- "ε := e^{−M log M}" = `Real.exp (-(M * Real.log M))`.

So `Main` agrees with Theorem 1.2 up to a null set in A and the matrix norm. "Up to null sets" alone
leaves the norm out. CHECKED.

**Proposition 1.3** (ll. 137–139; the moves are defined on l. 91). Against `Discrete`
(ll. 155–159), CHECKED:

- "C > 0" = `∃ C > 0`.
- "for all n, J ∈ ℕ" = `∀ n J, 1 ≤ n`. n = 0 makes n^(−J) meaningless, and n = 1 is trivial with
  N = 1.
- "a sequence of shifts and turns" = `List Move`, all `Valid`:
  - a shift has column width ≤ 1 and signed s;
  - a turn is a quarter turn, either way, of an open square of side in (0,1], about its centre;
  - `compose` applies the first move first, as on l. 165.
  These restrictions only narrow the witness.
- "total cost at most C(n+J)" = `totalCost ms ≤ C * (n + J)`, with cost 2|s| per shift and ℓ² per
  turn, as on l. 91.
- "carries A to A_h for some h ≤ n^{−J}" = `∃ N : ℕ, n^J ≤ N ∧ vol(image ∆ stripes (1/N)) = 0`:
  - h = 1/N, and the paper needs 1/h to be an integer to define A_h (l. 100);
  - h ≤ n^(−J) ⟺ N ≥ n^J;
  - `stripes 1` is exactly A;
  - "carries" is read up to a null set.

The paper's own Section 2 claims exact images. Turns fix the boundaries of their squares, so a null
set is the honest reading, and Appendix A uses only |Φ_δ(A) △ A_h| small. So "up to null sets" is
complete for `Discrete`. CHECKED.

### 2e. Comparator coverage and imports

- `comparator.json` lists `Bressan.counterexample`, `Bressan.no_logarithmic_lower_bound` and
  `Bressan.all_small_radii` among its 28 names. READ.
- `comparator-superexponential.json` lists `Superexponential.main` and `Superexponential.discrete`
  among its 17. READ.
- All three configs: `permitted_axioms` = propext, Quot.sound, Classical.choice;
  `definition_names: []`. READ.
- Each listed theorem appears with `sorry` in its challenge file (`counterexample` l. 755,
  `no_logarithmic_lower_bound` l. 757, `all_small_radii` l. 759; `discrete` l. 124, `main` l. 130).
  READ.

Imports:

- `Challenge.lean` imports only `Mathlib`.
- `SuperexponentialChallenge.lean` imports three of its own files. The chain closes in
  `SuperexponentialChallenge/Statement.lean`, which imports only `Mathlib`.
- `DoubleLogChallenge` is the same.

No other import exists (ripgrep for `^import`). READ.

Diffs: the definitions in `Challenge.lean`, from `noncomputable section` to the statements, are
identical to `lean/Bressan/Statement.lean` apart from one heading comment. Each of the six
`SuperexponentialChallenge/*` files is identical to its `Superexponential/` original apart from the
import line and a two-line comment. READ.

Whether Lake builds these modules, and whether Comparator with `definition_names: []` compares every
definition used, is NOT CHECKED.

### 2f. Clause by clause, before reading the first reader

1. "Bressan.counterexample states the negation of Conjecture 1 for smooth area-preserving flows at
   the single mixing fraction 1/(64π)": **true**. The literal negation is
   `no_logarithmic_lower_bound`, and `counterexample` is an equivalent form (§2a).
2. "and radii below 1/4": **imprecise**. One sequence of radii below 1/4 that tends to zero, not every
   radius below 1/4.
3. "other fractions follow from all_small_radii or Superexponential.main by a short step that is not
   a Lean declaration": **true**. The step is in §2c, about five lines from either source.
4. "Main and Discrete agree with Theorem 1.2 and Proposition 1.3 up to null sets": **true for
   Discrete, incomplete for Main** (the matrix norm).
5. "Build and Comparator not run here": true for this second reading as well.

## 3. Comparison with `reading.md` (opened after §2 was written)

### (i) Claims I confirm with my own working

From the "Finding" paragraph:

- F1. `counterexample` and `no_logarithmic_lower_bound` state the negation at κ = 1/(64π) for
  smooth, exactly area-preserving flows. CHECKED (§2a).
- F2. Area preservation gives (2.2) for every κ′ ∈ (0,1]. For κ′ > 1, (2.2) cannot hold. CHECKED.
- F3. The radii are below 1/4 and tend to zero. With C > 0 and small ε (Crippa–De Lellis's
  0 < ε < 1/4), this is what a counterexample at that κ must give, and more. CHECKED.
- F4. Agreement on A, torus, flow, balls, cost and time; null-set differences; Frobenius only
  changes the constant; plane disks do not matter at the radii used. CHECKED.
- F5. Non-vacuity: smoothness, the field–flow tie, measurability and integrability come from the
  structure, so there is no junk 0. CHECKED (§2b). My argument for measurability differs (open map)
  but reaches the same result.
- F6. `Discrete` is Proposition 1.3 up to null sets. CHECKED (§2d).
- F7. The negation for every κ is not a declaration and follows in a few lines from
  `all_small_radii` or `main`. CHECKED (§2c).
- F8. The 2006 prize version (κ = 1/3) is not covered by the 1/(64π) statement alone. CHECKED.

From §3 (non-vacuity), items 1–7: smoothness; field–flow tie; genuine `fderiv`; integrable cost;
measurable mixed set (`MeasurePreserving` does carry measurability of the map); disk areas finite;
no mixing below 1/4 for the identity. All CHECKED. The exception is item 6's reading of the pinned
Mathlib, which I could not open.

From §4 (comparator coverage):

- 28 names in `comparator.json`. CHECKED by count.
- 17 in `comparator-superexponential.json`: 3 headline, 9 Section 2, `main_ambrosio` and 4 Ambrosio
  cases. CHECKED by count.
- `main` and `main_ambrosio` both have type `Main`, so they certify one statement twice. READ.
- No declaration links `Superexponential.Move` to `TwoDirections.Move`. READ, by my own ripgrep for
  general-fraction statements only.

From §5 (quantifiers):

- The literal reading is degenerate. **Zero-field numbers reproduced**: smallest colour fraction
  0.009002 at r = 0.26, against 1/(64π) = 0.004974. Both cases CHECKED, including the
  ε ∈ (√2/2, 1) case.
- Crippa–De Lellis's range and Remark 6.3. READ.
- The prize-note quotation matches the PDF. READ.
- Monotonicity: Conjecture(κ₁) ⇒ Conjecture(κ₂) for κ₁ < κ₂, so a refutation at a small κ is the
  weakest. CHECKED.
- The `all_small_radii` step, the `main` step, and the coordinate swap for the prize version.
  CHECKED; they are the same as mine.
- The type bridge between the two `IncompressibleFlow`s. READ.
- §2 (outside the requested sections, but the sentence rests on it): page citations for B03
  (pp. 3–4) and Crippa–De Lellis (pp. 40–41) match the PDFs. The diff of `Challenge.lean` against
  `Bressan/Statement.lean` matches mine.
- `Counterexample ⟺ ¬ LogLowerBound`: the same argument as mine.

### (ii) Claims I could not confirm

- Every statement that rests on reading the pinned Mathlib: `PiLp.dist_eq_of_L2`,
  `EuclideanSpace.volume_ball` and the `volume` = Lebesgue lemma. These are standard, but there is
  no Mathlib on this machine.
- §3 item 8 (Conjecture 2 negations), item 9 (DoubleLog hypotheses satisfiable; the TwoDirections
  image measurable) and item 10 (Lemma A.1 and the Ambrosio definitions). I read `DoubleLogBound`'s
  statement: fraction 1/4, ε < 1/16. `all_small_radii` supplies such flows at r ≤ e⁻⁴ < 1/16, which
  agrees with item 9's first bullet. The rest I did not work through. None of it enters the
  sentence.
- §4: what Comparator does with `definition_names: []`, and which proof route `main_ambrosio`
  follows.
- §5: the paper's Conjecture 1.1 being degenerate for b = 0. It follows from my zero-field numbers
  (mix(0) ≤ 0.257 < 1 = e⁰) if "smallest scale" means the smallest radius at which mixing holds. I
  agree with it, but it is about the paper's wording, not the sentence.

### (iii) Claims I think are overstated or imprecise

All are minor; none changes a conclusion.

1. **Finding, "Main … is equivalent to the paper's Theorem 1.2."** Its own §2a table says "up to the
   constant set by the matrix norm". The Finding drops that, and the draft sentence replaces it by
   "up to null sets", which is the `Discrete` caveat. Also, "equivalent" needs the converse (from a
   field on [0,1] × T² to a field smooth on all of ℝ in time), a standard step that is not written.
   Only `Main ⇒ Theorem 1.2` matters for the sentence.
2. **Draft sentence, "radii below 1/4".** The statement gives one sequence of radii below 1/4 that
   tends to zero; the phrase can be read as "every radius below 1/4".
3. **§2 Balls row, "every Lean statement about Conjecture 1 uses ε < 1/4".** `LogLowerBound`
   quantifies over ε ∈ (0, ε₀) for an arbitrary ε₀, which may exceed 1/2, where plane disks wrap.
   This is harmless: `¬ LogLowerBound` must hold for every ε₀, including ε₀ ≤ 1/4, and it is implied
   by `Counterexample`. But the sentence as written is not literally true.
4. **§5 omission.** `Consequences.joint_accuracy` also yields every fraction (δ = 1/2 − κ, radius ε),
   besides the three sources named.

I found no claim in the Finding paragraph or §§3–5 that is false in substance.

## 4. Verdict on the sentence

**Publish with these word changes**:

- "at the single mixing fraction 1/(64π) and radii below 1/4;" becomes "at the single mixing fraction
  1/(64π) and radii below 1/4 tending to zero;"
- "up to null sets." becomes "up to null sets and the matrix norm."

Full text (598 characters): see §0.

Why not "as is": the two phrases are looser than the Lean text and than `reading.md`'s own tables.
A reader could take "radii below 1/4" as "every radius below 1/4", and "up to null sets" as the only
difference for `Main`.

Why not "do not publish": every substantive clause holds on my independent working:

- the negation at 1/(64π) for κ′ ≤ 1 in every small-ε reading;
- the step to every κ ∈ (0, 1/2), and with a coordinate swap to Bressan's 2006 κ = 1/3 version;
- the agreement of `Main` and `Discrete` with the paper;
- comparator coverage of the four named declarations;
- Mathlib-only challenge files.

What the sentence still does not claim, rightly: that anything builds or that Comparator accepts it.
That needs the separate machine run.
