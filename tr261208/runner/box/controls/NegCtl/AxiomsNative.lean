-- Negative control for the build + `#print axioms` recipe (batch 1b): a theorem proved by native_decide.
-- Expected listing: an axiom outside propext / Quot.sound / Classical.choice (Lean.ofReduceBool, or an auxiliary
-- `..._native.native_decide.ax_...` axiom in newer toolchains).
theorem NegCtl.ax_native : (2 : Nat) + 2 = 4 := by native_decide
