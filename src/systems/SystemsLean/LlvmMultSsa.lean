/-
  SYSTEMS_LEAN_HOST partial -- LLVM Mult SSA lower (one Mult program-graph
  band to SSA-shaped IR under out/llvm-ir). Generator-owned Mult-band SSA
  form from KernelMult lower + Mult SSOT. Composes LlvmHold: living
  llvmUnlocked true after unlock residual; local unlock pin false.
  Composes LlvmMultText unit IR peer + LlvmEmitPath design+stub.
  Not production LLVM backend. Not full CFG/dominance pipeline.
  Not Rust-native link success. Not freestanding residual free re-open.
  Not product C growth. Not mathlib.
  Greppable: SYSTEMS_LEAN_HOST, HOST-LLVM-MULT-SSA, SLAKE_LLVM_MULT_SSA,
  SLAKE_LLVM_MULT_SSA_V0, HOST-HOST-LLVM-MULT-SSA, llvmMultSsaReady,
  llvmMultSsaFinishedClaimed, llvmMultSsaPackageOk, llvmMultSsaWroteExpected,
  llvmMultSsaKeepsLlvmLocked, llvmMultSsaDoesNotUnlockLlvm,
  llvmMultSsaLlvmUnlocked, llvmMultSsaLocalUnlockFalse,
  llvmMultSsaPartialClaimed, llvmMultSsaFullBackendClaimed,
  justRecipeLlvmMultSsa, llvm-mult-ssa, out/llvm-ir, slake_mult_ssa.ll,
  multSsaPackage, llvmMultSsaWrite, IO.FS.writeFile, Mult, MULT-0, MULT-1,
  MULT-OMEGA, KernelMult, SELF-HOST-KERNEL-MULT, lowerMultKernel,
  ORDERED-IR-PROGRAM, SSA-SHAPED, phi, getelementptr, call, ret, alloca,
  load, store, br, condbr, LlvmInstr, LlvmMem, LlvmHold, llvmUnlocked,
  LlvmEmitPath, LlvmMultText, HOST-LLVM-EMIT-PATH, HOST-LLVM-MULT-TEXT,
  HOST-LLVM-MULT-SSA-SMOKE, HOST-LLVM-MULT-SSA-THEOREM, UNIT_SURFACE host surface.
  Module: SystemsLean.LlvmMultSsa
  Short role name (not ProductPath* kitchen-sink).
  Dual evidence: Lean structural pins + lake exe write + just llvm-mult-ssa
  greps of out/llvm-ir/slake_mult_ssa.ll + living LlvmHold unlock true; local pin false.
  Red/green: lake build SystemsLean.LlvmMultSsa; lake exe slake-llvm-mult-ssa;
  just llvm-mult-ssa; just systems-llvm-ir.
  Module must stay ASCII.
  Not freestanding residual free. Not freestanding emit residual free.
  Not freestanding emit. Not PROVABLY re-open. Not llvm unlock claim.
  Host elaborator residual remains. Mult SSA partial only (not full backend).
-/

import SystemsLean.Mult
import SystemsLean.KernelMult
import SystemsLean.LlvmHold
import SystemsLean.LlvmEmitPath
import SystemsLean.LlvmMultText
import SystemsLean.LlvmInstr
import SystemsLean.LlvmMem

namespace SystemsLean.LlvmMultSsa

open SystemsLean.Mult
open SystemsLean.KernelMult (multKernelReady kernelOk lowerMultKernel)

/-! ### HOST-LLVM-MULT-SSA / SLAKE_LLVM_MULT_SSA

  Mult program-graph band lowered to SSA-shaped LLVM IR from KernelMult
  (three Mult grade nodes: MULT-0 erased, MULT-1 linear, MULT-OMEGA value)
  plus Mult SSOT grade names. Written under out/llvm-ir/slake_mult_ssa.ll.
  Partial SSA form (block labels + phi + ordered SSA defs, plus alloca,
  load, store, getelementptr, call, ret, br, and condbr). Does not unlock
  llvm. Does not claim full CFG/dominance production pipeline.
-/

/-- Greppable primary stage id (LLVM Mult SSA lower gate). -/
def stageId : String := "SLAKE_LLVM_MULT_SSA_V0"

/-- Greppable host map id. -/
def hostId : String := "HOST-LLVM-MULT-SSA"

/-- Short surface name (product role). -/
def surfaceId : String := "HOST-LLVM-MULT-SSA"

/-- Surface alias (same durable token). -/
def surfaceAlias : String := "HOST-HOST-LLVM-MULT-SSA"

/-- just recipe for this inventory gate.
    Greppable: justRecipeLlvmMultSsa, llvm-mult-ssa. -/
def justRecipeLlvmMultSsa : String := "llvm-mult-ssa"

/-- Alias used by presence greps (same recipe). -/
def justRecipe : String := justRecipeLlvmMultSsa

/-- Lake exe name.
    Greppable: lakeExeName, slake-llvm-mult-ssa. -/
def lakeExeName : String := "slake-llvm-mult-ssa"

/-- Deferred release surface path cite (not a filesystem read).
    Greppable: llvmIrOutPathCite, out/llvm-ir. -/
def llvmIrOutPathCite : String := "out/llvm-ir"

/-- Mult SSA IR artifact basename under out/llvm-ir.
    Greppable: multSsaBasename, slake_mult_ssa.ll. -/
def multSsaBasename : String := "slake_mult_ssa.ll"

/-- Mult host SSOT module path cite.
    Greppable: multModuleCite, Mult.lean. -/
def multModuleCite : String := "src/systems/SystemsLean/Mult.lean"

/-- Kernel Mult program-graph cite (three-node Mult band).
    Greppable: kernelMultModuleCite, KernelMult.lean. -/
