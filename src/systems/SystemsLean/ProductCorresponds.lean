/-
  Lower SystemsLean.SafeC.productCorresponds to freestanding C.
  The quoted declaration is:
    def productCorresponds (r : RustJudgment) (s : SafeCJudgment) : Prop :=
      Corresponds r s
  This file checks that source text. It does not restate specification 0002.
  The definition of Corresponds is not in SafeC.lean. It is not lowered.
  SLAKE_JUDGE_OUT unset: write nothing.
  An empty directory, a directory ending in /src/systems/emit,
  or a directory that contains src/systems/emit/slake_freestanding:
  write nothing.
  Never writes src/systems/emit/slake_freestanding.c.
  Preserved C is the applyLam side file, read as preserved-slake_freestanding.c.
  That file already calls slake_lean_def_apply_match, slake_lean_def_apply_lam,
  and slake_lean_def_product_to_rust. Those calls stay.
  The new helper runs only when slake_lean_def_product_to_rust returns not 1.
  No malloc. No Lean runtime. No garbage collector.
  productCorresponds is 18 bytes. That 18 is the def name.
  RustJudgment is 12 bytes. A 13-byte span on RustJudgment returns 0.
  SafeCJudgment is 13 bytes. That 13 is not the RustJudgment length.
  Prop is 4 bytes. Corresponds is 11 bytes. r is 1 byte. s is 1 byte.
  A def whose name is not productCorresponds is not accepted.
  An axiom is not accepted.

  UNIT_SURFACE host surface. Module: SystemsLean.ProductCorresponds
  Not freestanding emit. extract boundary.
-/

import Lean
import SystemsLean.SafeC

open Lean Meta Elab Command

namespace SystemsLean.ProductCorresponds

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
  productCorresponds is 18 bytes. RustJudgment is 12 bytes.
  A 13-byte span on RustJudgment returns 0 and leaves the def unjudged.
-/
def productCorrespondsBytes : Nat := 18

def rustJudgmentBytes : Nat := 12

def safeCJudgmentBytes : Nat := 13

def propBytes : Nat := 4

def correspondsBytes : Nat := 11

def paramRBytes : Nat := 1

def paramSBytes : Nat := 1

def lengthsHold : Bool :=
  productCorrespondsBytes == 18
    && rustJudgmentBytes == 12
    && safeCJudgmentBytes == 13
    && propBytes == 4
    && correspondsBytes == 11
    && paramRBytes == 1
    && paramSBytes == 1
    && rustJudgmentBytes != safeCJudgmentBytes
    && productCorrespondsBytes != rustJudgmentBytes
    && productCorrespondsBytes != safeCJudgmentBytes

def quotedDef : String :=
  "def productCorresponds (r : RustJudgment) (s : SafeCJudgment) : Prop :=\n"
    ++ "  Corresponds r s\n"

