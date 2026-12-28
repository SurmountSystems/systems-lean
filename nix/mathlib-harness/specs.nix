# SPDX-License-Identifier: Unlicense
# Data for the mathlib harness gate. Occupancy 49. FullHost false.
# slakeOwnsPackageTypecheck stays false. Do not mill. Mills 55 through 69 stay.
# HostKernel.lean 779 closed. Dual clocks unadded. Do not walk mathlib.
# Spec: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 6.3
# (cite only; do not paste). Same clause in 0002_Systems_Lean.lean.
{
  ownsPkgName = "slakeOwnsPackageTypecheck";
  elabMeetRel = "src/systems/SystemsLean/ElabMeet.lean";
  keptHitRel = "src/systems/SystemsLean/KeptHitKernel.lean";
  keptDropRel = "src/systems/SystemsLean/KeptDrop.lean";
  occupancyStay = 49;
  hostKernelClosed = 779;
  millStayLo = 55;
  millStayHi = 69;

  lakeRels = [
    "lakefile.lean"
    "src/systems/lakefile.lean"
    "src/lean4/lakefile.toml"
    "lake-manifest.json"
    "src/systems/lake-manifest.json"
    "src/lean4/lake-manifest.json"
    "flake.nix"
  ];

  # Precise require / input / package-name needles. "no mathlib" comments
  # in lakefiles must not match. Do not use a bare mathlib substring.
  mathlibNeedles = [
    "require mathlib"
    "require Mathlib"
    "\"name\": \"mathlib\""
    "\"name\": \"Mathlib\""
    "name = \"mathlib\""
    "name = \"Mathlib\""
    "leanprover-community/mathlib"
    "inputs.mathlib"
  ];
}
