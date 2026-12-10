/-
Control for Attack183.lean: statements of a visibly different type from the claim's theorem
(not all of them false), and, at the end, pasted definitions with one detail changed. Each `example` below must be REFUSED by the
kernel/elaborator; an error on each line is the expected output. If any of them were accepted, an
acceptance in Attack183.lean would mean nothing.
Checked in the same project with `lake env lean Control183.lean`.
-/
import Mathlib
import MulticolorTriangleRamsey

open Filter ErdosProblems.MulticolourTriangleRamsey

-- exponent 1/2 instead of 1/3 (a stronger bound than the one stated in the claim's theorem)
example : ∀ k : ℕ, 2 ≤ k →
    (((1 : ℝ) / (6 * Real.exp 38)) * (k : ℝ) ^ ((1 : ℝ) / 2) / Real.log (k : ℝ)) ^ k ≤
      (triangleRamseyNumber k : ℝ) :=
  erdos_problem_183_explicit.1

-- constant e^37 instead of e^38
example : ∀ k : ℕ, 2 ≤ k →
    (((1 : ℝ) / (6 * Real.exp 37)) * (k : ℝ) ^ ((1 : ℝ) / 3) / Real.log (k : ℝ)) ^ k ≤
      (triangleRamseyNumber k : ℝ) :=
  erdos_problem_183_explicit.1

-- limit to -∞ instead of +∞
example : Tendsto (fun k : ℕ => (triangleRamseyNumber k : ℝ) ^ ((1 : ℝ) / (k : ℝ))) atTop atBot :=
  erdos_183

/-! Unfolding control: the upstream definitions pasted under new names, as in Attack183.lean, but with
one detail changed (a monochromatic K4 instead of a triangle). In Attack183.lean the correct paste is
accepted by unfolding only; here the same step must be refused. -/
namespace UnfoldControl
def CliqueFreeL {V ι : Type*} (C : SimpleGraph.TopEdgeLabeling V ι) (n : ℕ) : Prop :=
  ∀ i : ι, (C.labelGraph i).CliqueFree n
def ForcesMonochromaticTriangle (n k : ℕ) : Prop :=
  ∀ C : SimpleGraph.TopEdgeLabeling (Fin n) (Fin k), ¬ CliqueFreeL C 4
noncomputable def multicolourTriangleRamsey (k : ℕ) : ℕ :=
  sInf {n : ℕ | ForcesMonochromaticTriangle n k}
-- changed detail: CliqueFree 4
example : Tendsto (fun k : ℕ => (multicolourTriangleRamsey k : ℝ) ^ ((1 : ℝ) / (k : ℝ))) atTop atTop :=
  erdos_183
end UnfoldControl
