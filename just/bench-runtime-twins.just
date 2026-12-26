# Modular just: just/bench-runtime-twins.just -- thin aliases.
# BENCH-RUNTIME-TWINS-THIN-V0: dest mill is dest Lean + dest C + dest markdown
# + flake checks.systems-host-presence (live: just systems-host). do not remill.
# occupancy 49. mill 69 of 69. FullHost false. slakeOwnsPackageTypecheck false.
# structural -c: -O2 -ffreestanding -nostdlib (fixed; not BENCH_RUNTIME_CFLAGS).
# BENCH_RUNTIME_COMPOSE_RESET=1. skip_no_cc skip_no_lake not_product_wire
# R-stack-twin fail_closed_shape isolate_ns_per_op_well_typed
# RuntimeBenchStackTwin RuntimeBenchFailClosedShape bench-runtime-gcshape-compose

bench-runtime-twin-contract:
    just check-remote-one systems-host-presence

bench-runtime-stack-twin: bench-runtime-twin-contract
bench-runtime-stack-twin-generated: bench-runtime-twin-contract
bench-runtime-stack-twin-hand: bench-runtime-twin-contract
bench-runtime-fail-closed-shape: bench-runtime-twin-contract
bench-runtime-fail-closed-shape-generated: bench-runtime-twin-contract
bench-runtime-fail-closed-shape-hand: bench-runtime-twin-contract
bench-runtime-flag-matrix-honesty: bench-runtime-twin-contract
bench-runtime-compose-isolate-contract: bench-runtime-twin-contract
bench-runtime-freestanding-compose-reset: bench-runtime-twin-contract
bench-runtime-compose-isolate: bench-runtime-twin-contract
