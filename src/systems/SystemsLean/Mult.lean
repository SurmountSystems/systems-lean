/-
  SYSTEMS_LEAN_HOST partial -- Mult grades on Systems Lean host.
  Side: classic Lean elaborator under src/systems/ (not freestanding C).
  Pair map (read-only): Mult.slake, mult.md, emit slake_mult_is_valid.
  Side maps (read-only): src/idris2/multiplicity-map.md, src/lean4/multiplicity-map.md.

  Spec (readable, separate from any future proof):
  - Mult is the freestanding product grade set only: MULT-0, MULT-1, MULT-OMEGA.
  - isValid matches all three constructors and returns true (typed Mult is closed;
    unknown grades cannot inhabit Mult -- not a runtime reject path).
  - FAIL-CLOSED-UNKNOWN-GRADE attaches to ofNat? / isValidTag only: unknown raw
    tags decode to none / false (no coerce to omega or zero).
  - No multiplicity zoo.
  - checkQuantitativeGrade is the QTT use judgment on this grade set.
    0 and 1 are incomparable (1 is exactly once, not at most once).
    Both are at most omega. There is no weakening of 1 to 0.
    Subject usage is 0 or 1, never omega. Not a freestanding emit.

  Theorems (MULT-THEOREM / HOST-MULT-THEOREM -- partial Mult proofs only):
  - Live in SystemsLean.MultTheorems (same namespace; long-file split).
  - ofNat? known tags 0/1/2 succeed (ofNat?_zero / ofNat?_one / ofNat?_two).
  - ofNat?_fail_closed / isValidTag_fail_closed: n > 2 rejects (FAIL-CLOSED).
  - isValid_true: every typed Mult is valid (closed inductive).
  - isValidTag_eq_ofNat?_isSome: isValidTag is ofNat? isSome.
  - name_mult0 / name_mult1 / name_multOmega: greppable grade string honesty.
  - ofNat?_some_implies_isValidTag: successful decode implies isValidTag true.
  - ofNat?_name_zero / ofNat?_name_one / ofNat?_name_two / ofNat?_name_fail_closed:
    ofNat? composed with name (Option.map) for known tags + unknown reject.
  These Mult theorems do NOT set SpecProof.proofCompleteClaimed true.
  Partial theorems on Mult != host proof complete != residual free.

  Intentional non-claims:
  - Not freestanding residual free. Not product C residual free.
  - Not PROVABLY. Not freestanding emit residual free.
  - Not proof complete (SpecProof.proofCompleteClaimed stays false).
  - Classic Lean elaborator still has managed runtime residual (host != product wire).

  Greppable: SYSTEMS_LEAN_HOST, MULT-0, MULT-1, MULT-OMEGA, FAIL-CLOSED-UNKNOWN-GRADE,
  MULT-THEOREM, HOST-MULT-THEOREM, ofNat?_fail_closed, isValidTag_fail_closed,
  ofNat?_zero, ofNat?_one, ofNat?_two, isValid_true, isValidTag_eq_ofNat?_isSome,
  name_mult0, name_mult1, name_multOmega, ofNat?_some_implies_isValidTag,
  ofNat?_name_zero, ofNat?_name_one, ofNat?_name_two, ofNat?_name_fail_closed,
  MultTheorems, checkQuantitativeGrade, addGrade, mulGrade, appUsage, matchUsage
  UNIT_SURFACE host surface. Module: SystemsLean.Mult
  Long-file split: MULT-THEOREM + HOST-MULT-THEOREM in
  SystemsLean.MultTheorems (same namespace). Core Mult dialect stays here.
  Red/green: just systems-host (nix/systems-host-presence/; flake checks.systems-host-presence); lake build when toolchain installed.
  Module must stay ASCII.
-/

namespace SystemsLean.Mult

/-- Quantitative Type Theory (QTT) grades for freestanding Slake.
    MULT-0 erased; MULT-1 use-once / linear; MULT-OMEGA unrestricted. -/
inductive Mult where
  | mult0
  | mult1
  | multOmega
  deriving DecidableEq, Repr

