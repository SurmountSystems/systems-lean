# Modular just: just/host-without-lake.just -- thin aliases.
# HOST-WITHOUT-LAKE-THIN-V0: contract is flake check systems-host-presence
# (live: just systems-host). occupancy 49. mill 69 of 69. do not remill.
# FullHost false. slakeOwnsPackageTypecheck false.
# Greppable: slake-host-graph, slake-host-package-write, slake-host-package-roots,
# slake-host-import-graph, slake-host-module-check,
# host-foundation-tools-clean-bootstrap, checks.systems-host-presence.
# Remill is forbidden. Mill 69 is sixty-ninth-host-tool in
# just/later-host-tools.just, not this file.

host-graph:
    just check-remote-one systems-host-presence

host-graph-without-lake:
    just check-remote-one host-residual-shrink

host-package-write:
    just check-remote-one systems-host-presence

host-package-write-without-lake:
    just check-remote-one host-residual-shrink

host-package-roots:
    just check-remote-one systems-host-presence

host-package-roots-without-lake:
    just check-remote-one host-residual-shrink

host-import-graph:
    just check-remote-one systems-host-presence

host-import-graph-without-lake:
    just check-remote-one host-residual-shrink

host-module-check:
    just check-remote-one systems-host-presence

host-module-check-without-lake:
    just check-remote-one host-residual-shrink
