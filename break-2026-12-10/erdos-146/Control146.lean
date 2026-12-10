/-
Control for Attack146.lean: statements of a visibly different type from the claim's theorem
(not all of them false), and, at the end, pasted definitions with one detail changed. Each `example` below must be REFUSED; an
error on each is the expected output. Checked in the same project with `lake env lean Control146.lean`.
-/
import Mathlib
import CompactnessAndDegeneracy

open Filter SimpleGraph

-- exponent 2 - 1/(2r) instead of 2 - 1/r
example : ¬ ∀ (r q : ℕ) (H : SimpleGraph (Fin q)),
      0 < r → H.IsBipartite → TwoDegenerateGraphs.IsDegenerate r H →
        Asymptotics.IsBigO atTop
          (fun n : ℕ => (extremalNumber n H : ℝ))
          (fun n : ℕ => (n : ℝ) ^ ((2 : ℝ) - 1 / (2 * (r : ℝ)))) :=
  TwoDegenerateGraphs.not_erdos_146

-- degeneracy 1 instead of r (a different, weaker conjecture)
example : ¬ ∀ (r q : ℕ) (H : SimpleGraph (Fin q)),
      0 < r → H.IsBipartite → TwoDegenerateGraphs.IsDegenerate 1 H →
        Asymptotics.IsBigO atTop
          (fun n : ℕ => (extremalNumber n H : ℝ))
          (fun n : ℕ => (n : ℝ) ^ ((2 : ℝ) - 1 / (r : ℝ))) :=
  TwoDegenerateGraphs.not_erdos_146

/-! Unfolding control: the upstream helpers pasted under new names, as in Attack146.lean, but with one
detail changed (`≤ r + 1` instead of `≤ r` in the degeneracy definition). In Attack146.lean the correct
paste is accepted by unfolding only; here the same step must be refused. -/
namespace UnfoldControl
open scoped Classical in
noncomputable def neighborsWithin {V : Type*} (H : SimpleGraph V) (s : Finset V) (v : V) :
    Finset V := s.filter (H.Adj v)
-- changed detail: r + 1
def IsDegenerate {V : Type*} (H : SimpleGraph V) (r : ℕ) : Prop :=
  ∀ s : Finset V, s.Nonempty → ∃ v ∈ s, (neighborsWithin H s v).card ≤ r + 1
example : ¬ ∀ (r q : ℕ) (H : SimpleGraph (Fin q)),
      0 < r → H.IsBipartite → IsDegenerate H r →
        Asymptotics.IsBigO atTop
          (fun n : ℕ => (extremalNumber n H : ℝ))
          (fun n : ℕ => (n : ℝ) ^ ((2 : ℝ) - 1 / (r : ℝ))) :=
  TwoDegenerateGraphs.not_erdos_146
end UnfoldControl
