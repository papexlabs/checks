"""Erdős 583, text compare. The claim's statements use their own definitions of a path decomposition, so the
text cannot equal upstream's; this prints both statements after removing comments and white space, and lists
each difference found. Whether the claim's `ceiling_bound` implies the upstream statement for the graphs it
covers is decided in the kernel row. Also: is the Palomar entry's Challenge file the one at our commit?"""
import re, hashlib, json
def clean(t):
    t = re.sub(r'/-.*?-/', '', t, flags=re.S); return re.sub(r'--[^\n]*', '', t)
def thm(path, name):
    t = clean(open(path, encoding='utf8').read())
    ms = re.findall(r'^\s*theorem\s+' + re.escape(name) + r'(?=[\s:(])(.*?):=\s*(?:by\s*)?sorry', t, re.S | re.M)
    assert len(ms) == 1, (path, name, len(ms)); return re.sub(r'\s+', '', ms[0])
up = thm('src/upstream/583.lean', 'erdos_583')
print('upstream erdos_583:', up)
C = 'src/claim/Challenge.lean'
for n in ('prescribed_endpoint', 'ceiling_bound', 'simultaneous_floor_add_one', 'odd_order_simultaneous'):
    print(f'claim {n}:', thm(C, n))
cb = thm(C, 'ceiling_bound')
print('differences, ceiling_bound against upstream:')
print('  hypothesis present in the claim, absent upstream: count of even vertices with more than three even neighbours ≤ 2 :', 'hcount' in cb and 'hcount' not in up)
print('  budget: claim "(Fintype.card V + 1) / 2" (natural-number division) | upstream "⌈(Fintype.card V : ℚ) / 2⌉₊":', '((Fintype.cardV+1)/2)' in cb, '⌈(Fintype.cardV:ℚ)/2⌉₊' in up)
print('  decomposition: claim "HasPathBudget G k" (own structure Decomposition: Fin size → NonemptyPath, every edge in exactly one path) | upstream "Finset G.Subgraph, each IsPathSubgraph, IsDecomposition":', 'HasPathBudget' in cb, 'IsDecomposition' in up)
print('  extra instances in the claim: [DecidableEq V] (section variable), [DecidableRel G.Adj]:', '[DecidableRelG.Adj]' in cb)
pal = json.load(open('src/palomar/PALOMAR-2026-10-04-000006-v1.json'))
s = hashlib.sha256(open(C, 'rb').read()).hexdigest(); so = hashlib.sha256(open('src/claim/Solution.lean', 'rb').read()).hexdigest()
print('Palomar entry commit:', pal['source']['commit'], '| theorems:', pal['formalization']['theorem_names'])
print('Palomar challenge_sha256:', pal['verification']['challenge_sha256'], '| ours:', s, '| equal:', s == pal['verification']['challenge_sha256'])
print('Palomar solution_sha256 :', pal['verification']['solution_sha256'], '| ours:', so, '| equal:', so == pal['verification']['solution_sha256'])
print('Palomar review outcome:', pal['review']['outcome'], '| status:', pal['status'])
