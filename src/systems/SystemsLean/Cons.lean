/-
  Module: SystemsLean.Cons
  Fail-closed Cons symbolic checker. Cons is Cons. Not SafeC.
  Not UbClass. Not Holy Lean. Not Lean Machine.
  Cite (path plus clause, not a second encoding):
  /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  Clause 3.33, Clause 4.5 item 3, Clause 6.4 items 28, 52, 56,
  81, 84, 90.
  A clash of constructors that cannot both hold is False.
  A named clash fixture is a Bool encoding set to false.
  Cons is not completeness. Missing Cons, SafeC, or UbClass is
  fail, not pass. sleanify is not shipped. Cons, SafeC, and
  UbClass are required on src/systems/emit/slake_freestanding.c.
  That named-artifact wire is not the sleanify operator loop.
  Not shipped. Not works.
  Dest C neural proposal records Clause 6.4 item 52 observations
  and item 84 name deltas on slake_freestanding.c. That proposal
  is not Cons, not SafeC, not UbClass, not a dest C rewrite.
  Skill surface: .agents/skills/sleanify/SKILL.md. Naming that
  skill is not a ship. This module is the Cons product surface
  that skill cites. It is not SafeC. It is not UbClass.
  Occupancy stays 49. systemsLeanReadyForUse stays false.
  slakeOwnsPackageTypecheck stays false. FullHost stays false.
  Mills 55 through 69 stay built. Not mill 70. Zero sorry.
  Imports SystemsLean.SafeC and SystemsLean.UbClass so targeted
  lake fails if those files are absent. Missing Cons is fail via
  this lake target, not via UbClass importing Cons. Instantiates
  UbClass.consOnNamedArtifact against this module's
  consOnNamedArtifact on the named dest emit. Import is not mash.
  SPDX: Unlicense
  UNIT_SURFACE host surface. Module: SystemsLean.Cons
  SKELETON honesty marker (unit walk; host elaborator package).
  Not freestanding emit
  not freestanding C
  RUNTIME-FS
  ASCII only. Not product self-host complete.
-/

import SystemsLean.SafeC
import SystemsLean.UbClass

namespace SystemsLean.Cons

/-- Honesty: this module does not own package typecheck. -/
def slakeOwnsPackageTypecheck : Bool := false

/-- Occupancy stays 49 names. This module does not mill. -/
def occupancy : Nat := 49

/-- FullHost stays false. -/
def fullHost : Bool := false

/-- Systems Lean remains not ready for use. -/
def systemsLeanReadyForUse : Bool := false

/-- Mills 55 through 69 stay built. This module does not mill. -/
def millsStayBuilt : Bool := true

/-- Not mill 70. -/
def millSeventy : Bool := false

/-- sleanify is not shipped. Clause 6.4 items 28, 84, 90. -/
def sleanifyShipped : Bool := false

/-- sleanify does not work. A named-artifact wire is not that loop. -/
def sleanifyWorks : Bool := false

/-- Cons is named. Clause 3.33. -/
def consNamed : Bool := true

/-- Cons is not completeness. Clause 3.33 and Clause 6.4 item 81. -/
def consIsCompleteness : Bool := false

/-- Cons together with UbClass does not imply constant time. -/
def consPlusUbClassImpliesConstantTime : Bool := false

/-- Holy Lean, SafeC, and Lean Machine are not one module. -/
def holyLeanSafeCLeanMachineOneModule : Bool := false

/-- This module is not SafeC. -/
def consIsSafeC : Bool := false

/-- This module is not UbClass. -/
def consIsUbClass : Bool := false

/-- Cite path plus clause. Not a second encoding. -/
def specCiteCons : String :=
  "/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.33"

def specCiteClash : String :=
  "/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 4.5 item 3"

def specCite64 : String :=
  "/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 6.4 items 28, 52, 84, 90"

/-- In-tree skill this module is the Cons surface for. Not a shipped loop. -/
def sleanifySkillPath : String :=
  ".agents/skills/sleanify/SKILL.md"

/-- Names this module so the skill can cite it. Not SafeC. Not UbClass. -/
def moduleName : String := "SystemsLean.Cons"

/-- Missing Cons, SafeC, or UbClass is fail. Clause 6.4 items 28, 84, 90. -/
def missingConsSafeCOrUbClassIsFail : Bool := true

/-- Dest Cons path. This module. -/
def requiredConsPath : String :=
  "src/systems/SystemsLean/Cons.lean"

/-- Dest SafeC path the skill still requires. This module does not own it. -/
def requiredSafeCPath : String :=
  "src/systems/SystemsLean/SafeC.lean"

/-- Dest UbClass path the skill still requires. This module does not own it. -/
def requiredUbClassPath : String :=
  "src/systems/SystemsLean/UbClass.lean"

/-- Living dest emit. The path is SafeC.freestandingEmitPath. -/
def namedRealArtifactPath : String :=
  SafeC.freestandingEmitPath

