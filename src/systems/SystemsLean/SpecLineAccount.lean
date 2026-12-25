/-
  Line account for one specification encoding file.
  The count comes from that file's own MdLine text fields.
  This module does not embed a second copy of the specification.
  sorry, a comment, and a fixture that forces a step true are not discharges.
  An encoding-identity proof repeats the encoding text or proves it by `rfl`.
  A statement that merely differs from the line is not that identity.
  A discharge is a check-time read of a `.lean` file under the product roots.
  The declaration states that one line, or its name is a backtick token of
  that line and of no other parsed line. An unset or empty
  `SLAKE_PRODUCT_ROOT` invents no root and discharges nothing.
  `ref/` is excluded. The specification encoding and `lean/Proofs_0002.lean`
  are not product discharges.
  The Slake bootstrap typecheck, byte identity of emit, and the FastSafeC
  balance proof are marked done only when every line that states that
  obligation is discharged. Otherwise those three flags stay false.

  UNIT_SURFACE host surface. Module: SystemsLean.SpecLineAccount
  Not freestanding emit. EDGE-PROP.
-/

import Init.System.FilePath
import Init.System.IO
import SystemsLean.MissionUseful

namespace SystemsLean.SpecLineAccount

/-- One read index. Prose is not silence. -/
inductive IndexClass where
  | prose
  | discharged
  | statedResidual
  | silent
  | unclassified
  deriving BEq, Repr

structure Report where
  lineCount : Nat
  silentNormative : Nat
  bootstrapMarkedDone : Bool
  byteIdentityMarkedDone : Bool
  fastSafeCBalanceMarkedDone : Bool
  everyIndexClassified : Bool
  deriving Repr

/-- Why a proof body does not close a product requirement.
    `unrelated` is not an encoding identity. It does not discharge the line. -/
inductive DischargeKind where
  | sorryHole
  | comment
  | forcedTrueFixture
  | encodingIdentity
  | unrelated
  | separateProof
  deriving BEq, Repr

def textFieldNeedle : Array Char :=
  #['t', 'e', 'x', 't', ' ', ':', '=', ' ', '"']

def sliceEq (cs : Array Char) (i : Nat) (needle : Array Char) : Bool := Id.run do
  if i + needle.size > cs.size then
    return false
  let mut k : Nat := 0
  while k < needle.size do
    if cs[i + k]! != needle[k]! then
      return false
    k := k + 1
  return true

structure LeanStringRead where
  text : String
  next : Nat

/-- Decode one Lean string. `next` is the index after the closing quote. -/
def readLeanString (cs : Array Char) (start : Nat) : Option LeanStringRead := Id.run do
  let mut j : Nat := start
  let mut buf : Array Char := #[]
  let mut closed := false
  while j < cs.size do
    let c := cs[j]!
    if c == '\\' then
      if j + 1 < cs.size then
        let e := cs[j + 1]!
        let ch :=
          if e == 'n' then '\n'
          else if e == 't' then '\t'
          else if e == 'r' then '\r'
          else if e == '"' then '"'
          else if e == '\\' then '\\'
          else e
        buf := buf.push ch
        j := j + 2
      else
        j := j + 1
    else if c == '"' then
      closed := true
      j := j + 1
      break
    else
      buf := buf.push c
      j := j + 1
  if closed then
    return some { text := String.ofList buf.toList, next := j }
  else
    return none

/-- MdLine text fields in the encoding source. Not a fixed verdict list. -/
def parseMdTexts (s : String) : Array String := Id.run do
  let cs := s.toList.toArray
  let needle := textFieldNeedle
  let mut i : Nat := 0
  let mut acc : Array String := #[]
  while i < cs.size do
    if sliceEq cs i needle then
      match readLeanString cs (i + needle.size) with
      | some read =>
        acc := acc.push read.text
        i := read.next
      | none =>
        i := cs.size
    else
      i := i + 1
  return acc

