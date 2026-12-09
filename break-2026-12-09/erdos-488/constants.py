"""Attack B on Erdős 488, part 1: every fixed number the two proofs lean on, recomputed with plain
Python integers (no Lean). The counterexamples themselves are not explicit sets: both proofs pick a
scale by pigeonhole among thousands of candidates, so they cannot be written down and counted."""
from math import prod
def primes_below(n):
    s = bytearray([1]) * n; s[0:2] = b'\0\0'
    for i in range(2, int(n ** 0.5) + 1):
        if s[i]: s[i * i::i] = bytearray(len(s[i * i::i]))
    return [i for i in range(n) if s[i]]
P = primes_below(257); odd = [p for p in P if p != 2]
Q = prod(odd); phi = prod(p - 1 for p in odd)
checks = {
  'odd primes below 257 number 53': len(odd) == 53,
  'Gessel endpoint_gap: 2^4096 * (8*4096+1)^53 < 3^4096': 2 ** 4096 * (8 * 4096 + 1) ** 53 < 3 ** 4096,
  'Gessel totient_ratio: 3*Q < 16*phi(Q)': 3 * Q < 16 * phi,
  'Alicienn key_totient_ineq: 216*Q < 1280*phi(Q)': 216 * Q < 1280 * phi,
  'Alicienn key_telescope_ineq: 5^3500 * 28009^53 < 6^3500': 5 ** 3500 * 28009 ** 53 < 6 ** 3500,
  '28009 = 8*3500 + 9': 28009 == 8 * 3500 + 9,
}
for k, v in checks.items(): print('OK  ' if v else 'FAIL', k)
print('phi(Q)/Q = %.6f' % (phi / Q), '| Q has', len(str(Q)), 'digits')
# how tight: smallest K with 2^K (8K+1)^53 < 3^K, and smallest J with 5^J (8J+9)^53 < 6^J
K = next(k for k in range(1, 5000) if 2 ** k * (8 * k + 1) ** 53 < 3 ** k)
J = next(j for j in range(1, 5000) if 5 ** j * (8 * j + 9) ** 53 < 6 ** j)
print('smallest k with 2^k (8k+1)^53 < 3^k:', K, '| smallest j with 5^j (8j+9)^53 < 6^j:', J)
