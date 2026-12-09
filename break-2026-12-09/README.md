# Break attempts, 9 December 2026

A pilot. For six AI-assisted claims listed on [papex.org/ai-claims](https://papex.org/ai-claims) that
already have a re-run record in this repository, we tried a few cheap ways to break each one: compare
its Lean statement with the source it names, recompute something outside Lean, ask the Lean kernel about
edge cases, read the source at the point where the statement could differ. This folder holds the
programs, what they printed, and this table. It ran on one laptop on 9 December 2026.

Result words:

- **Held**: the attempt could have gone against the claim, and did not.
- **Broke**: the attempt went against the claim. There is no such row.
- **Could not run**: the attempt could not be carried out, or it was carried out and turned out to have
  no power: no result it could have given would have gone against the claim. The reason is in the row.

All six claims have a formal proof that a Lean kernel accepted in our earlier re-run. An attempt
here therefore cannot make the proved Lean statement false. What it can find is a statement that is not
the one its source asks for, a definition that does not define the intended object, a hypothesis
that makes the statement empty, or a difference between two records of the same claim. "Held" says
nothing beyond the one attempt.

Nothing here is a review. No proof was checked step by step. Parts of the proofs were read, only to
take out the fixed numbers they rest on and how the counterexample is picked (section 1) and to see
which axioms they use (section 4).

"Decided by" says who gave the answer: a program of ours, the Lean kernel, or a reading (an AI-assisted
comparison of two texts, which a person can repeat). The programs and the Lean check files were written
with an AI model (Claude) and run by Papex Labs. Before publication a second AI pass (same model family) read
this table against the programs and their output, twice; the text was revised after it.

25 attempts: 13 Held, 0 Broke, 12 Could not run. Six rows of section 1 apply to both Erdős 488 claims;
counted once for each claim they apply to, that is 31: 16 Held, 0 Broke, 15 Could not run.

## Files

```
erdos-488/           compare.py, constants.py, small.c, pairs.py, AttackAlicienn.lean, AttackGessel.lean, run-gessel.sh,
                     fetch.sh (the three statement files at the commits used)
erdos-424/           hof.c, hof2.c, oeis_compare.py
two-disk/            orbit.py, trend.py, floatcheck.py
dest/                Attack.lean
aaronson-ambainis/   poincare.py, Attack.lean
  out/               in each folder: what the programs and the Lean kernel printed, unedited except that a local
                     folder name is removed from Lean's messages
```

A Lean check file is checked with `lake env lean <file>` from inside a claim's project at the commit named
below; each file's header says which project. The source repositories, the papers and the OEIS table are
not copied here; the scripts or the text below say where each was fetched from.

## 1. Erdős problem 488 — two claims (Gessel, disproof; Alicienn, disproof + the case |A| ≤ 2)

Repositories: `carlostoledo1891/erdos-488-lean` @ `d5aaeda332b1` and `Alicienn/erdos-488-lean` @ `96b5360fc220`.
The first is not Declan Gessel's own repository: by its README it is his proof (from his gist
`declangessel/d8e15e5ff1b6c7e99e3d86d7c66f1d08`) laid out for the Palomar registry by a third party, and it
calls itself "a draft for the author's review".
Upstream statement: `google-deepmind/formal-conjectures`, `FormalConjectures/ErdosProblems/488.lean`,
main of 2026-12-09 (`0cb682b5`); that file last changed on 2026-10-14 (`7db2ea3b`).
Both claims say the upstream statement is false. The upstream statement is: for every non-empty finite set A of
integers ≥ 2 and all m > n ≥ max A, d(m) < 2·d(n), where d(x) is the share of 1…x divisible by a member of A.

| Attempt | Result | Decided by | What happened |
| --- | --- | --- | --- |
| Source statement, text | Held | program (`erdos-488/compare.py`) | After comments and all white space are removed, each claim's target statement is the upstream statement with `¬` in front. The second claim's extra theorem is the upstream statement with the one added hypothesis `A.card ≤ 2`. |
| Source statement, kernel | Held | Lean kernel (`AttackAlicienn.lean`, `AttackGessel.lean`) | `U` is the upstream statement, pasted. In the second claim's built project, its proved theorem `Erdos488.not_erdos_488` is accepted as a proof of `¬ U`, and its second theorem as a proof of `U` with the added hypothesis. The first claim's `Challenge.lean`, compiled unchanged, gives a theorem whose type is accepted as `¬ U`; this was done with the second claim's toolchain and Mathlib (v4.35.0-rc2), not the first claim's own (v4.35.0), which was not built here. |
| Number types in the statement | Held | Lean kernel (`AttackAlicienn.lean`, `U_unfolded`) | The fractions are fractions of rationals (no rounding-down division), `B` is the positive multiples, `max A ≤ n` is the `WithBot ℕ` comparison. A rounding-down division would have made the formal statement a different question. |
| The two-member theorem (card A ≤ 2) | Held | program (`erdos-488/pairs.py`) | Second claim only. All 1,770 sets with one or two members in [2, 60]: largest bound 119/60 (the set {60}); below 2 for every set. A value of 2 or more would have contradicted the theorem. |
| Small sets | Could not run | program (`erdos-488/small.c`) | Carried out, no power against a disproof: a counterexample among small sets would agree with both claims. It would only mean the question has an easy answer. There is none with max A ≤ 16: for all 32,767 non-empty sets of integers in [2, 16], an upper bound on `d(m)/d(n)` is at most 1.9375 (the set {16}). |
| Fixed numbers of both proofs | Could not run | program (`erdos-488/constants.py`) | Carried out, no power. Six numeric facts taken from the proof files were recomputed with plain integers, all true: 53 odd primes below 257; `2^4096·(8·4096+1)^53 < 3^4096`; `3Q < 16φ(Q)`; `216Q < 1280φ(Q)`; `5^3500·28009^53 < 6^3500`; `28009 = 8·3500+9`. The kernel had already accepted each of them inside the proofs, so this could only have failed through an error of ours. |
| Counterexample, counted again | Could not run | — | Neither proof names its set. Both pick a scale by pigeonhole among 4,096 (Gessel) or 3,500 (Alicienn) candidates, with numbers up to `256^4096`. The counterexample is finite but not named and far too large to count. |

