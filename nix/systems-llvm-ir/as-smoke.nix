# SPDX-License-Identifier: Unlicense
# Optional llvm-as smoke: dest IR presence (checks.systems-llvm-ir-presence).
# Does not require the llvm-as binary. Does not shell out.
# Dest mill is dest IR + Lean. Does not grep just recipe names.
{
  requiredFiles = [
    "out/llvm-ir/slake_compose.ll"
    "out/llvm-ir/slake_mult.ll"
    "out/llvm-ir/slake_linear.ll"
    "out/llvm-ir/slake_types.ll"
    "out/llvm-ir/slake_program.ll"
    "out/llvm-ir/slake_graph.ll"
    "out/llvm-ir/slake_compose_ssa.ll"
    "out/llvm-ir/slake_mult_ssa.ll"
    "out/llvm-ir/slake_linear_ssa.ll"
    "out/llvm-ir/slake_types_ssa.ll"
    "out/llvm-ir/slake_program_ssa.ll"
    "out/llvm-ir/slake_graph_ssa.ll"
  ];

  contentSpecs = [ ];
}
