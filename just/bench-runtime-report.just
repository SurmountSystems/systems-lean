# Modular just: just/bench-runtime-report.just -- thin aliases.
# BENCH-RUNTIME-THIN-V0: living report mill is dest markdown + flake
# checks.systems-host-presence (live: just systems-host). do not remill.
# occupancy 49. mill 69 of 69. FullHost false. slakeOwnsPackageTypecheck false.
# Dest: doc/BENCH-RUNTIME-latest.md. Greppable: How much faster, BENCH-RUNTIME,
# bench-runtime-freestanding, bench-runtime-gcshape, bench-runtime-stack-twin,
# bench-runtime-freestanding-compose, bench-runtime-gcshape-compose,
# bench-runtime-fail-closed-shape, bench-runtime-boehm, bench-runtime-lean.

bench-runtime:
    just check-remote-one systems-host-presence

bench-runtime-snapshot: bench-runtime
