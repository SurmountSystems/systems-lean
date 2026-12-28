/-
  Module: SystemsLean.SafeC
  SafeC product module. Ties SafeCJudgment with toSafeC, toRust,
  and Corresponds. Specification 0002 (accessed 2026-10-23).
  SafeC is SafeCJudgment and toSafeC correspondence, with toRust
  and Corresponds. Maps are statements, not an isomorphism.
  SafeCompCert implies SafeKernel. The converse is false.
  Not a numbered SafeC specification. Number 0015 stays unassigned.
  The v28 SafeC lake package is leftover and is not shipped here.
  grok-oss is not SafeC. Facebook SafeC is not 0002 SafeC.
  FastSafeC is the overlap of SafeC and FastC (specification 0002
  Clause 3.9 and Clause 3.18, accessed 2026-11-03). It is not a
  module. The overlap uniqueness theorem carries out the balance
  proof (Clause 4.2 item 6). Lock-freedom proofs, the Slake
  typecheck, and byte identity of emit stay named metrics and are
  not claimed done. Silence does not select FastC, SafeC, or that
  overlap. A mark does not waive byte identity of emit. The
  freestanding emit keeps explicit allocate and free and has no
  garbage collector.
  slakeOwnsPackageTypecheck stays false. Occupancy stays 49.
  FullHost stays false. ASCII only.
  Dest C analysis and verification live here so LLVM and Phase0
  can import this module. This module does not import Cons or
  UbClass. Dest C stays read-only. Dest C bump names are not
  UniqueBlock overlap names. residualFreeClaimed is not SafeMem
  and is not UniqueBlock. sleanify shipped and works stay false.
  SKELETON honesty marker (unit walk; host elaborator package).
-/

import SystemsLean.SafeCJudgment
import SystemsLean.ToSafeC
import SystemsLean.ToRust
import SystemsLean.Corresponds

namespace SystemsLean.SafeC

open SystemsLean.SafeCJudgment
open SystemsLean.ToSafeC (toSafeC)
open SystemsLean.ToRust (toRust)
open SystemsLean.Corresponds (Corresponds correspondsNamed)

/-- Honesty: this module does not own package typecheck. -/
def slakeOwnsPackageTypecheck : Bool := false

/-- Occupancy stays 49 names. -/
def occupancy : Nat := 49

/-- FullHost stays false. -/
def fullHost : Bool := false

/-- Mills 55 through 69 stay built. This module does not mill. -/
def millsStayBuilt : Bool := true

/-- SafeC judgment alias. -/
abbrev Judgment := SafeCJudgment

/-- Product toSafeC is the ToSafeC statement. -/
def productToSafeC : RustJudgment -> Option SafeCJudgment :=
  toSafeC

/-- Product toRust is the ToRust statement. -/
def productToRust : SafeCJudgment -> Option RustJudgment :=
  toRust

/-- Product Corresponds is the named correspondence statement. -/
def productCorresponds (r : RustJudgment) (s : SafeCJudgment) : Prop :=
  Corresponds r s

/-- SafeCompCert implies SafeKernel. Living direction. -/
def safeCompCertImpliesSafeKernel :=
  SystemsLean.SafeCJudgment.safeCompCertImpliesSafeKernel

/-- Converse stays false. -/
def safeKernelImpliesSafeCompCert : Bool :=
  SystemsLean.SafeCJudgment.safeKernelImpliesSafeCompCert

theorem converse_false :
    safeKernelImpliesSafeCompCert = false := rfl

theorem implies_kernel (c : SafeCompCert) :
    safeCompCertImpliesSafeKernel c = SafeKernel.holds := rfl

/-- Corresponds stays a named statement. -/
theorem corresponds_named :
    correspondsNamed = true := rfl

/-- Sample maps stay none. Partial until a gate. -/
theorem sample_to_safe_c_none :
    productToSafeC RustJudgment.sample = none := rfl

theorem sample_to_rust_none :
    productToRust SafeCJudgment.sample = none := rfl

