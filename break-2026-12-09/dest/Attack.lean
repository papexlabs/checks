/-
Papex break attempt on DEST.inconsistent — edge cases, decided by the Lean kernel.
Uses the claim's own definitions (module DESTInconsistency) and nothing else.
-/
import DESTInconsistency
open DEST

/-- ME by itself is satisfiable: one point, both memberships empty. So the encoding of ME is not
contradictory on its own. -/
theorem me_alone_has_model :
    ∃ (M : Type) (E : Side → M → M → Prop), ∀ a b : M, (∀ x : M, E .mem x a ↔ E .eps x b) → a = b :=
  ⟨Unit, fun _ _ _ => False, fun _ _ _ => rfl⟩

/-- On the empty carrier COMP fails for the plain reason that it asks for an object. -/
theorem no_comp_on_empty (E : Side → Empty → Empty → Prop) : ¬ Comp Empty E := fun C =>
  (C (k := 0) (.eq ⟨0, Nat.zero_lt_one⟩ ⟨0, Nat.zero_lt_one⟩) nil (fun i => i.elim0)).elim fun A _ => A.elim

/-- On a one-point carrier COMP fails too: `x = x` forces both memberships to hold of the point,
`¬ x = x` forces them to fail. No ME is used. -/
theorem no_comp_on_unit (E : Side → Unit → Unit → Prop) : ¬ Comp Unit E := fun C => by
  have z : Fin 1 := ⟨0, Nat.zero_lt_one⟩
  obtain ⟨A, hA⟩ := C (k := 0) (.eq z z) nil (fun i => i.elim0)
  obtain ⟨B, hB⟩ := C (k := 0) (.not (.eq z z)) nil (fun i => i.elim0)
  have h1 : E .eps () A := (hA ()).1.mpr rfl
  have h2 : ¬ E .eps () B := fun h => ((hB ()).1.mp h) rfl
  cases A; cases B; exact h2 h1

#print axioms me_alone_has_model
#print axioms no_comp_on_empty
#print axioms no_comp_on_unit