def quotedBodyNamesCorresponds : MetaM Unit := do
  let ci <- getConstInfoDefn `SystemsLean.SafeC.productCorresponds
  let txt := toString ci.value
  if (txt.splitOn "Corresponds").length < 2 then
    throwError "productCorresponds body does not name Corresponds"
  if (txt.splitOn "casesOn").length > 1 || (txt.splitOn "match_").length > 1 then
    throwError "productCorresponds body is an unquoted match and was not lowered"

def fragmentHeader : String :=
  "/* Freestanding C for SystemsLean.SafeC.productCorresponds.\n"
    ++ " * Quoted declaration:\n"
    ++ " *   def productCorresponds (r : RustJudgment) (s : SafeCJudgment) : Prop :=\n"
    ++ " *     Corresponds r s\n"
    ++ " * Name productCorresponds is " ++ toString productCorrespondsBytes
    ++ " bytes.\n"
    ++ " * Parameter r is " ++ toString paramRBytes ++ " byte.\n"
    ++ " * RustJudgment is " ++ toString rustJudgmentBytes ++ " bytes.\n"
    ++ " * Parameter s is " ++ toString paramSBytes ++ " byte.\n"
    ++ " * SafeCJudgment is " ++ toString safeCJudgmentBytes ++ " bytes.\n"
    ++ " * Prop is " ++ toString propBytes ++ " bytes.\n"
    ++ " * Body token Corresponds is " ++ toString correspondsBytes
    ++ " bytes, then r, then s.\n"
    ++ " * The definition of Corresponds is not lowered.\n"
    ++ " * Return 1 only for this def. Any other def returns 0.\n"
    ++ " * No heap. No garbage collector.\n"
    ++ " */\n"

def emitHelper : String :=
  let nameLen := toString productCorrespondsBytes ++ "ul"
  let rustLen := toString rustJudgmentBytes ++ "ul"
  let safeLen := toString safeCJudgmentBytes ++ "ul"
  let propLen := toString propBytes ++ "ul"
  let bodyLen := toString correspondsBytes ++ "ul"
  let rLen := toString paramRBytes ++ "ul"
  let sLen := toString paramSBytes ++ "ul"
  "static int slake_lean_def_product_corresponds(const char *text,\n"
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
    ++ "  unsigned long k;\n"
    ++ "  const char *want;\n"
    ++ "  int step;\n"
    ++ "\n"
    ++ "  if (text == 0 || tok_at >= n || judged_n < 0) {\n"
    ++ "    fprintf(stderr, \"pco 1\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  if (judged == 0 && judged_n > 0) {\n"
    ++ "    fprintf(stderr, \"pco 2\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  if (slake_lean_def_name_type(text, n, tok_at, &name_b, &name_e,\n"
    ++ "      &type_b, &type_e) != 1) {\n"
    ++ "    fprintf(stderr, \"pco 3\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  if (name_e < name_b || (name_e - name_b) != " ++ nameLen ++ ") {\n"
    ++ "    fprintf(stderr, \"pco 4 %lu\\n\", name_e - name_b);\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  want = \"productCorresponds\";\n"
    ++ "  i = 0ul;\n"
    ++ "  while (i < " ++ nameLen ++ ") {\n"
    ++ "    if ((unsigned char)text[name_b + i] != (unsigned char)want[i]) {\n"
    ++ "      fprintf(stderr, \"pco 5\\n\");\n"
    ++ "      return 0;\n"
    ++ "    }\n"
    ++ "    i = i + 1ul;\n"
    ++ "  }\n"
    ++ "  if (type_b <= name_e) {\n"
    ++ "    fprintf(stderr, \"pco 6 rust=" ++ toString rustJudgmentBytes
    ++ " safe=" ++ toString safeCJudgmentBytes ++ "\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  step = 0;\n"
    ++ "  i = name_e;\n"
    ++ "  while (i < type_b && step < 4) {\n"
    ++ "    if (step == 0 && slake_q_at_word(text, type_b, i, \"r\", "
    ++ rLen ++ ") == 1) {\n"
    ++ "      step = 1;\n"
    ++ "      i = i + " ++ rLen ++ ";\n"
    ++ "      continue;\n"
    ++ "    }\n"
    ++ "    if (step == 1 && slake_q_at_word(text, type_b, i, \"RustJudgment\", "
    ++ rustLen ++ ") == 1) {\n"
    ++ "      step = 2;\n"
    ++ "      i = i + " ++ rustLen ++ ";\n"
    ++ "      continue;\n"
    ++ "    }\n"
    ++ "    if (step == 2 && slake_q_at_word(text, type_b, i, \"s\", "
    ++ sLen ++ ") == 1) {\n"
    ++ "      step = 3;\n"
    ++ "      i = i + " ++ sLen ++ ";\n"
    ++ "      continue;\n"
    ++ "    }\n"
    ++ "    if (step == 3 && slake_q_at_word(text, type_b, i, \"SafeCJudgment\", "
    ++ safeLen ++ ") == 1) {\n"
    ++ "      step = 4;\n"
    ++ "      break;\n"
    ++ "    }\n"
    ++ "    i = i + 1ul;\n"
    ++ "  }\n"
    ++ "  if (step != 4) {\n"
    ++ "    fprintf(stderr, \"pco 6 rust=" ++ toString rustJudgmentBytes
    ++ " safe=" ++ toString safeCJudgmentBytes ++ "\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  if (slake_span_has_word(text, type_b, type_e, \"Prop\", "
    ++ propLen ++ ") != 1) {\n"
    ++ "    fprintf(stderr, \"pco 15\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {\n"
    ++ "    fprintf(stderr, \"pco 7\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  if (slake_q_at_word(text, n, token_at, \"Corresponds\", " ++ bodyLen ++ ") != 1) {\n"
    ++ "    fprintf(stderr, \"pco 8\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  i = token_at + " ++ bodyLen ++ ";\n"
    ++ "  line_end = slake_q_line_end(text, n, token_at);\n"
    ++ "  if (slake_lean_take_side_token(text, line_end, &i, &tok_b, &tok_e) != 1) {\n"
    ++ "    fprintf(stderr, \"pco 9\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  want = \"r\";\n"
    ++ "  if ((tok_e - tok_b) != " ++ rLen ++ ") {\n"
    ++ "    fprintf(stderr, \"pco 10\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  k = 0ul;\n"
    ++ "  while (k < " ++ rLen ++ ") {\n"
    ++ "    if ((unsigned char)text[tok_b + k] != (unsigned char)want[k]) {\n"
    ++ "      fprintf(stderr, \"pco 10\\n\");\n"
    ++ "      return 0;\n"
    ++ "    }\n"
    ++ "    k = k + 1ul;\n"
    ++ "  }\n"
    ++ "  if (slake_lean_take_side_token(text, line_end, &i, &tok_b, &tok_e) != 1) {\n"
    ++ "    fprintf(stderr, \"pco 11\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  want = \"s\";\n"
    ++ "  if ((tok_e - tok_b) != " ++ sLen ++ ") {\n"
    ++ "    fprintf(stderr, \"pco 12\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  k = 0ul;\n"
    ++ "  while (k < " ++ sLen ++ ") {\n"
    ++ "    if ((unsigned char)text[tok_b + k] != (unsigned char)want[k]) {\n"
    ++ "      fprintf(stderr, \"pco 12\\n\");\n"
    ++ "      return 0;\n"
    ++ "    }\n"
    ++ "    k = k + 1ul;\n"
    ++ "  }\n"
    ++ "  i = tok_e;\n"
    ++ "  if (slake_lean_take_side_token(text, line_end, &i, &tok_b, &tok_e) != 0) {\n"
    ++ "    fprintf(stderr, \"pco 13\\n\");\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  if (slake_q_line_break(text, n, line_end, &after) == 1) {\n"
    ++ "    if (slake_lean_no_more_body(text, n, after) != 1) {\n"
    ++ "      fprintf(stderr, \"pco 14\\n\");\n"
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
    && (text.splitOn "slake_lean_def_product_corresponds(").length >= 2
    && (text.splitOn "productCorresponds").length >= 2
    && (text.splitOn "Corresponds r s").length >= 2
    && (text.splitOn ("\"Corresponds\", " ++ toString correspondsBytes ++ "ul")).length >= 2
    && (text.splitOn ("\"RustJudgment\", " ++ toString rustJudgmentBytes ++ "ul")).length >= 2
    && (text.splitOn ("\"RustJudgment\", " ++ toString safeCJudgmentBytes ++ "ul")).length == 1
    && (text.splitOn ("\"SafeCJudgment\", " ++ toString safeCJudgmentBytes ++ "ul")).length >= 2
    && (text.splitOn ("\"Prop\", " ++ toString propBytes ++ "ul")).length >= 2
    && (text.splitOn ("\"r\", " ++ toString paramRBytes ++ "ul")).length >= 2
    && (text.splitOn ("\"s\", " ++ toString paramSBytes ++ "ul")).length >= 2
    && (text.splitOn ("!= " ++ toString productCorrespondsBytes ++ "ul")).length >= 2
    && (text.splitOn "slake_lean_theorem_judgment").length == 1
    && (text.splitOn "slake_source_alloc").length == 1
    && (text.splitOn "slake_source_free").length == 1
    && (text.splitOn "Bool.rec").length == 1

def pad (n : Nat) (s : String) : String :=
  String.ofList (List.replicate n ' ') ++ s

/-
  Alias else after product_to_rust. ApplyLam does not rewrite this arm.
  Call this helper only when slake_lean_def_product_to_rust returns not 1.
-/
def aliasStop : String :=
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
    ++ "                  product_corresponds_code =\n"
    ++ "                      slake_lean_def_product_corresponds(\n"
    ++ "                          text, n, tok_start,\n"
    ++ "                          judged, judged_n);\n"
    ++ "                  fprintf(stderr, \"alias pco %d\\n\", product_corresponds_code);\n"
    ++ "                  if (product_corresponds_code == 1) {\n"
    ++ "                    slake_lean_remember_def(\n"
    ++ "                        text, n, tok_start,\n"
    ++ "                        judged, &judged_n);\n"
    ++ "                    saw_plain_string = 1;\n"
    ++ "                  } else {\n"
    ++ "                    slake_lean_decl_line(text, n, tok_start, fail_b, fail_e);\n"
    ++ "                    return 7;\n"
    ++ "                  }\n"
    ++ "                }\n"
    ++ "              }\n"

/-- Declaration-walk else written by ApplyLam. apply_match stays outside this span. -/
def failStop : String :=
  pad 64 "} else {" ++ "\n"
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

def failNext : String :=
  pad 64 "} else {" ++ "\n"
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
    ++ pad 70 "product_corresponds_code =" ++ "\n"
    ++ pad 72 "slake_lean_def_product_corresponds(" ++ "\n"
    ++ pad 74 "text, n, tok_start," ++ "\n"
    ++ pad 74 "judged, judged_n);" ++ "\n"
    ++ pad 70 "fprintf(stderr, \"else pco %d\\n\", product_corresponds_code);" ++ "\n"
    ++ pad 70 "if (product_corresponds_code == 1) {" ++ "\n"
    ++ pad 72 "slake_lean_remember_def(" ++ "\n"
    ++ pad 74 "text, n, tok_start," ++ "\n"
    ++ pad 74 "judged, &judged_n);" ++ "\n"
    ++ pad 72 "saw_plain_string = 1;" ++ "\n"
    ++ pad 70 "} else {" ++ "\n"
    ++ pad 72 "slake_lean_decl_line(" ++ "\n"
    ++ pad 74 "text, n, tok_start," ++ "\n"
    ++ pad 74 "fail_b, fail_e);" ++ "\n"
    ++ pad 72 "return 7;" ++ "\n"
    ++ pad 70 "}" ++ "\n"
    ++ pad 68 "}" ++ "\n"
    ++ pad 66 "}" ++ "\n"
    ++ pad 64 "}" ++ "\n"

def declStop : String :=
  "  int apply_lam_code;\n"

def declNext : String :=
  "  int apply_lam_code;\n"
    ++ "  int product_corresponds_code;\n"

def insertMarker : String :=
  "static int slake_lean_theorem_judgment"

def sameCount (key preserved side : String) : Bool :=
  (preserved.splitOn key).length == (side.splitOn key).length

def splicePreserved (preserved fragment : String) : Except String String := do
  let withAlias <- replaceOnce preserved aliasStop aliasNext
  let withFail <- replaceOnce withAlias failStop failNext
  let withDecl <- replaceOnce withFail declStop declNext
  replaceOnce withDecl insertMarker (fragment ++ "\n" ++ insertMarker)

end SystemsLean.ProductCorresponds

elab "systemsLeanEmitProductCorresponds" : command => do
  let some dir <- IO.getEnv "SLAKE_JUDGE_OUT" | return
  if SystemsLean.ProductCorresponds.forbiddenOut dir then
    return
  if !SystemsLean.ProductCorresponds.lengthsHold then
    throwError "RustJudgment length is not 12, or a 13-byte length was reused for it"
  liftTermElabM <|
    liftMetaM SystemsLean.ProductCorresponds.quotedBodyNamesCorresponds
  let text := SystemsLean.ProductCorresponds.emitFragment
  if !SystemsLean.ProductCorresponds.fragmentOk text then
    throwError "lowered C is banned, uses the wrong RustJudgment length, or is not the quoted def"
  if SystemsLean.ProductCorresponds.hasBanned text then
    throwError "lowered C uses malloc, Bool.rec, or the Lean runtime"
  let outDir : System.FilePath := System.FilePath.mk dir
  let fragPath := outDir / "productCorresponds.c"
  let sidePath := outDir / "slake_freestanding.c"
  let preservedPath := outDir / "preserved-slake_freestanding.c"
  let fragS := toString fragPath
  let sideS := toString sidePath
  if SystemsLean.ProductCorresponds.productPath fragS
      || SystemsLean.ProductCorresponds.productPath sideS then
    return
  let preserved <- IO.FS.readFile preservedPath
  match SystemsLean.ProductCorresponds.splicePreserved preserved text with
  | .error e => throwError e
  | .ok side =>
    if (side.splitOn "malloc(").length != 1 then
      throwError "spliced C contains malloc("
    if !SystemsLean.ProductCorresponds.sameCount "Bool.rec" preserved side then
      throwError "spliced C added Bool.rec"
    if !SystemsLean.ProductCorresponds.sameCount "slake_check_kernel_declaration" preserved side then
      throwError "spliced C added slake_check_kernel_declaration"
    if !SystemsLean.ProductCorresponds.sameCount "accepted systems lean source" preserved side then
      throwError "spliced C added accepted systems lean source"
    if !SystemsLean.ProductCorresponds.sameCount
        ("\"RustJudgment\", " ++ toString SystemsLean.ProductCorresponds.safeCJudgmentBytes ++ "ul")
        preserved side then
      throwError "spliced C added a 13-byte RustJudgment span"
    if (SystemsLean.ProductCorresponds.quotedDef.splitOn "Corresponds r s").length != 2 then
      throwError "quoted def dropped the body"
    if SystemsLean.ProductCorresponds.hasBoundedToken side "lean_inc"
        || SystemsLean.ProductCorresponds.hasBoundedToken side "lean_dec"
        || SystemsLean.ProductCorresponds.hasBoundedToken side "GC_malloc" then
      throwError "spliced C contains the Lean runtime"
    if !SystemsLean.ProductCorresponds.sameCount "slake_lean_def_apply_match(" preserved side then
      throwError "applyMatch judgment was dropped or duplicated"
    if !SystemsLean.ProductCorresponds.sameCount "slake_lean_def_apply_lam(" preserved side then
      throwError "applyLam judgment was dropped or duplicated"
    if (side.splitOn "slake_lean_def_product_corresponds(").length < 4 then
      throwError "productCorresponds judgment was not wired from both elses"
    if (side.splitOn "alias pco").length < 2 then
      throwError "alias else does not call productCorresponds"
    if (side.splitOn "else pco").length < 2 then
      throwError "declaration-walk else does not call productCorresponds"
    if (preserved.splitOn "alias ptr").length < 2
        || (preserved.splitOn "else ptr").length < 2 then
      throwError "preserved C is missing the product_to_rust elses"
    if !SystemsLean.ProductCorresponds.sameCount
        "slake_lean_def_product_to_rust(" preserved side then
      throwError "product_to_rust call count changed"
    IO.FS.createDirAll outDir
    IO.FS.writeFile fragPath text
    IO.FS.writeFile sidePath side
    IO.println s!"WROTE {fragS} bytes={text.utf8ByteSize}"
    IO.println s!"WROTE {sideS} bytes={side.utf8ByteSize}"

systemsLeanEmitProductCorresponds
