/-
  SPDX: Unlicense
  UNIT_SURFACE host surface. Module: SystemsLean.LlvmInstr
  SKELETON honesty marker (unit walk; host elaborator package).
  RUNTIME-FS. ASCII only. Not freestanding emit. not freestanding C.
  Not product self-host complete.
  SYSTEMS_LEAN_HOST partial -- LLVM instruction kinds for SSA lowering.
  Named forms: phi, getelementptr, call, ret, alloca, load, store, br, condbr.
  Opcode strings are LLVM IR mnemonics. condbr and br share opcode br.
  Distinction is operand shape (i1 dest pair versus a single label).
  Helpers also emit icmp/add/or text used by the Mult-band lower. Those
  are not extra InstrKind names.
  Not a production LLVM backend. Not full CFG or dominance.
  Specification 0002 Clause 4.2 item 3 (optional LLVM path). This file does
  not copy that specification. ASCII only. Zero sorry.
  Module: SystemsLean.LlvmInstr
-/

namespace SystemsLean.LlvmInstr

/-- Occupancy stays 49 names. This module does not mill. -/
def occupancy : Nat := 49

/-- Systems Lean remains not ready for use. -/
def systemsLeanReadyForUse : Bool := false

/-- Full production LLVM backend claim. MUST stay false. -/
def llvmInstrFullBackendClaimed : Bool := false

/-- Instruction kinds lowered in this residual. Already-present SSA is phi. -/
inductive InstrKind where
  | phi
  | getelementptr
  | call
  | ret
  | alloca
  | load
  | store
  | br
  | condbr
  deriving DecidableEq, Repr

/-- LLVM IR mnemonic. condbr is still br in the text. -/
def opcode : InstrKind -> String
  | InstrKind.phi => "phi"
  | InstrKind.getelementptr => "getelementptr"
  | InstrKind.call => "call"
  | InstrKind.ret => "ret"
  | InstrKind.alloca => "alloca"
  | InstrKind.load => "load"
  | InstrKind.store => "store"
  | InstrKind.br => "br"
  | InstrKind.condbr => "br"

/-- Terminators end a basic block. -/
def isTerminator : InstrKind -> Bool
  | InstrKind.ret => true
  | InstrKind.br => true
  | InstrKind.condbr => true
  | InstrKind.phi => false
  | InstrKind.getelementptr => false
  | InstrKind.call => false
  | InstrKind.alloca => false
  | InstrKind.load => false
  | InstrKind.store => false

/-- Memory ops that LlvmMem renders. -/
def isMemory : InstrKind -> Bool
  | InstrKind.alloca => true
  | InstrKind.load => true
  | InstrKind.store => true
  | InstrKind.getelementptr => true
  | InstrKind.phi => false
  | InstrKind.call => false
  | InstrKind.ret => false
  | InstrKind.br => false
  | InstrKind.condbr => false

/-- Unconditional branch text. -/
def brLabel (lab : String) : String :=
  "  br label " ++ lab ++ "\n"

/-- Conditional branch text (LLVM br i1). -/
def condBr (cond tLab fLab : String) : String :=
  "  br i1 " ++ cond ++ ", label " ++ tLab ++ ", label " ++ fLab ++ "\n"

/-- Return i32. -/
def retI32 (v : String) : String :=
  "  ret i32 " ++ v ++ "\n"

/-- Return i1. -/
def retI1 (v : String) : String :=
  "  ret i1 " ++ v ++ "\n"

/-- Call i32 with one i32 argument. -/
def callI32 (dest callee arg : String) : String :=
  "  " ++ dest ++ " = call i32 " ++ callee ++ "(i32 " ++ arg ++ ")\n"

/-- Call i32 with no arguments. -/
def callI32NoArg (dest callee : String) : String :=
  "  " ++ dest ++ " = call i32 " ++ callee ++ "()\n"

