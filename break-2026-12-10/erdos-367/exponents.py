"""Erdős 367: do the claim's own lower bounds (k >= 2, so k = 2 included) ever exceed the exponent its abc theorem
allows for k = 2? Exact fractions. Under abc the theorem says prod/n^(1+e) -> 0 for every e > 1/(r-1), i.e. no
exponent above r/(r-1). This check has no power: cap - odd formula = 1/((r-1) r (r^2-r+1)) > 0 for every r, so it can
only come out one way, and even the other outcome would not go against the claim (two kernel-accepted theorems with a
lower exponent above the cap would be a Lean refutation of abc). What it does show is the quote's word "exactly"
for even r, r = 3 and r = 5."""
from fractions import Fraction as F
def lower(r):
    out = []
    if r % 2 == 0: out.append(('even', 1 + F(1, r - 1)))     # every e < 1/(r-1)
    if r == 3: out.append(('three', F(3, 2)))
    if r == 5: out.append(('five', F(5, 4)))
    if r >= 5 and r % 2 == 1: out.append(('odd', 1 + F(r * r + 1, r * (r * r - r + 1))))
    return out
worst = None; bad = []; eq = []
for r in range(2, 5001):
    cap = 1 + F(1, r - 1)
    for name, th in lower(r):
        if th > cap: bad.append((r, name, th, cap))
        if th == cap: eq.append((r, name))
        gap = cap - th
        if worst is None or gap < worst[0]: worst = (gap, r, name)
print('r in [2, 5000]: lower exponents above the abc cap r/(r-1):', len(bad), bad[:5])
print('lower exponent equal to the cap (the "exactly r/(r-1)" cases):', len({(r) for r, _ in eq}), 'values of r; odd r among them:', sorted({r for r, _ in eq if r % 2})[:10])
print('odd r >= 7 with gap 0:', [r for r, n in eq if r % 2 and r >= 7])
for r in (5, 7, 9, 11):
    th = 1 + F(r * r + 1, r * (r * r - r + 1)); cap = 1 + F(1, r - 1)
    print(f'  r={r}: odd formula {th} = {float(th):.6f}, cap {cap} = {float(cap):.6f}, cap - formula = {cap - th} = 1/((r-1) r (r^2-r+1)) : {cap - th == F(1, (r - 1) * r * (r * r - r + 1))}')
