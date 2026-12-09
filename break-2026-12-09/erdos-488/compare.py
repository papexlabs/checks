"""Attack A on Erdős 488: is each claim's Lean statement the upstream formal-conjectures statement?
Reads the three files, takes the proposition after the theorem's colon up to ':= by', drops Lean
line comments and all whitespace, and compares. A leading negation and one pair of outer
parentheses are reported, not hidden."""
import re, sys, hashlib
def prop(path, name):
    t = open(path, encoding='utf8').read()
    t = re.sub(r'/-.*?-/', '', t, flags=re.S)          # block comments and doc strings out first
    ms = re.findall(r'^\s*theorem\s+' + re.escape(name) + r'\s*:(.*?):=\s*by', t, re.S | re.M)
    assert len(ms) == 1, (path, name, len(ms))
    body = re.sub(r'--[^\n]*', '', ms[0])
    return re.sub(r'\s+', '', body)
up = prop('src/upstream/488.lean', 'erdos_488')
ge = prop('src/gessel/Challenge.lean', 'erdos_488')
al = prop('src/alicienn/Challenge.lean', 'Erdos488.not_erdos_488')
al2 = prop('src/alicienn/Challenge.lean', 'Erdos488.erdos_488_card_le_two')
def strip_neg(p):
    assert p.startswith('¬'), p[:20]
    q = p[1:]
    if q.startswith('(') and q.endswith(')'): q = q[1:-1]
    return q
h = lambda s: hashlib.sha256(s.encode()).hexdigest()[:12]
print('upstream            ', h(up), len(up))
print('gessel   minus ¬    ', h(strip_neg(ge)), strip_neg(ge) == up)
print('alicienn minus ¬( ) ', h(strip_neg(al)), strip_neg(al) == up)
print('gessel == alicienn (after ¬ and parentheses):', strip_neg(ge) == strip_neg(al))
extra = 'A.card≤2→'
print('alicienn second theorem = upstream with one extra hypothesis "A.card ≤ 2":', al2.replace(extra, '', 1) == up, '| extra present:', extra in al2)