/-- Call i1 with no arguments. -/
def callI1NoArg (dest callee : String) : String :=
  "  " ++ dest ++ " = call i1 " ++ callee ++ "()\n"

/-- Call i1 with one i32 argument. -/
def callI1I32 (dest callee arg : String) : String :=
  "  " ++ dest ++ " = call i1 " ++ callee ++ "(i32 " ++ arg ++ ")\n"

/-- Phi i32 with four incoming pairs (dest, pred) as already used by Mult SSA. -/
def phiI32 (dest : String) (a b c d : Prod String String) : String :=
  "  " ++ dest ++ " = phi i32 [ " ++ a.1 ++ ", " ++ a.2 ++ " ], [ "
    ++ b.1 ++ ", " ++ b.2 ++ " ], [ " ++ c.1 ++ ", " ++ c.2
    ++ " ], [ " ++ d.1 ++ ", " ++ d.2 ++ " ]\n"

/-- icmp eq i32. Helper text, not a new InstrKind. -/
def icmpEqI32 (dest lhs rhs : String) : String :=
  "  " ++ dest ++ " = icmp eq i32 " ++ lhs ++ ", " ++ rhs ++ "\n"

/-- add i32. Helper text, not a new InstrKind. -/
def addI32 (dest lhs rhs : String) : String :=
  "  " ++ dest ++ " = add i32 " ++ lhs ++ ", " ++ rhs ++ "\n"

/-- or i1. Helper text, not a new InstrKind. -/
def orI1 (dest lhs rhs : String) : String :=
  "  " ++ dest ++ " = or i1 " ++ lhs ++ ", " ++ rhs ++ "\n"

/-- xor i1. Helper text, not a new InstrKind. xor with true is not. -/
def xorI1 (dest lhs rhs : String) : String :=
  "  " ++ dest ++ " = xor i1 " ++ lhs ++ ", " ++ rhs ++ "\n"

/-- icmp ne i32. Helper text, not a new InstrKind. -/
def icmpNeI32 (dest lhs rhs : String) : String :=
  "  " ++ dest ++ " = icmp ne i32 " ++ lhs ++ ", " ++ rhs ++ "\n"

/-- Basic-block label line. -/
def blockLabel (lab : String) : String :=
  lab ++ ":\n"

/-- Host triple for llc/clang smoke. Not a production backend. -/
def targetTriple : String := "x86_64-unknown-linux-gnu"

/-- target triple line. -/
def targetTripleLine : String :=
  "target triple = \"" ++ targetTriple ++ "\"\n"

/-- Source path written by slake-llvm-mult-ssa. Not a production backend. -/
def sourceFilename : String := "out/llvm-ir/slake_mult_ssa.ll"

/-- SHA-256 of the living dest IR dump at sourceFilename. Seven functions.
    Not dest-C byte identity. Not a production backend. -/
def livingIrSha256 : String :=
  "a236b4d84873030a82e6e223df71198228df32f8065dccc22b5ad0b346913067"

/-- Named function count of that dump. Seven. -/
def livingIrFunctionCount : Nat := 7

/-- source_filename line for llc/clang smoke. -/
def sourceFilenameLine : String :=
  "source_filename = \"" ++ sourceFilename ++ "\"\n"

/-- rustc x86_64-unknown-linux-gnu layout from the product Form 1 rust pin
    (`ref/rust/tests/run-make/linker-plugin-lto-fat/ir.ll`). Not an invented
    LLVM version number. Not a production backend. -/
def dataLayout : String :=
  "e-m:e-i64:64-f80:128-n8:16:32:64-S128"

/-- target datalayout line. -/
def dataLayoutLine : String :=
  "target datalayout = \"" ++ dataLayout ++ "\"\n"

/-- Module header for the Mult SSA dump: filename, layout, triple. -/
def moduleHeader : String :=
  sourceFilenameLine ++ dataLayoutLine ++ targetTripleLine