/-- Human-facing grade ids (greppable contract surface). -/
def name : Mult -> String
  | Mult.mult0 => "MULT-0"
  | Mult.mult1 => "MULT-1"
  | Mult.multOmega => "MULT-OMEGA"

/-- isValid m -- true for each Mult constructor (closed inductive).
    Explicit match so a future grade must update this table.
    Unknown grades cannot inhabit Mult; raw-tag reject is isValidTag only. -/
def isValid : Mult -> Bool
  | Mult.mult0 => true
  | Mult.mult1 => true
  | Mult.multOmega => true

/-- Raw tag decode aligned with freestanding C enum slake_mult
    (0 = MULT-0, 1 = MULT-1, 2 = MULT-OMEGA).
    FAIL-CLOSED-UNKNOWN-GRADE: unknown tags return none. -/
def ofNat? : Nat -> Option Mult
  | 0 => some Mult.mult0
  | 1 => some Mult.mult1
  | 2 => some Mult.multOmega
  | _ => none

/-- FAIL-CLOSED-UNKNOWN-GRADE on raw tags: true only for known 0/1/2. -/
def isValidTag (n : Nat) : Bool := (ofNat? n).isSome

/-- Map name for emit honesty notes (multIsValid / slake_mult_is_valid). -/
def multIsValid (m : Mult) : Bool := isValid m

/- Theorems live in SystemsLean.MultTheorems
   (same namespace SystemsLean.Mult; long-file split). Parent keeps
   Mult dialect only -- do not import MultTheorems here (import cycle).
   LinearUseFail is a separate grade-1 consume judgment. It is not this checker. -/

/-! QTT use judgment on {mult0, mult1, multOmega}.
    Addition, scalar multiplication, application, and match are real.
    The four cases are terms. One checker produces the verdict. -/

/-- Grade addition. mult1 + mult1 = multOmega: the carrier has no 2. -/
def addGrade : Mult -> Mult -> Mult
  | Mult.mult0, Mult.mult0 => Mult.mult0
  | Mult.mult0, Mult.mult1 => Mult.mult1
  | Mult.mult0, Mult.multOmega => Mult.multOmega
  | Mult.mult1, Mult.mult0 => Mult.mult1
  | Mult.mult1, Mult.mult1 => Mult.multOmega
  | Mult.mult1, Mult.multOmega => Mult.multOmega
  | Mult.multOmega, Mult.mult0 => Mult.multOmega
  | Mult.multOmega, Mult.mult1 => Mult.multOmega
  | Mult.multOmega, Mult.multOmega => Mult.multOmega

/-- Grade multiplication. mult0 annihilates. mult1 is identity. -/
def mulGrade : Mult -> Mult -> Mult
  | Mult.mult0, _ => Mult.mult0
  | Mult.mult1, g => g
  | Mult.multOmega, Mult.mult0 => Mult.mult0
  | Mult.multOmega, Mult.mult1 => Mult.multOmega
  | Mult.multOmega, Mult.multOmega => Mult.multOmega

/-- At most. mult0 and mult1 are incomparable. Both are at most multOmega.
    leGrade mult1 mult0 is false: there is no weakening of 1 to 0. -/
def leGrade : Mult -> Mult -> Bool
  | Mult.mult0, Mult.mult0 => true
  | Mult.mult0, Mult.mult1 => false
  | Mult.mult0, Mult.multOmega => true
  | Mult.mult1, Mult.mult0 => false
  | Mult.mult1, Mult.mult1 => true
  | Mult.mult1, Mult.multOmega => true
  | Mult.multOmega, Mult.mult0 => false
  | Mult.multOmega, Mult.mult1 => false
  | Mult.multOmega, Mult.multOmega => true

abbrev Ctx := List (Prod String Mult)

/-- Subject usage is only mult0 or mult1. There is no omega subject. -/
inductive SubjectUse where
  | erased : SubjectUse
  | runtime : SubjectUse
  deriving DecidableEq, Repr

def subjectGrade : SubjectUse -> Mult
  | SubjectUse.erased => Mult.mult0
  | SubjectUse.runtime => Mult.mult1

