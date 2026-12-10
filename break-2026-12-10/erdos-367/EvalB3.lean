/-
Papex break attempt on the Erdős 367 claim: the claim's `Erdos367.B 3 n` and `Erdos367.B 4 n` for n = 1 … 3000,
by evaluation (Lean's compiled code, not the kernel). `b3.py` compares `B 3` with OEIS A360540 ("cubefull part
of n") and `B 4` with an independent Python computation by trial division.
Run inside the claim's project (mnn31/erdos-367-palomar @ 9f8decc54a5d) with `lake env lean EvalB3.lean`.
-/
import Mathlib
import Solution

#eval IO.println ("B3 " ++ toString ((List.range' 1 3000).map (fun n => Erdos367.B 3 n)))
#eval IO.println ("B4 " ++ toString ((List.range' 1 3000).map (fun n => Erdos367.B 4 n)))