def kernelMultModuleCite : String :=
  "src/systems/SystemsLean/KernelMult.lean"

/-- Mult unit IR peer module cite.
    Greppable: llvmMultTextModuleCite, LlvmMultText. -/
def llvmMultTextModuleCite : String :=
  "src/systems/SystemsLean/LlvmMultText.lean"

/-- Emit path module cite.
    Greppable: llvmEmitPathModuleCite, LlvmEmitPath. -/
def llvmEmitPathModuleCite : String :=
  "src/systems/SystemsLean/LlvmEmitPath.lean"

/-- Hold module path cite (unlock SSoT remains LlvmHold).
    Greppable: llvmHoldModuleCite, LlvmHold. -/
def llvmHoldModuleCite : String :=
  "src/systems/SystemsLean/LlvmHold.lean"

/-- Local inventory finished (structural gate closed for Mult SSA partial).
    Greppable: llvmMultSsaFinishedClaimed. -/
def llvmMultSsaFinishedClaimed : Bool := true

/-- Local unlock pin -- MUST stay false. Does not replace LlvmHold.llvmUnlocked.
    Greppable: llvmMultSsaLlvmUnlocked, llvmMultSsaLocalUnlockFalse. -/
def llvmMultSsaLlvmUnlocked : Bool := false

/-- Alias of local unlock false for inventory greps.
    Greppable: llvmMultSsaLocalUnlockFalse. -/
def llvmMultSsaLocalUnlockFalse : Bool := !llvmMultSsaLlvmUnlocked

/-- Local module does not own unlock (local pin false). Living SSoT is
    LlvmHold.llvmUnlocked (true after unlock residual).
    Greppable: llvmMultSsaKeepsLlvmLocked. -/
def llvmMultSsaKeepsLlvmLocked : Bool :=
  !llvmMultSsaLlvmUnlocked

/-- Mult SSA lower does not unlock llvm (fail-closed).
    Greppable: llvmMultSsaDoesNotUnlockLlvm. -/
def llvmMultSsaDoesNotUnlockLlvm : Bool :=
  llvmMultSsaKeepsLlvmLocked
    && LlvmHold.llvmHoldReady
    && LlvmHold.selfApplyDoesNotUnlockLlvm
    && LlvmEmitPath.llvmEmitPathKeepsLlvmLocked
    && LlvmMultText.llvmMultTextKeepsLlvmLocked

/-- This residual claims Mult-band SSA-shaped IR partial only.
    Greppable: llvmMultSsaPartialClaimed, SSA-SHAPED. -/
def llvmMultSsaPartialClaimed : Bool := true

/-- Full production LLVM backend claim -- MUST stay false.
    Greppable: llvmMultSsaFullBackendClaimed. -/
def llvmMultSsaFullBackendClaimed : Bool := false

/-- Full CFG/dominance production pipeline claim -- MUST stay false.
    Greppable: llvmMultSsaCfgProductionClaimed. -/
def llvmMultSsaCfgProductionClaimed : Bool := false

/-- Local honesty: not freestanding residual free re-open. -/
def llvmMultSsaResidualFreeClaimed : Bool := false

/-- Local honesty: not freestanding product self-host complete rebrand. -/
def llvmMultSsaProductSelfHostCompleteClaimed : Bool := false

/-- Local honesty: not proof complete. -/
def llvmMultSsaProofCompleteClaimed : Bool := false

/-- Local honesty: does not re-open PROVABLY as false (living tip true).
    Local pin stays false meaning "this module does not claim PROVABLY unlock
    work"; living LlvmHold.provablyUnlocked may be true. -/
def llvmMultSsaProvablyUnlockWorkClaimed : Bool := false

/-- Local honesty: not production-ready full out/llvm-ir claim. -/
def llvmMultSsaProductionReadyClaimed : Bool := false

/-- Local honesty: not Rust-native link success claim. -/
def llvmMultSsaRustNativeLinkClaimed : Bool := false

/-- Local honesty: not llvm-as pipeline success claim. -/
def llvmMultSsaLlvmAsClaimed : Bool := false

/-- Mult grade names from Mult SSOT (not hard-coded second dialect).
    Greppable: multGrade0Name, MULT-0. -/
def multGrade0Name : String := Mult.name Mult.mult0

/-- Greppable: multGrade1Name, MULT-1. -/
def multGrade1Name : String := Mult.name Mult.mult1

/-- Greppable: multGradeOmegaName, MULT-OMEGA. -/
def multGradeOmegaName : String := Mult.name Mult.multOmega

/-- Kernel Mult surface id cite.
    Greppable: kernelMultId, SELF-HOST-KERNEL-MULT. -/
def kernelMultId : String := "SELF-HOST-KERNEL-MULT"

/-- Ordered IR program honesty id.
    Greppable: orderedIrProgramId, ORDERED-IR-PROGRAM. -/
def orderedIrProgramId : String := "ORDERED-IR-PROGRAM"

/-- SSA-shaped honesty id (partial form; not full production SSA pipeline).
    Greppable: ssaShapedId, SSA-SHAPED. -/
def ssaShapedId : String := "SSA-SHAPED"

/-- Mult SSA header comments (stage + Mult/KernelMult SSOT + non-claims).
    Greppable: multSsaBanner. -/
