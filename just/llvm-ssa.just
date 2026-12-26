# Modular just: just/llvm-ssa.just -- Compose SSA writer (import into root justfile).
# Split from just/llvm.just so that module stays under 1000 lines.
# Greppable: llvm-compose-ssa, HOST-LLVM-COMPOSE-SSA, SLAKE_LLVM_COMPOSE_SSA_V0.
# Contract: just check-remote-one systems-llvm-ir-presence. Do not remill. No mill bodies.

llvm-compose-ssa:
    just check-remote-one systems-llvm-ir-presence