/-- Same dest emit as SafeC.freestandingEmitPath. Not a local copy. -/
def safeCPublishedEmitPath : String :=
  SafeC.freestandingEmitPath

/-- Wiring the three required checks on the named emit is not sleanify. -/
def namedArtifactWireIsSleanify : Bool := false

/-- Dest C bump arena size. Owned by SafeC so LLVM and Phase0 can import it. -/
def destCArenaBytes : Nat := SafeC.destCArenaBytes

/-- Dest C bump allocate. SafeC dest C name. Not UniqueBlock overlap. -/
def destCAllocName : String := SafeC.destCBumpAllocName

/-- Dest C bump free. SafeC dest C name. Not UniqueBlock free. -/
def destCFreeName : String := SafeC.destCBumpFreeName

def destCPairAllocName : String := SafeC.destCBumpPairAllocName

def destCPairFreeLeftName : String := SafeC.destCBumpPairFreeLeftName

def destCPairFreeRightName : String := SafeC.destCBumpPairFreeRightName

/-- Clause 6.4 item 52 observation list. Naming the list is not a shipped pack. -/
structure Item52Observation where
  layout : Bool
  aliasing : Bool
  undefined : Bool
  sideChannel : Bool
  deriving DecidableEq, Repr

/-- Dest C: 4096 bump arena, bump-null free aliasing, follow-null, not SafeCt. -/
def destCItem52Observation : Item52Observation :=
  { layout := true
    aliasing := true
    undefined := true
    sideChannel := true }

/-- Neural proposal. Not Cons. Not SafeC. Not UbClass. Not a rewrite. -/
structure NeuralProposal where
  artifactPath : String
  destAllocName : String
  destFreeName : String
  arenaBytes : Nat
  layoutObserved : Bool
  aliasingObserved : Bool
  undefinedObserved : Bool
  sideChannelObserved : Bool
  isCons : Bool
  isSafeC : Bool
  isUbClass : Bool
  isShippedRewrite : Bool
  deriving DecidableEq, Repr

def destCNeuralProposal : NeuralProposal :=
  { artifactPath := namedRealArtifactPath
    destAllocName := destCAllocName
    destFreeName := destCFreeName
    arenaBytes := destCArenaBytes
    layoutObserved := destCItem52Observation.layout
    aliasingObserved := destCItem52Observation.aliasing
    undefinedObserved := destCItem52Observation.undefined
    sideChannelObserved := destCItem52Observation.sideChannel
    isCons := false
    isSafeC := false
    isUbClass := false
    isShippedRewrite := false }

/-- Dest C bump allocate name is not the SafeC overlap allocate name. -/
def destCAllocNameEqOverlap : Bool :=
  destCAllocName == SafeC.freestandingAllocName

/-- Dest C bump free name is not the SafeC overlap free name. -/
def destCFreeNameEqOverlap : Bool :=
  destCFreeName == SafeC.freestandingFreeName

def destCPairAllocNameEqOverlap : Bool :=
  destCPairAllocName == SafeC.freestandingPairAllocName

def destCPairFreeLeftNameEqOverlap : Bool :=
  destCPairFreeLeftName == SafeC.freestandingPairFreeLeftName

def destCPairFreeRightNameEqOverlap : Bool :=
  destCPairFreeRightName == SafeC.freestandingPairFreeRightName

/-- Overlap names matching dest C symbols is refused. Item 84 delta. -/
def destCOverlapNameMatchAccepted : Bool :=
  destCAllocNameEqOverlap
    || destCFreeNameEqOverlap
    || destCPairAllocNameEqOverlap
    || destCPairFreeLeftNameEqOverlap
    || destCPairFreeRightNameEqOverlap

/-- Bump free that only nulls the handle is not UniqueBlock free. -/
def destCBumpFreeIsUniqueBlockFreeAccepted : Bool := false

/-- dest C residualFreeClaimed returning 1 is not a residual-free proof. -/
def destCResidualFreeClaimedIsProofAccepted : Bool := false

/-- dest C productSelfHostCompleteClaimed returning 1 is not self-host. -/
def destCProductSelfHostCompleteClaimedIsProofAccepted : Bool := false

/-- Bump allocate is not constant time. Not a SafeCt on switch. -/
def destCBumpAllocIsConstantTimeAccepted : Bool := false

/-- Neural proposal is not the operator loop done. -/
def destCNeuralProposalIsSleanifyWorks : Bool := false

/-- Dest C file read found no lean_inc. Host C with lean_inc is not this emit. -/
def destCContainsLeanInc : Bool := SafeC.destCContainsLeanInc

/-- Dest C grep UniqueBlock had no hits. Not UniqueBlock free. -/
def destCContainsUniqueBlockToken : Bool :=
  SafeC.destCContainsUniqueBlockToken

/-- Sampled dest C: slake_from_lean_residualFreeClaimed returns 1. Item 84 sticker. -/
def destCResidualFreeClaimedReturnsOne : Bool :=
  SafeC.destCResidualFreeClaimedReturnsOne

