"""Erdős 367: is the abc theorem in the claimant's separate repository (mnn31/erdos-367-abc-palomar @ 5bedfdfb8b)
the same statement as at the commit of our re-run (mnn31/erdos-367-palomar @ 9f8decc)? Compares, after removing
comments and all white space, the theorem `higher_full_parts_abc_two` and the definitions it uses (`B`,
`ABC.radical`, `ABC.abcConjecture`). Prints the sha256 of both Challenge files. Run from the folder holding src/."""
import hashlib, re
def norm(s):
    s = re.sub(r'/-.*?-/', '', s, flags=re.S); s = re.sub(r'--[^\n]*', '', s)
    return re.sub(r'\s+', '', s)
def block(src, head):
    i = src.find(head)
    if i < 0: return None
    j = len(src)
    for k in ('\ntheorem ', '\nlemma ', '\ndef ', '\nnoncomputable def ', '\nabbrev ', '\nend ', '\nnamespace ', '\n/--', '\n@['):
        m = src.find(k, i + len(head))
        if 0 <= m < j: j = m
    return src[i:j]
A = open('src/claim-9f8decc/Challenge.lean').read()
B = open('src/abc-5bedfdf/Challenge.lean').read()
for name, p in (('9f8decc Challenge.lean', 'src/claim-9f8decc/Challenge.lean'),
                ('5bedfdf Challenge.lean', 'src/abc-5bedfdf/Challenge.lean')):
    print(name, 'sha256', hashlib.sha256(open(p, 'rb').read()).hexdigest())
for head in ('theorem erdos_367.variants.higher_full_parts_abc_two', 'def B ', 'def radical', 'abbrev abcConjecture'):
    a, b = block(A, head), block(B, head)
    if a is None or b is None:
        print(f'{head!r}: present at 9f8decc: {a is not None}; at 5bedfdf: {b is not None}'); continue
    same = norm(a) == norm(b)
    print(f'{head!r}: same text after removing comments and white space: {same}')
    if not same: print('  9f8decc:', norm(a)); print('  5bedfdf:', norm(b))
print('theorem names at 5bedfdf:', re.findall(r'theorem\s+(\S+)', B))
