/-
Papex break attempt on the Erdős 367 claim (mnn31/erdos-367-palomar): how do the claim's theorems relate
to formal-conjectures? Decided by the Lean kernel.

Checked inside the claim's own project (mnn31/erdos-367-palomar @ 9f8decc54a5d, Lean v4.35.0-rc2, Mathlib
v4.35.0-rc2) with `lake env lean Attack.lean`. Pasted from google-deepmind/formal-conjectures, main of
2026-12-09 (commit 39ed5487): `BU` (= `Erdos367.B`, FormalConjectures/ErdosProblems/367.lean, last changed in
d9f6ffa8), `higher_full_parts_U` (= `erdos_367.variants.higher_full_parts`, same file), `radicalU` and `abcU`
(= `ABC.radical` and the statement of `ABC.abc`, FormalConjectures/Wikipedia/ABC.lean). Everything else is the
claim's own compiled code (`Solution.lean` and the library it imports), not pasted.
`even_gives_upstream_for_even_r` is a short proof of ours (choice ε = 1/(2(r−1))), not `rfl`.
The last `example` is a deliberate wrong control: it must be refused.
-/
import Mathlib
import Solution

open Asymptotics Filter

namespace PapexBreak

/-- Pasted from upstream (`Erdos367.B`). -/
def BU (r n : ℕ) : ℕ :=
  ∏ i ∈ n.factorization.support with r ≤ n.factorization i, i ^ n.factorization i

theorem B_same (r n : ℕ) : BU r n = Erdos367.B r n := rfl

/-- Pasted from upstream (`ABC.radical`). -/
def radicalU (n : ℕ) : ℕ := n.primeFactors.prod id

/-- Pasted from upstream: the type of `ABC.abc`, i.e. what `type_of% ABC.abc` stands for in PR #8897. -/
def abcU : Prop := ∀ (ε : ℝ) (_hε : 0 < ε),
    {(a, b, c) : ℕ × ℕ × ℕ | 0 < a ∧ 0 < b ∧ 0 < c ∧ ({a, b, c} : Set ℕ).Pairwise Nat.Coprime ∧
    a + b = c ∧ (radicalU <| a * b * c : ℝ)^(1 + ε) < c}.Finite

/-- The claim's hypothesis `ABC.abcConjecture` is upstream's abc statement (definitional unfolding). -/
theorem abc_same : ABC.abcConjecture ↔ abcU := Iff.rfl

/-- Pasted from upstream main: `erdos_367.variants.higher_full_parts` (marked solved there, with a proof in
another repository). -/
def higher_full_parts_U : Prop :=
    ∀ r k : ℕ, 3 ≤ r → 2 ≤ k → ∃ ε : ℝ, 0 < ε ∧
      atTop.limsup (fun n ↦
        ((∏ m ∈ .Ico n (n + k), BU r m : ℕ) / (n : ℝ) ^ (1 + ε) |>.toEReal)) = ⊤

/-- The claim's even-r theorem gives the upstream statement for every even r ≥ 4. -/
theorem even_gives_upstream_for_even_r (r k : ℕ) (hr : 3 ≤ r) (he : Even r) (hk : 2 ≤ k) :
    ∃ ε : ℝ, 0 < ε ∧
      atTop.limsup (fun n ↦
        ((∏ m ∈ .Ico n (n + k), BU r m : ℕ) / (n : ℝ) ^ (1 + ε) |>.toEReal)) = ⊤ := by
  have hr' : (3 : ℝ) ≤ r := by exact_mod_cast hr
  have hpos : (0 : ℝ) < (r : ℝ) - 1 := by linarith
  refine ⟨1 / (2 * ((r : ℝ) - 1)), by positivity, ?_⟩
  exact Erdos367.erdos_367.variants.higher_full_parts_even r k (by omega) he hk _
    (one_div_lt_one_div_of_lt hpos (by linarith))

/-- The claim's statements as compiled, written out: these are their exact types. -/
example : ∀ r k : ℕ, 2 ≤ r → Even r → 2 ≤ k → ∀ ε : ℝ, ε < 1 / ((r : ℝ) - 1) →
      atTop.limsup (fun n ↦
        ((∏ m ∈ .Ico n (n + k), BU r m : ℕ) / (n : ℝ) ^ (1 + ε) |>.toEReal)) = ⊤ :=
  Erdos367.erdos_367.variants.higher_full_parts_even

example : abcU → ∀ r : ℕ, 2 ≤ r → ∀ ε : ℝ, 1 / ((r : ℝ) - 1) < ε →
      Tendsto (fun n ↦ ((∏ m ∈ .Ico n (n + 2), BU r m : ℕ) : ℝ) / (n : ℝ) ^ (1 + ε))
        atTop (nhds 0) :=
  Erdos367.erdos_367.variants.higher_full_parts_abc_two

/-- r = 2 is an even r: the even theorem includes the case B₂ of the main question, with exponent 2 − δ. -/
example (k : ℕ) (hk : 2 ≤ k) (ε : ℝ) (hε : ε < 1) :
    atTop.limsup (fun n ↦
        ((∏ m ∈ .Ico n (n + k), BU 2 m : ℕ) / (n : ℝ) ^ (1 + ε) |>.toEReal)) = ⊤ :=
  Erdos367.erdos_367.variants.higher_full_parts_even 2 k le_rfl even_two hk ε (by norm_num; exact hε)

end PapexBreak

#print axioms PapexBreak.B_same
#print axioms PapexBreak.abc_same
#print axioms PapexBreak.even_gives_upstream_for_even_r

/-- CONTROL (must be refused): the even theorem offered for every ε < 2/(r−1) instead of 1/(r−1). -/
example : ∀ r k : ℕ, 2 ≤ r → Even r → 2 ≤ k → ∀ ε : ℝ, ε < 2 / ((r : ℝ) - 1) →
      atTop.limsup (fun n ↦
        ((∏ m ∈ .Ico n (n + k), PapexBreak.BU r m : ℕ) / (n : ℝ) ^ (1 + ε) |>.toEReal)) = ⊤ :=
  Erdos367.erdos_367.variants.higher_full_parts_even