/-- Refuse an omega subject. subjectGrade never returns multOmega. -/
def runtimeUseGrade : Except String Mult :=
  match subjectGrade SubjectUse.runtime with
  | Mult.multOmega => .error "subject usage is only 0 or 1"
  | g => .ok g

inductive GradeTerm where
  | unit : GradeTerm
  | occ : SubjectUse -> String -> GradeTerm
  | typeForm : GradeTerm -> GradeTerm
  | pair : GradeTerm -> GradeTerm -> GradeTerm
  | lam : String -> Mult -> GradeTerm -> GradeTerm
  | app : GradeTerm -> Mult -> GradeTerm -> GradeTerm
  | matchRt : String -> GradeTerm -> GradeTerm
  deriving DecidableEq, Repr

structure GradeUsage where
  ctx : Ctx
  present : List String
  runtimeAbsent : List String
  sawExactOnce : Bool

def usageEmpty : GradeUsage :=
  { ctx := []
    present := []
    runtimeAbsent := []
    sawExactOnce := false }

def listMem (xs : List String) (n : String) : Bool :=
  match xs with
  | [] => false
  | h :: t => h == n || listMem t n

def listInsert (xs : List String) (n : String) : List String :=
  if listMem xs n then xs else n :: xs

def listUnion (a b : List String) : List String :=
  b.foldl (fun acc n => listInsert acc n) a

def listErase (xs : List String) (n : String) : List String :=
  xs.filter (fun x => not (x == n))

def ctxFind (ctx : Ctx) (n : String) : Option Mult :=
  match ctx with
  | [] => none
  | h :: t => if h.fst == n then some h.snd else ctxFind t n

def ctxAmount (ctx : Ctx) (n : String) : Mult :=
  match ctxFind ctx n with
  | none => Mult.mult0
  | some g => g

def ctxNames (ctx : Ctx) : List String :=
  ctx.map (fun p => p.fst)

def dedupStrings (xs : List String) : List String :=
  xs.foldl (fun acc n => listInsert acc n) []

/-- Pointwise addition of usage contexts. -/
def ctxAdd (a b : Ctx) : Ctx :=
  (dedupStrings (ctxNames a ++ ctxNames b)).map (fun n =>
    (n, addGrade (ctxAmount a n) (ctxAmount b n)))

/-- Scalar multiplication of a context by a binder grade. -/
def ctxScale (k : Mult) (ctx : Ctx) : Ctx :=
  ctx.map (fun p => (p.fst, mulGrade k p.snd))

/-- Application: function context plus binder grade times argument context. -/
def appUsage (funCtx : Ctx) (binder : Mult) (argCtx : Ctx) : Ctx :=
  ctxAdd funCtx (ctxScale binder argCtx)

def ctxBind (avail : Ctx) (n : String) (g : Mult) : Ctx :=
  (n, g) :: avail

def ctxRemove (ctx : Ctx) (n : String) : Ctx :=
  ctx.filter (fun p => not (p.fst == n))

def ctxAllZero (ctx : Ctx) : Bool :=
  ctx.all (fun p => p.snd == Mult.mult0)

/-- Runtime match consumes one subject use, or refuses an erased scrutinee. -/
def matchUsage (scrut : Mult) (var : String) (body : Ctx) : Except String Ctx :=
  if scrut == Mult.mult0 then
    .error "erased value demanded at runtime"
  else
    match runtimeUseGrade with
    | .error e => .error e
    | .ok one =>
      if leGrade one scrut then
        .ok (ctxAdd [(var, one)] body)
      else
        .error "erased value demanded at runtime"

/-- Type formation is the inner usage scaled by mult0, which must be all zeros. -/
def typeFormation (u : GradeUsage) : Except String GradeUsage :=
  let zeroed := ctxScale Mult.mult0 u.ctx
  if ctxAllZero zeroed then
    .ok { usageEmpty with ctx := zeroed, runtimeAbsent := u.runtimeAbsent }
  else
    .error "type formation not in an all-zero context"

