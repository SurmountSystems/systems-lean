# Modular just: just/host-tool-expand.just -- thin aliases.
# HOST-TOOL-EXPAND-THIN-V0: contract is flake check host-residual-shrink
# (also systems-host-presence; live: just systems-host). Do not remill.
# Occupancy 49. mill 69 of 69. FullHost false. slakeOwnsPackageTypecheck false.
# Remill is forbidden. Mill 69 is sixty-ninth-host-tool in
# just/later-host-tools.just, not this file.

host-develop-tools-clean-bootstrap:
    just check-remote-one host-residual-shrink

host-front-without-lake:
    just check-remote-one host-residual-shrink

subset-front-without-lake:
    just check-remote-one host-residual-shrink

front-mult-package-without-lake:
    just check-remote-one host-residual-shrink

first-surface-without-lake:
    just check-remote-one host-residual-shrink
