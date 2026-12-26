# Modular just: just/llvm-link-smoke.just -- thin aliases.
# LLVM-LINK-SMOKE-THIN-V0: vtable method mill is dest IR + TraitObjectVtable.lean.
# Flake check systems-llvm-ir-presence (live: just check-remote-one systems-llvm-ir-presence).
# Consumer lives under mktemp TMPDIR and is deleted. No product Rust under src/.
# Greppable: HOST-IR-NODE-LAYOUT, SLAKE_IR_NODE_LAYOUT_V0, RICHER-THAN-I32-LAYOUT,
# IrNodeRecord, llvm-link-smoke, HOST-LLVM-LINK-SMOKE, SLAKE_LLVM_LINK_SMOKE_V0,
# LLVM-LINK-SMOKE, llvm-trait-object-vtable, HOST-TRAIT-OBJECT-VTABLE,
# HOST-TRAIT-OBJECT-FAT, SLAKE_TRAIT_OBJECT_VTABLE_V0, TRAIT-OBJECT-VTABLE-IR,
# TraitVPtr, Vacant, lean -R, systems-llvm-ir, x86_64-unknown-linux-gnu,
# --target x86_64-unknown-linux-gnu.
# non-claims: not full backend; not FullBackend; not product Rust.

richer-record-layout:
    just check-remote-one systems-llvm-ir-presence

llvm-link-smoke:
    just check-remote-one systems-llvm-ir-presence

llvm-trait-object-vtable:
    just check-remote-one systems-llvm-ir-presence

llvm-trait-object-vtable-check:
    just check-remote-one systems-llvm-ir-presence