def joinUsage (a b : GradeUsage) : GradeUsage :=
  { ctx := ctxAdd a.ctx b.ctx
    present := listUnion a.present b.present
    runtimeAbsent := listUnion a.runtimeAbsent b.runtimeAbsent
    sawExactOnce := a.sawExactOnce || b.sawExactOnce }

/-- Compare a binder grade with the summed use. Phrases come from this arithmetic. -/
def judgeBinder (bound used : Mult) (runtime : Bool) : Except String Unit :=
  if runtime && bound == Mult.mult0 then
    .error "erased value demanded at runtime"
  else if bound == Mult.mult1 && used == Mult.multOmega then
    .error "linear value used twice"
  else if bound == Mult.mult1 && used == Mult.mult0 then
    if leGrade Mult.mult1 Mult.mult0 then
      .error "weakened linear value"
    else
      .error "linear value not used"
  else if bound == Mult.mult1 && used == Mult.mult1 then
    .ok ()
  else if bound == Mult.mult0 && used == Mult.mult0 && not runtime then
    .ok ()
  else if bound == Mult.multOmega && leGrade used Mult.multOmega then
    .ok ()
  else if bound == Mult.mult0 then
    .error "erased value demanded at runtime"
  else
    .error "linear value not used"

def inferOcc (avail : Ctx) (use : SubjectUse) (var : String) : Except String GradeUsage :=
  match ctxFind avail var with
  | none => .error "unbound variable"
  | some bound =>
    if use == SubjectUse.runtime then
      match runtimeUseGrade with
      | .error e => .error e
      | .ok g =>
        if bound == Mult.mult0 then
          .error "erased value demanded at runtime"
        else
          .ok { usageEmpty with ctx := [(var, g)], present := [var] }
    else
      -- Grade 0 mention: available to type checking, including a linear binder.
      .ok { usageEmpty with ctx := [(var, subjectGrade use)] }

def applyMatch (scrut : Mult) (var : String) (body : GradeUsage) : Except String GradeUsage :=
  match matchUsage scrut var body.ctx with
  | .error e => .error e
  | .ok ctx =>
    .ok
      { ctx := ctx
        present := listInsert body.present var
        runtimeAbsent := body.runtimeAbsent
        sawExactOnce := body.sawExactOnce }

def applyLam (var : String) (bound : Mult) (body : GradeUsage) : Except String GradeUsage :=
  let used := ctxAmount body.ctx var
  let runtime := listMem body.present var
  match judgeBinder bound used runtime with
  | .error e => .error e
  | .ok _ =>
    let absent :=
      if bound == Mult.mult0 && not runtime then
        listInsert body.runtimeAbsent var
      else
        body.runtimeAbsent
    .ok
      { ctx := ctxRemove body.ctx var
        present := listErase body.present var
        runtimeAbsent := absent
        sawExactOnce := body.sawExactOnce || (bound == Mult.mult1 && used == Mult.mult1) }

/-- A mult0 binder grade erases the argument from the compiled program after it is checked. -/
def applyApp (binder : Mult) (fnU argU : GradeUsage) : GradeUsage :=
  let absent :=
    if binder == Mult.mult0 then
      listUnion fnU.runtimeAbsent
        (listUnion argU.runtimeAbsent (listUnion argU.present (ctxNames argU.ctx)))
    else
      listUnion fnU.runtimeAbsent argU.runtimeAbsent
  let present :=
    if binder == Mult.mult0 then fnU.present else listUnion fnU.present argU.present
  { ctx := appUsage fnU.ctx binder argU.ctx
    present := present
    runtimeAbsent := absent
    sawExactOnce := fnU.sawExactOnce || argU.sawExactOnce }

