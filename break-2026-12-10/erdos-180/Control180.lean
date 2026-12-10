/-
Control for Attack180.lean: statements of a visibly different type from the claim's theorem
(not all of them false), and, at the end, pasted definitions with one detail changed. Each `example` below must be REFUSED; an
error on each is the expected output. Checked in the same project with `lake env lean Control180.lean`.
-/
import Mathlib
import CompactnessAndDegeneracy

open Filter SimpleGraph CompactnessConjecture

-- compactness with the family extremal number squared (a different, weaker property)
example : ¬ ∀ family : Finset FiniteGraph, family.Nonempty → IsCyclicFamily family →
    ∃ forbidden ∈ family, ∃ C : ℝ, 0 < C ∧ ∀ᶠ n : ℕ in atTop,
      (extremalNumber n forbidden.graph : ℝ) ≤ C * (familyExtremal family n : ℝ) ^ 2 :=
  not_erdos_180

-- the cyclic hypothesis dropped (the folklore star + matching family already refutes that version)
example : ¬ ∀ family : Finset FiniteGraph, family.Nonempty → IsCompactFamily family :=
  not_erdos_180

/-! Unfolding control: the upstream definitions pasted under new names over the claim's own
`FiniteGraph`, as in Attack180.lean (`claim_is_not_Uc`), but with one detail changed: `Free` read the
other way round (`host.Free forbidden.graph`). In Attack180.lean the correct paste is accepted by
unfolding only; here the same step must be refused. -/
namespace UnfoldControl
-- changed detail: host.Free forbidden.graph
def FamilyFree (family : Finset FiniteGraph) {n : ℕ} (host : SimpleGraph (Fin n)) : Prop :=
  ∀ forbidden ∈ family, host.Free forbidden.graph
open scoped Classical in
noncomputable def familyExtremal (family : Finset FiniteGraph) (n : ℕ) : ℕ :=
  (Finset.univ.filter (FamilyFree family)).sup
    fun host : SimpleGraph (Fin n) => host.edgeFinset.card
def IsCompactFamily (family : Finset FiniteGraph) : Prop :=
  ∃ forbidden ∈ family, ∃ C : ℝ, 0 < C ∧
    ∀ᶠ n : ℕ in atTop,
      (extremalNumber n forbidden.graph : ℝ) ≤ C * (familyExtremal family n : ℝ)
example : ¬ ∀ family : Finset FiniteGraph,
    family.Nonempty → IsCyclicFamily family → IsCompactFamily family :=
  not_erdos_180
end UnfoldControl
