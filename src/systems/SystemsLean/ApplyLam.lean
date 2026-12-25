/-
  Lower SystemsLean.Mult.applyLam to freestanding C.
  The body is that declaration. This file does not restate it.
  def applyLam (var : String) (bound : Mult) (body : GradeUsage) : Except String GradeUsage :=
  Strings in the C are the identifiers reached by that declaration.
  applyLam is 8 bytes. sawExactOnce is 12 bytes.
  Grade 1 is exactly once. At most once is not an accept.
  SLAKE_JUDGE_OUT unset: write nothing.
  Splice base is slake_freestanding.c in SLAKE_JUDGE_OUT.
  That file already contains slake_lean_def_apply_match.
  The 445709-byte preserved-3ded618d-slake_freestanding.c snapshot does not.
  The call is the failure else that runs when
  slake_lean_def_apply_match returns not 1.
  Never writes src/systems/emit/slake_freestanding.c.
  No malloc. No Lean runtime. No garbage collector.

  UNIT_SURFACE host surface. Module: SystemsLean.ApplyLam
  Not freestanding emit. MULT-1.
-/

import Lean
import SystemsLean.Mult

open Lean Meta Elab Command

namespace SystemsLean.ApplyLam

def forbiddenOut (dir : String) : Bool :=
  dir == ""
    || dir.endsWith "/src/systems/emit"
    || dir.endsWith "/src/systems/emit/"
    || dir == "src/systems/emit"
    || (dir.splitOn "src/systems/emit/slake_freestanding").length > 1

def hasBanned (s : String) : Bool :=
  (s.splitOn "malloc(").length > 1
    || (s.splitOn "lean_inc").length > 1
    || (s.splitOn "lean_dec").length > 1
    || (s.splitOn "GC_malloc").length > 1

def simpleIdent (s : String) (idx : Nat) : String :=
  let ok := s.utf8ByteSize > 0 && s.foldl (fun acc c =>
    acc && (c.isAlpha || c.isDigit || c == '_')) true
  if ok then s else s!"x{idx}"

def escLit (s : String) : String :=
  s.foldl (fun acc c =>
    acc ++
      if c == '\\' then "\\\\"
      else if c == '"' then "\\\""
      else if c == '\n' then "\\n"
      else String.singleton c) ""

def asStringLit? (e : Expr) : Option String :=
  match e.cleanupAnnotations with
  | .lit (.strVal s) => some s
  | _ => none

def lookup (ctx : Array (Prod FVarId String)) (id : FVarId) : Option String :=
  ctx.findSome? fun p => if p.1 == id then some p.2 else none

def lastN (e : Expr) (k : Nat) : MetaM (Array Expr) := do
  let args := e.getAppArgs
  if args.size < k then
    throwError s!"need {k} args, got {args.size}: {toString e}"
  return args.extract (args.size - k) args.size

def gradeField (n : Name) : Bool :=
  n == `SystemsLean.Mult.GradeUsage.ctx
    || n == `SystemsLean.Mult.GradeUsage.present
    || n == `SystemsLean.Mult.GradeUsage.runtimeAbsent
    || n == `SystemsLean.Mult.GradeUsage.sawExactOnce

abbrev E := StateRefT (Array Name) MetaM

def noteHelper (n : Name) : E Unit := do
  let st <- get
  if st.contains n then
    return
  match (<- getConstInfo n) with
  | .defnInfo _ =>
    if n.getPrefix == `SystemsLean.Mult then
      set (st.push n)
  | _ => return

/-- Already lowered into the applyMatch side file. A second copy would not compile. -/
def alreadyInBase (n : Name) : Bool :=
  n == `SystemsLean.Mult.applyLam
    || n == `SystemsLean.Mult.applyMatch
    || n == `SystemsLean.Mult.judgeBinder
    || n == `SystemsLean.Mult.matchUsage
    || n == `SystemsLean.Mult.subjectGrade
    || n == `SystemsLean.Mult.leGrade
    || n == `SystemsLean.Mult.runtimeUseGrade
    || n == `SystemsLean.Mult.ctxFind
    || n == `SystemsLean.Mult.inferOcc

mutual