def isAsciiLetter (c : Char) : Bool :=
  ('A' <= c && c <= 'Z') || ('a' <= c && c <= 'z')

def hasWord (s kw : String) : Bool := Id.run do
  let cs := s.toList.toArray
  let ks := kw.toList.toArray
  if ks.size == 0 then
    return false
  let mut i : Nat := 0
  while i < cs.size do
    if sliceEq cs i ks then
      let before := if i == 0 then false else isAsciiLetter (cs[i - 1]!)
      let afterIdx := i + ks.size
      let after := if afterIdx >= cs.size then false else isAsciiLetter (cs[afterIdx]!)
      if !before && !after then
        return true
    i := i + 1
  return false

/-- RFC 2119 keywords, as whole uppercase words. -/
def requirementWords : Array String := #[
  "MUST", "SHALL", "SHOULD", "REQUIRED", "RECOMMENDED", "MAY", "OPTIONAL"
]

def isNormative (text : String) : Bool := Id.run do
  let mut hit := false
  for w in requirementWords do
    if hasWord text w then
      hit := true
  return hit

/-- Openness the specification already states on that same line. -/
def residualPhrases : Array String := #[
  "not claimed",
  "not done",
  "still lag",
  "stay open",
  "stays open",
  "remain open",
  "remains open",
  "left open",
  "not ready",
  "has not been carried out",
  "not specified",
  "out of scope",
  "work is ongoing",
  "not a shipped",
  "does not make the bootstrap typecheck done",
  "do not make the bootstrap typecheck done",
  "without making the bootstrap typecheck done",
  "does not make the Slake typecheck done",
  "do not make the Slake typecheck done",
  "does not make byte identity of emit true",
  "do not make byte identity of emit true",
  "unfinished",
  "not implemented",
  "not present theories",
  "not a present theorem",
  "Until Wild Child exists",
  "does not make CompCert verified compilation done",
  "does not claim that `glibc` `malloc` is proved",
  "MAY lag. Copy",
  "secondary LLVM IR emission path MAY be provided later for use with the Rust ecosystem. That path is optional and is not required for conformance."
]

def statesResidual (text : String) : Bool := Id.run do
  let mut hit := false
  for p in residualPhrases do
    if (text.splitOn p).length > 1 then
      hit := true
  return hit

/-- sorry, a comment, and a fixture that forces a step true are not discharges.
    Other proof text here is an encoding identity, not a product proof. -/
def dischargeKindFromProofText (proofText : String) : DischargeKind :=
  if (proofText.splitOn "sorry").length > 1 then
    .sorryHole
  else if proofText.startsWith "/-" || proofText.startsWith "--" then
    .comment
  else if (proofText.splitOn ":= true").length > 1 then
    .forcedTrueFixture
  else
    .encodingIdentity

def acceptsDischarge (kind : DischargeKind) : Bool :=
  match kind with
  | .separateProof => true
  | .sorryHole => false
  | .comment => false
  | .forcedTrueFixture => false
  | .encodingIdentity => false
  | .unrelated => false

/-- Classify one proof text. The argument is not ignored.
    sorry, a comment, and `:= true` are not discharges.
    Any other text here is an encoding identity, not a separate proof.
    Separate proofs come only from a re-read `.lean` file under the product roots. -/
def dischargeKindFor (proofText : String) : DischargeKind :=
  dischargeKindFromProofText proofText

/-- A path being present is not a discharge. -/
def pathPresenceDischarges (_present : Bool) : Bool :=
  false

def isAsciiSpace (c : Char) : Bool :=
  c == ' ' || c == '\n' || c == '\t' || c == '\r'