def multSsaBanner : String :=
  "; SLAKE_LLVM_MULT_SSA_V0 / HOST-LLVM-MULT-SSA\n"
    ++ "; Generator-owned Mult program-graph SSA-shaped IR from KernelMult + Mult SSOT\n"
    ++ "; Mult grades: " ++ multGrade0Name ++ " " ++ multGrade1Name
    ++ " " ++ multGradeOmegaName ++ "\n"
    ++ "; " ++ kernelMultId ++ " " ++ orderedIrProgramId ++ " "
    ++ ssaShapedId ++ "\n"
    ++ "; Kernel Mult SSOT: src/systems/SystemsLean/KernelMult.lean\n"
    ++ "; Mult SSOT: src/systems/SystemsLean/Mult.lean\n"
    ++ "; Path: out/llvm-ir/slake_mult_ssa.ll (Lean IO.FS.writeFile)\n"
    ++ "; Honesty: local unlock pin false; living LlvmHold.llvmUnlocked true after unlock residual; not full backend\n"
    ++ "; Prior: LlvmMultText Mult unit IR; LlvmEmitPath design+stub (HOST-LLVM-EMIT-PATH)\n"
    ++ "; Recipe: just llvm-mult-ssa / lake exe slake-llvm-mult-ssa\n"
    ++ "; Mult SSA partial: block labels + phi + ordered SSA node defs for Mult band only\n"
    ++ "; Not production LLVM backend. Not full CFG/dominance. Not llvm-as success.\n"
    ++ "; Not Rust-native link. Not freestanding residual free re-open.\n"
    ++ "; Not product freestanding C growth. Host elaborator residual remains.\n"
    ++ "\n"

/-- llc/clang smoke header: filename, rustc datalayout, triple.
    Not a production backend. -/
def multSsaTarget : String :=
  "; llc/clang smoke header. Not a production backend.\n"
    ++ LlvmInstr.moduleHeader
    ++ "\n"

/-- Mult grade tag constants reused as Mult band SSOT (0/1/2).
    Greppable: multSsaConstants, MULT-0, MULT-1, MULT-OMEGA. -/
def multSsaConstants : String :=
  "; Mult grade tag constants (0=" ++ multGrade0Name
    ++ ", 1=" ++ multGrade1Name ++ ", 2=" ++ multGradeOmegaName ++ ")\n"
    ++ LlvmInstr.globalI32Const "slake_mult_ssa_tag_0" "0" multGrade0Name
    ++ LlvmInstr.globalI32Const "slake_mult_ssa_tag_1" "1" multGrade1Name
    ++ LlvmInstr.globalI32Const "slake_mult_ssa_tag_omega" "2" multGradeOmegaName
    ++ "\n"

/-- SSA-shaped Mult grade tag lower: block labels + phi (partial SSA form).
    Maps grade index 0/1/2 to Mult tags; unknown -> -1 (FAIL-CLOSED-UNKNOWN-GRADE).
    Greppable: multSsaGradePhi, phi, SSA-SHAPED, slake_mult_ssa_grade_tag. -/
def multSsaGradePhi : String :=
  "; SSA-SHAPED Mult grade tag lower (partial; Mult band only; not full CFG/dominance)\n"
    ++ "; FAIL-CLOSED-UNKNOWN-GRADE: unknown grade_ix returns -1\n"
    ++ "define i32 @slake_mult_ssa_grade_tag(i32 %grade_ix) {\n"
    ++ "entry:\n"
    ++ LlvmInstr.icmpEqI32 "%is0" "%grade_ix" "0"
    ++ LlvmInstr.condBr "%is0" "%bb_mult0" "%check1"
    ++ "\n"
    ++ "check1:\n"
    ++ LlvmInstr.icmpEqI32 "%is1" "%grade_ix" "1"
    ++ LlvmInstr.condBr "%is1" "%bb_mult1" "%check2"
    ++ "\n"
    ++ "check2:\n"
    ++ LlvmInstr.icmpEqI32 "%is2" "%grade_ix" "2"
    ++ LlvmInstr.condBr "%is2" "%bb_omega" "%bb_reject"
    ++ "\n"
    ++ "bb_mult0: ; " ++ multGrade0Name ++ " / ERASED band node\n"
    ++ LlvmInstr.addI32 "%t0" "0" "0"
    ++ LlvmInstr.brLabel "%merge"
    ++ "\n"
    ++ "bb_mult1: ; " ++ multGrade1Name ++ " / LINEAR band node\n"
    ++ LlvmInstr.addI32 "%t1" "0" "1"
    ++ LlvmInstr.brLabel "%merge"
    ++ "\n"
    ++ "bb_omega: ; " ++ multGradeOmegaName ++ " / VALUE band node\n"
    ++ LlvmInstr.addI32 "%t2" "0" "2"
    ++ LlvmInstr.brLabel "%merge"
    ++ "\n"
    ++ "bb_reject: ; FAIL-CLOSED-UNKNOWN-GRADE\n"
    ++ LlvmInstr.brLabel "%merge"
    ++ "\n"
    ++ "merge:\n"
    ++ LlvmInstr.phiI32 "%tag"
         ("%t0", "%bb_mult0") ("%t1", "%bb_mult1")
         ("%t2", "%bb_omega") ("-1", "%bb_reject")
    ++ LlvmInstr.retI32 "%tag"
    ++ "}\n"
    ++ "\n"

/-- Ordered Mult kernel program as sequential SSA defs (KernelMult three nodes).
    Greppable: multSsaKernelBand, SELF-HOST-KERNEL-MULT, ORDERED-IR-PROGRAM. -/