/-- Named i32 global constant. Helper text, not a new InstrKind. -/
def globalI32Const (name val comment : String) : String :=
  "@" ++ name ++ " = private unnamed_addr constant i32 " ++ val
    ++ ", align 4 ; " ++ comment ++ "\n"

/-- define i32 with one i32 argument. Helper text, not a new InstrKind. -/
def defineI32OneArg (name arg : String) : String :=
  "define i32 @" ++ name ++ "(i32 " ++ arg ++ ") {\n"

/-- define i32 with no arguments. Helper text, not a new InstrKind. -/
def defineI32NoArg (name : String) : String :=
  "define i32 @" ++ name ++ "() {\n"

/-- define i1 with no arguments. Helper text, not a new InstrKind. -/
def defineI1NoArg (name : String) : String :=
  "define i1 @" ++ name ++ "() {\n"

/-- define i1 with one i32 argument. Helper text, not a new InstrKind. -/
def defineI1OneArg (name arg : String) : String :=
  "define i1 @" ++ name ++ "(i32 " ++ arg ++ ") {\n"

/-- Close a define. -/
def endDefine : String := "}\n"

/-- select i32. Helper text, not a new InstrKind. -/
def selectI32 (dest cond tVal fVal : String) : String :=
  "  " ++ dest ++ " = select i1 " ++ cond ++ ", i32 " ++ tVal ++ ", i32 "
    ++ fVal ++ "\n"

/-- and i1. Helper text, not a new InstrKind. -/
def andI1 (dest lhs rhs : String) : String :=
  "  " ++ dest ++ " = and i1 " ++ lhs ++ ", " ++ rhs ++ "\n"

/-- zext i1 to i32. Helper text, not a new InstrKind. -/
def zextI1ToI32 (dest src : String) : String :=
  "  " ++ dest ++ " = zext i1 " ++ src ++ " to i32\n"

/-- Lowered op: named kind plus the IR line that kind renders to. -/
structure LoweredOp where
  kind : InstrKind
  text : String
  deriving Repr

/-- Lower an unconditional br. -/
def lowerBr (lab : String) : LoweredOp :=
  { kind := InstrKind.br, text := brLabel lab }

/-- Lower a condbr (still opcode br). -/
def lowerCondBr (cond tLab fLab : String) : LoweredOp :=
  { kind := InstrKind.condbr, text := condBr cond tLab fLab }

/-- Lower a ret i32. -/
def lowerRetI32 (v : String) : LoweredOp :=
  { kind := InstrKind.ret, text := retI32 v }

/-- Lower a ret i1. -/
def lowerRetI1 (v : String) : LoweredOp :=
  { kind := InstrKind.ret, text := retI1 v }

/-- Lower a call i32. -/
def lowerCallI32 (dest callee arg : String) : LoweredOp :=
  { kind := InstrKind.call, text := callI32 dest callee arg }

/-- Lower a call i32 with no arguments. -/
def lowerCallI32NoArg (dest callee : String) : LoweredOp :=
  { kind := InstrKind.call, text := callI32NoArg dest callee }

/-- Lower a four-incoming phi i32. -/
def lowerPhiI32 (dest : String) (a b c d : Prod String String) : LoweredOp :=
  { kind := InstrKind.phi, text := phiI32 dest a b c d }

/-- Lower a call i1 with no arguments. -/
def lowerCallI1NoArg (dest callee : String) : LoweredOp :=
  { kind := InstrKind.call, text := callI1NoArg dest callee }

/-- Lower a call i1 with one i32 argument. -/
def lowerCallI1I32 (dest callee arg : String) : LoweredOp :=
  { kind := InstrKind.call, text := callI1I32 dest callee arg }

/-- Concatenate lowered ops in order. -/
def emitOps (ops : List LoweredOp) : String :=
  ops.foldl (fun acc o => acc ++ o.text) ""

