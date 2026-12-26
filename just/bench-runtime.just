# Modular just: just/bench-runtime.just -- thin aliases.
# BENCH-RUNTIME-ARMS-THIN-V0: dest mill is dest markdown + flake
# checks.systems-host-presence (live: just systems-host). do not remill.
# occupancy 49. mill 69 of 69. FullHost false. slakeOwnsPackageTypecheck false.
# structural -c: -O2 -ffreestanding -nostdlib (fixed; not BENCH_RUNTIME_CFLAGS).
# skip_no_cc skip_no_boehm skip_no_lake. Not in just check.

bench-runtime-freestanding:
    just check-remote-one systems-host-presence

bench-runtime-gcshape: bench-runtime-freestanding
bench-runtime-freestanding-compose: bench-runtime-freestanding
bench-runtime-gcshape-compose: bench-runtime-freestanding
bench-runtime-boehm: bench-runtime-freestanding
bench-runtime-lean: bench-runtime-freestanding
bench-runtime-flag-matrix: bench-runtime-freestanding
bench-runtime-freestanding-compose-micro: bench-runtime-freestanding
bench-runtime-regress: bench-runtime-freestanding
bench-runtime-perf-mint: bench-runtime-freestanding
bench-runtime-perf-compose: bench-runtime-freestanding