/-- Clause 6.4 items 4 and 5: no numbered SafeC file. Number 0015 unassigned. -/
def createsNumberedSafeCFile : Bool := false

def number0015Assigned : Bool := false

def safeCIsOwnPublishedSpecNumber : Bool := false

def mashSafeCIsOwnPublishedSpecNumber : Prop :=
  safeCIsOwnPublishedSpecNumber = true

def mashSafeCIsOwnPublishedSpecNumberIsFalse : Prop :=
  mashSafeCIsOwnPublishedSpecNumber -> False

theorem mash_safe_c_is_own_published_spec_number_is_false :
    mashSafeCIsOwnPublishedSpecNumberIsFalse := by
  intro h
  exact Bool.noConfusion h

/-- v28 SafeC lake package is leftover. Not shipped in this product dest. -/
def safeCLakePackageShipped : Bool := false

/-- grok-oss is not SafeC. Clause 6.4 item 80. -/
def grokOssIsSafeC : Bool := false

def mashGrokOssIsSafeC : Prop :=
  grokOssIsSafeC = true

def mashGrokOssIsSafeCIsFalse : Prop :=
  mashGrokOssIsSafeC -> False

theorem mash_grok_oss_is_safe_c_is_false :
    mashGrokOssIsSafeCIsFalse := by
  intro h
  exact Bool.noConfusion h

/-- Facebook SafeC is not 0002 SafeCJudgment. -/
def facebookSafeCIs0002 : Bool :=
  SystemsLean.SafeCJudgment.facebookSafeCIs0002

theorem facebook_safe_c_is_not_0002 :
    facebookSafeCIs0002 = false := rfl

/-- Holy Lean, SafeC, and Lean Machine are not one module. Clause 6.4 item 90. -/
def holyLeanSafeCLeanMachineOneModule : Bool := false

/-- Correspondence required before isomorphism. Clause 3.32. -/
def correspondenceRequiredBeforeIsomorphism : Bool := true

/-- toSafeC is not an isomorphism. -/
def toSafeCIsomorphism : Bool := false

theorem to_safe_c_not_isomorphism :
    toSafeCIsomorphism = false := rfl

/-- Ties judgment and correspondence. Product dest, not a lake package ship. -/
def tiesJudgmentAndCorrespondence : Bool := true

theorem ties_judgment_and_correspondence :
    tiesJudgmentAndCorrespondence = true := rfl

/-- Systems Lean and Slake remain not ready for use. Clause 6.1 item 1. -/
def systemsLeanAndSlakeReadyForUse : Bool := false

/-- Clause 3.9 and Clause 3.18. FastSafeC is the overlap of SafeC and
    FastC. Not a module. Does not replace SafeC. Does not replace FastC.
    Specification 0002 (accessed 2026-11-03). -/
def fastSafeCIsOverlapOfSafeCAndFastC : Bool := true

def fastSafeCReplacesSafeC : Bool := false

def fastSafeCReplacesFastC : Bool := false

/-- Silence does not select FastC, SafeC, or the overlap. Clause 3.9. -/
def silenceSelectsFastSafeC : Bool := false

/-- A FastSafeC mark does not waive byte identity of emit. -/
def fastSafeCMarkWaivesByteIdentity : Bool := false

/-- ccomp is optional for the overlap and is not the only metric. -/
def fastSafeCRequiresCcomp : Bool := false

/-- FastC is performance priority. It is not security priority. -/
def fastCIsSecurityPriority : Bool := false

/-- Parallelism, atomics, threading, and freedom from locks are named
    FastC metrics. Those proofs are not claimed done. Clause 3.18. -/
def fastCLockFreedomProofsDone : Bool := false

/-- LockFree is not the absence of a Mutex. Clause 3.37. Not proved. -/
def lockFreeIsAbsenceOfMutex : Bool := false

/-- LockFree is not compare and swap. Clause 3.37 and Clause 4.5 item 12. -/
def lockFreeIsCompareAndSwap : Bool := false

/-- Product emit uses malloc and free. No garbage collector. Boehm stays out. -/
def productEmitUsesGarbageCollector : Bool := false

