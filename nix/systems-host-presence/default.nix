# SPDX-License-Identifier: Unlicense
# Pure Nix systems host presence: skeleton files, unit-surface tokens,
# SYSTEMS_LEAN_HOST Lean modules (Mult..SelfHostBody), and tree-wide banned-jargon
# walk under src/systems. Fail-closed on missing paths, honesty tokens, or
# forbidden jargon. No bash, no ripgrep, no Python.
#
#   import ./systems-host-presence { inherit lib; root = novelSourceOrRepo; }
#   -> { ok, violations, summary }
#
# Specs data: ./specs.nix. Flake: checks.systems-host-presence.
# Pins dest Lean, dest C, or flake attrs. Does not grep just recipe comments.
# occupancy 49 dest is OccupancyTheorems. regenerate-product-path dest is Capable.
# Mill 69 is nix/systems-mill-inventory.nix. Occupancy stays 49.
# slakeOwnsPackageTypecheck stays false. FullHost stays false.
{ lib, root }:
let
  specs = import ./specs.nix;
  inherit (specs)
    requiredFiles
    hostLeans
    unitSurfaceSpecs
    hostSpecs
    jargonWalkRoot
    jargonWalkSkipDirs
    jargonWalkExtensions
    jargonForbidden
    ;

  exists = rel: builtins.pathExists (root + "/${rel}");
  readRel =
    rel:
    if exists rel then
      builtins.readFile (root + "/${rel}")
    else
      null;

  # Do not use lib.hasInfix (regex match): stack-overflows on large files in CI.
  # See nix/string-contains.nix (NixOS/nix#2147 / libstdc++ long-string RE).
  has = import ../string-contains.nix;

  # Every token in `all` must appear; each list in `anyGroups` needs at least one.
  checkContent =
    rel: content:
    {
      all ? [ ],
      anyGroups ? [ ],
    }:
    (lib.concatMap (
      t: if has t content then [ ] else [ "${rel}: missing token ${t}" ]
    ) all)
    ++ (lib.concatMap (
      group:
      if lib.any (t: has t content) group then
        [ ]
      else
        [ "${rel}: missing any of [${lib.concatStringsSep " | " group}]" ]
    ) anyGroups);

  destOccupancySpec = {
    rel = "src/systems/SystemsLean/OccupancyTheorems.lean";
    all = [
      "occupancy 49"
      "slakeOwnsPackageTypecheck stays false"
      "FullHost stays false"
      "Do not claim 50"
      "OccupancyTheorems"
    ];
  };

  destRegenerateSpec = {
    rel = "src/systems/SystemsLean/Capable.lean";
    all = [
      "regenerate-product-path"
      "def orderedPipelineRecipe : String := \"regenerate-product-path\""
    ];
  };

  destFlakeSpec = {
    rel = "flake.nix";
    all = [
      "systems-host-presence"
      "systems-mill-inventory"
    ];
  };

  destSpecs = [
    destOccupancySpec
    destRegenerateSpec
    destFlakeSpec
  ];

  destRequiredFiles = [ destFlakeSpec.rel ];
  allRequiredFiles = requiredFiles ++ destRequiredFiles;

  fileViolations = lib.concatMap (
    rel: if exists rel then [ ] else [ "missing file: ${rel}" ]
  ) allRequiredFiles;

  contentViolations = lib.concatMap (
    spec:
    let
      content = readRel spec.rel;
    in
    if content == null then
      [ ]
    else
      checkContent spec.rel content {
        all = spec.all or [ ];
        anyGroups = spec.anyGroups or [ ];
      }
  ) (unitSurfaceSpecs ++ hostSpecs ++ destSpecs);

  # Tree-wide banned jargon under src/systems (md/slake/lean/c/h).
  # Case-folded substring, fail-closed (stricter than word-boundary): can
  # false-positive on dipole/polemic/spines -- tighten only if a real hit appears.
  # Covers host Lean (no separate host-only pass). Skip Lake/VCS/cache dirs.
  # Former shell mill in check.sh; residual shell no longer greps jargon.
  hasJargonExt =
    name: lib.any (ext: lib.hasSuffix ext name) jargonWalkExtensions;

  walkJargon =
    rel:
    let
      abs = root + "/${rel}";
    in
    if !(builtins.pathExists abs) then
      [ ]
    else
      let
        entries = builtins.readDir abs;
      in
      lib.concatMap (
        name:
        let
          ty = entries.${name};
          child = "${rel}/${name}";
        in
        if ty == "directory" then
          if lib.elem name jargonWalkSkipDirs then
            [ ]
          else
            walkJargon child
        else if ty == "regular" && hasJargonExt name then
          [ child ]
        else
          [ ]
      ) (builtins.attrNames entries);

  jargonPaths = walkJargon jargonWalkRoot;

  jargonViolations = lib.concatMap (
    rel:
    let
      content = readRel rel;
      lower = if content == null then "" else lib.toLower content;
    in
    if content == null then
      [ "jargon walk: unreadable ${rel}" ]
    else
      lib.concatMap (
        word:
        if has word lower then
          [ "${rel}: forbidden jargon '${word}'" ]
        else
          [ ]
      ) jargonForbidden
  ) jargonPaths;

  violations = fileViolations ++ contentViolations ++ jargonViolations;
  ok = violations == [ ];
  maxShow = 40;
  shown = lib.take maxShow violations;
  more =
    let
      n = builtins.length violations;
    in
    if n > maxShow then "\n... and ${toString (n - maxShow)} more" else "";
  summary =
    if ok then
      "systems-host-presence OK (${toString (builtins.length allRequiredFiles)} required paths; unit-surface + SYSTEMS_LEAN_HOST Mult..SelfHostBody tokens; dest Lean occupancy 49 + regenerate-product-path; dest flake systems-host-presence; tree-wide jargon ban files=${toString (builtins.length jargonPaths)}; occupancy 49; mill 69 dest mill-inventory; slakeOwnsPackageTypecheck false; FullHost false)"
    else
      "systems-host-presence FAILED:\n" + lib.concatStringsSep "\n" shown + more;
in
{
  inherit
    ok
    violations
    summary
    requiredFiles
    hostLeans
    jargonPaths
    ;
}