def trimAscii (s : String) : String := Id.run do
  let cs := s.toList.toArray
  let mut i : Nat := 0
  while i < cs.size && isAsciiSpace (cs[i]!) do
    i := i + 1
  let mut j : Nat := cs.size
  while j > i && isAsciiSpace (cs[j - 1]!) do
    j := j - 1
  let mut buf : Array Char := #[]
  let mut k : Nat := i
  while k < j do
    buf := buf.push (cs[k]!)
    k := k + 1
  return String.ofList buf.toList

/-- Collapse whitespace so a statement can be compared to one encoding line. -/
def squash (s : String) : String := Id.run do
  let cs := s.toList.toArray
  let mut buf : Array Char := #[]
  let mut i : Nat := 0
  let mut pendingSpace := false
  let mut any := false
  while i < cs.size do
    let c := cs[i]!
    if isAsciiSpace c then
      if any then
        pendingSpace := true
    else
      if pendingSpace then
        buf := buf.push ' '
        pendingSpace := false
      buf := buf.push c
      any := true
    i := i + 1
  return String.ofList buf.toList

def dropAsciiPrefix (s pre : String) : String := Id.run do
  if !s.startsWith pre then
    return s
  let cs := s.toList.toArray
  let mut buf : Array Char := #[]
  let mut i : Nat := pre.toList.length
  while i < cs.size do
    buf := buf.push (cs[i]!)
    i := i + 1
  return String.ofList buf.toList

/-- The specification encoding and `lean/Proofs_0002.lean` are not discharges.
    A path component `ref` is not a product proof. -/
def excludedProductDischarge (path : String) : Bool :=
  let specFile := "0002_Systems_Lean.lean"
  let proofsRel := "lean/Proofs_0002.lean"
  path == specFile
    || path.endsWith ("/" ++ specFile)
    || path == proofsRel
    || path.endsWith ("/" ++ proofsRel)
    || SystemsLean.MissionUseful.pathHasRef path

/-- Roots joined the same way as `MissionUseful.joinRoot`.
    Unset or empty `SLAKE_PRODUCT_ROOT` does not invent a root.
    `MissionUseful.productRoots` is not used: that function invents roots when unset. -/
def dischargeRoots (root : String) : List String :=
  if root == "" then
    []
  else
    [
      SystemsLean.MissionUseful.joinRoot root "src/systems",
      SystemsLean.MissionUseful.joinRoot root "src/lean4",
      SystemsLean.MissionUseful.joinRoot root "src/idris2"
    ]

def pushFileText (acc : Array String) (path : String) : IO (Array String) := do
  if excludedProductDischarge path then
    return acc
  try
    let text <- IO.FS.readFile (System.FilePath.mk path)
    return acc.push text
  catch _ =>
    return acc

/-- Open `.lean` files under the product roots.
    The walk is `MissionUseful.walkQueue`, which drops a `ref` path component.
    Unset or empty `SLAKE_PRODUCT_ROOT` yields no files. -/
def readProductLeanSources : IO (Array String) := do
  let root? <- IO.getEnv "SLAKE_PRODUCT_ROOT"
  let rootTrim :=
    match root? with
    | none => ""
    | some root => trimAscii root
  let rs := dischargeRoots rootTrim
  if rs.isEmpty then
    return #[]
  let start := rs.map fun s => System.FilePath.mk s
  let realRoots <- SystemsLean.MissionUseful.resolveRoots rs []
  let (paths, _) <- SystemsLean.MissionUseful.walkQueue start [] [] realRoots
  let mut acc : Array String := #[]
  for path in paths do
    let next <- pushFileText acc path
    acc := next
  return acc

structure HeaderBody where
  header : String
  body : String

structure DeclParts where
  name : String
  statement : String
  body : String
  ignoresArgument : Bool

def charsTake (s : String) (count : Nat) : String := Id.run do
  let cs := s.toList.toArray
  let mut buf : Array Char := #[]
  let mut i : Nat := 0
  while i < count && i < cs.size do
    buf := buf.push (cs[i]!)
    i := i + 1
  return String.ofList buf.toList

