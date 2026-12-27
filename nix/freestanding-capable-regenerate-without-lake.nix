# SPDX-License-Identifier: Unlicense
# freestanding-capable-regenerate-without-lake. Presence only.
# CapableRegenerate.lean must name the without-Lake pins. Four Bool defs
# must be true (whitespace ignored in a short window). Dest C is the Lean
# 4.37.1 producer subset (SLAKE_FROM_LEAN_C_V0): allocate and free. Dest H
# must not require mill UNIT_TRANSLATION_V0 / HOST-EMIT tokens. Those mill
# strings live on SSOT files, not dest. Does not call lake. Does not run
# the prebuilt ELF. Fixed strings via nix/string-contains.nix.
#   import ./freestanding-capable-regenerate-without-lake.nix { inherit lib; root; }
#   -> { ok, violations, summary, checked }
{ lib, root }:
let
  hostRel = "src/systems/SystemsLean/CapableRegenerate.lean";
  has = import ./string-contains.nix;
  pins = [
    "productWireWithoutLakeFinishedClaimed"
    "justRecipeProductWireWithoutLake"
    "freestanding-capable-regenerate-without-lake"
    "productWireWithoutLakeKeepsHostLake"
    "prebuiltCapableRegenerateRel"
    "stillUsesLake"
    "productWireWithoutLakeReady"
  ];
  trueDefs = [
    "productWireWithoutLakeFinishedClaimed"
    "stillUsesLake"
    "dependsOnLake"
    "productPathFreestandingCapableRegenerateDependsOnLake"
  ];
  destWires = [
    "src/systems/emit/slake_freestanding.h"
    "src/systems/emit/slake_freestanding.c"
    "out/freestanding-c/slake_freestanding.h"
    "out/freestanding-c/slake_freestanding.c"
  ];
  destTokens = [
    "SLAKE_FROM_LEAN_C_V0"
    "SLAKE_EMIT_FREESTANDING_C_V0"
    "slake_from_lean_alloc"
    "slake_from_lean_free"
  ];
  ssotSpecs = [
    {
      rel = "src/systems/emit/host_emit_mult.ssot.txt";
      tok = "HOST-EMIT-MULT";
    }
    {
      rel = "src/systems/emit/host_emit_linear.ssot.txt";
      tok = "HOST-EMIT-LINEAR";
    }
    {
      rel = "src/systems/emit/host_emit_body_fragment.ssot.txt";
      tok = "HOST-EMIT-SSOT";
    }
  ];
  absent = rel: kind: [ "${rel}: ${kind}" ];
  hostPath = root + "/${hostRel}";
  hostExists = builtins.pathExists hostPath;
  hostContent = if hostExists then builtins.readFile hostPath else "";
  boolTrue =
    name: content:
    let
      parts = lib.splitString "def ${name}" content;
      rest = if builtins.length parts < 2 then "" else builtins.elemAt parts 1;
      window = builtins.substring 0 64 rest;
      compact = builtins.replaceStrings [ " " "\t" "\n" "\r" ] [ "" "" "" "" ] window;
    in
    lib.hasPrefix ":Bool:=true" compact;
  pinViolations =
    if !hostExists then
      [ ]
    else
      lib.concatMap (
        pin: if has pin hostContent then [ ] else absent hostRel "missing pin ${pin}"
      ) pins;
  defViolations =
    if !hostExists then
      [ ]
    else
      lib.concatMap (
        name: if boolTrue name hostContent then [ ] else absent hostRel "def ${name} is not Bool := true"
      ) trueDefs;
  load =
    rel:
    let
      path = root + "/${rel}";
      exists = builtins.pathExists path;
      content = if exists then builtins.readFile path else "";
    in
    {
      inherit rel exists content;
    };
  checkDest =
    rel:
    let
      t = load rel;
      fileViolations =
        if !t.exists then
          absent rel "missing file"
        else
          lib.concatMap (
            tok: if has tok t.content then [ ] else absent rel "missing token ${tok}"
          ) destTokens;
    in
    {
      passed = fileViolations == [ ];
      inherit fileViolations;
    };
  checkSsot =
    spec:
    let
      t = load spec.rel;
    in
    if !t.exists then
      absent spec.rel "missing file"
    else if has spec.tok t.content then
      [ ]
    else
      absent spec.rel "missing token ${spec.tok}";
  destResults = if hostExists then map checkDest destWires else [ ];
  ssotViolations = if hostExists then lib.concatMap checkSsot ssotSpecs else [ ];
  violations =
    (if hostExists then [ ] else absent hostRel "missing file")
    ++ pinViolations
    ++ defViolations
    ++ lib.concatMap (r: r.fileViolations) destResults
    ++ ssotViolations;
  checked = builtins.length (lib.filter (r: r.passed) destResults);
  ok = violations == [ ] && checked == 4;
  summary =
    if ok then
      "freestanding-capable-regenerate-without-lake: check passed; count is 4"
    else
      "freestanding-capable-regenerate-without-lake: check failed; violation count is ${toString (builtins.length violations)}\n"
      + lib.concatStringsSep "\n" violations;
in
{
  inherit
    ok
    violations
    summary
    checked
    ;
}