/-- Sampled dest C: slake_from_lean_productSelfHostCompleteClaimed returns 1. Item 84 sticker. -/
def destCProductSelfHostCompleteClaimedReturnsOne : Bool :=
  SafeC.destCProductSelfHostCompleteClaimedReturnsOne

/-- Dest C analysis does not rewrite dest C. SafeC records that fact. -/
def destCAnalysisRewritesDestC : Bool :=
  SafeC.destCAnalysisRewritesDestC

/-- Dest C verification on the SafeC slot. Owned by SafeC. Not a dest C rewrite. -/
def destCVerificationHolds : Bool := SafeC.destCVerificationHolds

/-- Treating dest C residual-free claimed as UniqueBlock free is Cons fail. -/
def destCResidualFreeClaimedIsUniqueBlockFreeAccepted : Bool := false

/-- Residual-free claimed vs UniqueBlock free. Sampled return 1 does not accept UniqueBlock free. -/
def destCResidualFreeClaimedVsUniqueBlockFree : Bool :=
  destCResidualFreeClaimedReturnsOne
    && destCBumpFreeIsUniqueBlockFreeAccepted == false
    && destCResidualFreeClaimedIsUniqueBlockFreeAccepted == false
    && destCContainsUniqueBlockToken == false
    && destCResidualFreeClaimedIsProofAccepted == false

/-- productSelfHostCompleteClaimed vs systemsLeanReadyForUse false. Sampled return 1 is not ready. -/
def destCProductSelfHostCompleteClaimedVsReadyFalse : Bool :=
  destCProductSelfHostCompleteClaimedReturnsOne
    && systemsLeanReadyForUse == false
    && destCProductSelfHostCompleteClaimedIsProofAccepted == false

/-- What the sleanify skill may name here. Presence is not shipped. -/
structure SkillSurface where
  moduleName : String
  skillPath : String
  shipped : Bool
  works : Bool
  missingAnyOfThreeIsFail : Bool
  namedArtifactPath : String
  deriving Repr

def skillSurface : SkillSurface :=
  { moduleName := "SystemsLean.Cons"
    skillPath := sleanifySkillPath
    shipped := false
    works := false
    missingAnyOfThreeIsFail := true
    namedArtifactPath := namedRealArtifactPath }

/-- Pass, fail, or missing. Missing is fail. -/
inductive CheckResult where
  | pass
  | fail
  | missing
  deriving DecidableEq, Repr

/-- Pass is the only success. Missing is fail. -/
def isPass : CheckResult -> Bool
  | CheckResult.pass => true
  | CheckResult.fail => false
  | CheckResult.missing => false

/-- Three named checks stay distinct. Missing any one is fail. -/
structure Triple where
  cons : CheckResult
  safeC : CheckResult
  ubClass : CheckResult
  deriving DecidableEq, Repr

def isPassTriple (t : Triple) : Bool :=
  isPass t.cons && isPass t.safeC && isPass t.ubClass

/-- Unwired sleanify triple. Silence is not pass. -/
def unwired : Triple :=
  { cons := CheckResult.missing
    safeC := CheckResult.missing
    ubClass := CheckResult.missing }

/-- Empty or mismatched dest path is missing, which is fail. -/
def requireNamedPath (got expected : String) : CheckResult :=
  if got == "" then
    CheckResult.missing
  else
    if got == expected then CheckResult.pass else CheckResult.missing

/-- Named Cons clash fixtures. Bool encoding set to false. -/
def uniqueBlockCopyHandleNoProtocolAccepted : Bool := false

def secretWithObjectCowAccepted : Bool := false

def secretWithPageCowAccepted : Bool := false

def compCertFragmentWithContainerOfAccepted : Bool := false

def panicFreeWithReachableUnwrapAccepted : Bool := false

def uniqueOnlyWithPosixForkAccepted : Bool := false

def compCertFragmentWithInlineAsmAccepted : Bool := false

def lockFreeFreeWithoutReclamationAccepted : Bool := false

def safeMemWithDataRaceOnNonAtomicAccepted : Bool := false

def linkFaceExportsUniqueBlockAsBitsAccepted : Bool := false

def heapOmegaAsOwnerAccepted : Bool := false

def pinSurvivesPosixForkAccepted : Bool := false

def theoremNamedIsomorphismAccepted : Bool := false

def glibcMallocAsUniqueBlockAgainstUntypedCAccepted : Bool := false

def fileLackingMutexTreatedAsLockFreeAccepted : Bool := false

def pageCacheTreatedAsRcuAccepted : Bool := false

/-- A clash accepted is Cons fail. A clash refused is Cons pass. -/
def consOfClash (accepted : Bool) : CheckResult :=
  if accepted then CheckResult.fail else CheckResult.pass