/-- Wrap a function header, entry label, body, and closer. -/
def emitFunction (header body : String) : String :=
  header ++ "entry:\n" ++ body ++ endDefine

/-- Every kind has a non-empty opcode. -/
def opcodeNonempty (k : InstrKind) : Bool :=
  opcode k != ""

/-- Kind inventory size. Nine named forms. -/
def kindCount : Nat := 9

/-- Terminator inventory size. ret, br, condbr. -/
def terminatorCount : Nat := 3

/-- Memory inventory size. alloca, load, store, getelementptr. -/
def memoryKindCount : Nat := 4

/-- Module header line count: source_filename, datalayout, triple. -/
def moduleHeaderLineCount : Nat := 3

/-- Phi and call are neither terminator nor memory. -/
def isMid : InstrKind -> Bool
  | InstrKind.phi => true
  | InstrKind.call => true
  | InstrKind.ret => false
  | InstrKind.br => false
  | InstrKind.condbr => false
  | InstrKind.alloca => false
  | InstrKind.load => false
  | InstrKind.store => false
  | InstrKind.getelementptr => false

/-- Mid inventory size. phi, call. -/
def midCount : Nat := 2

theorem occupancy_is_49 : occupancy = 49 := rfl

theorem systems_lean_ready_for_use_false :
    systemsLeanReadyForUse = false := rfl

theorem full_backend_false :
    llvmInstrFullBackendClaimed = false := rfl

theorem kindCount_eq : kindCount = 9 := rfl

theorem terminatorCount_eq : terminatorCount = 3 := rfl

theorem memoryKindCount_eq : memoryKindCount = 4 := rfl

theorem moduleHeaderLineCount_eq : moduleHeaderLineCount = 3 := rfl

theorem opcode_phi : opcode InstrKind.phi = "phi" := rfl

theorem opcode_getelementptr :
    opcode InstrKind.getelementptr = "getelementptr" := rfl

theorem opcode_call : opcode InstrKind.call = "call" := rfl

theorem opcode_ret : opcode InstrKind.ret = "ret" := rfl

theorem opcode_alloca : opcode InstrKind.alloca = "alloca" := rfl

theorem opcode_load : opcode InstrKind.load = "load" := rfl

theorem opcode_store : opcode InstrKind.store = "store" := rfl

theorem opcode_br : opcode InstrKind.br = "br" := rfl

theorem opcode_condbr : opcode InstrKind.condbr = "br" := rfl

theorem condbr_shares_br_opcode :
    opcode InstrKind.condbr = opcode InstrKind.br := rfl

theorem ret_is_terminator : isTerminator InstrKind.ret = true := rfl

theorem br_is_terminator : isTerminator InstrKind.br = true := rfl

theorem condbr_is_terminator : isTerminator InstrKind.condbr = true := rfl

theorem alloca_not_terminator : isTerminator InstrKind.alloca = false := rfl

theorem load_not_terminator : isTerminator InstrKind.load = false := rfl

theorem store_not_terminator : isTerminator InstrKind.store = false := rfl

theorem gep_not_terminator :
    isTerminator InstrKind.getelementptr = false := rfl

theorem call_not_terminator : isTerminator InstrKind.call = false := rfl

theorem phi_not_terminator : isTerminator InstrKind.phi = false := rfl

theorem alloca_is_memory : isMemory InstrKind.alloca = true := rfl

theorem load_is_memory : isMemory InstrKind.load = true := rfl

theorem store_is_memory : isMemory InstrKind.store = true := rfl

theorem gep_is_memory : isMemory InstrKind.getelementptr = true := rfl

theorem phi_not_memory : isMemory InstrKind.phi = false := rfl

theorem opcode_nonempty_phi : opcodeNonempty InstrKind.phi = true := rfl

theorem brLabel_eq (lab : String) :
    brLabel lab = "  br label " ++ lab ++ "\n" := rfl

