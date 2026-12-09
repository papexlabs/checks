/-
Papex break attempt on the Erdős 488 claims: is the theorem each claim proves the upstream statement
with `¬` in front? Decided by the Lean kernel.

This file is checked inside the second claim's own project (Alicienn/erdos-488-lean @ 96b5360fc220,
built) with `lake env lean AttackAlicienn.lean`. `U` is pasted from google-deepmind/formal-conjectures,
FormalConjectures/ErdosProblems/488.lean (main of 2026-12-09, commit 0cb682b5; the file last changed
in 7db2ea3b). Everything else is the claim's own compiled code, imported, not pasted.
-/
import Mathlib
import Solution

namespace PapexBreak

def U : Prop := ∀ (A : Finset ℕ), A.Nonempty →
    -- These are needed for the reasons outlined here: https://github.com/google-deepmind/formal-conjectures/pull/256
    0 ∉ A → 1 ∉ A →
    letI B := {n ≥ 1 | ∃ a ∈ A, a ∣ n}
    ∀ᵉ (n : ℕ) (m > n), A.max ≤ n →
      ((Finset.Icc 1 m).filter (· ∈ B)).card / (m : ℚ) <
        2 * ((Finset.Icc 1 n).filter (· ∈ B)).card / n

/-- The theorem the claim proves (`Solution.lean`, compiled with its proof) has the type `¬ U`. -/
theorem solution_is_not_U : ¬ U := Erdos488.not_erdos_488

/-- The claim's second theorem is the upstream statement with the one added hypothesis `A.card ≤ 2`. -/
theorem card_le_two_shape : ∀ (A : Finset ℕ), A.Nonempty → A.card ≤ 2 → 0 ∉ A → 1 ∉ A →
    letI B := {n ≥ 1 | ∃ a ∈ A, a ∣ n}
    ∀ᵉ (n : ℕ) (m > n), A.max ≤ n →
      ((Finset.Icc 1 m).filter (· ∈ B)).card / (m : ℚ) <
        2 * ((Finset.Icc 1 n).filter (· ∈ B)).card / n := Erdos488.erdos_488_card_le_two

/-- What the upstream statement says once Lean has filled in the number types: both sides are
fractions of rational numbers (no rounding-down division of whole numbers), `B` is the set of
positive multiples, and `max A ≤ n` is the comparison in `WithBot ℕ`. -/
theorem U_unfolded : U ↔ ∀ (A : Finset ℕ), A.Nonempty → 0 ∉ A → 1 ∉ A →
    ∀ n : ℕ, ∀ m : ℕ, m > n → A.max ≤ (n : WithBot ℕ) →
      (((Finset.Icc 1 m).filter (fun k => k ∈ {j : ℕ | j ≥ 1 ∧ ∃ a ∈ A, a ∣ j})).card : ℚ) / (m : ℚ) <
        (2 : ℚ) * (((Finset.Icc 1 n).filter (fun k => k ∈ {j : ℕ | j ≥ 1 ∧ ∃ a ∈ A, a ∣ j})).card : ℚ) / (n : ℚ) :=
  Iff.rfl

end PapexBreak

#print axioms PapexBreak.solution_is_not_U
#print axioms PapexBreak.card_le_two_shape
#print axioms PapexBreak.U_unfolded