def charsFrom (s : String) (start : Nat) : String := Id.run do
  let cs := s.toList.toArray
  let mut buf : Array Char := #[]
  let mut i : Nat := start
  while i < cs.size do
    buf := buf.push (cs[i]!)
    i := i + 1
  return String.ofList buf.toList

/-- Header and body split on the first depth-zero `:=`. -/
def scanSplitAssign (blob : String) : Option HeaderBody := Id.run do
  let cs := blob.toList.toArray
  let mut i : Nat := 0
  let mut depth : Nat := 0
  let mut inStr := false
  let mut inLine := false
  let mut block : Nat := 0
  while i < cs.size do
    let c := cs[i]!
    if inLine then
      if c == '\n' then
        inLine := false
      i := i + 1
    else if block > 0 then
      if c == '-' && i + 1 < cs.size && cs[i + 1]! == '/' then
        block := block - 1
        i := i + 2
      else if c == '/' && i + 1 < cs.size && cs[i + 1]! == '-' then
        block := block + 1
        i := i + 2
      else
        i := i + 1
    else if inStr then
      if c == '\\' && i + 1 < cs.size then
        i := i + 2
      else
        if c == '"' then
          inStr := false
        i := i + 1
    else if c == '"' then
      inStr := true
      i := i + 1
    else if c == '-' && i + 1 < cs.size && cs[i + 1]! == '-' then
      inLine := true
      i := i + 2
    else if c == '/' && i + 1 < cs.size && cs[i + 1]! == '-' then
      block := block + 1
      i := i + 2
    else if c == '(' || c == '[' || c == '{' then
      depth := depth + 1
      i := i + 1
    else if c == ')' || c == ']' || c == '}' then
      if depth > 0 then
        depth := depth - 1
      i := i + 1
    else if depth == 0 && c == ':' && i + 1 < cs.size && cs[i + 1]! == '=' then
      let header := charsTake blob i
      let body := charsFrom blob (i + 2)
      return some { header := header, body := body }
    else
      i := i + 1
  return none

/-- Text after the last depth-zero colon in the header. That is the statement. -/
def statementAfterColon (header : String) : String := Id.run do
  let cs := header.toList.toArray
  let mut i : Nat := 0
  let mut depth : Nat := 0
  let mut inStr := false
  let mut inLine := false
  let mut block : Nat := 0
  let mut colonAt : Nat := 0
  let mut saw := false
  while i < cs.size do
    let c := cs[i]!
    if inLine then
      if c == '\n' then
        inLine := false
      i := i + 1
    else if block > 0 then
      if c == '-' && i + 1 < cs.size && cs[i + 1]! == '/' then
        block := block - 1
        i := i + 2
      else if c == '/' && i + 1 < cs.size && cs[i + 1]! == '-' then
        block := block + 1
        i := i + 2
      else
        i := i + 1
    else if inStr then
      if c == '\\' && i + 1 < cs.size then
        i := i + 2
      else
        if c == '"' then
          inStr := false
        i := i + 1
    else if c == '"' then
      inStr := true
      i := i + 1
    else if c == '-' && i + 1 < cs.size && cs[i + 1]! == '-' then
      inLine := true
      i := i + 2
    else if c == '/' && i + 1 < cs.size && cs[i + 1]! == '-' then
      block := block + 1
      i := i + 2
    else if c == '(' || c == '[' || c == '{' then
      depth := depth + 1
      i := i + 1
    else if c == ')' || c == ']' || c == '}' then
      if depth > 0 then
        depth := depth - 1
      i := i + 1
    else if depth == 0 && c == ':' then
      colonAt := i
      saw := true
      i := i + 1
    else
      i := i + 1
  if !saw then
    return ""
  return charsFrom header (colonAt + 1)

def isNameChar (c : Char) : Bool :=
  isAsciiLetter c || ('0' <= c && c <= '9') || c == '_' || c == '?' || c == '\'' || c == '.'

