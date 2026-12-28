# SPDX-License-Identifier: Unlicense
# Mathlib harness gate. Fail closed while slakeOwnsPackageTypecheck is
# not true. This stub is the gate. It does not walk, fetch, clone,
# lake-require, or typecheck mathlib. No readDir of library trees.
# Occupancy 49. FullHost false. Do not mill. Mills 55 through 69 stay.
# HostKernel.lean 779 closed. Dual clocks unadded.
# Spec: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 6.3
# (cite only; do not paste). Same clause in 0002_Systems_Lean.lean.
#
#   import ./mathlib-harness { inherit lib; root = novelSourceOrRepo; }
#   -> { ok, violations, summary, ownsElab, ownsHit, ownsDrop }
#
# Named flake package: mathlib-harness. Humans invoke
# nix build .#mathlib-harness. Skip-success is a silent lie.
# Not a flake check: throw at eval would poison just check-remote keep-going.
# Overlay slakeOwnsPackageTypecheck = true is not living Lean.
{ lib, root, slakeOwnsPackageTypecheck ? null }:
let
  specs = import ./specs.nix;
  inherit (specs) ownsPkgName lakeRels mathlibNeedles;
  has = import ../string-contains.nix;

  exists = rel: builtins.pathExists (root + "/${rel}");
  readRel = rel: if exists rel then builtins.readFile (root + "/${rel}") else null;

  parseBool = name: text:
    let
      parts = lib.splitString "def ${name} : Bool :=" text;
      n = builtins.length parts;
    in
    if n < 2 then null
    else
      let
        rest = lib.removeSuffix "\r" (
          builtins.head (lib.splitString "\n" (builtins.elemAt parts (n - 1)))
        );
        toks = lib.filter (t: t != "") (lib.splitString " " rest);
        tok = if toks == [ ] then "" else builtins.head toks;
      in
      if tok == "false" then false else if tok == "true" then true else null;

  boolOf = rel: name:
    let t = readRel rel;
    in if t == null then null else parseBool name t;

  ownsElab = boolOf specs.elabMeetRel ownsPkgName;
  ownsHit = boolOf specs.keptHitRel ownsPkgName;
  ownsDrop = boolOf specs.keptDropRel ownsPkgName;
  ownsVals = [ ownsElab ownsHit ownsDrop ];

  missingOne = rel: val:
    if val == null then
      [ "missing or unparsed def ${ownsPkgName} : Bool := in ${rel} (fail closed)" ]
    else [ ];

  missingBool =
    missingOne specs.elabMeetRel ownsElab
    ++ missingOne specs.keptHitRel ownsHit
    ++ missingOne specs.keptDropRel ownsDrop;

  livingTrue = lib.all (v: v == true) ownsVals;
  livingFalse = lib.all (v: v == false) ownsVals;

  gateViolations =
    if missingBool != [ ] then missingBool
    else if livingFalse then
      [
        "${ownsPkgName} is false in ElabMeet.lean, KeptHitKernel.lean, and KeptDrop.lean; mathlib harness gated; Lake still owns package typecheck; this stub will not walk, fetch, clone, lake-require, or typecheck mathlib"
      ]
    else if livingTrue then
      [
        "${ownsPkgName} is true in the three living Lean files; this stub still does not walk, fetch, clone, lake-require, or typecheck mathlib (walker is not this stub)"
      ]
    else
      [
        "${ownsPkgName} is not uniformly true or false across ElabMeet.lean, KeptHitKernel.lean, and KeptDrop.lean (fail closed; mixed living Bool)"
      ];

  overlayViolations =
    if slakeOwnsPackageTypecheck == true && !livingTrue then
      [ "overlay slakeOwnsPackageTypecheck = true is not living Lean (fail closed)" ]
    else [ ];

  lakeHits = lib.concatMap (rel:
    let t = readRel rel;
    in if t == null then [ ]
    else lib.concatMap (needle:
      if has needle t then
        [ "${rel}: mathlib dependency needle ${needle} (this stub does not add mathlib as a Lake or flake dependency)" ]
      else [ ]
    ) mathlibNeedles
  ) lakeRels;

  violations = gateViolations ++ overlayViolations ++ lakeHits;
  # Hard false: skip-success is a silent lie. This stub is the gate.
  ok = false;
  summary =
    "mathlib-harness FAILED: gated on ${ownsPkgName} until that living Bool is true. Spec 0002 Clause 6.3. This stub does not walk mathlib. Occupancy ${toString specs.occupancyStay}. FullHost false. HostKernel.lean ${toString specs.hostKernelClosed} closed. Mills ${toString specs.millStayLo} through ${toString specs.millStayHi} stay.\n"
    + lib.concatStringsSep "\n" violations;
in
{
  inherit ok violations summary ownsElab ownsHit ownsDrop livingTrue livingFalse;
}
