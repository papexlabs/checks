# Break attempts, round two, 10 December 2026

The second round of the pilot in [`break-2026-12-09/`](../break-2026-12-09/README.md). For seven AI-assisted
claims on Erdős problems listed on [papex.org/ai-claims](https://papex.org/ai-claims) that already have a
re-run record in this repository, we tried a few cheap ways to break each one: compare its Lean statement
with the statement in `google-deepmind/formal-conjectures` and with the problem's wording on
erdosproblems.com, ask the Lean kernel about definitions and edge cases, compare records of the same claim
with each other, recompute a definition outside the kernel. The seven were picked because formal-conjectures
has a statement for each problem. This folder holds the programs, what they printed, and this table. It ran
on one laptop on 9 and 10 December 2026 (UTC) and was published on 10 December 2026.

Result words:

- **Held**: the attempt could have gone against the claim, and did not.
- **Broke**: the attempt went against the claim. There is no such row.
- **Could not run**: the attempt could not be carried out, or it was carried out and turned out to have
  no power: no result it could have given would have gone against the claim. The reason is in the row.

All seven claims have a formal proof that a Lean kernel accepted in our earlier re-run. An attempt
here therefore cannot make the proved Lean statement false. What it can find is a statement that is not
the one its source asks for, a definition that does not define the intended object, a hypothesis
that makes the statement empty, or a difference between two records of the same claim. "Held" says
nothing beyond the one attempt.

Nothing here is a review. No proof was checked step by step. Of the proof files we read statements,
definitions and the names of a few lemmas, and used some of the claims' own compiled lemmas inside our
check files; the rows and the check files say where.

"Decided by" says who gave the answer: a program of ours, the Lean kernel, a Lean evaluation (compiled
Lean code, which is not the kernel), or a reading (an AI-assisted comparison of two texts, which a person
can repeat). The programs and the Lean check files were written with an AI model (Claude) and run by
Papex Labs. Before publication, separate AI passes (same model family) read these tables against the
programs and their output, three times in all; rows were relabelled, rewritten and added after the first two,
and relabelled and rewritten again after the third. The changes made after the third were read once more.

55 attempts: 40 Held, 0 Broke, 15 Could not run. Of the 40 Held, 17 were decided by the Lean
kernel, 11 by a program (two of them with a Lean evaluation) and 12 by a reading (one of them together
with the kernel). The row under "Records" applies to all three claims of section 5; counted once for each
claim it applies to, that is 57: 42 Held, 0 Broke, 15 Could not run.

## What the round found

- No attempt went against a claim.
- For four of the seven claims the statement in formal-conjectures is not independent of the claim. For
  Erdős 183, 146 and 180 it was written from the claim, after it (section 5). For Erdős 619 the claimant
  added it himself, two days after his repository's first commit (section 1). A match with such a text
  shows only that two texts of one origin agree, so those rows are "Could not run", and the independent
  source for these four is the problem's wording on erdosproblems.com.
- For Erdős 367 the claim's five theorems are in formal-conjectures only in the claimant's own open pull
  request; the definitions they use are on main and were written by others (section 3). For Erdős 824 and
  583 the upstream files were added by others before the claims' repositories existed. In round one the only
  rows against formal-conjectures were those of Erdős 488, and that file (added on 2025-06-02) is older
  than both claims.
- Two gaps were in Papex's own listings, not in a claim. The page of the Erdős 367 claim quotes the
  README of 2 December (five theorems), while its proof link, its newest pinned commit and its Palomar
  entry have covered four of them since 5 December, when the claimant moved the abc theorem to its own
  repository (section 3); a dated note saying so was added to that page on 10 December 2026. The page of
  the Erdős 824 claim did not link its Palomar entry (section 2); it has linked it since 10 December 2026.

## Files

```
erdos-619/           compare.py, Attack.lean, AttackIsHR.lean, fetch.sh
erdos-824/           compare.py, Attack.lean, fetch.sh
erdos-367/           compare.py, abc_compare.py, exponents.py, Attack.lean, EvalB.lean, b2.py, EvalB3.lean, b3.py, fetch.sh
erdos-583/           compare.py, Attack.lean, fetch.sh
erdos-183/           compare.py, threshold.py, Attack183.lean, Control183.lean, run-lean.sh, fetch.sh
erdos-146/           compare.py, Attack146.lean, Control146.lean, run-lean.sh, fetch.sh
erdos-180/           compare.py, Attack180.lean, Control180.lean, run-lean.sh, fetch.sh
  out/               in each folder: what the programs and the Lean kernel printed, unedited except that a local
                     folder name is removed from Lean's messages
run-attack.sh        sections 1 to 4: copies a check file into a built project and runs `lake env lean` on it
upstream-history.sh, issues.sh, out/
                     section 5: the history of the three upstream files, pull request #4715 and the three issues
```

Each `fetch.sh` fetches the statement files at the commits used into `src/` in its folder; the `compare`
programs read them from there. A Lean check file is checked with `lake env lean <file>` from inside the
claim's project, built at the commit named in its section; each file's header says which project. The source
repositories, the papers, the Palomar entries and the OEIS tables are not copied here; the scripts or the
text below say where each was fetched from.

## 1. Erdős problem 619 — h₄ of triangle-free graphs (Kuhn; disproof)

Repository `nick-kuhn/erdos-619` @ `7f65718b8c10` (Lean v4.28.0, Mathlib v4.28.0; built here with `lake build Challenge Solution`).
Upstream statement: `google-deepmind/formal-conjectures`, `FormalConjectures/ErdosProblems/619.lean`, main at `39ed5487` (2026-12-09 14:54 UTC);
that file last changed on 2026-10-29 (`d9f6ffa8`, a linter option only); its statement last changed on 2026-10-14 (`7db2ea3b`, from `answer(False) ↔ X` to `¬ X`).
Upstream asks whether there is a c > 0 such that every connected triangle-free graph on n vertices can be brought to diameter at most 4,
staying triangle-free, by adding fewer than (1 − c)·n edges. The claim says no. Its Lean has two targets: `erdos_619_solution` (its own `IsHR`
form on `Fin n`) and `erdos_619_fc_solution` (the formal-conjectures form).

**The upstream statement is not independent of the claim.** The claimant added the upstream file himself (pull request #4255, opened 2026-06-12,
merged 06-13; his repository's first commit is dated 2026-06-10), then marked it solved and linked his proof (#4263), and linked a copy of the proof inside formal-conjectures (#4267). The pull request
says the file was drafted with an AI model from the problem's wording on erdosproblems.com and reviewed by him. The change of form on 2026-10-14
(`7db2ea3b`) was made by a maintainer. So a match with upstream shows that two texts of the claimant agree. The independent source is the
problem's wording on erdosproblems.com (the two prose rows).

| Attempt | Result | Decided by | What happened |
| --- | --- | --- | --- |
| Source statement, text | Could not run | program (`erdos-619/compare.py`) | Carried out, no power: the upstream file was added by the claimant (pull request #4255), so a match shows only that his two texts agree. The second target, `erdos_619_fc_solution`, has the type `False ↔ X`, defined in the claim's `Erdos/FC.lean`. After comments and all white space are removed, X is the same text as in all three upstream forms of the theorem: `answer(sorry) ↔ X` (original, `1a9fbeeb`), `answer(False) ↔ X` (marked solved, `0e4ee7af`) and `¬ X` (main). The definition `minNewEdges` is the same text as on upstream main and in the original form. Mapping: `answer(False)` stands for the proposition `False`. |
| Upstream record | Held | Lean kernel (`erdos-619/Attack.lean`) | `U` is the upstream statement on main (the form a maintainer gave it on 2026-10-14), pasted, with its own copy of `minNewEdges`. The kernel accepts the claim's compiled theorem as a proof of `U` (`claim_gives_U`; the term only uses the `←` direction of the claim's `↔`). Our copy of `minNewEdges` and the claim's are the same by `rfl`. Control: the same term offered for diameter 5 instead of 4 is refused. So upstream's statement on main follows from the claim's compiled theorem. This is not a check against the source problem. |
| The claim's `IsHR` target | Could not run | Lean kernel (`erdos-619/AttackIsHR.lean`) | Carried out, no power: the claim's own `Solution.lean` already proves this bridge (`erdos_619_conjecture_of_fc`, lines 5854–5863) and builds `erdos_619_fc_solution` from `erdos_619_solution` through it, all compiled in our build, so our version could only have failed through an error of ours. What it shows: `erdos_619_solution : Erdos.Problem619.erdos_619` is the negation of "∃ c > 0, for every n, every connected triangle-free G on `Fin n` and every m with `IsHR 4 G m`, m < (1 − c)·n"; `IsHR 4 G m` forces upstream's `minNewEdges 4 G = m` (`isHR_gives_minNewEdges`, `count_same`), and the kernel accepts `isHR_target_gives_U : erdos_619 → U`, written against the pasted upstream text. The converse was not attempted. Control: the lemma offered with m + 1 is refused. |
| Empty set in the definition | Held | Lean kernel (`junk_value_is_zero`, `junk_graph_is_no_counterexample`) | `minNewEdges` is `sInf` of a set of numbers; for a graph with no triangle-free supergraph of diameter ≤ 4 that set is empty and the value is 0. Shown: such a graph meets the conjectured bound for every c < 1, so it can never serve as one of the counterexamples the disproof needs. A junk value here could only help the conjecture. No connected triangle-free graph is in this case at all: such a graph extends to a triangle-free graph of diameter at most 3 (Erdős–Gyárfás–Ruszinkó; upstream states this as `add_edges_diam_three` and says so in the docstring of `minNewEdges`), so the junk value is never reached by the graphs the statement ranges over. |
| Number types | Held | Lean kernel (`U_unfolded`) | The bound is compared in the real numbers (the edge count is cast to ℝ; no rounding), and the diameter is `ediam`, compared in ℕ∞. A comparison in ℕ would have changed the question. |
| "Diameter r" in the prose | Held | reading | erdosproblems.com/619 says "so that it has diameter r"; the Lean says diameter at most r. With "exactly r" fewer supergraphs qualify, so its h is at least the Lean h. A lower bound for the Lean h is a lower bound under that reading too. |
| The class of graphs in the prose | Held | reading | The page's last sentence says "if G is a connected graph" without "triangle-free"; h is defined for triangle-free graphs only. Upstream and the claim require both `G.Connected` and `G.CliqueFree 3`. The Lean class is not wider than the prose's, so the claim's counterexamples, which are connected and triangle-free, count under either reading. A statement without `G.Connected` would have had a trivial counterexample: the graph on n vertices with no edges needs at least n − 1 new edges. |
| Upstream's link to the proof | Held | program (`erdos-619/compare.py`) | Upstream main links the proof at `nick-kuhn/erdos-619` commit `7f65718b8c10`, `Solution.lean` line 5869. That link was added by the claimant when he marked the problem solved (#4263). It is the commit Papex's record pins, and the line is `theorem erdos_619_fc_solution`. Upstream also links a copy of a proof inside formal-conjectures at `b8c7a76f`, which we did not compare. |
| Counterexample, counted again | Could not run | — | The proof names no graph. Its core graph comes from an expected-value count over sparse random graphs (README, `sketch.md`), so there is nothing to count again. |

## 2. Erdős problem 824 — coprime pairs with equal σ (Li and Zhuang; partial, conditional)

Repository `daizisheng/erdos-824` @ `b4b7099bb8ab`, folder `lean/` (Lean v4.35.0-rc2, Mathlib `065356127b1d`; built here). Paper: arXiv:2610.15674 v1 and `paper/erdos824.tex` at the same commit.
Upstream statement: `FormalConjectures/ErdosProblems/824.lean`, main at `39ed5487` (2026-12-09 14:54 UTC); that file last changed on 2026-10-29 (`d9f6ffa8`).
It was added by a third party (pull request #6795, opened 2026-10-02), before this claim's repository existed (created 2026-10-07).
Upstream asks whether h(x) > x^(2−ε) for every ε > 0 and all large x, where h(x) counts coprime pairs a < b < x with σ(a) = σ(b).
Upstream has marked `erdos_824` solved since 2026-10-20 (pull request #7315, `d8dc2544`), with a `formal_proof` link to another repository,
`cadamcat/equal-divisor-sums-lean4` @ `62803937` (`Erdos824/Theorem.lean`); upstream's `erdos_824` is stated without a hypothesis like A⁺.
The pull request says of that Lean proof that it "formalizes both papers" (this claim's and OpenAI's preprint) and that the step this claim's paper
states conditionally on OpenAI's argument "is proved". That repository was not read or built here. Papex's page of this claim carries a row on that pull request.
The claim's Lean theorem states: the upstream bound follows from Hypothesis A⁺ (enough primes p ≤ 5y with p + 1 free of prime factors above y^δ).

| Attempt | Result | Decided by | What happened |
| --- | --- | --- | --- |
| Source statement, text | Held | program (`erdos-824/compare.py`) | The claim's theorem is the upstream statement with one added hypothesis `H : SmoothSuccessorHypWeak`, once "∃ X : ℝ, ∀ x : ℕ, X ≤ x →" is read as "∀ᶠ x : ℕ in atTop" and the namespace is dropped. The two definitions of h are the same text after renaming `Nat.Coprime p.1 p.2`, `ArithmeticFunction.sigma 1` and `fun (a, b)`. |
| Source statement, kernel | Held | Lean kernel (`erdos-824/Attack.lean`) | `U` and upstream's h are pasted. The two h are the same by `rfl`. A short proof of ours (`conclusion_same`) shows the claim's conclusion is equivalent to `U`; with the claim's compiled theorem the kernel then accepts "A⁺ (weak form) → U", and with the claim's own lemma also "A⁺ (interval form) → U". Control: exponent 2 + ε instead of 2 − ε is refused. The claim's Lean theorem states `U` under A⁺, not `U` itself. |
| Hypothesis A⁺ against its sources | Held | reading | Lean (`SmoothSuccessorHypWeak`) and the paper's Definition 1.2 say the same: for 0 < δ < 1/4 and η > 0, for all large real y, at least y^(1−η) primes p ≤ 5y have every prime factor of p + 1 at most y^δ. (The paper asks y₀ ≥ 1, the Lean any real y₀; the same, since y₀ can be raised.) The arXiv abstract says "for every fixed δ > 0"; the Lean asks δ < 1/4 only, which is the same, since the condition for one δ gives it for every larger δ. The hypothesis says nothing about σ, h or pairs, so it does not contain the conclusion. (Our attempt to restate it in the kernel by `Iff.rfl` failed to elaborate on our side, a missing decidability instance in our own text, and was removed; this row is reading only.) It is the p + 1 form of Theorem 1.2 of the unrefereed OpenAI preprint "WD" (stated there for p − 1 in (2x, 5x]). |
| Is A⁺ true | Could not run | — | Not settled here. The paper says A⁺ follows if WD's argument is correct with a change of sign; that step is not in this claim's Lean. Pull request #7315 (header above) says another repository proves it in Lean; that repository was not read here. A statement about all large y cannot be settled by a finite count. Its edge values do not make it false by accident: y₀ is chosen by whoever establishes A⁺, so negative y, `⌊5y⌋₊` near 0 and `y^δ` for y < 0 never enter. |
| The claim's sentence against the Lean | Held | reading | Title: "… assuming smooth shifted primes" — matches. Quoted sentence: "Consequently h(x) = x^(2−o(1)), conditionally on the correctness of that preprint". The Lean has only A⁺ ⇒ the lower bound. The step "WD correct ⇒ A⁺" and the squarefree addendum are not in the Lean; the README, `formalization.yaml` and the paper say so. The upper bound h(x) < x², which the paper calls trivial, is not formalized either. |
| Palomar's entry | Held | program (`erdos-824/compare.py`) | The Palomar registry has PALOMAR-2026-10-11-000021 v1 for this repository: same commit `b4b7099bb8ab`, folder `lean/`, theorem `Palomar824.main_result`; its Challenge and Solution sha256 equal ours (`9d07acb8…`, `8fe668b1…`). Palomar's automated review: outcome "neutral". Papex's listing of this claim did not link this entry when the attempt ran; the link was added on 2026-12-10. |

## 3. Erdős problem 367 — products of r-full parts (mnn31; partial)

Repository `mnn31/erdos-367-palomar` @ `9f8decc54a5d` (Lean v4.35.0-rc2, Mathlib v4.35.0-rc2; built here).
Upstream statement: `FormalConjectures/ErdosProblems/367.lean` and `FormalConjectures/Wikipedia/ABC.lean`, main at `39ed5487` (2026-12-09 14:54 UTC); 367.lean last changed on 2026-10-29 (`d9f6ffa8`).
367.lean was added by a third party (pull request #2771, merged 2026-08-20); this claim's repository was created on 2026-12-02.
The claim's five statements are not on upstream main. They are in formal-conjectures pull request #8897, which the claimant opened himself on 2026-12-01 (open, not merged; head `0c270856` of 2026-12-09).
Since 2026-12-05 the abc theorem is also in a separate repository of the claimant, `mnn31/erdos-367-abc-palomar` @ `5bedfdfb8b`.

| Attempt | Result | Decided by | What happened |
| --- | --- | --- | --- |
| Statements against formal-conjectures, text | Held | program (`erdos-367/compare.py`) | `B` and `radical` are the same text as on upstream main, and the body of `ABC.abcConjecture` is the statement of upstream's `ABC.abc` with its two binders written as "∀ ε : ℝ, 0 < ε →"; those three were written by others before the claim. None of the claim's five theorems is on upstream main. They are the same text as in PR #8897's head, once the PR's `type_of% ABC.abc` is read as the claim's `ABC.abcConjecture`, but that pull request is the claimant's own, so that match has no power. The README links main's 367.lean, which does not contain the five; the header of `Challenge.lean` names PR #8897, where they are. |
| Statements against formal-conjectures, kernel | Held | Lean kernel (`erdos-367/Attack.lean`) | Upstream `B`, `radical`, the type of `ABC.abc` and `higher_full_parts` are pasted. `B` is the claim's by `rfl`; `ABC.abcConjecture` is upstream's abc statement by `Iff.rfl`. The kernel accepts the claim's compiled theorems at their stated types written with upstream's `B` and abc. With a short proof of ours (`even_gives_upstream_for_even_r`) the kernel accepts upstream's `higher_full_parts` (marked solved upstream, with a proof elsewhere) from the even-r theorem, for every even r ≥ 4. We did not write that derivation for odd r ≥ 3; the odd theorems have the form "frequently ≥ n^(θ−ε)" with θ > 1, from which it should follow by a longer argument. Control: the even theorem offered for ε < 2/(r − 1) is refused. |
| Palomar's entry | Held | program (`erdos-367/compare.py`) | Palomar entry PALOMAR-2026-12-09-000004 v1 is on commit `bcf9ae18be` (2026-12-05), four commits after `9f8decc` (2026-12-02), the commit of our re-run and of this claim's quote. Its Challenge (sha256 `0368ec0e…`, against `a477fb92…` at `9f8decc`) has the four lower-bound theorems and `B` with the same text as at `9f8decc`. The abc theorem is not in it, and the entry's abstract says so ("that conditional upper bound is not part of this entry"). The claimant moved it to a separate repository, `mnn31/erdos-367-abc-palomar` @ `5bedfdfb8b`, and said so in the README and the commit message; Palomar has no entry for that repository. The gap is in Papex's own listing: it pairs the full quote (with the abc sentence) with a newest pinned commit at `bcf9ae1`, a `blob/HEAD` proof link and this Palomar entry, all of which cover the four lower bounds only. Papex added a dated note saying so to the listing on 2026-12-10. |
| The abc theorem in its new repository | Held | program (`erdos-367/abc_compare.py`) | `mnn31/erdos-367-abc-palomar` @ `5bedfdfb8b` has one theorem, `higher_full_parts_abc_two`. After comments and white space are removed, it and the definitions it uses (`B`, `ABC.radical`, `ABC.abcConjecture`) are the same text as at `9f8decc`. The two Challenge files differ as files (sha256 `85f44c5b…` against `a477fb92…`), since the new one holds only this theorem. Not built here. |
| The claim's sentence against the Lean | Held | reading | Quote: for every k ≥ 2 infinitely many n with ∏ B_r(m) ≥ n^(θ − ε), θ = r/(r−1) for even r, 3/2 for r = 3, 5/4 for r = 5, 1 + (r² + 1)/(r(r² − r + 1)) for odd r ≥ 5; under abc no exponent above r/(r−1) for k = 2. The Lean has the same constants, the same k ≥ 2, the order "for every ε > 0, frequently in n". The even-r theorem is in a stronger form (the ratio to n^(1+ε) is unbounded for every ε < 1/(r−1)). "Even r" includes r = 2, which is the classical case of the main question, not a new one; the README at `bcf9ae1` says so. |
| Lower bounds against the abc bound | Could not run | program (`erdos-367/exponents.py`) | Carried out, no power: cap − odd formula = 1/((r−1)·r·(r²−r+1)) > 0 for every r, so the comparison could only come out one way, and the other outcome would not have gone against the claim (it would have been a Lean refutation of abc). It does check the quote's word "exactly" for even r, r = 3 and r = 5: no lower exponent in the claim's theorems exceeds r/(r−1) for r from 2 to 5000, and they are equal in those cases. |
| Definition B against OEIS (r = 2) | Held | Lean evaluation + program (`erdos-367/EvalB.lean`, `b2.py`) | The claim's `B 2 n`, evaluated by Lean (compiled code, not the kernel) for n = 1 … 3000, equals OEIS A057521 (powerful part of n) term by term. A wrong exponent or a strict comparison in the definition would have shown at n = 4 or 8. |
| Definition B for r = 3 and r = 4 | Held | Lean evaluation + program (`erdos-367/EvalB3.lean`, `b3.py`) | `B 3 n` for n = 1 … 3000 equals OEIS A360540 (cubefull part of n, the largest cubefull divisor) term by term, 0 mismatches. `B 4 n` for n = 1 … 3000 equals the 4-full part computed in `b3.py` by trial division, 0 mismatches (no OEIS sequence for it was found). A comparison `r < a` instead of `r ≤ a` would have shown at n = 8 (r = 3) and n = 16 (r = 4). |
| Edge values in the statements | Held | reading | `1/((r : ℝ) − 1)` is only used with r ≥ 2, so there is no division by 0. The even theorem's limsup is taken in `EReal` (`.toEReal`), where an unbounded sequence has limsup ⊤ (in ℝ, Lean's limsup of an unbounded sequence is a junk value); the other theorems use `∃ᶠ` with no limsup. The value at n = 0 (division by 0 = 0) is a single point and does not affect a limsup or a limit. |

## 4. Erdős problem 583 — Gallai's path decomposition (Shaik; partial)

Repository `shaikidris/gallai-two-exception` @ `5f4130a2e14b` (Lean v4.35.0-rc3, Mathlib `c55e6e786f49`; built here with `lake build Challenge Solution`). Paper: Zenodo 10.5281/zenodo.23134427 (not read in this round).
Upstream statement: `FormalConjectures/ErdosProblems/583.lean`, main at `39ed5487` (2026-12-09 14:54 UTC); that file last changed on 2026-09-18 (`6fbb54f2`).
It was added by a third party (pull request #5229, opened 2026-08-31), before this claim's repository existed (created 2026-10-03).
Upstream: every connected graph on n vertices splits into at most ⌈n/2⌉ edge-disjoint paths. The claim's Lean theorem `ceiling_bound` states this when at most two
even-degree vertices have more than three even-degree neighbours; the other theorems are endpoint statements.

| Attempt | Result | Decided by | What happened |
| --- | --- | --- | --- |
| Source statement, text | Held | program (`erdos-583/compare.py`) | The texts cannot be equal: the claim uses its own path decomposition (an indexed family of nonempty simple paths, every edge in exactly one) where upstream uses a finite set of path subgraphs with pairwise disjoint edge sets covering all edges, and writes the budget as `(card V + 1) / 2` in ℕ where upstream has `⌈card V / 2⌉₊` in ℚ. The only added hypothesis in `ceiling_bound` is the count "at most two even vertices with more than three even neighbours". |
| Source statement, kernel | Held | Lean kernel (`erdos-583/Attack.lean`) | Upstream's `IsPathSubgraph`, `IsDecomposition` and conclusion are pasted. Short lemmas of ours, accepted by the kernel: the two budgets are equal for every n (`ceil_half`); a decomposition of the claim's kind gives one of upstream's kind with at most as many members. With them the kernel accepts upstream's `erdos_583` from the claim's compiled `ceiling_bound` for every connected graph that meets its count hypothesis (`ceiling_bound_gives_U`). Control: the budget lemma offered for the floor n/2 is refused. Graphs with three or more such vertices are not covered. |
| The claim's sentence against the Lean | Held | Lean kernel (`quote_each_of_h_and_x`) | Quote: "for each of h and x there is an edge partition into at most ⌈n/2⌉ simple paths, at least two of which end at that vertex". `prescribed_endpoint` has one hypothesis the quote lacks, 0 < deg h; it follows from connectedness and h ≠ x (our lemma `degree_pos`, accepted by the kernel). A path of the claim's kind never starts and ends at the same vertex (our lemma `start_ne_finish`, accepted by the kernel), so an endpoint count of 2 means two different paths. With h and x swapped the theorem gives the statement for x. |
| Even-neighbour degree | Held | reading | `eDegree G v` counts the neighbours of v of even degree. For an even vertex that is its degree in F, the graph induced by the even-degree vertices, as in the quote. The count hypothesis counts even vertices with `eDegree` > 3. |
| Hypotheses can be met | Held | Lean kernel (`bowtie_facts`) | The bow-tie (two triangles sharing one vertex) meets all hypotheses of `prescribed_endpoint` with h the shared vertex, which has four even neighbours; checked by `decide`, and the theorem applies to it. This shows only that the hypotheses are not empty; the bow-tie has maximum degree 4, a case already covered by Bonamy and Perrett. |
| Palomar's entry | Held | program (`erdos-583/compare.py`) | Palomar entry PALOMAR-2026-10-04-000006 v1 is on our commit `5f4130a2e14b`, with the same four theorem names; its Challenge and Solution sha256 equal ours (`6af2ab71…`, `393cbfca…`). Automated review: outcome "neutral". |
| The paper | Could not run | — | Not read in this round. The claim's quoted sentence was compared instead (row above). |

## 5. Erdős problems 183, 146 and 180 — three claims in one repository (OpenAI, "Ten advances")

Repository `openai/ten-proofs` @ `94bc0feb6a9f` (Lean v4.32.0, Mathlib `81a5d257`). It is the repository's only
commit, and `main` was still this commit on 2026-12-10. Built here: the two modules the rows use,
`MulticolorTriangleRamsey` and `CompactnessAndDegeneracy`, compiled. The rest of the repository was not built in
this round: the full build was stopped by us, on purpose, before `QuantumParallelRepetition` and `GapCVP` finished.
Comparator was not run in this round.
Upstream statements: `google-deepmind/formal-conjectures`, `FormalConjectures/ErdosProblems/183.lean`, `146.lean`,
`180.lean`, main at `39ed5487` (2026-12-09 14:54 UTC); all three files last changed on 2026-10-29 (`d9f6ffa8`, a
linter change). Upstream uses Lean v4.33.1 and a newer Mathlib; the upstream text was pasted into Lean files and
checked with the claim's own toolchain and Mathlib.

**The upstream statements are not independent of the claims.** All three files were added by pull request #4715,
opened 2026-08-04 18:34 UTC and merged 2026-08-07 07:14 UTC (merge commit `5e96abde`), after the claim (its only
commit is dated 2026-08-02; the issues the PR closes carry comments of 2026-08-01 announcing it). The PR has three
commits: `9ba36f76` (08-04 18:34), statements in its own words but already built from the claim (its names, the
constants 6·e^38 and 1/3, the variant shapes); `08eb22ba` (08-04 18:39), titled "mirror the ten-proofs definitions
exactly", which replaced them; `a2b6dda3` (08-06), which moved the clique-free condition into
FormalConjecturesForMathlib. Its description says "Each FC statement mirrors the linked theorem's own definitions".
The files were edited after that (history in `out/upstream-history.txt`); the kernel rows use the text on main. So a match with upstream shows only that upstream copied the claim
faithfully. The independent source is the problem's wording on erdosproblems.com. The same wording is quoted in the
formal-conjectures issues #409 (183), #382 (146) and #407 (180), opened 2025-07-15/16, a year before the claim;
#407 and #409 were never edited, #382 was edited once on 2026-08-04, changing only "Status: open" to "Status:
solved" (`out/issues.txt`; GitHub's count of 2 there includes the original text).

Controls. Each kernel file has a control file. Its opening examples are statements of a visibly different type from
the claim's theorem (a changed constant, exponent, conclusion or hypothesis; not all of them false); Lean refused
each one with a type mismatch. That shows only that a theorem is not accepted for a visibly different type. Each
control file also pastes the upstream definitions under new names with one detail changed (183: a
monochromatic K4 instead of a triangle; 146: `≤ r + 1` instead of `≤ r` in the degeneracy definition; 180: `Free`
read the other way round), and offers the claim's theorem for it. Lean refused all three with a type mismatch.
That is the step the "accepted by unfolding only" rows rely on, so an acceptance there is not automatic. It does
not show that every possible one-detail change would be refused.

### Erdős 183 — multicolour triangle Ramsey numbers (proof)

Claim: R(3;k)^(1/k) → ∞; the paper's abstract (item 9) says R_k(3) grows as k^Θ(k). Upstream has two theorems,
`erdos_183` (the limit is infinite) and `erdos_183.variants.explicit_lower_bound`; both carry a `formal_proof` link
to this commit.

| Attempt | Result | Decided by | What happened |
| --- | --- | --- | --- |
| Source statement, text | Could not run | program (`erdos-183/compare.py`) | Carried out, no power: the upstream file was written from this claim (PR #4715), so a match shows only that the copy is faithful. After two renamings the statements and definitions match. |
| Upstream record | Held | Lean kernel (`erdos-183/Attack183.lean`) | Upstream definitions and both statements pasted. The upstream number equals the claim's by `rfl`; the kernel accepts the claim's `erdos_183` as upstream `erdos_183`, and the left conjunct of `erdos_problem_183_explicit` as the upstream variant. So upstream's linked statements follow from the claim's compiled theorems, the headline as the same statement to the kernel. This is not a check against the source problem. |
| Against the problem's wording | Held | reading | erdosproblems.com/183 (the same text as issue #409 of 2025-07-16): "the minimal n such that if the edges of K_n are coloured with k colours then there must exist a monochromatic triangle. Determine lim R(3;k)^(1/k)." Lean: the least n such that every labelling of the edges of the complete graph on n vertices by k colours has a colour class with a 3-clique; `erdos_183` states that the k-th root tends to +∞. Same object; the Lean states the answer "the limit is infinite". |
| The Θ sentence | Held | reading (paper, item 9, against the Lean theorem) | The paper says k^Θ(k). The repository has a kernel-accepted theorem `triangleRamseyNumber_log_isTheta`, log R(3;k) =Θ(k log k), which is the k^Θ(k) statement; it was already in the Comparator list of the 2 Dec re-run, and `claim_theta` only restates it with the upstream number. The upper half is the classical one (`triangleRamseyNumber_factorial_upper`: R(3;k) ≤ 4·k!). Had the Lean had only the lower half, the paper's sentence would go beyond what is formalised. |
| Number types | Held | Lean kernel (`V_unfolded`) | In the explicit bound, 1/3 is real division and `k ^ (1/3)` a real power (the cube root); with whole-number division 1/3 would be 0 and the bound much weaker than k^((1/3−o(1))k). The `1/k` of the main theorem is also real, but that half has no power: with whole-number division the main theorem would be false, and the kernel could not have accepted it. |
| The site's k^((1/3−o(1))k) | Held | reading | erdosproblems.com/183 reports the result as R(3;k) ≥ k^((1/3−o(1))k). The claim's kernel-accepted `triangleRamseyNumber_log_sharp_coefficients` states: for every ε > 0, for all large k, (1/3 − ε)·k·log k ≤ log R(3;k) ≤ (1 + ε)·k·log k. Its lower half is exactly k^((1/3−o(1))k). A different coefficient or a reversed inequality would have shown here. The site's sentence reports the claimant's result, so this is a check between two records, not against the problem. |
| sInf of an empty set | Could not run | Lean kernel (`set_nonempty`) | Carried out, no power. `sInf ∅ = 0` in ℕ, so an empty set would give the junk value 0. The set is non-empty for every k (the claim's lemma `exists_forcesMonochromaticTriangle`), but a 0 value for large k would already have contradicted the kernel-accepted theorems. |
| Small values | Could not run | Lean kernel (`R1_le`, `R1_ge`, `R2_le`, `R2_ge`) | Carried out, no power. With the upstream definition, R(3;1) = 3 and 6 ≤ R(3;2) ≤ 7 (lower bound by the pentagon colouring; upper bounds from the claim's lemma `triangleRamseyNumber_succ_le`). The known R(3;2) = 6 was not reached. A definition error small enough to survive the claim's own bounds would not change growth like k^Θ(k), so no outcome here could have gone against the claim. |
| Size of the explicit bound | Could not run | program (`erdos-183/threshold.py`) | Carried out, no power. The bound ((k^(1/3))/(6·e^38·log k))^k is a positive number below 1 for every 2 ≤ k < 1.6828·10^58, so up to there it says no more than R(3;k) ≥ 1, less than the trivial R(3;k) ≥ 3. It is an asymptotic bound; neither the claim nor upstream says otherwise. |

### Erdős 146 — degeneracy conjecture (disproof)

Claim: the conjecture "H bipartite and r-degenerate ⇒ ex(n;H) ≪ n^(2−1/r)" is false. Upstream states the answer
already negated: `erdos_146 : ¬ ∀ r q H, ...`; below, U is the part after `¬`. Upstream also has
`erdos_146.variants.two_degenerate_counterexample`; only the variant carries the `formal_proof` link.

| Attempt | Result | Decided by | What happened |
| --- | --- | --- | --- |
| Source statement, text | Could not run | program (`erdos-146/compare.py`) | Carried out, no power: the upstream file was written from this claim (PR #4715), so a match shows only that the copy is faithful. After three renamings the only difference is the exponent constant, `((2:ℕ):ℝ)` in the claim and `(2:ℝ)` upstream; the claim's counterexample theorem is the upstream variant with one extra conjunct (in every 2-colouring, both sides have a vertex of degree > 2). |
| Upstream record | Held | Lean kernel (`erdos-146/Attack146.lean`) | Upstream helper and statements pasted. The kernel accepts the claim's `not_erdos_146` as `¬ U` by unfolding only, so the two ways of writing 2 are the same real number; the upstream variant follows from `twoDegenerateExtremalCounterexample` by dropping the extra conjunct (a three-line proof of ours). So upstream's statements, including the headline `erdos_146` that carries no `formal_proof` link, follow from the claim's compiled theorems (the headline by unfolding only). This is not a check against the source problem. |
| Against the problem's wording | Held | reading | erdosproblems.com/146 (the same text as issue #382 of 2025-07-15): "If H is bipartite and is r-degenerate, that is, every induced subgraph of H has minimum degree ≤ r, then ex(n;H) ≪ n^(2−1/r)." Lean: every non-empty vertex set has a vertex with at most r neighbours inside it (the same for finite graphs), `IsBigO` at infinity, r > 0. The counterexample is r = 2 with ex(n;H) ≥ c·n^(3/2+ε) for all large n; that is also the result erdosproblems.com attributes to OpenAI ("ex(n;H) ≫ n^(3/2+c)"), which is the claimant's own result, not an independent source. |
| Degeneracy on a known graph | Held | Lean kernel (`K33_*`) | With the upstream definition, K_{3,3} (bipartite, 3-regular) is 3-degenerate and not 2-degenerate. A plausible mistake (`≥` for `≤`, or `∃ s` for `∀ s`) would let K_{3,3} count as 2-degenerate. Being regular, K_{3,3} cannot separate "every subset" from "the whole graph"; the next row does. |
| Degeneracy: every subset, not only the whole graph | Held | Lean kernel (`K33p_*`) | With the claim's own `IsDegenerate`: K_{3,3} plus one pendant vertex has a vertex of degree 1 (so the whole graph has a vertex with at most 2 neighbours), yet it is not 2-degenerate (the six K_{3,3} vertices form a set where every vertex has 3 neighbours). A definition that looked only at the whole vertex set would have called this graph 2-degenerate, and a witness could then pass for 2-degenerate without being so. |
| Direction of `Free` | Held | Lean kernel (`triangle_free_in_empty`, `empty_not_free_in_triangle`) | Mathlib's `extremalNumber n H` counts graphs G with `H.Free G`. `A.Free B` means "B contains no copy of A": the triangle is free in the empty graph on 5 vertices, and the empty graph on 2 vertices is not free in the triangle. The second test is the one that fixes the direction; the first holds under either reading. Read the other way round, the counted number would be a different one. This is the shared library definition, so it covers the Erdős 180 statement too. |
| Number types and r = 0 | Could not run | Lean kernel (`U_unfolded`) | Carried out, no power. `1/(r:ℝ)` is real division and r > 0 is a hypothesis. With whole-number division the exponent would be 2 for r ≥ 2 (and 1 for r = 1), a statement true for every graph, whose negation the kernel could not have accepted. |
| Empty hypothesis | Could not run | — | No power against a disproof: to refute "for all bipartite r-degenerate H" the claim must exhibit such an H, and the kernel accepted one (connected, bipartite, 2-degenerate). |

### Erdős 180 — compactness conjecture (disproof)

Claim: there is a finite family F of finite graphs with no member G such that ex(n;G) ≪ ex(n;F). Upstream states the
answer already negated: `erdos_180 : ¬ ∀ family, family.Nonempty → IsCyclicFamily family → IsCompactFamily family`;
below, U is the part after `¬`. Upstream also has `erdos_180.variants.counterexample`; only the variant carries the
`formal_proof` link.

| Attempt | Result | Decided by | What happened |
| --- | --- | --- | --- |
| Source statement, text | Could not run | program (`erdos-180/compare.py`) | Carried out, no power: the upstream file was written from this claim (PR #4715, whose description says "An earlier version of this PR wrote the statements independently and got 180 wrong"), so a match shows only that the copy is faithful. After one renaming the definitions match, `familyExtremal` up to one pair of parentheses; the claim's `compactnessCounterexample_bigO` is the upstream variant with a constant c > 0 and three more conjuncts (a uniform lower bound for every member, an O(n^(4/3−1/48)) bound for the family, and ¬ the conjecture). |
| Upstream record | Held | Lean kernel (`erdos-180/Attack180.lean`) | All upstream definitions pasted. Over the claim's own `FiniteGraph`, the kernel accepts the claim's `not_erdos_180` as `¬ U` by unfolding only. With upstream's `FiniteGraph` pasted too (a new structure), `¬ U` and the upstream variant follow from the claim's theorems through a short proof of ours that carries a family across the one-to-one map between the two structures. So upstream's statements follow from the claim's compiled theorems (the headline by unfolding only over the claim's own structure). This is not a check against the source problem. |
| The folklore counterexample | Held | reading, Lean kernel (`claim_gives_Uvar`) | erdosproblems.com/180 asks the question "for every F" (the same text as issue #407 of 2025-07-16) and gives a folklore counterexample: a star and a matching (the star is a tree; the matching is a forest), both with at least two edges; "This conjecture may still hold for all other F." Both statements exclude it by requiring that no member is acyclic. The kernel accepts that every member of the claim's family is connected, bipartite and not acyclic. Had the statement allowed forests, a disproof could have been the folklore one. |
| Family extremal number not bounded | Held | Lean kernel (`familyExtremal_ge`) | If the family extremal number were 0 or bounded because of how it is defined (a sup over a possibly empty set is 0), "not compact" would follow for free. It is not bounded: for every family with no acyclic member, every acyclic graph is family-free, so the star counts and ex(n;F) ≥ n − 1. A junk value of order n would not be excluded by this (the members have ex ≥ c·n^(4/3)). |
| One-member family | Held | Lean kernel (`familyExtremal_singleton`) | For a one-member family, the family extremal number equals Mathlib's `extremalNumber` of that member. A family notion that miscounts already for one member would have shown here; an error that appears only with two or more members would not. |
| The family against the paper | Could not run | — | Not carried out. Of the paper, only item 9 of the abstract (Erdős 183) was read in this round; its family for Erdős 180 and its form of the conjecture were not compared with the Lean. On the Lean side the family is `proposedFamily := {finiteCycle 4, finiteCycle 6} ∪ jQuotients ∪ kQuotients` (`CompactnessAndDegeneracy.lean`, lines 654–656). |

### Records

| Attempt | Result | Decided by | What happened |
| --- | --- | --- | --- |
| Our records against upstream's link | Held | program (`upstream-history.sh`) for upstream and the repository; our records' pin read from our own records (`formalPin` `94bc0feb…`, read 2026-12-09) | Our three records pin commit `94bc0feb6a9f`; upstream's `formal_proof` links pin the same commit; it is the repository's only commit and still its `main`. GitHub gives the repository's creation time as 2026-08-05 21:07 UTC, a day after PR #4715 had pinned this commit (08-04), so the repository was re-created or moved in between; a different commit under the same name would have shown here, and the commit is the same. Our records' "formal proof" link pointed to `blob/main`, not to the commit, when the attempt ran; the three links were pinned to the commit on 2026-12-10. |

## What this round did not look at

- Whether any proof is right beyond what the kernel says. No proof was checked step by step.
- The paper behind the three claims of section 5, apart from item 9 of its abstract (Erdős 183), and the
  paper of the Erdős 583 claim (section 4).
- The converse of the bridge in Erdős 619: whether upstream's statement gives the claim's own `IsHR`
  target (section 1).
- Whether Hypothesis A⁺ of the Erdős 824 claim is true, and the other repository that upstream links for
  Erdős 824 (section 2).
- The odd-r case of the derivation in the Erdős 367 kernel row, and a build of the abc theorem in its new
  repository (section 3).
- Graphs with three or more exceptional vertices in Erdős 583 (section 4): the claim does not cover them.
