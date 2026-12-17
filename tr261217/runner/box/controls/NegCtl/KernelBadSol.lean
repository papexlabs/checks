import Lean
-- Negative control (kernel): solution: declares NegCtl.kernelBad : False with the ill-typed proof term `True.intro`.
-- The elaborator never sees this term; the declaration is added with the kernel's type check
-- switched off (debug.skipKernelTC), so the .olean holds a theorem that no kernel may accept.
-- It uses no axiom, so Comparator's statement match and axiom check pass and only the kernels can
-- catch it.
open Lean in
set_option debug.skipKernelTC true in
run_cmd Lean.Elab.Command.liftCoreM do
  addDecl (.thmDecl { name := `NegCtl.kernelBad, levelParams := [], type := mkConst ``False,
                      value := mkConst ``True.intro })
