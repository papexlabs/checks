"""Erdős 183, explicit bound: from which k is the claimed lower bound
   ((1/(6 e^38)) * k^(1/3) / log k)^k
at least 1, i.e. from which k does it say more than R(3;k) >= 0?
The base is >= 1 exactly when f(x) = x/3 - log x - log 6 - 38 >= 0, with x = log k (k >= 2).
f decreases on (0, 3) and increases on (3, inf) and f(3) < 0, so there is one root x0 > 3.
Bisection with 60-digit decimals; then the base is checked on both sides of k0 = e^x0."""
from decimal import Decimal as D, getcontext
getcontext().prec = 60
def f(x): return x / 3 - x.ln() - D(6).ln() - 38
lo, hi = D(3), D(1000)
assert f(lo) < 0 < f(hi)
for _ in range(300):
    mid = (lo + hi) / 2
    if f(mid) < 0: lo = mid
    else: hi = mid
k0 = hi.exp()
print(f'root: log k0 = {hi:.15f}, k0 = {k0:.12e}')
for fac in ['0.999999', '1.000001']:
    k = int(k0 * D(fac)); print(f'k = {D(k):.12e}: base', '>= 1' if f(D(k).ln()) >= 0 else '< 1')
print(f'So the explicit bound is below 1, and says nothing beyond R(3;k) >= 0, for every 2 <= k < {k0:.6e}.')
for k in [2, 10, 10**6, 10**30, 10**58]:
    print(f'k = 1e{len(str(k))-1}: f(log k) = {f(D(k).ln()):.3f}' if k > 2 else f'k = 2: f(log 2) = {f(D(2).ln()):.3f}')