## 2. Erdős problem 424 — Hofstadter's set has density 2/3 (Dominik-O22)

Repository `Dominik-O22/erdos424-density` @ `321ae16d5b54`.

| Attempt | Result | Decided by | What happened |
| --- | --- | --- | --- |
| Definition against OEIS | Held | program (`erdos-424/hof.c`) | A C program written from the Lean definition (start with 2 and 3; with a ≠ b in the set, ab − 1 is in the set) gives all 10,000 terms of OEIS A005244's table (last term 27,939). No Lean was run for this row. A definition of a different set would have shown here. |
| Palomar's entry | Held | program (sha256) | Palomar entry PALOMAR-2026-12-05-000051 v1 is on commit `880d923`, three commits after `321ae16`, the commit of our re-run. The `Challenge.lean` of the two commits is byte-identical (sha256 `b48882ab…`, the value Palomar records), so both records are about the same statement. Palomar's own automated review: outcome "neutral", no warnings; its text is not public (hash only). |
| No member is 1 mod 3 | Could not run | program (`erdos-424/hof2.c`) | Carried out, no power. 11,008,672,164 members up to 2·10^10; none is congruent to 1 modulo 3. That follows from a two-line induction (0·x − 1 ≡ 2 and 2·2 − 1 ≡ 0 modulo 3), which the claim's own file states, so the count tests our program and not the claim. |
| Density trend | Could not run | program (`erdos-424/hof2.c`) | Carried out, no power. The proportion of members is 0.5190, 0.5353, 0.5474 below 10^8, 10^9, 10^10 and 0.5504 at 2·10^10. A count up to any finite bound cannot contradict a statement about a limit. The gap to 2/3 times log10(N) is 1.200, 1.181, 1.183, 1.193 at 10^7…10^10, which is what a gap shrinking like 1/log N would give; that is a fit, not evidence for the value 2/3. |

Two programs (`hof.c`, one byte per number; `hof2.c`, one bit per number and multipliers up to √N only) give the same count below 10^8: 51,899,129.

## 3. Two-disk group, fivefold — critical radius √(3 + φ) (Vergo)

Repository `eric-vergo/TDCSG` @ `16d98d63ab9f` (statement file read; nothing of it was built here). Source: Hearn, Kretschmer, Rokicki, Streeter, Vergo, arXiv:2302.12950.

| Attempt | Result | Decided by | What happened |
| --- | --- | --- | --- |
| Setup against the paper | Held | reading | Paper: two closed disks about (−1, 0) and (1, 0), generators turn a disk by −2π/n. Lean: closed balls about −1 and 1, clockwise fifth-turn, identity outside. Same. |
| The threshold itself | Held | reading | Paper, Theorem 2: "GG_5 is infinite at r = √(3 + φ)". Lean: finite exactly when r < radius, so infinite at the radius. Same. |
| r ≤ 0 | Held | reading | The Lean statement speaks about every real r; the paper about disks. For r ≤ 0 the balls are empty or one point, every generator is the identity, the group is trivial and finite, and the statement says finite. Nothing odd is claimed there. |
| Finite below the radius | Could not run | reading | The paper proves only "infinite at the radius". That the group is finite for every smaller r is in the paper a numerical estimate, so the "finite below" half of the Lean statement has no printed theorem to compare with. It is the new part of the claim, and nothing here tests it. |
| Exact orbits | Could not run | program (`two-disk/orbit.py`, `two-disk/trend.py`) | Carried out, no power. Orbit of the origin in exact arithmetic over Z[ζ5]. With r² = r_c² − s it closes for s = 1/10, 1/20, 1/50, 1/100, 1/200, 1/300, 1/500, 1/700, 1/1000 (1,433 … 19,857,871 points); at s = 1/2000 and at the exact radius it passed our cap of 20,000,000 points. A closed orbit below the radius agrees with the claim, a run that passes the cap decides nothing, and one finite orbit at the radius would not contradict it either (the group is finite only if every orbit is). No outcome could have gone against the claim. |

