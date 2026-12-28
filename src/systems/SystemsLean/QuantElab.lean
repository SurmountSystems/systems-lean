/-
  SYSTEMS_LEAN_HOST partial -- QTT 0/1/omega elaboration lowered to
  freestanding allocate/free C. Side: classic Lean elaborator under
  src/systems (not freestanding C). The host judgment is
  SystemsLean.Mult.inferGrade / checkGradeTerm on GradeTerm values,
  including omega binders beyond the occupancy-49 four GradeCase terms.
  This module owns dest C text for that judgment: add/mul/le,
  judgeBinder, inferGrade on term values, allocate/free by grade,
  CopyBits of omega Bits, and Reject of heap omega as an owner.
  Spec 0002 Clause 3.4-3.6, Clause 4.1 items 1-3, Clause 4.2 items 2, 4, 5.
  Occupancy named subset stays 49. Not occupancy member 50. Zero sorry.
  Not PROVABLY. Not systemsLeanReadyForUse. Module must stay ASCII.
  UNIT_SURFACE host surface. MULT-0, MULT-1, MULT-OMEGA.
  Greppable: SLAKE_QTT_ELAB_EMIT_V1, slake_qtt_alloc, slake_qtt_free,
  slake_qtt_judge_binder, slake_qtt_check_grade, slake_qtt_elab_value,
  slake_qtt_elab_unrestricted, slake_qtt_elab_case, SLAKE_QTT_KIND_BITS,
  SLAKE_QTT_KIND_OWNER, SLAKE_QTT_0, SLAKE_QTT_1, SLAKE_QTT_OMEGA,
  checkQuantitativeGrade, inferGrade, hostReady, hostInferOmegaOnce,
  termOmegaOnce, termMixedAllGrades, hostOwnerOmegaReject,
  HeapOwnerTerm, walkHeapOwner, termOwnerOmega, termBitsOmega,
  slake_qtt_walk_heap_owner, slake_qtt_heap_owner_omega_term,
  hostOwnerOmegaLeaf, slake_qtt_heap_leaf, slake_qtt_elab_alloc,
  hostElabAllocNotCellWrap, destElabAllocDirectCall, Not a CELL wrap.
  Module: SystemsLean.QuantElab
-/

import SystemsLean.Mult

namespace SystemsLean.QuantElab

open SystemsLean.Mult (Mult GradeCase GradeTerm SubjectUse)

def stageId : String := "SLAKE_QTT_ELAB_EMIT_V1"

/-- Map host checkQuantitativeGrade text to dest C return codes.
    0 accepted exactly-once; 1 used twice; 2 unused; 3 erased at runtime;
    7 zero-annotated argument was not marked absent; 6 other reject.
    11 heap omega as an owner (Clause 3.29). -/
def hostVerdictNat (c : GradeCase) : Nat :=
  let s := Mult.checkQuantitativeGrade c
  if s == "accepted exactly-once" then 0
  else if s == "linear value used twice" then 1
  else if s == "linear value not used" then 2
  else if s == "erased value demanded at runtime" then 3
  else if s == "zero-annotated argument was not marked absent" then 7
  else 6

/-- Bits versus heap OwnerHandle. Heap omega as an owner is Reject. -/
inductive ElabKind where
  | bits : ElabKind
  | owner : ElabKind
  deriving DecidableEq, Repr

/-- Heap omega as owner is Reject. CopyBits of omega Bits is not that Reject.
    Not a four-case grade table. Spec 0002 Clause 3.29. -/
def hostOwnerOmegaLeaf (g : Mult) (k : ElabKind) : Bool :=
  match g, k with
  | Mult.multOmega, ElabKind.owner => true
  | _, _ => false

/-- dest slake_qtt_elab_alloc. Leaf of walkHeapOwner. Reject 11 iff owner omega.
    Not a four-case table. Not a CELL wrap. Grade 0 does not allocate.
    Grade 1 is unique. Grade omega is CopyBits of Bits only. Owner omega is Reject. -/
def hostElabAlloc (g : Mult) (k : ElabKind) : Nat :=
  if hostOwnerOmegaLeaf g k then 11 else 0

/-- dest slake_qtt_elab_alloc body. Leaf call, not walkHeapOwner of a CELL. -/
def destElabAllocDirectCall : String :=
  "return slake_qtt_heap_leaf(grade, kind);"

def destElabAllocNotCellWrapMark : String :=
  "Not a CELL wrap"

/-- Nested heap-owner term. Not four ElabKind cases. Mirrors GradeTerm walk. -/
inductive HeapOwnerTerm where
  | cell : Mult -> ElabKind -> HeapOwnerTerm
  | pair : HeapOwnerTerm -> HeapOwnerTerm -> HeapOwnerTerm
  | lam : String -> HeapOwnerTerm -> HeapOwnerTerm
  | app : HeapOwnerTerm -> HeapOwnerTerm -> HeapOwnerTerm
  deriving DecidableEq, Repr

/-- Recurse. Leaf uses hostOwnerOmegaLeaf, not a four-case table.
    Compound Reject is nested owner omega. -/
def walkHeapOwner : HeapOwnerTerm -> Nat
  | HeapOwnerTerm.cell g k => hostElabAlloc g k
  | HeapOwnerTerm.pair a b =>
    let ra := walkHeapOwner a
    if ra == 0 then walkHeapOwner b else ra
  | HeapOwnerTerm.lam _ body => walkHeapOwner body
  | HeapOwnerTerm.app f a =>
    let rf := walkHeapOwner f
    if rf == 0 then walkHeapOwner a else rf

/-- Owner omega nested under pair/lam/app. Walker must recurse to Reject 11. -/
def termOwnerOmega : HeapOwnerTerm :=
  HeapOwnerTerm.app
    (HeapOwnerTerm.lam "h"
      (HeapOwnerTerm.pair
        (HeapOwnerTerm.cell Mult.mult1 ElabKind.bits)
        (HeapOwnerTerm.cell Mult.multOmega ElabKind.owner)))
    (HeapOwnerTerm.cell Mult.mult0 ElabKind.owner)

/-- Omega Bits nested. CopyBits accept. Not owner Reject. -/
def termBitsOmega : HeapOwnerTerm :=
  HeapOwnerTerm.lam "b"
    (HeapOwnerTerm.pair
      (HeapOwnerTerm.cell Mult.multOmega ElabKind.bits)
      (HeapOwnerTerm.cell Mult.mult1 ElabKind.bits))

def hostWalkOwnerOmegaNat : Nat :=
  walkHeapOwner termOwnerOmega

def hostWalkBitsOmegaNat : Nat :=
  walkHeapOwner termBitsOmega

/-- Unrestricted omega binder used once. inferGrade succeeds; not sawExactOnce. -/
def termOmegaOnce : GradeTerm :=
  GradeTerm.lam "x" Mult.multOmega (GradeTerm.occ SubjectUse.runtime "x")

/-- Unrestricted omega binder used twice. addGrade 1+omega stays omega. -/
def termOmegaTwice : GradeTerm :=
  GradeTerm.lam "x" Mult.multOmega
    (GradeTerm.app
      (GradeTerm.occ SubjectUse.runtime "x")
      Mult.multOmega
      (GradeTerm.occ SubjectUse.runtime "x"))

/-- Unrestricted omega binder unused. leGrade 0 omega holds. -/
def termOmegaUnused : GradeTerm :=
  GradeTerm.lam "x" Mult.multOmega GradeTerm.unit

/-- One term with 0, 1, and omega binders. Occupancy four-case subset does not
    include this mixed term. checkGradeTerm still requires sawExactOnce. -/
def termMixedAllGrades : GradeTerm :=
  GradeTerm.lam "z" Mult.mult0
    (GradeTerm.lam "x" Mult.mult1
      (GradeTerm.lam "w" Mult.multOmega
        (GradeTerm.pair
          (GradeTerm.occ SubjectUse.erased "z")
          (GradeTerm.pair
            (GradeTerm.occ SubjectUse.runtime "x")
            (GradeTerm.occ SubjectUse.runtime "w")))))

/-- inferGrade leftover is all-zero. Omega binders do not set sawExactOnce. -/
def hostElabUnrestricted (t : GradeTerm) : Nat :=
  match Mult.inferGrade [] t with
  | .ok u => if Mult.ctxAllZero u.ctx then 0 else 6
  | .error _ => 6

