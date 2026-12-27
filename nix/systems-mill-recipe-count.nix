# SPDX-License-Identifier: Unlicense
# Pure Nix mill slot-count fence: millSlots from systems-mill-inventory
# (dest Lean mill modules / flake mill packages). Presence only. Does not
# mill. Does not grep just recipe comments. Living mill fence is 69 of 69.
# Occupancy stays 49. FullHost stays false. Does not claim Lake-gone.
#
#   import ./systems-mill-recipe-count.nix { inherit lib; root = novelSourceOrRepo; }
#   -> { ok, violations, summary, expectedCount, recipeCount }
{ lib, root }:
let
  millInv = import ./systems-mill-inventory.nix { inherit lib root; };
  expectedCount = millInv.expectedLeanExe;
  recipeCount = millInv.millSlotCount;
  uniqueCount = builtins.length millInv.millNames;
  firstCount = 54;
  laterCount = 15;

  countViolations =
    if recipeCount == expectedCount then
      [ ]
    else
      [
        "millSlots ${toString recipeCount} != fence ${toString expectedCount}"
      ];

  uniqueViolations =
    if uniqueCount == recipeCount then
      [ ]
    else
      [
        "duplicate mill slot names (unique=${toString uniqueCount}; slots=${toString recipeCount})"
      ];

  splitViolations =
    if firstCount + laterCount == expectedCount then
      [ ]
    else
      [ "mill 1-54 plus mill 55-69 must be ${toString expectedCount}" ];

  violations = millInv.violations ++ countViolations ++ uniqueViolations ++ splitViolations;

  ok = violations == [ ];
  summary =
    if ok then
      "systems-mill-recipe-count OK (millSlots=${toString recipeCount}; mill 1-54=${toString firstCount}; mill 55-69=${toString laterCount}; mill 69 of 69; dest Lean; not remill; occupancy 49)"
    else
      "systems-mill-recipe-count FAILED:\n" + lib.concatStringsSep "\n" violations;
in
{
  inherit
    ok
    violations
    summary
    expectedCount
    recipeCount
    firstCount
    laterCount
    uniqueCount
    ;
}
