# Reading notes: nine Lean Comparator statements next to their papers

Supplement to our public record of Comparator re-runs of nine challenges in `github.com/openai/math`. 3 December 2026.

These notes are a reading. For each challenge we put the Lean statement that Comparator checks next to the theorems of the paper it comes from, and we note where OpenAI's own documents already describe the difference. Nothing here was computed: we built and ran nothing for these notes. This is not a mathematician's review. We say what we read and how the statements compare as written, not whether any proof is right.

## Conventions

- **Source.** `github.com/openai/math` at commit `3344da59991ed94f9ba711217b29c1d760badfa6`, read as text. Every `file:line` refers to that commit. Paths are relative to the repository root.
- **Short names.** `CC/` = `lean/ComparatorChallenges/`. `docs/` = `lean/docs/`. `OAI/` = `lean/OAI/`. Preprint folders, each under `preprints/`:
  - `POLY/` = `Superpolynomial-graph-diameter-of-simple-polytopes-November-24-2026/`
  - `FOUR/` = `The-logarithmic-exponent-of-finite-Fourier-transforms-November-24-2026/`
  - `FOUR-SEP/` = `Finite-tensor-savings-and-exact-Fourier-circuits-September-25-2026/`
  - `TAPE/` = `The-logarithmic-exponent-of-integer-multiplication-on-tapes-November-24-2026/`
  - `MULT-SEP/` = `Integer-multiplication-below-n-log-n-September-23-2026/`
  - `LINP/` = `Strongly-polynomial-linear-programming-November-24-2026/`
  - `VPNP/` = `VP-and-VNP-are-different-November-23-2026/`
  - `HIER/` = `Paths-trees-and-grids-separate-Valiants-hierarchy-November-24-2026/`
  - `SUNF/` = `An-exponential-bound-for-sunflowers-November-24-2026/`
  - `MATX/` = `The-matrix-multiplication-exponent-is-nine-fourths-November-24-2026/`
- **Quotes** are exact, from the LaTeX, Markdown or Lean source as written. Exact quotes are in quotation marks or in code blocks. A line break or paragraph break inside a quoted passage is shown as a single space, and the comment markers of a Lean docstring are left out. Long displayed formulas are paraphrased and cited, not quoted.
- **Code font** inline marks Lean names and Lean-style formulas. An inline formula in code font is a paraphrase in Lean notation (for example `c * n * sqrt(log₂ n)`), not a quote, unless it is in quotation marks.
- **Words for the reading** (from the record): *Same*, the Lean statement states the paper's main theorems. *Part*, it states the main theorem; further results of the paper are not stated. *Narrower*, the paper's main theorem implies the Lean statement and says more. *Stronger*, the Lean statement says more than the theorems in the paper. A row can carry two of these.
- **"By our reading"** marks a step that is our inference, not a sentence of the paper or of OpenAI.
- **"Not stated in the documents we read"** means: not in the preprint's `README.md`, the scope file(s) in `docs/` that the README or `docs/379.md` / `docs/380.md` link to, or the comments of the challenge file. We also read `lean/README.md` and `CC/README.md`; neither discusses individual papers.
- **Mathlib.** We did not open Mathlib's source. Where a statement depends on a Mathlib definition (for example `SimpleGraph.dist`, `IsExtreme`, `MvPolynomial.totalDegree`, `sInf` on `ℝ`), we read it by its name and say so.
- **Theorems outside the Comparator statement.** Where OpenAI writes that Lean proves more than the Comparator statement, we searched `OAI/` for the theorem. "Located" means we found a theorem whose statement, as we read it, matches OpenAI's sentence. We did not run any located theorem through Comparator. None of the located theorem names occurs in any of the 426 `.json` files under `CC/`.

## The statement files themselves

**Configs.** For each of the nine, the config lists the theorem names given below, an empty `definition_names`, the permitted axioms `propext`, `Quot.sound`, `Classical.choice`, and `"enable_nanoda": false`. In each challenge file the number of `sorry` equals the number of listed theorems.

**Imports.** `CC/Hirsch.lean:1-5` imports five Mathlib modules (`Mathlib.Analysis.Convex.Extreme`, `Mathlib.LinearAlgebra.AffineSpace.FiniteDimensional`, `Mathlib.Analysis.Normed.Module.FiniteDimension`, `Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics`, `Mathlib.Combinatorics.SimpleGraph.Diam`). Each of the other eight files has the single import `import Mathlib` at line 1. So all nine import only Mathlib and define everything else in the challenge file.

**Unusual commands.** We searched the nine files for lines beginning with `axiom`, `opaque`, `run_cmd`, `run_elab`, `run_meta`, `#eval`, `elab`, `macro`, `syntax`, `initialize` or `builtin_initialize`, and for `implemented_by`, `@[extern`, `unsafe` and `set_option` anywhere. There is one hit, `CC/MultitapeWeakETH.lean:369`. With the file's own comment, lines 367-369 read:

```
-- In the solution, the hypothesis and machine bounds live in different modules.
-- Start a fresh cache so the numeral proofs receive the same names here.
run_cmd Lean.modifyEnv fun env => Lean.Meta.auxLemmasExt.setState env {}
```

By our reading this empties the cache that names auxiliary lemmas, so that names generated later in the challenge file match those in the solution. It declares nothing and adds no axiom. It is still code that runs while the file Comparator treats as trusted is elaborated. Other challenge files in the repository, outside our nine, use the same kind of command (for example `CC/BenjaminiSchramm.lean:92`, with `run_elab`).

---

## 1. Hirsch

Paper: "Superpolynomial graph diameter of simple polytopes", `POLY/`, TeX in `POLY/build/sections/`. OpenAI's documents: `POLY/README.md`, `docs/380.md`.

**1. Lean statement.** `CC/Hirsch.json` lists six theorems in `OAI.Geometry.Hirsch`:

- `main` (`CC/Hirsch.lean:108-119`). For every positive move bound `moves n` that is subpolynomial, a family of examples: eventually simple, with connected graph and exactly `n` facets; of subpolynomial dimension; whose two objective-extreme vertices are superpolynomially far apart with moves across faces of dimension at most `moves n`; and such that for every fixed `0 < alpha < 1`, any two vertices whose objective values differ by at least `n^(-alpha)` of the objective range are superpolynomially far apart.
- `theorem_1_1` (121-130). The same, with the `moves n`-diameter of the whole graph (`SimpleGraph.diam`) in place of the distance between the two objective-extreme vertices.
- `superpolynomial_graph_diameter` (132-138). A family with `n` facets, subpolynomial dimension and superpolynomial ordinary graph diameter.
- `graph_diameter_beats_polynomials` (140-146). The same, with the diameter eventually above every real polynomial in `n`.
- `not_polynomialHirsch` (148-151). There are no natural numbers `coeff`, `power` such that every simple polytope with connected graph has all vertex distances at most `coeff * (poly.facetCount + 1) ^ power`.
- `theorem_1_2` (153-161). For all `a b > 0` there are `c delta > 0` and a threshold such that for all `d`, `excess` with `threshold ≤ min d excess`, some simple polytope of dimension `d` with `d + excess` facets has two vertices whose distance, with moves across faces of dimension at most `⌊((min d excess : ℕ) : ℝ) ^ delta⌋₊`, is at least `c * excess * min ((excess : ℝ) ^ a) ((d : ℝ) ^ b)`.

The growth notions, `CC/Hirsch.lean:98-102`:

```
def Subpolynomial (seq : ℕ → ℕ) : Prop :=
  ∀ eps : ℝ, 0 < eps → ∀ᶠ n : ℕ in atTop, (seq n : ℝ) ≤ (n : ℝ) ^ eps

def Superpolynomial (seq : ℕ → ℕ) : Prop :=
  ∀ exponent : ℝ, ∀ᶠ n : ℕ in atTop, (n : ℝ) ^ exponent ≤ (seq n : ℝ)
```

**2. Paper's main theorems.**

- Theorem 1.1, `thm:main` (`introduction.tex:22-36`): "For each positive integer-valued \(s(n)=n^{o(1)}\) there is a family of bounded simple rational polytopes \(P_n\), one for every sufficiently large \(n\), with exactly \(n\) facets, dimension \(n^{o(1)}\), and \(s(n)\)-move diameter \(n^{\omega(1)}\)." (23-26). Its second part (28-35): a linear functional with positive range such that, for every fixed \(0<\alpha<1\), the minimum of the \(s(n)\)-move distance over vertex pairs whose values differ by at least \(n^{-\alpha}\) of the range is \(n^{\omega(1)}\).
- `introduction.tex:38`: "Taking \(s(n)=1\) disproves the polynomial Hirsch conjecture."
- Theorem 1.2, `thm:excess` (`introduction.tex:49-58`): "For any \(a,b>0\) there exist \(c,\delta>0\) such that, for all integers \(d,E\) with \(m=\min\{d,E\}\) sufficiently large, some rational simple \(d\)-polytope with exactly \(d+E\) facets has two vertices requiring at least" \(cE\min\{E^a,d^b\}\) "moves across faces of dimension at most \(\lfloor m^\delta\rfloor\)."
- Further results: Corollary `cor:spindle` (`geometry.tex:9-13`), Corollary `cor:minkowski` (`geometry.tex:69-76`), Corollary `cor:packing` (`geometry.tex:167-178`), announced at `introduction.tex:60-66` and `76-79`.

