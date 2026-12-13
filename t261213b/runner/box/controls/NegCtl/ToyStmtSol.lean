-- Negative control (changed statement): the solution states NegCtl.toy with an extra conjunct, so its
-- statement differs from ToyChallenge's. Comparator must report a statement mismatch.
theorem NegCtl.toy : (2 : Nat) + 2 = 4 ∧ True := ⟨by decide, trivial⟩
