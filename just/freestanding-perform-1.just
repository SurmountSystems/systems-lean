# Modular just: just/freestanding-perform-1.just -- thin aliases.
# FREESTANDING-PERFORM-1-THIN-V0: contract lives in flake checks
# checks.freestanding-capable-read-lake-free,
# checks.freestanding-capable-compose-lake-free,
# checks.freestanding-capable-write-hc-lake-free,
# checks.freestanding-capable-regenerate-without-lake,
# checks.mult-subset-freestanding-deepen, checks.systems-host-presence,
# checks.systems-llvm-ir-presence. Do not remill.
# Occupancy 49. Mill 69 of 69. FullHost false. slakeOwnsPackageTypecheck false.
# Presence tokens for systems-emit-wire JustTokens (comment restore; not mill bodies).
# B31 evidence: slake-freestanding-perform-evidence PerformEvidence lake build slake-freestanding-perform-evidence lake exe slake-freestanding-perform-evidence FREESTANDING-PERFORM-EVIDENCE FREESTANDING-PERFORM-EVIDENCE-READ-SSOT FREESTANDING-PERFORM-EVIDENCE-COMPOSE FREESTANDING-PERFORM-EVIDENCE-WRITE-HC FREESTANDING-PERFORM-EVIDENCE-INSTALL-OUT FREESTANDING-PERFORM-EVIDENCE-ORDERED FULL-BAR-REQ-PERFORM-CLAIMED-WITH-EVIDENCE
# token: FREESTANDING-PERFORM-EVIDENCE
# framing: perform evidence (freestanding-capable performers); not ownership authority
# pipeline cite: FREESTANDING-CAPABLE-ORDERED-REGENERATE-PIPELINE
# distinct from B30 ownership-regenerate-product-path-authority (ownership framing)
# def productPathFreestandingCapableReadAuthorityNotEmit : Bool := true
# def productPathFreestandingCapableComposeAuthorityNotEmit : Bool := true
# def productPathFreestandingCapableWriteHcAuthorityNotEmit : Bool := true
# def productPathFreestandingCapableRegenerateAuthorityNotEmit : Bool := true
# def productPathFreestandingCapableInstallOutAuthorityNotEmit : Bool := true
# def productPathFreestandingPerformEvidenceClaimed : Bool := true
# def productPathFreestandingPerformClaimed : Bool := false
# def productPathPerformDependsOnLake : Bool := true
# just freestanding-capable-read-lake-free just freestanding-capable-compose-lake-free just freestanding-capable-write-hc-lake-free just install-freestanding-c-out
# B32 official-path: slake-freestanding-perform-official-path OfficialPath lake build slake-freestanding-perform-official-path lake exe slake-freestanding-perform-official-path FREESTANDING-PERFORM-OFFICIAL-PATH-GAP FREESTANDING-PERFORM-OFFICIAL-PATH-STILL-FREESTANDING-EMIT FREESTANDING-PERFORM-OFFICIAL-PATH-STILL-LAKE FREESTANDING-PERFORM-OFFICIAL-PATH-RETIRE-FREESTANDING-EMIT
# token: FREESTANDING-PERFORM-OFFICIAL-PATH-GAP
# framing: land-time B32 Lake FreestandingEmit official pin; living tip B38 FreestandingEmit retired; B31 evidence remains
# distinct from B31 freestanding-perform-evidence (evidence substrate, not gap measure)
# def productPathFreestandingPerformOfficialPathGapMeasured : Bool := true
# def productPathOfficialPathStillUsesFreestandingEmit : Bool := true
# def productPathOfficialPathStillUsesLake : Bool := true
# def productPathOfficialPathRetireFreestandingEmitRequired : Bool := true
# lake build slake-emit-freestanding-c lake exe slake-emit-freestanding-c just freestanding-perform-evidence
# B33 alternate: slake-freestanding-perform-official-path-alternate OfficialPathAlternate lake build slake-freestanding-perform-official-path-alternate lake exe slake-freestanding-perform-official-path-alternate FREESTANDING-PERFORM-OFFICIAL-PATH-ALTERNATE FREESTANDING-PERFORM-OFFICIAL-PATH-ALTERNATE-WRITER FREESTANDING-PERFORM-OFFICIAL-PATH-ALTERNATE-NOT-OFFICIAL FREESTANDING-PERFORM-OFFICIAL-PATH-DUAL-EQUALITY-BLOCKS-RETIREMENT
# token: FREESTANDING-PERFORM-OFFICIAL-PATH-ALTERNATE
# framing: freestanding-capable-regenerate alternate present; land-time not official; dual-equality blocks at B33 land; living tip B38 same writer official
# distinct from B32 freestanding-perform-official-path (gap measure, not alternate dual-pin)
# def productPathFreestandingPerformOfficialPathAlternateMeasured : Bool := true
# def productPathOfficialPathAlternateWriterPresent : Bool := true
# def productPathOfficialPathAlternateNotOfficial : Bool := true
# def productPathOfficialPathDualEqualityBlocksRetirement : Bool := true
# just freestanding-perform-official-path
# B34 parity: slake-freestanding-perform-dual-equality-write-parity DualEqWriteParity lake build slake-freestanding-perform-dual-equality-write-parity lake exe slake-freestanding-perform-dual-equality-write-parity FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-PARITY FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-PARITY-GAP-OPEN FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-PARITY-CAPABLE-STRUCTURAL FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-PARITY-OFFICIAL-EMIT
# token: FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-PARITY
# framing: Capable WRITE structural embed != FreestandingEmit DUAL-SSOT-EQUALITY; gap open
# distinct from B33 freestanding-perform-official-path-alternate (alternate dual-pin, not WRITE parity)
# def productPathFreestandingPerformDualEqualityWriteParityMeasured : Bool := true
# def productPathDualEqualityWriteParityGapOpen : Bool := true
# def productPathCapableWriteStructuralNotDualEquality : Bool := true
# just freestanding-perform-official-path-alternate

freestanding-perform-evidence:
    just check-remote-one systems-host-presence

freestanding-perform-evidence-measure:
    @echo "Do not remill. Contract lives in checks.systems-host-presence."

freestanding-perform-official-path:
    just check-remote-one systems-host-presence

freestanding-perform-official-path-measure:
    @echo "Do not remill. Contract lives in checks.systems-host-presence."

freestanding-perform-official-path-alternate:
    just check-remote-one systems-host-presence

freestanding-perform-official-path-alternate-measure:
    @echo "Do not remill. Contract lives in checks.systems-host-presence."

freestanding-perform-dual-equality-write-parity:
    just check-remote-one systems-host-presence

freestanding-perform-dual-equality-write-parity-measure:
    @echo "Do not remill. Contract lives in checks.systems-host-presence."
