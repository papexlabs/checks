/-
Papex break attempt on the Erdős 367 claim: the claim's `Erdos367.B 2 n` for n = 1 … 3000, by evaluation
(Lean's compiled code, not the kernel). `b2.py` compares the list with OEIS A057521 ("powerful part of n").
Run inside the claim's project (mnn31/erdos-367-palomar @ 9f8decc54a5d) with `lake env lean EvalB.lean`.
-/
import Mathlib
import Solution

#eval IO.println (toString ((List.range' 1 3000).map (fun n => Erdos367.B 2 n)))