Second implementation (`two-disk/floatcheck.py`, complex floating point): the same four counts 1,433, 9,513, 30,361, 114,967, with no test closer than 1e-7 to a circle.

## 4. Weak double extension set theory is inconsistent (Zhang, Bedrock Institute)

Repository `BedrockInstitute/DESTInconsistency` @ `b0c169aa689c`, Lean v4.36.0-rc2, no dependencies; built here.

| Attempt | Result | Decided by | What happened |
| --- | --- | --- | --- |
| Axioms against the source | Held | reading | Holmes's own wording in the Stanford Encyclopedia entry "Alternative axiomatic set theories", section 10: uniform formula, φ*, regular, comprehension `(x ∈ A ≡ φ*) & (x ε A ≡ φ)` for regular parameters, extensionality `∀x(x ∈ A ≡ x ε B) → A = B`. The Lean `Regular`, `Comp` and `ME` say the same, crossed the same way. The entry calls the theory's consistency unclear. |
| Drop classical logic | Held | Lean kernel | The claim says classical logic is not needed. Its second file, `Intuitionistic.lean`, has the same definitions as `Challenge.lean` (lines 30–116 against 14–100, identical) and states `inconsistent` without the hypothesis `dne`; checked here: "does not depend on any axioms". |
| ME alone | Could not run | Lean kernel (`dest/Attack.lean`) | Carried out, no power. ME has a model (one point, both memberships empty), but any one-point structure satisfies a statement of ME's form, so it could not have come out otherwise. |
| Empty and one-point carrier | Could not run | Lean kernel (`dest/Attack.lean`) | Carried out, no power. COMP fails on both. That was certain in advance (see the next row: COMP forces infinitely many objects), so it only shows the Lean form of COMP is not satisfied by accident. |
| Drop ME | Could not run | — | The proof given uses ME (`T.ME` in `both`). Whether COMP alone is contradictory cannot be settled by a search: every structure satisfying COMP as written is infinite (reading: `x = x` and `¬ x = x` give two regular objects, a regular object has a regular singleton, the singleton map is one-to-one and never gives the empty object). The authors' own `diagonal` theorem says what COMP alone refutes. |
| Holmes's 2005 paper | Could not run | — | Not read (not openly available). The claim's paper says that Axiom 2.8 as printed puts "there is {x ∣ φ}" before the quantifier over the parameters, and that it reads it "as Holmes does in his proofs", as "for all regular parameters there is A". That is also the order of the Encyclopedia entry in the first row. We could not compare with the 2005 text itself. |

## 5. Aaronson–Ambainis conjecture (Turturean, PSI)

Repository `physical-superintelligence/aaronson-ambainis` @ `2a6ceaef872a` (only Mathlib was fetched here; the project itself was not rebuilt on this laptop). Source: Aaronson and Ambainis, arXiv:0911.0996v3, Conjecture 6.

| Attempt | Result | Decided by | What happened |
| --- | --- | --- | --- |
| Statement against the paper | Held | reading | Fetched the paper. Conjecture 6: "… a polynomial of degree d. Suppose that 0 ≤ p(X) ≤ 1 for all X ∈ {0,1}^N, and E[(p(X) − E[p])²] ≥ ε. Then there exists an i such that Inf_i[p] ≥ (ε/d)^O(1)", with Inf_i[p] := E[(p(X) − p(X^i))²]. `PrintedConjecture` says this with 7 for O(1), which is the stronger, explicit form. "Degree d" is read as "at most d"; the file says so and the two are equivalent. |
| d = 0 and N = 0 | Held | Lean kernel (`aaronson-ambainis/Attack.lean`) | Lean divides by `d = 0` without complaint, so the statement could have claimed something odd there. Two small theorems, proved against the Mathlib of the claim's project (v4.33.0): with no variables, and with degree bound 0, the hypothesis "variance ≥ ε > 0" cannot hold. So the statement claims nothing in those cases and the division by 0 is never reached. |
| Hunt on few variables | Could not run | program (`aaronson-ambainis/poincare.py`) | Carried out, no power. The sum of the influences is at least 4·Var (Poincaré inequality), so the largest is at least 4·Var/N, and with 0 ≤ p ≤ 1 that already exceeds (Var/d)^7 whenever N ≤ 16,384·d^7. No polynomial on fewer variables can violate the statement, so a search there finds nothing by construction. Checked on five batches of 400 random bounded polynomials (exact rationals), all as expected. |

## What this pilot did not look at

- Whether any proof is right beyond what the kernel says. No proof was checked step by step.
- Whether the written papers of the claims match the Lean code. Of those papers only the DEST paper's
  sentence on Axiom 2.8 was looked at (section 4).
- 424's value 2/3 and the "finite below the radius" half of the two-disk claim: no computation here can reach them.
- Holmes's 2005 paper (see 4).