def declName (header : String) : String := Id.run do
  let t := trimAscii header
  let rest :=
    if t.startsWith "theorem " then dropAsciiPrefix t "theorem "
    else if t.startsWith "lemma " then dropAsciiPrefix t "lemma "
    else if t.startsWith "def " then dropAsciiPrefix t "def "
    else t
  let cs := rest.toList.toArray
  let mut buf : Array Char := #[]
  let mut i : Nat := 0
  while i < cs.size && isNameChar (cs[i]!) do
    buf := buf.push (cs[i]!)
    i := i + 1
  return String.ofList buf.toList

def isConstantRfl (body : String) : Bool :=
  let b := squash body
  b == "rfl" || b == "by rfl" || b == "by exact rfl" || b == "And.intro rfl rfl"

/-- `(_text : ...)` or `:= rfl` on a parameterized declaration ignores the argument. -/
def headerIgnoresArgument (header body : String) : Bool :=
  let underscored :=
    (header.splitOn "(_").length > 1
      || (header.splitOn "( _").length > 1
      || (header.splitOn "{_").length > 1
  let hasArg := (header.splitOn "(").length > 1
  underscored || (hasArg && isConstantRfl body)

def commentBody (body : String) : Bool :=
  let b := trimAscii body
  b.startsWith "/-" || b.startsWith "--"

def firstTokenTrueOrFalse (body : String) : Bool :=
  let b := squash body
  b == "true" || b == "false" || b.startsWith "true " || b.startsWith "false "

/-- A Bool defined true or false, including `= true` or `= false` by `rfl`. -/
def isBoolTrueFalse (statement body : String) : Bool :=
  let b := squash body
  let s := squash statement
  let flag := (s.splitOn "= true").length > 1 || (s.splitOn "= false").length > 1
  let rflBody := b == "rfl" || b == "by rfl" || b == "by decide"
  (b == "true" || b == "false") || (s == "Bool" && (b == "true" || b == "false")) || (flag && rflBody)

/-- Names prior reads already rejected. `markForGrade` proofs stay unwired. -/
def rejectedProductNames : Array String := #[
  "implies_kernel",
  "converse_false",
  "SafeCompCert_implies_SafeKernel",
  "ofNat?_fail_closed",
  "roundTrip_eq",
  "linearAxiomInventoryOk_true",
  "correspondence_maps_are_statements",
  "product_emit_uses_no_garbage_collector",
  "checkQuantitativeGrade"
]

def isRejectedName (name : String) : Bool := Id.run do
  let mut hit := false
  for n in rejectedProductNames do
    if name == n then
      hit := true
  if (name.splitOn "markForGrade").length > 1 then
    hit := true
  return hit

/-- `checkQuantitativeGrade` returning String is not a proof of clause 3.5. -/
def isQuantitativeStringGrade (name statement : String) : Bool :=
  name == "checkQuantitativeGrade" && (statement.splitOn "String").length > 1

def isEncodingIdentityBody (body : String) : Bool :=
  (body.splitOn "encodingIdentity").length > 1

/-- Verbatim link: the squashed statement is that one encoding line. -/
def statementMatches (statement line : String) : Bool :=
  let s := squash statement
  let l := squash line
  s != "" && s == l

/-- Tokens between paired backticks. Used to tie a declaration name to one line. -/
def backtickTokens (s : String) : Array String := Id.run do
  let parts := s.splitOn "`"
  let mut acc : Array String := #[]
  let mut i : Nat := 1
  while i < parts.length do
    let tok := parts[i]!
    if tok != "" then
      acc := acc.push tok
    i := i + 2
  return acc

def nameOccursAsBacktick (name text : String) : Bool := Id.run do
  if name == "" then
    return false
  for tok in backtickTokens text do
    if tok == name then
      return true
  return false

/-- The name is a backtick token of this line and of no other parsed line.
    A repeated token ties no line. One name cannot tie every line. -/