def multSsaKernelBand : String :=
  "; ORDERED-IR-PROGRAM Mult kernel band (SELF-HOST-KERNEL-MULT lowerMultKernel)\n"
    ++ "; Three nodes: MULT-0 erased, MULT-1 linear, MULT-OMEGA value\n"
    ++ "; SSA-shaped: each node fields are distinct SSA values (not full CFG pipeline)\n"
    ++ "define i1 @slake_mult_ssa_kernel_band_ready() {\n"
    ++ "entry:\n"
    ++ "  ; node0: tag=0 mult=MULT-0 kind=ERASED\n"
    ++ LlvmInstr.addI32 "%n0_tag" "0" "0"
    ++ LlvmInstr.addI32 "%n0_mult" "0" "0"
    ++ LlvmInstr.addI32 "%n0_kind" "0" "2"
    ++ "  ; node1: tag=1 mult=MULT-1 kind=LINEAR\n"
    ++ LlvmInstr.addI32 "%n1_tag" "0" "1"
    ++ LlvmInstr.addI32 "%n1_mult" "0" "1"
    ++ LlvmInstr.addI32 "%n1_kind" "0" "1"
    ++ "  ; node2: tag=2 mult=MULT-OMEGA kind=VALUE\n"
    ++ LlvmInstr.addI32 "%n2_tag" "0" "2"
    ++ LlvmInstr.addI32 "%n2_mult" "0" "2"
    ++ LlvmInstr.addI32 "%n2_kind" "0" "0"
    ++ "  ; length honesty: three Mult kernel nodes\n"
    ++ LlvmInstr.addI32 "%len" "0" "3"
    ++ LlvmInstr.icmpEqI32 "%ok" "%len" "3"
    ++ LlvmInstr.retI1 "%ok"
    ++ "}\n"
    ++ "\n"

/-- Fail-closed Mult tag validity in SSA form (reuses Mult.isValidTag shape).
    Greppable: multSsaIsValid, slake_mult_ssa_is_valid_tag. -/
def multSsaIsValid : String :=
  "; Fail-closed raw tag check (Mult.isValidTag / ofNat? known 0/1/2 only)\n"
    ++ "define i1 @slake_mult_ssa_is_valid_tag(i32 %tag) {\n"
    ++ "entry:\n"
    ++ LlvmInstr.icmpEqI32 "%is0" "%tag" "0"
    ++ LlvmInstr.icmpEqI32 "%is1" "%tag" "1"
    ++ LlvmInstr.icmpEqI32 "%is2" "%tag" "2"
    ++ LlvmInstr.orI1 "%t01" "%is0" "%is1"
    ++ LlvmInstr.orI1 "%ok" "%t01" "%is2"
    ++ LlvmInstr.retI1 "%ok"
    ++ "}\n"

/-- Mult grade cell: alloca, store, gep, load, call, ret. Partial only.
    Greppable: multSsaGradeCell, alloca, getelementptr, load, store, call. -/
def multSsaGradeCell : String :=
  "; alloca / store / getelementptr / load / call / ret (Mult grade cell)\n"
    ++ "; Not production LLVM backend. Not full CFG/dominance.\n"
    ++ "define i32 @slake_mult_ssa_grade_cell(i32 %grade_ix) {\n"
    ++ "entry:\n"
    ++ LlvmMem.gradeCellBody "%grade_ix"
    ++ LlvmInstr.callI32 "%tag" "@slake_mult_ssa_grade_tag" "%v"
    ++ LlvmInstr.retI32 "%tag"
    ++ "}\n"

/-- Fail-closed lookup of the three-cell Mult band by index.
    Unknown index returns -1. xor i1 with true is not. Block labels are
    bb_lookup and bb_lookup_reject so they are not instruction mnemonics.
    Not a production backend. Greppable: slake_mult_ssa_band_lookup. -/
def multSsaBandLookup : String :=
  "; Fail-closed three-cell band lookup. Unknown index returns -1.\n"
    ++ "; Not a production backend. Not full CFG/dominance.\n"
    ++ LlvmInstr.defineI32OneArg "slake_mult_ssa_band_lookup" "%ix"
    ++ "entry:\n"
    ++ LlvmMem.allocaI32x3 "%band"
    ++ LlvmMem.gepI32x3 "%p0" "%band" "0"
    ++ LlvmMem.storeI32 "0" "%p0"
    ++ LlvmMem.gepI32x3 "%p1" "%band" "1"
    ++ LlvmMem.storeI32 "1" "%p1"
    ++ LlvmMem.gepI32x3 "%p2" "%band" "2"
    ++ LlvmMem.storeI32 "2" "%p2"
    ++ LlvmInstr.icmpEqI32 "%in0" "%ix" "0"
    ++ LlvmInstr.icmpEqI32 "%in1" "%ix" "1"
    ++ LlvmInstr.icmpEqI32 "%in2" "%ix" "2"
    ++ LlvmInstr.orI1 "%t01" "%in0" "%in1"
    ++ LlvmInstr.orI1 "%ok" "%t01" "%in2"
    ++ LlvmInstr.xorI1 "%unknown" "%ok" "true"
    ++ LlvmInstr.condBr "%unknown" "%bb_lookup_reject" "%bb_lookup"
    ++ "\n"
    ++ LlvmInstr.blockLabel "bb_lookup"
    ++ LlvmMem.gepI32x3 "%p" "%band" "%ix"
    ++ LlvmMem.loadI32 "%v" "%p"
    ++ LlvmInstr.retI32 "%v"
    ++ "\n"
    ++ LlvmInstr.blockLabel "bb_lookup_reject"
    ++ LlvmInstr.retI32 "-1"
    ++ LlvmInstr.endDefine
    ++ "\n"

/-- End-to-end Mult band lower: three-cell alloca, store, gep, load, call,
    and, select, ret. Not a production backend. Not full CFG/dominance.
    Greppable: slake_mult_ssa_end_to_end. -/
