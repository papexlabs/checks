/-
Papex break attempt on the Erdős 583 claim (shaikidris/gallai-two-exception): how do the claim's theorems
relate to the upstream statement and to the claim's own sentence? Decided by the Lean kernel.

Checked inside the claim's own project (shaikidris/gallai-two-exception @ 5f4130a2e14b, Lean v4.35.0-rc3, Mathlib
c55e6e786f49) with `lake env lean Attack.lean`. Pasted from google-deepmind/formal-conjectures, main of 2026-12-09
(commit 39ed5487): `IsPathSubgraph` (FormalConjectures/ErdosProblems/583.lean, last changed in 6fbb54f2,
2026-09-18), `IsDecompositionU` (= `SimpleGraph.IsDecomposition`, FormalConjecturesForMathlib/Combinatorics/
SimpleGraph/Decomposition.lean) and the conclusion of `erdos_583`. Everything else is the claim's own compiled
code (`Solution.lean` and the library it imports), not pasted. The bridge from the claim's `Decomposition` to
upstream's, `ceil_half`, `start_ne_finish`, `two_paths_at`, `degree_pos` and the bow-tie checks are short proofs of
ours, not `rfl`. The last `example` is a deliberate wrong control: it must be refused.
-/
import Mathlib
import Solution

open SimpleGraph

namespace PapexBreak

universe u

/-- Pasted from upstream (`Erdos583.IsPathSubgraph`). -/
def IsPathSubgraph {V : Type*} {G : SimpleGraph V} (H : G.Subgraph) : Prop :=
  ∃ (u v : V) (p : G.Walk u v), p.IsPath ∧ H = p.toSubgraph

/-- Pasted from upstream (`SimpleGraph.IsDecomposition`). -/
def IsDecompositionU {V : Type*} (G : SimpleGraph V) (D : Finset G.Subgraph) : Prop :=
  Set.PairwiseDisjoint (D : Set G.Subgraph) (fun H ↦ H.edgeSet) ∧
  (⋃ H ∈ D, H.edgeSet) = G.edgeSet

/-- The budgets are the same: `(n + 1) / 2` in ℕ is `⌈n / 2⌉₊` computed in ℚ. -/
theorem ceil_half (n : ℕ) : (n + 1) / 2 = ⌈(n : ℚ) / 2⌉₊ := by
  rcases Nat.even_or_odd n with ⟨k, rfl⟩ | ⟨k, rfl⟩
  · have h1 : (k + k + 1) / 2 = k := by omega
    have h2 : ((k + k : ℕ) : ℚ) / 2 = (k : ℚ) := by push_cast; ring
    rw [h1, h2, Nat.ceil_natCast]
  · have h1 : (2 * k + 1 + 1) / 2 = k + 1 := by omega
    rw [h1, eq_comm, Nat.ceil_eq_iff (by omega), Nat.add_sub_cancel]
    push_cast
    constructor <;> linarith

/-- The claim's decomposition (indexed nonempty simple paths, every edge in exactly one) gives an upstream
decomposition (a finite set of path subgraphs, edge sets pairwise disjoint, union = all edges) with at most as
many members. -/
theorem decomposition_to_upstream {V : Type u} (G : SimpleGraph V) (D : Gallai.Decomposition G) :
    ∃ S : Finset G.Subgraph, (∀ H ∈ S, IsPathSubgraph H) ∧ IsDecompositionU G S ∧ S.card ≤ D.size := by
  classical
  let f : Fin D.size → G.Subgraph := fun i => (D.path i).walk.toSubgraph
  refine ⟨Finset.univ.image f, ?_, ⟨?_, ?_⟩, ?_⟩
  · intro H hH
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hH
    exact ⟨_, _, (D.path i).walk, (D.path i).isPath, rfl⟩
  · intro H1 hH1 H2 hH2 hne
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hH1)
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hH2)
    have hij : i ≠ j := fun h => hne (h ▸ rfl)
    rw [Function.onFun, Set.disjoint_left]
    intro e he1 he2
    rw [Walk.edgeSet_toSubgraph] at he1 he2
    have heG : e ∈ G.edgeSet := (D.path i).walk.edges_subset_edgeSet he1
    obtain ⟨k, -, hk⟩ := D.covers e heG
    exact hij ((hk i he1).trans (hk j he2).symm)
  · ext e
    simp only [Set.mem_iUnion, Finset.mem_image, Finset.mem_univ, true_and, exists_prop]
    constructor
    · rintro ⟨H, ⟨i, rfl⟩, he⟩
      exact SimpleGraph.Subgraph.edgeSet_subset _ he
    · intro he
      obtain ⟨i, hi, -⟩ := D.covers e he
      refine ⟨f i, ⟨i, rfl⟩, ?_⟩
      show e ∈ ((D.path i).walk.toSubgraph).edgeSet
      rw [Walk.edgeSet_toSubgraph]
      exact hi
  · exact Finset.card_image_le.trans (by simp)

