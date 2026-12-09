"""Attack B on Erdős 488, part 3: the second claim's extra theorem says the inequality holds whenever
A has at most two members. Test it on every A = {a} and A = {a, b} with 2 <= a < b <= LIM.
Exact integers only. For each A: d(x) = |B ∩ [1,x]|/x. Using |B ∩ [1,x+L]| = |B ∩ [1,x]| + dL, the
supremum of d(m)/d(n) over m > n >= max A is bounded by max(hi, d)/min(lo, d) with hi, lo taken over
max A <= x <= max A + L. The theorem needs d(m) < 2 d(n); we report the largest bound found."""
import sys
from math import lcm
from fractions import Fraction as F
LIM = int(sys.argv[1])
worst = (F(0), None); n_sets = 0
def bound(A):
    L = lcm(*A); mx = max(A); H = mx + L
    s = bytearray(H + 1)
    for a in A: s[a::a] = b'\x01' * (H // a)
    d = F(sum(s[1:L + 1]), L)
    c = sum(s[1:mx]); hi = lo = d
    for x in range(mx, H + 1):
        c += s[x]; v = F(c, x)
        if v > hi: hi = v
        if v < lo: lo = v
    return hi / lo
for b in range(2, LIM + 1):
    for A in [(b,)] + [(a, b) for a in range(2, b)]:
        r = bound(A); n_sets += 1
        if r > worst[0]: worst = (r, A)
print(f'sets tested: {n_sets} (all with at most two members, members in [2, {LIM}])')
print(f'largest bound on d(m)/d(n): {worst[0]} = {float(worst[0]):.6f} at A = {worst[1]}; all below 2: {worst[0] < 2}')
