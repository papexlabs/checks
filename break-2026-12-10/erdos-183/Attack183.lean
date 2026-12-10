/-
Papex break attempt on the Erdős 183 claim: is the claim's compiled theorem, to the kernel, the statement
that upstream's record links to it? This is a records check, not a check against the source problem:
the upstream file was written from this claim (formal-conjectures PR #4715). Decided by the Lean kernel.

Checked inside the claim's own project (openai/ten-proofs @ 94bc0feb6a9f, Lean v4.32.0, its Mathlib
81a5d257), built, with `lake env lean Attack183.lean` from the project root.

Pasted from google-deepmind/formal-conjectures, main at 39ed5487 (2026-12-09 14:54 UTC):
- `SimpleGraph.TopEdgeLabeling.CliqueFree` from
  FormalConjecturesForMathlib/Combinatorics/SimpleGraph/EdgeColouring.lean (a helper the statement needs);
- `ForcesMonochromaticTriangle`, `multicolourTriangleRamsey` and the two theorem statements from
  FormalConjectures/ErdosProblems/183.lean (file last changed in d9f6ffa8).
The upstream project uses Lean v4.33.1 and a newer Mathlib; the pasted text uses only Mathlib's
`TopEdgeLabeling`, `labelGraph`, `CliqueFree`, `Real.exp`, `Real.log`, `Tendsto`, which exist in the
claim's Mathlib. Everything else is the claim's own compiled code, imported, not pasted.
-/
import Mathlib
import MulticolorTriangleRamsey

namespace SimpleGraph

/-- pasted from upstream EdgeColouring.lean -/
def TopEdgeLabeling.CliqueFree {V ι : Type*} (C : TopEdgeLabeling V ι) (n : ℕ) : Prop :=
  ∀ i : ι, (C.labelGraph i).CliqueFree n

end SimpleGraph

namespace PapexBreak

open Filter
open scoped Topology

/-- pasted from upstream 183.lean -/
def ForcesMonochromaticTriangle (n k : ℕ) : Prop :=
  ∀ C : SimpleGraph.TopEdgeLabeling (Fin n) (Fin k), ¬ C.CliqueFree 3

/-- pasted from upstream 183.lean -/
noncomputable def multicolourTriangleRamsey (k : ℕ) : ℕ :=
  sInf {n : ℕ | ForcesMonochromaticTriangle n k}

/-- upstream `erdos_183`, pasted -/
def U : Prop :=
  Tendsto (fun k : ℕ => (multicolourTriangleRamsey k : ℝ) ^ ((1 : ℝ) / (k : ℝ))) atTop atTop

/-- upstream `erdos_183.variants.explicit_lower_bound`, pasted -/
def V : Prop :=
  ∀ k : ℕ, 2 ≤ k →
    (((1 : ℝ) / (6 * Real.exp 38)) * (k : ℝ) ^ ((1 : ℝ) / 3) / Real.log (k : ℝ)) ^ k ≤
      (multicolourTriangleRamsey k : ℝ)

open ErdosProblems.MulticolourTriangleRamsey in
/-- The upstream Ramsey number is, by unfolding only, the claim's `triangleRamseyNumber`. -/
theorem same_number : multicolourTriangleRamsey = triangleRamseyNumber := rfl

/-- Row "Upstream record": the claim's `erdos_183` is accepted as a proof of upstream `erdos_183`. -/
theorem claim_is_U : U := ErdosProblems.MulticolourTriangleRamsey.erdos_183

/-- ... and the left conjunct of the claim's `erdos_problem_183_explicit` as the upstream variant. -/
theorem claim_is_V : V := ErdosProblems.MulticolourTriangleRamsey.erdos_problem_183_explicit.1

/-- Row "The Θ sentence" (decided by a reading; this only restates `triangleRamseyNumber_log_isTheta`,
already accepted in the 2 Dec re-run): the paper's item 9 says R_k(3) grows as k^Θ(k). In logarithms that is
log R(3;k) = Θ(k log k); the claim's theorem, read with the upstream number, says exactly that. -/
theorem claim_theta :
    (fun k : ℕ => Real.log (multicolourTriangleRamsey k : ℝ))
      =Θ[atTop] (fun k : ℕ => (k : ℝ) * Real.log (k : ℝ)) :=
  ErdosProblems.MulticolourTriangleRamsey.triangleRamseyNumber_log_isTheta

