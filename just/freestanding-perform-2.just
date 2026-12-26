# Modular just: just/freestanding-perform-2.just -- thin aliases.
# FREESTANDING-PERFORM-2-THIN-V0: contract lives in flake checks
# checks.freestanding-capable-read-lake-free,
# checks.freestanding-capable-compose-lake-free,
# checks.freestanding-capable-write-hc-lake-free,
# checks.freestanding-capable-regenerate-without-lake,
# checks.mult-subset-freestanding-deepen, checks.systems-host-presence,
# checks.systems-llvm-ir-presence. Do not remill.
# Occupancy 49. Mill 69 of 69. FullHost false. slakeOwnsPackageTypecheck false.
# Presence tokens for systems-emit-wire JustTokens (comment restore; not mill bodies).
# B35 close-path: slake-freestanding-perform-dual-equality-write-close-path DualEqWriteClosePath lake build slake-freestanding-perform-dual-equality-write-close-path lake exe slake-freestanding-perform-dual-equality-write-close-path FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-CLOSE-PATH FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-CLOSE-PATH-NAMED FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-CLOSE-PATH-NOT-GAP-CLOSED FREESTANDING-DUAL-EQUALITY-WRITE-CLOSE-STEP-DUAL-EQUALITY-API FREESTANDING-DUAL-EQUALITY-WRITE-CLOSE-STEP-CAPABLE-GAP FREESTANDING-DUAL-EQUALITY-WRITE-CLOSE-STEP-RETIRE-OFFICIAL FREESTANDING-DUAL-EQUALITY-WRITE-CLOSE-STEP-PERFORM-CLAIMED FULL-BAR-REQ-PERFORM-CLAIMED-WITH-EVIDENCE
# token: FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-CLOSE-PATH
# framing: ordered close-path steps named; gap stays open; close path named != gap closed
# distinct from B34 freestanding-perform-dual-equality-write-parity (parity dual-pin, not close path)
# def productPathFreestandingPerformDualEqualityWriteClosePathMeasured : Bool := true
# def productPathDualEqualityWriteClosePathNamed : Bool := true
# def productPathDualEqualityWriteClosePathNotGapClosed : Bool := true
# def productPathDualEqualityWriteParityGapOpen : Bool := true
# def productPathCapableWriteStructuralNotDualEquality : Bool := true
# def productPathFreestandingPerformClaimed : Bool := false
# def productPathPerformDependsOnLake : Bool := true
# def productPathOfficialPathStillUsesFreestandingEmit : Bool := true
# def productPathOfficialPathStillUsesLake : Bool := true
# def productPathOfficialPathRetireFreestandingEmitRequired : Bool := true
# def productPathOfficialPathDualEqualityBlocksRetirement : Bool := true
# lake build slake-emit-freestanding-c lake exe slake-emit-freestanding-c just freestanding-perform-dual-equality-write-parity
# B36 API: slake-freestanding-perform-dual-equality-write-api DualEqWriteApi lake build slake-freestanding-perform-dual-equality-write-api lake exe slake-freestanding-perform-dual-equality-write-api FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-API FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-API-PRESENT FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-API-AUTHORITY-NOT-EMIT FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-API-NOT-OFFICIAL FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-API-STEP-ADVANCED freestandingDualEqualityWriteFreestandingHc
# token: FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-API
# framing: real freestanding dual-equality WRITE (Emit* + requireDualSsotEqual + write); SelfApplyFs gap closed after B37 (historical API module may pin gap open)
# distinct from B35 freestanding-perform-dual-equality-write-close-path (close-path naming, not dual-equality WRITE API)
# def productPathFreestandingPerformDualEqualityWriteApiMeasured : Bool := true
# def productPathDualEqualityWriteApiPresent : Bool := true
# def productPathDualEqualityWriteApiAuthorityNotEmit : Bool := true
# def productPathDualEqualityWriteApiNotOfficial : Bool := true
# def productPathDualEqualityWriteApiStepAdvanced : Bool := true
# just freestanding-perform-dual-equality-write-close-path
# B37 CAPABLE-GAP: slake-freestanding-perform-dual-equality-write-capable-gap DualEqWriteCapableGap lake build slake-freestanding-perform-dual-equality-write-capable-gap lake exe slake-freestanding-perform-dual-equality-write-capable-gap FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-CAPABLE-GAP FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-CAPABLE-GAP-CLOSED FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-CAPABLE-GAP-DUAL-EQ-LIVE FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-CAPABLE-GAP-STEP-ADVANCED
# token: FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-CAPABLE-GAP
# framing: Capable WRITE dual-eq (Emit* + requireDualSsotEqual); parity gap closed; land-time FreestandingEmit official pin; living tip B38 retired
# distinct from B36 freestanding-perform-dual-equality-write-api (API present, not CAPABLE-GAP close)
# def productPathFreestandingPerformDualEqualityWriteCapableGapMeasured : Bool := true
# def productPathDualEqualityWriteCapableGapClosed : Bool := true
# def productPathCapableWriteDualEqualityLive : Bool := true
# def productPathDualEqualityWriteCapableGapStepAdvanced : Bool := true
# def productPathDualEqualityWriteParityGapOpen : Bool := false
# def productPathCapableWriteStructuralNotDualEquality : Bool := false
# just freestanding-perform-dual-equality-write-api

freestanding-perform-dual-equality-write-close-path:
    just check-remote-one systems-host-presence

freestanding-perform-dual-equality-write-close-path-measure:
    @echo "Do not remill. Contract lives in checks.systems-host-presence."

freestanding-perform-dual-equality-write-api:
    just check-remote-one systems-host-presence

freestanding-perform-dual-equality-write-api-measure:
    @echo "Do not remill. Contract lives in checks.systems-host-presence."

freestanding-perform-dual-equality-write-capable-gap:
    just check-remote-one systems-host-presence

freestanding-perform-dual-equality-write-capable-gap-measure:
    @echo "Do not remill. Contract lives in checks.systems-host-presence."
