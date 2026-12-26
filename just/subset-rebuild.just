# Modular just: just/subset-rebuild.just -- thin aliases.
# SUBSET-REBUILD-THIN-V0: contract is flake check systems-host-presence
# (live: just systems-host). Do not remill.
# Occupancy 49. mill 69 of 69. FullHost false. slakeOwnsPackageTypecheck false.
# Remill is forbidden. Mill 69 is sixty-ninth-host-tool in
# just/later-host-tools.just, not this file.

graph-subset-rebuild:
    just check-remote-one systems-host-presence

erasure-subset-rebuild:
    just check-remote-one systems-host-presence

extract-subset-rebuild:
    just check-remote-one systems-host-presence

program-subset-rebuild:
    just check-remote-one systems-host-presence

linear-subset-rebuild:
    just check-remote-one systems-host-presence

mult-subset-rebuild:
    just check-remote-one systems-host-presence

mult-subset-rebuild-without-lake:
    just check-remote-one host-residual-shrink
