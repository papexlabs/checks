/-
Papex break attempt on the Erdős 180 claim: is the claim's compiled theorem, to the kernel, the statement
that upstream's record links to it? This is a records check, not a check against the source problem:
the upstream file was written from this claim (formal-conjectures PR #4715). Decided by the Lean kernel.

Checked inside the claim's own project (openai/ten-proofs @ 94bc0feb6a9f, Lean v4.32.0, its Mathlib
81a5d257), built, with `lake env lean Attack180.lean` from the project root.

Pasted from google-deepmind/formal-conjectures, main at 39ed5487 (2026-12-09 14:54 UTC),
FormalConjectures/ErdosProblems/180.lean (file last changed in d9f6ffa8): the structure `FiniteGraph`,
the definitions `FamilyFree`, `familyExtremal`, `IsCyclicFamily`, `IsCompactFamily`, and the statements
of `erdos_180` and `erdos_180.variants.counterexample`. No helper from FormalConjecturesForMathlib is
needed. Upstream `erdos_180` is already the negation `¬ ∀ family, ...`; below, `U` is the part after
`¬`. Upstream uses Lean v4.33.1 and a newer Mathlib; the claim's is used here.

Because the pasted `FiniteGraph` is a new structure, a family of the claim's type is not literally a
family of the pasted type. So the main check is done twice:
- `claim_is_not_Uc`: the pasted definitions over the claim's own `FiniteGraph`; accepted by
  unfolding only (no proof steps);
- `claim_is_not_U`: the fully pasted statement, with a short proof that moves a family across the
  one-to-one map between the two structures. That proof is ours.
-/
import Mathlib
import CompactnessAndDegeneracy

namespace PapexBreak

open Filter SimpleGraph

/-- pasted from upstream 180.lean -/
structure FiniteGraph where
  order : ℕ
  graph : SimpleGraph (Fin order)

/-- pasted from upstream 180.lean -/
def FamilyFree (family : Finset FiniteGraph) {n : ℕ} (host : SimpleGraph (Fin n)) : Prop :=
  ∀ forbidden ∈ family, forbidden.graph.Free host

open scoped Classical in
/-- pasted from upstream 180.lean -/
noncomputable def familyExtremal (family : Finset FiniteGraph) (n : ℕ) : ℕ :=
  (Finset.univ.filter (FamilyFree family)).sup
    fun host : SimpleGraph (Fin n) => host.edgeFinset.card

/-- pasted from upstream 180.lean -/
def IsCyclicFamily (family : Finset FiniteGraph) : Prop :=
  ∀ forbidden ∈ family, ¬ forbidden.graph.IsAcyclic

/-- pasted from upstream 180.lean -/
def IsCompactFamily (family : Finset FiniteGraph) : Prop :=
  ∃ forbidden ∈ family, ∃ C : ℝ, 0 < C ∧
    ∀ᶠ n : ℕ in atTop,
      (extremalNumber n forbidden.graph : ℝ) ≤ C * (familyExtremal family n : ℝ)

/-- upstream `erdos_180` without its leading `¬`, pasted -/
def U : Prop :=
  ∀ family : Finset FiniteGraph, family.Nonempty → IsCyclicFamily family → IsCompactFamily family

/-- upstream `erdos_180.variants.counterexample`, pasted -/
def Uvar : Prop :=
    ∃ family : Finset FiniteGraph,
      family.Nonempty ∧
      (∀ forbidden ∈ family,
        forbidden.graph.Connected ∧ forbidden.graph.IsBipartite ∧
          ¬ forbidden.graph.IsAcyclic) ∧
      ¬ IsCompactFamily family

/-! The same pasted text, over the claim's own `FiniteGraph`. -/
namespace C
abbrev FiniteGraph := CompactnessConjecture.FiniteGraph

def FamilyFree (family : Finset FiniteGraph) {n : ℕ} (host : SimpleGraph (Fin n)) : Prop :=
  ∀ forbidden ∈ family, forbidden.graph.Free host

open scoped Classical in
noncomputable def familyExtremal (family : Finset FiniteGraph) (n : ℕ) : ℕ :=
  (Finset.univ.filter (FamilyFree family)).sup
    fun host : SimpleGraph (Fin n) => host.edgeFinset.card

def IsCyclicFamily (family : Finset FiniteGraph) : Prop :=
  ∀ forbidden ∈ family, ¬ forbidden.graph.IsAcyclic

def IsCompactFamily (family : Finset FiniteGraph) : Prop :=
  ∃ forbidden ∈ family, ∃ C : ℝ, 0 < C ∧
    ∀ᶠ n : ℕ in atTop,
      (extremalNumber n forbidden.graph : ℝ) ≤ C * (familyExtremal family n : ℝ)

def U : Prop :=
  ∀ family : Finset FiniteGraph, family.Nonempty → IsCyclicFamily family → IsCompactFamily family
end C

/-- Row "Upstream record" (1): accepted by unfolding only. -/
theorem claim_is_not_Uc : ¬ C.U := CompactnessConjecture.not_erdos_180

/-- The one-to-one map from the claim's structure to the pasted one. -/
def toUp (G : CompactnessConjecture.FiniteGraph) : FiniteGraph := ⟨G.order, G.graph⟩

theorem toUp_injective : Function.Injective toUp := by
  rintro ⟨a, g⟩ ⟨b, h⟩ hab
  simp only [toUp, FiniteGraph.mk.injEq] at hab
  obtain ⟨rfl, hh⟩ := hab
  cases hh
  rfl

