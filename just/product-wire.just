# Modular just: just/product-wire.just. Official product wire is just build (nix run .#product-wire-write).
# SLAKE_COMPILE_PATH_V0 retired shell stamp. Static compile-path: just systems-emit-wire + just systems-host (HOST-COMPILE-PATH / SLAKE_COMPILE_PATH_V1 in SystemsLean/CompilePath.lean). slake-emit FreestandingEmit SLAKE_EMIT_FREESTANDING_C_V0. product residual free. not PROVABLY.
# Historical: cp -f out/freestanding-c slake_freestanding src/systems/emit lake build slake-emit-freestanding-c lake exe slake-emit-freestanding-c.
# READ: slake-read-product-ssot ProductPathReadSsot lake build slake-read-product-ssot lake exe slake-read-product-ssot.
# COMPOSE: slake-compose-product-plan ProductPathComposePlan lake build slake-compose-product-plan lake exe slake-compose-product-plan.
# WRITE-HC: slake-write-freestanding-hc ProductPathWriteHc lake build slake-write-freestanding-hc lake exe slake-write-freestanding-hc.
prebuilt-writer-freshness:
    just check-remote-one systems-emit-wire
read-product-ssot:
    just check-remote-one systems-emit-wire
compose-product-plan:
    just check-remote-one systems-emit-wire
write-freestanding-hc:
    just build
regenerate-product-path:
    just build
install-freestanding-c-out:
    just build
export-freestanding-c: build
    just build
