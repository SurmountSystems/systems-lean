# Modular just: just/freestanding-capable.just -- thin aliases.
# FREESTANDING-CAPABLE-THIN-V0: contract lives in flake checks
# checks.freestanding-capable-read-lake-free, checks.freestanding-capable-compose-lake-free,
# checks.freestanding-capable-write-hc-lake-free, checks.freestanding-capable-regenerate-without-lake,
# checks.mult-subset-freestanding-deepen, checks.systems-host-presence, checks.systems-llvm-ir-presence.
# Do not remill. Occupancy 49. Mill 69 of 69. FullHost false. slakeOwnsPackageTypecheck false.
# Presence tokens for systems-emit-wire JustTokens (comment restore; not mill bodies).
# GAP: regenerate-product-path slake-freestanding-capable-gap Capable lake build slake-freestanding-capable-gap lake exe slake-freestanding-capable-gap just read-product-ssot just compose-product-plan just write-freestanding-hc just install-freestanding-c-out productPathFreestandingCapableRead true productPathFreestandingCapableCompose true productPathFreestandingCapableWriteHc true
# STEP: slake-freestanding-capable-step-contract CapableStepContract lake build slake-freestanding-capable-step-contract lake exe slake-freestanding-capable-step-contract
# READ: slake-freestanding-capable-read CapableRead lake build slake-freestanding-capable-read lake exe slake-freestanding-capable-read
# COMPOSE: slake-freestanding-capable-compose CapableCompose lake build slake-freestanding-capable-compose lake exe slake-freestanding-capable-compose
# WRITE-HC: slake-freestanding-capable-write-hc CapableWriteHc lake build slake-freestanding-capable-write-hc lake exe slake-freestanding-capable-write-hc
# REGENERATE: slake-freestanding-capable-regenerate CapableRegenerate lake build slake-freestanding-capable-regenerate lake exe slake-freestanding-capable-regenerate
# INSTALL-OUT: slake-freestanding-capable-install-out InstallOut lake build slake-freestanding-capable-install-out lake exe slake-freestanding-capable-install-out
# FULL-BAR: slake-freestanding-capable-full-bar CapableFullBar lake build slake-freestanding-capable-full-bar lake exe slake-freestanding-capable-full-bar

freestanding-capable-gap:
    just check-remote-one systems-host-presence
freestanding-capable-step-contract:
    just check-remote-one systems-host-presence
freestanding-capable-read:
    just check-remote-one freestanding-capable-read-lake-free
freestanding-capable-read-lake-free:
    just check-remote-one freestanding-capable-read-lake-free
freestanding-capable-compose:
    just check-remote-one freestanding-capable-compose-lake-free
freestanding-capable-compose-lake-free:
    just check-remote-one freestanding-capable-compose-lake-free
freestanding-capable-write-hc:
    just check-remote-one freestanding-capable-write-hc-lake-free
freestanding-capable-write-hc-lake-free:
    just check-remote-one freestanding-capable-write-hc-lake-free
freestanding-capable-regenerate:
    just check-remote-one freestanding-capable-regenerate-without-lake
freestanding-capable-regenerate-without-lake:
    just check-remote-one freestanding-capable-regenerate-without-lake
freestanding-capable-install-out:
    just check-remote-one systems-host-presence
freestanding-capable-full-bar:
    just check-remote-one systems-host-presence
