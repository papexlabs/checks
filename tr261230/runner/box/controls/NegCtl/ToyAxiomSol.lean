-- Negative control (extra axiom): the right statement, proved from a new axiom. Comparator must reject the axiom.
axiom NegCtl.extraAx : False
theorem NegCtl.toy : (2 : Nat) + 2 = 4 := NegCtl.extraAx.elim
