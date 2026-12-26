# Modular just: just/llvm.just -- thin aliases.
# LLVM-JUST-THIN-V0: dest IR + Lean mill is flake check checks.systems-llvm-ir-presence
# (live: just systems-llvm-ir). Do not remill. Occupancy 49. mill 69 of 69.
# FullHost false. slakeOwnsPackageTypecheck false. skip-if-missing. not production backend.
# command -v llvm-as. skip llvm-as-smoke. slake_compose.ll slake_mult.ll slake_linear.ll slake_types.ll slake_program.ll slake_graph.ll slake_compose_ssa.ll slake_mult_ssa.ll slake_linear_ssa.ll slake_types_ssa.ll slake_program_ssa.ll slake_graph_ssa.ll
# HOST-LLVM-MULT-SSA SLAKE_LLVM_MULT_SSA_V0 HOST-LLVM-LINEAR-SSA SLAKE_LLVM_LINEAR_SSA_V0 HOST-LLVM-TYPES-SSA SLAKE_LLVM_TYPES_SSA_V0 HOST-LLVM-PROGRAM-SSA SLAKE_LLVM_PROGRAM_SSA_V0 HOST-LLVM-GRAPH-SSA SLAKE_LLVM_GRAPH_SSA_V0 HOST-LLVM-AS-SMOKE SLAKE_LLVM_AS_SMOKE_V0 HOST-ABI-PARITY-SMOKE SLAKE_ABI_PARITY_SMOKE_V0 HOST-LAYOUT-IR-TAG-DUAL-PIN SLAKE_LAYOUT_IR_TAG_DUAL_PIN_V0 HOST-MULT-LAYOUT-CONSUMER SLAKE_MULT_LAYOUT_CONSUMER_V0 HOST-MULT-LINK-READINESS SLAKE_MULT_LINK_READINESS_V0
# PRODUCTION-CFG-DEEPEN MERGE-PHI-PREDS-FOUR MULT-SSA-CFG-DUAL-PIN LINEAR-CFG-PRODUCTION-DEEPEN MULTI-UNIT-CFG-PRODUCTION-DEEPEN LINEAR-MERGE-PHI-PREDS-TWO LINEAR-SSA-CFG-DUAL-PIN TYPES-CFG-PRODUCTION-DEEPEN MULTI-UNIT-CFG-PRODUCTION-DEEPEN-TYPES TYPES-MERGE-PHI-PREDS-FOUR TYPES-SSA-CFG-DUAL-PIN PROGRAM-CFG-PRODUCTION-DEEPEN MULTI-UNIT-CFG-PRODUCTION-DEEPEN-PROGRAM PROGRAM-MERGE-PHI-PREDS-FOUR PROGRAM-SSA-CFG-DUAL-PIN GRAPH-CFG-PRODUCTION-DEEPEN MULTI-UNIT-CFG-PRODUCTION-DEEPEN-GRAPH GRAPH-MERGE-PHI-PREDS-THREE GRAPH-SSA-CFG-DUAL-PIN
# MULT-DOMINANCE-FRONTIER-PARTIAL MULT-DF-TABLE MULT-DF-MERGE-JOIN MULT-DOMINANCE-FRONTIER-DEEPEN MULT-DF-COMPUTED MULT-DF-ALGORITHM-OK LINEAR-DOMINANCE-FRONTIER-DEEPEN TYPES-DOMINANCE-FRONTIER-DEEPEN PROGRAM-DOMINANCE-FRONTIER-DEEPEN GRAPH-DOMINANCE-FRONTIER-DEEPEN MULTI-UNIT-DOMINANCE-FRONTIER-DEEPEN GENERAL-CFG-CONSTRUCTION-PARTIAL UNIT-DIAMONDS-ONLY generalCfgConstructionPartial fullLlvmBarEvidencePartial FULL-LLVM-BAR-EVIDENCE-PARTIAL ITERATIVE-CFG-CONSTRUCTION-PARTIAL ITERATIVE-CFG iterativeCfgConstructionPartial
# HOST-MULT-LAYOUT-IR-SUCCESS SLAKE_MULT_LAYOUT_IR_SUCCESS_V0 MULT-LAYOUT-IR-CONSUMER-SUCCESS-PARTIAL HOST-MULT-FOREIGN-LINK SLAKE_MULT_FOREIGN_LINK_SUCCESS_V0 MULT-FOREIGN-LINK-SUCCESS MULT-FOREIGN-DUAL-AGREEMENT HOST-LINEAR-FOREIGN-LINK SLAKE_LINEAR_FOREIGN_LINK_SUCCESS_V0 LINEAR-FOREIGN-LINK-SUCCESS LINEAR-FOREIGN-DUAL-AGREEMENT HOST-TYPES-FOREIGN-LINK SLAKE_TYPES_FOREIGN_LINK_SUCCESS_V0 TYPES-FOREIGN-LINK-SUCCESS TYPES-FOREIGN-DUAL-AGREEMENT HOST-PROGRAM-FOREIGN-LINK SLAKE_PROGRAM_FOREIGN_LINK_SUCCESS_V0 PROGRAM-FOREIGN-LINK-SUCCESS PROGRAM-FOREIGN-DUAL-AGREEMENT HOST-GRAPH-FOREIGN-LINK SLAKE_GRAPH_FOREIGN_LINK_SUCCESS_V0 GRAPH-FOREIGN-LINK-SUCCESS GRAPH-FOREIGN-DUAL-AGREEMENT HOST-RUST-IR-INTEROP SLAKE_RUST_IR_INTEROP_PARTIAL_V0 RUST-IR-INTEROP RUST-SYSTEMS-LEAN-CORRESPONDENCE SLAKE_RUST_IR_INTEROP_FULL_V0 RUST-IR-INTEROP-FULL MULTI-BAND-JOINT-CONSUMER
# non-claims: occupancy 49; mill 69 of 69; do not remill; FullHost false; DominanceClaimed false; skip-if-missing; not production backend; not production opt; not full dominance; fixture tip fullBackend; not extern Rust stable; not link without classic FFI; not full Rust ABI; not Rust-native link success; not full Graph/Program layout; not full Graph layout; not full interop; not Linear foreign link; not Types foreign link; not Program foreign link; not Graph foreign link; not full backend.