/-- So the claim's `ceiling_bound` is the upstream statement `erdos_583` for every connected graph with at most two
even vertices that have more than three even neighbours. -/
theorem ceiling_bound_gives_U {V : Type u} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (hG : G.Connected)
    (hcount : (Finset.univ.filter
      (fun v : V => Even (G.degree v) ∧ 3 < Gallai.eDegree G v)).card ≤ 2) :
    ∃ D : Finset G.Subgraph,
      (∀ H ∈ D, IsPathSubgraph H) ∧
      IsDecompositionU G D ∧
      D.card ≤ ⌈(Fintype.card V : ℚ) / 2⌉₊ := by
  obtain ⟨D, hD⟩ := Gallai.Submission.ceiling_bound G hG hcount
  obtain ⟨S, h1, h2, h3⟩ := decomposition_to_upstream G D
  exact ⟨S, h1, h2, h3.trans (hD.trans (ceil_half _).le)⟩

/-- A path of the claim's kind never starts and ends at the same vertex, so an endpoint count of 2 at `h` means
two different paths end at `h`. -/
theorem start_ne_finish {V : Type u} {G : SimpleGraph V} (P : Gallai.NonemptyPath G) : P.start ≠ P.finish := by
  rcases P with ⟨s, f, w, hp, hne⟩
  dsimp only
  rintro rfl
  exact hne (Walk.isPath_iff_nil.mp hp)

theorem two_paths_at {V : Type u} [Fintype V] [DecidableEq V] {G : SimpleGraph V}
    (D : Gallai.Decomposition G) (v : V) (h2 : 2 ≤ D.endpointCount v) :
    2 ≤ (Finset.univ.filter fun i => (D.path i).start = v ∨ (D.path i).finish = v).card := by
  classical
  refine h2.trans ?_
  unfold Gallai.Decomposition.endpointCount
  rw [Finset.card_filter]
  refine Finset.sum_le_sum fun i _ => ?_
  have := start_ne_finish (D.path i)
  by_cases hs : (D.path i).start = v <;> by_cases hf : (D.path i).finish = v
  · exact absurd (hs.trans hf.symm) this
  all_goals simp [hs, hf]

