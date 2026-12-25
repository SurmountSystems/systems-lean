/-
SPDX-License-Identifier: Unlicense

UNIT_SURFACE host surface. Module: SystemsLean.MissionAccountCheck
not freestanding C. ConsumeToken.
-/

import SystemsLean.MissionUseful
import SystemsLean.SpecLineAccount

namespace SystemsLean.MissionAccountCheck

def encodingPath : System.FilePath :=
  System.FilePath.mk "/home/hunter/Projects/surmount/specs/0002_Systems_Lean.lean"

/-- Verdict is a structure. useful is the Bool. There is no notUseful constructor. -/
def verdictNotUseful : SystemsLean.MissionUseful.Verdict -> Bool :=
  fun v => !v.useful

/-- At most 80 characters. A tab or newline in that prefix becomes a space. -/
def quoteAtMost80 (s : String) : String :=
  let cs := s.toList.take 80
  let flat := cs.map fun c => if c == '\n' || c == '\t' then ' ' else c
  String.ofList flat

def main (args : List String) : IO UInt32 := do
  let encodingFile :=
    (match args with
    | p :: _ => System.FilePath.mk p
    | [] => encodingPath)
  let counted <- SystemsLean.MissionUseful.quantify
  let text <- IO.FS.readFile encodingFile
  let parsed := SystemsLean.SpecLineAccount.parseMdTexts text
  let sources <- SystemsLean.SpecLineAccount.readProductLeanSources
  let decls := SystemsLean.SpecLineAccount.declsFromSources sources
  let accounted := SystemsLean.SpecLineAccount.accountFrom decls parsed
  let commentCase :=
    SystemsLean.MissionUseful.classifyText SystemsLean.MissionUseful.fixtureCommentOnly
  let sorryCase :=
    SystemsLean.MissionUseful.classifyText SystemsLean.MissionUseful.fixtureSorry
  let statusCase :=
    SystemsLean.MissionUseful.classifyText SystemsLean.MissionUseful.fixtureStatus
  let gradeCase :=
    SystemsLean.MissionUseful.classifyText SystemsLean.MissionUseful.fixtureStringGrade
  let checks : Array (Prod Bool String) := #[
    (counted.useful + counted.notUseful == counted.considered,
      "useful + notUseful = considered"),
    (verdictNotUseful commentCase, "classifyText comment-only is not useful"),
    (verdictNotUseful sorryCase, "classifyText sorry is not useful"),
    (verdictNotUseful statusCase, "classifyText status sentence is not useful"),
    (gradeCase.stringGradeIsNotClause35 == true, "stringGradeIsNotClause35"),
    (gradeCase.useful == false, "fixtureStringGrade is not useful"),
    (parsed.size == accounted.lineCount, "parsed.size = accounted.lineCount"),
    (accounted.everyIndexClassified == true, "every index classified"),
    (accounted.silentNormative == 0, "silentNormative = 0"),
    (accounted.bootstrapMarkedDone == false, "bootstrapMarkedDone is false"),
    (accounted.byteIdentityMarkedDone == false, "byteIdentityMarkedDone is false"),
    (accounted.fastSafeCBalanceMarkedDone == false,
      "fastSafeCBalanceMarkedDone is false")
  ]
  let mut rows : Array String := #[
    s!"useful={counted.useful} notUseful={counted.notUseful} considered={counted.considered}",
    s!"stringGradeIsNotClause35={counted.stringGradeIsNotClause35}",
    s!"gradeCase.stringGradeIsNotClause35={gradeCase.stringGradeIsNotClause35} gradeCase.useful={gradeCase.useful}",
    s!"parsed.size={parsed.size} lineCount={accounted.lineCount}",
    s!"everyIndexClassified={accounted.everyIndexClassified} silentNormative={accounted.silentNormative}",
    s!"bootstrapMarkedDone={accounted.bootstrapMarkedDone} byteIdentityMarkedDone={accounted.byteIdentityMarkedDone} fastSafeCBalanceMarkedDone={accounted.fastSafeCBalanceMarkedDone}",
    s!"commentOnlyNotUseful={verdictNotUseful commentCase} sorryNotUseful={verdictNotUseful sorryCase} statusNotUseful={verdictNotUseful statusCase}"
  ]
  let mut idx : Nat := 0
  for line in parsed do
    if SystemsLean.SpecLineAccount.classifyAgainst decls line parsed == SystemsLean.SpecLineAccount.IndexClass.silent then
      rows := rows.push s!"silent index={idx} {quoteAtMost80 line}"
    idx := idx + 1
  let mut code : UInt32 := 0
  for item in checks do
    let (ok, label) := item
    if ok then
      rows := rows.push s!"pass: {label}"
    else
      rows := rows.push s!"fail: {label}"
      code := 1
  if rows.isEmpty then
    return 1
  IO.println (String.intercalate "\n" rows.toList)
  return code

end SystemsLean.MissionAccountCheck

def main (args : List String) : IO UInt32 :=
  SystemsLean.MissionAccountCheck.main args
