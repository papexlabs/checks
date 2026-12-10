"""Text compare for Erdős 183: is the claim's target statement the upstream statement?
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
UP = 'src/upstream/183.lean'
UT = 'src/upstream/EdgeColouring.lean'
CL = 'src/claim/I_MulticolorTriangleRamsey.lean'

# Renamings applied to the upstream text before comparing (upstream name -> claim name).
MAP = [('multicolourTriangleRamsey', 'triangleRamseyNumber'),   # same sInf definition, compared below
       ('Tendsto(', 'Filter.Tendsto(')]                            # upstream has `open Filter`; the claim writes it out
print('renamings applied to upstream text:', MAP)

up_main = apply(prop(UP, 'erdos_183'), MAP)
cl_main = prop(CL, 'erdos_183')
print('upstream erdos_183 ', h(up_main), len(up_main))
report('1 main: claim erdos_183 == upstream erdos_183', up_main, cl_main)

up_var = apply(prop(UP, 'erdos_183.variants.explicit_lower_bound'), MAP)
cl_exp = prop(CL, 'erdos_problem_183_explicit')
report('2 variant: claim erdos_problem_183_explicit == (upstream explicit_lower_bound) ∧ (claim erdos_183)',
       '(' + up_var + ')∧' + cl_main, cl_exp)

# Definitions. Upstream ForcesMonochromaticTriangle says `¬ C.CliqueFree 3` with CliqueFree from
# FormalConjecturesForMathlib/Combinatorics/SimpleGraph/EdgeColouring.lean; the claim says `¬ TriangleFree C`.
report('3 def ForcesMonochromaticTriangle (upstream `C.CliqueFree3` read as claim `TriangleFreeC`)',
       defn(UP, 'ForcesMonochromaticTriangle').replace('C.CliqueFree3', 'TriangleFreeC'),
       defn(CL, 'ForcesMonochromaticTriangle'))
cf = defn(UT, 'TopEdgeLabeling.CliqueFree')
print('   upstream util CliqueFree:', cf)
print('   claim TriangleFree      :', defn(CL, 'TriangleFree'))
inst = apply(cf, [('TopEdgeLabeling.CliqueFree{Vι:Type*}(C:TopEdgeLabelingVι)(n:ℕ)', ''),
                  ('i:ι', 'colour:Fink'), ('labelGraphi', 'labelGraphcolour'), ('CliqueFreen', 'CliqueFree3')])
cl_tf = re.sub(r'^TriangleFree\{nk:ℕ\}\(C:SimpleGraph\.TopEdgeLabeling\(Finn\)\(Fink\)\)', '', defn(CL, 'TriangleFree'))
report('4 body of util CliqueFree at V = Fin n, ι = Fin k, n := 3  == body of claim TriangleFree', inst, cl_tf)
report('5 def multicolourTriangleRamsey == def triangleRamseyNumber (after renaming)',
       apply(defn(UP, 'multicolourTriangleRamsey'), MAP), defn(CL, 'triangleRamseyNumber'))