**3. Differences.**

- The three corollaries have no Lean counterpart: `geometry.tex:9-13`, `69-76`, `167-178`; nothing in `CC/Hirsch.lean:108-161` states them.
- Lean adds "the graph is connected" as a conclusion (`CC/Hirsch.lean:112`, `124`, `134`, `142`) and as a hypothesis of the refuted conjecture (`149`); the paper's theorems do not mention it (`introduction.tex:22-36`, `49-58`). By our reading polytope graphs are connected, so this changes nothing; we did not look for this in the paper.
- Lean `main` names the two objective-extreme vertices (`obj.high`, `obj.low`; `CC/Hirsch.lean:86-91`, `114-115`); the paper states only the minimum over pairs (`introduction.tex:31-35`). By our reading the fourth conjunct of `main` (116-118) implies the third, because the two extreme vertices differ by the whole range.
- `n^{o(1)}` and `n^{ω(1)}`: Lean uses the epsilon forms above (`CC/Hirsch.lean:98-102`); the paper defines them by the ratio of logarithms (`introduction.tex:18-20`). By our reading they agree for positive integer-valued functions.
- The polynomial Hirsch conjecture: we found no formal statement in the paper, only `introduction.tex:87-89`, "The polynomial conjecture asks for a single polynomial valid in all dimensions". So we could not compare `not_polynomialHirsch` (`CC/Hirsch.lean:148-151`) with a statement in the paper; it follows the sentence at `introduction.tex:38` as we read it.

**4. Does OpenAI already say so?** For the main theorems there is no difference to state. The corollaries: not stated in the documents we read (`POLY/README.md`, `docs/380.md`). `docs/380.md:16-20` lists the formalized results and names none of the three. `docs/380.md:18` does say of the objective statement: "This includes the minimizing and maximizing vertices."

**5. Proved in Lean outside the Comparator statement, per OpenAI.** None claimed. `POLY/README.md:11` describes the same results as the Comparator statement: "Lean proves the refutation for bounded simple rational polytopes, the distance bound for moves across low-dimensional faces, and superpolynomial separation of vertices with a prescribed objective gap. It also proves a quantitative lower bound with the dimension and facet excess prescribed independently."

**6. Depth of reading.** What supports "Same": we compared `theorem_1_1` clause by clause with `thm:main` (`introduction.tex:22-36`), `theorem_1_2` with `thm:excess` (49-58), and `not_polynomialHirsch` with line 38. Definitions compared with the paper's words:

- `Simple` (`CC/Hirsch.lean:28-29`) with "meaning that every vertex lies on exactly \(d\) facets" (`introduction.tex:14`);
- `graph` (`CC/Hirsch.lean:51-55`: two distinct vertices are adjacent when some face of dimension at most `moves` contains both) and `Polytope.dist` (84) with \(\operatorname{dist}_s\) (`introduction.tex:15-18`);
- `Polytope` (`CC/Hirsch.lean:59-72`): `rationalNormal` and `rationalRhs` (69-70) for "rational", `compact` (71) for "bounded", and `nonempty` (72);
- `Objective` and `Objective.gap` (86-94) with the functional and its range \(\Delta x\) (`introduction.tex:28-35`);
- `Subpolynomial`, `Superpolynomial` (98-102) with `introduction.tex:18-20`.

Not compared: `IsFace` (`CC/Hirsch.lean:19-21`, a convex extreme subset), `dim` (23) and `facets` (25-26) against a definition of face, dimension or facet in the paper, because the paper parts we read use these words without defining them. Mathlib's `IsExtreme`, `Set.extremePoints`, `vectorSpan`, `Module.finrank`, `SimpleGraph.dist`, `SimpleGraph.diam` and `Set.ncard`, read by name only; for example we did not open how `SimpleGraph.diam` treats a disconnected or infinite graph. Whether the paper's polytopes, as constructed, fit the `Polytope` structure.

**7. Category.** Same on the paper's two theorems. The three corollaries are not stated, so under the record's own words the row is also Part.

---

## 2. ExactFourier

Papers: "The logarithmic exponent of finite Fourier transforms", `FOUR/`, TeX in `FOUR/build/`. For `main_theorem`: "Finite tensor savings and exact Fourier circuits", `FOUR-SEP/`. OpenAI's documents: `FOUR/README.md`, `docs/130.md`, `docs/379.md`.

**1. Lean statement.** `CC/ExactFourier.json` lists three theorems:

- `OAI.ExactFourier.main_theorem` (`CC/ExactFourier.lean:51-58`). For every `c > 0` and `N₀ ≥ 2` there are `n ≥ N₀` and a circuit for the complex DFT matrix of size `n` with fewer than `c * n * Real.logb 2 n` gates. Gates are `add`, `sub` and `scale` by a complex constant (13-16); the DFT uses `Complex.exp (2 * Real.pi * Complex.I / (n : ℂ))` (44-46). Docstring at 51: "The precise quantified formulation of source theorem `thm:main`." This is the theorem of the September paper, `FOUR-SEP/build/sections/01-introduction.tex:46-54`.
- `OAI.LinearAlgebra.FiniteFourier.fourierComplexity` (229-246). There is `c > 0` and, for every `ε > 0`, a `C > 0` such that for every finite abelian group `G` and field `K` with `Admissible G K` and `|G| ≥ 2`: the least number of binary linear gates for the forward and for the inverse transform lies between `c * N * sqrt(log₂ N)` and `C * N * (1 + log₂ N)^(1/2 + ε)`; and any `S` such that either matrix lies in the Zariski closure of feedback systems with at most `S` states (`GeometricBorderAtMost`) satisfies the same lower bound.
- `OAI.LinearAlgebra.FiniteFourier.batchedFourierComplexity` (294-311). There are `c, β, η > 0` and, for every `ε > 0`, a `C > 0` such that for all `J ≥ 1`, `n ≥ 2`, every field and every `J` blocks (each with its own group of order `n`, its own coordinates and its own direction, 250-258): with `h = J n` and `l = sqrt(log₂ n)`, the gate count of the block-diagonal matrix lies between `c h l` and `C h (1 + log₂ n)^(1/2 + ε)`; and any `S` such that the matrix lies in the Zariski closure of feedback transfers plus an error of rank at most `β h` plus an error with at most `η h 2^(l/8)` nonzero entries satisfies `c h l ≤ S` (280-290, 305-306).

`Admissible` (`CC/ExactFourier.lean:215-216`): `(Fintype.card G : K) ≠ 0 ∧ ∃ ζ : K, IsPrimitiveRoot ζ (AddMonoid.exponent G)`.

**2. Paper's main theorems.**

- Theorem 1.1, `thm:main` (`FOUR/build/intro.tex:25-36`): for groups \(G_1,\ldots,G_J\) of common order \(N\ge2\), \(N\) invertible in \(K\) and \(K\) containing a primitive root of unity of order \(\exp(G_j)\), with the forward or inverse transform chosen in each block, the gate count of the direct sum lies between \(c\,JN\sqrt{\log N}\) and \(C_\epsilon\,JN(1+\log N)^{1/2+\epsilon}\), "For an absolute $c>0$ and a constant $C_\epsilon$ depending only on $\epsilon>0$" (30-31).
- The model (`intro.tex:19-23`): "Each gate forms $au+bv$ from two available values, with arbitrary $a,b\in K$. An output may select and scale a single input or gate value, or return zero. All logarithms in the paper are to base two."
- Theorem `bch:uniform-robust` (`intro.tex:76-86`): the lower bound for the Zariski closure of feedback systems plus a low-rank error plus a sparse error, with support budget \(\eta h\,2^{\sqrt{\log N}/8}\).
- Further results: formal polynomial convolution, `intro.tex:51-54`: "Over every field, $J$ independent products require $\Omega(Jn\sqrt{\log n})$ gates in a division-free arithmetic circuit, and $O_\epsilon(Jn(1+\log n)^{1/2+\epsilon})$ gates suffice (Corollary~\ref{cor:conv-exponent})." Stated as `cor:conv-exponent` (`grids.tex:145-158`) and, for the upper bound, `thm:conv` (`packing.tex:9-15`). The remark at `intro.tex:56-58`: "For the Fourier transform itself, allowing products of intermediate polynomials in an exact formal circuit also gives the same exponent." Corollary `cor:toe` (`packing.tex:400-404`): "any length-$n$ fixed convolution, and hence any Toeplitz matrix on $n$ coordinates, has binary linear circuits over the same field of size $O_\alpha(n(1+\log n)^\alpha)$."

**3. Differences.**