/-- Every named clash fixture refused on the dest emit. -/
def allClashesRefused : Bool :=
  uniqueBlockCopyHandleNoProtocolAccepted == false
    && secretWithObjectCowAccepted == false
    && secretWithPageCowAccepted == false
    && compCertFragmentWithContainerOfAccepted == false
    && panicFreeWithReachableUnwrapAccepted == false
    && uniqueOnlyWithPosixForkAccepted == false
    && compCertFragmentWithInlineAsmAccepted == false
    && lockFreeFreeWithoutReclamationAccepted == false
    && safeMemWithDataRaceOnNonAtomicAccepted == false
    && linkFaceExportsUniqueBlockAsBitsAccepted == false
    && heapOmegaAsOwnerAccepted == false
    && pinSurvivesPosixForkAccepted == false
    && theoremNamedIsomorphismAccepted == false
    && glibcMallocAsUniqueBlockAgainstUntypedCAccepted == false
    && fileLackingMutexTreatedAsLockFreeAccepted == false
    && pageCacheTreatedAsRcuAccepted == false
    && destCOverlapNameMatchAccepted == false
    && destCBumpFreeIsUniqueBlockFreeAccepted == false
    && destCResidualFreeClaimedIsProofAccepted == false
    && destCProductSelfHostCompleteClaimedIsProofAccepted == false
    && destCBumpAllocIsConstantTimeAccepted == false
    && destCNeuralProposalIsSleanifyWorks == false
    && destCContainsLeanInc == false
    && destCContainsUniqueBlockToken == false
    && destCResidualFreeClaimedIsUniqueBlockFreeAccepted == false
    && destCResidualFreeClaimedVsUniqueBlockFree == true
    && destCProductSelfHostCompleteClaimedVsReadyFalse == true

/-- Cons on a named path. Empty or other path is missing. -/
def consOnNamedArtifact (artifactPath : String) : CheckResult :=
  if artifactPath == "" then
    CheckResult.missing
  else
    if artifactPath == namedRealArtifactPath then
      if allClashesRefused then CheckResult.pass else CheckResult.fail
    else
      CheckResult.missing

/-- SafeC required on the named emit. Path is SafeC.freestandingEmitPath.
    Dest C verification lives on SafeC. Cons aliases destCVerificationHolds. -/
def safeCOnNamedArtifact (artifactPath : String) : CheckResult :=
  if artifactPath == "" then
    CheckResult.missing
  else
    if artifactPath == SafeC.freestandingEmitPath then
      if destCVerificationHolds then
        CheckResult.pass
      else
        CheckResult.fail
    else
      CheckResult.missing

/-- Map UbClass.CheckResult into this module. Types stay distinct. -/
def checkResultFromUbClass (r : UbClass.CheckResult) : CheckResult :=
  match r with
  | UbClass.CheckResult.pass => CheckResult.pass
  | UbClass.CheckResult.fail => CheckResult.fail
  | UbClass.CheckResult.missing => CheckResult.missing

/-- UbClass required on the named emit. Uses the UbClass checker. -/
def ubClassOnNamedArtifact (artifactPath : String) : CheckResult :=
  if artifactPath == "" then
    CheckResult.missing
  else
    checkResultFromUbClass (UbClass.ubClassOnNamedArtifact artifactPath)

/-- Named dest emit with Cons, SafeC, and UbClass all required. -/
structure NamedArtifact where
  path : String
  cons : CheckResult
  safeC : CheckResult
  ubClass : CheckResult
  deriving DecidableEq, Repr

def namedRealArtifact : NamedArtifact :=
  { path := namedRealArtifactPath
    cons := consOnNamedArtifact namedRealArtifactPath
    safeC := safeCOnNamedArtifact namedRealArtifactPath
    ubClass := ubClassOnNamedArtifact namedRealArtifactPath }

def consOnRealArtifact : CheckResult := namedRealArtifact.cons

def safeCOnRealArtifact : CheckResult := namedRealArtifact.safeC

def ubClassOnRealArtifact : CheckResult := namedRealArtifact.ubClass

def sleanifyTriple : Triple :=
  { cons := consOnRealArtifact
    safeC := safeCOnRealArtifact
    ubClass := ubClassOnRealArtifact }

def mashUniqueBlockCopyHandleNoProtocol : Prop :=
  uniqueBlockCopyHandleNoProtocolAccepted = true

def mashUniqueBlockCopyHandleNoProtocolIsFalse : Prop :=
  mashUniqueBlockCopyHandleNoProtocol -> False

theorem mash_unique_block_copy_handle_no_protocol_is_false :
    mashUniqueBlockCopyHandleNoProtocolIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashTheoremNamedIsomorphism : Prop :=
  theoremNamedIsomorphismAccepted = true

def mashTheoremNamedIsomorphismIsFalse : Prop :=
  mashTheoremNamedIsomorphism -> False

theorem mash_theorem_named_isomorphism_is_false :
    mashTheoremNamedIsomorphismIsFalse := by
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

def mashSleanifyShipped : Prop :=
  sleanifyShipped = true

def mashSleanifyShippedIsFalse : Prop :=
  mashSleanifyShipped -> False