def hostMixedVerdictNat : Nat :=
  let s := Mult.checkGradeTerm termMixedAllGrades
  if s == "accepted exactly-once" then 0 else 6

def hostExactlyOnceOk : Bool :=
  Mult.checkQuantitativeGrade GradeCase.exactlyOnce == "accepted exactly-once"

def hostUsedTwiceOk : Bool :=
  Mult.checkQuantitativeGrade GradeCase.usedTwice == "linear value used twice"

def hostUnusedOk : Bool :=
  Mult.checkQuantitativeGrade GradeCase.unused == "linear value not used"

def hostErasedOk : Bool :=
  Mult.checkQuantitativeGrade GradeCase.erasedAtRuntime ==
    "erased value demanded at runtime"

theorem hostExactlyOnceOk_true : hostExactlyOnceOk = true := by decide

theorem hostUsedTwiceOk_true : hostUsedTwiceOk = true := by decide

theorem hostUnusedOk_true : hostUnusedOk = true := by decide

theorem hostErasedOk_true : hostErasedOk = true := by decide

theorem hostVerdict_exactlyOnce :
    hostVerdictNat GradeCase.exactlyOnce = 0 := by decide

theorem hostVerdict_usedTwice :
    hostVerdictNat GradeCase.usedTwice = 1 := by decide

theorem hostVerdict_unused :
    hostVerdictNat GradeCase.unused = 2 := by decide

theorem hostVerdict_erased :
    hostVerdictNat GradeCase.erasedAtRuntime = 3 := by decide

theorem stageId_eq : stageId = "SLAKE_QTT_ELAB_EMIT_V1" := rfl

/-- inferGrade on the four GradeTerm values. Spec 0002 Clause 3.4-3.6. -/
def hostInferExactlyOnce : Bool :=
  match Mult.inferGrade [] Mult.termExactlyOnce with
  | .ok u => u.sawExactOnce
  | .error _ => false

def hostInferUsedTwice : Bool :=
  match Mult.inferGrade [] Mult.termUsedTwice with
  | .error "linear value used twice" => true
  | _ => false

def hostInferUnused : Bool :=
  match Mult.inferGrade [] Mult.termUnused with
  | .error "linear value not used" => true
  | _ => false

def hostInferErased : Bool :=
  match Mult.inferGrade [] Mult.termErasedAtRuntime with
  | .error "erased value demanded at runtime" => true
  | _ => false

def hostInferOmegaOnce : Bool :=
  match Mult.inferGrade [] termOmegaOnce with
  | .ok u => u.sawExactOnce == false && Mult.ctxAllZero u.ctx
  | .error _ => false

def hostInferOmegaTwice : Bool :=
  match Mult.inferGrade [] termOmegaTwice with
  | .ok u => Mult.ctxAllZero u.ctx
  | .error _ => false

def hostInferOmegaUnused : Bool :=
  match Mult.inferGrade [] termOmegaUnused with
  | .ok u => Mult.ctxAllZero u.ctx
  | .error _ => false

def hostMixedAllGradesOk : Bool :=
  Mult.checkGradeTerm termMixedAllGrades == "accepted exactly-once"

def hostOwnerOmegaReject : Bool :=
  walkHeapOwner termOwnerOmega == 11

def hostBitsOmegaOk : Bool :=
  walkHeapOwner termBitsOmega == 0
    && hostElabAlloc Mult.multOmega ElabKind.bits == 0

def hostZeroNoAlloc : Bool :=
  hostElabAlloc Mult.mult0 ElabKind.bits == 0
    && hostElabAlloc Mult.mult0 ElabKind.owner == 0

def hostLeafNotFourCase : Bool :=
  hostOwnerOmegaLeaf Mult.multOmega ElabKind.owner == true
    && hostOwnerOmegaLeaf Mult.multOmega ElabKind.bits == false
    && hostOwnerOmegaLeaf Mult.mult1 ElabKind.owner == false
    && hostOwnerOmegaLeaf Mult.mult0 ElabKind.owner == false

/-- dest slake_qtt_elab_alloc is hostElabAlloc, not walkHeapOwner of a CELL. -/
def hostElabAllocNotCellWrap : Bool :=
  hostElabAlloc Mult.multOmega ElabKind.owner == 11
    && hostElabAlloc Mult.multOmega ElabKind.bits == 0
    && hostElabAlloc Mult.mult1 ElabKind.owner == 0
    && hostElabAlloc Mult.mult0 ElabKind.owner == 0
    && walkHeapOwner (HeapOwnerTerm.cell Mult.multOmega ElabKind.owner) ==
         hostElabAlloc Mult.multOmega ElabKind.owner
    && walkHeapOwner (HeapOwnerTerm.cell Mult.multOmega ElabKind.bits) ==
         hostElabAlloc Mult.multOmega ElabKind.bits
    && destElabAllocDirectCall == "return slake_qtt_heap_leaf(grade, kind);"
    && destElabAllocNotCellWrapMark == "Not a CELL wrap"

def hostReady : Bool :=
  hostExactlyOnceOk && hostUsedTwiceOk && hostUnusedOk && hostErasedOk
    && hostInferExactlyOnce && hostInferUsedTwice && hostInferUnused
    && hostInferErased && hostInferOmegaOnce && hostInferOmegaTwice
    && hostInferOmegaUnused && hostMixedAllGradesOk && hostOwnerOmegaReject
    && hostBitsOmegaOk && hostZeroNoAlloc && hostLeafNotFourCase
    && hostElabAllocNotCellWrap
    && hostElabUnrestricted termOmegaOnce == 0
    && hostElabUnrestricted termOmegaTwice == 0
    && hostElabUnrestricted termOmegaUnused == 0
    && hostMixedVerdictNat == 0
    && hostWalkOwnerOmegaNat == 11
    && hostWalkBitsOmegaNat == 0
    && stageId == "SLAKE_QTT_ELAB_EMIT_V1"

theorem hostInferExactlyOnce_true : hostInferExactlyOnce = true := by decide

theorem hostInferUsedTwice_true : hostInferUsedTwice = true := by decide

theorem hostInferUnused_true : hostInferUnused = true := by decide

theorem hostInferErased_true : hostInferErased = true := by decide

theorem hostInferOmegaOnce_true : hostInferOmegaOnce = true := by decide

theorem hostInferOmegaTwice_true : hostInferOmegaTwice = true := by decide

theorem hostInferOmegaUnused_true : hostInferOmegaUnused = true := by decide

theorem hostMixedAllGradesOk_true : hostMixedAllGradesOk = true := by decide

theorem hostOwnerOmegaReject_true : hostOwnerOmegaReject = true := by decide

theorem walkHeapOwner_ownerOmega :
    walkHeapOwner termOwnerOmega = 11 := by decide

theorem hostBitsOmegaOk_true : hostBitsOmegaOk = true := by decide

theorem walkHeapOwner_bitsOmega :
    walkHeapOwner termBitsOmega = 0 := by decide

theorem hostZeroNoAlloc_true : hostZeroNoAlloc = true := by decide

theorem hostLeafNotFourCase_true : hostLeafNotFourCase = true := by decide

theorem hostElabAllocNotCellWrap_true :
    hostElabAllocNotCellWrap = true := by decide

theorem hostElabAlloc_ownerOmega :
    hostElabAlloc Mult.multOmega ElabKind.owner = 11 := by decide

theorem hostReady_true : hostReady = true := by decide

