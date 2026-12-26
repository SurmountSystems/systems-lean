# Modular just: just/host.just -- thin aliases.
# HOST-THIN-V0: contract is flake checks.systems-host-presence and
# checks.host-residual-shrink (live: just systems-host). Do not remill.
# Occupancy 49. mill 69 of 69. FullHost false. slakeOwnsPackageTypecheck false.
# Remill is forbidden. Mill 69 is sixty-ninth-host-tool in
# just/later-host-tools.just, not this file.

host-residual-shrink:
    just check-remote-one host-residual-shrink

host-foundation-tools-clean-bootstrap:
    just check-remote-one host-residual-shrink

front-mult-package:
    just check-remote-one systems-host-presence

subset-front:
    just check-remote-one systems-host-presence

host-front:
    just check-remote-one systems-host-presence

host-fragment-check:
    just check-remote-one systems-host-presence

host-fragment-check-without-lake:
    just check-remote-one host-residual-shrink