- Convolution lower and upper bounds (`grids.tex:145-158`, `packing.tex:9-15`): not in the Lean statement (`CC/ExactFourier.lean` has no convolution statement).
- Circuits with products of intermediate polynomials (`intro.tex:56-58`): not in Lean; the Lean model has linear gates only (`CC/ExactFourier.lean:65-72`, `85-87`).
- Fixed convolutions and Toeplitz matrices (`packing.tex:400-404`): not in Lean.
- Lean adds the September paper's theorem (`CC/ExactFourier.lean:51-58`; `FOUR-SEP/build/sections/01-introduction.tex:46-54`). By our reading it follows from the November upper bound for cyclic groups over ℂ. It uses a different circuit type (`OAI.ExactFourier.Circuit`, `CC/ExactFourier.lean:12-42`) from the November one (`OAI.LinearAlgebra.FiniteFourier.Circuit`, 100-116), and we did not compare the two.
- Not a difference: the single-transform statement has the feedback closure without errors (242-243), and the errors appear in the batched statement, which covers `J = 1` (296-306).

**4. Does OpenAI already say so?** Partly.

- Convolution: `docs/379.md:47`: "For formal polynomial multiplication, Lean proves an $O_\varepsilon(n(1+\log n)^{1/2+\varepsilon})$ upper bound using integer-coefficient circuits that specialize to every field. The paper’s $\Omega(Jn\sqrt{\log n})$ lower bound for $J\ge1$ independent products remains unformalized, even for a single product." `FOUR/README.md:5`: "The paper also proves the same logarithmic exponent for formal polynomial multiplication over every field." `FOUR/README.md:9` lists only transform results: "The Lean development includes the upper and lower bounds for individual Fourier transforms and for batches of transforms." `docs/130.md`, the scope file the README links, does not mention convolution.
- The September theorem is labelled at `docs/130.md:21` and `docs/379.md:85`: "Subsequential savings for exact complex DFT circuits".
- The intermediate-products remark and `cor:toe`: not stated in the documents we read (`FOUR/README.md`, `docs/130.md`, `docs/379.md`).

**5. Proved in Lean outside the Comparator statement, per OpenAI.** The convolution upper bound, `docs/379.md:47` (quoted above). Located: `OAI.LinearAlgebra.FiniteFourier.integralConvolutionBound`, `OAI/LinearAlgebra/FiniteFourier/IntegralConvolutionTheorem.lean:31-32`, stating `∃ C > (0 : ℝ), IntegralConvolutionBound α C` for every `1/2 < α`. Docstring (28-30): "For every exponent above one half there are formal integer polynomial multiplication circuits with total cost at most `C n (1 + log₂ n)^α`, for one constant over all input lengths." `IntegralConvolutionBound` is defined at `OAI/LinearAlgebra/FiniteFourier/IntegralGridInputs.lean:70-74` (programs over `ℤ` with `ComputesConvolution` and cost at most `C * n * (1 + Real.logb 2 n) ^ β`). Not run through Comparator by us; we only located the theorem. We did not read `ComputesConvolution` or `Program.cost`, and did not locate a statement of the step "specialize to every field". For the lower bound OpenAI says it is unformalized; we did not look for it.

**6. Depth of reading.** Compared: `BinaryGate`, `Readout`, `Program`, `Circuit`, `RealizableAtMost`, `complexity` (`CC/ExactFourier.lean:64-127`) with the model (`intro.tex:19-23`); `Feedback`, `Regular`, `Feedback.matrix` (137-179) with the feedback systems (`intro.tex:66-71`); `GeometricBorderAtMost` (192-198) and `JointErrorBorderAtMost` (280-290) with the Zariski closure and error budgets (`intro.tex:78-84`, `88-91`); `fourierMatrix`, `Admissible`, `inverseFourierMatrix` (204-223) with `intro.tex:27-28` and `39-42`; the bounds (232-243, 295-306) with `intro.tex:30-35` and `77-85`. Not compared: the normalization of the inverse transform (`CC/ExactFourier.lean:221-223`, factor `1/|G|` and negated argument) with a definition in the paper, which we did not find in the parts we read; the September circuit model (`CC/ExactFourier.lean:12-42`) with the September paper's model; Mathlib's `IsPrimitiveRoot`, `AddMonoid.exponent`, `Matrix.blockDiagonal`, `Matrix.reindex`, `AlgebraicClosure`, `MvPolynomial.eval`, read by name.

**7. Category.** Part: the transform theorems are stated; the convolution bounds, the intermediate-products remark and the Toeplitz corollary are not.

---

## 3. NearSquareRootMultiplication

Papers: "The logarithmic exponent of integer multiplication on tapes", `TAPE/`, TeX in `TAPE/build/`. For `sub_nlogn_integer_multiplication`: "Integer multiplication below n log n", `MULT-SEP/`. OpenAI's documents: `TAPE/README.md`, `docs/109.md`, `docs/379.md`.

**1. Lean statement.** `CC/NearSquareRootMultiplication.json` lists two theorems:

- `OAI.Computability.NearSquareRoot.uniformIntegerMultiplication` (`CC/NearSquareRootMultiplication.lean:122-123`), stating `UniformWorstCaseSpec` (104-120). There is a machine with finite alphabet, states and tapes and a deterministic partial transition rule (62-66), started with `x`, a separator and `y` on the input tape (87-91). Its worst-case halting time `W n` over all pairs of `n`-bit inputs (`haltingTimes`, `IsGreatest`; 99-102, 113-114) satisfies, for some `δ n → 0`, eventually `(W n : ℝ) ≤ n*(1+Real.log n)^((1 : ℝ) / (2 : ℕ) + δ n)` (111-112). On every input it halts with exactly the `2n`-bit product on the output tape and blanks elsewhere (`TM.whole`, 68-71, 119), read with the most significant bit at the left (`bitValue`, 78), and visits at most `S*n` tape cells (`VisitsAtMost`, 93-97, 120). File header (5-7): "This independent statement uses the original P192 one-dimensional tape model. The machine writes the full product, blanks the rest of its output tape, and counts every distinct tape/address pair seen between initialization and halt."
- `OAI.Computability.IntegerMultiplication.sub_nlogn_integer_multiplication` (149-151), stating `Goal` (129-145): one machine halts on every pair of `n`-bit inputs with the `2n`-bit product within `t` steps, where (144-145) "`(t : ℝ) ≤ C * (n : ℝ) * ((max 1 (Nat.clog 2 n) : ℕ) : ℝ) ^ ((1 : ℝ) - (2 : ℝ)⁻¹ ^ (182 : ℕ))`". This is the September paper's bound with \(\kappa=2^{-182}\) (`MULT-SEP/build/main.tex:28-30`).

**2. Paper's main theorem.** Theorem `thm:uniform-main` (`TAPE/build/intro.tex:16-20`): "There is a deterministic multitape Turing machine that computes the full product of two $n$-bit integers in worst-case time at most $n(1+\log n)^{1/2+o(1)}$, visiting $O(n)$ tape cells." Conventions at `intro.tex:37-45`, including "The operands are nonnegative integers given in binary, high bits first, with a delimiter between them." (39-41) and "Space counts the cells ever visited, including temporary work tapes. All logarithms are to base two." (44-45). The meaning of \(o(1)\) at `intro.tex:47-49`. (The paper's lower bound, `thm:lower`, is the MultitapeWeakETH challenge, section 9.)

Further results: Corollary `cor:near-root-applications` (`uniformity.tex:239-247`, division and integer square root in the same time and space), Corollary `cor:division-root-lower` (`uniformity.tex:311-317`, their conditional lower bounds), Theorem `thm:transpose` (`lower.tex:236-250`, conditional lower bound for matrix transposition on a subset of inputs), and the transposition upper bound (`intro.tex:77-79`). All are announced at `intro.tex:54-84`.

**3. Differences.**

- Division and square root: `uniformity.tex:239-247` and `311-317`; not in the Lean statement.
- Transposition: `lower.tex:236-250` and `intro.tex:77-79`; not in the Lean statement.
- Logarithm base: the paper uses base two (`intro.tex:45`); Lean uses `Real.log`, the natural logarithm (`CC/NearSquareRootMultiplication.lean:112`). By our reading this changes `1 + log n` by at most a constant factor, which the `δ n` term absorbs.
- Lean adds the September paper's bound (`CC/NearSquareRootMultiplication.lean:129-151`). By our reading it follows from the uniform statement: the exponent is smaller and `C` absorbs small `n`. We read both input conventions (`initialConfig`, 87-91; `Goal`, 137-140) and found them the same; we did not compare `Goal` with the September paper's conventions.

**4. Does OpenAI already say so?** Partly. Division and square root: `docs/379.md:57`: "The paper’s corresponding upper and conditional lower bounds for exact integer division and integer square root remain unformalized." `TAPE/README.md:5`: "The paper also obtains matching exponents for exact division and integer square root." Transposition: not stated in the documents we read (`TAPE/README.md`, `docs/109.md`, `docs/379.md`). The September bound is labelled at `docs/109.md:20` ("Earlier deterministic upper bound") and `docs/379.md:87` ("Earlier deterministic integer multiplication upper bound").

**5. Proved in Lean outside the Comparator statement, per OpenAI.** None claimed. `TAPE/README.md:11` links Lean proofs of the same statements.

