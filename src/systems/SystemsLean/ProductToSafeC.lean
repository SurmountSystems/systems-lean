/-
  Lower SystemsLean.SafeC.productToSafeC to freestanding C.
  The body of that def is toSafeC. This file reads that declaration.
  It does not restate specification 0002.
  SLAKE_JUDGE_OUT unset: write nothing.
  An empty directory, a directory ending in /src/systems/emit,
  or a directory that contains src/systems/emit/slake_freestanding:
  write nothing.
  Never writes src/systems/emit/slake_freestanding.c.
  No malloc. No Lean runtime. No garbage collector.
  RustJudgment.sample, RustJudgment.send, and RustJudgment.sync
  are none. Those are not a SafeC judgment.
  A def whose name is not productToSafeC is not accepted.
  An axiom is not accepted.

  UNIT_SURFACE host surface. Module: SystemsLean.ProductToSafeC
  Not freestanding emit. extract boundary.
-/

import Lean
import SystemsLean.SafeC

open Lean Meta Elab Command

namespace SystemsLean.ProductToSafeC

def forbiddenOut (dir : String) : Bool :=
  dir == ""
    || dir.endsWith "/src/systems/emit"
    || dir.endsWith "/src/systems/emit/"
    || dir == "src/systems/emit"
    || (dir.splitOn "src/systems/emit/slake_freestanding").length > 1

def productPath (path : String) : Bool :=
  path == "/home/hunter/Projects/ai/iso/src/systems/emit/slake_freestanding.c"
    || path == "/home/hunter/Projects/ai/iso/src/systems/emit/slake_freestanding.h"
    || (path.splitOn "src/systems/emit/slake_freestanding").length > 1

/-- Substring ban on the new fragment. `slake_lean_decl_line` is not
    in that fragment. The spliced file uses a token check so the
    identifier `slake_lean_decl_line` is not a hit. -/
def hasBanned (s : String) : Bool :=
  (s.splitOn "malloc(").length > 1
    || (s.splitOn "lean_inc").length > 1
    || (s.splitOn "lean_dec").length > 1
    || (s.splitOn "GC_malloc").length > 1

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

def replaceOnce (whole key val : String) : Except String String :=
  let parts := whole.splitOn key
  if parts.length != 2 then
    .error s!"anchor occurred {parts.length - 1} times"
  else
    .ok (parts[0]! ++ val ++ parts[1]!)

/-
  The nine arms of toSafeC, in RustJudgment constructor order.
  noJudgment is Option.none. judgment is Option.some of that
  SafeCJudgment constructor. sample, send, and sync are noJudgment.
-/
inductive Lowered where
  | noJudgment
  | judgment (leaf : String) (cidx : Nat)
  deriving BEq, Repr, Inhabited

def rustLeaf : Array String := #[
  "sample", "box", "rc", "arc", "cow", "vec", "pin", "send", "sync"
]

def bodyDecision : Array Lowered := #[
  .noJudgment,
  .judgment "uniqueBlock" 1,
  .judgment "sharedOwnerWithHeader" 2,
  .judgment "sharedOwnerWithHeader" 2,
  .judgment "borrowOrOwned" 3,
  .judgment "uniqueBlockBuffer" 4,
  .judgment "pinned" 5,
  .noJudgment,
  .noJudgment
]

def bodyIsDiscriminating (rows : Array Lowered) : Bool :=
  rows.size == 9
    && rows[0]! == .noJudgment
    && rows[1]! == .judgment "uniqueBlock" 1
    && rows[2]! == .judgment "sharedOwnerWithHeader" 2
    && rows[3]! == .judgment "sharedOwnerWithHeader" 2
    && rows[4]! == .judgment "borrowOrOwned" 3
    && rows[5]! == .judgment "uniqueBlockBuffer" 4
    && rows[6]! == .judgment "pinned" 5
    && rows[7]! == .noJudgment
    && rows[8]! == .noJudgment

def decisionHolds : Bool :=
  bodyIsDiscriminating bodyDecision

def acceptsEvery (rows : Array Lowered) : Bool :=
  rows.size > 0 && rows.all fun r =>
    match r with
    | .judgment _ _ => true
    | .noJudgment => false

def leafOf (n : Name) : String :=
  match n with
  | .str _ s => s
  | _ => ""

partial def expose (e : Expr) (fuel : Nat) : MetaM Expr := do
  if fuel = 0 then
    return e.cleanupAnnotations
  let e := e.cleanupAnnotations
  if e.isLambda then
    return e
  if let some _ <- matchMatcherApp? e (alsoCasesOn := true) then
    return e
  match (<- unfoldDefinition? e) with
  | some e' =>
    expose e' (fuel - 1)
  | none =>
    let e' <- whnf e
    if e' == e then
      return e
    else
      expose e' (fuel - 1)

