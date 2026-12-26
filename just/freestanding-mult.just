# Modular just: just/freestanding-mult.just -- thin aliases.
# FREESTANDING-MULT-THIN-V0: contract lives in flake checks
# checks.mult-subset-freestanding-deepen, checks.systems-host-presence,
# checks.freestanding-capable-read-lake-free,
# checks.freestanding-capable-compose-lake-free,
# checks.freestanding-capable-write-hc-lake-free,
# checks.freestanding-capable-regenerate-without-lake,
# checks.systems-llvm-ir-presence. Do not remill.
# Occupancy 49. Mill 69 of 69. FullHost false. slakeOwnsPackageTypecheck false.

mult-subset-freestanding-deepen:
    just check-remote-one mult-subset-freestanding-deepen

mult-subset-freestanding-write:
    @echo "Do not remill. Contract lives in checks.mult-subset-freestanding-deepen."

product-wire-freestanding-write:
    @echo "Do not remill. Contract lives in checks.freestanding-capable-regenerate-without-lake."
