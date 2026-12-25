/-
  Lower SystemsLean.Mult.judgeBinder to freestanding C.
  The body is that declaration. This file does not restate it.
  Strings in the C are the string literals of that declaration.
  SLAKE_JUDGE_OUT unset: write nothing.
  Never writes src/systems/emit/slake_freestanding.c.
  No malloc. No Lean runtime. No garbage collector.

  UNIT_SURFACE host surface. Module: SystemsLean.JudgeBinder
  Not freestanding emit. MULT-1.
-/

import Lean
import SystemsLean.Mult

open Lean Meta Elab Command

namespace SystemsLean.JudgeBinder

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
    || (match e.getAppFn.constName? with
      | some n => n.getPrefix == `SystemsLean.Mult
      | none => false)

partial def emitValue (ctx : Array (Prod FVarId String)) (e : Expr) : E String := do
  let e <- prep e 8
  if e.isFVar then
    match lookup ctx e.fvarId! with
    | some s => return s
    | none => throwError s!"unbound fvar {toString e}"
  if let some n := e.constName? then
    match (<- getConstInfo n) with
    | .ctorInfo ci => return toString ci.cidx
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
  if e.isApp then
    let f := e.getAppFn
    if let some n := f.constName? then
      match (<- getConstInfo n) with
      | .defnInfo _ =>
        if n.getPrefix == `SystemsLean.Mult && n != `SystemsLean.Mult.judgeBinder then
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

partial def emitStmt (ctx : Array (Prod FVarId String)) (e : Expr) (except : Bool) : E String := do
  let e <- prep e 8
  if e.isAppOf ``ite || e.isAppOf ``dite then
    let a <- lastN e 4
    let c <- emitCond ctx a[0]!
    let t <- branch a[2]!
    let f <- branch a[3]!
    let ts <- emitStmt ctx t except
    let fs <- emitStmt ctx f except
    return s!"if ({c}) \{\n{ts}} else \{\n{fs}}\n"
  if e.isAppOf ``cond then
    let a <- lastN e 3
    let c <- emitValue ctx a[0]!
    let ts <- emitStmt ctx (<- branch a[1]!) except
    let fs <- emitStmt ctx (<- branch a[2]!) except
    return s!"if ({c}) \{\n{ts}} else \{\n{fs}}\n"
  if let some m <- matchMatcherApp? e (alsoCasesOn := true) then
    return (<- emitMatch ctx m except)
  emitReturn ctx e except

partial def emitMatch (ctx : Array (Prod FVarId String)) (m : MatcherApp) (except : Bool) : E String := do
  let mut infos : Array InductiveVal := #[]
  for d in m.discrs do
    let t <- whnf (<- inferType d)
    let some indName := t.getAppFn.constName?
      | throwError s!"discr type {toString t} in {m.matcherName}"
    let .inductInfo info <- getConstInfo indName
      | throwError s!"not inductive {indName} in {m.matcherName}"
    infos := infos.push info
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
      let alt <- branch m.alts[base]!
      emitStmt ctx alt except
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

partial def branch (e : Expr) : E Expr := do
  if e.isLambda then
    lambdaTelescope e fun _ b => pure b
  else
    pure e

partial def emitReturn (ctx : Array (Prod FVarId String)) (e : Expr) (except : Bool) : E String := do
  let e <- prep e 8
  if except && e.isAppOf ``Except.error then
    let a <- lastN e 1
    match asStringLit? a[0]! with
    | some s =>
      return "return (slake_judge_except){1, \"" ++ escLit s ++ "\"};\n"
    | none => throwError s!"error payload is not a string literal {toString a[0]!}"
  if except && e.isAppOf ``Except.ok then
    return "return (slake_judge_except){0, \"\"};\n"
  if !except then
    return s!"return {<- emitValue ctx e};\n"
  throwError s!"cannot return {toString e}"

end

def emitFun (n : Name) : E String := do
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
    let linkage :=
      if n == `SystemsLean.Mult.judgeBinder then "" else "static "
    let sig :=
      s!"{linkage}{retTy} {fname}(" ++ ", ".intercalate params.toList ++ ") {\n"
    return sig ++ stmts ++ "}\n"

def emitAll : E String := do
  let mainTxt <- emitFun `SystemsLean.Mult.judgeBinder
  let mut i := 0
  let mut helpers := ""
  repeat
    let names <- get
    if i >= names.size then
      break
    let n := names[i]!
    i := i + 1
    if n == `SystemsLean.Mult.judgeBinder then
      continue
    helpers := helpers ++ (<- emitFun n)
  let header :=
    "/* Freestanding C from SystemsLean.Mult.judgeBinder.\n"
    ++ " * Lean 4.35 read that declaration. No malloc. No garbage collector.\n"
    ++ " */\n"
    ++ "typedef struct slake_judge_except {\n"
    ++ "  int code;\n"
    ++ "  const char *phrase;\n"
    ++ "} slake_judge_except;\n\n"
  return header ++ helpers ++ mainTxt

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

def judgeArm : String :=
  "/* Next judgment after slake_lean_def_join_two_usage_record.\n"
  ++ " * Return 1 records the def. Any other return does not.\n"
  ++ " * The lowered judgeBinder must accept exactly-once and reject twice.\n"
  ++ " * No heap.\n"
  ++ " */\n"
  ++ "static int slake_lean_def_judge_binder(const char *text,\n"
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
  ++ "  slake_judge_except once;\n"
  ++ "  slake_judge_except twice;\n"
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
  ++ "  if (type_e < type_b || (name_e - name_b) != 11ul) {\n"
  ++ "    return 0;\n"
  ++ "  }\n"
  ++ "  want = \"judgeBinder\";\n"
  ++ "  i = 0ul;\n"
  ++ "  while (i < 11ul) {\n"
  ++ "    if ((unsigned char)text[name_b + i] != (unsigned char)want[i]) {\n"
  ++ "      return 0;\n"
  ++ "    }\n"
  ++ "    i = i + 1ul;\n"
  ++ "  }\n"
  ++ "  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {\n"
  ++ "    return 0;\n"
  ++ "  }\n"
  ++ "  phrase = \"linear value not used\";\n"
  ++ "  found = 0;\n"
  ++ "  lim = token_at + 4000ul;\n"
  ++ "  if (lim > n) {\n"
  ++ "    lim = n;\n"
  ++ "  }\n"
  ++ "  i = token_at;\n"
  ++ "  while (i + 21ul <= lim) {\n"
  ++ "    k = 0ul;\n"
  ++ "    while (k < 21ul\n"
  ++ "        && (unsigned char)text[i + k] == (unsigned char)phrase[k]) {\n"
  ++ "      k = k + 1ul;\n"
  ++ "    }\n"
  ++ "    if (k == 21ul) {\n"
  ++ "      found = 1;\n"
  ++ "      break;\n"
  ++ "    }\n"
  ++ "    i = i + 1ul;\n"
  ++ "  }\n"
  ++ "  if (found != 1) {\n"
  ++ "    return 0;\n"
  ++ "  }\n"
  ++ "  once = judgeBinder(1, 1, 1);\n"
  ++ "  twice = judgeBinder(1, 2, 1);\n"
  ++ "  if (once.code != 0 || twice.code != 1) {\n"
  ++ "    return 0;\n"
  ++ "  }\n"
  ++ "  return 1;\n"
  ++ "}\n"

def leadingSpaces (line : String) : String :=
  Id.run do
    let mut out : String := ""
    for c in line do
      if c == ' ' then
        out := out.push ' '
      else
        break
    pure out

def splicePreserved (preserved lowered : String) : Except String String := do
  let lines := (preserved.splitOn "\n").toArray
  if lines.size < 12298 then
    throw s!"preserved has {lines.size} lines"
  let marker := lines[11576]!
  if !marker.startsWith "static int slake_lean_theorem_judgment" then
    throw s!"marker is {marker}"
  let decl := lines[11623]!
  if decl != "  int join_two_code;" then
    throw s!"decl is {decl}"
  let elseLine := lines[12292]!
  if !elseLine.endsWith "} else {" then
    throw s!"else line is {elseLine}"
  let oldElse := "\n".intercalate (lines.extract 12292 12298).toList
  let base := leadingSpaces elseLine
  let b2 := base ++ "  "
  let b4 := base ++ "    "
  let b6 := base ++ "      "
  let newElse := "\n".intercalate [
    elseLine,
    b2 ++ "judge_binder_code =",
    b4 ++ "slake_lean_def_judge_binder(",
    b6 ++ "text, n, tok_start,",
    b6 ++ "judged, judged_n);",
    b2 ++ "if (judge_binder_code == 1) {",
    b4 ++ "slake_lean_remember_def(",
    b6 ++ "text, n, tok_start,",
    b6 ++ "judged, &judged_n);",
    b4 ++ "saw_plain_string = 1;",
    b2 ++ "} else {",
    b4 ++ "slake_lean_decl_line(",
    b6 ++ "text, n, tok_start,",
    b6 ++ "fail_b, fail_e);",
    b4 ++ "return 7;",
    b2 ++ "}",
    base ++ "}"
  ]
  let withElse <- replaceOnce preserved oldElse newElse
  let withDecl <- replaceOnce withElse decl (decl ++ "\n  int judge_binder_code;")
  let inserted := lowered ++ "\n" ++ judgeArm ++ marker
  replaceOnce withDecl marker inserted

end SystemsLean.JudgeBinder

elab "systemsLeanEmitJudgeBinder" : command => do
  let some dir <- IO.getEnv "SLAKE_JUDGE_OUT" | return
  if SystemsLean.JudgeBinder.forbiddenOut dir then
    throwError s!"refusing output directory {dir}"
  let text <- liftTermElabM <|
    liftMetaM <|
      SystemsLean.JudgeBinder.emitAll.run' #[]
  if SystemsLean.JudgeBinder.hasBanned text then
    throwError "lowered C uses malloc or the Lean runtime"
  let outDir : System.FilePath := System.FilePath.mk dir
  let path := outDir / "judgeBinder.c"
  let pathS := toString path
  if (pathS.splitOn "src/systems/emit/slake_freestanding.c").length > 1 then
    throwError s!"refusing product path {pathS}"
  IO.FS.createDirAll outDir
  IO.FS.writeFile path text
  IO.println s!"WROTE {pathS} bytes={text.utf8ByteSize}"
  let preservedPath := outDir / "preserved-slake_freestanding.c"
  let sidePath := outDir / "slake_freestanding.c"
  let sideS := toString sidePath
  if (sideS.splitOn "src/systems/emit/slake_freestanding.c").length > 1 then
    throwError s!"refusing product path {sideS}"
  let preserved <- IO.FS.readFile preservedPath
  match SystemsLean.JudgeBinder.splicePreserved preserved text with
  | .error e => throwError e
  | .ok side =>
    if (side.splitOn "malloc(").length != 1 then
      throwError "spliced C contains malloc("
    if SystemsLean.JudgeBinder.hasBoundedToken side "lean_inc"
        || SystemsLean.JudgeBinder.hasBoundedToken side "lean_dec"
        || SystemsLean.JudgeBinder.hasBoundedToken side "GC_malloc" then
      throwError "spliced C contains the Lean runtime"
    if (side.splitOn "slake_lean_def_judge_binder(").length < 3 then
      throwError "judgeBinder judgment was not wired"
    IO.FS.writeFile sidePath side
    IO.println s!"WROTE {sideS} bytes={side.utf8ByteSize}"

systemsLeanEmitJudgeBinder