/-- Row "Number types": the exponent 1/3 in the variant is a real number (real division), so
`k ^ (1/3)` is the real cube root. With whole-number division 1/3 would be 0 and the bound would be
a much weaker statement. Stated with the types written out, accepted by unfolding only. -/
theorem V_unfolded : V ↔ ∀ k : ℕ, 2 ≤ k →
    ((((1 : ℝ) / (6 * Real.exp (38 : ℝ))) * Real.rpow (k : ℝ) ((1 : ℝ) / (3 : ℝ))) / Real.log (k : ℝ)) ^ (k : ℕ) ≤
      ((multicolourTriangleRamsey k : ℕ) : ℝ) :=
  Iff.rfl

theorem third_is_not_zero : ((1 : ℝ) / 3) ≠ 0 := by norm_num
theorem nat_third_is_zero : (1 : ℕ) / 3 = 0 := by decide

/-- Row "sInf of an empty set": `sInf ∅ = 0` in ℕ, so an empty set would give the junk value 0.
The set is never empty, by the claim's own lemma. -/
theorem set_nonempty (k : ℕ) : {n : ℕ | ForcesMonochromaticTriangle n k}.Nonempty :=
  ErdosProblems.MulticolourTriangleRamsey.exists_forcesMonochromaticTriangle k

/-- Row "Small values": k = 0, 1, 2. -/
theorem R0_le : multicolourTriangleRamsey 0 ≤ 2 :=
  Nat.sInf_le ErdosProblems.MulticolourTriangleRamsey.forcesMonochromaticTriangle_zero

theorem R1_le : multicolourTriangleRamsey 1 ≤ 3 := by
  have h : ErdosProblems.MulticolourTriangleRamsey.triangleRamseyNumber 1 ≤
      1 + 1 * ErdosProblems.MulticolourTriangleRamsey.triangleRamseyNumber 0 :=
    ErdosProblems.MulticolourTriangleRamsey.triangleRamseyNumber_succ_le 0
  have h0 := R0_le
  rw [same_number] at h0 ⊢
  omega

theorem R2_le : multicolourTriangleRamsey 2 ≤ 7 := by
  have h : ErdosProblems.MulticolourTriangleRamsey.triangleRamseyNumber 2 ≤
      1 + 2 * ErdosProblems.MulticolourTriangleRamsey.triangleRamseyNumber 1 :=
    ErdosProblems.MulticolourTriangleRamsey.triangleRamseyNumber_succ_le 1
  have h1 := R1_le
  rw [same_number] at h1 ⊢
  omega

theorem R1_ge : 3 ≤ multicolourTriangleRamsey 1 := by
  rw [same_number]
  have : ∀ C : SimpleGraph.TopEdgeLabeling (Fin 2) (Fin 1),
      ErdosProblems.MulticolourTriangleRamsey.TriangleFree C := by
    intro C i
    exact SimpleGraph.cliqueFree_of_card_lt (by simp)
  exact ErdosProblems.MulticolourTriangleRamsey.triangleFree_lt_triangleRamseyNumber
    (Classical.arbitrary _) (this _)

/-- The pentagon: i ~ j when they differ by 1 mod 5. Its complement is the other pentagon. -/
def pentagon : SimpleGraph (Fin 5) := SimpleGraph.fromRel (fun i j : Fin 5 => (j.val + 5 - i.val) % 5 = 1)

theorem pentagon_cliqueFree : pentagon.CliqueFree 3 := by
  intro t ht
  obtain ⟨a, b, c, hab, hac, hbc, -⟩ := SimpleGraph.is3Clique_iff.mp ht
  simp only [pentagon, SimpleGraph.fromRel_adj] at hab hac hbc
  revert hab hac hbc; revert a b c; decide

theorem pentagon_compl_cliqueFree : pentagonᶜ.CliqueFree 3 := by
  intro t ht
  obtain ⟨a, b, c, hab, hac, hbc, -⟩ := SimpleGraph.is3Clique_iff.mp ht
  simp only [pentagon, SimpleGraph.compl_adj, SimpleGraph.fromRel_adj] at hab hac hbc
  revert hab hac hbc; revert a b c; decide

theorem R2_ge : 6 ≤ multicolourTriangleRamsey 2 := by
  classical
  rw [same_number]
  apply ErdosProblems.MulticolourTriangleRamsey.triangleFree_lt_triangleRamseyNumber
    pentagon.toTopEdgeLabeling
  intro i
  fin_cases i
  · simpa using pentagon_compl_cliqueFree
  · simpa using pentagon_cliqueFree

end PapexBreak

#print axioms PapexBreak.same_number
#print axioms PapexBreak.claim_is_U
#print axioms PapexBreak.claim_is_V
#print axioms PapexBreak.claim_theta
#print axioms PapexBreak.V_unfolded
#print axioms PapexBreak.set_nonempty
#print axioms PapexBreak.R1_le
#print axioms PapexBreak.R1_ge
#print axioms PapexBreak.R2_le
#print axioms PapexBreak.R2_ge