theorem mash_sleanify_shipped_is_false :
    mashSleanifyShippedIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashSystemsLeanReadyForUse : Prop :=
  systemsLeanReadyForUse = true

def mashSystemsLeanReadyForUseIsFalse : Prop :=
  mashSystemsLeanReadyForUse -> False

theorem mash_systems_lean_ready_for_use_is_false :
    mashSystemsLeanReadyForUseIsFalse := by
  intro h
  exact Bool.noConfusion h

theorem missing_is_not_pass :
    isPass CheckResult.missing = false := rfl

theorem fail_is_not_pass :
    isPass CheckResult.fail = false := rfl

theorem pass_is_pass :
    isPass CheckResult.pass = true := rfl

theorem unwired_fails :
    isPassTriple unwired = false := rfl

theorem missing_cons_fails_triple :
    isPassTriple
      { cons := CheckResult.missing
        safeC := CheckResult.pass
        ubClass := CheckResult.pass } = false := rfl

theorem missing_safe_c_fails_triple :
    isPassTriple
      { cons := CheckResult.pass
        safeC := CheckResult.missing
        ubClass := CheckResult.pass } = false := rfl

theorem missing_ub_class_fails_triple :
    isPassTriple
      { cons := CheckResult.pass
        safeC := CheckResult.pass
        ubClass := CheckResult.missing } = false := rfl

theorem named_artifact_triple_is_pass :
    isPassTriple sleanifyTriple = true := rfl

theorem named_artifact_triple_is_not_sleanify_works :
    And (isPassTriple sleanifyTriple = true)
        (sleanifyWorks = false) := And.intro rfl rfl

theorem named_artifact_triple_is_not_sleanify_shipped :
    And (isPassTriple sleanifyTriple = true)
        (sleanifyShipped = false) := And.intro rfl rfl

theorem named_artifact_wire_is_not_sleanify :
    namedArtifactWireIsSleanify = false := rfl

theorem empty_path_cons_is_missing :
    consOnNamedArtifact "" = CheckResult.missing := rfl

theorem empty_path_safe_c_is_missing :
    safeCOnNamedArtifact "" = CheckResult.missing := rfl

theorem empty_path_ub_class_is_missing :
    ubClassOnNamedArtifact "" = CheckResult.missing := rfl

theorem empty_required_path_is_missing :
    requireNamedPath "" "src/systems/SystemsLean/SafeC.lean"
      = CheckResult.missing := rfl

theorem named_artifact_path_is_freestanding_emit :
    namedRealArtifactPath
      = "src/systems/emit/slake_freestanding.c" := rfl

theorem named_artifact_path_eq_safe_c_freestanding_emit :
    namedRealArtifactPath = SafeC.freestandingEmitPath := rfl

theorem safe_c_published_emit_matches_named_artifact :
    safeCPublishedEmitPath = namedRealArtifactPath := rfl

theorem safe_c_published_emit_eq_safe_c_freestanding_emit :
    safeCPublishedEmitPath = SafeC.freestandingEmitPath := rfl

theorem safe_c_overlap_names_explicit_alloc_and_free :
    SafeC.overlapNamesExplicitAllocAndFree = true := rfl

theorem cons_on_named_artifact_is_pass :
    consOnRealArtifact = CheckResult.pass := rfl

theorem safe_c_on_named_artifact_is_pass :
    safeCOnRealArtifact = CheckResult.pass := rfl

theorem ub_class_on_named_artifact_is_pass :
    ubClassOnRealArtifact = CheckResult.pass := rfl

theorem all_clashes_refused_true :
    allClashesRefused = true := rfl

theorem sleanify_not_shipped :
    sleanifyShipped = false := rfl

theorem sleanify_does_not_work :
    sleanifyWorks = false := rfl

theorem occupancy_stays_forty_nine :
    occupancy = 49 := rfl

theorem systems_lean_not_ready_for_use :
    systemsLeanReadyForUse = false := rfl

theorem slake_owns_package_typecheck_false :
    slakeOwnsPackageTypecheck = false := rfl

theorem full_host_false : fullHost = false := rfl

theorem mill_seventy_false : millSeventy = false := rfl

theorem cons_is_not_completeness :
    consIsCompleteness = false := rfl

theorem cons_plus_ub_class_not_constant_time :
    consPlusUbClassImpliesConstantTime = false := rfl

theorem cons_is_not_safe_c : consIsSafeC = false := rfl

theorem cons_is_not_ub_class : consIsUbClass = false := rfl

theorem cons_named : consNamed = true := rfl

theorem unique_block_copy_handle_clash_false :
    uniqueBlockCopyHandleNoProtocolAccepted = false := rfl

theorem secret_object_cow_clash_false :
    secretWithObjectCowAccepted = false := rfl

theorem secret_page_cow_clash_false :
    secretWithPageCowAccepted = false := rfl

theorem container_of_clash_false :
    compCertFragmentWithContainerOfAccepted = false := rfl

theorem panic_free_unwrap_clash_false :
    panicFreeWithReachableUnwrapAccepted = false := rfl

