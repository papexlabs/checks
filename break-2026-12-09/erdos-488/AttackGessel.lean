/-
Papex break attempt on the Erdős 488 claims: is the first claim's target theorem the upstream
statement with `¬` in front? Decided by the Lean kernel.

`GesselChallenge` is the first claim's own `Challenge.lean` (carlostoledo1891/erdos-488-lean @
d5aaeda332b1), compiled unchanged; its theorem `Erdos488.erdos_488` is stated there with `sorry`, so
only its TYPE is used here and `sorryAx` shows in the axiom list. It was compiled against the second
claim's Mathlib (v4.35.0-rc2), not the first claim's own (v4.35.0), which was not built here:
see `run-gessel.sh`. `U` is pasted from google-deepmind/formal-conjectures (commit 0cb682b5).
-/
import Mathlib
import GesselChallenge

namespace PapexBreak

def U : Prop := ∀ (A : Finset ℕ), A.Nonempty →
    -- These are needed for the reasons outlined here: https://github.com/google-deepmind/formal-conjectures/pull/256
    0 ∉ A → 1 ∉ A →
    letI B := {n ≥ 1 | ∃ a ∈ A, a ∣ n}
    ∀ᵉ (n : ℕ) (m > n), A.max ≤ n →
      ((Finset.Icc 1 m).filter (· ∈ B)).card / (m : ℚ) <
        2 * ((Finset.Icc 1 n).filter (· ∈ B)).card / n

/-- The type of the first claim's target theorem is `¬ U`. -/
theorem challenge_is_not_U : ¬ U := Erdos488.erdos_488

end PapexBreak

#print axioms PapexBreak.challenge_is_not_U
