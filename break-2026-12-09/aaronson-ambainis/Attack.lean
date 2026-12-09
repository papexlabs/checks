/-
Papex break attempt on the Aaronson–Ambainis claim — edge cases, decided by the Lean kernel.
Imports Mathlib only. The two hypotheses below are copied from `PrintedConjecture`
(AaronsonAmbainis/Conjecture.lean @ 2a6ceaef872a): the variance line, at N = 0 and at d = 0.
-/
import Mathlib

/-- With no variables the variance hypothesis of `PrintedConjecture` cannot hold: the statement
claims nothing at `N = 0`. -/
theorem no_variables (p : MvPolynomial (Fin 0) ℝ) (ε : ℝ) (hε : 0 < ε) :
    ¬ ((∑ X : Fin 0 → Bool,
          (MvPolynomial.eval (fun i => if X i then (1 : ℝ) else 0) p
            - (∑ Y : Fin 0 → Bool, MvPolynomial.eval (fun i => if Y i then (1 : ℝ) else 0) p)
                / 2 ^ 0) ^ 2) / 2 ^ 0 ≥ ε) := by
  intro h
  simp at h
  linarith

/-- With degree bound `d = 0` the variance hypothesis cannot hold either (the polynomial is a
constant), so the division by `d = 0` in the conclusion is never reached. -/
theorem degree_zero (N : ℕ) (p : MvPolynomial (Fin N) ℝ) (hp : p.totalDegree ≤ 0) (ε : ℝ) (hε : 0 < ε) :
    ¬ ((∑ X : Fin N → Bool,
          (MvPolynomial.eval (fun i => if X i then (1 : ℝ) else 0) p
            - (∑ Y : Fin N → Bool, MvPolynomial.eval (fun i => if Y i then (1 : ℝ) else 0) p)
                / 2 ^ N) ^ 2) / 2 ^ N ≥ ε) := by
  intro h
  obtain ⟨c, rfl⟩ : ∃ c : ℝ, p = MvPolynomial.C c :=
    ⟨_, (MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp (Nat.le_zero.mp hp))⟩
  have h2 : (2 : ℝ) ^ N ≠ 0 := by positivity
  simp [h2] at h
  linarith

#print axioms no_variables
#print axioms degree_zero
