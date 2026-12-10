"""Text compare for Erdős 146: is the claim's target statement the upstream statement?
Run after ./fetch.sh, from this folder: python3 -I compare.py
Takes each theorem's proposition (after the colon, up to ':= by') and each definition block (from
'def NAME' to the next top-level line), drops comments, doc strings, attributes and all white space,
applies the renamings listed in MAP (each one printed), and compares. Differences are printed, not hidden."""
import re, hashlib, difflib

def clean(t):
    t = re.sub(r'/-.*?-/', '', t, flags=re.S)
    t = re.sub(r'--[^\n]*', '', t)
    return t

def block(path, kw, name):
    lines = clean(open(path, encoding='utf8').read()).split('\n')
    for i, l in enumerate(lines):
        if re.match(r'^\s*(noncomputable\s+)?' + kw + r'\s+' + re.escape(name) + r'(\s|$)', l):
            j = i + 1
            while j < len(lines) and (lines[j].startswith(' ') or lines[j].strip() == ''):
                j += 1
            return '\n'.join(lines[i:j])
    raise SystemExit(f'not found: {kw} {name} in {path}')

def prop(path, name):
    b = block(path, 'theorem', name)
    m = re.search(re.escape(name) + r'\s*:(.*?):=\s*by', b, re.S)
    return re.sub(r'\s+', '', m.group(1))

def defn(path, name):
    b = block(path, 'def', name)
    b = re.sub(r'^\s*(noncomputable\s+)?def\s+', '', b)
    b = re.sub(r':=\s*by\s*classical\s*exact', ':=', b)   # tactic wrapper only, reported below if used
    return re.sub(r'\s+', '', b)

def apply(s, mp):
    for a, b in mp:
        s = s.replace(a, b)
    return s

def report(label, up, cl):
    same = up == cl
    print(f'{label}: equal = {same}')
    if not same:
        sm = difflib.SequenceMatcher(None, up, cl, autojunk=False)
        for op, i1, i2, j1, j2 in sm.get_opcodes():
            if op != 'equal':
                print(f'   {op}: upstream {up[i1:i2]!r} | claim {cl[j1:j2]!r}')
    return same

h = lambda s: hashlib.sha256(s.encode()).hexdigest()[:12]
UP = 'src/upstream/146.lean'
UT = 'src/upstream/Degeneracy.lean'
CL = 'src/claim/J_TwoDegenerateGraphs.lean'

# Upstream states the answer already negated: erdos_146 : ¬ ∀ r q H, ... . The claim's theorem is
# not_erdos_146 : ¬ DegeneracyConjectureStatement. We unfold the claim's definition by text and compare.
MAP = [('H.IsDegenerater', 'IsDegeneraterH'),          # upstream util takes (H r), the claim's def takes (r G); bodies compared below
       ('IsBigOatTop', 'IsBigOFilter.atTop'),           # upstream has `open Filter`
       ('(extremalNumbernH', '(SimpleGraph.extremalNumbernH'),  # upstream has `open SimpleGraph`
       ]
print('renamings applied to upstream text:', MAP)
up = apply(prop(UP, 'erdos_146'), MAP)
stmt = re.sub(r'^DegeneracyConjectureStatement:Prop:=', '', defn(CL, 'DegeneracyConjectureStatement'))
cl = prop(CL, 'not_erdos_146').replace('DegeneracyConjectureStatement', stmt)
print('upstream erdos_146 ', h(up), len(up))
ok = report('1 main: claim not_erdos_146 (definition unfolded) == upstream erdos_146', up, cl)
print('   -> the one difference above, if any, is the exponent constant: `(2:ℝ)` upstream, `((2:ℕ):ℝ)` claim; the kernel file decides whether they are the same real number')
report('1b same after reading `((2:ℕ):ℝ)` as `(2:ℝ)`', up, cl.replace('((2:ℕ):ℝ)', '(2:ℝ)'))

# Degeneracy: upstream util IsDegenerate (H r) vs the claim's IsDegenerate (r G).
u = defn(UT, 'IsDegenerate'); c = defn(CL, 'IsDegenerate')
print('   upstream util IsDegenerate:', u)
print('   claim IsDegenerate        :', c)
report('2 def IsDegenerate, after upstream (H r) -> claim (r G) and H -> G',
       apply(u, [('{V:Type*}(H:SimpleGraphV)(r:ℕ)', '{V:Type*}(r:ℕ)(G:SimpleGraphV)'), ('neighborsWithinHsv', 'neighborsWithinGsv')]), c)
u = defn(UT, 'neighborsWithin'); c = defn(CL, 'neighborsWithin')
print('   upstream util neighborsWithin:', u, '(preceded by `open scoped Classical in`)')
print('   claim neighborsWithin        :', c, '(body is `by classical; exact ...`)')
report('3 def neighborsWithin, after H -> G', apply(u, [('(H:SimpleGraphV)', '(G:SimpleGraphV)'), ('H.Adj', 'G.Adj')]), c)

# Variant: upstream two_degenerate_counterexample vs claim twoDegenerateExtremalCounterexample.
uv = apply(prop(UP, 'erdos_146.variants.two_degenerate_counterexample'), MAP + [('H.IsDegenerate2', 'IsTwoDegenerateH')])
cv = prop(CL, 'twoDegenerateExtremalCounterexample')
extra = re.search(r'\(∀coloring:H\.Coloring\(Fin2\),.*?\)\)∧', cv).group(0)
print('   claim variant has one extra conjunct:', extra)
report('4 variant: claim twoDegenerateExtremalCounterexample minus that conjunct == upstream variant',
       uv, cv.replace(extra, '', 1))
