/-
Papex break attempt on the Erdős 619 claim (nick-kuhn/erdos-619), second file: the claim's `IsHR` target,
`erdos_619_solution : Erdos.Problem619.erdos_619`, is stated with the claim's own `IsHR` on `Fin n`, not with
upstream's `minNewEdges` on any finite type. How does it relate to the upstream statement `U`?

Run from the root of the built project with `lake env lean AttackIsHR.lean`.
`minNewEdges` and `U` are pasted from upstream main (as in `Attack.lean`).
Shown here, one direction only: `Erdos.Problem619.erdos_619 → U`. So this target is at least as strong as the
upstream statement. The converse is not attempted here.
The last `example` is a deliberate wrong control: it must be refused.
-/
import Solution

open SimpleGraph

namespace PapexBreak2

/-- Pasted from upstream (`Erdos619.minNewEdges`). -/
noncomputable def minNewEdges {V : Type*} (r : ℕ) (G : SimpleGraph V) : ℕ :=
  sInf {k | ∃ H : SimpleGraph V,
    G ≤ H ∧ H.CliqueFree 3 ∧ H.ediam ≤ r ∧ (H \ G).edgeSet.ncard = k}

/-- Pasted from upstream main (`Erdos619.erdos_619`, with `¬`). -/
def U : Prop :=
  ¬ ∃ c > (0 : ℝ), ∀ (V : Type) [Fintype V] (G : SimpleGraph V),
      G.Connected → G.CliqueFree 3 →
      (minNewEdges 4 G : ℝ) < (1 - c) * Fintype.card V

/-- The two edge counts agree: the claim counts `H.edgeFinset \ G.edgeFinset`, upstream `(H \ G).edgeSet.ncard`. -/
theorem count_same {n : ℕ} (G H : SimpleGraph (Fin n)) :
    (H \ G).edgeSet.ncard = Erdos.Problem619.addedEdgeCount G H := by
  classical
  unfold Erdos.Problem619.addedEdgeCount
  rw [SimpleGraph.edgeSet_sdiff, Set.ncard_eq_toFinset_card']
  congr 1
  ext e
  simp

/-- If the claim's `IsHR r G m` holds, then upstream's `minNewEdges r G` is `m`. -/
theorem isHR_gives_minNewEdges {n : ℕ} (r : ℕ) (G : SimpleGraph (Fin n)) (m : ℕ)
    (h : Erdos.Problem619.IsHR r G m) : minNewEdges r G = m := by
  obtain ⟨H, hGH, hH3, hHd, hHm, hmin⟩ := h
  have hmem : m ∈ {k | ∃ H' : SimpleGraph (Fin n),
      G ≤ H' ∧ H'.CliqueFree 3 ∧ H'.ediam ≤ (r : ℕ∞) ∧ (H' \ G).edgeSet.ncard = k} :=
    ⟨H, hGH, hH3, hHd, by rw [count_same]; exact hHm⟩
  unfold minNewEdges
  refine le_antisymm (Nat.sInf_le hmem) (le_csInf ⟨m, hmem⟩ ?_)
  · rintro k ⟨K, hGK, hK3, hKd, rfl⟩
    rw [count_same]
    exact hmin K hGK hK3 hKd

/-- The claim's `IsHR` target implies the upstream statement. -/
theorem isHR_target_gives_U : Erdos.Problem619.erdos_619 → U := by
  intro hneg hX
  apply hneg
  obtain ⟨c, hc, hall⟩ := hX
  refine ⟨c, hc, fun n G m hconn h3 hm => ?_⟩
  have := hall (Fin n) G hconn h3
  rw [isHR_gives_minNewEdges 4 G m hm, Fintype.card_fin] at this
  exact this

/-- And the claim's compiled `IsHR` theorem therefore gives `U` a second way. -/
theorem claim_isHR_target_gives_U : U := isHR_target_gives_U erdos_619_solution

end PapexBreak2

#print axioms PapexBreak2.isHR_gives_minNewEdges
#print axioms PapexBreak2.isHR_target_gives_U
#print axioms PapexBreak2.claim_isHR_target_gives_U

/-- CONTROL (must be refused): the same lemma claimed with `m + 1` in place of `m`. -/
example {n : ℕ} (G : SimpleGraph (Fin n)) (m : ℕ) (h : Erdos.Problem619.IsHR 4 G m) :
    PapexBreak2.minNewEdges 4 G = m + 1 := PapexBreak2.isHR_gives_minNewEdges 4 G m h