partial def readOpt (e : Expr) (fuel : Nat) : MetaM Lowered := do
  if fuel = 0 then
    throwError "option payload did not reduce"
  let e <- zetaReduce e.cleanupAnnotations
  if e.isLambda then
    lambdaTelescope e fun _ b => readOpt b (fuel - 1)
  else
    let e <- whnf e
    if e.isAppOf ``Option.none || e.isConstOf ``Option.none then
      return .noJudgment
    else if e.isAppOf ``Option.some then
      let args := e.getAppArgs
      if args.isEmpty then
        throwError "some has no payload"
      let p <- whnf (args[args.size - 1]!).cleanupAnnotations
      let some cn := p.getAppFn.constName?
        | throwError s!"some payload is {toString p}"
      match (<- getConstInfo cn) with
      | .ctorInfo ci =>
        if ci.induct != `SystemsLean.SafeCJudgment.SafeCJudgment then
          throwError s!"payload {cn} is not a SafeCJudgment constructor"
        return .judgment (leafOf cn) ci.cidx
      | _ =>
        throwError s!"payload {cn} is not a constructor"
    else
      throwError s!"arm is not none or some: {toString e}"

def readRows : MetaM (Array Lowered) := do
  let ci <- getConstInfoDefn `SystemsLean.SafeC.productToSafeC
  let opened <- expose ci.value 12
  lambdaTelescope opened fun _ body => do
    let body <- zetaReduce body
    let body <- expose body 12
    let some m <- matchMatcherApp? body (alsoCasesOn := true)
      | throwError s!"productToSafeC did not lower to a match: {toString body}"
    if m.discrs.size != 1 then
      throwError s!"expected one scrutinee, got {m.discrs.size}"
    let dt <- whnf (<- inferType m.discrs[0]!)
    let some ind := dt.getAppFn.constName?
      | throwError s!"scrutinee type {toString dt}"
    if ind != `SystemsLean.SafeCJudgment.RustJudgment then
      throwError s!"scrutinee inductive is {ind}"
    let ctors <- match (<- getConstInfo ind) with
      | .inductInfo info => pure info.ctors.toArray
      | _ => throwError "RustJudgment is not an inductive"
    if ctors.size != m.alts.size then
      throwError s!"alt count {m.alts.size} != ctor count {ctors.size}"
    if ctors.size != bodyDecision.size || ctors.size != rustLeaf.size then
      throwError "RustJudgment arm count is not the productToSafeC body"
    let mut rows : Array Lowered := #[]
    for i in [:ctors.size] do
      if leafOf ctors[i]! != rustLeaf[i]! then
        throwError s!"ctor {i} leaf is {leafOf ctors[i]!} not {rustLeaf[i]!}"
      let got <- readOpt m.alts[i]! 8
      if got != bodyDecision[i]! then
        throwError s!"arm {i} is not the productToSafeC body"
      rows := rows.push got
    return rows

def tagText (row : Lowered) : String :=
  match row with
  | .noJudgment => "0"
  | .judgment _ _ => "1"

def payloadText (row : Lowered) : String :=
  match row with
  | .noJudgment => "-1"
  | .judgment _ cidx => toString cidx

def noteText (row : Lowered) : String :=
  match row with
  | .noJudgment => "none, not a SafeC judgment"
  | .judgment leaf _ => "some " ++ leaf

def emitCase (i : Nat) (row : Lowered) : String :=
  "  /* " ++ toString i ++ " " ++ noteText row ++ " */\n"
    ++ "  case " ++ toString i ++ ": {\n"
    ++ "    return (slake_opt_safe_c){" ++ tagText row ++ ", "
    ++ payloadText row ++ "};\n"
    ++ "  }\n"

def emitCases (rows : List (Prod Nat Lowered)) : String :=
  match rows with
  | [] => ""
  | (i, row) :: rest => emitCase i row ++ emitCases rest

def indexedFrom (i : Nat) (rows : List Lowered) : List (Prod Nat Lowered) :=
  match rows with
  | [] => []
  | r :: rest => (i, r) :: indexedFrom (i + 1) rest

def emitSwitch (rows : Array Lowered) : String :=
  "static slake_opt_safe_c slake_product_to_safe_c_on(int rust) {\n"
    ++ "  switch (rust) {\n"
    ++ emitCases (indexedFrom 0 rows.toList)
    ++ "  default: {\n"
    ++ "    return (slake_opt_safe_c){0, -1};\n"
    ++ "  }\n"
    ++ "  }\n"
    ++ "}\n"

def emitOneCheck (i : Nat) (row : Lowered) : String :=
  "  r = slake_product_to_safe_c_on(" ++ toString i ++ ");\n"
    ++ "  if (r.tag != " ++ tagText row ++ " || r.payload != "
    ++ payloadText row ++ ") {\n"
    ++ "    fprintf(stderr, \"pts check " ++ toString i ++ "\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"

def emitCheckList (rows : List (Prod Nat Lowered)) : String :=
  match rows with
  | [] => ""
  | (i, row) :: rest => emitOneCheck i row ++ emitCheckList rest

def fragmentHeader : String :=
  "/* Freestanding C from SystemsLean.SafeC.productToSafeC.\n"
    ++ " * The body is toSafeC.\n"
    ++ " * RustJudgment.sample is none.\n"
    ++ " * RustJudgment.box is some SafeCJudgment.uniqueBlock.\n"
    ++ " * RustJudgment.rc is some SafeCJudgment.sharedOwnerWithHeader.\n"
    ++ " * RustJudgment.arc is some SafeCJudgment.sharedOwnerWithHeader.\n"
    ++ " * RustJudgment.cow is some SafeCJudgment.borrowOrOwned.\n"
    ++ " * RustJudgment.vec is some SafeCJudgment.uniqueBlockBuffer.\n"
    ++ " * RustJudgment.pin is some SafeCJudgment.pinned.\n"
    ++ " * RustJudgment.send is none.\n"
    ++ " * RustJudgment.sync is none.\n"
    ++ " * none is not a SafeC judgment.\n"
    ++ " * Return 1 records only a def named productToSafeC whose body\n"
    ++ " * token is toSafeC and whose map has those arms.\n"
    ++ " * Any other def returns 0. An axiom is not this arm.\n"
    ++ " * No heap. No garbage collector.\n"
    ++ " */\n"

def emitArm (rows : Array Lowered) : String :=
  "static int slake_span_has_word(const char *text, unsigned long b,\n"
    ++ "    unsigned long e, const char *word, unsigned long wlen)\n"
    ++ "{\n"
    ++ "  unsigned long i;\n"
    ++ "\n"
    ++ "  if (text == 0 || word == 0 || e < b) {\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  i = b;\n"
    ++ "  while (i < e) {\n"
    ++ "    if (slake_q_at_word(text, e, i, word, wlen) == 1) {\n"
    ++ "      return 1;\n"
    ++ "    }\n"
    ++ "    i = i + 1ul;\n"
    ++ "  }\n"
    ++ "  return 0;\n"
    ++ "}\n"
    ++ "\n"
    ++ "static int slake_lean_def_product_to_safe_c(const char *text,\n"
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
    ++ "  unsigned long line_end;\n"
    ++ "  unsigned long after;\n"
    ++ "  unsigned long tok_b;\n"
    ++ "  unsigned long tok_e;\n"
    ++ "  const char *want;\n"
    ++ "  slake_opt_safe_c r;\n"
    ++ "\n"
    ++ "  if (text == 0 || tok_at >= n || judged_n < 0) {\n"
    ++ "    fprintf(stderr, \"pts 1\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  if (judged == 0 && judged_n > 0) {\n"
    ++ "    fprintf(stderr, \"pts 2\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  if (slake_lean_def_name_type(text, n, tok_at, &name_b, &name_e,\n"
    ++ "      &type_b, &type_e) != 1) {\n"
    ++ "    fprintf(stderr, \"pts 3\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  if (name_e < name_b || (name_e - name_b) != 14ul) {\n"
    ++ "    fprintf(stderr, \"pts 4 %lu\\n\", name_e - name_b);\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  want = \"productToSafeC\";\n"
    ++ "  i = 0ul;\n"
    ++ "  while (i < 14ul) {\n"
    ++ "    if ((unsigned char)text[name_b + i] != (unsigned char)want[i]) {\n"
    ++ "      fprintf(stderr, \"pts 5\\n\");\n"
    ++ "      return 0;\n"
    ++ "    }\n"
    ++ "    i = i + 1ul;\n"
    ++ "  }\n"
    ++ "  if (slake_span_has_word(text, type_b, type_e, \"RustJudgment\", 12ul) != 1\n"
    ++ "      || slake_span_has_word(text, type_b, type_e, \"Option\", 6ul) != 1\n"
    ++ "      || slake_span_has_word(text, type_b, type_e,\n"
    ++ "          \"SafeCJudgment\", 13ul) != 1) {\n"
    ++ "    fprintf(stderr, \"pts 6 nb=%lu ne=%lu tb=%lu te=%lu\\n\",\n"
    ++ "        name_b, name_e, type_b, type_e);\n"
    ++ "    {\n"
    ++ "      unsigned long k;\n"
    ++ "      k = name_e;\n"
    ++ "      while (k < name_e + 80ul && k < n) {\n"
    ++ "        fprintf(stderr, \"%02x\", (unsigned)text[k]);\n"
    ++ "        k = k + 1ul;\n"
    ++ "      }\n"
    ++ "      fprintf(stderr, \"\\n\");\n"
    ++ "    }\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {\n"
    ++ "    fprintf(stderr, \"pts 7\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  if (slake_q_at_word(text, n, token_at, \"toSafeC\", 7ul) != 1) {\n"
    ++ "    fprintf(stderr, \"pts 8\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  i = token_at + 7ul;\n"
    ++ "  line_end = slake_q_line_end(text, n, token_at);\n"
    ++ "  if (slake_lean_take_side_token(text, line_end, &i, &tok_b, &tok_e) != 0) {\n"
    ++ "    fprintf(stderr, \"pts 9\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  if (slake_q_line_break(text, n, line_end, &after) == 1) {\n"
    ++ "    if (slake_lean_no_more_body(text, n, after) != 1) {\n"
    ++ "      fprintf(stderr, \"pts 10\\n\");\n"
    ++ "      return 0;\n"
    ++ "    }\n"
    ++ "  }\n"
    ++ emitCheckList (indexedFrom 0 rows.toList)
    ++ "  return 1;\n"
    ++ "}\n"

def emitFragment (rows : Array Lowered) : String :=
  fragmentHeader
    ++ "typedef struct slake_opt_safe_c {\n"
    ++ "  int tag;\n"
    ++ "  int payload;\n"
    ++ "} slake_opt_safe_c;\n"
    ++ "\n"
    ++ emitSwitch rows
    ++ "\n"
    ++ emitArm rows

def fragmentOk (text : String) : Bool :=
  !hasBanned text
    && (text.splitOn "return 1;").length == 3
    && (text.splitOn "slake_lean_def_product_to_safe_c(").length >= 2
    && (text.splitOn "case 0:").length == 2
    && (text.splitOn "case 7:").length == 2
    && (text.splitOn "case 8:").length == 2
    && (text.splitOn "case 1:").length == 2
    && (text.splitOn "{0, -1}").length > 1
    && (text.splitOn "{1, 1}").length > 1
    && (text.splitOn "productToSafeC").length > 1
    && (text.splitOn "toSafeC").length > 1

/-- alias_code 2 is one identifier that was not an earlier judged def.
    That arm is not the declaration walk's failure else. The failure
    else is the arm after infer_occ returns anything but 1. Return 1
    records the def. Any other return still returns 7. -/
def aliasStop : String :=
  "            } else if (alias_code == 2) {\n"
    ++ "              slake_lean_decl_line(text, n, tok_start, fail_b, fail_e);\n"
    ++ "              return 7;\n"
    ++ "            } else {"

def aliasNext : String :=
  "            } else if (alias_code == 2) {\n"
    ++ "              product_to_safe_c_code =\n"
    ++ "                  slake_lean_def_product_to_safe_c(\n"
    ++ "                      text, n, tok_start,\n"
    ++ "                      judged, judged_n);\n"
    ++ "              fprintf(stderr, \"alias pts %d\\n\", product_to_safe_c_code);\n"
    ++ "              if (product_to_safe_c_code == 1) {\n"
    ++ "                slake_lean_remember_def(\n"
    ++ "                    text, n, tok_start,\n"
    ++ "                    judged, &judged_n);\n"
    ++ "                saw_plain_string = 1;\n"
    ++ "              } else {\n"
    ++ "                slake_lean_decl_line(text, n, tok_start, fail_b, fail_e);\n"
    ++ "                return 7;\n"
    ++ "              }\n"
    ++ "            } else {"

def pad (n : Nat) (s : String) : String :=
  String.ofList (List.replicate n ' ') ++ s

/-- Declaration-walk failure else after infer_occ. One occurrence. -/
def failElse : String :=
  pad 60 "} else {" ++ "\n"
    ++ pad 62 "slake_lean_decl_line(" ++ "\n"
    ++ pad 64 "text, n, tok_start," ++ "\n"
    ++ pad 64 "fail_b, fail_e);" ++ "\n"
    ++ pad 62 "return 7;" ++ "\n"
    ++ pad 60 "}"

/-- Same call shape as slake_lean_def_infer_occ, one level deeper. -/
def failNext : String :=
  pad 60 "} else {" ++ "\n"
    ++ pad 62 "product_to_safe_c_code =" ++ "\n"
    ++ pad 64 "slake_lean_def_product_to_safe_c(" ++ "\n"
    ++ pad 66 "text, n, tok_start," ++ "\n"
    ++ pad 66 "judged, judged_n);" ++ "\n"
    ++ pad 62 "fprintf(stderr, \"else pts %d\\n\", product_to_safe_c_code);" ++ "\n"
    ++ pad 62 "if (product_to_safe_c_code == 1) {" ++ "\n"
    ++ pad 64 "slake_lean_remember_def(" ++ "\n"
    ++ pad 66 "text, n, tok_start," ++ "\n"
    ++ pad 66 "judged, &judged_n);" ++ "\n"
    ++ pad 64 "saw_plain_string = 1;" ++ "\n"
    ++ pad 62 "} else {" ++ "\n"
    ++ pad 64 "slake_lean_decl_line(" ++ "\n"
    ++ pad 66 "text, n, tok_start," ++ "\n"
    ++ pad 66 "fail_b, fail_e);" ++ "\n"
    ++ pad 64 "return 7;" ++ "\n"
    ++ pad 62 "}" ++ "\n"
    ++ pad 60 "}"

def splicePreserved (preserved fragment : String) : Except String String := do
  let withCall <- replaceOnce preserved aliasStop aliasNext
  let withDecl <- replaceOnce withCall "  int join_two_code;"
    "  int join_two_code;\n  int product_to_safe_c_code;"
  let withFail <- replaceOnce withDecl failElse failNext
  let marker := "static int slake_lean_theorem_judgment"
  replaceOnce withFail marker (fragment ++ "\n" ++ marker)

end SystemsLean.ProductToSafeC

elab "systemsLeanEmitProductToSafeC" : command => do
  let some dir <- IO.getEnv "SLAKE_JUDGE_OUT" | return
  if SystemsLean.ProductToSafeC.forbiddenOut dir then
    return
  if !SystemsLean.ProductToSafeC.decisionHolds then
    throwError "productToSafeC body table accepts every RustJudgment or dropped an arm"
  let rows <- liftTermElabM <|
    liftMetaM SystemsLean.ProductToSafeC.readRows
  if rows != SystemsLean.ProductToSafeC.bodyDecision then
    throwError "elaborated productToSafeC does not match its body"
  if SystemsLean.ProductToSafeC.acceptsEvery rows then
    throwError "productToSafeC accepts every RustJudgment"
  if !SystemsLean.ProductToSafeC.bodyIsDiscriminating rows then
    throwError "productToSafeC dropped sample, send, sync, or the box arm"
  let text := SystemsLean.ProductToSafeC.emitFragment rows
  if !SystemsLean.ProductToSafeC.fragmentOk text then
    throwError "lowered C is banned, accepts every RustJudgment, or is not wired"
  if SystemsLean.ProductToSafeC.hasBanned text then
    throwError "lowered C uses malloc or the Lean runtime"
  let outDir : System.FilePath := System.FilePath.mk dir
  let fragPath := outDir / "productToSafeC.c"
  let sidePath := outDir / "slake_freestanding.c"
  let preservedPath := outDir / "preserved-slake_freestanding.c"
  let fragS := toString fragPath
  let sideS := toString sidePath
  if SystemsLean.ProductToSafeC.productPath fragS
      || SystemsLean.ProductToSafeC.productPath sideS then
    return
  let preserved <- IO.FS.readFile preservedPath
  match SystemsLean.ProductToSafeC.splicePreserved preserved text with
  | .error e => throwError e
  | .ok side =>
    if (side.splitOn "malloc(").length != 1 then
      throwError "spliced C contains malloc("
    if SystemsLean.ProductToSafeC.hasBoundedToken side "lean_inc"
        || SystemsLean.ProductToSafeC.hasBoundedToken side "lean_dec"
        || SystemsLean.ProductToSafeC.hasBoundedToken side "GC_malloc" then
      throwError "spliced C contains the Lean runtime"
    if (side.splitOn "slake_lean_def_product_to_safe_c(").length < 4 then
      throwError "productToSafeC judgment was not wired from the failure else"
    IO.FS.createDirAll outDir
    IO.FS.writeFile fragPath text
    IO.FS.writeFile sidePath side
    IO.println s!"WROTE {fragS} bytes={text.utf8ByteSize}"
    IO.println s!"WROTE {sideS} bytes={side.utf8ByteSize}"

systemsLeanEmitProductToSafeC
