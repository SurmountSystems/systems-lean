/-
  Quantifier of product Lean sources. One decision function: classifyText.
  quantify reads each .lean file under the three product trees and passes
  that text to classifyText. It does not keep a second verdict table.

  A text is useful only when it is code or a proof toward one of:
  quantitative multiplicities 0, 1, and omega (1 is exactly once or at most once);
  freestanding emit with no managed runtime and no garbage collection;
  Slake typechecking the sources it is built from, including theorems;
  the Safe judgments.
  Comment-only text, a sorry body, and a status sentence or status bool
  are not useful.

  checkQuantitativeGrade returns String. That String is not a proof of
  clause 3.5 of /home/hunter/Projects/surmount/specs/0002_Systems_Lean.lean.
  A mention of that String grade does not establish exactly-once or at-most-once.

  Invariant: useful + notUseful = considered.
  Every considered file is useful or not useful, never both, never neither.

  This file is counted by the same classifyText rule as every other .lean file.
  The reject fixtures below are string literals, so this source is not a sorry
  proof and does not call the String grade.

  SPDX: Unlicense

  UNIT_SURFACE host surface. Module: SystemsLean.MissionUseful
  Not freestanding emit. EDGE-PROP.
-/

namespace SystemsLean.MissionUseful

def gradeFnName : String := "checkQuantitativeGrade"
def sorryName : String := "sorry"
def mult0Name : String := "mult0"
def mult1Name : String := "mult1"
def multOmegaName : String := "multOmega"
def mult0Cap : String := "Mult0"
def mult1Cap : String := "Mult1"
def multOmegaCap : String := "MultOmega"
def leanIncName : String := "lean_inc"
def leanDecName : String := "lean_dec"
def leanAllocName : String := "lean_alloc_object"
def leanObjectName : String := "lean_object"
def leanCtorGetName : String := "lean_ctor_get"
def mallocName : String := "malloc"
def slakeAllocName : String := "slake_alloc"
def allocateName : String := "allocate"
def freeName : String := "free"
def slakeFreeName : String := "slake_free"

inductive Tok where
  | ident (s : String)
  | str (s : String)
  | num (s : String)
  | sym (s : String)
  deriving Repr, DecidableEq, Inhabited

inductive Scan where
  | code
  | seenDash
  | seenSlash
  | seenColon
  | seenEq
  | seenLt
  | line
  | block (depth : Nat)
  | blockDash (depth : Nat)
  | blockSlash (depth : Nat)
  | str (rev : List Char)
  | strEsc (rev : List Char)
  | ident (rev : List Char)
  | num (rev : List Char) (hex : Bool)
  | charBody
  | charEsc
  | charEnd
  deriving Inhabited

def isWs (c : Char) : Bool :=
  c == ' ' || c == '\t' || c == '\n' || c == '\r'

def isIdentStart (c : Char) : Bool :=
  c.isAlpha || c == '_' || c == '?'

def isIdentCont (c : Char) : Bool :=
  isIdentStart c || c.isDigit || c == '\'' || c == '?'

def isHexDigit (c : Char) : Bool :=
  c.isDigit || ('a' <= c && c <= 'f') || ('A' <= c && c <= 'F')

def isLAngle (c : Char) : Bool := c.val == UInt32.ofNat 0x27E8
def isRAngle (c : Char) : Bool := c.val == UInt32.ofNat 0x27E9
def isLInst (c : Char) : Bool := c.val == UInt32.ofNat 0x2983
def isRInst (c : Char) : Bool := c.val == UInt32.ofNat 0x2984

def eat (c : Char) (acc : List Tok) : Prod Scan (List Tok) :=
  if isWs c then (.code, acc)
  else if c == '-' then (.seenDash, acc)
  else if c == '/' then (.seenSlash, acc)
  else if c == ':' then (.seenColon, acc)
  else if c == '=' then (.seenEq, acc)
  else if c == '<' then (.seenLt, acc)
  else if c == '"' then (.str [], acc)
  else if c == '\'' then (.charBody, acc)
  else if isIdentStart c then (.ident [c], acc)
  else if c.isDigit then (.num [c] false, acc)
  else if isLAngle c then (.code, .sym "langle" :: acc)
  else if isRAngle c then (.code, .sym "rangle" :: acc)
  else if isLInst c then (.code, .sym "linst" :: acc)
  else if isRInst c then (.code, .sym "rinst" :: acc)
  else (.code, .sym (String.singleton c) :: acc)

def closeScan (mode : Scan) (acc : List Tok) : List Tok :=
  match mode with
  | .ident rev => (.ident (String.ofList rev.reverse) :: acc).reverse
  | .num rev _ => (.num (String.ofList rev.reverse) :: acc).reverse
  | .str rev => (.str (String.ofList rev.reverse) :: acc).reverse
  | .strEsc rev => (.str (String.ofList rev.reverse) :: acc).reverse
  | .seenDash => (.sym "-" :: acc).reverse
  | .seenSlash => (.sym "/" :: acc).reverse
  | .seenColon => (.sym ":" :: acc).reverse
  | .seenEq => (.sym "=" :: acc).reverse
  | .seenLt => (.sym "<" :: acc).reverse
  | _ => acc.reverse

