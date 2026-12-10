"""Erdős 367: does the claim's B 3 n (printed by EvalB3.lean into out/evalB3.txt) match OEIS A360540, the cubefull
part of n (b-file from oeis.org in src/b360540.txt), and does B 4 n match the 4-full part of n computed here by
trial division (product of p^a over primes p with a >= 4)? Run from the folder holding src/ and out/."""
import re, ast
txt = open('out/evalB3.txt').read()
b3 = ast.literal_eval(re.search(r'B3 (\[.*?\])', txt, re.S).group(1))
b4 = ast.literal_eval(re.search(r'B4 (\[.*?\])', txt, re.S).group(1))
oeis = {}
for line in open('src/b360540.txt'):
    p = line.split()
    if len(p) == 2 and not line.startswith('#'): oeis[int(p[0])] = int(p[1])
def rfull(n, r):
    out, p = 1, 2
    while p * p <= n:
        a = 0
        while n % p == 0: n //= p; a += 1
        if a >= r: out *= p ** a
        p += 1
    return out  # a leftover prime has exponent 1 < r
common = [k for k in range(1, len(b3) + 1) if k in oeis]
bad3 = [(k, b3[k - 1], oeis[k]) for k in common if b3[k - 1] != oeis[k]]
print(f'B 3 n, n = 1..{len(b3)}; OEIS A360540 terms in range: {len(common)}; mismatches: {len(bad3)}', bad3[:5])
bad4 = [(k, b4[k - 1], rfull(k, 4)) for k in range(1, len(b4) + 1) if b4[k - 1] != rfull(k, 4)]
print(f'B 4 n, n = 1..{len(b4)}; independent trial division; mismatches: {len(bad4)}', bad4[:5])
print('n with B 3 n > 1 (first 12):', [k for k in range(1, len(b3) + 1) if b3[k - 1] > 1][:12])
print('n with B 4 n > 1 (first 12):', [k for k in range(1, len(b4) + 1) if b4[k - 1] > 1][:12])