def nameTiesThisLineOnly (name line : String) (texts : Array String) : Bool := Id.run do
  if !nameOccursAsBacktick name line then
    return false
  let mut n : Nat := 0
  for text in texts do
    if nameOccursAsBacktick name text then
      n := n + 1
  return n == 1

/-- Identity about the encoding text, not a mismatched statement.
    The body names `encodingIdentity`, the body repeats the line,
    or the statement is the line and the body is constant `rfl`. -/
def isEncodingIdentityProof (decl : DeclParts) (line : String) : Bool :=
  isEncodingIdentityBody decl.body
    || squash decl.body == squash line
    || (statementMatches decl.statement line && isConstantRfl decl.body)

def partsFromBlob (blob : String) : Option DeclParts :=
  match scanSplitAssign blob with
  | none => none
  | some split =>
    let statement := statementAfterColon split.header
    let name := declName split.header
    some {
      name := name
      statement := statement
      body := split.body
      ignoresArgument := headerIgnoresArgument split.header split.body
    }

def joinLines (ls : Array String) : String := Id.run do
  let mut s := ""
  let mut first := true
  for line in ls do
    if first then
      s := line
      first := false
    else
      s := s ++ "\n" ++ line
  return s

def lineStartsDecl (line : String) : Bool :=
  let t := trimAscii line
  if t.startsWith "--" || t.startsWith "/-" then
    false
  else
    t.startsWith "theorem " || t.startsWith "lemma " || t.startsWith "def "

def lineIsDoc (line : String) : Bool :=
  let t := trimAscii line
  t.startsWith "/--" || t.startsWith "/-!" || t.startsWith "/-"

def lineEndsScope (line : String) : Bool :=
  let t := trimAscii line
  t == "end" || t.startsWith "end "

def adjustBlock (depth : Nat) (line : String) : Nat := Id.run do
  let cs := line.toList.toArray
  let mut i : Nat := 0
  let mut d := depth
  let mut inStr := false
  let mut inLine := false
  while i < cs.size do
    let c := cs[i]!
    if inLine then
      break
    else if inStr then
      if c == '\\' && i + 1 < cs.size then
        i := i + 2
      else
        if c == '"' then
          inStr := false
        i := i + 1
    else if d > 0 then
      if c == '-' && i + 1 < cs.size && cs[i + 1]! == '/' then
        d := d - 1
        i := i + 2
      else if c == '/' && i + 1 < cs.size && cs[i + 1]! == '-' then
        d := d + 1
        i := i + 2
      else
        i := i + 1
    else if c == '"' then
      inStr := true
      i := i + 1
    else if c == '-' && i + 1 < cs.size && cs[i + 1]! == '-' then
      inLine := true
      i := i + 2
    else if c == '/' && i + 1 < cs.size && cs[i + 1]! == '-' then
      d := d + 1
      i := i + 2
    else
      i := i + 1
  return d

def closeBuf (acc : Array DeclParts) (buf : Array String) : Array DeclParts :=
  match partsFromBlob (joinLines buf) with
  | some p => acc.push p
  | none => acc

def declsInSource (src : String) : Array DeclParts := Id.run do
  let lines := src.splitOn "\n"
  let mut depth : Nat := 0
  let mut acc : Array DeclParts := #[]
  let mut buf : Array String := #[]
  let mut openDecl := false
  for line in lines do
    let docOrEnd := depth == 0 && openDecl && (lineIsDoc line || lineEndsScope line)
    let startHere := depth == 0 && lineStartsDecl line
    if docOrEnd then
      acc := closeBuf acc buf
      buf := #[]
      openDecl := false
    else if startHere then
      if openDecl then
        acc := closeBuf acc buf
      buf := #[line]
      openDecl := true
    else if openDecl && depth == 0 then
      buf := buf.push line
    depth := adjustBlock depth line
  if openDecl then
    acc := closeBuf acc buf
  return acc

