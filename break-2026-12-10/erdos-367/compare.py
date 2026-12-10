"""Erdős 367, text compare. (1) Are the claim's five statements and its definition `B` the ones in
formal-conjectures? Upstream main has none of the five; they are in the open pull request #8897 (head
0c270856). Mapping used: the PR writes the hypothesis as `(habc : type_of% ABC.abc)`; the claim as
`(habc : ABC.abcConjecture)`, an abbreviation whose body is compared with `ABC.abc` separately.
(2) Is the Challenge file of the Palomar entry the Challenge file at the commit of our re-run?"""
import re, hashlib, json
def clean(t):
    t = re.sub(r'/-.*?-/', '', t, flags=re.S); return re.sub(r'--[^\n]*', '', t)
def thms(path):
    t = clean(open(path, encoding='utf8').read())
    return {m.group(1): re.sub(r'\s+', '', m.group(2)) for m in re.finditer(r'^theorem\s+(\S+)(.*?):=\s*by', t, re.S | re.M)}
def defn(path, kw, name):
    t = clean(open(path, encoding='utf8').read())
    ms = re.findall(r'^' + kw + r'\s+' + re.escape(name) + r'(?=[\s:(])(.*?)(?=\n\s*\n|\nend\s)', t, re.S | re.M)
    assert len(ms) == 1, (path, name, len(ms)); return re.sub(r'\s+', '', ms[0])
sha = lambda p: hashlib.sha256(open(p, 'rb').read()).hexdigest()
A, P, U, Z = 'src/claim-9f8decc/Challenge.lean', 'src/pr8897/367.lean', 'src/upstream/367.lean', 'src/claim-bcf9ae1/Challenge.lean'
ca, pr, up, cz = thms(A), thms(P), thms(U), thms(Z)
print('claim @9f8decc theorems:', len(ca)); 
for n, s in ca.items():
    s2 = pr.get(n)
    if s2 is not None: s2 = s2.replace('(habc:type_of%ABC.abc)', '(habc:ABC.abcConjecture)')
    print(f'  {n}: in PR #8897 head: {n in pr}, same text: {s == s2} | on upstream main: {n in up} | in Palomar commit bcf9ae1: {n in cz}, same text: {cz.get(n) == s}')
print('upstream main theorems:', sorted(up))
print('B: claim == upstream main:', defn(A, 'def', 'B') == defn(U, 'def', 'B'), '| claim == PR head:', defn(A, 'def', 'B') == defn(P, 'def', 'B'), '| bcf9ae1 == 9f8decc:', defn(Z, 'def', 'B') == defn(A, 'def', 'B'))
print('B =', defn(A, 'def', 'B'))
print('radical: claim == upstream ABC.lean:', defn(A, 'def', 'radical') == defn('src/upstream/ABC.lean', 'def', 'radical'))
abc_c = defn(A, 'abbrev', 'abcConjecture'); abc_u = re.sub(r'\s+', '', re.search(r'^theorem abc (.*?):=\s*by', clean(open('src/upstream/ABC.lean', encoding='utf8').read()), re.S | re.M).group(1))
print('abcConjecture (claim)  :', abc_c); print('ABC.abc (upstream)     :', abc_u)
print('  with "(ε:ℝ)(hε:0<ε):" read as "∀ε:ℝ,0<ε→": equal:', abc_c.replace(':Prop:=∀ε:ℝ,0<ε→', '') == abc_u.replace('(ε:ℝ)(hε:0<ε):', ''))
pal = json.load(open('src/palomar/PALOMAR-2026-12-09-000004-v1.json'))
print('Palomar entry commit:', pal['source']['commit'], '| theorems:', pal['formalization']['theorem_names'])
print('Palomar challenge_sha256 :', pal['verification']['challenge_sha256'])
print('Challenge @9f8decc sha256:', sha(A), '| equal:', sha(A) == pal['verification']['challenge_sha256'])
print('Challenge @bcf9ae1 sha256:', sha(Z), '| equal:', sha(Z) == pal['verification']['challenge_sha256'])
print('Palomar registrations for the repository:', [r['id'] for r in json.load(open('src/palomar/repository.json'))['registrations']])
