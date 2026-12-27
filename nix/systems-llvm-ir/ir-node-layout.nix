# SPDX-License-Identifier: Unlicense
# Richer-than-i32 IrNodeRecord layout. Fail-closed if IrNodeLayout.lean vanishes.
# Does not require rustc/clang/llc binaries. Does not shell out.
# Out-of-tree rustc size/align/offset dogfood stays under TMPDIR.
# Not FullBackend. Not product Rust under src/. C product wire unchanged.
# Dest mill is dest IR + Lean. Does not grep just recipe names.
# Greppable: HOST-IR-NODE-LAYOUT, SLAKE_IR_NODE_LAYOUT_V0,
# RICHER-THAN-I32-LAYOUT, IrNodeRecord, richer-record-layout.
{
  requiredFiles = [
    "src/systems/SystemsLean/IrNodeLayout.lean"
  ];

  contentSpecs = [
    {
      rel = "src/systems/SystemsLean/IrNodeLayout.lean";
      all = [
        "HOST-IR-NODE-LAYOUT"
        "SLAKE_IR_NODE_LAYOUT_V0"
        "RICHER-THAN-I32-LAYOUT"
        "IrNodeRecord"
        "x86_64-unknown-linux-gnu"
        "richer-record-layout"
        "irNodeLayoutDualPinOk"
        "out-of-tree"
        "def irNodeLayoutFullBackendClaimed : Bool := false"
        "theorem irNodeLayoutFullBackendClaimed_false"
      ];
      forbidden = [
        "def irNodeLayoutFullBackendClaimed : Bool := true"
        "def irNodeLayoutFullHostElaborateClaimed : Bool := true"
      ];
    }
  ];
}
