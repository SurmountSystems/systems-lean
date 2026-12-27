# SPDX-License-Identifier: Unlicense
# WIP emit residual presence / honesty for systems-emit-wire.
# Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.lean
# numbers 386, 388, and 389 (Clause 4.2 items 2, 4, and 5).
# This file does not restate that specification encoding.
#
# Presence only. Does not claim residualFreeClaimed. Does not claim residual-free
# C of src/systems/emit/slake_freestanding.c. Does not weaken
# residual-free-measure.nix. Does not hand-edit slake_freestanding.c.
# DualResidual residualFreeClaimed on the optional release surface is a
# different flag. This gate locks ProductPath residualFreeClaimed false while
# WIP emit still carries named managed residual, and it fails closed if the
# measure drops the required forbidden tokens. After both dest trees measure
# zero on that list, residualFreeClaimed true is allowed. Git dest path is
# src/systems/emit/slake_freestanding.c, not a builder stamp.
# Missing WIP C is a violation. POSIX residual on WIP C is named remaining,
# not a residualFreeClaimed flip.
# No bash, no ripgrep, no Python.
{
  readRel,
  emitC,
}:
let
  # Do not use lib.hasInfix (regex): stack-overflows on large emit C.
  has = import ../string-contains.nix;
  measure = import ./residual-free-measure.nix;
  forbiddenManagedResidual = measure.forbiddenManagedResidual;
  # Anti-weaken subset. Removing any of these from residual-free-measure.nix
  # is a gate fail. This list is not a second encoding of Spec 0002.
  requiredMeasureForbidden = [
    "lean_object"
    "lean_inc"
    "lean_dec("
    "pthread_create"
    "pthread_join"
    "#include <stdio.h>"
    "#include <pthread.h>"
    "GC_malloc"
  ];
  productPathRel = "src/systems/SystemsLean/ProductPath.lean";
  productPathHeldFalse = "def residualFreeClaimed : Bool := false";
  productPathClaimedTrue = "def residualFreeClaimed : Bool := true";
  emitText = readRel emitC;
  productPathText = readRel productPathRel;
  missingMeasureForbidden =
    builtins.filter (t: !(builtins.elem t forbiddenManagedResidual)) requiredMeasureForbidden;
  wipHasForbidden =
    emitText != null
    && builtins.any (t: has t emitText) forbiddenManagedResidual;
  wipEmitResidualPresenceViolations =
    (if emitText == null then
      [ "WIP-EMIT-RESIDUAL-PRESENCE: missing ${emitC}" ]
    else
      [ ])
    ++ (if productPathText == null then
      [ "WIP-EMIT-RESIDUAL-PRESENCE: missing ${productPathRel}" ]
    else
      [ ])
    ++ (map (t:
      "WIP-EMIT-RESIDUAL-PRESENCE: residual-free-measure.nix dropped forbidden token ${t}"
    ) missingMeasureForbidden)
    ++ (if wipHasForbidden
      && productPathText != null
      && !(has productPathHeldFalse productPathText) then
      [ "WIP-EMIT-RESIDUAL-PRESENCE: ${productPathRel} missing ${productPathHeldFalse}" ]
    else
      [ ])
    ++ (if wipHasForbidden
      && productPathText != null
      && has productPathClaimedTrue productPathText then
      [
        "WIP-EMIT-RESIDUAL-PRESENCE: ${productPathRel} residualFreeClaimed true while WIP emit still has managed residual"
      ]
    else
      [ ]);
in
{
  inherit wipEmitResidualPresenceViolations;

  wipEmitResidualPresenceGreen = wipEmitResidualPresenceViolations == [ ];

  wipEmitResidualPresenceSummary =
    if emitText == null then
      "WIP-EMIT-RESIDUAL-PRESENCE failed (WIP emit C missing)"
    else if missingMeasureForbidden != [ ] then
      "WIP-EMIT-RESIDUAL-PRESENCE failed (residual-free-measure.nix weakened)"
    else if productPathText == null then
      "WIP-EMIT-RESIDUAL-PRESENCE failed (ProductPath.lean missing)"
    else if wipHasForbidden && !(has productPathHeldFalse productPathText) then
      "WIP-EMIT-RESIDUAL-PRESENCE failed (ProductPath residualFreeClaimed not false)"
    else if wipHasForbidden && has productPathClaimedTrue productPathText then
      "WIP-EMIT-RESIDUAL-PRESENCE failed (ProductPath claimed free while WIP residual remains)"
    else if wipHasForbidden then
      "WIP-EMIT-RESIDUAL-PRESENCE green (measure forbidden list not weakened; WIP emit still names POSIX residual; ProductPath residualFreeClaimed stays false)"
    else if has productPathClaimedTrue productPathText then
      "WIP-EMIT-RESIDUAL-PRESENCE green (measure forbidden list not weakened; WIP emit has no listed managed residual; ProductPath residualFreeClaimed true)"
    else
      "WIP-EMIT-RESIDUAL-PRESENCE green (measure forbidden list not weakened; ProductPath residualFreeClaimed stays false; WIP emit has no listed managed residual; residualFreeClaimed still not claimed)";
}
