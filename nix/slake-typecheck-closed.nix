# SPDX-License-Identifier: Unlicense
# Parameterized closed-subset Slake typecheck catalog.
# Drivers are SystemsLean/SlakeTypecheck*.lean. Copy-paste just/
# slake-typecheck-closed-*.just mills are retired. Presence only: this
# check does not run lean. Named walk remains just slake-typecheck-src-systems.
# Occupancy 49. Mill 69 of 69. slakeOwnsPackageTypecheck stays false.
#
#   import ./slake-typecheck-closed.nix { inherit lib; root = novelSourceOrRepo; }
#   -> { ok, violations, summary, driverCount, leftoverJustCount, drivers }
{ lib, root }:
let
  leanRel = "src/systems/SystemsLean";
  justRel = "just";
  leanDir = root + "/${leanRel}";
  justDir = root + "/${justRel}";

  leanEnts = if builtins.pathExists leanDir then builtins.readDir leanDir else { };
  justEnts = if builtins.pathExists justDir then builtins.readDir justDir else { };

  drivers = lib.sort builtins.lessThan (
    lib.filter (n: lib.hasPrefix "SlakeTypecheck" n && lib.hasSuffix ".lean" n) (
      builtins.attrNames leanEnts
    )
  );

  leftoverJust = lib.sort builtins.lessThan (
    lib.filter (n: lib.hasPrefix "slake-typecheck-closed" n && lib.hasSuffix ".just" n) (
      builtins.attrNames justEnts
    )
  );

  driverCount = builtins.length drivers;
  leftoverJustCount = builtins.length leftoverJust;

  missingLeanDir = if builtins.pathExists leanDir then [ ] else [ "missing directory: ${leanRel}" ];

  leftoverViolations =
    if leftoverJustCount == 0 then
      [ ]
    else
      [
        "${justRel}: leftover slake-typecheck-closed*.just count ${toString leftoverJustCount} (retired; catalog is ${leanRel}/SlakeTypecheck*.lean)"
      ];

  driverViolations =
    if driverCount == 0 then
      [ "no ${leanRel}/SlakeTypecheck*.lean drivers" ]
    else
      [ ];

  violations = missingLeanDir ++ leftoverViolations ++ driverViolations;
  ok = violations == [ ];
  summary =
    if ok then
      "slake-typecheck-closed OK (drivers=${toString driverCount}; leftover just=0; not lean --run; occupancy 49)"
    else
      "slake-typecheck-closed FAILED:\n" + lib.concatStringsSep "\n" violations;
in
{
  inherit
    ok
    violations
    summary
    driverCount
    leftoverJustCount
    drivers
    leftoverJust
    ;
}
