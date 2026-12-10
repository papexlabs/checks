"""Erdős 824, text compare. How does the claim's theorem (Palomar824.main_result in lean/Challenge.lean)
relate to the upstream statement Erdos824.erdos_824? Comments and all white space are removed.
Mappings used, each printed: the claim writes `Erdos824.h`, `Nat.Coprime`, `ArithmeticFunction.sigma 1` and
projections `p.1 p.2`; upstream writes `h`, `a.Coprime b`, `σ 1` (scoped notation for ArithmeticFunction.sigma)
and a pattern `fun (a, b) ↦`. Upstream says "for all large x" with `∀ᶠ x : ℕ in atTop`; the claim with
`∃ X : ℝ, ∀ x : ℕ, X ≤ x →`. Whether these are the same is decided in the kernel row, not here."""
import re, hashlib, json
def clean(t):
    t = re.sub(r'/-.*?-/', '', t, flags=re.S); return re.sub(r'--[^\n]*', '', t)
def grab(path, kw, name, stop):
    t = clean(open(path, encoding='utf8').read())
    ms = re.findall(r'^(?:@\[[^\]]*\]\s*)?(?:noncomputable\s+)?' + kw + r'\s+' + re.escape(name) + r'(?=[\s:(])(.*?)' + stop, t, re.S | re.M)
    assert len(ms) == 1, (path, name, len(ms))
    return re.sub(r'\s+', '', ms[0])
ws = lambda s: re.sub(r'\s+', '', s)
up = grab('src/upstream/824.lean', 'theorem', 'erdos_824', r':=\s*by')
cl = grab('src/claim/lean/Challenge.lean', 'theorem', 'Palomar824.main_result', r':=\s*by')
print('upstream erdos_824     :', up)
print('claim main_result      :', cl)
hyp = '(H:Erdos824.SmoothSuccessorHypWeak):'
assert cl.startswith(hyp); body = cl[len(hyp):]
assert up.startswith(':'); ub = up[1:]
m1 = body.replace('Erdos824.h', 'h').replace(ws('∃ X : ℝ, ∀ x : ℕ, X ≤ x →'), ws('∀ᶠ x : ℕ in atTop,'))
print('claim = (one hypothesis H : SmoothSuccessorHypWeak) → B; B with "∃X:ℝ,∀x:ℕ,X≤x→" read as "∀ᶠx:ℕinatTop," and namespace dropped equals upstream:', m1 == ub)
uh = grab('src/upstream/824.lean', 'def', 'h', r'\n\s*\n')
ch = grab('src/claim/lean/Challenge.lean', 'def', 'h', r'\n\s*\n')
print('upstream h :', uh); print('claim h    :', ch)
m2 = (ch.replace('Nat.Coprimep.1p.2', 'p.1.Coprimep.2').replace('ArithmeticFunction.sigma1', 'σ1'))
m3 = uh.replace('fun(a,b)↦', '(funp=>').replace('a<b', 'p.1<p.2').replace('a.Coprimeb', 'p.1.Coprimep.2').replace('σ1a', 'σ1p.1').replace('σ1b', 'σ1p.2').replace('σ1p.2).card', 'σ1p.2)).card')
print('h, after the printed renamings (claim: Nat.Coprime p.1 p.2 -> p.1.Coprime p.2, sigma -> σ; upstream: (a,b) -> p.1,p.2):')
print('   claim  :', m2); print('   upstrm :', m3); print('   equal after renaming:', m2 == m3, '(the kernel row decides whether the two definitions are the same)')
dw = grab('src/claim/lean/Challenge.lean', 'def', 'SmoothSuccessorHypWeak', r'\n\s*\n|\nend')
dl = grab('src/claim/lean/Erdos824/Defs.lean', 'def', 'SmoothSuccessorHypWeak', r'\n\s*\n|\ntheorem')
print('SmoothSuccessorHypWeak, Challenge == proof library Defs.lean:', dw == dl)
print('SmoothSuccessorHypWeak =', dw)
tex = open('src/claim/paper/erdos824.tex', encoding='utf8').read()
i = tex.find('\\begin{definition}\\label{def:aplus}'); print('paper Definition (A+):', ' '.join(tex[i:tex.find('\\end{definition}', i)].split()))
reg = json.load(open('src/palomar/repository.json'))
print('Palomar registrations for the repository:', [(r['id'], r['project_path'], r['comparator_config_path']) for r in reg['registrations']])
pal = json.load(open('src/palomar/PALOMAR-2026-10-11-000021-v1.json'))
s = hashlib.sha256(open('src/claim/lean/Challenge.lean', 'rb').read()).hexdigest(); so = hashlib.sha256(open('src/claim/lean/Solution.lean', 'rb').read()).hexdigest()
print('Palomar entry commit:', pal['source']['commit'], '| theorems:', pal['formalization']['theorem_names'], '| status:', pal['status'], '| review outcome:', pal['review']['outcome'])
print('Palomar challenge_sha256:', pal['verification']['challenge_sha256'], '| ours:', s, '| equal:', s == pal['verification']['challenge_sha256'])
print('Palomar solution_sha256 :', pal['verification']['solution_sha256'], '| ours:', so, '| equal:', so == pal['verification']['solution_sha256'])
