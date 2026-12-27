# SPDX-License-Identifier: Unlicense
# Pure Nix mill packed-extras fence: mill 66 extras 34, mill 68 extras 16,
# mill 69 extras 0 from dest Lean millSlots. Presence only. Does not mill.
# Does not grep just helper comments. Living mill fence is 69 of 69.
# Occupancy stays 49. FullHost stays false.
#
#   import ./systems-mill-packed-extras.nix { inherit lib; root = novelSourceOrRepo; }
#   -> { ok, violations, summary, mill66ExtrasCount, mill68ExtrasCount, mill69ExtrasCount }
{ lib, root }:
let
  millInv = import ./systems-mill-inventory.nix { inherit lib root; };
  millJustLineMax = 2048;
  mill66ExpectedCount = 34;
  mill68ExpectedCount = 16;
  mill69ExpectedCount = 0;
  mill66ExpectedExtras = [
    "Mult"
    "Types"
    "Erasure"
    "Extract"
    "IrProgram"
    "IrGraph"
    "HostCompose"
    "EmitBannerScaffold"
    "EmitBanner"
    "EmitMultScaffold"
    "EmitMult"
    "EmitLinearScaffold"
    "EmitLinear"
    "EmitErasureScaffold"
    "EmitErasure"
    "EmitExtractScaffold"
    "EmitExtract"
    "EmitTypesScaffold"
    "EmitTypes"
    "EmitProgramScaffold"
    "EmitProgram"
    "EmitGraphScaffold"
    "EmitGraph"
    "EmitComposeScaffold"
    "EmitCompose"
    "EmitPlanScaffold"
    "EmitPlan"
    "EmitApplyScaffold"
    "EmitApply"
    "EmitBodyScaffold"
    "EmitBody"
    "FreestandingEmitLoad"
    "FreestandingEmitLoadScaffold"
    "FreestandingEmit"
  ];
  mill68ExpectedExtras = [
    "Mult"
    "Types"
    "Erasure"
    "Extract"
    "IrProgram"
    "IrGraph"
    "HostCompose"
    "EmitMultScaffold"
    "EmitMult"
    "CompilePath"
    "CompilePathMult"
    "FirstSurface"
    "MultSubsetEmit"
    "MultSubsetRebuild"
    "MultFsWriteTool"
    "MultFsDeepen"
  ];

  exists = rel: builtins.pathExists (root + "/${rel}");
  mill66 = lib.findFirst (s: s.name == "slake-write-freestanding-hc") null millInv.millSlots;
  mill68 = lib.findFirst (s: s.name == "slake-mult-fs-write") null millInv.millSlots;
  mill69 = lib.findFirst (s: s.name == "slake-freestanding-self-host-complete") null millInv.millSlots;

  mill66Extras = if mill66 == null then [ ] else mill66.extras;
  mill68Extras = if mill68 == null then [ ] else mill68.extras;
  mill69Extras = if mill69 == null then [ ] else mill69.extras;
  mill66ExtrasCount = builtins.length mill66Extras;
  mill68ExtrasCount = builtins.length mill68Extras;
  mill69ExtrasCount = builtins.length mill69Extras;
  mill66Body = "ProductPathWriteHc";
  mill68Body = "MultFsWrite";
  mill69Body = "SelfHostComplete";

  extraLean =
    extras: label:
    lib.concatMap (
      name:
      if exists "src/systems/SystemsLean/${name}.lean" then
        [ ]
      else
        [ "${label} extra missing Lean src/systems/SystemsLean/${name}.lean" ]
    ) extras;

  mill66Violations =
    (
      if mill66ExtrasCount == mill66ExpectedCount then
        [ ]
      else
        [
          "mill 66 extras ${toString mill66ExtrasCount} != closed ${toString mill66ExpectedCount}"
        ]
    )
    ++ (
      if mill66Extras == mill66ExpectedExtras then
        [ ]
      else
        [ "mill 66 extras list is not the closed 34-name dest Lean list" ]
    )
    ++ (
      if lib.elem mill66Body mill66Extras then
        [ "mill 66 must not pack body ${mill66Body}" ]
      else
        [ ]
    )
    ++ extraLean mill66Extras "mill 66";

  mill68Violations =
    (
      if mill68ExtrasCount == mill68ExpectedCount then
        [ ]
      else
        [
          "mill 68 extras ${toString mill68ExtrasCount} != closed ${toString mill68ExpectedCount}"
        ]
    )
    ++ (
      if mill68Extras == mill68ExpectedExtras then
        [ ]
      else
        [ "mill 68 extras list is not the closed 16-name dest Lean list" ]
    )
    ++ (
      if lib.elem mill68Body mill68Extras then
        [ "mill 68 must not pack body ${mill68Body}" ]
      else
        [ ]
    )
    ++ extraLean mill68Extras "mill 68";

  mill69Violations =
    if mill69ExtrasCount == mill69ExpectedCount then
      [ ]
    else
      [
        "mill 69 extras ${toString mill69ExtrasCount} != closed ${toString mill69ExpectedCount}"
      ];

  bodyLean =
    (
      if exists "src/systems/SystemsLean/${mill66Body}.lean" then
        [ ]
      else
        [ "missing mill 66 body src/systems/SystemsLean/${mill66Body}.lean" ]
    )
    ++ (
      if exists "src/systems/SystemsLean/${mill68Body}.lean" then
        [ ]
      else
        [ "missing mill 68 body src/systems/SystemsLean/${mill68Body}.lean" ]
    )
    ++ (
      if exists "src/systems/SystemsLean/${mill69Body}.lean" then
        [ ]
      else
        [ "missing mill 69 body src/systems/SystemsLean/${mill69Body}.lean" ]
    );

  violations = millInv.violations ++ mill66Violations ++ mill68Violations ++ mill69Violations ++ bodyLean;

  ok = violations == [ ];
  summary =
    if ok then
      "systems-mill-packed-extras OK (mill 66 extras=${toString mill66ExtrasCount}; mill 68 extras=${toString mill68ExtrasCount}; mill 69 extras=${toString mill69ExtrasCount}; dest Lean; mill 69 of 69; not remill; occupancy 49)"
    else
      "systems-mill-packed-extras FAILED:\n" + lib.concatStringsSep "\n" violations;
in
{
  inherit
    ok
    violations
    summary
    millJustLineMax
    mill66ExpectedCount
    mill68ExpectedCount
    mill69ExpectedCount
    mill66ExtrasCount
    mill68ExtrasCount
    mill69ExtrasCount
    mill66ExpectedExtras
    mill68ExpectedExtras
    ;
}
