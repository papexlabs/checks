/-
Papex break attempt on the Erdős 619 claim (nick-kuhn/erdos-619): is the claim's compiled theorem a proof of
the upstream statement? Decided by the Lean kernel.

Checked inside the claim's own project (nick-kuhn/erdos-619 @ 7f65718b8c10, Lean v4.28.0, Mathlib v4.28.0,
built with `lake build Challenge Solution`) with `lake env lean Attack.lean`. `U` and `minNewEdges` are pasted
from google-deepmind/formal-conjectures, FormalConjectures/ErdosProblems/619.lean, main of 2026-12-09
(commit 39ed5487; the statement last changed in 7db2ea3b, 2026-10-14, from `answer(False) ↔ X` to `¬ X`).
`minNewEdges` is copied under the name `PapexBreak.minNewEdges` so that it is a constant of ours, not the
claim's. Everything else is the claim's own compiled code (`Solution.lean`), imported, not pasted.
The last `example` is a deliberate wrong control: it must be refused.
-/
import Mathlib
import Solution

open SimpleGraph

namespace PapexBreak

/-- Pasted from upstream (`Erdos619.minNewEdges`). -/
noncomputable def minNewEdges {V : Type*} (r : ℕ) (G : SimpleGraph V) : ℕ :=
  sInf {k | ∃ H : SimpleGraph V,
    G ≤ H ∧ H.CliqueFree 3 ∧ H.ediam ≤ r ∧ (H \ G).edgeSet.ncard = k}

/-- Pasted from upstream: the statement of `Erdos619.erdos_619` on main. -/
def U : Prop :=
    ¬ ∃ c > (0 : ℝ), ∀ (V : Type) [Fintype V] (G : SimpleGraph V),
      G.Connected → G.CliqueFree 3 →
      (minNewEdges 4 G : ℝ) < (1 - c) * Fintype.card V

/-- Our copy of `minNewEdges` and the claim's vendored one are the same function (definitional unfolding). -/
theorem minNewEdges_same (V : Type) (r : ℕ) (G : SimpleGraph V) :
    minNewEdges r G = Erdos619.minNewEdges r G := rfl

/-- The type of the claim's second target, as compiled: `False ↔ X`. -/
example : Erdos619.erdos_619_solved_statement ↔
    (False ↔ ∃ c > (0 : ℝ), ∀ (V : Type) [Fintype V] (G : SimpleGraph V),
      G.Connected → G.CliqueFree 3 →
      (Erdos619.minNewEdges 4 G : ℝ) < (1 - c) * Fintype.card V) := Iff.rfl

/-- The claim's compiled theorem `erdos_619_fc_solution : False ↔ X` gives `¬ X`, which is `U`.
The term only applies the `←` direction of the claim's `↔`; no lemma of ours is used. -/
theorem claim_gives_U : U := fun hX => erdos_619_fc_solution.mpr hX

/-- Junk value: if a graph has no triangle-free supergraph of diameter ≤ r, `minNewEdges` is 0
(`Nat.sInf` of the empty set). -/
theorem junk_value_is_zero {V : Type} (r : ℕ) (G : SimpleGraph V)
    (hno : ¬ ∃ H : SimpleGraph V, G ≤ H ∧ H.CliqueFree 3 ∧ H.ediam ≤ r) :
    minNewEdges r G = 0 := by
  unfold minNewEdges
  have : {k | ∃ H : SimpleGraph V,
      G ≤ H ∧ H.CliqueFree 3 ∧ H.ediam ≤ r ∧ (H \ G).edgeSet.ncard = k} = ∅ := by
    ext k
    simp only [Set.mem_setOf_eq, Set.mem_empty_iff_false, iff_false]
    rintro ⟨H, h1, h2, h3, -⟩
    exact hno ⟨H, h1, h2, h3⟩
  rw [this, Nat.sInf_empty]

/-- So a graph whose value is the junk 0 satisfies the conjectured inequality for every c < 1, and cannot be one
of the counterexamples the negation needs. (For c ≥ 1 every graph violates it, junk or not.) -/
theorem junk_graph_is_no_counterexample {V : Type} [Fintype V] [Nonempty V] (G : SimpleGraph V)
    (c : ℝ) (hc : c < 1)
    (hno : ¬ ∃ H : SimpleGraph V, G ≤ H ∧ H.CliqueFree 3 ∧ H.ediam ≤ (4 : ℕ)) :
    (minNewEdges 4 G : ℝ) < (1 - c) * Fintype.card V := by
  rw [junk_value_is_zero 4 G hno]
  have hV : (0 : ℝ) < Fintype.card V := by exact_mod_cast Fintype.card_pos
  have h1 : (0 : ℝ) < 1 - c := by linarith
  simpa using mul_pos h1 hV

/-- What `U` says once Lean has filled in the number types: `minNewEdges` (a natural number) is cast to ℝ, the
bound is a real number, `ediam` is in `ℕ∞` (so a disconnected supergraph, ediam = ⊤, does not count). -/
theorem U_unfolded : U ↔ ¬ ∃ c : ℝ, c > 0 ∧ ∀ (V : Type) [Fintype V] (G : SimpleGraph V),
      G.Connected → G.CliqueFree 3 →
      ((sInf {k : ℕ | ∃ H : SimpleGraph V, G ≤ H ∧ H.CliqueFree 3 ∧ H.ediam ≤ ((4 : ℕ) : ℕ∞) ∧
          (H \ G).edgeSet.ncard = k} : ℕ) : ℝ) < (1 - c) * (Fintype.card V : ℝ) := Iff.rfl

end PapexBreak

#print axioms PapexBreak.claim_gives_U
#print axioms PapexBreak.junk_graph_is_no_counterexample
#print axioms PapexBreak.U_unfolded

/-- CONTROL (must be refused): the same term, offered as a proof of the statement with diameter 5 instead of 4.
That statement is false by Erdős–Gyárfás–Ruszinkó's h₅(G) ≤ (n−1)/2, and its type differs from the claim's. -/
example : ¬ ∃ c > (0 : ℝ), ∀ (V : Type) [Fintype V] (G : SimpleGraph V),
      G.Connected → G.CliqueFree 3 →
      (PapexBreak.minNewEdges 5 G : ℝ) < (1 - c) * Fintype.card V :=
  fun hX => erdos_619_fc_solution.mpr hX
