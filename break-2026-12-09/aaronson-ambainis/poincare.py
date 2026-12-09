"""Attack B on the Aaronson–Ambainis claim: can a hunt on few variables break `PrintedConjecture`?
Normalisation of the Lean statement: cube {0,1}^N, Var = E[(p - E p)^2], Inf_i = E[(p(X) - p(X^i))^2].
Fact used (Poincaré inequality on the cube, textbook): sum_i Inf_i >= 4 Var, so max_i Inf_i >= 4 Var / N.
With 0 <= p <= 1 we have Var <= 1/4, hence (Var/d)^7 <= Var / (4096 d^7). So for N <= 16384 d^7 the
bound of the statement follows from Poincaré alone: no polynomial on that few variables can violate it.
This script (exact rationals) checks the two facts on random bounded polynomials, as a test of the
reasoning and of our reading of the normalisation; it is not a search that could have found anything."""
import random, itertools
from fractions import Fraction as F
random.seed(20261209)
def run(N, d, trials):
    pts = list(itertools.product((0, 1), repeat=N))
    monos = [S for r in range(d + 1) for S in itertools.combinations(range(N), r)]
    worst = None
    for _ in range(trials):
        co = {S: F(random.randint(-9, 9)) for S in monos}
        val = {x: sum(c for S, c in co.items() if all(x[i] for i in S)) for x in pts}
        lo, hi = min(val.values()), max(val.values())
        if hi == lo: continue
        val = {x: (v - lo) / (hi - lo) for x, v in val.items()}          # now 0 <= p <= 1, degree <= d
        mean = sum(val.values()) / len(pts)
        var = sum((v - mean) ** 2 for v in val.values()) / len(pts)
        inf = []
        for i in range(N):
            flip = lambda x: x[:i] + (1 - x[i],) + x[i + 1:]
            inf.append(sum((val[x] - val[flip(x)]) ** 2 for x in pts) / len(pts))
        assert sum(inf) >= 4 * var, 'Poincaré failed: our reading of the normalisation is wrong'
        assert var <= F(1, 4)
        assert max(inf) >= 4 * var / N >= (var / d) ** 7
        ratio = max(inf) / (var / d) ** 7
        worst = ratio if worst is None else min(worst, ratio)
    return worst
for N, d in [(3, 1), (4, 2), (5, 3), (6, 3), (7, 2)]:
    w = run(N, d, 400)
    print(f'N = {N}, degree <= {d}: 400 random bounded polynomials, smallest max-influence / (Var/d)^7 = {float(w):.3e}')
print('all assertions held: sum of influences >= 4 Var, and max influence >= 4 Var / N >= (Var/d)^7')