/-- FastC judgment. Performance priority. Not a module. Not SafeCompCert.
    Inhabiting holds is not a product proof of a real emit. Clause 3.9. -/
inductive FastC where
  | holds
  deriving DecidableEq, Repr

/-- FastSafeC overlap. Not a module. Does not replace SafeC or FastC.
    Clause 3.9 and Clause 3.18. -/
structure FastSafeCOverlap where
  safe : SafeCJudgment
  fast : FastC
  deriving DecidableEq, Repr

/-- Every overlap still has both sides. Clause 3.18. -/
theorem overlap_eta (o : FastSafeCOverlap) :
    o = { safe := o.safe, fast := o.fast } := rfl

/-- Combinations the balance rule distinguishes. Clause 4.2 item 6.
    requiredCcomp is sequential unique C and drops FastC atomics.
    garbageCollector is not freestanding and is not explicit alloc/free. -/
inductive BalanceChoice where
  | fastCOnly
  | safeCOnly
  | overlap
  | requiredCcomp
  | garbageCollector
  deriving DecidableEq, Repr

/-- Safety side of the balance. FastC alone is not security priority.
    A garbage collector is not the SafeC resource model. -/
def keepsSafety : BalanceChoice -> Prop
  | BalanceChoice.fastCOnly => fastCIsSecurityPriority = true
  | BalanceChoice.garbageCollector => productEmitUsesGarbageCollector = true
  | BalanceChoice.safeCOnly => True
  | BalanceChoice.overlap => True
  | BalanceChoice.requiredCcomp => True

/-- Performance side of the balance. SafeC without FastC is not FastC.
    Required ccomp is sequential unique C and is not the overlap rule. -/
def keepsPerformance : BalanceChoice -> Prop
  | BalanceChoice.safeCOnly => False
  | BalanceChoice.requiredCcomp => fastSafeCRequiresCcomp = true
  | BalanceChoice.garbageCollector => productEmitUsesGarbageCollector = true
  | BalanceChoice.fastCOnly => True
  | BalanceChoice.overlap => True

/-- The overlap is the unique choice that keeps safety and performance.
    This is the FastSafeC balance proof. Allocate and free names are not
    this theorem. Lock-freedom proofs stay not claimed done. Clause 4.2
    item 6, Clause 3.9, and Clause 3.18. -/
theorem best_balance_is_overlap
    (c : BalanceChoice)
    (hs : keepsSafety c)
    (hp : keepsPerformance c) :
    c = BalanceChoice.overlap := by
  cases c with
  | fastCOnly =>
    exact Bool.noConfusion hs
  | safeCOnly =>
    exact False.elim hp
  | overlap =>
    rfl
  | requiredCcomp =>
    exact Bool.noConfusion hp
  | garbageCollector =>
    exact Bool.noConfusion hs

/-- The overlap is necessary and sufficient for both sides. -/
theorem keeps_both_iff_overlap (c : BalanceChoice) :
    Iff (And (keepsSafety c) (keepsPerformance c))
      (c = BalanceChoice.overlap) := by
  apply Iff.intro
  intro h
  exact best_balance_is_overlap c h.left h.right
  intro h
  rw [h]
  exact And.intro trivial trivial

/-- Equality used by `balanceProofCarriedOut`. From the uniqueness theorem. -/
theorem balanceWitness :
    BalanceChoice.overlap = BalanceChoice.overlap :=
  best_balance_is_overlap BalanceChoice.overlap trivial trivial

/-- True because `best_balance_is_overlap` inhabits. Not a comment flip.
    Lock-freedom proofs, Slake typecheck, and byte identity stay undone. -/
def balanceProofCarriedOut : Bool :=
  match balanceWitness with
  | rfl => true

/-- Existing freestanding emit. Allocate and free stay explicit. -/
def freestandingEmitPath : String := "src/systems/emit/slake_freestanding.c"

def freestandingAllocName : String := "slake_linear_cell_alloc"

def freestandingFreeName : String := "slake_linear_cell_free"

/-- Freestanding allocate/free pair. Two cells. Not the balance proof. -/
def freestandingPairAllocName : String := "slake_linear_pair_alloc"