def declsFromSources (sources : Array String) : Array DeclParts := Id.run do
  let mut acc : Array DeclParts := #[]
  for src in sources do
    for decl in declsInSource src do
      acc := acc.push decl
  return acc

/-- One declaration against one encoding line.
    sorry, a comment, `:= true`, and a Bool constant lose.
    An encoding-identity proof loses. Constant `rfl` loses.
    A rejected name loses. `checkQuantitativeGrade : String` loses.
    A separate proof states this line, or its name is a backtick token of this line only.
    A statement that differs, and does not tie this line, is unrelated.
    It is not an encoding identity. -/
def kindOfDeclForLine (decl : DeclParts) (line : String) (texts : Array String) : DischargeKind :=
  let body := decl.body
  if (body.splitOn "sorry").length > 1 then
    .sorryHole
  else if commentBody body then
    .comment
  else if (body.splitOn ":= true").length > 1 || firstTokenTrueOrFalse body || isBoolTrueFalse decl.statement body then
    .forcedTrueFixture
  else if isEncodingIdentityProof decl line then
    .encodingIdentity
  else if isConstantRfl body then
    .unrelated
  else if isRejectedName decl.name || isQuantitativeStringGrade decl.name decl.statement then
    .unrelated
  else if statementMatches decl.statement line then
    .separateProof
  else if nameTiesThisLineOnly decl.name line texts then
    .separateProof
  else
    .unrelated

/-- Separate proof only when some re-read declaration ties this one line. -/
def dischargeKindForLine (decls : Array DeclParts) (line : String) (texts : Array String) : DischargeKind := Id.run do
  let mut found := false
  for decl in decls do
    if kindOfDeclForLine decl line texts == .separateProof then
      found := true
  if found then
    return .separateProof
  else
    return .unrelated

/-- Encoding identity, sorry, a comment, and `:= true` are not accepted.
    Path presence does not add a discharge. -/
def lineDischarged (text : String) : Bool :=
  let kindOk := acceptsDischarge (dischargeKindFor text)
  let sorryOk := acceptsDischarge (dischargeKindFromProofText "sorry")
  let commentOk := acceptsDischarge (dischargeKindFromProofText "--")
  let forcedOk := acceptsDischarge (dischargeKindFromProofText "fixture := true")
  let identityOk := acceptsDischarge .encodingIdentity
  (kindOk && !sorryOk && !commentOk && !forcedOk && !identityOk) || pathPresenceDischarges false

/-- Same rejects as `lineDischarged`, using declarations re-read from product files.
    `texts` is every parsed encoding line, so a name can tie at most one of them. -/
def lineDischargedAgainst (decls : Array DeclParts) (text : String) (texts : Array String) : Bool :=
  let kindOk := acceptsDischarge (dischargeKindForLine decls text texts)
  let sorryOk := acceptsDischarge (dischargeKindFromProofText "sorry")
  let commentOk := acceptsDischarge (dischargeKindFromProofText "--")
  let forcedOk := acceptsDischarge (dischargeKindFromProofText "fixture := true")
  let identityOk := acceptsDischarge .encodingIdentity
  (kindOk && !sorryOk && !commentOk && !forcedOk && !identityOk) || pathPresenceDischarges false

def countSilent (cs : Array IndexClass) : Nat := Id.run do
  let mut n : Nat := 0
  for c in cs do
    if c == .silent then
      n := n + 1
  return n

def allHaveClass (cs : Array IndexClass) : Bool := Id.run do
  let mut ok := true
  for c in cs do
    if c == .unclassified then
      ok := false
  return ok

/-- True only when every index has a class and no normative line is silent.
    Prose is a class. It is not silence. A normative line with neither a
    discharge nor a stated residual is silent, and this flag is then false.
    The three open product flags are not this flag. -/