def toUpEmb : CompactnessConjecture.FiniteGraph ↪ FiniteGraph := ⟨toUp, toUp_injective⟩

theorem familyFree_map (F : Finset CompactnessConjecture.FiniteGraph) {n : ℕ}
    (host : SimpleGraph (Fin n)) :
    FamilyFree (F.map toUpEmb) host ↔ CompactnessConjecture.FamilyFree F host := by
  simp [FamilyFree, CompactnessConjecture.FamilyFree, toUpEmb, toUp]

theorem familyExtremal_map (F : Finset CompactnessConjecture.FiniteGraph) (n : ℕ) :
    familyExtremal (F.map toUpEmb) n = CompactnessConjecture.familyExtremal F n := by
  classical
  unfold familyExtremal CompactnessConjecture.familyExtremal
  have hs : (Finset.univ.filter (FamilyFree (F.map toUpEmb)) : Finset (SimpleGraph (Fin n))) =
      Finset.univ.filter (CompactnessConjecture.FamilyFree F) := by
    ext host; simp [familyFree_map]
  convert congrArg (fun s => s.sup fun host : SimpleGraph (Fin n) => host.edgeFinset.card) hs

/-- Row "Upstream record" (2): the claim's `not_erdos_180` gives the fully pasted `¬ U`. -/
theorem claim_is_not_U : ¬ U := by
  intro hU
  apply CompactnessConjecture.not_erdos_180
  intro F hne hcyc
  have hne' : (F.map toUpEmb).Nonempty := by simpa using hne
  have hcyc' : IsCyclicFamily (F.map toUpEmb) := by
    intro x hx
    simp only [Finset.mem_map] at hx
    obtain ⟨y, hy, rfl⟩ := hx
    exact hcyc y hy
  obtain ⟨G, hG, K, hK, hev⟩ := hU _ hne' hcyc'
  simp only [Finset.mem_map] at hG
  obtain ⟨y, hy, rfl⟩ := hG
  refine ⟨y, hy, K, hK, ?_⟩
  simp only [familyExtremal_map] at hev
  exact hev

/-- The upstream variant, from the claim's `compactnessCounterexample_bigO`. -/
theorem claim_gives_Uvar : Uvar := by
  obtain ⟨F, -, hne, hmem, -, -, -, hnc, -⟩ := CompactnessConjecture.compactnessCounterexample_bigO
  refine ⟨F.map toUpEmb, by simpa using hne, ?_, ?_⟩
  · intro x hx
    simp only [Finset.mem_map] at hx
    obtain ⟨y, hy, rfl⟩ := hx
    exact hmem y hy
  · rintro ⟨G, hG, K, hK, hev⟩
    simp only [Finset.mem_map] at hG
    obtain ⟨y, hy, rfl⟩ := hG
    simp only [familyExtremal_map] at hev
    exact hnc ⟨y, hy, K, hK, hev⟩

/-! Row "Family extremal number not trivially small". If `familyExtremal` were 0 or bounded for a
cyclic family because of how it is defined, `¬ IsCompactFamily` would follow for free. It is not:
every acyclic host is family-free, so the star on n vertices counts, and familyExtremal ≥ n - 1. -/

theorem acyclic_host_free (F : Finset FiniteGraph) (hF : IsCyclicFamily F) {n : ℕ}
    (host : SimpleGraph (Fin n)) (hh : host.IsAcyclic) : FamilyFree F host := by
  intro G hG hc
  obtain ⟨c⟩ := hc
  exact hF G hG (hh.comap c.toHom c.injective)

theorem familyExtremal_ge (F : Finset FiniteGraph) (hF : IsCyclicFamily F) (n : ℕ) (hn : 0 < n) :
    n - 1 ≤ familyExtremal F n := by
  classical
  have hstar := SimpleGraph.isTree_starGraph (⟨0, hn⟩ : Fin n)
  have hcard := hstar.card_edgeFinset
  simp only [Fintype.card_fin] at hcard
  unfold familyExtremal
  have hmem : starGraph (⟨0, hn⟩ : Fin n) ∈
      (Finset.univ.filter (FamilyFree F) : Finset (SimpleGraph (Fin n))) := by
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    exact acyclic_host_free F hF _ hstar.isAcyclic
  have hle := Finset.le_sup (f := fun host : SimpleGraph (Fin n) => host.edgeFinset.card) hmem
  have : (starGraph (⟨0, hn⟩ : Fin n)).edgeFinset.card = n - 1 := by
    have := hcard; convert (by omega : (starGraph (⟨0, hn⟩ : Fin n)).edgeFinset.card = n - 1)
  rw [← this]
  convert hle using 3
  rfl

/-- A one-member family has the ordinary extremal number. -/
theorem familyExtremal_singleton (G : FiniteGraph) (n : ℕ) :
    familyExtremal {G} n = extremalNumber n G.graph := by
  classical
  unfold familyExtremal extremalNumber
  congr 1
  ext host
  simp [FamilyFree]

end PapexBreak

#print axioms PapexBreak.claim_is_not_Uc
#print axioms PapexBreak.claim_is_not_U
#print axioms PapexBreak.claim_gives_Uvar
#print axioms PapexBreak.familyExtremal_ge
#print axioms PapexBreak.familyExtremal_singleton
