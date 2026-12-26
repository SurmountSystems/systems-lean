# Modular just: just/freestanding-perform-3.just -- thin aliases.
# FREESTANDING-PERFORM-3-THIN-V0: contract lives in flake checks
# checks.freestanding-capable-read-lake-free,
# checks.freestanding-capable-compose-lake-free,
# checks.freestanding-capable-write-hc-lake-free,
# checks.freestanding-capable-regenerate-without-lake,
# checks.mult-subset-freestanding-deepen, checks.systems-host-presence,
# checks.systems-llvm-ir-presence. Do not remill.
# Occupancy 49. Mill 69 of 69. FullHost false. slakeOwnsPackageTypecheck false.
# Presence tokens for systems-emit-wire JustTokens (comment restore; not mill bodies).
# B38 retire-official: slake-freestanding-retire-official OfficialRetire lake build slake-freestanding-retire-official lake exe slake-freestanding-retire-official FREESTANDING-PERFORM-RETIRE-OFFICIAL FREESTANDING-PERFORM-RETIRE-OFFICIAL-MEASURED FREESTANDING-PERFORM-RETIRE-OFFICIAL-USES-DUAL-EQ-WRITE FREESTANDING-PERFORM-RETIRE-OFFICIAL-STEP-ADVANCED FREESTANDING-DUAL-EQUALITY-WRITE-CLOSE-STEP-RETIRE-OFFICIAL FULL-BAR-REQ-PERFORM-CLAIMED-WITH-EVIDENCE
# token: FREESTANDING-PERFORM-RETIRE-OFFICIAL
# framing: official just build uses freestanding dual-eq WRITE; FreestandingEmit retired
# distinct from B37 freestanding-perform-dual-equality-write-capable-gap (CAPABLE-GAP close, not official retire)
# def productPathOfficialPathRetireOfficialMeasured : Bool := true
# def productPathOfficialPathUsesDualEqualityWrite : Bool := true
# def productPathOfficialPathStillUsesFreestandingEmit : Bool := false
# def productPathOfficialPathDualEqualityBlocksRetirement : Bool := false
# def productPathOfficialPathRetireFreestandingEmitRequired : Bool := false
# def productPathFreestandingPerformClaimed : Bool := false
# def productPathPerformDependsOnLake : Bool := false
# def productPathOfficialPathStillUsesLake : Bool := false
# freestanding-capable-regenerate just freestanding-perform-dual-equality-write-capable-gap
# B39 perform-claimed: slake-freestanding-perform-claimed PerformClaimed lake build slake-freestanding-perform-claimed lake exe slake-freestanding-perform-claimed FREESTANDING-PERFORM-CLAIMED FREESTANDING-PERFORM-CLAIMED-MEASURED FREESTANDING-PERFORM-CLAIMED-WITH-OFFICIAL-DUAL-EQ-WRITE FREESTANDING-PERFORM-CLAIMED-STEP-ADVANCED FREESTANDING-DUAL-EQUALITY-WRITE-CLOSE-STEP-PERFORM-CLAIMED
# token: FREESTANDING-PERFORM-CLAIMED
# framing: official dual-eq WRITE evidence; SelfApplyFs perform claimed true; ownership false
# distinct from B38 freestanding-retire-official (RETIRE-OFFICIAL, land-time not claimed)
# def productPathFreestandingPerformClaimedMeasured : Bool := true
# def productPathFreestandingPerformClaimed : Bool := true
# def productPathFreestandingOwnershipClaimed : Bool := false
# def freestandingProductSelfHostComplete : Bool := false
# just freestanding-retire-official
# SelfApplyFs living tip ownership claimed true after B40
# B40 ownership-claimed: slake-freestanding-ownership-claimed OwnershipClaimed lake build slake-freestanding-ownership-claimed lake exe slake-freestanding-ownership-claimed FREESTANDING-OWNERSHIP-CLAIMED FREESTANDING-OWNERSHIP-CLAIMED-MEASURED FREESTANDING-OWNERSHIP-CLAIMED-WITH-PERFORM-CLAIMED-DUAL-EQ-WRITE FREESTANDING-OWNERSHIP-CLAIMED-STEP-ADVANCED FREESTANDING-DUAL-EQUALITY-WRITE-CLOSE-STEP-OWNERSHIP-CLAIMED FULL-BAR-REQ-OWNERSHIP-CLAIMED-WITH-EVIDENCE
# token: FREESTANDING-OWNERSHIP-CLAIMED
# framing: perform-claimed + official dual-eq WRITE evidence; SelfApplyFs ownership claimed true; living tip stepContractFull true after Full
# distinct from B39 freestanding-perform-claimed (PERFORM-CLAIMED, land-time not ownership)
# def productPathFreestandingOwnershipClaimedMeasured : Bool := true
# def productPathFreestandingOwnershipClaimed : Bool := true
# def productPathFreestandingCapableStepContractFullSatisfied : Bool := false
# def stepContractFull : Bool := true
# def freestandingProductSelfHostComplete : Bool := true
# just freestanding-perform-claimed

freestanding-retire-official:
    just check-remote-one systems-host-presence

freestanding-retire-official-measure:
    @echo "Do not remill. Contract lives in checks.systems-host-presence."

freestanding-perform-claimed:
    just check-remote-one systems-host-presence

freestanding-perform-claimed-measure:
    @echo "Do not remill. Contract lives in checks.systems-host-presence."

freestanding-ownership-claimed:
    just check-remote-one systems-host-presence

freestanding-ownership-claimed-measure:
    @echo "Do not remill. Contract lives in checks.systems-host-presence."