**6. Depth of reading.** Compared: the machine model (`CC/NearSquareRootMultiplication.lean:15-71`) with `intro.tex:37-39` (fixed tapes and alphabet, one head per tape, moves of at most one cell); the input layout (87-91) and `bitValue` (78) with `intro.tex:39-43`; `TM.whole` (68-71, 119) with "multiplication returns the full $2n$-bit product" (`intro.tex:43-44`); `VisitsAtMost` (93-97) with the space convention (`intro.tex:44-45`); worst-case time (99-102, 113-114) with `intro.tex:18`; `δ n → 0` (111-112) with `intro.tex:47-49`. Not compared: whether the paper's "prescribed contiguous tape intervals" (`intro.tex:41-42`) allow the output to start at cell 0 of a separate tape with everything else blank, as `TM.whole` with `TM.Tape.loaded` requires (`CC/NearSquareRootMultiplication.lean:49-52`, `70-71`); the September paper's model; Mathlib's `Nat.clog` and `Filter.Tendsto`, read by name.

**7. Category.** Part: the multiplication theorem is stated; division, square root and transposition are not.

---

## 4. LinearProgramming

Paper: "Strongly polynomial linear programming", `LINP/`, TeX in `LINP/build/`. OpenAI's documents: `LINP/README.md`, `docs/380.md`, and the header of `CC/LinearProgramming.lean`.

**1. Lean statement.** `CC/LinearProgramming.json` lists two theorems in `OAI.Optimization.LinearProgramming`:

- `strongly_polynomial_feasibility` (`CC/LinearProgramming.lean:167`), stating `StronglyPolynomialFeasibility` (146-153). There are one fixed RAM program and natural numbers `c e bC bE` such that for all `m, d ≥ 1` and all rational `A`, `b` there is a run of `k ≤ c * (m + d + 1)^e` steps (89, 151) in which every register holds rationals of at most `bC * (totalBits input + 1)^bE` bits (93-97, 152), ending with tag 0 and a point with `A x ≤ b`, or tag 1 and a certificate `y ≥ 0`, `Aᵀ y = 0`, `b · y < 0`, with at most `rank A + 1` nonzero entries (119-131).
- `strongly_polynomial_optimization` (170), stating `StronglyPolynomialOptimization` (155-164): the same for `max c·x` subject to `A x ≤ b`, ending with tag 0 and an infeasibility certificate, tag 1 and an optimum, or tag 2 and a feasible point with a ray `v`, `A v ≤ 0`, `c · v = 1` (133-144). The tag-1 clause (142-143):

```
  (s.output = some 1 ∧ Feasible A b x ∧ 0 ≤ y ∧ A.transpose *ᵥ y = c ∧
    c ⬝ᵥ x = value ∧ b ⬝ᵥ y = value ∧ ∀ z, Feasible A b z → c ⬝ᵥ z ≤ value) ∨
```

The RAM (12-30, 54-74) has rational data registers and natural-number address registers; instructions for fixed rational constants, copy, add, sub, mul, division (no successor on a zero divisor), indirect load and store, address constants, copy, increment and decrement, comparisons and jumps, and `halt` with a tag. Header (3): "Strongly polynomial rational linear programming on a finite scalar/address RAM."

**2. Paper's main theorem.** Theorem `thm:lp` (`LINP/build/introduction.tex:19-33`): "For arbitrary real \(A,b,c\), a deterministic strongly polynomial algorithm returns one of the following certificates for \(\max\{c^\top x:Ax\le b\}\)." (20-21). The finite-optimum case (23-26): "\emph{Finite optimum.} A strictly complementary primal--dual pair \(x,y\) with" \(s=b-Ax\ge0\), \(y\ge0\), \(A^\top y=c\), \(s^\top y=0\), \(s+y>0\). The unbounded case (28-29): a feasible point and a ray with \(Ar\le0\), \(c^\top r>0\). The infeasible case (30-31): \(y\ge0\), \(A^\top y=0\), \(b^\top y<0\), \(\lvert\supp y\rvert\le 1+\rank A\). Bit length (16-17): "On rational input every intermediate number has bit length polynomial in the full binary input length." The model (35-38): "We use a uniform sequential model~\cite{BSS}. The scalar operations are addition, subtraction, multiplication, division by a nonzero scalar, comparison and copying, with constants \(0,1\). Control operations on indices and explicit bit strings are charged at bit cost." Line 42: "The arithmetic result extends to every ordered field."

Further results (`introduction.tex:78-105`): convex quadratic programming (`cor:qp`, `quadratic.tex:281`), monotone linear complementarity (`thm:lcp`, `quadratic.tex:19`), fixed points of contractions (`thm:contraction`, `contractions.tex:21`), and turn-based mean-payoff games (`thm:games`, `games.tex:49`).

**3. Differences.**

- Data: the paper's theorem is for real data (`introduction.tex:20`) and every ordered field (42); Lean only for rationals (`CC/LinearProgramming.lean:149`, `159`).
- Strict complementarity: the paper's optimum certificate has \(s+y>0\) (`introduction.tex:23-26`); Lean's tag-1 certificate asks for equal primal and dual values and optimality (`CC/LinearProgramming.lean:142-143`), not strict complementarity.
- Quadratic programming, complementarity, contractions and games (`introduction.tex:78-105`): not stated in Lean.
- Lean requires `m ≥ 1` and `d ≥ 1` (`CC/LinearProgramming.lean:148`, `158`); the paper does not restrict the dimensions (`introduction.tex:12-13`). By our reading this leaves out only trivial instances.
- Not a difference: Lean's ray is normalized, `c · v = 1` (144); the paper's has \(c^\top r>0\) (`introduction.tex:29`).
- Model: the paper's constants are \(0,1\) and control steps are charged at bit cost (`introduction.tex:35-38`); Lean's program may contain any fixed rational constants (`CC/LinearProgramming.lean:13`) and counts each address instruction as one step (65-72). We could not decide from the text alone whether this matters. By our reading it does not change polynomiality, because address registers change only by copying, by ±1, or by fixed constants (65-70).

**4. Does OpenAI already say so?** Partly.

- Rational scope, stated. `docs/380.md:10`: "Rational linear programming is solvable in strongly polynomial time." `docs/380.md:12` begins "Fixed rational RAM programs solve feasibility and optimization". `LINP/README.md:11`: "For rational data with at least one constraint and one variable, Lean proves strongly polynomial feasibility and optimization on fixed rational RAM programs." `CC/LinearProgramming.lean:3` (quoted above).
- Strict complementarity, not stated as missing. OpenAI describes what the Lean certificate gives, without saying that the paper's is strictly complementary: `docs/380.md:14`: "Optimization returns an infeasibility certificate, primal and dual optima of equal value, or a feasible point and a ray with unit objective gain per step." `LINP/README.md:11`: "In the finite-optimum case the formalized optimization certificate gives primal and dual solutions of equal value."
- Further results, not stated as unformalized. `LINP/README.md:5` names two of them as results of the paper: "The paper also gives algorithms for convex quadratic programming and turn-based mean-payoff games." Neither `LINP/README.md:11` nor `docs/380.md` says they are not formalized.

**5. Proved in Lean outside the Comparator statement, per OpenAI.** None claimed. `LINP/README.md:11` links Lean proofs of the same two statements.

**6. Depth of reading.** Compared: `Instr` and `execInstr` (`CC/LinearProgramming.lean:12-30`, `54-74`) with the model (`introduction.tex:35-38`); `polyBound` (89) and the step bound (151, 162) with "polynomially many steps in \(m,n\)" (`introduction.tex:14-15`); `ratBits`, `totalBits`, `scalarBound` (93-97) with the bit-length sentence (16-17) and "On rational data we measure a number by its reduced fraction." (39-40); `lpInput` (114-115); `Feasible`, `Certificate`, `FeasibilityOutput`, `OptimizationOutput` (119-144) with `thm:lp` (`introduction.tex:19-33`). Read but not compared with the paper: `State`, `start`, `step` and `Trace` (`CC/LinearProgramming.lean:32-45`, `76-86`). Not compared: the paper's section on arithmetic representation (referenced at `introduction.tex:46`); Mathlib's `Matrix.rank` and `Nat.log2`, read by name.

**7. Category.** Narrower (rational data only; no strict complementarity) and Part (the quadratic programming, complementarity, contraction and game results are not stated).

---

## 5. VPVNP

Paper: "VP and VNP are different", `VPNP/`, TeX `VPNP/build/Paper.tex`. OpenAI's documents: `VPNP/README.md`, `docs/379.md`, and the header of `CC/VPVNP.lean`. `VPNP/README.md:5` says the paper is subsumed: "The November 24 preprints in family 379, *Euclidean tensor geometry and its applications to complexity and combinatorics*, subsume the results of this preprint."

**1. Lean statement.** `CC/VPVNP.json` lists one theorem, `OAI.Computability.VPVNP.Standalone.vp_ne_vnp` (`CC/VPVNP.lean:51-55`). For every field `F`, as predicates on families whose `n`-th member has variable type `Fin n × Bool`, `IsVP ≠ IsVNP` (53-54):

```
    (Valiant.Project.IsVP : Valiant.Project.Family F (fun n => Fin n × Bool) → Prop) ≠
      Valiant.Project.IsVNP := by
```