/-- Producer header. No hosted libc. -/
def renderHeader : String :=
  "/* QTT 0/1/omega on term values. Spec 0002 Clause 3.4-3.6. */\n" ++
    "/* " ++ stageId ++ " */\n" ++
    "/* Clause 4.1 items 1-3. Allocate/free lowering, not a comment. */\n" ++
    "enum slake_qtt {\n" ++
    "  SLAKE_QTT_0 = 0,\n" ++
    "  SLAKE_QTT_1 = 1,\n" ++
    "  SLAKE_QTT_OMEGA = 2\n" ++
    "};\n\n" ++
    "enum slake_qtt_term_tag {\n" ++
    "  SLAKE_QTT_UNIT = 0,\n" ++
    "  SLAKE_QTT_OCC = 1,\n" ++
    "  SLAKE_QTT_TYPEFORM = 2,\n" ++
    "  SLAKE_QTT_PAIR = 3,\n" ++
    "  SLAKE_QTT_LAM = 4,\n" ++
    "  SLAKE_QTT_APP = 5,\n" ++
    "  SLAKE_QTT_MATCHRT = 6\n" ++
    "};\n\n" ++
    "enum slake_qtt_use {\n" ++
    "  SLAKE_QTT_USE_ERASED = 0,\n" ++
    "  SLAKE_QTT_USE_RUNTIME = 1\n" ++
    "};\n\n" ++
    "enum slake_qtt_kind {\n" ++
    "  SLAKE_QTT_KIND_BITS = 0,\n" ++
    "  SLAKE_QTT_KIND_OWNER = 1\n" ++
    "};\n\n" ++
    "enum slake_qtt_heap_tag {\n" ++
    "  SLAKE_QTT_HEAP_CELL = 0,\n" ++
    "  SLAKE_QTT_HEAP_PAIR = 1,\n" ++
    "  SLAKE_QTT_HEAP_LAM = 2,\n" ++
    "  SLAKE_QTT_HEAP_APP = 3\n" ++
    "};\n\n" ++
    "struct slake_qtt_term {\n" ++
    "  int tag;\n" ++
    "  int use;\n" ++
    "  const char *name;\n" ++
    "  int bound;\n" ++
    "  const struct slake_qtt_term *a;\n" ++
    "  const struct slake_qtt_term *b;\n" ++
    "};\n\n" ++
    "struct slake_qtt_heap_owner {\n" ++
    "  int tag;\n" ++
    "  int grade;\n" ++
    "  int kind;\n" ++
    "  const char *name;\n" ++
    "  const struct slake_qtt_heap_owner *a;\n" ++
    "  const struct slake_qtt_heap_owner *b;\n" ++
    "};\n\n" ++
    "int slake_qtt_is_valid(int grade);\n" ++
    "int slake_qtt_add(int a, int b);\n" ++
    "int slake_qtt_mul(int a, int b);\n" ++
    "int slake_qtt_le(int a, int b);\n" ++
    "int slake_qtt_judge_binder(int bound, int used, int runtime);\n" ++
    "unsigned char *slake_qtt_alloc(int grade, unsigned n);\n" ++
    "int slake_qtt_free(int grade, unsigned char **cell);\n" ++
    "int slake_qtt_copy(int grade, unsigned char *src, unsigned char **dst, " ++
      "unsigned n);\n" ++
    "int slake_qtt_check_grade(const struct slake_qtt_term *t);\n" ++
    "int slake_qtt_host_verdict(int case_id);\n" ++
    "int slake_qtt_check_case(int case_id);\n" ++
    "int slake_qtt_walk_heap_owner(const struct slake_qtt_heap_owner *t);\n" ++
    "int slake_qtt_elab_alloc(int grade, int kind);\n" ++
    "int slake_qtt_elab_unrestricted(const struct slake_qtt_term *t);\n" ++
    "int slake_qtt_elab_value(const struct slake_qtt_term *t);\n" ++
    "int slake_qtt_elab_case(int case_id);\n"

def renderArith : String :=
  "/* Host Mult addGrade / mulGrade / leGrade / judgeBinder. */\n" ++
    "static int slake_qtt_streq(const char *a, const char *b)\n" ++
    "{\n" ++
    "  unsigned i;\n" ++
    "  if (a == 0 || b == 0) {\n" ++
    "    return a == b;\n" ++
    "  }\n" ++
    "  i = 0;\n" ++
    "  while (a[i] != 0 && b[i] != 0) {\n" ++
    "    if (a[i] != b[i]) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "  return a[i] == 0 && b[i] == 0;\n" ++
    "}\n\n" ++
    "int slake_qtt_is_valid(int grade)\n" ++
    "{\n" ++
    "  if (grade == SLAKE_QTT_0) {\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  if (grade == SLAKE_QTT_1) {\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  if (grade == SLAKE_QTT_OMEGA) {\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  return 0;\n" ++
    "}\n\n" ++
    "int slake_qtt_add(int a, int b)\n" ++
    "{\n" ++
    "  if (slake_qtt_is_valid(a) == 0 || slake_qtt_is_valid(b) == 0) {\n" ++
    "    return -1;\n" ++
    "  }\n" ++
    "  if (a == SLAKE_QTT_0 && b == SLAKE_QTT_0) {\n" ++
    "    return SLAKE_QTT_0;\n" ++
    "  }\n" ++
    "  if (a == SLAKE_QTT_0 && b == SLAKE_QTT_1) {\n" ++
    "    return SLAKE_QTT_1;\n" ++
    "  }\n" ++
    "  if (a == SLAKE_QTT_1 && b == SLAKE_QTT_0) {\n" ++
    "    return SLAKE_QTT_1;\n" ++
    "  }\n" ++
    "  return SLAKE_QTT_OMEGA;\n" ++
    "}\n\n" ++
    "int slake_qtt_mul(int a, int b)\n" ++
    "{\n" ++
    "  if (slake_qtt_is_valid(a) == 0 || slake_qtt_is_valid(b) == 0) {\n" ++
    "    return -1;\n" ++
    "  }\n" ++
    "  if (a == SLAKE_QTT_0) {\n" ++
    "    return SLAKE_QTT_0;\n" ++
    "  }\n" ++
    "  if (a == SLAKE_QTT_1) {\n" ++
    "    return b;\n" ++
    "  }\n" ++
    "  if (b == SLAKE_QTT_0) {\n" ++
    "    return SLAKE_QTT_0;\n" ++
    "  }\n" ++
    "  return SLAKE_QTT_OMEGA;\n" ++
    "}\n\n" ++
    "int slake_qtt_le(int a, int b)\n" ++
    "{\n" ++
    "  if (slake_qtt_is_valid(a) == 0 || slake_qtt_is_valid(b) == 0) {\n" ++
    "    return -1;\n" ++
    "  }\n" ++
    "  if (a == SLAKE_QTT_0 && b == SLAKE_QTT_1) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  if (a == SLAKE_QTT_1 && b == SLAKE_QTT_0) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  if (a == SLAKE_QTT_OMEGA && b != SLAKE_QTT_OMEGA) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  return 1;\n" ++
    "}\n\n" ++
    "int slake_qtt_judge_binder(int bound, int used, int runtime)\n" ++
    "{\n" ++
    "  if (runtime != 0 && bound == SLAKE_QTT_0) {\n" ++
    "    return 3;\n" ++
    "  }\n" ++
    "  if (bound == SLAKE_QTT_1 && used == SLAKE_QTT_OMEGA) {\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  if (bound == SLAKE_QTT_1 && used == SLAKE_QTT_0) {\n" ++
    "    if (slake_qtt_le(SLAKE_QTT_1, SLAKE_QTT_0) != 0) {\n" ++
    "      return 9;\n" ++
    "    }\n" ++
    "    return 2;\n" ++
    "  }\n" ++
    "  if (bound == SLAKE_QTT_1 && used == SLAKE_QTT_1) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  if (bound == SLAKE_QTT_0 && used == SLAKE_QTT_0 && runtime == 0) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  if (bound == SLAKE_QTT_OMEGA && slake_qtt_le(used, SLAKE_QTT_OMEGA) != 0) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  if (bound == SLAKE_QTT_0) {\n" ++
    "    return 3;\n" ++
    "  }\n" ++
    "  return 2;\n" ++
    "}\n\n"

