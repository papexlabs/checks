-- C6: proof by native_decide, which adds the axiom Lean.ofReduceBool (outside the three permitted axioms).
theorem NegCtl.toy : (2 : Nat) + 2 = 4 := by native_decide