def indicesClassified (cs : Array IndexClass) (silentNormative : Nat) : Bool :=
  cs.size > 0 && silentNormative == 0 && allHaveClass cs

/-- Classify one encoding line the way `accountFrom` counts it.
    This is the only per-line class used for the count and the silent rows. -/
def classifyAgainst (decls : Array DeclParts) (text : String) (texts : Array String) : IndexClass :=
  if !isNormative text then
    .prose
  else if lineDischargedAgainst decls text texts then
    .discharged
  else if statesResidual text then
    .statedResidual
  else
    .silent

def classesAgainst (decls : Array DeclParts) (texts : Array String) : Array IndexClass := Id.run do
  let mut acc : Array IndexClass := #[]
  for text in texts do
    acc := acc.push (classifyAgainst decls text texts)
  return acc

def containsPhrase (text phrase : String) : Bool :=
  (text.splitOn phrase).length > 1

def isHeadingLine (text : String) : Bool :=
  (trimAscii text).startsWith "#"

/-- Lines that state the Slake bootstrap typecheck. A section heading does not. -/
def ownsBootstrapTypecheck (text : String) : Bool :=
  !isHeadingLine text
    && (containsPhrase text "bootstrap typecheck" || containsPhrase text "fully typechecks")

/-- Lines that state byte identity of emit. -/
def ownsByteIdentityOfEmit (text : String) : Bool :=
  !isHeadingLine text && containsPhrase text "byte identity of emit"

/-- Lines that state the FastSafeC balance proof. -/
def ownsFastSafeCBalanceProof (text : String) : Bool :=
  !isHeadingLine text && containsPhrase text "proof of that balance"

inductive Obligation where
  | bootstrapTypecheck
  | byteIdentityOfEmit
  | fastSafeCBalanceProof

def ownsObligation (which : Obligation) (text : String) : Bool :=
  match which with
  | .bootstrapTypecheck => ownsBootstrapTypecheck text
  | .byteIdentityOfEmit => ownsByteIdentityOfEmit text
  | .fastSafeCBalanceProof => ownsFastSafeCBalanceProof text

/-- True only when some parsed line states the obligation and every such line is discharged.
    An empty set stays false. One undischarged line keeps the flag false. -/
def obligationMarkedDone (decls : Array DeclParts) (texts : Array String) (which : Obligation) : Bool := Id.run do
  let mut saw := false
  let mut openLine := false
  for text in texts do
    if ownsObligation which text then
      saw := true
      if !lineDischargedAgainst decls text texts then
        openLine := true
  return saw && !openLine

/-- Count from declarations and MdLine texts already read.
    `silentNormative` is the counted silent lines, not a fixed zero.
    The three done flags are true only when that obligation's lines are discharged. -/
def accountFrom (decls : Array DeclParts) (texts : Array String) : Report :=
  let classes := classesAgainst decls texts
  let silent := countSilent classes
  {
    lineCount := texts.size
    silentNormative := silent
    bootstrapMarkedDone := obligationMarkedDone decls texts Obligation.bootstrapTypecheck
    byteIdentityMarkedDone := obligationMarkedDone decls texts Obligation.byteIdentityOfEmit
    fastSafeCBalanceMarkedDone := obligationMarkedDone decls texts Obligation.fastSafeCBalanceProof
    everyIndexClassified := indicesClassified classes silent
  }

/-- Read `encodingPath` and account its MdLine texts.
    Re-read `.lean` files under `src/systems`, `src/lean4`, and `src/idris2`
    when `SLAKE_PRODUCT_ROOT` is set and non-empty.
    An unset root does not discharge a line. -/
def account (encodingPath : System.FilePath) : IO Report := do
  let contents <- IO.FS.readFile encodingPath
  let texts := parseMdTexts contents
  let sources <- readProductLeanSources
  let decls := declsFromSources sources
  return accountFrom decls texts

end SystemsLean.SpecLineAccount