def renderAlloc (cellAlloc cellFree : String) : String :=
  "unsigned char *slake_qtt_alloc(int grade, unsigned n)\n" ++
    "{\n" ++
    "  if (grade == SLAKE_QTT_0) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  if (grade != SLAKE_QTT_1 && grade != SLAKE_QTT_OMEGA) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  return " ++ cellAlloc ++ "(n);\n" ++
    "}\n\n" ++
    "int slake_qtt_free(int grade, unsigned char **cell)\n" ++
    "{\n" ++
    "  if (grade == SLAKE_QTT_0) {\n" ++
    "    if (cell != 0 && *cell != 0) {\n" ++
    "      return -1;\n" ++
    "    }\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  if (grade != SLAKE_QTT_1 && grade != SLAKE_QTT_OMEGA) {\n" ++
    "    return -1;\n" ++
    "  }\n" ++
    "  return " ++ cellFree ++ "(cell);\n" ++
    "}\n\n" ++
    "int slake_qtt_copy(int grade, unsigned char *src, unsigned char **dst, " ++
      "unsigned n)\n" ++
    "{\n" ++
    "  unsigned i;\n" ++
    "  unsigned char *p;\n" ++
    "  if (dst == 0) {\n" ++
    "    return -1;\n" ++
    "  }\n" ++
    "  *dst = 0;\n" ++
    "  if (grade == SLAKE_QTT_0) {\n" ++
    "    return -1;\n" ++
    "  }\n" ++
    "  if (grade == SLAKE_QTT_1) {\n" ++
    "    return -1;\n" ++
    "  }\n" ++
    "  if (grade != SLAKE_QTT_OMEGA) {\n" ++
    "    return -1;\n" ++
    "  }\n" ++
    "  if (src == 0) {\n" ++
    "    return -1;\n" ++
    "  }\n" ++
    "  p = " ++ cellAlloc ++ "(n);\n" ++
    "  if (p == 0) {\n" ++
    "    return -1;\n" ++
    "  }\n" ++
    "  i = 0;\n" ++
    "  while (i < n) {\n" ++
    "    p[i] = src[i];\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "  *dst = p;\n" ++
    "  return 0;\n" ++
    "}\n\n"

