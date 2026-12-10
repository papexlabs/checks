/-
Papex break attempt on the Erdős 824 claim (daizisheng/erdos-824): how does the claim's theorem relate
to the upstream statement? Decided by the Lean kernel.

Checked inside the claim's own project (daizisheng/erdos-824 @ b4b7099bb8ab, folder `lean/`, Lean v4.35.0-rc2,
Mathlib 065356127b1d) with `lake env lean Attack.lean` run from `lean/`. `hU` and `U` are pasted from
google-deepmind/formal-conjectures, FormalConjectures/ErdosProblems/824.lean, main of 2026-12-09 (commit
39ed5487; the file last changed in d9f6ffa8, 2026-10-29). `hU` is the upstream `h` under a name of ours.
Everything else is the claim's own compiled code (`Solution.lean` and the library it imports), not pasted.
`conclusion_same` is a short proof of ours (Mathlib's `Filter.eventually_atTop`, `Nat.le_ceil`), not `rfl`.
The last `example` is a deliberate wrong control: it must be refused.
-/
import Mathlib
import Solution

open Filter
open scoped ArithmeticFunction.sigma

namespace PapexBreak

/-- Pasted from upstream (`Erdos824.h`). -/
def hU (x : ℕ) : ℕ :=
  ((Finset.Ico 1 x ×ˢ Finset.Ico 1 x).filter fun (a, b) ↦
    a < b ∧ a.Coprime b ∧ σ 1 a = σ 1 b).card

/-- Pasted from upstream: the statement of `Erdos824.erdos_824`, with `h` renamed `hU`. -/
def U : Prop :=
    ∀ ε : ℝ, 0 < ε → ∀ᶠ x : ℕ in atTop, (x : ℝ) ^ (2 - ε) < (hU x : ℝ)

/-- The conclusion of the claim's theorem `Palomar824.main_result`, copied from its type. -/
def C : Prop :=
    ∀ ε : ℝ, 0 < ε → ∃ X : ℝ, ∀ x : ℕ, X ≤ x → (x : ℝ) ^ (2 - ε) < (Erdos824.h x : ℝ)

/-- The claim's theorem has exactly the type `SmoothSuccessorHypWeak → C`. -/
example : (Erdos824.SmoothSuccessorHypWeak → C) := Palomar824.main_result

/-- The upstream `h` and the claim's `h` are the same function (definitional unfolding). -/
theorem h_same (x : ℕ) : hU x = Erdos824.h x := rfl

/-- "∃ X : ℝ, ∀ x : ℕ, X ≤ x → …" is the same as "∀ᶠ x : ℕ in atTop, …". -/
theorem conclusion_same : C ↔ U := by
  unfold C U
  refine forall_congr' fun ε => imp_congr_right fun _ => ?_
  rw [Filter.eventually_atTop]
  constructor
  · rintro ⟨X, hX⟩
    exact ⟨⌈X⌉₊, fun b hb => hX b ((Nat.le_ceil X).trans (by exact_mod_cast hb))⟩
  · rintro ⟨a, ha⟩
    exact ⟨a, fun x hx => ha x (by exact_mod_cast hx)⟩

/-- So the claim's theorem is: the weak form of Hypothesis A⁺ implies the upstream statement. -/
theorem claim_is_U_under_weak_Aplus : Erdos824.SmoothSuccessorHypWeak → U :=
  fun H => conclusion_same.mp (Palomar824.main_result H)

/-- The interval form of A⁺ (primes in (2y−2, 5y]) implies the weak form (primes ≤ 5y); this is the claim's own
lemma, so the theorem also holds under the interval form. -/
theorem claim_is_U_under_interval_Aplus : Erdos824.SmoothSuccessorHyp → U :=
  fun H => claim_is_U_under_weak_Aplus (Erdos824.smoothSuccessorHyp_weak H)

end PapexBreak

#print axioms PapexBreak.h_same
#print axioms PapexBreak.claim_is_U_under_weak_Aplus
#print axioms PapexBreak.claim_is_U_under_interval_Aplus

/-- CONTROL (must be refused): the same term offered for exponent 2 + ε instead of 2 − ε. -/
example : Erdos824.SmoothSuccessorHypWeak →
    ∀ ε : ℝ, 0 < ε → ∀ᶠ x : ℕ in atTop, (x : ℝ) ^ (2 + ε) < (PapexBreak.hU x : ℝ) :=
  fun H => PapexBreak.conclusion_same.mp (Palomar824.main_result H)
