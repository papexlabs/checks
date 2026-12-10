"""Text compare for Erdős 180: is the claim's target statement the upstream statement?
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
UP = 'src/upstream/180.lean'
CL = 'src/claim/J_CompactnessConjecture.lean'

# Upstream states the answer already negated: erdos_180 : ¬ ∀ family, ... . The claim's theorem is
# not_erdos_180 : ¬ CompactnessConjectureStatement. We unfold the claim's definition by text and compare.
MAP = [('(extremalNumbernforbidden', '(SimpleGraph.extremalNumbernforbidden')]  # upstream has `open SimpleGraph`
print('renamings applied to upstream text:', MAP)
up = apply(prop(UP, 'erdos_180'), MAP)
stmt = re.sub(r'^CompactnessConjectureStatement:Prop:=', '', defn(CL, 'CompactnessConjectureStatement'))
cl = prop(CL, 'not_erdos_180').replace('CompactnessConjectureStatement', stmt)
print('upstream erdos_180 ', h(up), len(up))
report('1 main: claim not_erdos_180 (definition unfolded) == upstream erdos_180', up, cl)

def struct(path, name):
    return re.sub(r'\s+', '', block(path, 'structure', name))
report('2 structure FiniteGraph', struct(UP, 'FiniteGraph'), struct(CL, 'FiniteGraph'))
for d in ['FamilyFree', 'familyExtremal', 'IsCyclicFamily', 'IsCompactFamily']:
    report(f'3 def {d}', apply(defn(UP, d), MAP), defn(CL, d))
cfe = defn(CL, 'familyExtremal')
report("3b def familyExtremal, after the claim's `.sup (fun host => ...)` is written `.sup fun host => ...`",
       apply(defn(UP, 'familyExtremal'), MAP), cfe.replace('.sup(funhost', '.supfunhost')[:-1] if cfe.endswith(')') else cfe)
print('   note: upstream familyExtremal is preceded by `open scoped Classical in`; the claim body is `by classical; exact ...`',
      '(the `by classical exact` wrapper was removed before comparing)')

uv = prop(UP, 'erdos_180.variants.counterexample')
cv = prop(CL, 'compactnessCounterexample_bigO')
print('   upstream variant:', uv)
print('   claim compactnessCounterexample_bigO:', cv)
# The claim's theorem names c and adds three conjuncts; take them out and compare what is left.
cv2 = cv.replace('∃(family:FinsetFiniteGraph)(c:ℝ),', '∃family:FinsetFiniteGraph,')
for extra in ['0<c∧', 'UniformMemberLowerfamilyc∧']:
    cv2 = cv2.replace(extra, '', 1)
cv2 = re.sub(r'Asymptotics\.IsBigOFilter\.atTop.*?/48\)\)∧', '', cv2, count=1)
cv2 = cv2.replace('∧¬CompactnessConjectureStatement', '')
report('4 variant: claim compactnessCounterexample_bigO minus (c, 0<c, UniformMemberLower, IsBigO, ¬Statement) == upstream variant', uv, cv2)
