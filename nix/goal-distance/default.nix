# Classify evidence text into goal-distance counts.
# This file does not run a checker and does not typecheck any stage.
let
  escapeRegex = s:
    builtins.replaceStrings
      [ "\\" "." "*" "+" "?" "(" ")" "[" "]" "{" "}" "|" "^" "$" ]
      [ "\\\\" "\\." "\\*" "\\+" "\\?" "\\(" "\\)" "\\[" "\\]" "\\{" "\\}" "\\|" "\\^" "\\$" ]
      s;

  hasInfix = needle: hay:
    builtins.match (".*" + escapeRegex needle + ".*") hay != null;

  hasSuffix = suffix: s:
    let
      n = builtins.stringLength suffix;
      m = builtins.stringLength s;
    in
      m >= n && builtins.substring (m - n) n s == suffix;

  stripCr = s:
    if hasSuffix "\r" s then
      builtins.substring 0 (builtins.stringLength s - 1) s
    else
      s;

  linesOf = text:
    builtins.filter (s: s != "") (
      builtins.map stripCr (
        builtins.filter builtins.isString (builtins.split "\n" text)
      )
    );

  tokensOf = line:
    builtins.filter (t: t != "") (
      builtins.filter builtins.isString (builtins.split "[ \t]+" line)
    );

  isPathLike = tok:
    hasInfix "/" tok
    || hasSuffix ".lean" tok
    || hasSuffix ".c" tok
    || hasSuffix ".txt" tok;

  firstPath = toks:
    let
      found = builtins.filter isPathLike toks;
    in
      if found == [] then null else builtins.head found;

  endsWithName = name: path:
    path == name || hasSuffix ("/" + name) path;

  isSlakePath = path:
    path != null && (
      endsWithName "slake_freestanding.c" path
      || endsWithName "Mult.lean" path
      || endsWithName "SafeC.lean" path
    );

  isLeanPath = path:
    path != null && hasSuffix ".lean" path;

  isMathlibPath = path:
    path != null && (hasInfix "Mathlib/" path || hasInfix "mathlib/" path);

  isSpecimenPath = path:
    path != null && (
      path == "accept-kernel.txt"
      || hasSuffix "/accept-kernel.txt" path
    );

  pathTokenIs = name: tok:
    tok == name || hasSuffix ("/" + name) tok;

  adjacent = a: b: toks:
    let
      n = builtins.length toks;
    in
      if n < 2 then false
      else
        builtins.foldl'
          (acc: i:
            acc || (
              builtins.elemAt toks i == a
              && builtins.elemAt toks (i + 1) == b
            ))
          false
          (builtins.genList (i: i) (n - 1));

  countWhere = pred: xs:
    builtins.foldl' (n: x: if pred x then n + 1 else n) 0 xs;

  matchLibraryInt = line:
    let
      patterns = [
        ".*[Ll]ibrary size[^0-9]*([0-9]+).*"
        ".*[Ll]ibrary file total[^0-9]*([0-9]+).*"
        ".*[Ll]ibrary file count[^0-9]*([0-9]+).*"
        ".*[Ll]ibrary files[^0-9]*([0-9]+).*"
      ];
      found = builtins.foldl'
        (acc: pat:
          if acc != null then acc
          else
            let
              m = builtins.match pat line;
            in
              if m == null || m == [] then null else builtins.head m)
        null
        patterns;
    in
      if found == null then null else builtins.fromJSON found;

  librarySizeOf = lines:
    let
      hits = builtins.foldl'
        (acc: line:
          if acc != [] then acc
          else
            let
              n = matchLibraryInt line;
            in
              if n == null then [] else [ n ])
        []
        lines;
    in
      if hits == [] then "library size was not measured" else builtins.head hits;

  rowOf = line:
    let
      toks = tokensOf line;
      path = firstPath toks;
    in {
      inherit line toks path;
      kernelDecl = hasInfix "accepted kernel declaration" line;
      exactlyOnce = hasInfix "accepted exactly-once" line;
      reductionReject = hasInfix "rejected removed kernel reduction" line;
      threads32 = adjacent "32" "threads" toks && adjacent "state" "R" toks;
    };

  srcKernelAbsentOf = lines:
    builtins.foldl'
      (acc: line:
        let
          toks = tokensOf line;
        in
          acc || (
            builtins.foldl' (a: t: a || pathTokenIs "src/kernel" t) false toks
            && builtins.elem "absent" toks
          ))
      false
      lines;

  srcLeanKernelEmptyOf = lines:
    builtins.foldl'
      (acc: line:
        let
          toks = tokensOf line;
          mentions =
            builtins.foldl' (a: t: a || pathTokenIs "src/lean/kernel" t) false toks;
          listedOnly = hasInfix "listed only . and .." line;
          saysEmpty =
            mentions
            && builtins.elem "empty" toks
            && !(builtins.elem "not" toks)
            && !(builtins.elem "nonempty" toks)
            && !(builtins.elem "non-empty" toks);
        in
          acc || (mentions && listedOnly) || saysEmpty)
      false
      lines;

  analyze = text:
    let
      lines = linesOf text;
      rows = builtins.map rowOf lines;
    in {
      quantitativeStamps = countWhere (r: r.exactlyOnce) rows;
      threadsInStateR32 = countWhere (r: r.threads32) rows;
      slakeTypechecksSlake = {
        quantitativeStamps = countWhere (r: r.exactlyOnce && isSlakePath r.path) rows;
        typecheckCount = countWhere (r: r.kernelDecl && isSlakePath r.path) rows;
      };
      lean435 = {
        realFileKernelAccepts = countWhere (r: r.kernelDecl && !(isSpecimenPath r.path)) rows;
        specimenKernelAccepts = countWhere (r: r.kernelDecl && isSpecimenPath r.path) rows;
        quantitativeStamps = countWhere (r: r.exactlyOnce && isLeanPath r.path) rows;
        reductionRejects = countWhere (r: r.reductionReject) rows;
        srcKernelAbsent = srcKernelAbsentOf lines;
        srcLeanKernelEmpty = srcLeanKernelEmptyOf lines;
      };
      mathlib = {
        version = "v4.35.0";
        commit = "56a005855ea17e0b0958f73ec801ae140b0a1679";
        kernelDeclarationAccepts = countWhere (r: r.kernelDecl && isMathlibPath r.path) rows;
        quantitativeStamps = countWhere (r: r.exactlyOnce && isMathlibPath r.path) rows;
        librarySize = librarySizeOf lines;
      };
    };

  classify = text:
    if builtins.isString text then analyze text
    else builtins.throw "goal-distance classify expects evidence text";

  fixtureEvidence =
    "accepted kernel declaration accept-kernel.txt\n"
    + "accepted exactly-once Prelude.lean\n"
    + "rejected removed kernel reduction\n"
    + "src/lean/kernel listed only . and ..\n"
    + "src/kernel absent\n"
    + "sample 32 threads state R\n";

  fixtureExpected = {
    quantitativeStamps = 1;
    threadsInStateR32 = 1;
    slakeTypechecksSlake = {
      quantitativeStamps = 0;
      typecheckCount = 0;
    };
    lean435 = {
      realFileKernelAccepts = 0;
      specimenKernelAccepts = 1;
      quantitativeStamps = 1;
      reductionRejects = 1;
      srcKernelAbsent = true;
      srcLeanKernelEmpty = true;
    };
    mathlib = {
      version = "v4.35.0";
      commit = "56a005855ea17e0b0958f73ec801ae140b0a1679";
      kernelDeclarationAccepts = 0;
      quantitativeStamps = 0;
      librarySize = "library size was not measured";
    };
  };

  raw = classify fixtureEvidence;

  checks = [
    { name = "lean435.realFileKernelAccepts == 0"; ok = raw.lean435.realFileKernelAccepts == 0; }
    { name = "lean435.specimenKernelAccepts == 1"; ok = raw.lean435.specimenKernelAccepts == 1; }
    { name = "quantitativeStamps >= 1"; ok = raw.quantitativeStamps >= 1; }
    { name = "lean435.quantitativeStamps >= 1"; ok = raw.lean435.quantitativeStamps >= 1; }
    { name = "lean435.reductionRejects == 1"; ok = raw.lean435.reductionRejects == 1; }
    { name = "lean435.srcLeanKernelEmpty == true"; ok = raw.lean435.srcLeanKernelEmpty == true; }
    { name = "lean435.srcKernelAbsent == true"; ok = raw.lean435.srcKernelAbsent == true; }
    { name = "slakeTypechecksSlake.quantitativeStamps == 0"; ok = raw.slakeTypechecksSlake.quantitativeStamps == 0; }
    { name = "slakeTypechecksSlake.typecheckCount == 0"; ok = raw.slakeTypechecksSlake.typecheckCount == 0; }
    { name = "mathlib.kernelDeclarationAccepts == 0"; ok = raw.mathlib.kernelDeclarationAccepts == 0; }
    { name = "mathlib.quantitativeStamps == 0"; ok = raw.mathlib.quantitativeStamps == 0; }
    { name = "mathlib.librarySize == library size was not measured"; ok = raw.mathlib.librarySize == "library size was not measured"; }
    { name = "mathlib.version == v4.35.0"; ok = raw.mathlib.version == "v4.35.0"; }
    { name = "mathlib.commit == 56a005855ea17e0b0958f73ec801ae140b0a1679"; ok = raw.mathlib.commit == "56a005855ea17e0b0958f73ec801ae140b0a1679"; }
    { name = "threadsInStateR32 == 1"; ok = raw.threadsInStateR32 == 1; }
    {
      name = "threadsInStateR32 is not added into realFileKernelAccepts";
      ok = raw.lean435.realFileKernelAccepts == 0 && raw.threadsInStateR32 == 1;
    }
    {
      name = "threadsInStateR32 is not added into typecheckCount";
      ok = raw.slakeTypechecksSlake.typecheckCount == 0 && raw.threadsInStateR32 == 1;
    }
    { name = "fixtureResult == fixtureExpected"; ok = raw == fixtureExpected; }
  ];

  failed = builtins.filter (c: !c.ok) checks;

  fixtureResult =
    if failed == [] then raw
    else builtins.throw ("goal-distance fixture assert failed: " + (builtins.head failed).name);
in
{
  inherit classify fixtureEvidence fixtureExpected fixtureResult;
}