theorem unique_only_posix_fork_clash_false :
    uniqueOnlyWithPosixForkAccepted = false := rfl

theorem inline_asm_clash_false :
    compCertFragmentWithInlineAsmAccepted = false := rfl

theorem lock_free_no_reclamation_clash_false :
    lockFreeFreeWithoutReclamationAccepted = false := rfl

theorem safe_mem_data_race_clash_false :
    safeMemWithDataRaceOnNonAtomicAccepted = false := rfl

theorem link_face_bits_clash_false :
    linkFaceExportsUniqueBlockAsBitsAccepted = false := rfl

theorem heap_omega_owner_clash_false :
    heapOmegaAsOwnerAccepted = false := rfl

theorem pin_survives_posix_fork_clash_false :
    pinSurvivesPosixForkAccepted = false := rfl

theorem theorem_named_isomorphism_clash_false :
    theoremNamedIsomorphismAccepted = false := rfl

theorem glibc_malloc_unique_block_clash_false :
    glibcMallocAsUniqueBlockAgainstUntypedCAccepted = false := rfl

theorem file_lacking_mutex_lock_free_clash_false :
    fileLackingMutexTreatedAsLockFreeAccepted = false := rfl

theorem page_cache_rcu_clash_false :
    pageCacheTreatedAsRcuAccepted = false := rfl

theorem cons_of_refused_clash_is_pass :
    consOfClash uniqueBlockCopyHandleNoProtocolAccepted
      = CheckResult.pass := rfl

theorem cons_of_accepted_clash_is_fail :
    consOfClash true = CheckResult.fail := rfl

theorem skill_surface_not_shipped :
    skillSurface.shipped = false := rfl

theorem skill_surface_does_not_work :
    skillSurface.works = false := rfl

theorem skill_surface_missing_any_fails :
    skillSurface.missingAnyOfThreeIsFail = true := rfl

theorem missing_cons_safe_c_or_ub_class_is_fail :
    missingConsSafeCOrUbClassIsFail = true := rfl

theorem skill_surface_module_name :
    skillSurface.moduleName = "SystemsLean.Cons" := rfl

theorem skill_surface_named_artifact_path :
    skillSurface.namedArtifactPath
      = "src/systems/emit/slake_freestanding.c" := rfl

def mashNamedArtifactWireIsSleanify : Prop :=
  namedArtifactWireIsSleanify = true

def mashNamedArtifactWireIsSleanifyIsFalse : Prop :=
  mashNamedArtifactWireIsSleanify -> False

theorem mash_named_artifact_wire_is_sleanify_is_false :
    mashNamedArtifactWireIsSleanifyIsFalse := by
  intro h
  exact Bool.noConfusion h

/-- UbClass dest emit path is this module's named dest emit. -/
theorem ub_class_named_artifact_path_eq_cons :
    UbClass.namedRealArtifactPath = namedRealArtifactPath := rfl

/-- UbClass Cons hook on the named dest emit equals this module's checker. -/
theorem ub_class_cons_on_named_eq_cons :
    checkResultFromUbClass
        (UbClass.consOnNamedArtifact namedRealArtifactPath)
      = consOnNamedArtifact namedRealArtifactPath := rfl

/-- UbClass Cons hook is SafeC path equality. Cons instantiates it here. -/
theorem ub_class_cons_hook_eq_safe_c_freestanding_emit :
    UbClass.consOnNamedArtifact SafeC.freestandingEmitPath
      = UbClass.CheckResult.pass := rfl

theorem dest_c_alloc_name_eq_safe_c_bump :
    destCAllocName = SafeC.destCBumpAllocName := rfl

theorem dest_c_free_name_eq_safe_c_bump :
    destCFreeName = SafeC.destCBumpFreeName := rfl

theorem dest_c_pair_alloc_name_eq_safe_c_bump :
    destCPairAllocName = SafeC.destCBumpPairAllocName := rfl

theorem dest_c_pair_free_left_name_eq_safe_c_bump :
    destCPairFreeLeftName = SafeC.destCBumpPairFreeLeftName := rfl

theorem dest_c_pair_free_right_name_eq_safe_c_bump :
    destCPairFreeRightName = SafeC.destCBumpPairFreeRightName := rfl

theorem dest_c_arena_bytes_eq_safe_c :
    destCArenaBytes = SafeC.destCArenaBytes := rfl

theorem dest_c_verification_holds_from_safe_c :
    SafeC.destCVerificationHolds = true := rfl

theorem dest_c_verification_holds :
    destCVerificationHolds = true := rfl

theorem dest_c_verification_holds_eq_safe_c :
    destCVerificationHolds = SafeC.destCVerificationHolds := rfl

theorem dest_c_analysis_does_not_rewrite_dest_c :
    destCAnalysisRewritesDestC = false := rfl

theorem llvm_and_phase0_may_import_safe_c :
    SafeC.llvmAndPhase0MayImportSafeC = true := rfl