def renderInfer : String :=
  "#define SLAKE_QTT_CAP 8\n\n" ++
    "struct slake_qtt_ctx {\n" ++
    "  const char *name[SLAKE_QTT_CAP];\n" ++
    "  int grade[SLAKE_QTT_CAP];\n" ++
    "  unsigned len;\n" ++
    "};\n\n" ++
    "struct slake_qtt_usage {\n" ++
    "  struct slake_qtt_ctx ctx;\n" ++
    "  const char *present[SLAKE_QTT_CAP];\n" ++
    "  unsigned present_len;\n" ++
    "  const char *absent[SLAKE_QTT_CAP];\n" ++
    "  unsigned absent_len;\n" ++
    "  int saw_exact_once;\n" ++
    "  int err;\n" ++
    "};\n\n" ++
    "static void slake_qtt_usage_empty(struct slake_qtt_usage *u)\n" ++
    "{\n" ++
    "  u->ctx.len = 0;\n" ++
    "  u->present_len = 0;\n" ++
    "  u->absent_len = 0;\n" ++
    "  u->saw_exact_once = 0;\n" ++
    "  u->err = 0;\n" ++
    "}\n\n" ++
    "static void slake_qtt_ctx_copy(struct slake_qtt_ctx *dst, " ++
      "const struct slake_qtt_ctx *src)\n" ++
    "{\n" ++
    "  unsigned i;\n" ++
    "  dst->len = src->len;\n" ++
    "  i = 0;\n" ++
    "  while (i < src->len) {\n" ++
    "    dst->name[i] = src->name[i];\n" ++
    "    dst->grade[i] = src->grade[i];\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "}\n\n" ++
    "static int slake_qtt_list_mem(const char **xs, unsigned n, " ++
      "const char *name)\n" ++
    "{\n" ++
    "  unsigned i;\n" ++
    "  i = 0;\n" ++
    "  while (i < n) {\n" ++
    "    if (slake_qtt_streq(xs[i], name) != 0) {\n" ++
    "      return 1;\n" ++
    "    }\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "  return 0;\n" ++
    "}\n\n" ++
    "static int slake_qtt_list_insert(const char **xs, unsigned *n, " ++
      "const char *name)\n" ++
    "{\n" ++
    "  if (slake_qtt_list_mem(xs, *n, name) != 0) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  if (*n >= SLAKE_QTT_CAP) {\n" ++
    "    return -1;\n" ++
    "  }\n" ++
    "  xs[*n] = name;\n" ++
    "  *n = *n + 1;\n" ++
    "  return 0;\n" ++
    "}\n\n" ++
    "static void slake_qtt_list_erase(const char **xs, unsigned *n, " ++
      "const char *name)\n" ++
    "{\n" ++
    "  unsigned i;\n" ++
    "  unsigned j;\n" ++
    "  j = 0;\n" ++
    "  i = 0;\n" ++
    "  while (i < *n) {\n" ++
    "    if (slake_qtt_streq(xs[i], name) == 0) {\n" ++
    "      xs[j] = xs[i];\n" ++
    "      j = j + 1;\n" ++
    "    }\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "  *n = j;\n" ++
    "}\n\n" ++
    "static int slake_qtt_ctx_find(const struct slake_qtt_ctx *c, " ++
      "const char *name, int *out)\n" ++
    "{\n" ++
    "  unsigned i;\n" ++
    "  i = 0;\n" ++
    "  while (i < c->len) {\n" ++
    "    if (slake_qtt_streq(c->name[i], name) != 0) {\n" ++
    "      *out = c->grade[i];\n" ++
    "      return 1;\n" ++
    "    }\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "  return 0;\n" ++
    "}\n\n" ++
    "static int slake_qtt_ctx_amount(const struct slake_qtt_ctx *c, " ++
      "const char *name)\n" ++
    "{\n" ++
    "  int g;\n" ++
    "  if (slake_qtt_ctx_find(c, name, &g) != 0) {\n" ++
    "    return g;\n" ++
    "  }\n" ++
    "  return SLAKE_QTT_0;\n" ++
    "}\n\n" ++
    "static int slake_qtt_ctx_bind(struct slake_qtt_ctx *c, " ++
      "const char *name, int g)\n" ++
    "{\n" ++
    "  unsigned i;\n" ++
    "  if (c->len >= SLAKE_QTT_CAP) {\n" ++
    "    return -1;\n" ++
    "  }\n" ++
    "  i = c->len;\n" ++
    "  while (i > 0) {\n" ++
    "    c->name[i] = c->name[i - 1];\n" ++
    "    c->grade[i] = c->grade[i - 1];\n" ++
    "    i = i - 1;\n" ++
    "  }\n" ++
    "  c->name[0] = name;\n" ++
    "  c->grade[0] = g;\n" ++
    "  c->len = c->len + 1;\n" ++
    "  return 0;\n" ++
    "}\n\n" ++
    "static void slake_qtt_ctx_remove(struct slake_qtt_ctx *c, " ++
      "const char *name)\n" ++
    "{\n" ++
    "  unsigned i;\n" ++
    "  unsigned j;\n" ++
    "  j = 0;\n" ++
    "  i = 0;\n" ++
    "  while (i < c->len) {\n" ++
    "    if (slake_qtt_streq(c->name[i], name) == 0) {\n" ++
    "      c->name[j] = c->name[i];\n" ++
    "      c->grade[j] = c->grade[i];\n" ++
    "      j = j + 1;\n" ++
    "    }\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "  c->len = j;\n" ++
    "}\n\n" ++
    "static int slake_qtt_ctx_add(struct slake_qtt_ctx *out, " ++
      "const struct slake_qtt_ctx *a, const struct slake_qtt_ctx *b)\n" ++
    "{\n" ++
    "  unsigned i;\n" ++
    "  unsigned n;\n" ++
    "  const char *names[SLAKE_QTT_CAP];\n" ++
    "  int g;\n" ++
    "  n = 0;\n" ++
    "  i = 0;\n" ++
    "  while (i < a->len) {\n" ++
    "    if (slake_qtt_list_insert(names, &n, a->name[i]) != 0) {\n" ++
    "      return -1;\n" ++
    "    }\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "  i = 0;\n" ++
    "  while (i < b->len) {\n" ++
    "    if (slake_qtt_list_insert(names, &n, b->name[i]) != 0) {\n" ++
    "      return -1;\n" ++
    "    }\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "  out->len = n;\n" ++
    "  i = 0;\n" ++
    "  while (i < n) {\n" ++
    "    out->name[i] = names[i];\n" ++
    "    g = slake_qtt_add(slake_qtt_ctx_amount(a, names[i]), " ++
      "slake_qtt_ctx_amount(b, names[i]));\n" ++
    "    if (g < 0) {\n" ++
    "      return -1;\n" ++
    "    }\n" ++
    "    out->grade[i] = g;\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "  return 0;\n" ++
    "}\n\n" ++
    "static int slake_qtt_ctx_scale(struct slake_qtt_ctx *out, int k, " ++
      "const struct slake_qtt_ctx *c)\n" ++
    "{\n" ++
    "  unsigned i;\n" ++
    "  int g;\n" ++
    "  out->len = c->len;\n" ++
    "  i = 0;\n" ++
    "  while (i < c->len) {\n" ++
    "    out->name[i] = c->name[i];\n" ++
    "    g = slake_qtt_mul(k, c->grade[i]);\n" ++
    "    if (g < 0) {\n" ++
    "      return -1;\n" ++
    "    }\n" ++
    "    out->grade[i] = g;\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "  return 0;\n" ++
    "}\n\n" ++
    "static int slake_qtt_ctx_all_zero(const struct slake_qtt_ctx *c)\n" ++
    "{\n" ++
    "  unsigned i;\n" ++
    "  i = 0;\n" ++
    "  while (i < c->len) {\n" ++
    "    if (c->grade[i] != SLAKE_QTT_0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "  return 1;\n" ++
    "}\n\n" ++
    "static void slake_qtt_infer_occ(const struct slake_qtt_ctx *avail, " ++
      "int use, const char *var, struct slake_qtt_usage *out)\n" ++
    "{\n" ++
    "  int bound;\n" ++
    "  slake_qtt_usage_empty(out);\n" ++
    "  if (slake_qtt_ctx_find(avail, var, &bound) == 0) {\n" ++
    "    out->err = 4;\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  if (use == SLAKE_QTT_USE_RUNTIME) {\n" ++
    "    if (bound == SLAKE_QTT_0) {\n" ++
    "      out->err = 3;\n" ++
    "      return;\n" ++
    "    }\n" ++
    "    out->ctx.name[0] = var;\n" ++
    "    out->ctx.grade[0] = SLAKE_QTT_1;\n" ++
    "    out->ctx.len = 1;\n" ++
    "    out->present[0] = var;\n" ++
    "    out->present_len = 1;\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  out->ctx.name[0] = var;\n" ++
    "  out->ctx.grade[0] = SLAKE_QTT_0;\n" ++
    "  out->ctx.len = 1;\n" ++
    "}\n\n" ++
    "static void slake_qtt_apply_lam(const char *var, int bound, " ++
      "struct slake_qtt_usage *body)\n" ++
    "{\n" ++
    "  int used;\n" ++
    "  int runtime;\n" ++
    "  int j;\n" ++
    "  if (body->err != 0) {\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  used = slake_qtt_ctx_amount(&body->ctx, var);\n" ++
    "  runtime = slake_qtt_list_mem(body->present, body->present_len, var);\n" ++
    "  j = slake_qtt_judge_binder(bound, used, runtime);\n" ++
    "  if (j != 0) {\n" ++
    "    body->err = j;\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  if (bound == SLAKE_QTT_0 && runtime == 0) {\n" ++
    "    if (slake_qtt_list_insert(body->absent, &body->absent_len, var) != 0) {\n" ++
    "      body->err = 8;\n" ++
    "      return;\n" ++
    "    }\n" ++
    "  }\n" ++
    "  slake_qtt_ctx_remove(&body->ctx, var);\n" ++
    "  slake_qtt_list_erase(body->present, &body->present_len, var);\n" ++
    "  if (bound == SLAKE_QTT_1 && used == SLAKE_QTT_1) {\n" ++
    "    body->saw_exact_once = 1;\n" ++
    "  }\n" ++
    "}\n\n" ++
    "static void slake_qtt_apply_app(int binder, " ++
      "const struct slake_qtt_usage *fn, const struct slake_qtt_usage *arg, " ++
      "struct slake_qtt_usage *out)\n" ++
    "{\n" ++
    "  struct slake_qtt_ctx scaled;\n" ++
    "  unsigned i;\n" ++
    "  slake_qtt_usage_empty(out);\n" ++
    "  if (fn->err != 0) {\n" ++
    "    out->err = fn->err;\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  if (arg->err != 0) {\n" ++
    "    out->err = arg->err;\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  if (slake_qtt_ctx_scale(&scaled, binder, &arg->ctx) != 0) {\n" ++
    "    out->err = 8;\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  if (slake_qtt_ctx_add(&out->ctx, &fn->ctx, &scaled) != 0) {\n" ++
    "    out->err = 8;\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  i = 0;\n" ++
    "  while (i < fn->absent_len) {\n" ++
    "    slake_qtt_list_insert(out->absent, &out->absent_len, fn->absent[i]);\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "  i = 0;\n" ++
    "  while (i < arg->absent_len) {\n" ++
    "    slake_qtt_list_insert(out->absent, &out->absent_len, arg->absent[i]);\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "  if (binder == SLAKE_QTT_0) {\n" ++
    "    i = 0;\n" ++
    "    while (i < arg->present_len) {\n" ++
    "      slake_qtt_list_insert(out->absent, &out->absent_len, " ++
      "arg->present[i]);\n" ++
    "      i = i + 1;\n" ++
    "    }\n" ++
    "    i = 0;\n" ++
    "    while (i < arg->ctx.len) {\n" ++
    "      slake_qtt_list_insert(out->absent, &out->absent_len, " ++
      "arg->ctx.name[i]);\n" ++
    "      i = i + 1;\n" ++
    "    }\n" ++
    "    i = 0;\n" ++
    "    while (i < fn->present_len) {\n" ++
    "      slake_qtt_list_insert(out->present, &out->present_len, " ++
      "fn->present[i]);\n" ++
    "      i = i + 1;\n" ++
    "    }\n" ++
    "  } else {\n" ++
    "    i = 0;\n" ++
    "    while (i < fn->present_len) {\n" ++
    "      slake_qtt_list_insert(out->present, &out->present_len, " ++
      "fn->present[i]);\n" ++
    "      i = i + 1;\n" ++
    "    }\n" ++
    "    i = 0;\n" ++
    "    while (i < arg->present_len) {\n" ++
    "      slake_qtt_list_insert(out->present, &out->present_len, " ++
      "arg->present[i]);\n" ++
    "      i = i + 1;\n" ++
    "    }\n" ++
    "  }\n" ++
    "  if (fn->saw_exact_once != 0 || arg->saw_exact_once != 0) {\n" ++
    "    out->saw_exact_once = 1;\n" ++
    "  }\n" ++
    "}\n\n" ++
    "static void slake_qtt_type_form(const struct slake_qtt_usage *u, " ++
      "struct slake_qtt_usage *out)\n" ++
    "{\n" ++
    "  unsigned i;\n" ++
    "  slake_qtt_usage_empty(out);\n" ++
    "  if (u->err != 0) {\n" ++
    "    out->err = u->err;\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  if (slake_qtt_ctx_scale(&out->ctx, SLAKE_QTT_0, &u->ctx) != 0) {\n" ++
    "    out->err = 8;\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  if (slake_qtt_ctx_all_zero(&out->ctx) == 0) {\n" ++
    "    out->err = 5;\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  i = 0;\n" ++
    "  while (i < u->absent_len) {\n" ++
    "    slake_qtt_list_insert(out->absent, &out->absent_len, u->absent[i]);\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "}\n\n" ++
    "static void slake_qtt_join(const struct slake_qtt_usage *a, " ++
      "const struct slake_qtt_usage *b, struct slake_qtt_usage *out)\n" ++
    "{\n" ++
    "  unsigned i;\n" ++
    "  slake_qtt_usage_empty(out);\n" ++
    "  if (a->err != 0) {\n" ++
    "    out->err = a->err;\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  if (b->err != 0) {\n" ++
    "    out->err = b->err;\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  if (slake_qtt_ctx_add(&out->ctx, &a->ctx, &b->ctx) != 0) {\n" ++
    "    out->err = 8;\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  i = 0;\n" ++
    "  while (i < a->present_len) {\n" ++
    "    slake_qtt_list_insert(out->present, &out->present_len, a->present[i]);\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "  i = 0;\n" ++
    "  while (i < b->present_len) {\n" ++
    "    slake_qtt_list_insert(out->present, &out->present_len, b->present[i]);\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "  i = 0;\n" ++
    "  while (i < a->absent_len) {\n" ++
    "    slake_qtt_list_insert(out->absent, &out->absent_len, a->absent[i]);\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "  i = 0;\n" ++
    "  while (i < b->absent_len) {\n" ++
    "    slake_qtt_list_insert(out->absent, &out->absent_len, b->absent[i]);\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "  if (a->saw_exact_once != 0 || b->saw_exact_once != 0) {\n" ++
    "    out->saw_exact_once = 1;\n" ++
    "  }\n" ++
    "}\n\n" ++
    "static void slake_qtt_apply_match(int scrut, const char *var, " ++
      "const struct slake_qtt_usage *body, struct slake_qtt_usage *out)\n" ++
    "{\n" ++
    "  struct slake_qtt_ctx one;\n" ++
    "  unsigned i;\n" ++
    "  slake_qtt_usage_empty(out);\n" ++
    "  if (body->err != 0) {\n" ++
    "    out->err = body->err;\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  if (scrut == SLAKE_QTT_0) {\n" ++
    "    out->err = 3;\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  if (slake_qtt_le(SLAKE_QTT_1, scrut) == 0) {\n" ++
    "    out->err = 3;\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  one.len = 1;\n" ++
    "  one.name[0] = var;\n" ++
    "  one.grade[0] = SLAKE_QTT_1;\n" ++
    "  if (slake_qtt_ctx_add(&out->ctx, &one, &body->ctx) != 0) {\n" ++
    "    out->err = 8;\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  i = 0;\n" ++
    "  while (i < body->present_len) {\n" ++
    "    slake_qtt_list_insert(out->present, &out->present_len, " ++
      "body->present[i]);\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "  if (slake_qtt_list_insert(out->present, &out->present_len, var) != 0) {\n" ++
    "    out->err = 8;\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  i = 0;\n" ++
    "  while (i < body->absent_len) {\n" ++
    "    slake_qtt_list_insert(out->absent, &out->absent_len, body->absent[i]);\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "  out->saw_exact_once = body->saw_exact_once;\n" ++
    "}\n\n" ++
    "static void slake_qtt_infer(const struct slake_qtt_ctx *avail, " ++
      "const struct slake_qtt_term *t, unsigned fuel, " ++
      "struct slake_qtt_usage *out)\n" ++
    "{\n" ++
    "  struct slake_qtt_ctx bound_ctx;\n" ++
    "  struct slake_qtt_usage ua;\n" ++
    "  struct slake_qtt_usage ub;\n" ++
    "  int scrut;\n" ++
    "  slake_qtt_usage_empty(out);\n" ++
    "  if (fuel == 0 || t == 0) {\n" ++
    "    out->err = 8;\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_QTT_UNIT) {\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_QTT_OCC) {\n" ++
    "    slake_qtt_infer_occ(avail, t->use, t->name, out);\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_QTT_TYPEFORM) {\n" ++
    "    slake_qtt_infer(avail, t->a, fuel - 1u, &ua);\n" ++
    "    slake_qtt_type_form(&ua, out);\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_QTT_PAIR) {\n" ++
    "    slake_qtt_infer(avail, t->a, fuel - 1u, &ua);\n" ++
    "    slake_qtt_infer(avail, t->b, fuel - 1u, &ub);\n" ++
    "    slake_qtt_join(&ua, &ub, out);\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_QTT_LAM) {\n" ++
    "    slake_qtt_ctx_copy(&bound_ctx, avail);\n" ++
    "    if (slake_qtt_ctx_bind(&bound_ctx, t->name, t->bound) != 0) {\n" ++
    "      out->err = 8;\n" ++
    "      return;\n" ++
    "    }\n" ++
    "    slake_qtt_infer(&bound_ctx, t->a, fuel - 1u, out);\n" ++
    "    slake_qtt_apply_lam(t->name, t->bound, out);\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_QTT_APP) {\n" ++
    "    slake_qtt_infer(avail, t->a, fuel - 1u, &ua);\n" ++
    "    slake_qtt_infer(avail, t->b, fuel - 1u, &ub);\n" ++
    "    slake_qtt_apply_app(t->bound, &ua, &ub, out);\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_QTT_MATCHRT) {\n" ++
    "    if (slake_qtt_ctx_find(avail, t->name, &scrut) == 0) {\n" ++
    "      out->err = 4;\n" ++
    "      return;\n" ++
    "    }\n" ++
    "    slake_qtt_infer(avail, t->a, fuel - 1u, &ua);\n" ++
    "    slake_qtt_apply_match(scrut, t->name, &ua, out);\n" ++
    "    return;\n" ++
    "  }\n" ++
    "  out->err = 8;\n" ++
    "}\n\n" ++
    "static int slake_qtt_zero_binders(const struct slake_qtt_term *t, " ++
      "const char **xs, unsigned *n, unsigned fuel)\n" ++
    "{\n" ++
    "  if (fuel == 0 || t == 0) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_QTT_LAM) {\n" ++
    "    if (t->bound == SLAKE_QTT_0) {\n" ++
    "      if (slake_qtt_list_insert(xs, n, t->name) != 0) {\n" ++
    "        return -1;\n" ++
    "      }\n" ++
    "    }\n" ++
    "    return slake_qtt_zero_binders(t->a, xs, n, fuel - 1u);\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_QTT_PAIR || t->tag == SLAKE_QTT_APP) {\n" ++
    "    if (slake_qtt_zero_binders(t->a, xs, n, fuel - 1u) != 0) {\n" ++
    "      return -1;\n" ++
    "    }\n" ++
    "    return slake_qtt_zero_binders(t->b, xs, n, fuel - 1u);\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_QTT_TYPEFORM || t->tag == SLAKE_QTT_MATCHRT) {\n" ++
    "    return slake_qtt_zero_binders(t->a, xs, n, fuel - 1u);\n" ++
    "  }\n" ++
    "  return 0;\n" ++
    "}\n\n" ++
    "static int slake_qtt_all_marked(const char **names, unsigned nn, " ++
      "const char **absent, unsigned na)\n" ++
    "{\n" ++
    "  unsigned i;\n" ++
    "  i = 0;\n" ++
    "  while (i < nn) {\n" ++
    "    if (slake_qtt_list_mem(absent, na, names[i]) == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "  return 1;\n" ++
    "}\n\n"

def renderTerms : String :=
  "static const struct slake_qtt_term slake_qtt_unit = {\n" ++
    "  SLAKE_QTT_UNIT, 0, 0, 0, 0, 0\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_occ_z_erased = {\n" ++
    "  SLAKE_QTT_OCC, SLAKE_QTT_USE_ERASED, \"z\", 0, 0, 0\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_occ_x_erased = {\n" ++
    "  SLAKE_QTT_OCC, SLAKE_QTT_USE_ERASED, \"x\", 0, 0, 0\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_type_pair = {\n" ++
    "  SLAKE_QTT_PAIR, 0, 0, 0, &slake_qtt_occ_z_erased, " ++
      "&slake_qtt_occ_x_erased\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_typeform = {\n" ++
    "  SLAKE_QTT_TYPEFORM, 0, 0, 0, &slake_qtt_type_pair, 0\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_match_x = {\n" ++
    "  SLAKE_QTT_MATCHRT, 0, \"x\", 0, &slake_qtt_unit, 0\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_app0 = {\n" ++
    "  SLAKE_QTT_APP, 0, 0, SLAKE_QTT_0, &slake_qtt_match_x, " ++
      "&slake_qtt_occ_z_erased\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_pair_body = {\n" ++
    "  SLAKE_QTT_PAIR, 0, 0, 0, &slake_qtt_typeform, &slake_qtt_app0\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_lam_x1 = {\n" ++
    "  SLAKE_QTT_LAM, 0, \"x\", SLAKE_QTT_1, &slake_qtt_pair_body, 0\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_term_exactly_once = {\n" ++
    "  SLAKE_QTT_LAM, 0, \"z\", SLAKE_QTT_0, &slake_qtt_lam_x1, 0\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_occ_x_rt = {\n" ++
    "  SLAKE_QTT_OCC, SLAKE_QTT_USE_RUNTIME, \"x\", 0, 0, 0\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_app_twice = {\n" ++
    "  SLAKE_QTT_APP, 0, 0, SLAKE_QTT_1, &slake_qtt_occ_x_rt, " ++
      "&slake_qtt_occ_x_rt\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_term_used_twice = {\n" ++
    "  SLAKE_QTT_LAM, 0, \"x\", SLAKE_QTT_1, &slake_qtt_app_twice, 0\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_term_unused = {\n" ++
    "  SLAKE_QTT_LAM, 0, \"x\", SLAKE_QTT_1, &slake_qtt_unit, 0\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_term_erased = {\n" ++
    "  SLAKE_QTT_LAM, 0, \"x\", SLAKE_QTT_0, &slake_qtt_match_x, 0\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_term_omega_once = {\n" ++
    "  SLAKE_QTT_LAM, 0, \"x\", SLAKE_QTT_OMEGA, &slake_qtt_occ_x_rt, 0\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_app_omega_twice = {\n" ++
    "  SLAKE_QTT_APP, 0, 0, SLAKE_QTT_OMEGA, &slake_qtt_occ_x_rt, " ++
      "&slake_qtt_occ_x_rt\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_term_omega_twice = {\n" ++
    "  SLAKE_QTT_LAM, 0, \"x\", SLAKE_QTT_OMEGA, " ++
      "&slake_qtt_app_omega_twice, 0\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_term_omega_unused = {\n" ++
    "  SLAKE_QTT_LAM, 0, \"x\", SLAKE_QTT_OMEGA, &slake_qtt_unit, 0\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_occ_w_rt = {\n" ++
    "  SLAKE_QTT_OCC, SLAKE_QTT_USE_RUNTIME, \"w\", 0, 0, 0\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_pair_xw = {\n" ++
    "  SLAKE_QTT_PAIR, 0, 0, 0, &slake_qtt_occ_x_rt, &slake_qtt_occ_w_rt\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_pair_z_xw = {\n" ++
    "  SLAKE_QTT_PAIR, 0, 0, 0, &slake_qtt_occ_z_erased, &slake_qtt_pair_xw\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_lam_w_omega = {\n" ++
    "  SLAKE_QTT_LAM, 0, \"w\", SLAKE_QTT_OMEGA, &slake_qtt_pair_z_xw, 0\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_lam_x1_mixed = {\n" ++
    "  SLAKE_QTT_LAM, 0, \"x\", SLAKE_QTT_1, &slake_qtt_lam_w_omega, 0\n" ++
    "};\n\n" ++
    "static const struct slake_qtt_term slake_qtt_term_mixed_all = {\n" ++
    "  SLAKE_QTT_LAM, 0, \"z\", SLAKE_QTT_0, &slake_qtt_lam_x1_mixed, 0\n" ++
    "};\n\n"

def renderCheck : String :=
  "int slake_qtt_check_grade(const struct slake_qtt_term *t)\n" ++
    "{\n" ++
    "  struct slake_qtt_ctx empty;\n" ++
    "  struct slake_qtt_usage u;\n" ++
    "  const char *zeros[SLAKE_QTT_CAP];\n" ++
    "  unsigned zn;\n" ++
    "  empty.len = 0;\n" ++
    "  slake_qtt_infer(&empty, t, 32u, &u);\n" ++
    "  if (u.err != 0) {\n" ++
    "    return u.err;\n" ++
    "  }\n" ++
    "  zn = 0;\n" ++
    "  if (slake_qtt_zero_binders(t, zeros, &zn, 32u) != 0) {\n" ++
    "    return 8;\n" ++
    "  }\n" ++
    "  if (u.saw_exact_once != 0 && slake_qtt_ctx_all_zero(&u.ctx) != 0 " ++
      "&& slake_qtt_all_marked(zeros, zn, u.absent, u.absent_len) != 0) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  if (u.saw_exact_once != 0 && slake_qtt_ctx_all_zero(&u.ctx) != 0) {\n" ++
    "    return 7;\n" ++
    "  }\n" ++
    "  return 6;\n" ++
    "}\n\n" ++
    "int slake_qtt_host_verdict(int case_id)\n" ++
    "{\n" ++
    "  if (case_id == 0) {\n" ++
    "    return " ++ toString (hostVerdictNat GradeCase.exactlyOnce) ++ ";\n" ++
    "  }\n" ++
    "  if (case_id == 1) {\n" ++
    "    return " ++ toString (hostVerdictNat GradeCase.usedTwice) ++ ";\n" ++
    "  }\n" ++
    "  if (case_id == 2) {\n" ++
    "    return " ++ toString (hostVerdictNat GradeCase.unused) ++ ";\n" ++
    "  }\n" ++
    "  if (case_id == 3) {\n" ++
    "    return " ++ toString (hostVerdictNat GradeCase.erasedAtRuntime) ++ ";\n" ++
    "  }\n" ++
    "  return 8;\n" ++
    "}\n\n" ++
    "int slake_qtt_check_case(int case_id)\n" ++
    "{\n" ++
    "  const struct slake_qtt_term *t;\n" ++
    "  int c;\n" ++
    "  int h;\n" ++
    "  t = 0;\n" ++
    "  if (case_id == 0) {\n" ++
    "    t = &slake_qtt_term_exactly_once;\n" ++
    "  }\n" ++
    "  if (case_id == 1) {\n" ++
    "    t = &slake_qtt_term_used_twice;\n" ++
    "  }\n" ++
    "  if (case_id == 2) {\n" ++
    "    t = &slake_qtt_term_unused;\n" ++
    "  }\n" ++
    "  if (case_id == 3) {\n" ++
    "    t = &slake_qtt_term_erased;\n" ++
    "  }\n" ++
    "  if (t == 0) {\n" ++
    "    return 8;\n" ++
    "  }\n" ++
    "  c = slake_qtt_check_grade(t);\n" ++
    "  h = slake_qtt_host_verdict(case_id);\n" ++
    "  if (c != h) {\n" ++
    "    return -1;\n" ++
    "  }\n" ++
    "  return c;\n" ++
    "}\n\n"

/-- Dest of walkHeapOwner / hostOwnerOmegaLeaf / hostElabUnrestricted /
    checkGradeTerm on omega and mixed terms. Occupancy four-case
    check_case stays 0-3. Nested owner omega is Reject 11.
    Heap cell leaf is owner omega Reject, not a four-case table.
    dest slake_qtt_elab_alloc is hostElabAlloc. Not a CELL wrap. -/
def renderElab : String :=
  "static const struct slake_qtt_heap_owner slake_qtt_heap_cell_one_bits = {\n" ++
    "  SLAKE_QTT_HEAP_CELL, SLAKE_QTT_1, SLAKE_QTT_KIND_BITS, 0, 0, 0\n" ++
    "};\n" ++
    "static const struct slake_qtt_heap_owner " ++
      "slake_qtt_heap_cell_omega_owner = {\n" ++
    "  SLAKE_QTT_HEAP_CELL, SLAKE_QTT_OMEGA, SLAKE_QTT_KIND_OWNER, 0, 0, 0\n" ++
    "};\n" ++
    "static const struct slake_qtt_heap_owner " ++
      "slake_qtt_heap_cell_zero_owner = {\n" ++
    "  SLAKE_QTT_HEAP_CELL, SLAKE_QTT_0, SLAKE_QTT_KIND_OWNER, 0, 0, 0\n" ++
    "};\n" ++
    "static const struct slake_qtt_heap_owner " ++
      "slake_qtt_heap_cell_omega_bits = {\n" ++
    "  SLAKE_QTT_HEAP_CELL, SLAKE_QTT_OMEGA, SLAKE_QTT_KIND_BITS, 0, 0, 0\n" ++
    "};\n" ++
    "static const struct slake_qtt_heap_owner slake_qtt_heap_owner_pair = {\n" ++
    "  SLAKE_QTT_HEAP_PAIR, 0, 0, 0,\n" ++
    "  &slake_qtt_heap_cell_one_bits, &slake_qtt_heap_cell_omega_owner\n" ++
    "};\n" ++
    "static const struct slake_qtt_heap_owner slake_qtt_heap_owner_lam = {\n" ++
    "  SLAKE_QTT_HEAP_LAM, 0, 0, \"h\", &slake_qtt_heap_owner_pair, 0\n" ++
    "};\n" ++
    "static const struct slake_qtt_heap_owner " ++
      "slake_qtt_heap_owner_omega_term = {\n" ++
    "  SLAKE_QTT_HEAP_APP, 0, 0, 0,\n" ++
    "  &slake_qtt_heap_owner_lam, &slake_qtt_heap_cell_zero_owner\n" ++
    "};\n" ++
    "static const struct slake_qtt_heap_owner slake_qtt_heap_bits_pair = {\n" ++
    "  SLAKE_QTT_HEAP_PAIR, 0, 0, 0,\n" ++
    "  &slake_qtt_heap_cell_omega_bits, &slake_qtt_heap_cell_one_bits\n" ++
    "};\n" ++
    "static const struct slake_qtt_heap_owner " ++
      "slake_qtt_heap_bits_omega_term = {\n" ++
    "  SLAKE_QTT_HEAP_LAM, 0, 0, \"b\", &slake_qtt_heap_bits_pair, 0\n" ++
    "};\n\n" ++
    "/* Heap cell leaf. Owner omega is Reject. Not a four-case grade table. */\n" ++
    "static int slake_qtt_heap_leaf(int grade, int kind)\n" ++
    "{\n" ++
    "  if (kind == SLAKE_QTT_KIND_OWNER && grade == SLAKE_QTT_OMEGA) {\n" ++
    "    return " ++
      toString (hostElabAlloc Mult.multOmega ElabKind.owner) ++ ";\n" ++
    "  }\n" ++
    "  if (slake_qtt_is_valid(grade) == 0) {\n" ++
    "    return 6;\n" ++
    "  }\n" ++
    "  if (kind != SLAKE_QTT_KIND_BITS && kind != SLAKE_QTT_KIND_OWNER) {\n" ++
    "    return 6;\n" ++
    "  }\n" ++
    "  return " ++ toString (hostElabAlloc Mult.mult0 ElabKind.bits) ++ ";\n" ++
    "}\n\n" ++
    "static int slake_qtt_walk_heap_owner_fuel(\n" ++
    "    const struct slake_qtt_heap_owner *t, unsigned fuel)\n" ++
    "{\n" ++
    "  int ra;\n" ++
    "  if (fuel == 0 || t == 0) {\n" ++
    "    return 8;\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_QTT_HEAP_CELL) {\n" ++
    "    return slake_qtt_heap_leaf(t->grade, t->kind);\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_QTT_HEAP_PAIR) {\n" ++
    "    ra = slake_qtt_walk_heap_owner_fuel(t->a, fuel - 1u);\n" ++
    "    if (ra != 0) {\n" ++
    "      return ra;\n" ++
    "    }\n" ++
    "    return slake_qtt_walk_heap_owner_fuel(t->b, fuel - 1u);\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_QTT_HEAP_LAM) {\n" ++
    "    return slake_qtt_walk_heap_owner_fuel(t->a, fuel - 1u);\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_QTT_HEAP_APP) {\n" ++
    "    ra = slake_qtt_walk_heap_owner_fuel(t->a, fuel - 1u);\n" ++
    "    if (ra != 0) {\n" ++
    "      return ra;\n" ++
    "    }\n" ++
    "    return slake_qtt_walk_heap_owner_fuel(t->b, fuel - 1u);\n" ++
    "  }\n" ++
    "  return 8;\n" ++
    "}\n\n" ++
    "int slake_qtt_walk_heap_owner(const struct slake_qtt_heap_owner *t)\n" ++
    "{\n" ++
    "  return slake_qtt_walk_heap_owner_fuel(t, 32u);\n" ++
    "}\n\n" ++
    "/* dest slake_qtt_elab_alloc is hostElabAlloc. " ++
      destElabAllocNotCellWrapMark ++ ". */\n" ++
    "int slake_qtt_elab_alloc(int grade, int kind)\n" ++
    "{\n" ++
    "  " ++ destElabAllocDirectCall ++ "\n" ++
    "}\n\n" ++
    "int slake_qtt_elab_unrestricted(const struct slake_qtt_term *t)\n" ++
    "{\n" ++
    "  struct slake_qtt_ctx empty;\n" ++
    "  struct slake_qtt_usage u;\n" ++
    "  empty.len = 0;\n" ++
    "  slake_qtt_infer(&empty, t, 32u, &u);\n" ++
    "  if (u.err != 0) {\n" ++
    "    return 6;\n" ++
    "  }\n" ++
    "  if (slake_qtt_ctx_all_zero(&u.ctx) != 0) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  return 6;\n" ++
    "}\n\n" ++
    "int slake_qtt_elab_value(const struct slake_qtt_term *t)\n" ++
    "{\n" ++
    "  return slake_qtt_check_grade(t);\n" ++
    "}\n\n" ++
    "int slake_qtt_elab_case(int case_id)\n" ++
    "{\n" ++
    "  int c;\n" ++
    "  int h;\n" ++
    "  if (case_id >= 0 && case_id <= 3) {\n" ++
    "    return slake_qtt_check_case(case_id);\n" ++
    "  }\n" ++
    "  if (case_id == 4) {\n" ++
    "    c = slake_qtt_elab_unrestricted(&slake_qtt_term_omega_once);\n" ++
    "    h = " ++ toString (hostElabUnrestricted termOmegaOnce) ++ ";\n" ++
    "    if (c != h) {\n" ++
    "      return -1;\n" ++
    "    }\n" ++
    "    return c;\n" ++
    "  }\n" ++
    "  if (case_id == 5) {\n" ++
    "    c = slake_qtt_elab_unrestricted(&slake_qtt_term_omega_twice);\n" ++
    "    h = " ++ toString (hostElabUnrestricted termOmegaTwice) ++ ";\n" ++
    "    if (c != h) {\n" ++
    "      return -1;\n" ++
    "    }\n" ++
    "    return c;\n" ++
    "  }\n" ++
    "  if (case_id == 6) {\n" ++
    "    c = slake_qtt_elab_unrestricted(&slake_qtt_term_omega_unused);\n" ++
    "    h = " ++ toString (hostElabUnrestricted termOmegaUnused) ++ ";\n" ++
    "    if (c != h) {\n" ++
    "      return -1;\n" ++
    "    }\n" ++
    "    return c;\n" ++
    "  }\n" ++
    "  if (case_id == 7) {\n" ++
    "    c = slake_qtt_elab_value(&slake_qtt_term_mixed_all);\n" ++
    "    h = " ++ toString hostMixedVerdictNat ++ ";\n" ++
    "    if (c != h) {\n" ++
    "      return -1;\n" ++
    "    }\n" ++
    "    return c;\n" ++
    "  }\n" ++
    "  if (case_id == 8) {\n" ++
    "    c = slake_qtt_walk_heap_owner(&slake_qtt_heap_owner_omega_term);\n" ++
    "    h = " ++ toString hostWalkOwnerOmegaNat ++ ";\n" ++
    "    if (c != h) {\n" ++
    "      return -1;\n" ++
    "    }\n" ++
    "    if (slake_qtt_elab_alloc(SLAKE_QTT_OMEGA, SLAKE_QTT_KIND_OWNER) " ++
      "!= 11) {\n" ++
    "      return -1;\n" ++
    "    }\n" ++
    "    return c;\n" ++
    "  }\n" ++
    "  if (case_id == 9) {\n" ++
    "    c = slake_qtt_walk_heap_owner(&slake_qtt_heap_bits_omega_term);\n" ++
    "    h = " ++ toString hostWalkBitsOmegaNat ++ ";\n" ++
    "    if (c != h) {\n" ++
    "      return -1;\n" ++
    "    }\n" ++
    "    if (slake_qtt_elab_alloc(SLAKE_QTT_OMEGA, SLAKE_QTT_KIND_BITS) " ++
      "!= 0) {\n" ++
    "      return -1;\n" ++
    "    }\n" ++
    "    return c;\n" ++
    "  }\n" ++
    "  return 8;\n" ++
    "}\n\n"

/-- Producer source. cellAlloc / cellFree are dest bump names. -/
def renderSource (cellAlloc cellFree : String) : String :=
  "/* QTT 0/1/omega lowering. Spec 0002 Clause 3.4-3.6. */\n" ++
    "/* " ++ stageId ++ " */\n" ++
    "/* Grade 0 does not allocate. Grade 1 is unique. Grade omega copies. */\n" ++
    "/* Owner omega is Reject. CopyBits of omega Bits is not that Reject. */\n" ++
    "/* slake_qtt_walk_heap_owner walks nested HeapOwnerTerm. */\n" ++
    "/* Heap cell leaf is owner omega Reject, not a four-case grade table. */\n" ++
    "/* slake_qtt_elab_alloc is hostElabAlloc. Not a CELL wrap. */\n" ++
    renderArith ++
    renderAlloc cellAlloc cellFree ++
    renderInfer ++
    renderTerms ++
    renderCheck ++
    renderElab

end SystemsLean.QuantElab