def multSsaEndToEnd : String :=
  "; End-to-end Mult band lower for llc/clang smoke. Not a production backend.\n"
    ++ LlvmInstr.emitFunction
         (LlvmInstr.defineI32NoArg "slake_mult_ssa_end_to_end")
         (LlvmMem.threeCellBandBody
           ++ LlvmInstr.callI32 "%t0" "@slake_mult_ssa_grade_tag" "%v0"
           ++ LlvmInstr.callI32 "%t1" "@slake_mult_ssa_grade_tag" "%v1"
           ++ LlvmInstr.callI32 "%t2" "@slake_mult_ssa_grade_tag" "%v2"
           ++ LlvmInstr.callI1I32 "%ok0" "@slake_mult_ssa_is_valid_tag" "%t0"
           ++ LlvmInstr.callI1I32 "%ok1" "@slake_mult_ssa_is_valid_tag" "%t1"
           ++ LlvmInstr.callI1I32 "%ok2" "@slake_mult_ssa_is_valid_tag" "%t2"
           ++ LlvmInstr.andI1 "%a01" "%ok0" "%ok1"
           ++ LlvmInstr.andI1 "%all" "%a01" "%ok2"
           ++ LlvmInstr.callI1NoArg "%ready"
                "@slake_mult_ssa_kernel_band_ready"
           ++ LlvmInstr.andI1 "%gate" "%all" "%ready"
           ++ LlvmInstr.selectI32 "%out" "%gate" "%t1" "-1"
           ++ LlvmInstr.retI32 "%out")
    ++ "\n"

/-- End-to-end driver for llc/clang smoke. Not a production backend. -/
def multSsaMain : String :=
  "; End-to-end driver for llc/clang smoke. Not a production backend.\n"
    ++ LlvmInstr.emitFunction
         (LlvmInstr.defineI32NoArg "main")
         (LlvmInstr.callI1NoArg "%ready" "@slake_mult_ssa_kernel_band_ready"
           ++ LlvmInstr.callI32 "%tag" "@slake_mult_ssa_grade_tag" "1"
           ++ LlvmInstr.callI1I32 "%ok" "@slake_mult_ssa_is_valid_tag" "%tag"
           ++ LlvmInstr.callI32 "%cell" "@slake_mult_ssa_grade_cell" "1"
           ++ LlvmInstr.callI32NoArg "%e2e" "@slake_mult_ssa_end_to_end"
           ++ LlvmInstr.callI32 "%look" "@slake_mult_ssa_band_lookup" "1"
           ++ LlvmInstr.icmpEqI32 "%same" "%cell" "%e2e"
           ++ LlvmInstr.icmpEqI32 "%same2" "%look" "%cell"
           ++ LlvmInstr.icmpNeI32 "%alive" "%look" "-1"
           ++ LlvmInstr.zextI1ToI32 "%alivei" "%alive"
           ++ LlvmInstr.icmpNeI32 "%alive2" "%alivei" "0"
           ++ LlvmInstr.andI1 "%gate" "%ready" "%ok"
           ++ LlvmInstr.andI1 "%both" "%gate" "%same"
           ++ LlvmInstr.andI1 "%all3" "%both" "%same2"
           ++ LlvmInstr.andI1 "%all4" "%all3" "%alive2"
           ++ LlvmInstr.selectI32 "%ret" "%all4" "%e2e" "-1"
           ++ LlvmInstr.retI32 "%ret")

/-- Named functions in the Mult SSA dump. Order matches package
    concatenation. Not a production backend. -/
def namedFunctionNames : List String :=
  [ "slake_mult_ssa_grade_tag"
  , "slake_mult_ssa_kernel_band_ready"
  , "slake_mult_ssa_is_valid_tag"
  , "slake_mult_ssa_grade_cell"
  , "slake_mult_ssa_band_lookup"
  , "slake_mult_ssa_end_to_end"
  , "main"
  ]

/-- Count of named functions in the Mult SSA dump. Seven. -/
def namedFunctionCount : Nat := namedFunctionNames.length

/-- Full Mult SSA package text (banner + target + constants + grade phi +
    kernel + valid + grade cell + band lookup + end-to-end + main).
    Greppable: multSsaPackage, slake_mult_ssa.ll. -/
def multSsaPackage : String :=
  multSsaBanner ++ multSsaTarget ++ multSsaConstants ++ multSsaGradePhi
    ++ multSsaKernelBand ++ multSsaIsValid ++ multSsaGradeCell
    ++ multSsaBandLookup ++ multSsaEndToEnd ++ multSsaMain

/-- Surface ids + path cites + Mult grade SSOT + KernelMult ready ok. -/
def llvmMultSsaSurfaceOk : Bool :=
  (stageId == "SLAKE_LLVM_MULT_SSA_V0")
    && (hostId == "HOST-LLVM-MULT-SSA")
    && (surfaceId == "HOST-LLVM-MULT-SSA")
    && (surfaceAlias == "HOST-HOST-LLVM-MULT-SSA")
    && (justRecipeLlvmMultSsa == "llvm-mult-ssa")
    && (justRecipe == "llvm-mult-ssa")
    && (lakeExeName == "slake-llvm-mult-ssa")
    && (llvmIrOutPathCite == "out/llvm-ir")
    && (multSsaBasename == "slake_mult_ssa.ll")
    && (multModuleCite == "src/systems/SystemsLean/Mult.lean")
    && (kernelMultModuleCite
      == "src/systems/SystemsLean/KernelMult.lean")
    && (llvmMultTextModuleCite
      == "src/systems/SystemsLean/LlvmMultText.lean")
    && (llvmEmitPathModuleCite
      == "src/systems/SystemsLean/LlvmEmitPath.lean")
    && (llvmHoldModuleCite
      == "src/systems/SystemsLean/LlvmHold.lean")
    && (multGrade0Name == "MULT-0")
    && (multGrade1Name == "MULT-1")
    && (multGradeOmegaName == "MULT-OMEGA")
    && (kernelMultId == "SELF-HOST-KERNEL-MULT")
    && (orderedIrProgramId == "ORDERED-IR-PROGRAM")
    && (ssaShapedId == "SSA-SHAPED")
    && (namedFunctionCount == 7)
    && multKernelReady
    && kernelOk
    && lowerMultKernel.isSome