def inferGrade (avail : Ctx) : GradeTerm -> Except String GradeUsage
  | GradeTerm.unit => .ok usageEmpty
  | GradeTerm.occ use var => inferOcc avail use var
  | GradeTerm.typeForm body =>
    match inferGrade avail body with
    | .error e => .error e
    | .ok u => typeFormation u
  | GradeTerm.pair a b =>
    match inferGrade avail a with
    | .error e => .error e
    | .ok ua =>
      match inferGrade avail b with
      | .error e => .error e
      | .ok ub => .ok (joinUsage ua ub)
  | GradeTerm.lam var bound body =>
    match inferGrade (ctxBind avail var bound) body with
    | .error e => .error e
    | .ok u => applyLam var bound u
  | GradeTerm.app f binder arg =>
    match inferGrade avail f with
    | .error e => .error e
    | .ok uf =>
      match inferGrade avail arg with
      | .error e => .error e
      | .ok ua => .ok (applyApp binder uf ua)
  | GradeTerm.matchRt var body =>
    match ctxFind avail var with
    | none => .error "unbound variable"
    | some scrut =>
      match inferGrade avail body with
      | .error e => .error e
      | .ok ub => applyMatch scrut var ub

def zeroBinderNames : GradeTerm -> List String
  | GradeTerm.lam var g body =>
    let rest := zeroBinderNames body
    if g == Mult.mult0 then var :: rest else rest
  | GradeTerm.pair a b => zeroBinderNames a ++ zeroBinderNames b
  | GradeTerm.app f _ a => zeroBinderNames f ++ zeroBinderNames a
  | GradeTerm.typeForm t => zeroBinderNames t
  | GradeTerm.matchRt _ t => zeroBinderNames t
  | GradeTerm.unit => []
  | GradeTerm.occ _ _ => []

def allMarked (names : List String) (absent : List String) : Bool :=
  names.all (fun n => listMem absent n)

/-- One checker. Success text is not chosen by the case name. -/
def checkGradeTerm (t : GradeTerm) : String :=
  match inferGrade [] t with
  | .error e => e
  | .ok u =>
    if u.sawExactOnce && ctxAllZero u.ctx && allMarked (zeroBinderNames t) u.runtimeAbsent then
      "accepted exactly-once"
    else if u.sawExactOnce && ctxAllZero u.ctx then
      "zero-annotated argument was not marked absent"
    else
      "grade judgment did not accept"

/-- The four representative cases. Constructors name terms, not verdict strings. -/
inductive GradeCase where
  | exactlyOnce : GradeCase
  | usedTwice : GradeCase
  | unused : GradeCase
  | erasedAtRuntime : GradeCase
  deriving DecidableEq, Repr

/-- Exactly once, and a type mentions the linear variable without consuming it.
    The mult0 binder stays available to the type and is marked runtime-absent. -/
def termExactlyOnce : GradeTerm :=
  GradeTerm.lam "z" Mult.mult0
    (GradeTerm.lam "x" Mult.mult1
      (GradeTerm.pair
        (GradeTerm.typeForm
          (GradeTerm.pair
            (GradeTerm.occ SubjectUse.erased "z")
            (GradeTerm.occ SubjectUse.erased "x")))
        (GradeTerm.app
          (GradeTerm.matchRt "x" GradeTerm.unit)
          Mult.mult0
          (GradeTerm.occ SubjectUse.erased "z"))))

/-- Two runtime uses. addGrade mult1 mult1 = multOmega under a mult1 binder. -/
def termUsedTwice : GradeTerm :=
  GradeTerm.lam "x" Mult.mult1
    (GradeTerm.app
      (GradeTerm.occ SubjectUse.runtime "x")
      Mult.mult1
      (GradeTerm.occ SubjectUse.runtime "x"))

/-- Linear binder with an empty body. Used grade stays mult0. -/
def termUnused : GradeTerm :=
  GradeTerm.lam "x" Mult.mult1 GradeTerm.unit

/-- Runtime match on a mult0 scrutinee. -/
def termErasedAtRuntime : GradeTerm :=
  GradeTerm.lam "x" Mult.mult0 (GradeTerm.matchRt "x" GradeTerm.unit)

def gradeCaseTerm : GradeCase -> GradeTerm
  | GradeCase.exactlyOnce => termExactlyOnce
  | GradeCase.usedTwice => termUsedTwice
  | GradeCase.unused => termUnused
  | GradeCase.erasedAtRuntime => termErasedAtRuntime

/-- Run one of the four terms through checkGradeTerm. -/
def checkQuantitativeGrade (case : GradeCase) : String :=
  checkGradeTerm (gradeCaseTerm case)

end SystemsLean.Mult
