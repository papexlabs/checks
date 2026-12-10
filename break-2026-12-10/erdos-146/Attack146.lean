/-
Papex break attempt on the Erdős 146 claim: is the claim's compiled theorem, to the kernel, the statement
that upstream's record links to it? This is a records check, not a check against the source problem:
the upstream file was written from this claim (formal-conjectures PR #4715). Decided by the Lean kernel.

Checked inside the claim's own project (openai/ten-proofs @ 94bc0feb6a9f, Lean v4.32.0, its Mathlib
81a5d257), built, with `lake env lean Attack146.lean` from the project root.

Pasted from google-deepmind/formal-conjectures, main at 39ed5487 (2026-12-09 14:54 UTC):
- `SimpleGraph.neighborsWithin` and `SimpleGraph.IsDegenerate` from
  FormalConjecturesForMathlib/Combinatorics/SimpleGraph/Degeneracy.lean, renamed into namespace
  `PapexBreak.Up` (same text) so that they cannot clash with anything in the claim's Mathlib;
- the statements of `erdos_146` and `erdos_146.variants.two_degenerate_counterexample` from
  FormalConjectures/ErdosProblems/146.lean (file last changed in d9f6ffa8).
Upstream `erdos_146` is already the negation `¬ ∀ r q H, ...`. Below, `U` is the part after `¬`, so the
upstream statement is `¬ U`. `extremalNumber`, `IsBipartite`, `IsBigO` are Mathlib's (upstream uses a
newer Mathlib, Lean v4.33.1; the claim's is used here).
-/
import Mathlib
import CompactnessAndDegeneracy

namespace PapexBreak

open Filter SimpleGraph

namespace Up

open scoped Classical in
/-- pasted from upstream Degeneracy.lean -/
noncomputable def neighborsWithin {V : Type*} (H : SimpleGraph V) (s : Finset V) (v : V) :
    Finset V := s.filter (H.Adj v)

/-- pasted from upstream Degeneracy.lean -/
def IsDegenerate {V : Type*} (H : SimpleGraph V) (r : ℕ) : Prop :=
  ∀ s : Finset V, s.Nonempty → ∃ v ∈ s, (neighborsWithin H s v).card ≤ r

end Up

/-- upstream `erdos_146` without its leading `¬`, pasted (only `H.IsDegenerate r` written as
`Up.IsDegenerate H r`) -/
def U : Prop :=
  ∀ (r q : ℕ) (H : SimpleGraph (Fin q)),
      0 < r → H.IsBipartite → Up.IsDegenerate H r →
        Asymptotics.IsBigO atTop
          (fun n : ℕ => (extremalNumber n H : ℝ))
          (fun n : ℕ => (n : ℝ) ^ ((2 : ℝ) - 1 / (r : ℝ)))

/-- upstream `erdos_146.variants.two_degenerate_counterexample`, pasted -/
def Uvar : Prop :=
    ∃ (q : ℕ) (H : SimpleGraph (Fin q)),
      H.Connected ∧ H.IsBipartite ∧ Up.IsDegenerate H 2 ∧
      ∃ c ε : ℝ, 0 < c ∧ 0 < ε ∧
        ∀ᶠ n : ℕ in atTop,
          c * (n : ℝ) ^ ((3 : ℝ) / 2 + ε) ≤ (extremalNumber n H : ℝ)

/-- Row "Upstream record": the claim's `not_erdos_146` is accepted as a proof of `¬ U`
(the `((2:ℕ):ℝ)` of the claim and the `(2:ℝ)` of upstream agree by unfolding). -/
theorem claim_is_not_U : ¬ U := TwoDegenerateGraphs.not_erdos_146

/-- The upstream variant follows from the claim's stronger counterexample by dropping one conjunct. -/
theorem claim_gives_Uvar : Uvar := by
  obtain ⟨q, H, h1, h2, h3, _, h5⟩ := TwoDegenerateGraphs.twoDegenerateExtremalCounterexample
  exact ⟨q, H, h1, h2, h3, h5⟩

/-- The two degeneracy definitions are the same, by unfolding only. -/
theorem same_degenerate {V : Type*} (H : SimpleGraph V) (r : ℕ) :
    Up.IsDegenerate H r ↔ TwoDegenerateGraphs.IsDegenerate r H := Iff.rfl

/-- Row "Number types": `1 / (r : ℝ)` is real division and the exponent a real power. With
whole-number division `1 / r` would be 0 for r ≥ 2. -/
theorem U_unfolded : U ↔ ∀ (r q : ℕ) (H : SimpleGraph (Fin q)),
      0 < r → H.IsBipartite → Up.IsDegenerate H r →
        Asymptotics.IsBigO atTop
          (fun n : ℕ => ((extremalNumber n H : ℕ) : ℝ))
          (fun n : ℕ => Real.rpow (n : ℝ) ((2 : ℝ) - (1 : ℝ) / (r : ℝ))) := Iff.rfl

/-! Row "Degeneracy on a known graph". K_{3,3} is bipartite and 3-regular: it is
3-degenerate and not 2-degenerate. -/

/-- K_{3,3} on Fin 6: the sides are {0,1,2} and {3,4,5}. -/
def K33 : SimpleGraph (Fin 6) := SimpleGraph.fromRel (fun i j : Fin 6 => i.val < 3 ∧ 3 ≤ j.val)

instance : DecidableRel K33.Adj := fun i j =>
  decidable_of_iff (i ≠ j ∧ ((i.val < 3 ∧ 3 ≤ j.val) ∨ (j.val < 3 ∧ 3 ≤ i.val)))
    (by simp [K33, SimpleGraph.fromRel_adj])