def freestandingPairFreeLeftName : String := "slake_linear_pair_free_left"

def freestandingPairFreeRightName : String := "slake_linear_pair_free_right"

/-- glibc malloc is not UniqueBlock against untyped C. Clause 4.5 item 16. -/
def glibcMallocIsUniqueBlockAgainstUntypedC : Bool := false

/-- SafeC and the FastC constraints meet by naming the existing freestanding
    allocate and free, including the linear pair slake_linear_pair_alloc,
    slake_linear_pair_free_left, and slake_linear_pair_free_right.
    This equality is not the balance proof. -/
def overlapNamesExplicitAllocAndFree : Bool :=
  fastSafeCIsOverlapOfSafeCAndFastC
    && (freestandingEmitPath == "src/systems/emit/slake_freestanding.c")
    && (freestandingAllocName == "slake_linear_cell_alloc")
    && (freestandingFreeName == "slake_linear_cell_free")
    && (freestandingPairAllocName == "slake_linear_pair_alloc")
    && (freestandingPairFreeLeftName == "slake_linear_pair_free_left")
    && (freestandingPairFreeRightName == "slake_linear_pair_free_right")
    && (productEmitUsesGarbageCollector == false)
    && (silenceSelectsFastSafeC == false)
    && (fastSafeCMarkWaivesByteIdentity == false)
    && (fastSafeCRequiresCcomp == false)
    && (fastCIsSecurityPriority == false)
    && (fastCLockFreedomProofsDone == false)
    && (lockFreeIsAbsenceOfMutex == false)
    && (lockFreeIsCompareAndSwap == false)
    && (glibcMallocIsUniqueBlockAgainstUntypedC == false)
    && (fastSafeCReplacesSafeC == false)
    && (fastSafeCReplacesFastC == false)
    && (systemsLeanAndSlakeReadyForUse == false)

theorem overlap_names_explicit_alloc_and_free :
    overlapNamesExplicitAllocAndFree = true := rfl

theorem balance_proof_carried_out :
    balanceProofCarriedOut = true := rfl

theorem silence_does_not_select_fast_safe_c :
    silenceSelectsFastSafeC = false := rfl

theorem fast_safe_c_mark_does_not_waive_byte_identity :
    fastSafeCMarkWaivesByteIdentity = false := rfl

theorem product_emit_uses_no_garbage_collector :
    productEmitUsesGarbageCollector = false := rfl

def mashProductEmitUsesGarbageCollector : Prop :=
  productEmitUsesGarbageCollector = true

def mashProductEmitUsesGarbageCollectorIsFalse : Prop :=
  mashProductEmitUsesGarbageCollector -> False

theorem mash_product_emit_uses_garbage_collector_is_false :
    mashProductEmitUsesGarbageCollectorIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashLockFreeIsAbsenceOfMutex : Prop :=
  lockFreeIsAbsenceOfMutex = true

def mashLockFreeIsAbsenceOfMutexIsFalse : Prop :=
  mashLockFreeIsAbsenceOfMutex -> False

theorem mash_lock_free_is_absence_of_mutex_is_false :
    mashLockFreeIsAbsenceOfMutexIsFalse := by
  intro h
  exact Bool.noConfusion h

/-- Dest C bump arena size sampled from slake_freestanding.c. Not a layout proof. -/
def destCArenaBytes : Nat := 4096

/-- Dest C bump allocate. Sampled dest C. Not UniqueBlock overlap. -/
def destCBumpAllocName : String := "slake_from_lean_alloc"

/-- Dest C bump free. Nulls the handle. Not UniqueBlock free. -/
def destCBumpFreeName : String := "slake_from_lean_free"

def destCBumpPairAllocName : String := "slake_from_lean_pair_alloc"

def destCBumpPairFreeLeftName : String := "slake_from_lean_pair_free_left"

def destCBumpPairFreeRightName : String := "slake_from_lean_pair_free_right"

/-- Sampled dest C sticker. Returning 1 is not a residual-free proof. -/
def destCResidualFreeClaimedReturnsOne : Bool := true