Definitions: `Computes` (11-19): a table of `s` binary gates, each `+`, `−` or `×` of available values; variables and scalars are free; later gates and the output may reuse earlier values. `PolynomiallyBounded` (22). `PFamily` (29-32): number of variables and total degree polynomially bounded. `IsVP` (34-36): a `PFamily` computed by polynomially bounded exact circuits. `IsVNP` (38-43): a `PFamily` equal to the sum, over all Boolean assignments to polynomially many witness variables, of a family in `IsVP`. Header (3): "# Exact VP and VNP over every field".

**2. Paper's main theorems.** Abstract (`Paper.tex:30-31`): "We prove that VP differs from VNP over every field. The lower bound holds for border circuits and is superpolynomial, of the form $\exp(\Omega((\log n)^{5/4}))$." The classes (48-55), including "Here and throughout, size and degree bounds for classes are polynomial in the family index, circuits are nonuniform, computing with free field constants and binary additions, subtractions and multiplications, and the computation is of formal polynomials." (51-54). Border VP (57-59). The explicit family \(f_n\) (61-68). Theorem `thm:separation` (70-73): "Over every field, border circuits for $f_n$ require $\exp(\Omega((\log n)^{5/4}))$ gates. This is so even measuring approximation in degree $n$ only." Corollary `thm:projections` (83-93): the same bound for the directed Hamiltonian cycle polynomial, the permanent outside characteristic two, and determinantal complexity, including border determinantal complexity.

**3. Differences.**

- The rate \(\exp(\Omega((\log n)^{5/4}))\) (`Paper.tex:71`): not in Lean, which states only that the classes differ (`CC/VPVNP.lean:52-54`).
- Border circuits (`Paper.tex:57-59`, `71-72`): Lean has exact circuits only (`CC/VPVNP.lean:11-19`, `34-36`).
- The explicit family \(f_n\) (`Paper.tex:61-68`): not named in the Lean statement.
- The corollary (`Paper.tex:83-93`): not in Lean.
- Lean restricts the families to the variable type `Fin n × Bool` (`CC/VPVNP.lean:53`). By our reading this only narrows where a separating family is sought; a difference there still gives VP ≠ VNP in the usual sense.

**4. Does OpenAI already say so?** Partly: the documents mark the Lean result as being about exact classes, and say no more about this paper. `VPNP/README.md:13-14`: "The [Lean proof of the exact VP–VNP separation](../../lean/OAI/Computability/VPVNP/ClassSeparation.lean) is also available in this repository." `docs/379.md:82`: "Separation of exact VP and VNP over every field". `CC/VPVNP.lean:3` (quoted above). That the rate, the border version, the family \(f_n\) and the corollary are not formalized is not stated in the documents we read (`VPNP/README.md`, `docs/379.md`). `docs/379.md:37` says that a bound of the November 24 Hamiltonian-cycle paper for approximating circuits "remains unformalized"; that sentence is about a different paper.

**5. Proved in Lean outside the Comparator statement, per OpenAI.**

- `docs/379.md:31`: "The $n$th polynomial of an explicit VNP-complete family is homogeneous of degree $n$ and multilinear in $2n$ variables. Its exact circuit size exceeds $n^C$ for every fixed $C\ge1$ and all sufficiently large $n$, uniformly in each characteristic." Located: `separation_lower_bound`, `OAI/Computability/VPVNP/Separation.lean:18-21`, docstring "The uniform exact arithmetic circuit lower bound of Theorem 1.1.", for the family `P n`, `OAI/Computability/VPVNP/PairedFamily.lean:88-90`, docstring "Equation (1.1) over the integers, using the clocked table encoding from §1.1." We did not check which paper's equation (1.1) is meant, or that `P n` is the paper's \(f_n\).
- `docs/379.md:35` (directed Hamiltonian cycle and permanent need more than \(N^C\) exact gates). Located: `corollary12`, `OAI/Computability/VPVNP/Separation.lean:31-36`, docstring "Corollary 1.2 for directed Hamiltonian cycles and for the permanent outside characteristic two."
- `docs/379.md:39`: "For the signed path-count polynomial $P_n^\star$, a border-circuit lower bound gives at least $2^{c(\log_2 n)^{5/4}}$ gates for exact circuits, with absolute $c>0$ and a threshold for $n$ depending only on the characteristic." Located: `pstar_circuit_lower_bound`, `OAI/Computability/VPVNP/QuantitativeSeparation.lean:8-14`. Its statement bounds `Valiant.Project.Computes s` for `BorderVNP.Pstar n` (13), that is, exact circuits for the signed family defined at `OAI/Computability/BorderVNP/SignedFamily.lean:17-19` ("The signed universal path-count polynomial on the paired bit variables."). So the rate in OpenAI's library is for exact circuits and for \(P_n^\star\). It is not a statement about border circuits, and not about \(f_n\).

None of these was run through Comparator by us; we only located the theorems.

**6. Depth of reading.** Compared: `Computes`, `PolynomiallyBounded`, `PFamily`, `IsVP`, `IsVNP` (`CC/VPVNP.lean:11-43`) with `Paper.tex:48-55`. Not compared: the paper's notion of border circuits (`Paper.tex:57-59`), because the Lean statement has none; the construction of \(f_n\) (61-68); Mathlib's `MvPolynomial.totalDegree` and `MvPolynomial.eval₂Hom`, read by name.

**7. Category.** Narrower: no rate, no border version, no explicit family, no corollary.

---

## 6. ArithmeticHierarchy

Paper: "Paths, trees and grids separate Valiant’s hierarchy", `HIER/`, TeX in `HIER/build/`. OpenAI's documents: `HIER/README.md`, `docs/379.md`.

**1. Lean statement.** `CC/ArithmeticHierarchy.json` lists one theorem, `OAI.Hierarchy.Valiant.strict_inclusions` (`CC/ArithmeticHierarchy.lean:209-212`): for every field `F`, `VF F ⊂ VBP F ∧ VBP F ⊂ VP F ∧ VP F ⊂ VNP F`. The classes are sets of `PolynomialFamily` (181-184; the variable type may change with `n`):

- `VF` (164-166, 188): polynomially bounded expression trees whose leaves are constants or variables, cost one per `+`, `−`, `×` (69-85, 97-102, 112-116);
- `VBP` (169-171, 190): algebraic branching programs with affine edge labels, size counting vertices plus edges (118-159);
- `VP`, `VNP` (201-207): as in `CC/VPVNP.lean`; lines 1-45 of the two files are identical except the header at line 3.

All four require `PFamily`: number of variables and total degree polynomially bounded (59-63).

**2. Paper's main theorems.** Theorem `thm:main` (`HIER/build/intro.tex:40-63`): over every field, \(\VF\subsetneq\VBP\subsetneq\VP\subsetneq\VNP\); witnesses with \(n\) states per edge: the \(n\times n\) grid (in \(\VNP\), circuit size \(n^{\Omega((\log n)^{1/12})}\)), the complete binary tree (in \(\VP\), ABP size \(n^{\Omega(\sqrt{\log\log n})}\)), the path (in \(\VBP\), formula size \(n^{\Omega(\log\log n)}\)) (45-60); "The lower bounds hold in degree-component border complexity, with absolute constants for all sufficiently large \(n\)." (46-47); "The determinant of an \(n\times n\) matrix of independent variables also has degree-component border formula size at least \(n^{\Omega(\log\log n)}\)." (61-62). Further result: the classification Theorem `thm:graph-classification` (`coda.tex:24-40`), announced at `intro.tex:94-102`.

**3. Differences.**

- Witness families and their rates (`intro.tex:45-60`): not in the Lean statement.
- Degree-component border complexity (`intro.tex:46-47`; defined at `models.tex:24-29`): Lean has exact classes only.
- The determinant bound (`intro.tex:61-62`): not in Lean.
- The classification (`coda.tex:24-40`): not in Lean.
- Formula leaves: the paper allows "an arbitrary affine form in the input variables at each leaf, free of charge" (`models.tex:6-7`); Lean's leaves are constants or variables (`CC/ArithmeticHierarchy.lean:69-71`). The paper says "These input conventions preserve the polynomial-size classes for families of polynomially bounded arity." (`models.tex:8-9`), so by the paper's own remark the classes agree.

**4. Does OpenAI already say so?** Partly. `docs/379.md:29`: "Lean proves the three separations using state sums on paths, complete binary trees, and square grids, respectively. For the square-grid family, Lean rules out polynomial-size degree-component border circuits. The paper’s explicit $n^{\Omega((\log n)^{1/12})}$ lower bound for the $n\times n$ grid remains unformalized. The hierarchy Comparator states the three strict inclusions for the exact classes." `HIER/README.md:11`: "The Lean development proves all three strict inclusions for the exact arithmetic classes over every field." Not stated in the documents we read (`HIER/README.md`, `docs/379.md`): the tree and path rates, the determinant bound, and the classification.

**5. Proved in Lean outside the Comparator statement, per OpenAI.** `docs/379.md:29` (quoted above): the witnesses, and the degree-component border lower bound for the grid. Located:

- `grid_witness_of_flats`, `OAI/Hierarchy/FixedGridCircuit.lean:64-71`. Under the hypothesis `flats : AllHomogeneousFlats (AlgebraicClosure (⊥ : Subfield F))` (67), it states that the grid family is in VNP, is not in VP, and `¬ GraphFamily.PolynomialBorderCircuit SquareGrid.graph F` (68-70). `PolynomialBorderCircuit` is defined at `OAI/Hierarchy/GraphClassification.lean:46-49` with `DegreeBorderAtMost`.
- `separations_of_prime_flats`, `OAI/Hierarchy/SeparationFromFlats.lean:15-24`, calls it with flats derived from an `UnboundedPrimeFieldFlats` argument and drops the border conjunct (line 20 binds it to `_`). `strict_inclusions`, `OAI/Hierarchy/Strict.lean:9-12`, supplies that argument as `prime_flats` (`OAI/Hierarchy/PrimeFlats.lean:14-16`).

So we located the grid border result as a theorem with a hypothesis, and the chain that discharges a hypothesis of that kind for the separation. We did not find, and did not search further for, one theorem that states the border result with no hypothesis. Not run through Comparator by us; we only located the theorems.

**6. Depth of reading.** Compared: `Expression`, `cost`, `expressionPolynomial` and `IsVF` (`CC/ArithmeticHierarchy.lean:69-102`, `164-166`) with "A formula is a circuit with a tree of gate occurrences." (`models.tex:5-6`) and the leaf convention (6-7); `Affine`, `Rows`, `ABP`, `ABP.size`, `IsVBP` (118-171) with `models.tex:7-8`; `VP`, `VNP` (201-207) with `models.tex:16-21`; `PFamily` (59-63) with `intro.tex:36-37`. Not compared: the paper's degree-component border size (`models.tex:24-29`), since the Lean statement has none; the witness constructions; Mathlib's `MvPolynomial.totalDegree`, read by name.

**7. Category.** Narrower: no witnesses, no rates, no border version, no determinant bound, no classification.

---

## 7. Sunflower

Paper: "An exponential bound for sunflowers", `SUNF/`, TeX in `SUNF/build/`. OpenAI's documents: `SUNF/README.md`, `docs/379.md`.

**1. Lean statement.** `CC/Sunflower.json` lists one theorem, `OAI.Combinatorics.Sunflower.erdosRadoSunflower` (`CC/Sunflower.lean:11-18`). For each `r ≥ 3` there is a natural number `C ≥ 1` such that for every `k`, every type `α` and every finite family of distinct `k`-element finite sets with `C ^ k < F.card`, some `r` members have one common pairwise intersection:

```
theorem erdosRadoSunflower (r : ℕ) (hr : 3 ≤ r) :
    ∃ C : ℕ, 1 ≤ C ∧ ∀ (k : ℕ) (α : Type u) (F : Finset (Finset α)),
      (∀ A ∈ F, A.card = k) → C ^ k < F.card →
      ∃ G ⊆ F, G.card = r ∧ ∃ K : Finset α,
        ∀ A ∈ G, ∀ B ∈ G, A ≠ B → A ∩ B = K := by
```

Docstring (11-12): "A family of more than `C ^ k` distinct `k`-sets contains an `r`-sunflower. The natural base is chosen before the uniformity and ground type."

**2. Paper's main theorem.** Theorem `thm:main` (`SUNF/build/intro.tex:16-26`): "For each integer \(r\ge3\) there is a constant \(B_r\) such that every family of distinct sets of size at most \(k\) containing no \(r\)-sunflower has at most \(B_r^k\) members, for every integer \(k\ge1\)." (17-20), with \(B_r=2^{C H^4 L^{5/2}}\), \(H=\log_2(2r)\), \(L=\log_2(2H)\), "where \(C\) is an absolute constant" (21-25). Sunflowers are defined at `intro.tex:5-6`. On sizes (43-46): "The formulation for sets of size at most \(k\) follows from the uniform one by padding each set to size \(k\) with new elements private to that set. Padding preserves all pairwise intersections."

**3. Differences.**

- Explicit base: the paper gives \(B_r\) (`intro.tex:21-25`); Lean says only that some natural `C` exists (`CC/Sunflower.lean:14`).
- Size at most \(k\) (paper, `intro.tex:18`) against exactly `k` (Lean, `CC/Sunflower.lean:15`). By the paper's own padding remark (`intro.tex:43-46`) the two forms are equivalent, so this is not a difference in content.
- Not a difference: the paper has \(k\ge1\) (`intro.tex:19-20`); Lean allows `k = 0`, where `C ^ 0 < F.card` cannot hold because there is only one set with no elements.

**4. Does OpenAI already say so?** Yes. `docs/379.md:73`: "For each integer $r\ge3$ there is an integer $C_r\ge1$ such that any finite family of more than $C_r^k$ distinct $k$-element sets contains an $r$-petal sunflower, meaning $r$ sets with identical pairwise intersections." `docs/379.md:75`: "For sets of size at most $k$, the paper’s threshold $B_r^k$ with $\log B_r=O((\log r)^4(\log\log(2r))^{5/2})$ remains unformalized." `SUNF/README.md:11`: "The Lean development proves that for each $r\ge3$ there exists a constant $C_r$ giving the bound $C_r^k$ for finite families of $k$-element sets. The manuscript gives the quantitative dependence of the base on $r$."

**5. Proved in Lean outside the Comparator statement, per OpenAI.** None claimed.

**6. Depth of reading.** Compared: the whole statement (`CC/Sunflower.lean:13-17`) with `intro.tex:5-6` and `16-26`. Not compared: Mathlib's `Finset`, read by name.

**7. Category.** Narrower: no explicit base.

---

## 8. MatrixExponent

Paper: "The matrix multiplication exponent is nine fourths", `MATX/`, TeX in `MATX/build/`. OpenAI's documents: `MATX/README.md`, `docs/107.md`, `docs/379.md`. `docs/107.md:5-8` also lists three other papers: "Complex Matrix Multiplication Below 2.258 and Rectangular Bounds" (September 24), "Staggered extraction for exact matrix multiplication over every field" (September 24), and "Euclidean geometry in the asymptotic spectrum of tensors" (November 24).

**1. Lean statement.** `CC/MatrixExponent.json` lists three theorems in `OAI.LinearAlgebra.SpectralBooks`:

- `square_exponent` (`CC/MatrixExponent.lean:106-108`): `formalOmega F 1 1 1 = (9 : ℝ) / 4`.
- `dual_exponent` (117-119): `formalAlpha F = (1 : ℝ) / 2`, where `formalAlpha F := dualExponent (formalOmega F 1 1)` (115) and `dualExponent ω := sSup {t : ℝ | t ∈ Set.Icc 0 1 ∧ ω t = 2}` (111-112).
- `rectangular_exponent` (121-132): for all real weights, `formalOmega F a b c` equals the closed formula in the sorted nonnegative parts `x ≥ y ≥ z`: `x + y + (max ((x + y) * z - x * y) 0) ^ 2 / (4 * x * y * z)`.

The model: `Gate` has `constant`, `input`, `add`, `sub`, `mul` and no division (13-18); `add`, `sub` and `mul` cost one each, constants and inputs nothing (24-29). `FormalCorrect` (86-89) asks that each output register equal the product entry as a formal polynomial. `FormalAdmissibleExponent` and `formalOmega` (93-104): `τ` is admissible if for every `ε > 0` some `C` bounds the cost by `C * N^(τ + ε)` for all `N ≥ 1`, and `formalOmega` is the infimum. `formalOmega F w12 w23 w31` multiplies a `⌈N^w31⌉ × ⌈N^w12⌉` matrix by a `⌈N^w12⌉ × ⌈N^w23⌉` matrix (94, 99).

**2. Paper's main theorems.** Theorem `thm:square` (`MATX/build/intro.tex:12-15`): "Over every field \(F\), the exponent of square matrix multiplication is \(\omega_F=9/4\)." The model (17-23), including "Their inputs are independent variables, their constants lie in \(F\), and their gates can add, subtract, multiply or divide by a nonzero rational function." (19-21). The per-size bound (28-30), restated in Corollary `cor:tight` (56-62): at least \(\lceil n^{9/4}/2\rceil\) nonscalar multiplication or division gates for every \(n\ge2\), and "the geometric border rank of \(T_n\) is at least \(n^{9/4}\), and the asymptotic rank of \(T_n\) over \(F\) equals \(n^{9/4}\)" (57-59). The dual exponent (73-75): "Let \(\alpha_F\) be the supremum of the \(\beta\ge0\) for which multiplying an \(n\times\lfloor n^\beta\rfloor\) matrix by a \(\lfloor n^\beta\rfloor\times n\) matrix has exponent two in \(n\)." Corollary `cor:rectangular` (77-84): lower bounds \(\max\{ab,bc,ca,(abc)^{3/4}\}\) for the border rank and asymptotic rank of \(T_{a,b,c}\), and "Over every field, \(1/2\le\alpha_F\le2/3\)." (83). Proof at `consequences.tex:75-80`.

**3. Differences.**

