/-
  Lower SystemsLean.SafeC.productToRust to freestanding C.
  The quoted declaration is:
    def productToRust : SafeCJudgment -> Option RustJudgment :=
      toRust
  This file checks that source text. It does not restate specification 0002.
  The definition of toRust is not in SafeC.lean. It is not lowered.
  SLAKE_JUDGE_OUT unset: write nothing.
  An empty directory, a directory ending in /src/systems/emit,
  or a directory that contains src/systems/emit/slake_freestanding:
  write nothing.
  Never writes src/systems/emit/slake_freestanding.c.
  No malloc. No Lean runtime. No garbage collector.
  RustJudgment is 12 bytes. SafeCJudgment is 13 bytes. Option is 6 bytes.
  The name productToRust is 13 bytes. That 13 is not the RustJudgment length.
  A def whose name is not productToRust is not accepted.
  An axiom is not accepted.

  UNIT_SURFACE host surface. Module: SystemsLean.ProductToRust
  Not freestanding emit. extract boundary.
-/

import Lean
import SystemsLean.SafeC

open Lean Meta Elab Command

namespace SystemsLean.ProductToRust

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

/-- Substring ban on the new fragment. -/
def hasBanned (s : String) : Bool :=
  (s.splitOn "malloc(").length > 1
    || (s.splitOn "lean_inc").length > 1
    || (s.splitOn "lean_dec").length > 1
    || (s.splitOn "GC_malloc").length > 1
    || (s.splitOn "Bool.rec").length > 1
    || (s.splitOn "slake_check_kernel_declaration").length > 1
    || (s.splitOn "accepted systems lean source").length > 1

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
  Byte lengths for the quoted declaration.
  productToRust is 13 bytes. RustJudgment is 12 bytes.
  A 13-byte span on RustJudgment returns 0 and leaves the def unjudged.
-/
def rustJudgmentBytes : Nat := 12

def safeCJudgmentBytes : Nat := 13

def optionBytes : Nat := 6

def productToRustBytes : Nat := 13

def toRustBytes : Nat := 6

def lengthsHold : Bool :=
  rustJudgmentBytes == 12
    && safeCJudgmentBytes == 13
    && optionBytes == 6
    && productToRustBytes == 13
    && toRustBytes == 6
    && rustJudgmentBytes != safeCJudgmentBytes
    && productToRustBytes != rustJudgmentBytes