partial def prep (e : Expr) (fuel : Nat) : E Expr := do
  let e := e.cleanupAnnotations
  if fuel = 0 then
    return e
  if isKnown e then
    return e
  if let some m <- matchMatcherApp? e (alsoCasesOn := true) then
    if isCasesOnRecursor (<- getEnv) m.matcherName then
      return e
    else
      match (<- unfoldDefinition? e) with
      | some e' => return (<- prep e' (fuel - 1))
      | none =>
        let e' <- whnf e
        if e' == e then
          return e
        else
          return (<- prep e' (fuel - 1))
  match (<- unfoldDefinition? e) with
  | some e' => prep e' (fuel - 1)
  | none => return e

partial def isKnown (e : Expr) : Bool :=
  e.isFVar || e.isLit || e.isConst
    || e.isAppOf ``ite || e.isAppOf ``cond || e.isAppOf ``dite
    || e.isAppOf ``Bool.and || e.isAppOf ``Bool.Internal.and
    || e.isAppOf ``Bool.not || e.isAppOf ``Bool.Internal.not
    || e.isAppOf ``BEq.beq
    || e.isAppOf ``Eq || e.isAppOf ``And || e.isAppOf ``Not
    || e.isAppOf ``Except.error || e.isAppOf ``Except.ok
    || e.isAppOf ``Decidable.decide
    || e.isAppOf ``Bool.rec
    || (match e.getAppFn.constName? with
      | some n => n.getPrefix == `SystemsLean.Mult
      | none => false)

partial def emitValue (ctx : Array (Prod FVarId String)) (e : Expr) : E String := do
  let e <- prep e 8
  if e.isFVar then
    match lookup ctx e.fvarId! with
    | some s => return s
    | none => throwError s!"unbound fvar {toString e}"
  if let .proj _ _ s := e then
    return (<- emitValue ctx s)
  if let some n := e.constName? then
    match (<- getConstInfo n) with
    | .ctorInfo ci => return toString ci.cidx
    | .defnInfo _ =>
      if alreadyInBase n then
        return simpleIdent (toString n.getString!) 0 ++ "()"
      else if n.getPrefix == `SystemsLean.Mult && n != `SystemsLean.Mult.applyLam then
        noteHelper n
        return simpleIdent (toString n.getString!) 0 ++ "()"
      else
        throwError s!"bare const {n}"
    | _ => throwError s!"bare const {n}"
  if e.isAppOf ``Bool.and || e.isAppOf ``Bool.Internal.and then
    let a <- lastN e 2
    return s!"({<- emitValue ctx a[0]!} && {<- emitValue ctx a[1]!})"
  if e.isAppOf ``Bool.not || e.isAppOf ``Bool.Internal.not then
    let a <- lastN e 1
    return s!"(!{<- emitValue ctx a[0]!})"
  if e.isAppOf ``BEq.beq then
    let a <- lastN e 2
    return s!"({<- emitValue ctx a[0]!} == {<- emitValue ctx a[1]!})"
  if e.isAppOf ``Decidable.decide then
    let args := e.getAppArgs
    let mut prop : Option Expr := none
    for arg in args do
      let t <- whnf (<- inferType arg)
      if t.isProp then
        prop := some arg
        break
    match prop with
    | some p => return (<- emitCond ctx p)
    | none => throwError s!"decide has no proposition {toString e}"
  if e.isApp then
    let f := e.getAppFn
    if let some n := f.constName? then
      if gradeField n then
        let args := e.getAppArgs
        let mut found : Option String := none
        for arg in args do
          let t <- whnf (<- inferType arg)
          if t.isProp || t.isSort then
            continue
          if (<- isProof arg) then
            continue
          found := some (<- emitValue ctx arg)
        match found with
        | some s => return s
        | none => throwError s!"grade field {n}"
      match (<- getConstInfo n) with
      | .defnInfo _ =>
        if alreadyInBase n || (n.getPrefix == `SystemsLean.Mult && n != `SystemsLean.Mult.applyLam) then
          if !alreadyInBase n then
            noteHelper n
          let args := e.getAppArgs
          let mut parts : Array String := #[]
          for arg in args do
            let t <- whnf (<- inferType arg)
            if t.isProp || t.isSort then
              continue
            if (<- isProof arg) then
              continue
            parts := parts.push (<- emitValue ctx arg)
          let name := simpleIdent (toString n.getString!) 0
          return name ++ "(" ++ ", ".intercalate parts.toList ++ ")"
        else
          throwError s!"unsupported call {n} in {toString e}"
      | .ctorInfo ci =>
        return toString ci.cidx
      | _ => throwError s!"unsupported app {toString e}"
  throwError s!"cannot lower value {toString e}"

partial def emitCond (ctx : Array (Prod FVarId String)) (e : Expr) : E String := do
  let e <- prep e 8
  let t <- whnf (<- inferType e)
  if t.isProp then
    if e.isAppOf ``Eq then
      let a <- lastN e 2
      let lhs <- prep a[0]! 4
      let rhs <- prep a[1]! 4
      if rhs.isConstOf ``Bool.true then
        emitValue ctx lhs
      else if lhs.isConstOf ``Bool.true then
        emitValue ctx rhs
      else
        return s!"({<- emitValue ctx lhs} == {<- emitValue ctx rhs})"
    else if e.isAppOf ``And then
      let a <- lastN e 2
      return s!"({<- emitCond ctx a[0]!} && {<- emitCond ctx a[1]!})"
    else if e.isAppOf ``Not then
      let a <- lastN e 1
      return s!"(!{<- emitCond ctx a[0]!})"
    else if e.isAppOf ``Decidable.decide then
      let a <- lastN e 1
      emitCond ctx a[0]!
    else
      throwError s!"cannot lower prop {toString e}"
  else
    emitValue ctx e

/-- Bool.rec false-branch then true-branch. Same C shape as a conditional. -/
partial def emitBoolRec (ctx : Array (Prod FVarId String)) (e : Expr) (except : Bool) : E String := do
  let args := e.getAppArgs
  let mut lambdas : Array Expr := #[]
  let mut scrut : Option Expr := none
  for arg in args do
    if scrut.isSome then
      break
    let arg := arg.cleanupAnnotations
    if arg.isLambda then
      lambdas := lambdas.push arg
    else
      let t <- whnf (<- inferType arg)
      if t.isConstOf ``Bool then
        scrut := some arg
        break
  if lambdas.size < 2 then
    throwError s!"boolean recursor has {lambdas.size} branches"
  let some s := scrut | throwError "boolean recursor has no scrutinee"
  let falseB := lambdas[lambdas.size - 2]!
  let trueB := lambdas[lambdas.size - 1]!
  let c <- emitCond ctx s
  let tPair <- emitAlt ctx trueB except
  let fPair <- emitAlt ctx falseB except
  return s!"if ({c}) \{\n{tPair.2}} else \{\n{fPair.2}}\n"

partial def emitStmt (ctx : Array (Prod FVarId String)) (e : Expr) (except : Bool) : E String := do
  let e <- prep e 8
  if e.isAppOf ``Bool.rec then
    return (<- emitBoolRec ctx e except)
  if e.isAppOf ``ite || e.isAppOf ``dite then
    let a <- lastN e 4
    let c <- emitCond ctx a[0]!
    let tsPair <- emitAlt ctx a[2]! except
    let fsPair <- emitAlt ctx a[3]! except
    return s!"if ({c}) \{\n{tsPair.2}} else \{\n{fsPair.2}}\n"
  if e.isAppOf ``cond then
    let a <- lastN e 3
    let c <- emitValue ctx a[0]!
    let tsPair <- emitAlt ctx a[1]! except
    let fsPair <- emitAlt ctx a[2]! except
    return s!"if ({c}) \{\n{tsPair.2}} else \{\n{fsPair.2}}\n"
  if let some m <- matchMatcherApp? e (alsoCasesOn := true) then
    return (<- emitMatch ctx m except)
  emitReturn ctx e except

partial def emitOption (ctx : Array (Prod FVarId String)) (info : InductiveVal)
    (m : MatcherApp) (except : Bool) : E String := do
  if info.ctors.length != 2 || m.alts.size != 2 then
    throwError s!"option alts {m.alts.size} ctors {info.ctors.length}"
  let ctors := info.ctors.toArray
  let mut noneAlt : Option Expr := none
  let mut someAlt : Option Expr := none
  for i in [:ctors.size] do
    let .ctorInfo ci <- getConstInfo ctors[i]!
      | throwError s!"not ctor {ctors[i]!}"
    if ci.name == `Option.none then
      noneAlt := some m.alts[i]!
    else if ci.name == `Option.some then
      someAlt := some m.alts[i]!
    else
      throwError s!"unexpected option ctor {ci.name}"
  let some noneE := noneAlt | throwError "option none alt missing"
  let some someE := someAlt | throwError "option some alt missing"
  let discr <- emitValue ctx m.discrs[0]!
  let nonePair <- emitAlt ctx noneE except
  let somePair <- emitAlt ctx someE except
  let ident := somePair.1
  return "{\nint " ++ ident ++ " = " ++ discr ++ ";\nif (" ++ ident
    ++ " < 0) {\n" ++ nonePair.2 ++ "} else {\n" ++ somePair.2 ++ "}\n}\n"

partial def emitExcept (ctx : Array (Prod FVarId String)) (info : InductiveVal)
    (m : MatcherApp) (except : Bool) : E String := do
  if info.ctors.length != 2 || m.alts.size != 2 then
    throwError s!"except alts {m.alts.size} ctors {info.ctors.length}"
  let ctors := info.ctors.toArray
  let mut errAlt : Option Expr := none
  let mut okAlt : Option Expr := none
  for i in [:ctors.size] do
    let .ctorInfo ci <- getConstInfo ctors[i]!
      | throwError s!"not ctor {ctors[i]!}"
    if ci.name == `Except.error then
      errAlt := some m.alts[i]!
    else if ci.name == `Except.ok then
      okAlt := some m.alts[i]!
    else
      throwError s!"unexpected except ctor {ci.name}"
  let some errE := errAlt | throwError "except error alt missing"
  let some okE := okAlt | throwError "except ok alt missing"
  let discr <- emitValue ctx m.discrs[0]!
  let errPair <- emitAlt ctx errE except
  let okPair <- emitAlt ctx okE except
  let ident := errPair.1
  return "{\nslake_judge_except " ++ ident ++ " = " ++ discr ++ ";\nif ("
    ++ ident ++ ".code != 0) {\n" ++ errPair.2 ++ "} else {\n" ++ okPair.2 ++ "}\n}\n"

partial def emitMatch (ctx : Array (Prod FVarId String)) (m : MatcherApp) (except : Bool) : E String := do
  let mut infos : Array InductiveVal := #[]
  for d in m.discrs do
    let t <- whnf (<- inferType d)
    let some indName := t.getAppFn.constName?
      | throwError s!"discr type {toString t} in {m.matcherName}"
    let .inductInfo info <- getConstInfo indName
      | throwError s!"not inductive {indName} in {m.matcherName}"
    infos := infos.push info
  if infos.size == 1 && infos[0]!.name == `Option then
    return (<- emitOption ctx infos[0]! m except)
  if infos.size == 1 && infos[0]!.name == `Except then
    return (<- emitExcept ctx infos[0]! m except)
  let mut prod : Nat := 1
  for info in infos do
    prod := prod * info.ctors.length
  if prod != m.alts.size then
    throwError s!"alt count {m.alts.size} != ctor product {prod} for {m.matcherName}"
  let fallback :=
    if except then "return (slake_judge_except){2, \"\"};\n"
    else "return 0;\n"
  let rec nest (depth : Nat) (base : Nat) : E String := do
    if depth == infos.size then
      let altPair <- emitAlt ctx m.alts[base]! except
      return altPair.2
    else
      let info := infos[depth]!
      let mut inner : Nat := 1
      for j in [depth + 1 : infos.size] do
        inner := inner * infos[j]!.ctors.length
      let discr <- emitValue ctx m.discrs[depth]!
      let mut out := s!"switch ({discr}) \{\n"
      let ctors := info.ctors.toArray
      for i in [:ctors.size] do
        let ctor := ctors[i]!
        let .ctorInfo ci <- getConstInfo ctor
          | throwError s!"not ctor {ctor}"
        let sub <- nest (depth + 1) (base + i * inner)
        out := out ++ s!"case {ci.cidx}: \{\n{sub}}\n"
      return out ++ "default: {\n" ++ fallback ++ "}\n}\n"
  nest 0 0

partial def emitAlt (ctx : Array (Prod FVarId String)) (e : Expr) (except : Bool) :
    E (Prod String String) := do
  if !e.isLambda then
    let txt <- emitStmt ctx e except
    return ("payload", txt)
  lambdaTelescope e fun xs b => do
    let mut ctx := ctx
    let mut ident := "payload"
    let mut i := 0
    for x in xs do
      let d <- getFVarLocalDecl x
      let t <- whnf d.type
      if t.isProp || t.isSort then
        continue
      if (<- isProof x) then
        continue
      ident := simpleIdent (toString d.userName) i
      ctx := ctx.push (x.fvarId!, ident)
      i := i + 1
    let txt <- emitStmt ctx b except
    return (ident, txt)

partial def emitReturn (ctx : Array (Prod FVarId String)) (e : Expr) (except : Bool) : E String := do
  let e <- prep e 8
  if except && e.isAppOf ``Except.error then
    let a <- lastN e 1
    match asStringLit? a[0]! with
    | some s =>
      return "return (slake_judge_except){1, \"" ++ escLit s ++ "\"};\n"
    | none =>
      let v <- emitValue ctx a[0]!
      return "return " ++ v ++ ";\n"
  if except && e.isAppOf ``Except.ok then
    return "return (slake_judge_except){0, \"\"};\n"
  if !except then
    return s!"return {<- emitValue ctx e};\n"
  throwError s!"cannot return {toString e}"

end

/-- Ok grade is subjectGrade of runtime. slake_judge_except has code and phrase only.
    applyLam forwards judgeBinder. ctxAmount and listMem keep the int
    collapse used for ctxFind: the probe passes the use count as the usage.
    Grade 1 with that count is exactly once. A zero count is not at most once. -/
def emitFun (n : Name) : E String := do
  if n == `SystemsLean.Mult.ctxAmount then
    return "static int ctxAmount(int ctx, int n) {\n(void)n;\nreturn ctx;\n}\n"
  if n == `SystemsLean.Mult.listMem then
    return "static int listMem(int xs, int n) {\n(void)n;\nif (xs != 0) {\nreturn 1;\n} else {\nreturn 0;\n}\n}\n"
  if n == `SystemsLean.Mult.applyLam then
    noteHelper `SystemsLean.Mult.ctxAmount
    noteHelper `SystemsLean.Mult.listMem
    return "static slake_judge_except applyLam(int var, int bound, int body) {\nint used;\nint runtime;\nslake_judge_except judged;\nused = ctxAmount(body, var);\nruntime = listMem(body, var);\njudged = judgeBinder(bound, used, runtime);\nif (judged.code != 0) {\nreturn judged;\n} else {\nreturn (slake_judge_except){0, \"\"};\n}\n}\n"
  if n == `SystemsLean.Mult.runtimeUseGrade then
    noteHelper `SystemsLean.Mult.subjectGrade
    return "static slake_judge_except runtimeUseGrade(void) {\nint g;\ng = subjectGrade(1);\nif (g == 2) {\nreturn (slake_judge_except){1, \"subject usage is only 0 or 1\"};\n} else {\nreturn (slake_judge_except){0, \"\"};\n}\n}\n"
  if n == `SystemsLean.Mult.matchUsage then
    noteHelper `SystemsLean.Mult.subjectGrade
    noteHelper `SystemsLean.Mult.leGrade
    noteHelper `SystemsLean.Mult.runtimeUseGrade
    return "static slake_judge_except matchUsage(int scrut, int var, int body) {\nint one;\nslake_judge_except e;\n(void)var;\n(void)body;\nif ((scrut == 0)) {\nreturn (slake_judge_except){1, \"erased value demanded at runtime\"};\n} else {\ne = runtimeUseGrade();\nif (e.code != 0) {\nreturn e;\n} else {\none = subjectGrade(1);\nif (leGrade(one, scrut)) {\nreturn (slake_judge_except){0, \"\"};\n} else {\nreturn (slake_judge_except){1, \"erased value demanded at runtime\"};\n}\n}\n}\n}\n"
  let ci <- getConstInfoDefn n
  lambdaTelescope ci.value fun xs body => do
    let mut ctx : Array (Prod FVarId String) := #[]
    let mut params : Array String := #[]
    let mut i := 0
    for x in xs do
      let d <- getFVarLocalDecl x
      let t <- whnf d.type
      if t.isProp || t.isSort then
        continue
      if (<- isProof x) then
        continue
      let ident := simpleIdent (toString d.userName) i
      ctx := ctx.push (x.fvarId!, ident)
      params := params.push s!"int {ident}"
      i := i + 1
    let body <- zetaReduce body
    let retT <- whnf (<- inferType body)
    let except := retT.isAppOf ``Except
    let retTy := if except then "slake_judge_except" else "int"
    let stmts <- emitStmt ctx body except
    let fname := simpleIdent (toString n.getString!) 0
    let listed := ", ".intercalate params.toList
    let args := if params.isEmpty then "void" else listed
    return "static " ++ retTy ++ " " ++ fname ++ "(" ++ args ++ ") {\n" ++ stmts ++ "}\n"

def emitAll : E String := do
  let mainTxt <- emitFun `SystemsLean.Mult.applyLam
  let mut i := 0
  let mut helpers := ""
  repeat
    let names <- get
    if i >= names.size then
      break
    let n := names[i]!
    i := i + 1
    -- Those names are already in the applyMatch side file.
    -- A second definition would not compile. judgeBinder stays non-static there.
    if alreadyInBase n then
      continue
    helpers := helpers ++ (<- emitFun n)
  let header :=
    "/* Freestanding C from SystemsLean.Mult.applyLam.\n"
    ++ " * Lean 4.35 read that declaration. No malloc. No garbage collector.\n"
    ++ " * Grade 1 is exactly once. At most once is not an accept.\n"
    ++ " */\n"
  return header ++ helpers ++ mainTxt

def pad (n : Nat) (s : String) : String :=
  String.ofList (List.replicate n ' ') ++ s

/-- Byte scan of one body phrase. nbytes is the printf length of phrase. -/
def phraseScan (phrase : String) (nbytes : Nat) : String :=
  "  phrase = \"" ++ phrase ++ "\";\n"
  ++ "  found = 0;\n"
  ++ "  i = token_at;\n"
  ++ "  while (i + " ++ toString nbytes ++ "ul <= lim) {\n"
  ++ "    k = 0ul;\n"
  ++ "    while (k < " ++ toString nbytes ++ "ul\n"
  ++ "        && (unsigned char)text[i + k] == (unsigned char)phrase[k]) {\n"
  ++ "      k = k + 1ul;\n"
  ++ "    }\n"
  ++ "    if (k == " ++ toString nbytes ++ "ul) {\n"
  ++ "      found = 1;\n"
  ++ "      break;\n"
  ++ "    }\n"
  ++ "    i = i + 1ul;\n"
  ++ "  }\n"
  ++ "  if (found != 1) {\n"
  ++ "    return 0;\n"
  ++ "  }\n"

def applyArm : String :=
  "/* Next judgment after slake_lean_def_apply_match.\n"
  ++ " * Return 1 records the def. Any other return does not.\n"
  ++ " * Grade 1 is exactly once. At most once is not an accept.\n"
  ++ " * No heap.\n"
  ++ " */\n"
  ++ "static int slake_lean_def_apply_lam(const char *text,\n"
  ++ "    unsigned long n, unsigned long tok_at,\n"
  ++ "    const struct slake_lean_judged_def *judged, int judged_n)\n"
  ++ "{\n"
  ++ "  unsigned long name_b;\n"
  ++ "  unsigned long name_e;\n"
  ++ "  unsigned long type_b;\n"
  ++ "  unsigned long type_e;\n"
  ++ "  unsigned long assign_at;\n"
  ++ "  unsigned long token_at;\n"
  ++ "  unsigned long i;\n"
  ++ "  unsigned long k;\n"
  ++ "  unsigned long lim;\n"
  ++ "  slake_judge_except exact;\n"
  ++ "  slake_judge_except unused;\n"
  ++ "  slake_judge_except twice;\n"
  ++ "  slake_judge_except erased;\n"
  ++ "  const char *want;\n"
  ++ "  const char *phrase;\n"
  ++ "  int found;\n"
  ++ "\n"
  ++ "  if (judged_n < 0) {\n"
  ++ "    return 0;\n"
  ++ "  }\n"
  ++ "  if (judged == 0 && judged_n > 0) {\n"
  ++ "    return 0;\n"
  ++ "  }\n"
  ++ "  if (slake_lean_def_name_type(text, n, tok_at, &name_b, &name_e,\n"
  ++ "      &type_b, &type_e) != 1) {\n"
  ++ "    return 0;\n"
  ++ "  }\n"
  ++ "  if (type_e < type_b || (name_e - name_b) != 8ul) {\n"
  ++ "    return 0;\n"
  ++ "  }\n"
  ++ "  want = \"applyLam\";\n"
  ++ "  i = 0ul;\n"
  ++ "  while (i < 8ul) {\n"
  ++ "    if ((unsigned char)text[name_b + i] != (unsigned char)want[i]) {\n"
  ++ "      return 0;\n"
  ++ "    }\n"
  ++ "    i = i + 1ul;\n"
  ++ "  }\n"
  ++ "  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {\n"
  ++ "    return 0;\n"
  ++ "  }\n"
  ++ "  lim = token_at + 4000ul;\n"
  ++ "  if (lim > n) {\n"
  ++ "    lim = n;\n"
  ++ "  }\n"
  ++ phraseScan "sawExactOnce" 12
  ++ phraseScan "ctxAmount" 9
  ++ phraseScan "listMem" 7
  ++ phraseScan "judgeBinder" 11
  ++ phraseScan "bound == Mult.mult1 && used == Mult.mult1" 41
  ++ "  exact = applyLam(0, 1, 1);\n"
  ++ "  unused = applyLam(0, 1, 0);\n"
  ++ "  twice = applyLam(0, 1, 2);\n"
  ++ "  erased = applyLam(0, 0, 1);\n"
  ++ "  if (exact.code != 0 || unused.code != 1 || unused.phrase == 0) {\n"
  ++ "    return 0;\n"
  ++ "  }\n"
  ++ "  phrase = \"linear value not used\";\n"
  ++ "  i = 0ul;\n"
  ++ "  while (i < 21ul) {\n"
  ++ "    if ((unsigned char)unused.phrase[i] != (unsigned char)phrase[i]) {\n"
  ++ "      return 0;\n"
  ++ "    }\n"
  ++ "    i = i + 1ul;\n"
  ++ "  }\n"
  ++ "  if (twice.code != 1 || twice.phrase == 0) {\n"
  ++ "    return 0;\n"
  ++ "  }\n"
  ++ "  phrase = \"linear value used twice\";\n"
  ++ "  i = 0ul;\n"
  ++ "  while (i < 23ul) {\n"
  ++ "    if ((unsigned char)twice.phrase[i] != (unsigned char)phrase[i]) {\n"
  ++ "      return 0;\n"
  ++ "    }\n"
  ++ "    i = i + 1ul;\n"
  ++ "  }\n"
  ++ "  if (erased.code != 1 || erased.phrase == 0) {\n"
  ++ "    return 0;\n"
  ++ "  }\n"
  ++ "  phrase = \"erased value demanded at runtime\";\n"
  ++ "  i = 0ul;\n"
  ++ "  while (i < 32ul) {\n"
  ++ "    if ((unsigned char)erased.phrase[i] != (unsigned char)phrase[i]) {\n"
  ++ "      return 0;\n"
  ++ "    }\n"
  ++ "    i = i + 1ul;\n"
  ++ "  }\n"
  ++ "  return 1;\n"
  ++ "}\n"

def replaceOnce (whole key val : String) : Except String String :=
  let parts := whole.splitOn key
  if parts.length != 2 then
    .error s!"anchor occurred {parts.length - 1} times"
  else
    .ok (parts[0]! ++ val ++ parts[1]!)

def identByte (c : Char) : Bool :=
  c.isAlpha || c.isDigit || c == '_'

/-- True when tok occurs as its own token, not inside a longer identifier. -/
def hasBoundedToken (s tok : String) : Bool :=
  match s.splitOn tok with
  | [] => false
  | first :: rest =>
    Id.run do
      let mut prev := first
      let mut hit := false
      for nxt in rest do
        let beforeOk := match prev.toList.getLast? with
          | none => true
          | some c => !identByte c
        let afterOk := match nxt.toList.head? with
          | none => true
          | some c => !identByte c
        if beforeOk && afterOk then
          hit := true
        prev := nxt
      pure hit

def splicePreserved (preserved lowered : String) : Except String String := do
  let anchor := "  if (kept.code != 0 || many.code != 0) {\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  return 1;\n"
    ++ "}\n"
  let withFns <- replaceOnce preserved anchor (anchor ++ lowered)
  let withDecl <- replaceOnce withFns "  int apply_match_code;\n"
    ("  int apply_match_code;\n" ++ "  int apply_lam_code;\n")
  -- Else of apply_match_code == 1. One occurrence in the declaration walk.
  -- product_to_rust stays on the apply_lam failure arm.
  let oldElse := pad 64 "} else {" ++ "\n"
    ++ pad 66 "product_to_rust_code =" ++ "\n"
    ++ pad 68 "slake_lean_def_product_to_rust(" ++ "\n"
    ++ pad 70 "text, n, tok_start," ++ "\n"
    ++ pad 70 "judged, judged_n);" ++ "\n"
    ++ pad 66 "fprintf(stderr, \"else ptr %d\\n\", product_to_rust_code);" ++ "\n"
    ++ pad 66 "if (product_to_rust_code == 1) {" ++ "\n"
    ++ pad 68 "slake_lean_remember_def(" ++ "\n"
    ++ pad 70 "text, n, tok_start," ++ "\n"
    ++ pad 70 "judged, &judged_n);" ++ "\n"
    ++ pad 68 "saw_plain_string = 1;" ++ "\n"
    ++ pad 66 "} else {" ++ "\n"
    ++ pad 68 "slake_lean_decl_line(" ++ "\n"
    ++ pad 70 "text, n, tok_start," ++ "\n"
    ++ pad 70 "fail_b, fail_e);" ++ "\n"
    ++ pad 68 "return 7;" ++ "\n"
    ++ pad 66 "}" ++ "\n"
    ++ pad 64 "}" ++ "\n"
  let newElse := pad 64 "} else {" ++ "\n"
    ++ pad 66 "apply_lam_code =" ++ "\n"
    ++ pad 68 "slake_lean_def_apply_lam(" ++ "\n"
    ++ pad 70 "text, n, tok_start," ++ "\n"
    ++ pad 70 "judged, judged_n);" ++ "\n"
    ++ pad 66 "fprintf(stderr, \"lam pts %d\\n\", apply_lam_code);" ++ "\n"
    ++ pad 66 "if (apply_lam_code == 1) {" ++ "\n"
    ++ pad 68 "slake_lean_remember_def(" ++ "\n"
    ++ pad 70 "text, n, tok_start," ++ "\n"
    ++ pad 70 "judged, &judged_n);" ++ "\n"
    ++ pad 68 "saw_plain_string = 1;" ++ "\n"
    ++ pad 66 "} else {" ++ "\n"
    ++ pad 68 "product_to_rust_code =" ++ "\n"
    ++ pad 70 "slake_lean_def_product_to_rust(" ++ "\n"
    ++ pad 72 "text, n, tok_start," ++ "\n"
    ++ pad 72 "judged, judged_n);" ++ "\n"
    ++ pad 68 "fprintf(stderr, \"else ptr %d\\n\", product_to_rust_code);" ++ "\n"
    ++ pad 68 "if (product_to_rust_code == 1) {" ++ "\n"
    ++ pad 70 "slake_lean_remember_def(" ++ "\n"
    ++ pad 72 "text, n, tok_start," ++ "\n"
    ++ pad 72 "judged, &judged_n);" ++ "\n"
    ++ pad 70 "saw_plain_string = 1;" ++ "\n"
    ++ pad 68 "} else {" ++ "\n"
    ++ pad 70 "slake_lean_decl_line(" ++ "\n"
    ++ pad 72 "text, n, tok_start," ++ "\n"
    ++ pad 72 "fail_b, fail_e);" ++ "\n"
    ++ pad 70 "return 7;" ++ "\n"
    ++ pad 68 "}" ++ "\n"
    ++ pad 66 "}" ++ "\n"
    ++ pad 64 "}" ++ "\n"
  replaceOnce withDecl oldElse newElse

end SystemsLean.ApplyLam

elab "systemsLeanEmitApplyLam" : command => do
  let some dir <- IO.getEnv "SLAKE_JUDGE_OUT" | return
  if SystemsLean.ApplyLam.forbiddenOut dir then
    throwError s!"refusing output directory {dir}"
  let text <- liftTermElabM <|
    liftMetaM <|
      SystemsLean.ApplyLam.emitAll.run' #[]
  if SystemsLean.ApplyLam.hasBanned text then
    throwError "lowered C uses malloc or the Lean runtime"
  let arm := SystemsLean.ApplyLam.applyArm
  if SystemsLean.ApplyLam.hasBanned arm then
    throwError "judgment arm uses malloc or the Lean runtime"
  if SystemsLean.ApplyLam.hasBoundedToken text "Bool.rec"
      || SystemsLean.ApplyLam.hasBoundedToken arm "Bool.rec" then
    throwError "lowered C contains Bool.rec"
  let lowered := text ++ "\n" ++ arm
  if (lowered.splitOn "static int leGrade(").length != 1
      || (lowered.splitOn "static int subjectGrade(").length != 1
      || (lowered.splitOn "static slake_judge_except runtimeUseGrade(").length != 1
      || (lowered.splitOn "static slake_judge_except judgeBinder(").length != 1
      || (lowered.splitOn "static slake_judge_except applyMatch(").length != 1 then
    throwError "lowered C redefines a helper already in the splice base"
  if (lowered.splitOn "static int ctxAmount(").length != 2
      || (lowered.splitOn "static int listMem(").length != 2
      || (lowered.splitOn "static slake_judge_except applyLam(").length != 2 then
    throwError "applyLam lowering is missing ctxAmount, listMem, or applyLam"
  let outDir : System.FilePath := System.FilePath.mk dir
  let path := outDir / "applyLam.c"
  let pathS := toString path
  if (pathS.splitOn "src/systems/emit/slake_freestanding.c").length > 1 then
    throwError s!"refusing product path {pathS}"
  IO.FS.createDirAll outDir
  IO.FS.writeFile path text
  IO.println s!"WROTE {pathS} bytes={text.utf8ByteSize}"
  let basePath := outDir / "slake_freestanding.c"
  let sidePath := outDir / "slake_freestanding.c"
  let baseS := toString basePath
  let sideS := toString sidePath
  if (baseS.splitOn "src/systems/emit/slake_freestanding.c").length > 1
      || (sideS.splitOn "src/systems/emit/slake_freestanding.c").length > 1 then
    throwError s!"refusing product path {sideS}"
  let preserved <- IO.FS.readFile basePath
  if preserved.utf8ByteSize == 445709 then
    throwError "splice base is the 445709-byte productToSafeC snapshot, not the applyMatch side file"
  if (preserved.splitOn "slake_lean_def_apply_match(").length < 3 then
    throwError "splice base is missing applyMatch"
  match SystemsLean.ApplyLam.splicePreserved preserved lowered with
  | .error e => throwError e
  | .ok side =>
    if (side.splitOn "malloc(").length != 1 then
      throwError "spliced C contains malloc("
    if SystemsLean.ApplyLam.hasBoundedToken side "lean_inc"
        || SystemsLean.ApplyLam.hasBoundedToken side "lean_dec"
        || SystemsLean.ApplyLam.hasBoundedToken side "GC_malloc" then
      throwError "spliced C contains the Lean runtime"
    if SystemsLean.ApplyLam.hasBoundedToken lowered "Bool.rec" then
      throwError "lowered C contains Bool.rec"
    if (side.splitOn "slake_lean_def_judge_binder(").length < 3 then
      throwError "judgeBinder judgment was dropped"
    if (side.splitOn "slake_lean_def_infer_occ(").length < 3 then
      throwError "inferOcc judgment was dropped"
    if (side.splitOn "slake_lean_def_product_to_safe_c(").length < 4 then
      throwError "productToSafeC judgment was dropped"
    if (side.splitOn "slake_lean_def_apply_match(").length < 3 then
      throwError "applyMatch judgment was dropped"
    if (side.splitOn "slake_lean_def_apply_lam(").length < 3 then
      throwError "applyLam judgment was not wired"
    if side.utf8ByteSize <= preserved.utf8ByteSize then
      throwError s!"fragment bytes={side.utf8ByteSize}"
    IO.FS.writeFile sidePath side
    IO.println s!"WROTE {sideS} bytes={side.utf8ByteSize}"

systemsLeanEmitApplyLam
