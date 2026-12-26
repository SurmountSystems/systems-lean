# Modular just: just/bench-llvm.just -- thin aliases.
# Contract lives in checks.systems-llvm-ir-presence.
# Do not remill. No mill bodies. No SSH. No bash.

bench-llvm:
    just check-remote-one systems-llvm-ir-presence
