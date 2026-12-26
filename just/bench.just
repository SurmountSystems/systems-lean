# Modular just: just/bench.just -- thin aliases.
# Contract lives in checks.systems-host-presence.
# Do not remill. No mill bodies. No SSH. No bash.

bench-hot-freestanding:
    just check-remote-one systems-host-presence

bench-cold-freestanding:
    just check-remote-one systems-host-presence

bench-without-lake-host:
    just check-remote-one systems-host-presence

bench-lake-host:
    just check-remote-one systems-host-presence

bench-lake-host-cold:
    just check-remote-one systems-host-presence

bench-compcert-matrix:
    just check-remote-one systems-host-presence

bench:
    just check-remote-one systems-host-presence

bench-same-job:
    just check-remote-one systems-host-presence

bench-same-job-contract:
    just check-remote-one systems-host-presence

bench-phase-m:
    just check-remote-one systems-host-presence
