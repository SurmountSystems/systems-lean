# SPDX-License-Identifier: Unlicense
# Pure Nix mill 67/68/69 dest Lean fence. Presence only. Does not mill.
# Does not grep just helper FILE= PATH= comments. Living mill fence is
# 69 of 69. Occupancy stays 49. FullHost stays false.
#
#   import ./systems-mill-file-path.nix { inherit lib; root = novelSourceOrRepo; }
#   -> { ok, violations, summary }
{ lib, root }:
let
  millInv = import ./systems-mill-inventory.nix { inherit lib root; };
  exists = rel: builtins.pathExists (root + "/${rel}");

  mill67 = lib.findFirst (s: s.name == "slake-host-module-check") null millInv.millSlots;
  mill68 = lib.findFirst (s: s.name == "slake-mult-fs-write") null millInv.millSlots;
  mill69 = lib.findFirst (s: s.name == "slake-freestanding-self-host-complete") null millInv.millSlots;

  missingMain =
    slot: label:
    if slot == null then
      [ "missing mill slot ${label}" ]
    else if exists slot.mainRel then
      [ ]
    else
      [ "missing mill main ${slot.mainRel}" ];

  extras67 =
    if mill67 == null || mill67.extrasFile == null then
      [ "mill 67 extras file missing" ]
    else if exists mill67.extrasFile then
      [ ]
    else
      [ "missing mill 67 extras file ${mill67.extrasFile}" ];

  mill69Zero =
    if mill69 == null then
      [ "missing mill 69 slot" ]
    else if mill69.extras == [ ] then
      [ ]
    else
      [ "mill 69 extras must be empty" ];

  violations =
    millInv.violations
    ++ missingMain mill67 "mill 67"
    ++ missingMain mill68 "mill 68"
    ++ missingMain mill69 "mill 69"
    ++ extras67
    ++ mill69Zero;

  ok = violations == [ ];
  summary =
    if ok then
      "systems-mill-file-path OK (mill 67/68/69 dest Lean mains; mill 69 of 69; not remill; occupancy 49)"
    else
      "systems-mill-file-path FAILED:\n" + lib.concatStringsSep "\n" violations;
in
{
  inherit
    ok
    violations
    summary
    ;
}