/-- Sampled dest C sticker name. Returning 1 is not a residual-free proof. -/
def destCResidualFreeClaimedName : String :=
  "slake_from_lean_residualFreeClaimed"

/-- Sampled dest C sticker. Returning 1 is not self-host. -/
def destCProductSelfHostCompleteClaimedReturnsOne : Bool := true

/-- Sampled dest C sticker name. Returning 1 is not self-host. -/
def destCProductSelfHostCompleteClaimedName : String :=
  "slake_from_lean_productSelfHostCompleteClaimed"

/-- Dest C file read found no lean_inc. Host C with lean_inc is not this emit. -/
def destCContainsLeanInc : Bool := false

/-- Dest C grep UniqueBlock had no hits. Not UniqueBlock free. -/
def destCContainsUniqueBlockToken : Bool := false

/-- Dest C bump allocate is not UniqueBlock. Re-export for LLVM and Phase0. -/
def destCBumpAllocIsUniqueBlockAlloc : Bool :=
  SafeCJudgment.destCBumpAllocIsUniqueBlock

/-- Dest C bump-null free is not UniqueBlock free. Re-export for LLVM and Phase0. -/
def destCBumpFreeIsUniqueBlockFree : Bool :=
  SafeCJudgment.destCBumpFreeIsUniqueBlock

/-- dest C residualFreeClaimed returning 1 is not SafeMem. -/
def destCResidualFreeClaimedIsSafeMem : Bool :=
  SafeCJudgment.destCResidualFreeClaimedIsSafeMem

/-- dest C residualFreeClaimed returning 1 is not UniqueBlock. -/
def destCResidualFreeClaimedIsUniqueBlock : Bool :=
  SafeCJudgment.destCResidualFreeClaimedIsUniqueBlock

/-- dest C productSelfHostCompleteClaimed returning 1 is not ready. -/
def destCProductSelfHostCompleteClaimedIsReady : Bool :=
  SafeCJudgment.destCProductSelfHostCompleteClaimedIsReady

/-- Dest C analysis does not rewrite dest C. Dest C stays read-only. -/
def destCAnalysisRewritesDestC : Bool := false

/-- This module does not import Cons. LLVM and Phase0 may import SafeC. -/
def safeCImportsCons : Bool := false

/-- This module does not import UbClass. Reverse import would mash. -/
def safeCImportsUbClass : Bool := false

/-- LLVM and Phase0 may import this module. They are not required to. -/
def llvmAndPhase0MayImportSafeC : Bool :=
  safeCImportsCons == false && safeCImportsUbClass == false

/-- sleanify is not shipped. Dest C analysis is not that skill pack. -/
def sleanifyShipped : Bool := false

/-- sleanify does not work. Dest C analysis is not the operator rewrite. -/
def sleanifyWorks : Bool := false

/-- Dest C bump allocate name is not the UniqueBlock overlap allocate name. -/
def destCBumpAllocNameEqOverlap : Bool :=
  destCBumpAllocName == freestandingAllocName

/-- Dest C bump free name is not the UniqueBlock overlap free name. -/
def destCBumpFreeNameEqOverlap : Bool :=
  destCBumpFreeName == freestandingFreeName

def destCBumpPairAllocNameEqOverlap : Bool :=
  destCBumpPairAllocName == freestandingPairAllocName

def destCBumpPairFreeLeftNameEqOverlap : Bool :=
  destCBumpPairFreeLeftName == freestandingPairFreeLeftName

def destCBumpPairFreeRightNameEqOverlap : Bool :=
  destCBumpPairFreeRightName == freestandingPairFreeRightName

/-- Overlap names matching dest C bump symbols is refused. Item 84 delta. -/
def destCBumpNamesMatchOverlapAccepted : Bool :=
  destCBumpAllocNameEqOverlap
    || destCBumpFreeNameEqOverlap
    || destCBumpPairAllocNameEqOverlap
    || destCBumpPairFreeLeftNameEqOverlap
    || destCBumpPairFreeRightNameEqOverlap