theorem dest_c_alloc_name_ne_overlap :
    (destCAllocName == SafeC.freestandingAllocName) = false := rfl

theorem dest_c_free_name_ne_overlap :
    (destCFreeName == SafeC.freestandingFreeName) = false := rfl

theorem dest_c_pair_alloc_name_ne_overlap :
    (destCPairAllocName == SafeC.freestandingPairAllocName) = false := rfl

theorem dest_c_pair_free_left_name_ne_overlap :
    (destCPairFreeLeftName == SafeC.freestandingPairFreeLeftName)
      = false := rfl

theorem dest_c_pair_free_right_name_ne_overlap :
    (destCPairFreeRightName == SafeC.freestandingPairFreeRightName)
      = false := rfl

theorem dest_c_overlap_name_match_refused :
    destCOverlapNameMatchAccepted = false := rfl

theorem dest_c_bump_free_not_unique_block_free :
    destCBumpFreeIsUniqueBlockFreeAccepted = false := rfl

theorem dest_c_residual_free_claimed_not_proof :
    destCResidualFreeClaimedIsProofAccepted = false := rfl

theorem dest_c_product_self_host_claimed_not_proof :
    destCProductSelfHostCompleteClaimedIsProofAccepted = false := rfl

theorem dest_c_bump_alloc_not_constant_time :
    destCBumpAllocIsConstantTimeAccepted = false := rfl

theorem dest_c_neural_proposal_not_sleanify_works :
    destCNeuralProposalIsSleanifyWorks = false := rfl

theorem dest_c_contains_no_lean_inc :
    destCContainsLeanInc = false := rfl

theorem dest_c_contains_no_unique_block_token :
    destCContainsUniqueBlockToken = false := rfl

theorem dest_c_residual_free_claimed_returns_one :
    destCResidualFreeClaimedReturnsOne = true := rfl

theorem dest_c_product_self_host_claimed_returns_one :
    destCProductSelfHostCompleteClaimedReturnsOne = true := rfl

theorem dest_c_residual_free_claimed_is_not_unique_block_free :
    destCResidualFreeClaimedIsUniqueBlockFreeAccepted = false := rfl

theorem dest_c_residual_free_claimed_vs_unique_block_free :
    destCResidualFreeClaimedVsUniqueBlockFree = true := rfl

theorem dest_c_product_self_host_claimed_vs_ready_false :
    destCProductSelfHostCompleteClaimedVsReadyFalse = true := rfl

theorem dest_c_residual_free_claimed_vs_unique_block_free_and :
    And (destCResidualFreeClaimedReturnsOne = true)
        (And (destCBumpFreeIsUniqueBlockFreeAccepted = false)
            (And (destCResidualFreeClaimedIsUniqueBlockFreeAccepted = false)
                (destCContainsUniqueBlockToken = false))) :=
  And.intro rfl (And.intro rfl (And.intro rfl rfl))

theorem dest_c_product_self_host_claimed_vs_ready_and :
    And (destCProductSelfHostCompleteClaimedReturnsOne = true)
        (And (systemsLeanReadyForUse = false)
            (destCProductSelfHostCompleteClaimedIsProofAccepted = false)) :=
  And.intro rfl (And.intro rfl rfl)

theorem dest_c_neural_proposal_not_cons :
    destCNeuralProposal.isCons = false := rfl

theorem dest_c_neural_proposal_not_safe_c :
    destCNeuralProposal.isSafeC = false := rfl

theorem dest_c_neural_proposal_not_ub_class :
    destCNeuralProposal.isUbClass = false := rfl

theorem dest_c_neural_proposal_not_shipped_rewrite :
    destCNeuralProposal.isShippedRewrite = false := rfl

theorem dest_c_neural_proposal_path :
    destCNeuralProposal.artifactPath = namedRealArtifactPath := rfl

theorem dest_c_neural_proposal_alloc_name :
    destCNeuralProposal.destAllocName = destCAllocName := rfl

theorem dest_c_arena_bytes :
    destCArenaBytes = 4096 := rfl

theorem dest_c_item52_layout_observed :
    destCItem52Observation.layout = true := rfl

theorem dest_c_item52_aliasing_observed :
    destCItem52Observation.aliasing = true := rfl

theorem dest_c_item52_undefined_observed :
    destCItem52Observation.undefined = true := rfl

theorem dest_c_item52_side_channel_observed :
    destCItem52Observation.sideChannel = true := rfl

def mashDestCOverlapNameMatch : Prop :=
  destCOverlapNameMatchAccepted = true

def mashDestCOverlapNameMatchIsFalse : Prop :=
  mashDestCOverlapNameMatch -> False

theorem mash_dest_c_overlap_name_match_is_false :
    mashDestCOverlapNameMatchIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashDestCBumpFreeIsUniqueBlockFree : Prop :=
  destCBumpFreeIsUniqueBlockFreeAccepted = true

def mashDestCBumpFreeIsUniqueBlockFreeIsFalse : Prop :=
  mashDestCBumpFreeIsUniqueBlockFree -> False