theorem K33_bipartite : K33.IsBipartite := by
  refine ⟨SimpleGraph.Coloring.mk (fun i => if i.val < 3 then (0 : Fin 2) else 1) ?_⟩
  intro i j h
  simp only [K33, SimpleGraph.fromRel_adj] at h
  split_ifs <;> simp <;> omega

theorem K33_not_2_degenerate : ¬ Up.IsDegenerate K33 2 := by
  intro h
  obtain ⟨v, -, hv⟩ := h Finset.univ Finset.univ_nonempty
  have : (Up.neighborsWithin K33 Finset.univ v).card = 3 := by
    unfold Up.neighborsWithin
    rw [Finset.filter_congr_decidable]
    fin_cases v <;> decide
  omega

theorem K33_3_degenerate : Up.IsDegenerate K33 3 := by
  intro s hs
  obtain ⟨v, hv⟩ := hs
  refine ⟨v, hv, ?_⟩
  calc (Up.neighborsWithin K33 s v).card ≤ (Up.neighborsWithin K33 Finset.univ v).card := by
        unfold Up.neighborsWithin
        exact Finset.card_le_card (fun x hx => by
          simp only [Finset.mem_filter] at hx ⊢; exact ⟨Finset.mem_univ _, hx.2⟩)
    _ = 3 := by
        unfold Up.neighborsWithin
        rw [Finset.filter_congr_decidable]
        fin_cases v <;> decide
    _ ≤ 3 := le_rfl

/-! Row "Degeneracy: every subset, not only the whole graph". K_{3,3} plus one pendant vertex
(vertex 6, joined to vertex 0) has a vertex of degree 1, so the whole graph has a vertex with at most 2
neighbours; but its K_{3,3} part has none. Checked with the claim's own `IsDegenerate`. -/

/-- K_{3,3} on {0,...,5} (sides {0,1,2} and {3,4,5}) plus vertex 6 joined to 0. -/
def K33p : SimpleGraph (Fin 7) :=
  SimpleGraph.fromRel (fun i j : Fin 7 => (i.val < 3 ∧ 3 ≤ j.val ∧ j.val < 6) ∨ (i.val = 0 ∧ j.val = 6))

instance : DecidableRel K33p.Adj := fun i j =>
  decidable_of_iff (i ≠ j ∧ (((i.val < 3 ∧ 3 ≤ j.val ∧ j.val < 6) ∨ (i.val = 0 ∧ j.val = 6)) ∨
      ((j.val < 3 ∧ 3 ≤ i.val ∧ i.val < 6) ∨ (j.val = 0 ∧ i.val = 6))))
    (by simp [K33p, SimpleGraph.fromRel_adj])

theorem K33p_whole_graph_has_low_vertex :
    ∃ v ∈ (Finset.univ : Finset (Fin 7)),
      (TwoDegenerateGraphs.neighborsWithin K33p Finset.univ v).card ≤ 1 := by
  refine ⟨6, Finset.mem_univ _, ?_⟩
  unfold TwoDegenerateGraphs.neighborsWithin
  rw [Finset.filter_congr_decidable]
  decide

theorem K33p_not_2_degenerate : ¬ TwoDegenerateGraphs.IsDegenerate 2 K33p := by
  intro h
  obtain ⟨v, hv, hc⟩ := h (Finset.univ.filter (fun v : Fin 7 => v.val < 6)) ⟨0, by simp⟩
  have key : ∀ w ∈ (Finset.univ.filter (fun v : Fin 7 => v.val < 6)),
      ((Finset.univ.filter (fun v : Fin 7 => v.val < 6)).filter (K33p.Adj w)).card = 3 := by
    decide
  have := key v hv
  unfold TwoDegenerateGraphs.neighborsWithin at hc
  rw [Finset.filter_congr_decidable] at hc
  omega

/-! Row "Direction of `Free`" (used by `extremalNumber`): `A.Free B` must mean "B contains no copy
of A". A triangle is free in the empty graph on 5 vertices; the empty graph on 2 vertices is not free
in the triangle. -/

theorem triangle_free_in_empty : (⊤ : SimpleGraph (Fin 3)).Free (⊥ : SimpleGraph (Fin 5)) := by
  rintro ⟨f⟩
  have h := f.toHom.map_adj (show (⊤ : SimpleGraph (Fin 3)).Adj 0 1 by decide)
  simp at h

theorem empty_not_free_in_triangle : ¬ (⊥ : SimpleGraph (Fin 2)).Free (⊤ : SimpleGraph (Fin 3)) := by
  rw [SimpleGraph.not_free]
  exact ⟨⟨⟨Fin.castLE (by norm_num : 2 ≤ 3), fun h => by simp at h⟩, Fin.castLE_injective (by norm_num : 2 ≤ 3)⟩⟩

end PapexBreak

#print axioms PapexBreak.claim_is_not_U
#print axioms PapexBreak.claim_gives_Uvar
#print axioms PapexBreak.same_degenerate
#print axioms PapexBreak.U_unfolded
#print axioms PapexBreak.K33_bipartite
#print axioms PapexBreak.K33_not_2_degenerate
#print axioms PapexBreak.K33_3_degenerate
#print axioms PapexBreak.K33p_whole_graph_has_low_vertex
#print axioms PapexBreak.K33p_not_2_degenerate
#print axioms PapexBreak.triangle_free_in_empty
#print axioms PapexBreak.empty_not_free_in_triangle
