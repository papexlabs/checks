"""make_controls.py COPY_DIR TOY_DIR OUT_DIR : Job A (negative controls). Runs ON the negctl box, after the real
project ~/openai-math/lean has been copied to COPY_DIR. Writes the control modules ONLY into the copy, under
COPY_DIR/ComparatorChallenges/NegCtl/ (the copy's lakefile builds every ComparatorChallenges.* module), and one
Comparator config per control into OUT_DIR/configs/. Nothing is written into the real checkout.
Each Hirsch-based file is derived from the real file at openai/math 3344da59 by exactly one textual change; the
script stops if a pattern does not occur exactly once. OUT_DIR/manifest.txt lists every file with its SHA-256 and
OUT_DIR/diffs.txt the unified diff against its source."""
import difflib, hashlib, json, os, shutil, sys

copy, toy, out = sys.argv[1], sys.argv[2], sys.argv[3]
nd = os.path.join(copy, "ComparatorChallenges", "NegCtl")
os.makedirs(nd, exist_ok=True)
os.makedirs(os.path.join(out, "configs"), exist_ok=True)
HIRSCH_CH = os.path.join(copy, "ComparatorChallenges", "Hirsch.lean")
HIRSCH_SOL = os.path.join(copy, "OAI", "Geometry", "Hirsch", "Main.lean")
hirsch_cfg = json.load(open(os.path.join(copy, "ComparatorChallenges", "Hirsch.json")))
THMS = hirsch_cfg["theorem_names"]
AX = hirsch_cfg["permitted_axioms"]
manifest, diffs = [], []


def sha(p):
    return hashlib.sha256(open(p, "rb").read()).hexdigest()


def derive(src, dst_name, edits, header):
    text = open(src, encoding="utf-8").read()
    new = text
    for old, rep in edits:
        n = new.count(old)
        if n != 1:
            sys.exit("pattern occurs %d times (need exactly 1) in %s: %r" % (n, src, old))
        new = new.replace(old, rep)
    new = header + new
    dst = os.path.join(nd, dst_name)
    open(dst, "w", encoding="utf-8").write(new)
    diffs.append("".join(difflib.unified_diff(text.splitlines(True), new.splitlines(True),
                                              os.path.relpath(src, copy), os.path.relpath(dst, copy))))
    manifest.append("%s  %s  (derived from %s sha256 %s)" % (sha(dst), os.path.relpath(dst, copy),
                                                             os.path.relpath(src, copy), sha(src)))


def cfg(key, challenge, solution, theorems, what):
    c = {"challenge_module": challenge, "solution_module": solution, "theorem_names": theorems,
         "definition_names": [], "permitted_axioms": AX, "enable_nanoda": False}
    p = os.path.join(out, "configs", key + ".json")
    json.dump(c, open(p, "w"), indent=2)
    manifest.append("%s  configs/%s.json  (%s)" % (sha(p), key, what))


H = "-- Negative control for the Papex audit (Job A, Dec 2026). Not part of openai/math.\n"
# A2: the challenge's statement of theorem_1_2 differs from the solution's (one conjunct changed)
derive(HIRSCH_CH, "HirschStmtChallenge.lean",
       [("poly.dimension = d ∧ poly.facetCount = d + excess ∧", "poly.dimension = d ∧ poly.facetCount = d + excess + 1 ∧")],
       H + "-- A2: copy of ComparatorChallenges/Hirsch.lean; theorem_1_2 now asks for facetCount = d + excess + 1.\n")
# A2b: a definition used by the statements differs (Subpolynomial: <= changed to <); every theorem statement is
# literally the same, so only the comparison of the constants the statements use can catch it
derive(HIRSCH_CH, "HirschDefChallenge.lean",
       [("∀ eps : ℝ, 0 < eps → ∀ᶠ n : ℕ in atTop, (seq n : ℝ) ≤ (n : ℝ) ^ eps",
         "∀ eps : ℝ, 0 < eps → ∀ᶠ n : ℕ in atTop, (seq n : ℝ) < (n : ℝ) ^ eps")],
       H + "-- A2b: copy of ComparatorChallenges/Hirsch.lean; the body of `Subpolynomial` uses < instead of <=.\n")
# A3: the real solution, but theorem_1_2 is proved from a new axiom
derive(HIRSCH_SOL, "HirschAxiomSol.lean",
       [("namespace OAI.Geometry.Hirsch\n", "namespace OAI.Geometry.Hirsch\n\naxiom negCtlExtra : False\n"),
        (":= excess_of_cap capped", ":= negCtlExtra.elim")],
       H + "-- A3: copy of OAI/Geometry/Hirsch/Main.lean; theorem_1_2 is proved from `axiom negCtlExtra : False`.\n")
# A4: the real solution, but theorem_1_2 is `sorry`
derive(HIRSCH_SOL, "HirschSorrySol.lean",
       [(":= excess_of_cap capped", ":= by sorry")],
       H + "-- A4: copy of OAI/Geometry/Hirsch/Main.lean; the proof of theorem_1_2 is replaced by `sorry`.\n")
# toy files (import only Lean core)
for f in ["ToyChallenge.lean", "ToyGoodSol.lean", "ToyNativeSol.lean", "KernelChallenge.lean", "KernelBadSol.lean"]:
    shutil.copy(os.path.join(toy, f), os.path.join(nd, f))
    manifest.append("%s  %s  (toy file, fleet2/controls/%s)" % (sha(os.path.join(nd, f)), os.path.relpath(os.path.join(nd, f), copy), f))

M = "ComparatorChallenges.NegCtl."
cfg("A2.stmt", M + "HirschStmtChallenge", "OAI.Geometry.Hirsch.Main", THMS, "changed statement: challenge differs in theorem_1_2")
cfg("A2b.def", M + "HirschDefChallenge", "OAI.Geometry.Hirsch.Main", THMS, "changed definition used by the statements")
cfg("A3.axiom", "ComparatorChallenges.Hirsch", M + "HirschAxiomSol", THMS, "solution uses an extra axiom")
cfg("A4.sorry", "ComparatorChallenges.Hirsch", M + "HirschSorrySol", THMS, "solution contains sorry")
cfg("A0.toy", M + "ToyChallenge", M + "ToyGoodSol", ["NegCtl.toy"], "toy positive: 2+2=4 by decide")
cfg("A5.kernel", M + "KernelChallenge", M + "KernelBadSol", ["NegCtl.kernelBad"],
    "ill-typed proof added with the kernel check skipped: only a kernel can catch it")
cfg("A6.native", M + "ToyChallenge", M + "ToyNativeSol", ["NegCtl.toy"], "native_decide: axiom Lean.ofReduceBool")
open(os.path.join(out, "manifest.txt"), "w").write("\n".join(manifest) + "\n")
open(os.path.join(out, "diffs.txt"), "w").write("\n".join(diffs))
print("controls written: %d files" % len(manifest))
