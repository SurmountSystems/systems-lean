# Modular just: just/gates.just. Flake checks. Do not remill.
# Greppable: PRODUCT-RESIDUAL-FREE-MEASURE, SELF-HOST-RESIDUAL-FREE-MEASURE.
hygiene:
    just check-remote-one source-hygiene
professional-tone:
    just check-remote-one professional-tone
systems-host:
    just check-remote-one systems-host-presence
systems-emit-wire:
    just check-remote-one systems-emit-wire
systems-llvm-ir:
    just check-remote-one systems-llvm-ir-presence
llvm-ir-presence: systems-llvm-ir
product-residual-free-measure: systems-emit-wire
idris-side:
    just check-remote-one idris-side-presence
lean-side:
    just check-remote-one lean-side-presence
systems-mill-extras-fit:
    just check-remote-one systems-mill-extras-fit
systems-mill-inventory:
    just check-remote-one systems-mill-inventory
systems-mill-packed-extras:
    just check-remote-one systems-mill-packed-extras
systems-mill-file-path:
    just check-remote-one systems-mill-file-path
systems-mill-recipe-count:
    just check-remote-one systems-mill-recipe-count