/-- Package text honesty: Mult grades + stage + SSA defines present.
    Greppable: llvmMultSsaPackageOk. -/
def llvmMultSsaPackageOk : Bool :=
  llvmMultSsaSurfaceOk
    && (multSsaPackage
      == multSsaBanner ++ multSsaTarget ++ multSsaConstants ++ multSsaGradePhi
        ++ multSsaKernelBand ++ multSsaIsValid ++ multSsaGradeCell
        ++ multSsaBandLookup ++ multSsaEndToEnd ++ multSsaMain)
    && (namedFunctionCount == 7)
    && (multSsaBanner
      == "; SLAKE_LLVM_MULT_SSA_V0 / HOST-LLVM-MULT-SSA\n"
        ++ "; Generator-owned Mult program-graph SSA-shaped IR from KernelMult + Mult SSOT\n"
        ++ "; Mult grades: MULT-0 MULT-1 MULT-OMEGA\n"
        ++ "; SELF-HOST-KERNEL-MULT ORDERED-IR-PROGRAM SSA-SHAPED\n"
        ++ "; Kernel Mult SSOT: src/systems/SystemsLean/KernelMult.lean\n"
        ++ "; Mult SSOT: src/systems/SystemsLean/Mult.lean\n"
        ++ "; Path: out/llvm-ir/slake_mult_ssa.ll (Lean IO.FS.writeFile)\n"
        ++ "; Honesty: local unlock pin false; living LlvmHold.llvmUnlocked true after unlock residual; not full backend\n"
        ++ "; Prior: LlvmMultText Mult unit IR; LlvmEmitPath design+stub (HOST-LLVM-EMIT-PATH)\n"
        ++ "; Recipe: just llvm-mult-ssa / lake exe slake-llvm-mult-ssa\n"
        ++ "; Mult SSA partial: block labels + phi + ordered SSA node defs for Mult band only\n"
        ++ "; Not production LLVM backend. Not full CFG/dominance. Not llvm-as success.\n"
        ++ "; Not Rust-native link. Not freestanding residual free re-open.\n"
        ++ "; Not product freestanding C growth. Host elaborator residual remains.\n"
        ++ "\n")

/-- Structural package identity pin only: assembled Mult SSA equals expected.
    NOT filesystem write proof. Actual on-disk write: llvmMultSsaWrite
    (IO.FS.writeFile) + post-read equality + just llvm-mult-ssa greps.
    Greppable: llvmMultSsaWroteExpected. -/
def llvmMultSsaWroteExpected : Bool :=
  llvmMultSsaPackageOk
    && (multSsaPackage
      == multSsaBanner ++ multSsaTarget ++ multSsaConstants ++ multSsaGradePhi
        ++ multSsaKernelBand ++ multSsaIsValid ++ multSsaGradeCell
        ++ multSsaBandLookup ++ multSsaEndToEnd ++ multSsaMain)

/-- Structural ready for LLVM Mult SSA lower residual.
    Greppable: llvmMultSsaReady, HOST-LLVM-MULT-SSA, SLAKE_LLVM_MULT_SSA. -/
def llvmMultSsaReady : Bool :=
  llvmMultSsaFinishedClaimed
    && llvmMultSsaPackageOk
    && llvmMultSsaWroteExpected
    && llvmMultSsaSurfaceOk
    && llvmMultSsaKeepsLlvmLocked
    && llvmMultSsaDoesNotUnlockLlvm
    && llvmMultSsaLocalUnlockFalse
    && llvmMultSsaPartialClaimed
    && !llvmMultSsaLlvmUnlocked
    && !llvmMultSsaFullBackendClaimed
    && !llvmMultSsaCfgProductionClaimed
    && !llvmMultSsaResidualFreeClaimed
    && !llvmMultSsaProductSelfHostCompleteClaimed
    && !llvmMultSsaProofCompleteClaimed
    && !llvmMultSsaProvablyUnlockWorkClaimed
    && !llvmMultSsaProductionReadyClaimed
    && !llvmMultSsaRustNativeLinkClaimed
    && !llvmMultSsaLlvmAsClaimed
    && LlvmHold.llvmHoldReady
    && LlvmEmitPath.llvmEmitPathReady
    && !LlvmEmitPath.llvmEmitPathLlvmUnlocked
    && LlvmMultText.llvmMultTextReady
    && !LlvmMultText.llvmMultTextLlvmUnlocked

/-! ### HOST-LLVM-MULT-SSA-THEOREM (readable statements) -/

theorem llvmMultSsaFinishedClaimed_true :
    llvmMultSsaFinishedClaimed = true :=
  rfl

theorem llvmMultSsaLlvmUnlocked_false :
    llvmMultSsaLlvmUnlocked = false :=
  rfl

theorem llvmMultSsaPartialClaimed_true :
    llvmMultSsaPartialClaimed = true :=
  rfl

theorem llvmMultSsaFullBackendClaimed_false :
    llvmMultSsaFullBackendClaimed = false :=
  rfl

theorem llvmMultSsaCfgProductionClaimed_false :
    llvmMultSsaCfgProductionClaimed = false :=
  rfl

theorem llvmMultSsaKeepsLlvmLocked_true :
    llvmMultSsaKeepsLlvmLocked = true := by
  native_decide

theorem llvmMultSsaDoesNotUnlockLlvm_true :
    llvmMultSsaDoesNotUnlockLlvm = true := by
  native_decide

theorem llvmMultSsaReady_true :
    llvmMultSsaReady = true := by
  native_decide

theorem justRecipeLlvmMultSsa_eq :
    justRecipeLlvmMultSsa = "llvm-mult-ssa" :=
  rfl

theorem llvmMultSsa_stageId_eq :
    stageId = "SLAKE_LLVM_MULT_SSA_V0" :=
  rfl

