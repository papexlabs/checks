"""Erdős 619, text compare. Is the formal-conjectures statement of the claim's second theorem (Erdos/FC.lean, vendored by
the claim) the upstream statement? Comments and all white space are removed before comparing.
Upstream has had three forms of the same theorem: `answer(sorry) ↔ X` (original, 1a9fbeeb), `answer(False) ↔ X`
(marked solved, 0e4ee7af) and `¬ X` (main today, after "remove prop valued answer(...)s", 7db2ea3b).
The claim states `False ↔ X`. Mapping used: formal-conjectures' `answer(False)` elaborates to the
proposition `False` (claim's FC.lean header says so; the kernel row checks the relation to `¬ X` directly)."""
import re, hashlib
def clean(t):
    t = re.sub(r'/-.*?-/', '', t, flags=re.S)
    t = re.sub(r'--[^\n]*', '', t)
    return t
def thm_body(path, name):
    t = clean(open(path, encoding='utf8').read())
    ms = re.findall(r'^theorem\s+' + re.escape(name) + r'\s*:(.*?):=\s*by', t, re.S | re.M)
    assert len(ms) == 1, (path, name, len(ms))
    return re.sub(r'\s+', '', ms[0])
def def_body(path, name):
    t = clean(open(path, encoding='utf8').read())
    ms = re.findall(r'^(?:noncomputable\s+)?def\s+' + re.escape(name) + r'\b(.*?)(?=\n\s*\n|\nend\s)', t, re.S | re.M)
    assert len(ms) == 1, (path, name, len(ms))
    return re.sub(r'\s+', '', ms[0])
h = lambda s: hashlib.sha256(s.encode()).hexdigest()[:12]
now = thm_body('src/upstream/619-main-39ed5487.lean', 'erdos_619')
first = thm_body('src/upstream/619-first-1a9fbeeb.lean', 'erdos_619')
solved = thm_body('src/upstream/619-solved-0e4ee7af.lean', 'erdos_619')
claim = def_body('src/claim/Erdos/FC.lean', 'erdos_619_solved_statement')
assert claim.startswith(':Prop:='), claim[:20]; claim = claim[len(':Prop:='):]
def split(s, pre):
    return s[len(pre):] if s.startswith(pre) else None
X_now = split(now, '¬'); X_first = split(first, 'answer(sorry)↔'); X_solved = split(solved, 'answer(False)↔'); X_claim = split(claim, 'False↔')
print('upstream main 39ed5487 starts with "¬":           ', X_now is not None, '| rest', h(X_now), len(X_now))
print('upstream original 1a9fbeeb starts "answer(sorry)↔":  ', X_first is not None, '| rest', h(X_first))
print('upstream solved 0e4ee7af starts "answer(False)↔": ', X_solved is not None, '| rest', h(X_solved))
print('claim FC.lean starts "False↔":                    ', X_claim is not None, '| rest', h(X_claim))
print('claim rest == upstream main rest:', X_claim == X_now, '| == original:', X_claim == X_first, '| == solved:', X_claim == X_solved)
print('X =', X_now)
m_now = def_body('src/upstream/619-main-39ed5487.lean', 'minNewEdges')
m_first = def_body('src/upstream/619-first-1a9fbeeb.lean', 'minNewEdges')
m_claim = def_body('src/claim/Erdos/FC.lean', 'minNewEdges')
print('minNewEdges: claim == upstream main:', m_claim == m_now, '| claim == original:', m_claim == m_first, '|', h(m_now))
print('minNewEdges =', m_now)
ch = clean(open('src/claim/Challenge.lean', encoding='utf8').read())
print('Challenge targets:', re.findall(r'theorem\s+(\S+)\s*:\s*(\S+)\s*:=', ch))
raw = open('src/upstream/619-main-39ed5487.lean', encoding='utf8').read()
links = re.findall(r'formal_proof using (\S+) at\s*"([^"]+)"', raw)
print('upstream formal_proof links on erdos_619:', links)
for kind, url in links:
    m = re.match(r'https://github.com/nick-kuhn/erdos-619/blob/([0-9a-f]{40})/Solution.lean#L(\d+)', url)
    if m:
        line = open('src/claim/Solution.lean', encoding='utf8').read().split('\n')[int(m.group(2)) - 1]
        print('  link to the claim: commit', m.group(1), '== our commit:', m.group(1) == '7f65718b8c1019ecc24e6c9a6b04ec4c66a4e26f', '| line', m.group(2), 'reads:', line.strip())
