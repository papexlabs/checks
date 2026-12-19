-- Negative controls for the build + `#print axioms` recipe. Expected listings:
--   ax_good: no axioms; ax_sorry: sorryAx; ax_extra: NegCtl.axExtra; ax_classical: propext, Classical.choice, Quot.sound
theorem NegCtl.ax_good : (2 : Nat) + 2 = 4 := by decide
theorem NegCtl.ax_sorry : (2 : Nat) + 2 = 4 := by sorry
axiom NegCtl.axExtra : False
theorem NegCtl.ax_extra : (2 : Nat) + 2 = 4 := NegCtl.axExtra.elim
theorem NegCtl.ax_classical : ∀ p : Prop, p ∨ ¬p := Classical.em
