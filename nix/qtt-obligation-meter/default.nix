# Evidence text to ten obligation rows. Pure Nix. No checker run.
# Clause ids name Spec 2. This file is not a second encoding.
let
  escapeRegex = s:
    builtins.replaceStrings
      [ "\\" "." "*" "+" "?" "(" ")" "[" "]" "{" "}" "|" "^" "$" ]
      [ "\\\\" "\\." "\\*" "\\+" "\\?" "\\(" "\\)" "\\[" "\\]" "\\{" "\\}" "\\|" "\\^" "\\$" ]
      s;

  flatten = s:
    builtins.replaceStrings [ "\n" "\r" ] [ " " " " ] s;

  hasInfix = needle: hay:
    builtins.match (".*" + escapeRegex needle + ".*") (flatten hay) != null;

  mult1ExactlyOnceNote = "clause 3.5 allows at most once";

  grade = evidence:
    let
      text =
        if builtins.isString evidence then evidence
        else builtins.throw "qtt-obligation-meter grade expects a string";
      erasedReject = hasInfix "erased value demanded at runtime" text;
      acceptedExactly =
        hasInfix "accepted exactly-once" text
        || hasInfix "accepted exactly once" text;
      unusedLinear =
        hasInfix "linear value not used" text
        || hasInfix "unused linear value" text;
      omegaPass = hasInfix "omega fixture pass" text;
      omegaFail = hasInfix "omega fixture fail" text;
      compilerSources = hasInfix "compiler sources were typechecked" text;
      stamped = hasInfix "stamped" text;
      axiom = hasInfix "axiom" text;
      mentionsLean435 = hasInfix "Lean 4.35" text;
      mentionsQuantitativeGrades = hasInfix "quantitative grades" text;
      mentionsTypechecked = hasInfix "typechecked" text;
      acceptedKernel = hasInfix "accepted kernel declaration" text;
      grade0 = hasInfix "grade 0" text;
      grade1 = hasInfix "grade 1" text;
      unrestricted = hasInfix "unrestricted" text;
      provedIso = hasInfix "proved isomorphism" text;
      isoName =
        hasInfix "Corresponds" text
        || hasInfix "toSafeC" text
        || hasInfix "toRust" text;
      libraryTypecheckPhrase =
        hasInfix "Mathlib was typechecked" text
        || hasInfix "library was typechecked" text;
    in
      [
        {
          name = "mult0-erased";
          specClause = "3.4";
          status = if erasedReject then "pass" else "untested";
          note = "erased-at-runtime reject";
        }
        {
          name = "mult1-exactly-once";
          specClause = "3.5";
          status = if acceptedExactly then "pass" else "untested";
          note = mult1ExactlyOnceNote;
        }
        {
          # An unused linear reject is fail, not a pass. This row has no pass.
          name = "mult1-at-most-once";
          specClause = "3.5";
          status = if unusedLinear then "fail" else "untested";
          note = "unused linear reject is fail, not a pass";
        }
        {
          name = "mult-omega";
          specClause = "3.6";
          status =
            if omegaFail then "fail"
            else if omegaPass then "pass"
            else "untested";
          note = "omega fixture result only";
        }
        {
          name = "slake-full-typecheck";
          specClause = "3.10 and 4.2";
          status =
            if compilerSources && (! stamped) && (! axiom) then "pass"
            else "untested";
          note = "compiler-sources phrase only, blocked by stamped or axiom";
        }
        {
          name = "lean435-qtt";
          specClause = "4.1";
          status =
            if mentionsLean435
              && mentionsQuantitativeGrades
              && mentionsTypechecked
              && (! axiom)
              && (! acceptedKernel)
            then "pass"
            else "untested";
          note = "stage name plus the two required words; no axiom; no accepted kernel declaration";
        }
        {
          name = "idris-multiplicity";
          specClause = "2.2 item 2";
          status =
            if grade0 && grade1 && unrestricted then "pass" else "untested";
          note = "three Idris grade substrings together";
        }
        {
          name = "isomorphism-corresponds";
          specClause = "3.32 and 3.52";
          status = if provedIso && isoName then "pass" else "untested";
          note = "needs the isomorphism phrase plus Corresponds, toSafeC, or toRust";
        }
        {
          # Constant. No evidence phrase can pass this row.
          name = "lockfree";
          specClause = "3.37";
          status = "untested";
          note = "no pass phrase; a thread sample is not a pass";
        }
        {
          name = "mathlib-library";
          specClause = "finish line after Lean 4.35";
          status = if libraryTypecheckPhrase then "pass" else "untested";
          note = "library typecheck phrase only";
        }
      ];

  countStatus = want: rows:
    builtins.length (builtins.filter (row: row.status == want) rows);

  realTypecheckNames = [
    "slake-full-typecheck"
    "lean435-qtt"
    "mathlib-library"
  ];

  countsOf = rows: {
    pass = countStatus "pass" rows;
    fail = countStatus "fail" rows;
    untested = countStatus "untested" rows;
    realTypecheckPasses = builtins.length (
      builtins.filter
        (row: builtins.elem row.name realTypecheckNames && row.status == "pass")
        rows
    );
  };

  fixtureEvidence = "erased value demanded at runtime; linear value not used";

  absentFromFixture = [
    "accepted exactly-once"
    "accepted exactly once"
    "omega fixture pass"
    "omega fixture fail"
    "compiler sources were typechecked"
    "Lean 4.35"
    "quantitative grades"
    "typechecked"
    "grade 0"
    "grade 1"
    "unrestricted"
    "proved isomorphism"
    "Mathlib was typechecked"
    "library was typechecked"
    "stamped"
    "axiom"
  ];

  fixtureRows = grade fixtureEvidence;
  fixtureCounts = countsOf fixtureRows;

  expectedNames = [
    "mult0-erased"
    "mult1-exactly-once"
    "mult1-at-most-once"
    "mult-omega"
    "slake-full-typecheck"
    "lean435-qtt"
    "idris-multiplicity"
    "isomorphism-corresponds"
    "lockfree"
    "mathlib-library"
  ];

  expectedClauses = [
    "3.4"
    "3.5"
    "3.5"
    "3.6"
    "3.10 and 4.2"
    "4.1"
    "2.2 item 2"
    "3.32 and 3.52"
    "3.37"
    "finish line after Lean 4.35"
  ];

  expectedStatus = [
    "pass"
    "untested"
    "fail"
    "untested"
    "untested"
    "untested"
    "untested"
    "untested"
    "untested"
    "untested"
  ];

  rowChecks =
    builtins.genList (i:
      let
        row = builtins.elemAt fixtureRows i;
      in
        row.name == builtins.elemAt expectedNames i
        && row.specClause == builtins.elemAt expectedClauses i
        && row.status == builtins.elemAt expectedStatus i
    ) 10;

  exactlyRow = builtins.elemAt fixtureRows 1;
  lockfreeRow = builtins.elemAt fixtureRows 8;

  statusLine = builtins.concatStringsSep ", " (
    builtins.map (row: row.name + "=" + row.status) fixtureRows
  );

  fixtureOk =
    fixtureEvidence == "erased value demanded at runtime; linear value not used"
    && builtins.stringLength fixtureEvidence == 55
    && builtins.all (phrase: hasInfix phrase fixtureEvidence == false) absentFromFixture
    && builtins.length fixtureRows == 10
    && builtins.all (ok: ok) rowChecks
    && hasInfix "clause 3.5 allows at most once" exactlyRow.note
    && exactlyRow.status == "untested"
    && lockfreeRow.status == "untested"
    && fixtureCounts.pass == 1
    && fixtureCounts.fail == 1
    && fixtureCounts.untested == 8
    && fixtureCounts.realTypecheckPasses == 0;

  fixtureResult =
    if fixtureOk then {
      rows = fixtureRows;
      counts = fixtureCounts;
    }
    else builtins.throw (
      "qtt-obligation-meter fixture diverged"
      + " pass=" + toString fixtureCounts.pass
      + " fail=" + toString fixtureCounts.fail
      + " untested=" + toString fixtureCounts.untested
      + " realTypecheckPasses=" + toString fixtureCounts.realTypecheckPasses
      + " rows=" + statusLine
    );
in
{
  rows = fixtureResult.rows;
  counts = fixtureResult.counts;
  grade = grade;
}