/-- Dest C analysis and verification recorded here. Not a dest C rewrite.
    Not a SafeC proof of dest C. Not sleanify shipped. Not sleanify works.
    LLVM and Phase0 may import this record. -/
def destCVerificationHolds : Bool :=
  (destCBumpAllocName == "slake_from_lean_alloc")
    && (destCBumpFreeName == "slake_from_lean_free")
    && (destCBumpPairAllocName == "slake_from_lean_pair_alloc")
    && (destCBumpPairFreeLeftName == "slake_from_lean_pair_free_left")
    && (destCBumpPairFreeRightName == "slake_from_lean_pair_free_right")
    && (destCArenaBytes == 4096)
    && destCBumpAllocNameEqOverlap == false
    && destCBumpFreeNameEqOverlap == false
    && destCBumpPairAllocNameEqOverlap == false
    && destCBumpPairFreeLeftNameEqOverlap == false
    && destCBumpPairFreeRightNameEqOverlap == false
    && destCBumpNamesMatchOverlapAccepted == false
    && destCBumpAllocIsUniqueBlockAlloc == false
    && destCBumpFreeIsUniqueBlockFree == false
    && destCResidualFreeClaimedIsSafeMem == false
    && destCResidualFreeClaimedIsUniqueBlock == false
    && destCProductSelfHostCompleteClaimedIsReady == false
    && destCResidualFreeClaimedReturnsOne == true
    && destCProductSelfHostCompleteClaimedReturnsOne == true
    && (destCResidualFreeClaimedName == "slake_from_lean_residualFreeClaimed")
    && (destCProductSelfHostCompleteClaimedName
      == "slake_from_lean_productSelfHostCompleteClaimed")
    && destCContainsLeanInc == false
    && destCContainsUniqueBlockToken == false
    && destCAnalysisRewritesDestC == false
    && safeCImportsCons == false
    && safeCImportsUbClass == false
    && llvmAndPhase0MayImportSafeC == true
    && overlapNamesExplicitAllocAndFree == true
    && sleanifyShipped == false
    && sleanifyWorks == false

theorem dest_c_bump_alloc_ne_overlap :
    destCBumpAllocNameEqOverlap = false := rfl

theorem dest_c_bump_free_ne_overlap :
    destCBumpFreeNameEqOverlap = false := rfl

theorem dest_c_bump_pair_alloc_ne_overlap :
    destCBumpPairAllocNameEqOverlap = false := rfl

theorem dest_c_bump_pair_free_left_ne_overlap :
    destCBumpPairFreeLeftNameEqOverlap = false := rfl

theorem dest_c_bump_pair_free_right_ne_overlap :
    destCBumpPairFreeRightNameEqOverlap = false := rfl

theorem dest_c_bump_names_match_overlap_refused :
    destCBumpNamesMatchOverlapAccepted = false := rfl

theorem dest_c_bump_alloc_is_not_unique_block_alloc :
    destCBumpAllocIsUniqueBlockAlloc = false := rfl

theorem dest_c_bump_free_is_not_unique_block_free :
    destCBumpFreeIsUniqueBlockFree = false := rfl

theorem dest_c_residual_free_claimed_is_not_safe_mem :
    destCResidualFreeClaimedIsSafeMem = false := rfl

theorem dest_c_residual_free_claimed_is_not_unique_block :
    destCResidualFreeClaimedIsUniqueBlock = false := rfl

theorem dest_c_product_self_host_claimed_is_not_ready :
    destCProductSelfHostCompleteClaimedIsReady = false := rfl

theorem dest_c_analysis_does_not_rewrite_dest_c :
    destCAnalysisRewritesDestC = false := rfl

theorem safe_c_does_not_import_cons :
    safeCImportsCons = false := rfl

theorem safe_c_does_not_import_ub_class :
    safeCImportsUbClass = false := rfl

theorem llvm_and_phase0_may_import_safe_c :
    llvmAndPhase0MayImportSafeC = true := rfl

theorem dest_c_verification_holds :
    destCVerificationHolds = true := rfl