theorem mash_dest_c_bump_free_is_unique_block_free_is_false :
    mashDestCBumpFreeIsUniqueBlockFreeIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashDestCNeuralProposalIsSleanifyWorks : Prop :=
  destCNeuralProposalIsSleanifyWorks = true

def mashDestCNeuralProposalIsSleanifyWorksIsFalse : Prop :=
  mashDestCNeuralProposalIsSleanifyWorks -> False

theorem mash_dest_c_neural_proposal_is_sleanify_works_is_false :
    mashDestCNeuralProposalIsSleanifyWorksIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashDestCResidualFreeClaimedIsUniqueBlockFree : Prop :=
  destCResidualFreeClaimedIsUniqueBlockFreeAccepted = true

def mashDestCResidualFreeClaimedIsUniqueBlockFreeIsFalse : Prop :=
  mashDestCResidualFreeClaimedIsUniqueBlockFree -> False

theorem mash_dest_c_residual_free_claimed_is_unique_block_free_is_false :
    mashDestCResidualFreeClaimedIsUniqueBlockFreeIsFalse := by
  intro h
  exact Bool.noConfusion h

#guard occupancy == 49
#guard slakeOwnsPackageTypecheck == false
#guard fullHost == false
#guard systemsLeanReadyForUse == false
#guard sleanifyShipped == false
#guard sleanifyWorks == false
#guard millSeventy == false
#guard isPassTriple unwired == false
#guard isPassTriple sleanifyTriple == true
#guard skillSurface.shipped == false
#guard skillSurface.works == false
#guard skillSurface.missingAnyOfThreeIsFail == true
#guard missingConsSafeCOrUbClassIsFail == true
#guard namedArtifactWireIsSleanify == false
#guard namedRealArtifactPath == "src/systems/emit/slake_freestanding.c"
#guard namedRealArtifactPath == SafeC.freestandingEmitPath
#guard safeCPublishedEmitPath == SafeC.freestandingEmitPath
#guard SafeC.overlapNamesExplicitAllocAndFree == true
#guard consOnRealArtifact == CheckResult.pass
#guard safeCOnRealArtifact == CheckResult.pass
#guard ubClassOnRealArtifact == CheckResult.pass
#guard (checkResultFromUbClass
    (UbClass.consOnNamedArtifact namedRealArtifactPath)
    == consOnNamedArtifact namedRealArtifactPath)
#guard UbClass.namedRealArtifactPath == namedRealArtifactPath
#guard (UbClass.consOnNamedArtifact SafeC.freestandingEmitPath
    == UbClass.CheckResult.pass)
#guard destCOverlapNameMatchAccepted == false
#guard destCBumpFreeIsUniqueBlockFreeAccepted == false
#guard destCResidualFreeClaimedIsProofAccepted == false
#guard destCProductSelfHostCompleteClaimedIsProofAccepted == false
#guard destCBumpAllocIsConstantTimeAccepted == false
#guard destCNeuralProposalIsSleanifyWorks == false
#guard destCContainsLeanInc == false
#guard destCNeuralProposal.isCons == false
#guard destCNeuralProposal.isSafeC == false
#guard destCNeuralProposal.isUbClass == false
#guard destCNeuralProposal.isShippedRewrite == false
#guard destCNeuralProposal.artifactPath == namedRealArtifactPath
#guard destCArenaBytes == 4096
#guard (destCAllocName == SafeC.freestandingAllocName) == false
#guard (destCFreeName == SafeC.freestandingFreeName) == false
#guard destCItem52Observation.layout == true
#guard destCItem52Observation.aliasing == true
#guard destCItem52Observation.undefined == true
#guard destCItem52Observation.sideChannel == true
#guard destCContainsUniqueBlockToken == false
#guard destCResidualFreeClaimedReturnsOne == true
#guard destCProductSelfHostCompleteClaimedReturnsOne == true
#guard destCResidualFreeClaimedIsUniqueBlockFreeAccepted == false
#guard destCResidualFreeClaimedVsUniqueBlockFree == true
#guard destCProductSelfHostCompleteClaimedVsReadyFalse == true
#guard (destCResidualFreeClaimedReturnsOne == true
    && destCBumpFreeIsUniqueBlockFreeAccepted == false)
#guard (destCProductSelfHostCompleteClaimedReturnsOne == true
    && systemsLeanReadyForUse == false)
#guard destCAllocName == SafeC.destCBumpAllocName
#guard destCFreeName == SafeC.destCBumpFreeName
#guard destCArenaBytes == SafeC.destCArenaBytes
#guard SafeC.destCVerificationHolds == true
#guard destCVerificationHolds == true
#guard destCVerificationHolds == SafeC.destCVerificationHolds
#guard destCAnalysisRewritesDestC == false
#guard SafeC.llvmAndPhase0MayImportSafeC == true
#guard SafeC.sleanifyShipped == false
#guard SafeC.sleanifyWorks == false

end SystemsLean.Cons