theorem condBr_uses_br_i1 (c t f : String) :
    condBr c t f
      = "  br i1 " ++ c ++ ", label " ++ t ++ ", label " ++ f ++ "\n" := rfl

theorem callI32_uses_call (d f a : String) :
    callI32 d f a
      = "  " ++ d ++ " = call i32 " ++ f ++ "(i32 " ++ a ++ ")\n" := rfl

theorem retI32_uses_ret (v : String) :
    retI32 v = "  ret i32 " ++ v ++ "\n" := rfl

theorem icmpEqI32_eq (d l r : String) :
    icmpEqI32 d l r
      = "  " ++ d ++ " = icmp eq i32 " ++ l ++ ", " ++ r ++ "\n" := rfl

theorem addI32_eq (d l r : String) :
    addI32 d l r
      = "  " ++ d ++ " = add i32 " ++ l ++ ", " ++ r ++ "\n" := rfl

theorem orI1_eq (d l r : String) :
    orI1 d l r
      = "  " ++ d ++ " = or i1 " ++ l ++ ", " ++ r ++ "\n" := rfl

theorem target_triple_eq :
    targetTriple = "x86_64-unknown-linux-gnu" := rfl

theorem data_layout_eq :
    dataLayout = "e-m:e-i64:64-f80:128-n8:16:32:64-S128" := rfl

theorem source_filename_eq :
    sourceFilename = "out/llvm-ir/slake_mult_ssa.ll" := rfl

theorem module_header_has_triple :
    (moduleHeader.splitOn "target triple").length > 1 := by
  native_decide

theorem module_header_has_datalayout :
    (moduleHeader.splitOn "target datalayout").length > 1 := by
  native_decide

theorem selectI32_eq (d c t f : String) :
    selectI32 d c t f
      = "  " ++ d ++ " = select i1 " ++ c ++ ", i32 " ++ t ++ ", i32 "
        ++ f ++ "\n" := rfl

theorem andI1_eq (d l r : String) :
    andI1 d l r
      = "  " ++ d ++ " = and i1 " ++ l ++ ", " ++ r ++ "\n" := rfl

theorem emitFunction_eq (h b : String) :
    emitFunction h b = h ++ "entry:\n" ++ b ++ "}\n" := rfl

theorem lowerCallI1NoArg_kind (d f : String) :
    (lowerCallI1NoArg d f).kind = InstrKind.call := rfl

theorem lowerBr_kind (lab : String) :
    (lowerBr lab).kind = InstrKind.br := rfl

theorem lowerCondBr_kind (c t f : String) :
    (lowerCondBr c t f).kind = InstrKind.condbr := rfl

theorem lowerPhiI32_kind (d : String) (a b c e : Prod String String) :
    (lowerPhiI32 d a b c e).kind = InstrKind.phi := rfl

theorem midCount_eq : midCount = 2 := rfl

theorem kindCount_sum :
    terminatorCount + memoryKindCount + midCount = kindCount := rfl

theorem opcode_nonempty_all (k : InstrKind) :
    opcodeNonempty k = true := by
  cases k <;> rfl

theorem terminator_memory_disjoint (k : InstrKind) :
    (isTerminator k && isMemory k) = false := by
  cases k <;> rfl

theorem mid_not_terminator (k : InstrKind) :
    (isMid k && isTerminator k) = false := by
  cases k <;> rfl

theorem mid_not_memory (k : InstrKind) :
    (isMid k && isMemory k) = false := by
  cases k <;> rfl

theorem kind_class_unique (k : InstrKind) :
    ((if isTerminator k then (1 : Nat) else 0)
      + (if isMemory k then 1 else 0)
      + (if isMid k then 1 else 0)) = 1 := by
  cases k <;> rfl

theorem emitOps_nil : emitOps [] = "" := rfl

theorem emitOps_one_br :
    emitOps [lowerBr "%merge"] = brLabel "%merge" := rfl

