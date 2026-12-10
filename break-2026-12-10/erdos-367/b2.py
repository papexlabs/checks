"""Erdős 367: does the claim's B 2 n (printed by EvalB.lean into out/evalB.txt) match OEIS A057521, the powerful
part of n (b-file fetched from oeis.org into src/b057521.txt)? A definition with the wrong exponent (p^r instead of
p^a) or the wrong comparison (a > r instead of a >= r) would differ at n = 8, 4, ..."""
import re, ast
lean = ast.literal_eval(re.search(r'\[.*\]', open('out/evalB.txt').read(), re.S).group(0))
oeis = {}
for line in open('src/b057521.txt'):
    p = line.split()
    if len(p) == 2 and not line.startswith('#'): oeis[int(p[0])] = int(p[1])
n = len(lean); common = [k for k in range(1, n + 1) if k in oeis]
bad = [(k, lean[k - 1], oeis[k]) for k in common if lean[k - 1] != oeis[k]]
print(f'Lean B 2 n for n = 1..{n}; OEIS A057521 terms available in that range: {len(common)}; mismatches: {len(bad)}', bad[:5])
print('first 20 (Lean):', lean[:20])