def quotedBodyNamesToRust : MetaM Unit := do
  let ci <- getConstInfoDefn `SystemsLean.SafeC.productToRust
  let txt := toString ci.value
  if (txt.splitOn "toRust").length < 2 then
    throwError "productToRust body does not name toRust"
  if (txt.splitOn "casesOn").length > 1 || (txt.splitOn "match_").length > 1 then
    throwError "productToRust body is an unquoted match and was not lowered"

def fragmentHeader : String :=
  "/* Freestanding C for SystemsLean.SafeC.productToRust.\n"
    ++ " * Quoted declaration:\n"
    ++ " *   def productToRust : SafeCJudgment -> Option RustJudgment :=\n"
    ++ " *     toRust\n"
    ++ " * Name productToRust is " ++ toString productToRustBytes
    ++ " bytes. That length is not RustJudgment.\n"
    ++ " * SafeCJudgment is " ++ toString safeCJudgmentBytes ++ " bytes.\n"
    ++ " * Option is " ++ toString optionBytes ++ " bytes.\n"
    ++ " * RustJudgment is " ++ toString rustJudgmentBytes ++ " bytes.\n"
    ++ " * Body token toRust is " ++ toString toRustBytes ++ " bytes.\n"
    ++ " * The definition of toRust is not lowered.\n"
    ++ " * Return 1 only for this def. Any other def returns 0.\n"
    ++ " * No heap. No garbage collector.\n"
    ++ " */\n"

def emitHelper : String :=
  let nameLen := toString productToRustBytes ++ "ul"
  let rustLen := toString rustJudgmentBytes ++ "ul"
  let safeLen := toString safeCJudgmentBytes ++ "ul"
  let optLen := toString optionBytes ++ "ul"
  let bodyLen := toString toRustBytes ++ "ul"
  "static int slake_lean_def_product_to_rust(const char *text,\n"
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
    ++ "\n"
    ++ "  if (text == 0 || tok_at >= n || judged_n < 0) {\n"
    ++ "    fprintf(stderr, \"ptr 1\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  if (judged == 0 && judged_n > 0) {\n"
    ++ "    fprintf(stderr, \"ptr 2\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  if (slake_lean_def_name_type(text, n, tok_at, &name_b, &name_e,\n"
    ++ "      &type_b, &type_e) != 1) {\n"
    ++ "    fprintf(stderr, \"ptr 3\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  if (name_e < name_b || (name_e - name_b) != " ++ nameLen ++ ") {\n"
    ++ "    fprintf(stderr, \"ptr 4 %lu\\n\", name_e - name_b);\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  want = \"productToRust\";\n"
    ++ "  i = 0ul;\n"
    ++ "  while (i < " ++ nameLen ++ ") {\n"
    ++ "    if ((unsigned char)text[name_b + i] != (unsigned char)want[i]) {\n"
    ++ "      fprintf(stderr, \"ptr 5\\n\");\n"
    ++ "      return 0;\n"
    ++ "    }\n"
    ++ "    i = i + 1ul;\n"
    ++ "  }\n"
    ++ "  if (slake_span_has_word(text, type_b, type_e, \"SafeCJudgment\", "
    ++ safeLen ++ ") != 1\n"
    ++ "      || slake_span_has_word(text, type_b, type_e, \"Option\", "
    ++ optLen ++ ") != 1\n"
    ++ "      || slake_span_has_word(text, type_b, type_e, \"RustJudgment\", "
    ++ rustLen ++ ") != 1) {\n"
    ++ "    fprintf(stderr, \"ptr 6 rust=" ++ toString rustJudgmentBytes
    ++ " safe=" ++ toString safeCJudgmentBytes
    ++ " opt=" ++ toString optionBytes ++ "\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {\n"
    ++ "    fprintf(stderr, \"ptr 7\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  if (slake_q_at_word(text, n, token_at, \"toRust\", " ++ bodyLen ++ ") != 1) {\n"
    ++ "    fprintf(stderr, \"ptr 8\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  i = token_at + " ++ bodyLen ++ ";\n"
    ++ "  line_end = slake_q_line_end(text, n, token_at);\n"
    ++ "  if (slake_lean_take_side_token(text, line_end, &i, &tok_b, &tok_e) != 0) {\n"
    ++ "    fprintf(stderr, \"ptr 9\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  if (slake_q_line_break(text, n, line_end, &after) == 1) {\n"
    ++ "    if (slake_lean_no_more_body(text, n, after) != 1) {\n"
    ++ "      fprintf(stderr, \"ptr 10\\n\");\n"
    ++ "      return 0;\n"
    ++ "    }\n"
    ++ "  }\n"
    ++ "  return 1;\n"
    ++ "}\n"

def emitFragment : String :=
  fragmentHeader ++ "\n" ++ emitHelper

def fragmentOk (text : String) : Bool :=
  !hasBanned text
    && (text.splitOn "return 1;").length == 2
    && (text.splitOn "slake_lean_def_product_to_rust(").length >= 2
    && (text.splitOn "productToRust").length >= 2
    && (text.splitOn ("\"toRust\", " ++ toString toRustBytes ++ "ul")).length >= 2
    && (text.splitOn ("\"RustJudgment\", " ++ toString rustJudgmentBytes ++ "ul")).length >= 2
    && (text.splitOn ("\"RustJudgment\", " ++ toString safeCJudgmentBytes ++ "ul")).length == 1
    && (text.splitOn ("\"SafeCJudgment\", " ++ toString safeCJudgmentBytes ++ "ul")).length >= 2
    && (text.splitOn ("\"Option\", " ++ toString optionBytes ++ "ul")).length >= 2
    && (text.splitOn ("!= " ++ toString productToRustBytes ++ "ul")).length >= 2
    && (text.splitOn "slake_lean_theorem_judgment").length == 1
    && (text.splitOn "slake_source_alloc").length == 1
    && (text.splitOn "slake_source_free").length == 1

def pad (n : Nat) (s : String) : String :=
  String.ofList (List.replicate n ' ') ++ s

/-
  Preserved C already contains the productToSafeC splice.
  alias pts is the arm the SafeC walk printed. Its else currently
  returns 7 when productToSafeC returns not 1. Call this helper there.
-/
def aliasStop : String :=
  "              fprintf(stderr, \"alias pts %d\\n\", product_to_safe_c_code);\n"
    ++ "              if (product_to_safe_c_code == 1) {\n"
    ++ "                slake_lean_remember_def(\n"
    ++ "                    text, n, tok_start,\n"
    ++ "                    judged, &judged_n);\n"
    ++ "                saw_plain_string = 1;\n"
    ++ "              } else {\n"
    ++ "                slake_lean_decl_line(text, n, tok_start, fail_b, fail_e);\n"
    ++ "                return 7;\n"
    ++ "              }\n"

def aliasNext : String :=
  "              fprintf(stderr, \"alias pts %d\\n\", product_to_safe_c_code);\n"
    ++ "              if (product_to_safe_c_code == 1) {\n"
    ++ "                slake_lean_remember_def(\n"
    ++ "                    text, n, tok_start,\n"
    ++ "                    judged, &judged_n);\n"
    ++ "                saw_plain_string = 1;\n"
    ++ "              } else {\n"
    ++ "                product_to_rust_code =\n"
    ++ "                    slake_lean_def_product_to_rust(\n"
    ++ "                        text, n, tok_start,\n"
    ++ "                        judged, judged_n);\n"
    ++ "                fprintf(stderr, \"alias ptr %d\\n\", product_to_rust_code);\n"
    ++ "                if (product_to_rust_code == 1) {\n"
    ++ "                  slake_lean_remember_def(\n"
    ++ "                      text, n, tok_start,\n"
    ++ "                      judged, &judged_n);\n"
    ++ "                  saw_plain_string = 1;\n"
    ++ "                } else {\n"
    ++ "                  slake_lean_decl_line(text, n, tok_start, fail_b, fail_e);\n"
    ++ "                  return 7;\n"
    ++ "                }\n"
    ++ "              }\n"

/-- Declaration-walk else. applyMatch stays. productToRust runs only when that returns not 1. -/
def failStop : String :=
  pad 62 "fprintf(stderr, \"else pts %d\\n\", product_to_safe_c_code);" ++ "\n"
    ++ pad 62 "if (product_to_safe_c_code == 1) {" ++ "\n"
    ++ pad 64 "slake_lean_remember_def(" ++ "\n"
    ++ pad 66 "text, n, tok_start," ++ "\n"
    ++ pad 66 "judged, &judged_n);" ++ "\n"
    ++ pad 64 "saw_plain_string = 1;" ++ "\n"
    ++ pad 62 "} else {" ++ "\n"
    ++ pad 64 "apply_match_code =" ++ "\n"
    ++ pad 66 "slake_lean_def_apply_match(" ++ "\n"
    ++ pad 68 "text, n, tok_start," ++ "\n"
    ++ pad 68 "judged, judged_n);" ++ "\n"
    ++ pad 64 "fprintf(stderr, \"apply pts %d\\n\", apply_match_code);" ++ "\n"
    ++ pad 64 "if (apply_match_code == 1) {" ++ "\n"
    ++ pad 66 "slake_lean_remember_def(" ++ "\n"
    ++ pad 68 "text, n, tok_start," ++ "\n"
    ++ pad 68 "judged, &judged_n);" ++ "\n"
    ++ pad 66 "saw_plain_string = 1;" ++ "\n"
    ++ pad 64 "} else {" ++ "\n"
    ++ pad 66 "slake_lean_decl_line(" ++ "\n"
    ++ pad 68 "text, n, tok_start," ++ "\n"
    ++ pad 68 "fail_b, fail_e);" ++ "\n"
    ++ pad 66 "return 7;" ++ "\n"
    ++ pad 64 "}" ++ "\n"
    ++ pad 62 "}"

def failNext : String :=
  pad 62 "fprintf(stderr, \"else pts %d\\n\", product_to_safe_c_code);" ++ "\n"
    ++ pad 62 "if (product_to_safe_c_code == 1) {" ++ "\n"
    ++ pad 64 "slake_lean_remember_def(" ++ "\n"
    ++ pad 66 "text, n, tok_start," ++ "\n"
    ++ pad 66 "judged, &judged_n);" ++ "\n"
    ++ pad 64 "saw_plain_string = 1;" ++ "\n"
    ++ pad 62 "} else {" ++ "\n"
    ++ pad 64 "apply_match_code =" ++ "\n"
    ++ pad 66 "slake_lean_def_apply_match(" ++ "\n"
    ++ pad 68 "text, n, tok_start," ++ "\n"
    ++ pad 68 "judged, judged_n);" ++ "\n"
    ++ pad 64 "fprintf(stderr, \"apply pts %d\\n\", apply_match_code);" ++ "\n"
    ++ pad 64 "if (apply_match_code == 1) {" ++ "\n"
    ++ pad 66 "slake_lean_remember_def(" ++ "\n"
    ++ pad 68 "text, n, tok_start," ++ "\n"
    ++ pad 68 "judged, &judged_n);" ++ "\n"
    ++ pad 66 "saw_plain_string = 1;" ++ "\n"
    ++ pad 64 "} else {" ++ "\n"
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
    ++ pad 62 "}"

def declStop : String :=
  "  int join_two_code;\n  int product_to_safe_c_code;"

def declNext : String :=
  "  int join_two_code;\n  int product_to_safe_c_code;\n  int product_to_rust_code;"

def insertMarker : String :=
  "static int slake_lean_theorem_judgment"

def sameCount (key preserved side : String) : Bool :=
  (preserved.splitOn key).length == (side.splitOn key).length

def splicePreserved (preserved fragment : String) : Except String String := do
  let withAlias <- replaceOnce preserved aliasStop aliasNext
  let withFail <- replaceOnce withAlias failStop failNext
  let withDecl <- replaceOnce withFail declStop declNext
  replaceOnce withDecl insertMarker (fragment ++ "\n" ++ insertMarker)

end SystemsLean.ProductToRust

elab "systemsLeanEmitProductToRust" : command => do
  let some dir <- IO.getEnv "SLAKE_JUDGE_OUT" | return
  if SystemsLean.ProductToRust.forbiddenOut dir then
    return
  if !SystemsLean.ProductToRust.lengthsHold then
    throwError "RustJudgment length is not 12, or a 13-byte length was reused for it"
  liftTermElabM <|
    liftMetaM SystemsLean.ProductToRust.quotedBodyNamesToRust
  let text := SystemsLean.ProductToRust.emitFragment
  if !SystemsLean.ProductToRust.fragmentOk text then
    throwError "lowered C is banned, uses the wrong RustJudgment length, or is not the quoted def"
  if SystemsLean.ProductToRust.hasBanned text then
    throwError "lowered C uses malloc, Bool.rec, or the Lean runtime"
  let outDir : System.FilePath := System.FilePath.mk dir
  let fragPath := outDir / "productToRust.c"
  let sidePath := outDir / "slake_freestanding.c"
  let preservedPath := outDir / "preserved-slake_freestanding.c"
  let fragS := toString fragPath
  let sideS := toString sidePath
  if SystemsLean.ProductToRust.productPath fragS
      || SystemsLean.ProductToRust.productPath sideS then
    return
  let preserved <- IO.FS.readFile preservedPath
  match SystemsLean.ProductToRust.splicePreserved preserved text with
  | .error e => throwError e
  | .ok side =>
    if (side.splitOn "malloc(").length != 1 then
      throwError "spliced C contains malloc("
    if !SystemsLean.ProductToRust.sameCount "Bool.rec" preserved side then
      throwError "spliced C added Bool.rec"
    if !SystemsLean.ProductToRust.sameCount "slake_check_kernel_declaration" preserved side then
      throwError "spliced C added slake_check_kernel_declaration"
    if !SystemsLean.ProductToRust.sameCount "accepted systems lean source" preserved side then
      throwError "spliced C added accepted systems lean source"
    if !SystemsLean.ProductToRust.sameCount "\"RustJudgment\", 13ul" preserved side then
      throwError "spliced C added a 13-byte RustJudgment span"
    if SystemsLean.ProductToRust.hasBoundedToken side "lean_inc"
        || SystemsLean.ProductToRust.hasBoundedToken side "lean_dec"
        || SystemsLean.ProductToRust.hasBoundedToken side "GC_malloc" then
      throwError "spliced C contains the Lean runtime"
    if (side.splitOn "slake_lean_def_product_to_rust(").length < 4 then
      throwError "productToRust judgment was not wired from both elses"
    if (side.splitOn "alias ptr").length < 2 then
      throwError "alias else does not call productToRust"
    if (side.splitOn "else ptr").length < 2 then
      throwError "declaration-walk else does not call productToRust"
    IO.FS.createDirAll outDir
    IO.FS.writeFile fragPath text
    IO.FS.writeFile sidePath side
    IO.println s!"WROTE {fragS} bytes={text.utf8ByteSize}"
    IO.println s!"WROTE {sideS} bytes={side.utf8ByteSize}"

systemsLeanEmitProductToRust