llvm-emit-path:
    just check-remote-one systems-llvm-ir-presence

out-llvm-ir: llvm-emit-path
llvm-mult-text: llvm-emit-path
llvm-linear-text: llvm-emit-path
llvm-types-text: llvm-emit-path
llvm-program-text: llvm-emit-path
llvm-graph-text: llvm-emit-path
llvm-unit-package: llvm-emit-path
llvm-mult-ssa: llvm-emit-path
llvm-linear-ssa: llvm-emit-path
llvm-types-ssa: llvm-emit-path
llvm-program-ssa: llvm-emit-path
llvm-graph-ssa: llvm-emit-path
llvm-compose-text: llvm-emit-path
llvm-as-smoke: llvm-emit-path
abi-parity-smoke: llvm-emit-path
layout-ir-dual-pin: llvm-emit-path
mult-layout-consumer: llvm-emit-path
mult-link-readiness: llvm-emit-path
production-cfg-deepen: llvm-emit-path
linear-cfg-production-deepen: llvm-emit-path
types-cfg-production-deepen: llvm-emit-path
program-cfg-production-deepen: llvm-emit-path
graph-cfg-production-deepen: llvm-emit-path
mult-dominance-frontier-partial: llvm-emit-path
mult-dominance-frontier-deepen: llvm-emit-path
linear-dominance-frontier-partial: llvm-emit-path
linear-dominance-frontier-deepen: llvm-emit-path
types-dominance-frontier-partial: llvm-emit-path
types-dominance-frontier-deepen: llvm-emit-path
program-dominance-frontier-partial: llvm-emit-path
program-dominance-frontier-deepen: llvm-emit-path
graph-dominance-frontier-partial: llvm-emit-path
graph-dominance-frontier-deepen: llvm-emit-path
multi-unit-dominance-frontier-deepen: llvm-emit-path
general-program-cfg-partial: llvm-emit-path
iterative-cfg-construction-partial: llvm-emit-path
mult-layout-ir-success: llvm-emit-path
mult-foreign-link-success: llvm-emit-path
linear-foreign-link-success: llvm-emit-path
types-foreign-link-success: llvm-emit-path
program-foreign-link-success: llvm-emit-path
graph-foreign-link-success: llvm-emit-path
rust-ir-interop-partial: llvm-emit-path
rust-ir-interop-full: llvm-emit-path