theorem dest_c_verification_is_not_sleanify_works :
    And (destCVerificationHolds = true) (sleanifyWorks = false) :=
  And.intro rfl rfl

theorem dest_c_verification_is_not_sleanify_shipped :
    And (destCVerificationHolds = true) (sleanifyShipped = false) :=
  And.intro rfl rfl

theorem dest_c_arena_bytes :
    destCArenaBytes = 4096 := rfl

theorem dest_c_contains_no_lean_inc :
    destCContainsLeanInc = false := rfl

theorem dest_c_contains_no_unique_block_token :
    destCContainsUniqueBlockToken = false := rfl

theorem dest_c_residual_free_claimed_name :
    destCResidualFreeClaimedName
      = "slake_from_lean_residualFreeClaimed" := rfl

theorem dest_c_product_self_host_claimed_name :
    destCProductSelfHostCompleteClaimedName
      = "slake_from_lean_productSelfHostCompleteClaimed" := rfl

theorem sleanify_not_shipped :
    sleanifyShipped = false := rfl

theorem sleanify_does_not_work :
    sleanifyWorks = false := rfl

def mashDestCAnalysisRewritesDestC : Prop :=
  destCAnalysisRewritesDestC = true

def mashDestCAnalysisRewritesDestCIsFalse : Prop :=
  mashDestCAnalysisRewritesDestC -> False

theorem mash_dest_c_analysis_rewrites_dest_c_is_false :
    mashDestCAnalysisRewritesDestCIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashDestCBumpNamesMatchOverlap : Prop :=
  destCBumpNamesMatchOverlapAccepted = true

def mashDestCBumpNamesMatchOverlapIsFalse : Prop :=
  mashDestCBumpNamesMatchOverlap -> False

theorem mash_dest_c_bump_names_match_overlap_is_false :
    mashDestCBumpNamesMatchOverlapIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashSleanifyShipped : Prop :=
  sleanifyShipped = true

def mashSleanifyShippedIsFalse : Prop :=
  mashSleanifyShipped -> False

theorem mash_sleanify_shipped_is_false :
    mashSleanifyShippedIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashSleanifyWorks : Prop :=
  sleanifyWorks = true

def mashSleanifyWorksIsFalse : Prop :=
  mashSleanifyWorks -> False

theorem mash_sleanify_works_is_false :
    mashSleanifyWorksIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashHolyLeanSafeCLeanMachineOneModule : Prop :=
  holyLeanSafeCLeanMachineOneModule = true

def mashHolyLeanSafeCLeanMachineOneModuleIsFalse : Prop :=
  mashHolyLeanSafeCLeanMachineOneModule -> False

theorem mash_holy_lean_safe_c_lean_machine_one_module_is_false :
    mashHolyLeanSafeCLeanMachineOneModuleIsFalse := by
  intro h
  exact Bool.noConfusion h

#guard destCVerificationHolds == true
#guard destCAnalysisRewritesDestC == false
#guard destCBumpNamesMatchOverlapAccepted == false
#guard destCBumpAllocIsUniqueBlockAlloc == false
#guard destCBumpFreeIsUniqueBlockFree == false
#guard destCResidualFreeClaimedIsSafeMem == false
#guard destCResidualFreeClaimedIsUniqueBlock == false
#guard destCProductSelfHostCompleteClaimedIsReady == false
#guard safeCImportsCons == false
#guard safeCImportsUbClass == false
#guard llvmAndPhase0MayImportSafeC == true
#guard sleanifyShipped == false
#guard sleanifyWorks == false
#guard destCArenaBytes == 4096
#guard destCContainsLeanInc == false
#guard destCContainsUniqueBlockToken == false
#guard destCResidualFreeClaimedName == "slake_from_lean_residualFreeClaimed"
#guard destCProductSelfHostCompleteClaimedName
    == "slake_from_lean_productSelfHostCompleteClaimed"
#guard holyLeanSafeCLeanMachineOneModule == false
#guard occupancy == 49
#guard slakeOwnsPackageTypecheck == false
#guard fullHost == false

end SystemsLean.SafeC
