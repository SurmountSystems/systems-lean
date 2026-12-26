# Modular just: just/ownership.just. ProductPathOwnershipRegenerate slake-ownership-regenerate. Do not remill.
# lake build slake-ownership-regenerate lake exe slake-ownership-regenerate
# OWNERSHIP-REGENERATE-INSTALL-LAKE-FREE OWNERSHIP-REGENERATE-READ-LAKE-FREE OWNERSHIP-REGENERATE-COMPOSE-LAKE-FREE OWNERSHIP-REGENERATE-WRITE-HC-LAKE-FREE OWNERSHIP-REGENERATE-LAKE-FREE-JOIN OWNERSHIP-REGENERATE-PRODUCT-PATH-AUTHORITY
# Lake-free: no lake build/exe; dual SSOT presence+token only
# ProductPathReadSsot.dualSsotSpecs
# Lake-free: no lake build/exe; plan/apply/body dual SSOT presence+token only
# ProductPathComposePlan.planApplyBodySpecs
# Lake-free: no lake build/exe; freestanding .h/.c presence+token only
# ProductPathWriteHc.emitHeaderBase
# Lake-free: no lake build/exe; joins existing Lake-free Capable* + ownership path recipes
# just freestanding-capable-read-lake-free just freestanding-capable-compose-lake-free just freestanding-capable-write-hc-lake-free just ownership-regenerate-read-only just ownership-regenerate-compose-only just ownership-regenerate-write-hc-only just ownership-regenerate-install-only
# token: OWNERSHIP-REGENERATE-PRODUCT-PATH-AUTHORITY
# authority: freestanding-capable path (AuthorityNotEmit); not FreestandingEmit
# pipeline cite: FREESTANDING-CAPABLE-ORDERED-REGENERATE-PIPELINE
# distinct from B29 ownership-regenerate-lake-free join
# def productPathFreestandingCapableReadAuthorityNotEmit : Bool := true
# def productPathFreestandingCapableComposeAuthorityNotEmit : Bool := true
# def productPathFreestandingCapableWriteHcAuthorityNotEmit : Bool := true
# def productPathFreestandingCapableRegenerateAuthorityNotEmit : Bool := true
# def productPathFreestandingCapableInstallOutAuthorityNotEmit : Bool := true
ownership-regenerate:
    just check-remote-one systems-emit-wire
ownership-regenerate-install-only:
    just check-remote-one systems-emit-wire
ownership-regenerate-read-only:
    just check-remote-one ownership-regenerate-read-only
ownership-regenerate-compose-only:
    just check-remote-one ownership-regenerate-compose-only
ownership-regenerate-write-hc-only:
    just check-remote-one ownership-regenerate-write-hc-only
ownership-regenerate-lake-free:
    just check-remote-one systems-emit-wire
ownership-regenerate-product-path-authority:
    just check-remote-one systems-emit-wire