/-- The hypothesis `0 < G.degree h` of `prescribed_endpoint` is implied by the others (connected, h ≠ x). -/
theorem degree_pos {V : Type u} [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (hG : G.Connected) {h x : V} (hne : h ≠ x) : 0 < G.degree h := by
  obtain ⟨p⟩ := hG.preconnected h x
  cases p with
  | nil => exact absurd rfl hne
  | cons hadj _ => exact (G.degree_pos_iff_exists_adj h).mpr ⟨_, hadj⟩

/-- The claim's sentence, "for each of h and x there is an edge partition into at most ⌈n/2⌉ simple paths, at least
two of which end at that vertex", follows from `prescribed_endpoint` without its extra hypothesis. -/
theorem quote_each_of_h_and_x {V : Type u} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (h x : V) (hconn : G.Connected) (hne : h ≠ x)
    (hhEven : Even (G.degree h)) (hxEven : Even (G.degree x))
    (hcap : ∀ a, Even (G.degree a) → a ≠ h → a ≠ x → Gallai.eDegree G a ≤ 3) :
    ∀ y ∈ ({h, x} : Set V), ∃ D : Gallai.Decomposition G,
      D.size ≤ ⌈(Fintype.card V : ℚ) / 2⌉₊ ∧
      2 ≤ (Finset.univ.filter fun i => (D.path i).start = y ∨ (D.path i).finish = y).card := by
  intro y hy
  rcases hy with rfl | hy
  · obtain ⟨D, hs, he⟩ := Gallai.Submission.prescribed_endpoint G y x hconn hne
      (degree_pos G hconn hne) hhEven hxEven hcap
    exact ⟨D, hs.trans (ceil_half _).le, two_paths_at D y he⟩
  · rw [Set.mem_singleton_iff] at hy
    subst hy
    obtain ⟨D, hs, he⟩ := Gallai.Submission.prescribed_endpoint G y h hconn (Ne.symm hne)
      (degree_pos G hconn (Ne.symm hne)) hxEven hhEven (fun a ha h1 h2 => hcap a ha h2 h1)
    exact ⟨D, hs.trans (ceil_half _).le, two_paths_at D y he⟩

/-- A witness that the hypotheses can be met with an unbounded exception: the bow-tie (two triangles 0-1-2 and
0-3-4 sharing vertex 0). Every degree is even (0 has 4, the rest 2); vertex 0 has four even neighbours. -/
def bowtie : SimpleGraph (Fin 5) where
  Adj a b := a ≠ b ∧ (a.val = 0 ∨ b.val = 0 ∨ (a.val ≤ 2 ∧ b.val ≤ 2) ∨ (3 ≤ a.val ∧ 3 ≤ b.val))
  symm := ⟨fun _ _ h => ⟨h.1.symm, by rcases h with ⟨-, h⟩; omega⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

instance : DecidableRel bowtie.Adj := fun a b =>
  inferInstanceAs (Decidable (a ≠ b ∧ (a.val = 0 ∨ b.val = 0 ∨ (a.val ≤ 2 ∧ b.val ≤ 2) ∨
    (3 ≤ a.val ∧ 3 ≤ b.val))))

theorem bowtie_connected : bowtie.Connected := by
  have h0 : ∀ v : Fin 5, bowtie.Reachable 0 v := by
    intro v
    by_cases hv : v = 0
    · subst hv; rfl
    · exact Adj.reachable ⟨Ne.symm hv, Or.inl rfl⟩
  exact ⟨fun u v => (h0 u).symm.trans (h0 v)⟩

theorem bowtie_facts :
    bowtie.degree 0 = 4 ∧ Gallai.eDegree bowtie 0 = 4 ∧ (∀ v, Even (bowtie.degree v)) ∧
    (∀ a, Even (bowtie.degree a) → a ≠ 0 → a ≠ 1 → Gallai.eDegree bowtie a ≤ 3) := by
  decide

/-- `prescribed_endpoint` applies to the bow-tie with h = 0 (four even neighbours) and x = 1. -/
example : ∃ D : Gallai.Decomposition bowtie, D.size ≤ 3 ∧ 2 ≤ D.endpointCount 0 :=
  Gallai.Submission.prescribed_endpoint bowtie 0 1 bowtie_connected (by decide) (by decide)
    (bowtie_facts.2.2.1 0) (bowtie_facts.2.2.1 1) bowtie_facts.2.2.2

end PapexBreak

#print axioms PapexBreak.ceil_half
#print axioms PapexBreak.ceiling_bound_gives_U
#print axioms PapexBreak.quote_each_of_h_and_x
#print axioms PapexBreak.bowtie_facts

/-- CONTROL (must be refused): `ceil_half` offered for the floor `n / 2` instead of `(n + 1) / 2`. -/
example : ∀ n : ℕ, n / 2 = ⌈(n : ℚ) / 2⌉₊ := PapexBreak.ceil_half