theorem llvmMultSsa_hostId_eq :
    hostId = "HOST-LLVM-MULT-SSA" :=
  rfl

theorem llvmMultSsa_grades_eq :
    multGrade0Name = "MULT-0"
      && multGrade1Name = "MULT-1"
      && multGradeOmegaName = "MULT-OMEGA" :=
  rfl

theorem llvmMultSsa_claims_false :
    llvmMultSsaLlvmUnlocked = false
      && llvmMultSsaFullBackendClaimed = false
      && llvmMultSsaCfgProductionClaimed = false
      && llvmMultSsaResidualFreeClaimed = false
      && llvmMultSsaProductSelfHostCompleteClaimed = false
      && llvmMultSsaProofCompleteClaimed = false
      && llvmMultSsaProvablyUnlockWorkClaimed = false
      && llvmMultSsaProductionReadyClaimed = false
      && llvmMultSsaRustNativeLinkClaimed = false
      && llvmMultSsaLlvmAsClaimed = false :=
  rfl

theorem llvmMultSsaPackageOk_true :
    llvmMultSsaPackageOk = true := by
  native_decide

theorem llvmMultSsaWroteExpected_true :
    llvmMultSsaWroteExpected = true := by
  native_decide

/-! ### HOST-LLVM-MULT-SSA-SMOKE (quick examples) -/

example : llvmMultSsaFinishedClaimed = true := rfl
example : llvmMultSsaLlvmUnlocked = false := rfl
example : llvmMultSsaPartialClaimed = true := rfl
example : llvmMultSsaFullBackendClaimed = false := rfl
example : llvmMultSsaCfgProductionClaimed = false := rfl
example : llvmMultSsaKeepsLlvmLocked = true := by native_decide
example : llvmMultSsaDoesNotUnlockLlvm = true := by native_decide
example : llvmMultSsaReady = true := by native_decide
example : justRecipeLlvmMultSsa = "llvm-mult-ssa" := rfl
example : multGrade0Name = "MULT-0" := rfl
example : multGrade1Name = "MULT-1" := rfl
example : multGradeOmegaName = "MULT-OMEGA" := rfl
example : LlvmHold.llvmUnlocked = true := rfl
example : llvmMultSsaLlvmUnlocked = false := rfl
example : LlvmEmitPath.llvmEmitPathReady = true := by native_decide
example : LlvmMultText.llvmMultTextReady = true := by native_decide
example : multSsaBasename = "slake_mult_ssa.ll" := rfl
example : ssaShapedId = "SSA-SHAPED" := rfl
example : kernelMultId = "SELF-HOST-KERNEL-MULT" := rfl
example : LlvmInstr.llvmInstrFullBackendClaimed = false := rfl
example : LlvmMem.llvmMemFullBackendClaimed = false := rfl

/-- True if `hay` contains substring `needle` (ASCII scan). -/
def containsSub (hay needle : String) : Bool :=
  (hay.splitOn needle).length > 1

theorem multSsaGradeCell_has_alloca :
    containsSub multSsaGradeCell "alloca" = true := by
  native_decide

theorem multSsaGradeCell_has_getelementptr :
    containsSub multSsaGradeCell "getelementptr" = true := by
  native_decide

theorem multSsaGradeCell_has_load :
    containsSub multSsaGradeCell "load i32" = true := by
  native_decide

theorem multSsaGradeCell_has_store :
    containsSub multSsaGradeCell "store i32" = true := by
  native_decide

theorem multSsaGradeCell_has_call :
    containsSub multSsaGradeCell "call i32" = true := by
  native_decide

theorem multSsaGradeCell_has_ret :
    containsSub multSsaGradeCell "ret i32" = true := by
  native_decide

theorem multSsaPackage_has_grade_cell :
    containsSub multSsaPackage "slake_mult_ssa_grade_cell" = true := by
  native_decide

theorem multSsaPackage_has_main :
    containsSub multSsaPackage "define i32 @main" = true := by
  native_decide

theorem multSsaPackage_has_target_triple :
    containsSub multSsaPackage "target triple" = true := by
  native_decide

theorem named_function_count_eq : namedFunctionCount = 7 := rfl

theorem named_function_names_length :
    namedFunctionNames.length = 7 := rfl

theorem named_function_names_has_band_lookup :
    (namedFunctionNames.filter
      (fun n => n == "slake_mult_ssa_band_lookup")).length = 1 :=
  rfl

theorem multSsaPackage_has_end_to_end :
    containsSub multSsaPackage "slake_mult_ssa_end_to_end" = true := by
  native_decide

theorem multSsaPackage_has_datalayout :
    containsSub multSsaPackage "target datalayout" = true := by
  native_decide

theorem multSsaPackage_has_source_filename :
    containsSub multSsaPackage "source_filename" = true := by
  native_decide

theorem multSsaPackage_has_select :
    containsSub multSsaPackage "select i1" = true := by
  native_decide

theorem multSsaGradeCell_has_ptr :
    containsSub multSsaGradeCell "ptr" = true := by
  native_decide

theorem multSsaPackage_has_band_lookup :
    containsSub multSsaPackage "slake_mult_ssa_band_lookup" = true := by
  native_decide

theorem multSsaPackage_has_xor :
    containsSub multSsaPackage "xor i1" = true := by
  native_decide

theorem multSsaPackage_has_icmp_ne :
    containsSub multSsaPackage "icmp ne" = true := by
  native_decide

theorem multSsaPackage_has_zext :
    containsSub multSsaPackage "zext i1" = true := by
  native_decide

theorem multSsaBandLookup_has_lookup_block :
    containsSub multSsaBandLookup "bb_lookup:" = true := by
  native_decide

theorem multSsaBandLookup_has_reject :
    containsSub multSsaBandLookup "bb_lookup_reject:" = true := by
  native_decide