- Division: the paper's circuits may divide (`intro.tex:20-21`); Lean's cannot (`CC/MatrixExponent.lean:13-18`). For the lower bound, Lean's statement is about a smaller class of circuits. For the upper bound, it requires division-free circuits.
- The per-size gate bound (`intro.tex:28-30`, `59-61`): not in Lean.
- Border rank and asymptotic rank (`intro.tex:56-59`, `77-82`): not in Lean.
- Dual exponent: the paper bounds \(\alpha_F\) between \(1/2\) and \(2/3\) (`intro.tex:83`); Lean gives the exact value `1/2` for division-free circuits (`CC/MatrixExponent.lean:115-119`). The Lean value says more about the division-free exponent than the paper says. It does not by itself settle the paper's \(\alpha_F\), which as we read it is defined in the paper's model with division (`intro.tex:17-23`, `73-75`). By our reasoning a smaller class of circuits can only raise exponents, so the division-free \(\alpha\) is at most the paper's \(\alpha_F\).
- Formats: the paper's \(\alpha_F\) uses \(n\times\lfloor n^\beta\rfloor\) by \(\lfloor n^\beta\rfloor\times n\) (`intro.tex:73-75`); Lean's `formalAlpha` uses `formalOmega F 1 1 t`, that is `⌈N^t⌉ × N` by `N × N` (`CC/MatrixExponent.lean:99`, `115`). Lean's rectangular formula is symmetric in the three weights (122-131), so within the Lean statements the two formats give the same exponent. We did not compare this further with the paper.
- Rectangular exponents: the paper gives lower bounds (`cor:rectangular`); Lean gives the exact value for all weights (`CC/MatrixExponent.lean:121-132`). In the TeX of the four papers listed in `docs/107.md:5-8` we found neither the closed formula (we searched for `4xyz` and `(x+y)z`) nor an exact value \(1/2\) of the dual exponent (we searched for `alpha` followed by `=1/2`, and for "dual exponent").

**4. Does OpenAI already say so?** Partly.

- The division-free model and the Lean values are stated. `docs/107.md:12`: "Over every field $F$, the square matrix multiplication exponent is $\omega(F;1,1,1)=9/4$. The dual exponent, the supremum of $t\in[0,1]$ with $\omega(F;1,1,t)=2$, is $\alpha(F)=1/2$. The model counts additions, subtractions, and multiplications in division-free programs and requires formal polynomial identities even over finite fields." The formula is at `docs/107.md:14-18`. The same text is at `docs/379.md:61` and `63-67`. `MATX/README.md:11`: "The Lean development proves the square exponent $9/4$ for division-free circuits computing formal polynomial identities over every field. The scope document also states the formalized dual and rectangular exponents."
- The per-size bound is stated as unformalized, `docs/379.md:69` (quoted in item 5).
- Not stated in the documents we read (`MATX/README.md`, `docs/107.md`, `docs/379.md`): that the paper itself only bounds \(\alpha_F\) between \(1/2\) and \(2/3\) and gives no rectangular formula; that the border-rank and asymptotic-rank results of `cor:tight` and `cor:rectangular` are not formalized.

**5. Proved in Lean outside the Comparator statement, per OpenAI.** `docs/379.md:69`: "Lean also proves that allowing division preserves the square exponent. In any circuit for matrix multiplication, the total number of multiplication and division gates is at least half the tensor rank over the algebraic closure of $F$. The paper’s lower bound of $\lceil n^{9/4}/2\rceil$ on the number of nonscalar multiplication or division gates at each side length $n\ge2$ remains unformalized." Located:

- `divisionOmega_square_eq_formalOmega`, `OAI/LinearAlgebra/SpectralBooks/DivisionExponent.lean:79-83`: `divisionOmega F 1 1 1 = formalOmega F 1 1 1`. `divisionOmega` (19-27) uses `RationalMatrixAlgorithm` and its `Correct` (`OAI/LinearAlgebra/SpectralBooks/DivisionModel.lean:95-99`, `116-119`). With `square_exponent`, by our reading the library then has ω = 9/4 in a model with division as well. We did not compare `RationalMatrixAlgorithm` with the paper's model (`intro.tex:17-23`) beyond its docstring, "A rectangular matrix multiplication algorithm with division gates." (`DivisionModel.lean:95`).
- `algebraicClosure_rank_le_twice_productQuotientCount`, `OAI/LinearAlgebra/SpectralBooks/CircuitRankSpecialization.lean:43-49`: the rank of the matrix multiplication tensor over the algebraic closure is at most twice the number of product and quotient gates. Also `algebraicClosure_rank_le_twice_cost` (51-56).

Not run through Comparator by us; we only located the theorems. The library also contains `square_exponent`, `dual_exponent` and `rectangular_exponent` with the Comparator statements (`OAI/LinearAlgebra/SpectralBooks/ExactExponent.lean:10-61`).

**6. Depth of reading.** Compared: `Gate`, `Gate.cost`, `Program`, `MatrixAlgorithm` (`CC/MatrixExponent.lean:13-60`), `FormalCorrect` (86-89), `wireDimension`, `FormalAdmissibleExponent`, `formalOmega` (93-104) with the paper's definition of \(\omega_F\) and its model (`intro.tex:17-23`); `dualExponent`, `formalAlpha` (110-115) with \(\alpha_F\) (`intro.tex:73-75`). Not compared: the definitions of geometric border rank and asymptotic rank (`intro.tex:51-54`), since the Lean statement has none; Mathlib's `sInf` and `sSup` on `ℝ` (for example their values on empty or unbounded sets) and `MvPolynomial`, read by name.

**7. Category.** Stronger (exact dual exponent and a closed formula for all rectangular exponents, for division-free circuits) and Narrower (the square lower bound only against division-free circuits; no per-size gate bound; no border-rank or asymptotic-rank results).

---

## 9. MultitapeWeakETH

Paper: "The logarithmic exponent of integer multiplication on tapes", `TAPE/` (as in section 3). OpenAI's documents: `TAPE/README.md`, `docs/109.md`, `docs/379.md`, and the header of `CC/MultitapeWeakETH.lean`.

**1. Lean statement.** `CC/MultitapeWeakETH.json` lists two theorems in `OAI.Computability.MultitapeWeakETH`:

- `main_of_weakETH` (`CC/MultitapeWeakETH.lean:382-383`): assuming `WeakETH`, `MainStatement` (378-380). It applies to every `Machine` (292-316): finite alphabet, states and tapes, a nonempty finite set of choices each selecting a transition rule, an accepting predicate, and an optional input-independent layout of the initial configuration with two input intervals (269-290). For each such machine:
  - (a) `LowerBound` for the event that some distribution on choice sequences (`CoinLaw`, 351-356) has success at least `2^(-n/100)`, where success means halting and accepting by the deadline with at most `n/100` wrong bits among the low `n` bits of the product (`lowProduct`, `errors`, `timely`, `accurateDensity`, `success`: 264-267, 336-359);
  - (b) if every timely accepting output equals the exact low product (`Sound`, 361-362), `LowerBound` for the event that a `2^(-n/100)` fraction of inputs has a timely accepting run (364-365, 380).

  `LowerBound` (375-376): some `c > 0` and `n₀` such that for all `n ≥ n₀` and all deadlines `T`, the event implies `c * n * sqrt(log₂ n) ≤ T` (373).
- `optimal_exponent_of_weakETH` (400-402): assuming `WeakETH`, `IsGLB {r | Achievable r} (1 / 2 : ℝ)`. `Achievable r` (397-398): one fixed deterministic machine writes the full product within `W n` steps for all `n > 0` (`ExactClock`, 387-395), and eventually `W n ≤ C * n * logScale n ^ r`, with `logScale n = 1 + Real.log n` (253).
- `WeakETH` (163-173): no machine of type `FiniteMultiTapeMachine` (53-68) decides satisfiability of every formula of width at most 3, given in the encoding `encodeCNF` (131-153, numbers in unary), within `2^(C * v^(1 - η)) * (1 + v + L)^d` steps for some `0 < η < 1`.

File header (5-13): "The only hypothesis excludes a deterministic power saving in the exponent for 3-SAT measured by variable count, allowing polynomial input overhead. For each fixed multiplication machine the Ω(n√log n) bound holds uniformly over large lengths and all deadlines. The randomized event allows at most n/100 errors in the low n bits on a run that halts and accepts by the deadline. The nondeterministic event counts inputs with a timely accepting output, assuming every accepting output is exact. Both events have threshold 2^(-n/100) for uniformly sampled inputs."

**2. Paper's main theorems.** The hypothesis (`TAPE/build/intro.tex:22-27`): "It says that for no fixed $0<\delta<1$ can a deterministic algorithm decide 3-SAT on $v$ variables in time $2^{O(v^{1-\delta})}$ times a polynomial in the input length" (23-26). Theorem `thm:lower` (29-34): "Assume variable-count Weak ETH. For every deterministic multitape machine that multiplies exactly there are constants $c>0$ and $n_0$ such that, for each $n\ge n_0$, some pair of $n$-bit operands requires at least $c\,n\sqrt{\log n}$ steps." Optimality (12-14): "Under a hypothesis about the time needed to solve satisfiability, the square-root exponent is optimal." `TAPE/README.md:5`: "Under that hypothesis, the infimum of achievable logarithmic exponents is $1/2$." Elsewhere the hypothesis is used with time counted in bit operations: `graphs.tex:66-69`, "a deterministic algorithm decides 3-SAT on $v$ variables in $2^{O(v^{1-\delta})}$ bit operations times a polynomial in the input length."