def tokenize (cs : List Char) (acc : List Tok) (mode : Scan) : List Tok :=
  match cs with
  | [] => closeScan mode acc
  | c :: rest =>
    match mode with
    | .code =>
      let (mode', acc') := eat c acc
      tokenize rest acc' mode'
    | .seenDash =>
      if c == '-' then tokenize rest acc .line
      else if c == '>' then tokenize rest (.sym "->" :: acc) .code
      else
        let (mode', acc') := eat c (.sym "-" :: acc)
        tokenize rest acc' mode'
    | .seenSlash =>
      if c == '-' then tokenize rest acc (.block 1)
      else
        let (mode', acc') := eat c (.sym "/" :: acc)
        tokenize rest acc' mode'
    | .seenColon =>
      if c == '=' then tokenize rest (.sym ":=" :: acc) .code
      else
        let (mode', acc') := eat c (.sym ":" :: acc)
        tokenize rest acc' mode'
    | .seenEq =>
      if c == '>' then tokenize rest (.sym "=>" :: acc) .code
      else if c == '=' then tokenize rest (.sym "==" :: acc) .code
      else
        let (mode', acc') := eat c (.sym "=" :: acc)
        tokenize rest acc' mode'
    | .seenLt =>
      if c == '-' then tokenize rest (.sym "<-" :: acc) .code
      else if c == '=' then tokenize rest (.sym "<=" :: acc) .code
      else
        let (mode', acc') := eat c (.sym "<" :: acc)
        tokenize rest acc' mode'
    | .line =>
      if c == '\n' then tokenize rest acc .code
      else tokenize rest acc .line
    | .block depth =>
      if c == '-' then tokenize rest acc (.blockDash depth)
      else if c == '/' then tokenize rest acc (.blockSlash depth)
      else tokenize rest acc (.block depth)
    | .blockDash depth =>
      if c == '/' then
        if depth == 1 then tokenize rest acc .code
        else tokenize rest acc (.block (depth - 1))
      else if c == '-' then tokenize rest acc (.blockDash depth)
      else tokenize rest acc (.block depth)
    | .blockSlash depth =>
      if c == '-' then tokenize rest acc (.block (depth + 1))
      else if c == '/' then tokenize rest acc (.blockSlash depth)
      else tokenize rest acc (.block depth)
    | .str rev =>
      if c == '"' then tokenize rest (.str (String.ofList rev.reverse) :: acc) .code
      else if c == '\\' then tokenize rest acc (.strEsc rev)
      else tokenize rest acc (.str (c :: rev))
    | .strEsc rev =>
      tokenize rest acc (.str (c :: rev))
    | .ident rev =>
      if isIdentCont c then tokenize rest acc (.ident (c :: rev))
      else
        let acc' := .ident (String.ofList rev.reverse) :: acc
        let (mode', acc'') := eat c acc'
        tokenize rest acc'' mode'
    | .num rev false =>
      if c.isDigit then tokenize rest acc (.num (c :: rev) false)
      else if rev == ['0'] && (c == 'x' || c == 'X') then
        tokenize rest acc (.num (c :: rev) true)
      else
        let acc' := .num (String.ofList rev.reverse) :: acc
        let (mode', acc'') := eat c acc'
        tokenize rest acc'' mode'
    | .num rev true =>
      if isHexDigit c then tokenize rest acc (.num (c :: rev) true)
      else
        let acc' := .num (String.ofList rev.reverse) :: acc
        let (mode', acc'') := eat c acc'
        tokenize rest acc'' mode'
    | .charBody =>
      if c == '\\' then tokenize rest acc .charEsc
      else tokenize rest acc .charEnd
    | .charEsc =>
      tokenize rest acc .charEnd
    | .charEnd =>
      let acc' := if c == '\'' then .sym "char" :: acc else .sym "char" :: acc
      if c == '\'' then tokenize rest acc' .code
      else
        let (mode', acc'') := eat c acc'
        tokenize rest acc'' mode'
  termination_by cs.length

def hasId (ts : List Tok) (name : String) : Bool :=
  ts.any fun t =>
    match t with
    | .ident s => s == name
    | _ => false

def addDepth (d : Nat) (t : Tok) : Nat :=
  match t with
  | .sym "(" | .sym "[" | .sym "{" | .sym "langle" | .sym "linst" => d + 1
  | .sym ")" | .sym "]" | .sym "}" | .sym "rangle" | .sym "rinst" =>
    if d == 0 then 0 else d - 1
  | _ => d

structure Decl where
  kind : String
  name : String
  toks : List Tok
  deriving Repr, DecidableEq

def isDeclKind (s : String) : Bool :=
  s == "theorem" || s == "lemma" || s == "def" || s == "example"
    || s == "instance" || s == "abbrev" || s == "opaque" || s == "axiom"
    || s == "inductive" || s == "structure" || s == "class"

def isModifier (s : String) : Bool :=
  s == "private" || s == "protected" || s == "public" || s == "noncomputable"
    || s == "partial" || s == "unsafe" || s == "meta" || s == "scoped"
    || s == "local"

def isHeader (s : String) : Bool :=
  s == "import" || s == "open" || s == "export" || s == "namespace"
    || s == "section" || s == "end" || s == "variable" || s == "universe"
    || s == "set_option" || s == "prelude" || s == "include" || s == "omit"
    || s == "notation" || s == "infix" || s == "infixl" || s == "infixr"
    || s == "prefix" || s == "syntax" || s == "macro" || s == "macro_rules"
    || s == "elab" || s == "elab_rules" || s == "initialize"

def isCodeKind (k : String) : Bool :=
  k == "def" || k == "theorem" || k == "lemma" || k == "abbrev"
    || k == "opaque" || k == "example" || k == "instance"

def declNameOf (ts : List Tok) : String :=
  match ts with
  | .ident n :: .sym "." :: rest =>
    let later := declNameOf rest
    if later == "" || later == "_" then n else later
  | .ident n :: _ => n
  | _ => "_"

def readDecl (toks : List Tok) : Option Decl :=
  let rec find : List Tok -> Option Decl
    | [] => none
    | .ident s :: rest =>
      if isDeclKind s then
        some { kind := s, name := declNameOf rest, toks := toks }
      else find rest
    | _ :: rest => find rest
  find toks

inductive PMode where
  | scan
  | skipNames
  | skipCount (n : Nat)
  | skipGroup
  deriving Inhabited

def pushDecl (acc : List Decl) (revToks : List Tok) : List Decl :=
  match readDecl revToks.reverse with
  | some d => d :: acc
  | none => acc

structure Pst where
  depth : Nat
  phase : PMode
  held : Option Tok
  cur : List Tok
  inDecl : Bool
  acc : List Decl

def headerPhase (s : String) : PMode :=
  if s == "variable" then .skipGroup else .skipNames

def scanHandle (t : Tok) (p : Pst) : Pst :=
  let atZero := p.depth == 0
  match t with
  | .ident s =>
    if atZero && isModifier s then
      let acc := if p.inDecl then pushDecl p.acc p.cur else p.acc
      { p with held := some t, cur := [], inDecl := false, acc := acc }
    else if atZero && isDeclKind s then
      let acc := if p.inDecl then pushDecl p.acc p.cur else p.acc
      let cur :=
        match p.held with
        | some h => [t, h]
        | none => [t]
      { p with held := none, cur := cur, inDecl := true, acc := acc }
    else if atZero && isHeader s then
      let acc := if p.inDecl then pushDecl p.acc p.cur else p.acc
      { p with
        held := none
        cur := []
        inDecl := false
        acc := acc
        phase := headerPhase s }
    else if p.inDecl then
      { p with cur := t :: p.cur, depth := addDepth p.depth t, held := none }
    else
      { p with depth := addDepth p.depth t, held := none }
  | _ =>
    if p.inDecl then
      { p with cur := t :: p.cur, depth := addDepth p.depth t }
    else
      { p with depth := addDepth p.depth t, held := none }

def advance (t : Tok) (p : Pst) : Pst :=
  match p.phase with
  | .skipNames =>
    match t with
    | .sym "." => p
    | .ident s =>
      if isDeclKind s || isHeader s || isModifier s then
        scanHandle t { p with phase := .scan }
      else p
    | _ => scanHandle t { p with phase := .scan }
  | .skipCount 0 =>
    scanHandle t { p with phase := .scan }
  | .skipCount n =>
    match t with
    | .ident s =>
      if isDeclKind s || isHeader s then
        scanHandle t { p with phase := .scan }
      else { p with phase := .skipCount (n - 1), depth := addDepth p.depth t }
    | _ =>
      { p with phase := .skipCount (n - 1), depth := addDepth p.depth t }
  | .skipGroup =>
    if p.depth == 0 then
      match t with
      | .sym "(" | .sym "[" | .sym "{" | .sym "langle" | .sym "linst" =>
        { p with depth := addDepth p.depth t }
      | _ => scanHandle t { p with phase := .scan }
    else
      { p with depth := addDepth p.depth t }
  | .scan => scanHandle t p

def parseDecls (ts : List Tok) : List Decl :=
  let rec go (ts : List Tok) (p : Pst) : List Decl :=
    match ts with
    | [] =>
      let acc := if p.inDecl then pushDecl p.acc p.cur else p.acc
      acc.reverse
    | t :: rest => go rest (advance t p)
  go ts { depth := 0, phase := .scan, held := none, cur := [], inDecl := false, acc := [] }

def signatureToks (ts : List Tok) : List Tok :=
  let rec go (ts : List Tok) (depth : Nat) (acc : List Tok) : List Tok :=
    match ts with
    | [] => acc.reverse
    | t :: rest =>
      if depth == 0 then
        match t with
        | .sym ":=" => acc.reverse
        | .sym "|" => acc.reverse
        | .ident "where" => acc.reverse
        | _ => go rest (addDepth depth t) (t :: acc)
      else go rest (addDepth depth t) (t :: acc)
  go ts 0 []

def resultToks (ts : List Tok) : List Tok :=
  let sig := signatureToks ts
  let rec lastColon (ts : List Tok) (depth : Nat) (acc : List Tok) : List Tok :=
    match ts with
    | [] => acc.reverse
    | t :: rest =>
      if depth == 0 then
        match t with
        | .sym ":" => lastColon rest depth []
        | _ => lastColon rest (addDepth depth t) (t :: acc)
      else lastColon rest (addDepth depth t) acc
  lastColon sig 0 []

def lastIdents (ts : List Tok) : List String :=
  let rec afterArrow (ts : List Tok) (depth : Nat) (acc : List Tok) : List Tok :=
    match ts with
    | [] => acc.reverse
    | t :: rest =>
      if depth == 0 && t == .sym "->" then afterArrow rest depth []
      else afterArrow rest (addDepth depth t) (t :: acc)
  (afterArrow ts 0 []).filterMap fun t =>
    match t with
    | .ident s => some s
    | _ => none

def isStringResult (ts : List Tok) : Bool :=
  match (lastIdents (resultToks ts)).getLast? with
  | some "String" => true
  | _ => false

def isBoolResult (ts : List Tok) : Bool :=
  match (lastIdents (resultToks ts)).getLast? with
  | some "Bool" => true
  | _ => false

def isNatResult (ts : List Tok) : Bool :=
  match (lastIdents (resultToks ts)).getLast? with
  | some "Nat" => true
  | _ => false

def bodyToks (ts : List Tok) : List Tok :=
  let rec go (ts : List Tok) (depth : Nat) : List Tok :=
    match ts with
    | [] => []
    | t :: rest =>
      if depth == 0 && t == .sym ":=" then rest
      else go rest (addDepth depth t)
  go ts 0

def calmTok (t : Tok) : Bool :=
  match t with
  | .ident _ => true
  | .str _ => true
  | .num _ => true
  | .sym s =>
    s == "++" || s == "&&" || s == "||" || s == "!" || s == "="
      || s == "==" || s == "(" || s == ")" || s == "." || s == ":"
      || s == "," || s == "<" || s == ">" || s == "<=" || s == "!="
      || s == "-" || s == "+" || s == "*"

def calmList (ts : List Tok) : Bool :=
  ts.all calmTok && ts.all fun t =>
    match t with
    | .sym "|" => false
    | .sym "=>" => false
    | .sym "->" => false
    | .sym "<-" => false
    | .ident "fun" => false
    | .ident "match" => false
    | .ident "do" => false
    | .ident "let" => false
    | .ident "if" => false
    | .ident "by" => false
    | .ident "have" => false
    | .ident "where" => false
    | _ => true

def shortProof (body : List Tok) : Bool :=
  match body with
  | [.ident "rfl"] => true
  | [.ident "decide"] => true
  | [.ident "by", .ident "decide"] => true
  | [.ident "by", .ident "native_decide"] => true
  | [.ident "by", .ident "rfl"] => true
  | [.ident "by", .ident "simp"] => true
  | _ => false

def provesStatusBool (ts : List Tok) : Bool :=
  let rec go : List Tok -> Bool
    | [] => false
    | .sym "=" :: .ident b :: _ => b == "true" || b == "false"
    | .sym "==" :: .ident b :: _ => b == "true" || b == "false"
    | _ :: rest => go rest
  go ts

def statusShape (d : Decl) : Bool :=
  let body := bodyToks d.toks
  if d.kind == "theorem" || d.kind == "lemma" then
    shortProof body && provesStatusBool d.toks
  else if d.kind == "def" || d.kind == "abbrev" || d.kind == "opaque" || d.kind == "example" then
    if body == [] then false
    else if !calmList body then false
    else if isBoolResult d.toks || isStringResult d.toks then true
    else if isNatResult d.toks then
      match body with
      | [.num _] => true
      | _ => false
    else false
  else false

def hasBar (ts : List Tok) : Bool :=
  ts.any fun t =>
    match t with
    | .sym "|" => true
    | _ => false

def gradeHits (ts : List Tok) : Nat :=
  (if hasId ts mult0Name || hasId ts mult0Cap then 1 else 0)
    + (if hasId ts mult1Name || hasId ts mult1Cap then 1 else 0)
    + (if hasId ts multOmegaName || hasId ts multOmegaCap then 1 else 0)

structure Arm where
  pat : List Tok
  body : List Tok
  deriving Repr, DecidableEq

def takePat (ts : List Tok) (acc : List Tok) : Prod (List Tok) (List Tok) :=
  match ts with
  | [] => (acc.reverse, [])
  | t :: rest =>
    if t == .sym "=>" then (acc.reverse, t :: rest)
    else takePat rest (t :: acc)

def takeBody (ts : List Tok) (depth : Nat) (acc : List Tok) : Prod (List Tok) (List Tok) :=
  match ts with
  | [] => (acc.reverse, [])
  | .sym "|" :: rest =>
    if depth == 0 then (acc.reverse, .sym "|" :: rest)
    else takeBody rest (addDepth depth (.sym "|")) (.sym "|" :: acc)
  | t :: rest => takeBody rest (addDepth depth t) (t :: acc)

def collectArms (ts : List Tok) : List Arm :=
  /- takeBody's leftover is not a subterm of ts. It is a strict suffix of rest,
     so this drops that many heads. Every call is on the tail rest. -/
  let rec go (ts : List Tok) (depth : Nat) (acc : List Arm) (skip : Nat) : List Arm :=
    match ts with
    | [] => acc.reverse
    | t :: rest =>
      if skip != 0 then
        go rest depth acc (skip - 1)
      else
        match t with
        | .sym "|" =>
          if depth == 0 then
            let (pat, after) := takePat rest []
            match after with
            | .sym "=>" :: more =>
              let (body, rest') := takeBody more 0 []
              go rest 0 ({ pat := pat, body := body } :: acc)
                (rest.length - rest'.length)
            | _ => go rest depth acc 0
          else go rest (addDepth depth (.sym "|")) acc 0
        | _ => go rest (addDepth depth t) acc 0
  go ts 0 [] 0

/- Inductive constructors are `| name`, with no `=>`. -/
def ctorIdents (ts : List Tok) : List String :=
  let rec go (ts : List Tok) (depth : Nat) : List String :=
    match ts with
    | [] => []
    | .sym "|" :: .ident n :: rest =>
      if depth == 0 then n :: go rest depth else go rest depth
    | t :: rest => go rest (addDepth depth t)
  go ts 0

def patNum (a : Arm) : Option String :=
  match a.pat with
  | [.num s] => some s
  | _ => none

def patWild (a : Arm) : Bool :=
  match a.pat with
  | [.ident "_"] => true
  | [.ident _] => true
  | _ => false

def bodyHas (a : Arm) (name : String) : Bool :=
  hasId a.body name

def goalGradeCarrier (d : Decl) : Bool :=
  if d.kind != "inductive" then false
  else
    let ctors := ctorIdents d.toks
    let lower : List String := [mult0Name, mult1Name, multOmegaName]
    let upper : List String := [mult0Cap, mult1Cap, multOmegaCap]
    let same (xs ys : List String) : Bool :=
      xs.length == 3 && ys.length == 3
        && xs.all fun x => ys.any fun y => y == x
        && ys.all fun y => xs.any fun x => x == y
    same ctors lower || same ctors upper

def goalGradeMatch (d : Decl) : Bool :=
  isCodeKind d.kind && hasBar d.toks && !isStringResult d.toks &&
    (gradeHits d.toks >= 2
      || (gradeHits d.toks >= 1 && hasId d.toks "ok" && hasId d.toks "error"))

/- Exactly once: three arms, patterns 0 then 1 then a catch-all,
   and the 1 arm is not the 0 arm and not the catch-all.
   At most once: the same three patterns, 0 and 1 share a body,
   and the catch-all differs. A String result is not this judgment.
   Clause 3.5 is not the String grade. -/
def goalExactlyOnce (d : Decl) : Bool :=
  if !isCodeKind d.kind || isStringResult d.toks || isNatResult d.toks then false
  else
    match collectArms d.toks with
    | [a, b, c] =>
      patNum a == some "0" && patNum b == some "1" && patWild c
        && a.body != b.body && b.body != c.body
    | _ => false

def goalAtMostOnce (d : Decl) : Bool :=
  if !isCodeKind d.kind || isStringResult d.toks || isNatResult d.toks then false
  else
    match collectArms d.toks with
    | [a, b, c] =>
      patNum a == some "0" && patNum b == some "1" && patWild c
        && a.body == b.body && a.body != c.body
    | _ => false

/- Closed tag decode of 0, 1, and one other numeral, plus a none reject.
   That is the 0 / 1 / omega carrier, not a String grade. -/
def goalClosedTag (d : Decl) : Bool :=
  if !isCodeKind d.kind || isStringResult d.toks then false
  else
    match collectArms d.toks with
    | [a, b, c, e] =>
      match patNum a, patNum b, patNum c with
      | some "0", some "1", some n =>
        n != "0" && n != "1" && patWild e
          && bodyHas a "some" && bodyHas b "some" && bodyHas c "some"
          && bodyHas e "none"
      | _, _, _ => false
    | _ => false

def isSafeJudgmentName (s : String) : Bool :=
  if s.startsWith "Safe" then
    if s.length == 4 then true
    else
      match String.Pos.Raw.get? s (String.Pos.Raw.mk 4) with
      | some c => c.isUpper
      | none => false
  else false

def typeMentionsSafe (d : Decl) : Bool :=
  (signatureToks d.toks).any fun t =>
    match t with
    | .ident s => s != d.name && isSafeJudgmentName s
    | _ => false

def goalSafe (d : Decl) : Bool :=
  if hasId d.toks sorryName then false
  else if (d.kind == "inductive" || d.kind == "structure" || d.kind == "class")
      && isSafeJudgmentName d.name then true
  else if isCodeKind d.kind && typeMentionsSafe d && !statusShape d
      && !isStringResult d.toks then true
  else false

def mentionsManaged (d : Decl) : Bool :=
  hasId d.toks leanIncName || hasId d.toks leanDecName || hasId d.toks leanAllocName
    || hasId d.toks leanObjectName || hasId d.toks leanCtorGetName
    || d.toks.any fun t =>
      match t with
      | .str s =>
        (s.splitOn leanIncName).length > 1
          || (s.splitOn leanDecName).length > 1
          || (s.splitOn leanAllocName).length > 1
      | _ => false

def mentionsAlloc (d : Decl) : Bool :=
  hasId d.toks mallocName || hasId d.toks slakeAllocName || hasId d.toks allocateName

def mentionsFree (d : Decl) : Bool :=
  hasId d.toks freeName || hasId d.toks slakeFreeName

/- Freestanding emit is an allocate and a free in the same declaration,
   with no managed Lean runtime ident and no lean_inc text in a string.
   The words in a comment do not count; comments are already stripped. -/
def goalEmit (d : Decl) : Bool :=
  isCodeKind d.kind && !statusShape d && !isStringResult d.toks
    && mentionsAlloc d && mentionsFree d && !mentionsManaged d

def ctorPayload (d : Decl) : Bool :=
  d.toks.any fun t =>
    match t with
    | .sym "(" => true
    | _ => false

/- Source check: an inductive judgment with accept and reject, or ok and error,
   and a payload. Not a phrase match on the word typecheck. -/
def goalCheck (d : Decl) : Bool :=
  if d.kind != "inductive" && d.kind != "structure" then false
  else
    let names := ctorIdents d.toks
    let acceptReject :=
      ((names.any fun n => n == "accept") && (names.any fun m => m == "reject"))
        || ((names.any fun n => n == "ok") && (names.any fun m => m == "error"))
    acceptReject && ctorPayload d

def Decl.bodyUsesSorry (d : Decl) : Bool :=
  hasId d.toks sorryName

def Decl.mentionsGradeFn (d : Decl) : Bool :=
  hasId d.toks gradeFnName

def rawGoal (d : Decl) : Bool :=
  !d.mentionsGradeFn && !d.bodyUsesSorry &&
    (goalGradeCarrier d || goalGradeMatch d || goalExactlyOnce d || goalAtMostOnce d
      || goalClosedTag d || goalSafe d || goalEmit d || goalCheck d)

def Decl.isStatus (d : Decl) : Bool :=
  statusShape d && !rawGoal d && !d.bodyUsesSorry && !d.mentionsGradeFn

def Decl.towardGoal (d : Decl) : Bool :=
  rawGoal d

/- Reject: comments, whitespace, and a module header, with no declaration. -/
def rejectCommentOnly (ds : List Decl) : Bool :=
  ds.isEmpty

/- Reject: a declaration body uses sorry as the proof or the implementation. -/
def rejectSorry (ds : List Decl) : Bool :=
  ds.any fun d => d.bodyUsesSorry

/- Reject: every declaration is a status sentence or a status bool,
   and none is code or a proof toward the four goals. -/
def rejectStatusSentence (ds : List Decl) : Bool :=
  !rejectCommentOnly ds && !rejectSorry ds
    && !ds.any (fun d => d.towardGoal)
    && ds.all (fun d => d.isStatus)

/- Reject as a proof of clause 3.5: the String grade is present in code.
   It is not itself a proof. It does not make the text useful. -/
def rejectStringGradeAsClause35 (toks : List Tok) : Bool :=
  toks.any fun t =>
    match t with
    | .ident s => s == gradeFnName
    | _ => false

structure Verdict where
  useful : Bool
  commentOnly : Bool
  sorryBody : Bool
  statusSentence : Bool
  stringGradeIsNotClause35 : Bool
  deriving Repr, DecidableEq

def classifyText (text : String) : Verdict :=
  let toks := tokenize text.toList [] .code
  let ds := parseDecls toks
  let commentOnly := rejectCommentOnly ds
  let sorryBody := rejectSorry ds
  let statusSentence := rejectStatusSentence ds
  let stringGradeIsNotClause35 := rejectStringGradeAsClause35 toks
  let useful :=
    ds.any (fun d => d.towardGoal) && !commentOnly && !sorryBody && !statusSentence
  { useful
    commentOnly
    sorryBody
    statusSentence
    stringGradeIsNotClause35 }

def fixtureCommentOnly : String :=
  "-- only a comment\n\nnamespace Demo\nend Demo\n"

def fixtureSorry : String :=
  "theorem goal : True := sorry\n"

def fixtureStatus : String :=
  "def ready : Bool := true\n"

def fixtureStringGrade : String :=
  "def checkQuantitativeGrade (case : Unit) : String := \"grade\"\n"

def fixtureGradeCarrier : String :=
  "inductive Mult where\n  | mult0\n  | mult1\n  | multOmega\n"

def fixtureExactlyOnce : String :=
  "def checkConsume (n : Nat) : Check :=\n"
    ++ "  match n with\n"
    ++ "  | 0 => Check.drop\n"
    ++ "  | 1 => Check.ok\n"
    ++ "  | _ => Check.doubleSpend\n"

def fixtureAtMostOnce : String :=
  "def atMost (n : Nat) : Check :=\n"
    ++ "  match n with\n"
    ++ "  | 0 => Check.ok\n"
    ++ "  | 1 => Check.ok\n"
    ++ "  | _ => Check.drop\n"

def exampleCommentOnlyRejected : Bool :=
  let v := classifyText fixtureCommentOnly
  v.useful == false && v.commentOnly == true && v.sorryBody == false
    && v.statusSentence == false

def exampleSorryRejected : Bool :=
  let v := classifyText fixtureSorry
  v.useful == false && v.sorryBody == true && v.commentOnly == false

def exampleStatusRejected : Bool :=
  let v := classifyText fixtureStatus
  v.useful == false && v.statusSentence == true && v.commentOnly == false
    && v.sorryBody == false

def exampleStringGradeNotClause35 : Bool :=
  let v := classifyText fixtureStringGrade
  v.useful == false && v.stringGradeIsNotClause35 == true
    && v.commentOnly == false && v.sorryBody == false

def exampleGradeCarrierUseful : Bool :=
  (classifyText fixtureGradeCarrier).useful == true

def exampleExactlyOnceUseful : Bool :=
  (classifyText fixtureExactlyOnce).useful == true

def exampleAtMostOnceUseful : Bool :=
  (classifyText fixtureAtMostOnce).useful == true

structure Report where
  considered : Nat
  useful : Nat
  notUseful : Nat
  stringGradeIsNotClause35 : Nat
  commentOnlyNotUseful : Nat
  sorryNotUseful : Nat
  statusSentenceNotUseful : Nat
  deriving Repr, DecidableEq

def Report.empty : Report :=
  { considered := 0
    useful := 0
    notUseful := 0
    stringGradeIsNotClause35 := 0
    commentOnlyNotUseful := 0
    sorryNotUseful := 0
    statusSentenceNotUseful := 0 }

/-- useful + notUseful = considered. -/
def Report.partition (r : Report) : Prop :=
  r.useful + r.notUseful = r.considered

def bump (n : Nat) (b : Bool) : Nat :=
  match b with
  | true => n + 1
  | false => n

def Report.add (r : Report) (v : Verdict) : Report :=
  { considered := r.considered + 1
    useful := bump r.useful v.useful
    notUseful := bump r.notUseful (!v.useful)
    stringGradeIsNotClause35 :=
      bump r.stringGradeIsNotClause35 v.stringGradeIsNotClause35
    commentOnlyNotUseful := bump r.commentOnlyNotUseful v.commentOnly
    sorryNotUseful := bump r.sorryNotUseful v.sorryBody
    statusSentenceNotUseful := bump r.statusSentenceNotUseful v.statusSentence }

theorem Report.empty_partition :
    Report.empty.useful + Report.empty.notUseful = Report.empty.considered := rfl

theorem useful_branch (u n c : Nat) (h : u + n = c) : (u + 1) + n = c + 1 := by
  rw [Nat.add_assoc]
  rw [Nat.add_comm 1 n]
  rw [Eq.symm (Nat.add_assoc u n 1)]
  rw [h]

theorem not_branch (u n c : Nat) (h : u + n = c) : u + (n + 1) = c + 1 := by
  rw [Eq.symm (Nat.add_assoc u n 1)]
  rw [h]

theorem add_considered (r : Report) (v : Verdict) :
    (r.add v).considered = r.considered + 1 := by
  unfold Report.add
  rfl

theorem add_useful_when (r : Report) (v : Verdict) (hu : v.useful = true) :
    (r.add v).useful = r.useful + 1 := by
  unfold Report.add
  rw [hu]
  rfl

theorem add_not_stays (r : Report) (v : Verdict) (hu : v.useful = true) :
    (r.add v).notUseful = r.notUseful := by
  unfold Report.add
  rw [hu]
  rfl

theorem add_useful_stays (r : Report) (v : Verdict) (hu : v.useful = false) :
    (r.add v).useful = r.useful := by
  unfold Report.add
  rw [hu]
  rfl

theorem add_not_when (r : Report) (v : Verdict) (hu : v.useful = false) :
    (r.add v).notUseful = r.notUseful + 1 := by
  unfold Report.add
  rw [hu]
  rfl

theorem Report.add_preserves (r : Report) (v : Verdict)
    (h : r.useful + r.notUseful = r.considered) :
    (r.add v).useful + (r.add v).notUseful = (r.add v).considered := by
  cases hu : v.useful with
  | true =>
    rw [add_useful_when r v hu, add_not_stays r v hu, add_considered r v]
    exact useful_branch r.useful r.notUseful r.considered h
  | false =>
    rw [add_useful_stays r v hu, add_not_when r v hu, add_considered r v]
    exact not_branch r.useful r.notUseful r.considered h

def roots : List String :=
  ["/home/hunter/Projects/ai/iso/src/systems",
   "/home/hunter/Projects/ai/iso/src/lean4",
   "/home/hunter/Projects/ai/iso/src/idris2"]

def joinRoot (root suffix : String) : String :=
  if root.endsWith "/" then root ++ suffix else root ++ "/" ++ suffix

def productRoots : IO (List String) := do
  match <- IO.getEnv "SLAKE_PRODUCT_ROOT" with
  | some root =>
    if root == "" then
      return roots
    else
      return [
        joinRoot root "src/systems",
        joinRoot root "src/lean4",
        joinRoot root "src/idris2"]
  | none =>
    return roots

def underRoot (root path : String) : Bool :=
  path == root || path.startsWith (root ++ "/")

def underAnyRoot (path : String) (realRoots : List String) : Bool :=
  roots.any (fun root => underRoot root path)
    || realRoots.any (fun root => underRoot root path)

def pathHasRef (path : String) : Bool :=
  (path.splitOn "/").any fun c => c == "ref"

def isLeanPath (path : String) : Bool :=
  (System.FilePath.mk path).extension == some "lean"

def resolvePath (p : System.FilePath) : IO (Option String) := do
  try
    let r <- IO.FS.realPath p
    return some r.toString
  catch _ =>
    return none

def fileKind (p : System.FilePath) : IO (Option IO.FS.FileType) := do
  try
    let m <- p.metadata
    return some m.type
  catch _ =>
    return none

def readEntries (dir : System.FilePath) : IO (List System.FilePath) := do
  try
    let arr <- dir.readDir
    return arr.toList.map fun e => e.path
  catch _ =>
    return []

/- Walk .lean files under the three roots.
   A symlink whose real path leaves those roots is not followed.
   A path component named ref is not counted.
   This is a path filter, not a verdict. classifyText decides. -/
def resolveRoots (rs : List String) (acc : List String) : IO (List String) := do
  match rs with
  | [] => return acc.reverse
  | s :: rest =>
    match <- resolvePath (System.FilePath.mk s) with
    | some r => resolveRoots rest (r :: acc)
    | none => resolveRoots rest (s :: acc)

partial def walkQueue (queue : List System.FilePath) (acc seen realRoots : List String) :
    IO (Prod (List String) (List String)) := do
  match queue with
  | [] => return (acc, seen)
  | dir :: restQ =>
    let lexical := dir.toString
    match <- resolvePath dir with
    | none =>
      if pathHasRef lexical || !underAnyRoot lexical realRoots then
        walkQueue restQ acc seen realRoots
      else walkQueue restQ acc seen realRoots
    | some real =>
      -- A symlink that leaves the trees fails the real-root prefix check.
      if pathHasRef lexical || pathHasRef real || !underAnyRoot real realRoots then
        walkQueue restQ acc seen realRoots
      else if seen.any fun s => s == real then
        walkQueue restQ acc seen realRoots
      else
        match <- fileKind dir with
        | some .symlink =>
          let seen := real :: seen
          match <- fileKind (System.FilePath.mk real) with
          | some .dir =>
            let entries <- readEntries (System.FilePath.mk real)
            walkQueue (entries ++ restQ) acc seen realRoots
          | some .file =>
            if isLeanPath real then walkQueue restQ (real :: acc) seen realRoots
            else walkQueue restQ acc seen realRoots
          | _ => walkQueue restQ acc seen realRoots
        | some .dir =>
          let entries <- readEntries (System.FilePath.mk real)
          walkQueue (entries ++ restQ) acc (real :: seen) realRoots
        | some .file =>
          if isLeanPath real then walkQueue restQ (real :: acc) (real :: seen) realRoots
          else walkQueue restQ acc (real :: seen) realRoots
        | _ =>
          walkQueue restQ acc (real :: seen) realRoots

def leanSources : IO (List String) := do
  let rs <- productRoots
  let start := rs.map fun s => System.FilePath.mk s
  let realRoots <- resolveRoots rs []
  let (acc, _) <- walkQueue start [] [] realRoots
  return acc

def addTexts (paths : List String) (r : Report) : IO Report := do
  match paths with
  | [] => return r
  | p :: rest =>
    try
      let text <- IO.FS.readFile (System.FilePath.mk p)
      addTexts rest (Report.add r (classifyText text))
    catch _ =>
      addTexts rest r

/-- Read each considered .lean file and pass its text to classifyText.
    This file is included when the walk reaches it. The verdict does not
    depend on the report this function returns. -/
def quantify : IO Report := do
  let paths <- leanSources
  addTexts paths Report.empty

end SystemsLean.MissionUseful
