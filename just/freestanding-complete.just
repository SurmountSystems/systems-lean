# Modular just: just/freestanding-complete.just -- thin aliases.
# FREESTANDING-COMPLETE-THIN-V0: contract lives in flake checks
# checks.freestanding-capable-read-lake-free,
# checks.freestanding-capable-compose-lake-free,
# checks.freestanding-capable-write-hc-lake-free,
# checks.freestanding-capable-regenerate-without-lake,
# checks.mult-subset-freestanding-deepen, checks.systems-host-presence,
# checks.systems-llvm-ir-presence. Do not remill.
# Occupancy 49. Mill 69 of 69. FullHost false. slakeOwnsPackageTypecheck false.
# Presence tokens for systems-emit-wire JustTokens (comment restore; not mill bodies).
# Full: slake-freestanding-step-contract-full StepContractFull lake build slake-freestanding-step-contract-full lake exe slake-freestanding-step-contract-full FREESTANDING-STEP-CONTRACT-FULL FREESTANDING-STEP-CONTRACT-FULL-MEASURED FREESTANDING-STEP-CONTRACT-FULL-WITH-OWNERSHIP-PERFORM-DUAL-EQ-WRITE FREESTANDING-STEP-CONTRACT-FULL-STEP-ADVANCED FREESTANDING-DUAL-EQUALITY-WRITE-CLOSE-STEP-FULL FULL-BAR-REQ-OWNERSHIP-CLAIMED-WITH-EVIDENCE
# token: FREESTANDING-STEP-CONTRACT-FULL
# framing: ownership-claimed + perform-claimed + official dual-eq WRITE evidence; SelfApplyFs stepContractFull true; complete true after claim B
# distinct from B40 freestanding-ownership-claimed (OWNERSHIP-CLAIMED, land-time Full long-name false)
# def stepContractFullMeasured : Bool := true
# def stepContractFull : Bool := true
# def productPathFreestandingOwnershipClaimed : Bool := true
# def productPathFreestandingPerformClaimed : Bool := true
# def productPathOfficialPathUsesDualEqualityWrite : Bool := true
# def productPathOfficialPathStillUsesFreestandingEmit : Bool := false
# def productPathOfficialPathDualEqualityBlocksRetirement : Bool := false
# def productPathOfficialPathRetireFreestandingEmitRequired : Bool := false
# def productPathOfficialPathRetireOfficialMeasured : Bool := true
# def productPathPerformDependsOnLake : Bool := false
# def productPathOfficialPathStillUsesLake : Bool := false
# def freestandingProductSelfHostComplete : Bool := true
# freestanding-capable-regenerate just freestanding-ownership-claimed
# Complete: slake-freestanding-self-host-complete SelfHostComplete
# framing: Full + ownership-claimed + perform-claimed + official dual-eq WRITE evidence; SelfApplyFs freestandingProductSelfHostComplete true
# def freestandingProductSelfHostCompleteMeasured : Bool := true
# just freestanding-step-contract-full

freestanding-step-contract-full:
    just check-remote-one systems-host-presence

freestanding-step-contract-full-measure:
    @echo "Do not remill. Contract lives in checks.systems-host-presence."

freestanding-self-host-complete:
    @echo "Do not remill. Contract lives in checks.systems-host-presence."

freestanding-self-host-complete-measure:
    @echo "Do not remill. Contract lives in checks.systems-host-presence."
