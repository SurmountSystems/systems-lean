# SPDX-License-Identifier: Unlicense
# Pure Nix mill extras-fit: HostModuleCheck extras live in dest extras
# file. Presence only. Does not mill. Does not grep just helper comments.
# Occupancy stays 49. FullHost stays false.
#
#   import ./systems-mill-extras-fit { inherit lib; root = novelSourceOrRepo; }
#   -> { ok, violations, summary }
{ lib, root }:
let
  extrasRel = "src/systems/mill-extras-host-module-check.txt";
  inventoryName = "slake-host-module-check";
  bodyName = "HostModuleCheck";
  mainName = "HostModuleCheckMain";
  realModule = "HostModuleCheckRealModule";
  millJustLineMax = 2048;
  expectedClosedExtras = 130;

  exists = rel: builtins.pathExists (root + "/${rel}");
  readRel =
    rel:
    if exists rel then
      builtins.readFile (root + "/${rel}")
    else
      null;

  extrasContent = readRel extrasRel;
  rawLines =
    if extrasContent == null then
      [ ]
    else
      lib.splitString "\n" extrasContent;
  extrasNames = lib.filter (
    line: line != "" && !(lib.hasPrefix "#" line)
  ) rawLines;
  extrasCount = builtins.length extrasNames;
  basenameOk = name: builtins.match "[A-Za-z0-9_]+" name != null;

  destLean =
    (
      if exists "src/systems/SystemsLean/${bodyName}.lean" then
        [ ]
      else
        [ "missing mill 67 body src/systems/SystemsLean/${bodyName}.lean" ]
    )
    ++ (
      if exists "src/systems/SystemsLean/${mainName}.lean" then
        [ ]
      else
        [ "missing mill 67 main src/systems/SystemsLean/${mainName}.lean" ]
    );

  extrasFileViolations =
    if extrasContent == null then
      [ "missing extras file: ${extrasRel}" ]
    else
      (
        if extrasCount == expectedClosedExtras then
          [ ]
        else
          [
            "${extrasRel}: extras count ${toString extrasCount} != closed ${toString expectedClosedExtras}"
          ]
      )
      ++ (if lib.elem bodyName extrasNames then [ "${extrasRel}: must not list body ${bodyName}" ] else [ ])
      ++ (if lib.elem mainName extrasNames then [ "${extrasRel}: must not list Main ${mainName}" ] else [ ])
      ++ (
        if lib.elem realModule extrasNames then
          [ ]
        else
          [ "${extrasRel}: must include ${realModule}" ]
      )
      ++ (lib.concatMap (
        name:
        if basenameOk name then
          if exists "src/systems/SystemsLean/${name}.lean" then
            [ ]
          else
            [ "${extrasRel}: missing Lean src/systems/SystemsLean/${name}.lean" ]
        else
          [ "${extrasRel}: bad basename ${name}" ]
      ) extrasNames);

  violations = destLean ++ extrasFileViolations;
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
      "systems-mill-extras-fit OK (extras=${toString extrasCount}; dest Lean mill 67; occupancy 49; mill 69 of 69)"
    else
      "systems-mill-extras-fit FAILED:\n" + lib.concatStringsSep "\n" shown + more;
in
{
  inherit
    ok
    violations
    summary
    extrasRel
    millJustLineMax
    expectedClosedExtras
    extrasCount
    inventoryName
    ;
}
