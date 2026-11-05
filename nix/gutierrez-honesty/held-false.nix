# SPDX-License-Identifier: Unlicense
# Held-false close. Nix source a later eval can import. Flake not wired.
# This file does not run that eval.
#
#   import ./nix/gutierrez-honesty/held-false.nix { inherit lib; root = ./.; }
#
# When every held-false condition stays false, the result record has
# ok true and an empty violations list.
# When any held-false condition is true, this throws the summary.
# A throw is the failure. The success record is not returned in that case.
#
# Fail closed when any of these become true:
#   slakeOwnsPackageTypecheck true
#   FullHost (elabMeetFullHostElaborateRemains) true
#   occupancy other than 49
#   a file named FastSafeC.lean or FastC.lean
#   HostKernel.lean line count other than 779
#
# A comment is not a passing allocate. This file does not read C
# and does not treat comment text as an allocate. Constants below
# stay false, 49, and 779. Overlay arguments default to null.
# Passing true is a silent claim and fails closed. It is not a default.
{
  lib,
  root,
  slakeOwnsPackageTypecheck ? null,
  fullHost ? null,
  occupancy ? null,
  hostKernelLines ? null,
}:
let
  has = import ../string-contains.nix;

  occupancyStay = 49;
  hostKernelClosed = 779;
  ownsPkgHeld = false;
  fullHostHeld = false;

  ownsPkgName = "slakeOwnsPackageTypecheck";
  fullHostName = "elabMeetFullHostElaborateRemains";
  systemsRel = "src/systems";
  lean4Rel = "src/lean4";
  elabRel = "src/systems/SystemsLean/ElabMeet.lean";
  occupancyWalkRel = "src/systems/SystemsLean/OccupancyWalk.lean";
  occupancyProbeRel = "src/systems/SystemsLean/OccupancyProbe.lean";
  hostKernelRel = "src/systems/SystemsLean/HostKernel.lean";
  occupancyDef = "def namedClosedHostModuleCheckParityProgramTermSmallSubsetNames";
  occupancyLen49 = ".length == 49";
  occupancyLen50 = ".length == 50";
  forbiddenBases = [ "FastSafeC.lean" "FastC.lean" ];

  flag = cond: msg: if cond then [ msg ] else [ ];
  exists = rel: builtins.pathExists (root + "/${rel}");
  readRel = rel: if exists rel then builtins.readFile (root + "/${rel}") else null;

  # Newline count. Same split as nix/slake-remaining-distance.
  # The count is the number of newline bytes, which is what wc -l prints.
  lineCount = text:
    let n = builtins.length (lib.splitString "\n" text);
    in if n == 0 then 0 else n - 1;

  isForbidden = name: builtins.elem name forbiddenBases;

  # One directory walk. Forbidden basenames fail closed wherever
  # they sit under the given root. Lean files are read for bools.
  scan = dir:
    if !(builtins.pathExists dir) then { forbidden = [ ]; leans = [ ]; }
    else
      let
        ents = builtins.readDir dir;
        names = builtins.attrNames ents;
        step = name:
          let
            p = dir + "/${name}";
            kind = ents.${name};
            hereForbidden = if isForbidden name then [ p ] else [ ];
            hereLean =
              if kind == "regular" && lib.hasSuffix ".lean" name && !(isForbidden name)
              then [ p ]
              else [ ];
            sub =
              if kind == "directory" then scan p
              else { forbidden = [ ]; leans = [ ]; };
          in {
            forbidden = hereForbidden ++ sub.forbidden;
            leans = hereLean ++ sub.leans;
          };
        parts = map step names;
      in {
        forbidden = lib.concatMap (p: p.forbidden) parts;
        leans = lib.concatMap (p: p.leans) parts;
      };

  systemsScan =
    if exists systemsRel then scan (root + "/${systemsRel}")
    else { forbidden = [ ]; leans = [ ]; };
  lean4Scan =
    if exists lean4Rel then scan (root + "/${lean4Rel}")
    else { forbidden = [ ]; leans = [ ]; };

  # One directory level only. Catches a forbidden basename dropped at
  # the repo root or directly under src, without walking the whole tree.
  namesAt = rel:
    let dir = if rel == "" then root else root + "/${rel}";
    in if builtins.pathExists dir then builtins.attrNames (builtins.readDir dir) else [ ];
  forbiddenAt = rel:
    map (name:
      (if rel == "" then root else root + "/${rel}") + "/${name}"
    ) (lib.filter isForbidden (namesAt rel));

  valuesAfter = name: text:
    let
      parts = lib.splitString ("def ${name} : Bool :=") text;
      tails = if builtins.length parts < 2 then [ ] else lib.drop 1 parts;
    in
    map (tail:
      let
        rest = lib.removeSuffix "\r" (builtins.head (lib.splitString "\n" tail));
        toks = lib.filter (t: t != "") (lib.splitString " " rest);
        tok = if toks == [ ] then "" else builtins.head toks;
      in
      if tok == "false" then false else if tok == "true" then true else null
    ) tails;

  boolViolations = name: label: path:
    lib.concatMap (v:
      if v == true then [ "${label} is true in ${path} (must stay false)" ]
      else if v == null then
        [ "${label} is not the token false in ${path} (must stay false; unparsed def fails closed)" ]
      else [ ]
    ) (valuesAfter name (builtins.readFile path));

  needFalse = name: label: rel:
    let
      t = readRel rel;
      hits = if t == null then [ ] else valuesAfter name t;
      hasFalse = builtins.elem false hits;
      bad = builtins.elem true hits || builtins.elem null hits;
    in
    if t == null then [ "missing living Bool ${label} in ${rel}" ]
    else if hits == [ ] then [ "missing living Bool ${label} in ${rel}" ]
    else if hasFalse && !bad then [ ]
    else [ ];

  occupancyN =
    let
      t = readRel occupancyWalkRel;
      parts = if t == null then [ ] else lib.splitString occupancyDef t;
      odds =
        if builtins.length parts < 2 then [ ]
        else
          lib.filter (p: lib.mod p.i 2 == 1) (
            lib.imap0 (i: s: { inherit i s; }) (
              lib.splitString "\"" (builtins.head (lib.splitString "]" (builtins.elemAt parts 1)))
            )
          );
      names = lib.filter
        (s: builtins.match "SystemsLean[.][A-Za-z0-9]+" s != null)
        (map (p: p.s) odds);
    in
    if t == null || builtins.length parts < 2 then null else builtins.length names;

  probeText = readRel occupancyProbeRel;
  occupancyProbe50 = probeText != null && has occupancyLen50 probeText;
  occupancyProbe49 = probeText != null && has occupancyLen49 probeText;

  hkText = readRel hostKernelRel;
  hkLines = if hkText == null then null else lineCount hkText;

  constantViolations =
    flag ownsPkgHeld
      "slakeOwnsPackageTypecheck held true in held-false.nix (must stay false)"
    ++ flag fullHostHeld
      "FullHost held true in held-false.nix (must stay false)"
    ++ flag (occupancyStay != 49)
      "occupancy stay is ${toString occupancyStay} (must stay 49)"
    ++ flag (hostKernelClosed != 779)
      "HostKernel.lean closed line is ${toString hostKernelClosed} (must stay 779)";

  overlayViolations =
    flag (slakeOwnsPackageTypecheck == true)
      "slakeOwnsPackageTypecheck true (must stay false; silent claim fail-closed)"
    ++ flag (fullHost == true)
      "FullHost true (must stay false; silent claim fail-closed)"
    ++ (
      if occupancy == null then [ ]
      else flag (occupancy != occupancyStay)
        "occupancy claim ${toString occupancy} (must stay ${toString occupancyStay})"
    )
    ++ (
      if hostKernelLines == null then [ ]
      else flag (hostKernelLines != hostKernelClosed)
        "HostKernel.lean line claim ${toString hostKernelLines} (must stay ${toString hostKernelClosed})"
    );

  treeViolations =
    flag (!(exists systemsRel))
      "missing ${systemsRel} (cannot prove FastSafeC.lean and FastC.lean are absent, and cannot read held-false bools)"
    ++ flag (exists systemsRel && systemsScan.leans == [ ])
      "no Lean files under ${systemsRel} (cannot prove slakeOwnsPackageTypecheck and FullHost stay false)"
    ++ map (p: "forbidden module file exists: ${p} (a file named FastSafeC.lean or FastC.lean is not a product module)")
      (systemsScan.forbidden ++ lean4Scan.forbidden ++ forbiddenAt "" ++ forbiddenAt "src");

  ownsViolations =
    lib.concatMap (boolViolations ownsPkgName "slakeOwnsPackageTypecheck") systemsScan.leans;
  fullViolations =
    lib.concatMap (boolViolations fullHostName "FullHost") systemsScan.leans;

  elabViolations =
    needFalse ownsPkgName "slakeOwnsPackageTypecheck" elabRel
    ++ needFalse fullHostName "FullHost" elabRel;

  occupancyViolations =
    (
      if occupancyN == null then [ "missing occupancy names list in ${occupancyWalkRel}" ]
      else flag (occupancyN != occupancyStay)
        "occupancy names counted ${toString occupancyN} (must stay ${toString occupancyStay})"
    )
    ++ (
      if probeText == null then [ "missing file: ${occupancyProbeRel}" ]
      else
        flag occupancyProbe50 "${occupancyProbeRel}: living occupancy length is 50"
        ++ flag (!occupancyProbe49) "${occupancyProbeRel}: missing living occupancy length 49"
    );

  hkViolations =
    if hkLines == null then [ "missing file: ${hostKernelRel}" ]
    else flag (hkLines != hostKernelClosed)
      "HostKernel.lean line count is ${toString hkLines} (must stay ${toString hostKernelClosed})";

  violations =
    constantViolations
    ++ overlayViolations
    ++ treeViolations
    ++ ownsViolations
    ++ fullViolations
    ++ elabViolations
    ++ occupancyViolations
    ++ hkViolations;

  ok = violations == [ ];
  summary =
    if ok then
      "held-false OK (slakeOwnsPackageTypecheck false; FullHost false; occupancy ${toString occupancyN}; FastSafeC.lean absent; FastC.lean absent; HostKernel.lean ${toString hkLines})"
    else
      "held-false FAILED:\n" + lib.concatStringsSep "\n" violations;

  result = {
    inherit ok violations summary occupancyN hkLines;
    fastSafeCAbsent =
      systemsScan.forbidden == [ ]
      && lean4Scan.forbidden == [ ]
      && forbiddenAt "" == [ ]
      && forbiddenAt "src" == [ ];
    inherit ownsPkgHeld fullHostHeld occupancyStay hostKernelClosed;
  };
in
if ok then result else throw summary