theorem multSsaBandLookup_uses_define_helper :
    containsSub multSsaBandLookup
      "define i32 @slake_mult_ssa_band_lookup(i32 %ix)" = true := by
  native_decide

/-- Fail closed if written Mult SSA IR lacks greppable honesty tokens. -/
def validateMultSsaPackage (label : String) (text : String) : IO Unit := do
  let need : List String :=
    [ "SLAKE_LLVM_MULT_SSA_V0"
    , "HOST-LLVM-MULT-SSA"
    , "MULT-0"
    , "MULT-1"
    , "MULT-OMEGA"
    , "SELF-HOST-KERNEL-MULT"
    , "ORDERED-IR-PROGRAM"
    , "SSA-SHAPED"
    , "phi i32"
    , "alloca i32"
    , "getelementptr i32"
    , "load i32"
    , "store i32"
    , "call i32"
    , "slake_mult_ssa_grade_cell"
    , "slake_mult_ssa_band_lookup"
    , "define i32 @slake_mult_ssa_band_lookup"
    , "bb_lookup:"
    , "bb_lookup_reject:"
    , "xor i1"
    , "icmp ne"
    , "zext i1"
    , "define i32 @main"
    , "target triple"
    , "target datalayout"
    , "source_filename"
    , "slake_mult_ssa_end_to_end"
    , "alloca [3 x i32]"
    , "select i1"
    , "ptr"
    , "slake_mult_ssa_grade_tag"
    , "slake_mult_ssa_kernel_band_ready"
    , "slake_mult_ssa_is_valid_tag"
    , "slake_mult_ssa_tag_0"
    , "slake_mult_ssa_tag_1"
    , "slake_mult_ssa_tag_omega"
    , "bb_mult0"
    , "bb_mult1"
    , "bb_omega"
    , "bb_reject"
    , "LlvmHold.llvmUnlocked"
    , "out/llvm-ir/slake_mult_ssa.ll"
    , "Not production LLVM backend"
    , "Not full CFG/dominance"
    ]
  for t in need do
    unless containsSub text t do
      IO.eprintln s!"error: {label}: missing greppable token {t}"
      throw (IO.userError s!"{label}: missing {t}")
  for n in namedFunctionNames do
    unless containsSub text n do
      IO.eprintln s!"error: {label}: missing named function {n}"
      throw (IO.userError s!"{label}: missing named function {n}")
  let defineHits := (text.splitOn "\ndefine ").length - 1
  unless defineHits == namedFunctionCount do
    IO.eprintln
      s!"error: {label}: define count {defineHits} != {namedFunctionCount}"
    throw (IO.userError s!"{label}: define count mismatch")
  if containsSub text "llvmUnlocked = true" then
    IO.eprintln s!"error: {label}: unexpected llvmUnlocked true claim"
    throw (IO.userError s!"{label}: unlock forge")
  if containsSub text "SLAKE_EMIT_FREESTANDING_C_V0" then
    IO.eprintln s!"error: {label}: unexpected freestanding C emit stage"
    throw (IO.userError s!"{label}: freestanding stage")
  if containsSub text "full backend true" then
    IO.eprintln s!"error: {label}: unexpected full backend claim"
    throw (IO.userError s!"{label}: full backend forge")

/-- Write Mult SSA IR text under root/out/llvm-ir/slake_mult_ssa.ll.
    Greppable: llvmMultSsaWrite, slake_mult_ssa.ll, IO.FS.writeFile. -/
def llvmMultSsaWrite (root : System.FilePath) : IO Unit := do
  unless llvmMultSsaReady do
    IO.eprintln s!"error: {stageId}: llvmMultSsaReady false"
    throw (IO.userError "llvmMultSsaReady false")
  unless llvmMultSsaWroteExpected do
    IO.eprintln s!"error: {stageId}: llvmMultSsaWroteExpected false"
    throw (IO.userError "llvmMultSsaWroteExpected false")
  let outDir := root / "out" / "llvm-ir"
  let outLl := outDir / multSsaBasename
  IO.println s!"== {stageId}: LLVM Mult SSA lower partial =="
  IO.println s!"  readyPin={llvmMultSsaReady} llvmUnlocked={LlvmHold.llvmUnlocked} fullBackend={llvmMultSsaFullBackendClaimed}"
  IO.FS.createDirAll outDir
  IO.FS.writeFile outLl multSsaPackage
  let written <- IO.FS.readFile outLl
  unless (<- outLl.pathExists) do
    IO.eprintln s!"error: missing Mult SSA IR after write: {outLl}"
    throw (IO.userError "missing Mult SSA IR")
  if written != multSsaPackage then
    IO.eprintln "error: Mult SSA IR written content mismatch"
    throw (IO.userError "Mult SSA IR mismatch")
  validateMultSsaPackage multSsaBasename written
  IO.println s!"GREEN {stageId}: wrote {outLl} ({written.length})"
  IO.println "  greppable: HOST-LLVM-MULT-SSA, SSA-SHAPED, phi, MULT-0/1/OMEGA"
  IO.println "  honesty: local unlock pin false; living LlvmHold unlock true; not full backend"

/-- Drop lake/exe separators so root path is first real arg. -/
def filterArgs : List String -> List String
  | [] => []
  | "--" :: rest => filterArgs rest
  | a :: rest => a :: filterArgs rest

/-- CLI: write Mult SSA IR under repo root (default .). Fail-closed. -/
def main (args : List String) : IO UInt32 := do
  let root : System.FilePath :=
    match filterArgs args with
    | r :: _ => System.FilePath.mk r
    | [] => "."
  try
    llvmMultSsaWrite root
    pure 0
  catch e =>
    IO.eprintln s!"{e}"
    pure 1

end SystemsLean.LlvmMultSsa