theorem xorI1_eq (d l r : String) :
    xorI1 d l r
      = "  " ++ d ++ " = xor i1 " ++ l ++ ", " ++ r ++ "\n" := rfl

theorem icmpNeI32_eq (d l r : String) :
    icmpNeI32 d l r
      = "  " ++ d ++ " = icmp ne i32 " ++ l ++ ", " ++ r ++ "\n" := rfl

theorem zextI1ToI32_eq (d s : String) :
    zextI1ToI32 d s
      = "  " ++ d ++ " = zext i1 " ++ s ++ " to i32\n" := rfl

theorem blockLabel_eq (lab : String) :
    blockLabel lab = lab ++ ":\n" := rfl

theorem callI32NoArg_eq (d f : String) :
    callI32NoArg d f
      = "  " ++ d ++ " = call i32 " ++ f ++ "()\n" := rfl

theorem callI1NoArg_eq (d f : String) :
    callI1NoArg d f
      = "  " ++ d ++ " = call i1 " ++ f ++ "()\n" := rfl

theorem callI1I32_eq (d f a : String) :
    callI1I32 d f a
      = "  " ++ d ++ " = call i1 " ++ f ++ "(i32 " ++ a ++ ")\n" := rfl

theorem retI1_eq (v : String) :
    retI1 v = "  ret i1 " ++ v ++ "\n" := rfl

theorem defineI32NoArg_eq (n : String) :
    defineI32NoArg n = "define i32 @" ++ n ++ "() {\n" := rfl

theorem defineI32OneArg_eq (n a : String) :
    defineI32OneArg n a
      = "define i32 @" ++ n ++ "(i32 " ++ a ++ ") {\n" := rfl

theorem lowerRetI32_kind (v : String) :
    (lowerRetI32 v).kind = InstrKind.ret := rfl

theorem lowerRetI1_kind (v : String) :
    (lowerRetI1 v).kind = InstrKind.ret := rfl

theorem lowerCallI32_kind (d f a : String) :
    (lowerCallI32 d f a).kind = InstrKind.call := rfl

theorem lowerCallI32NoArg_kind (d f : String) :
    (lowerCallI32NoArg d f).kind = InstrKind.call := rfl

theorem lowerCallI1I32_kind (d f a : String) :
    (lowerCallI1I32 d f a).kind = InstrKind.call := rfl

theorem phi_is_mid : isMid InstrKind.phi = true := rfl

theorem call_is_mid : isMid InstrKind.call = true := rfl

theorem ret_not_mid : isMid InstrKind.ret = false := rfl

theorem alloca_not_mid : isMid InstrKind.alloca = false := rfl

/-- Named kinds do not include a lock opcode. Supporting fact. Not LockFree. -/
theorem opcode_never_lock (k : InstrKind) :
    (opcode k == "lock") = false := by
  cases k <;> rfl

/-- Named kinds do not include mutex. Supporting fact. Not LockFree. -/
theorem opcode_never_mutex (k : InstrKind) :
    (opcode k == "mutex") = false := by
  cases k <;> rfl

/-- Mutex lock API names as IR opcodes. Slice inventory, not product LockFree. -/
def opcodeIsMutexApi (k : InstrKind) : Bool :=
  match opcode k with
  | "lock" => true
  | "mutex" => true
  | "pthread_mutex" => true
  | _ => false

/-- Slice IR kinds have no mutex lock opcode. Not product LockFree. -/
theorem opcode_is_never_mutex_api (k : InstrKind) :
    opcodeIsMutexApi k = false := by
  cases k <;> rfl

theorem living_ir_sha256_eq :
    livingIrSha256
      = "a236b4d84873030a82e6e223df71198228df32f8065dccc22b5ad0b346913067" :=
  rfl

theorem living_ir_function_count_eq :
    livingIrFunctionCount = 7 := rfl

end SystemsLean.LlvmInstr