**3. Differences.**

- Machines covered: Lean also covers randomized machines with success at least `2^(-n/100)` and up to `n/100` wrong low bits, and sound nondeterministic machines on a `2^(-n/100)` fraction of inputs (`CC/MultitapeWeakETH.lean:336-365`, `378-380`). The paper's theorem is for "every deterministic multitape machine that multiplies exactly" (`intro.tex:30-31`). Lean says more.
- Output: Lean needs only the low `n` product bits (`CC/MultitapeWeakETH.lean:264-265`, `333-334`); the paper's machine multiplies, returning the full product (`intro.tex:43-44`). Lean says more.
- Input layout: Lean allows an input-independent initial configuration and two input intervals (`CC/MultitapeWeakETH.lean:269-290`, `316`); the paper uses prescribed contiguous intervals (`intro.tex:41-42`). By our reading Lean covers at least the paper's machines.
- Hypothesis: Lean's `WeakETH` rules out fast multitape machines on a unary encoding (`CC/MultitapeWeakETH.lean:131-173`); the paper's rules out fast deterministic algorithms (`intro.tex:22-27`; bit operations, `graphs.tex:66-69`). By our reasoning the paper's hypothesis implies the Lean one: a multitape machine is a deterministic algorithm, and the unary encoding is at most polynomially longer than a binary one in the number of variables and clauses, which the allowed factor `2^(C * v^(1 - η))` times a polynomial absorbs. We did not find this step in the paper.
- Optimal exponent: `IsGLB` (`CC/MultitapeWeakETH.lean:400-402`) against "the infimum of achievable logarithmic exponents is $1/2$" (`TAPE/README.md:5`). Same content. Lean's `logScale` uses the natural logarithm (253) and the paper base two (`intro.tex:45`); by our reading the constant `C` (398) absorbs the difference.

**4. Does OpenAI already say so?** Yes. `docs/379.md:53`: "Under Weak ETH, even the low $n$ product bits require $\Omega(n\sqrt{\log_2 n})$ worst-case time." `docs/379.md:55`: "The same lower bound applies to a randomized machine's deadline if its success probability is at least $2^{-n/100}$ over uniform inputs and private randomness. Success means halting and accepting by the deadline with at most $n/100$ wrong low bits. For nondeterministic machines, it suffices that this fraction of inputs admit a timely accepting run and every accepting output is exact." The same sentences are at `docs/109.md:12` and `14`, and in the file header (`CC/MultitapeWeakETH.lean:5-13`, quoted above). The restriction of the hypothesis to multitape machines is not stated in these words; the header says "The only hypothesis excludes a deterministic power saving in the exponent for 3-SAT measured by variable count" (5-6), and the definition is in the file (163-173).

**5. Proved in Lean outside the Comparator statement, per OpenAI.** None claimed. `TAPE/README.md:11`: "The Lean development proves the uniform multiplication algorithm and the lower bound under Weak ETH, including the resulting optimal exponent."

**6. Depth of reading.** Compared: `Machine`, `initial`, `run`, `writes`, `timely`, `density`, `accurateDensity`, `CoinLaw`, `success`, `Sound`, `nondetDensity`, `threshold`, `scale`, `LowerBound`, `MainStatement` (`CC/MultitapeWeakETH.lean:261-380`) with `thm:lower` (`intro.tex:29-34`) and `docs/379.md:53-55`; `ExactClock`, `Achievable` (387-398) with `intro.tex:16-20` and `47-49`; `WeakETH` and `PowerSavingDecision` (163-173) with `intro.tex:22-27`. Not compared: `FiniteMultiTapeMachine` and `MultiTapeHaltsIn` (53-92) in detail, which use Mathlib's `Turing.Tape`; the SAT definitions (around 96-127) with 3-SAT as the paper means it; `encodeCNF` with an input format in the paper, which the parts we read do not fix.

**7. Category.** Stronger.

---

## Summary table

This is the reading table of the record. "Not stated" means not stated in the documents we read (see Conventions).

| Challenge | Paper's main claim | Lean statement | Reading | Where OpenAI states the difference |
|---|---|---|---|---|
| Hirsch | Thm 1.1: simple rational polytopes with n facets, dimension n^{o(1)}, s(n)-move diameter n^{ω(1)}, also between vertices with a prescribed objective gap; Thm 1.2: bound with dimension and facet excess prescribed; s = 1 refutes the polynomial Hirsch conjecture | Six statements: Thms 1.1 and 1.2, two diameter forms, the refutation, and Thm 1.1 with the objective-extreme vertices named | Same on Thms 1.1 and 1.2; Part: the three corollaries (complementary vertices, Minkowski sum, packing LPs) are not stated | Main theorems: no difference. Corollaries: not stated (`docs/380.md:16-20` lists only the formalized results) |
| ExactFourier | For J transforms of order N: c·JN√log N ≤ gates ≤ C_ε·JN(1+log N)^{1/2+ε}, lower bound also with feedback, Zariski limits and errors; same exponent for formal polynomial multiplication | Single and batched transform bounds with the feedback-closure and joint-error lower bounds; also the September 25 paper's DFT theorem | Part: convolution bounds, the intermediate-products remark and the Toeplitz corollary are not stated | `docs/379.md:47` (convolution: Lean upper bound outside Comparator, lower bound unformalized); the remark and the Toeplitz corollary: not stated |
| NearSquareRootMultiplication | One deterministic multitape machine multiplies in n(1+log n)^{1/2+o(1)} worst-case time with O(n) cells | That theorem; also the September 23 paper's bound with κ = 2^{-182} | Part: division, square root and transposition are not stated | `docs/379.md:57` (division and square root); transposition: not stated |
| LinearProgramming | Strongly polynomial LP for real data: strictly complementary optimal pair, improving ray, or sparse infeasibility certificate; also quadratic programming, complementarity, contractions, games | One fixed rational RAM program each for feasibility and optimization; polynomial step and bit-length bounds; optimum certificate with equal primal and dual values | Narrower: rational data only, no strict complementarity. Part: the further results are not stated | Rational scope: `docs/380.md:10`, `12`; `LINP/README.md:11`; `CC/LinearProgramming.lean:3`. Strict complementarity and the further results: not stated |
| VPVNP | Border circuits for an explicit VNP family f_n need exp(Ω((log n)^{5/4})) gates over every field, hence VP ≠ VNP; same bound for Hamiltonian cycle, permanent, determinantal complexity | VP ≠ VNP for exact circuits over every field | Narrower: no rate, no border version, no explicit family, no corollary | Only the word "exact": `VPNP/README.md:13`; `docs/379.md:82`; `CC/VPVNP.lean:3`. The rate at `docs/379.md:39` (Lean, outside Comparator) is for exact circuits and the signed family P⋆_n, not for border circuits or f_n |
| ArithmeticHierarchy | VF ⊊ VBP ⊊ VP ⊊ VNP over every field, witnessed by paths, trees and grids with degree-component border lower bounds; determinant bound; classification of graph families | The three strict inclusions for the exact classes | Narrower: no witnesses, rates, border version, determinant bound or classification | `docs/379.md:29` (Comparator has the exact classes; grid rate unformalized; grid border bound in Lean outside Comparator); `HIER/README.md:11`. Tree and path rates, determinant bound, classification: not stated |
| Sunflower | For r ≥ 3, more than B_r^k distinct sets of size at most k contain an r-sunflower, with B_r explicit | For r ≥ 3, some natural C_r ≥ 1 with bound C_r^k for distinct k-element sets | Narrower: no explicit base (at most k against exactly k is equivalent by the paper's padding remark) | `docs/379.md:73`, `75`; `SUNF/README.md:11` |
| MatrixExponent | ω_F = 9/4 over every field, for circuits that may divide; at least ⌈n^{9/4}/2⌉ multiplication or division gates at each n ≥ 2; border and asymptotic rank results; 1/2 ≤ α_F ≤ 2/3 | For division-free circuits: ω = 9/4, α = 1/2, and a closed formula for every rectangular exponent | Stronger: exact α and all rectangular exponents, for division-free circuits. Narrower: square lower bound only against division-free circuits; no per-size bound; no rank results | Model and values: `docs/107.md:12`, `14-18`; `docs/379.md:61-67`; `MATX/README.md:11`. Per-size bound unformalized and division case in Lean outside Comparator: `docs/379.md:69`. Rank results, and that the paper only bounds α_F: not stated |
| MultitapeWeakETH | Under Weak ETH, every exact deterministic multitape multiplier needs c·n√log n steps on some input at each large n; the infimum of achievable exponents is 1/2 | Under a Weak ETH for multitape machines: the same bound for the low n bits, also for randomized, approximate and nondeterministic machines; the exponent 1/2 as a greatest lower bound | Stronger | `docs/379.md:53`, `55`; `docs/109.md:12`, `14`; `CC/MultitapeWeakETH.lean:5-13` |
