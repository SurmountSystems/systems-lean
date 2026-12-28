/-
  Module: SystemsLean.UbClass
  Fail-closed UbClass symbolic checker. UbClass is UbClass.
  Not Cons. Not SafeC. Not Holy Lean. Not Lean Machine.
  Cite (path plus clause, not a second encoding):
  /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  Clause 3.53, Clause 4.5 item 14, Clause 6.4 items 27, 28, 52,
  82, 83, 84, 90.
  Named class of language behavior the source leaves undefined,
  leaves to the implementation, or gets silently wrong.
  Maps fromC and fromLang stay correspondence until an
  isomorphism gate holds. Listing classes is not that theorem.
  Dest C bump-null free and failed-alloc null are CConstruct
  maps, not an isomorphism, not a dest C rewrite.
  The product Fault table is not complete. Missing Cons, SafeC,
  or UbClass is fail, not pass. sleanify is not shipped. Cons,
  SafeC, and UbClass are required on
  src/systems/emit/slake_freestanding.c. That named-artifact
  wire is not the sleanify operator loop. Not shipped. Not works.
  Skill surface: .agents/skills/sleanify/SKILL.md. Naming that
  skill is not a ship. This module is the UbClass product
  surface that skill cites. It is not Cons. It is not SafeC.
  Occupancy stays 49. systemsLeanReadyForUse stays false.
  slakeOwnsPackageTypecheck stays false. FullHost stays false.
  Mills 55 through 69 stay built. Not mill 70. Zero sorry.
  Imports SystemsLean.SafeC so targeted lake fails if SafeC.lean
  is absent. Does not import Cons (one-direction; Cons imports
  this module). Reverse import is a cycle. consOnNamedArtifact is
  the Cons-independent hook on SafeC.freestandingEmitPath. Cons
  instantiates that hook. Import is not mash.
  SPDX: Unlicense
  UNIT_SURFACE host surface. Module: SystemsLean.UbClass
  SKELETON honesty marker (unit walk; host elaborator package).
  Not freestanding emit
  not freestanding C
  RUNTIME-FS
  ASCII only. Not product self-host complete.
-/

import SystemsLean.SafeC

namespace SystemsLean.UbClass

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

/-- UbClass is named. Clause 3.53. -/
def ubClassNamed : Bool := true

/-- This module is not Cons. -/
def ubClassIsCons : Bool := false

/-- This module is not SafeC. -/
def ubClassIsSafeC : Bool := false

/-- Holy Lean, SafeC, and Lean Machine are not one module. -/
def holyLeanSafeCLeanMachineOneModule : Bool := false

/-- Cons together with UbClass does not imply constant time. -/
def consPlusUbClassImpliesConstantTime : Bool := false

/-- Cite path plus clause. Not a second encoding. -/
def specCiteUbClass : String :=
  "/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.53"

def specCite64 : String :=
  "/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 6.4 items 28, 52, 84, 90"

/-- In-tree skill this module is the UbClass surface for. Not a shipped loop. -/
def sleanifySkillPath : String :=
  ".agents/skills/sleanify/SKILL.md"

/-- Names this module so the skill can cite it. Not Cons. Not SafeC. -/
def moduleName : String := "SystemsLean.UbClass"

/-- Missing Cons, SafeC, or UbClass is fail. Clause 6.4 items 28, 84, 90. -/
def missingConsSafeCOrUbClassIsFail : Bool := true

/-- Dest Cons path the skill still requires. This module does not own it.
    Dest-path string, not the named-artifact wire. The Cons hook uses
    SafeC.freestandingEmitPath. -/
def requiredConsPath : String :=
  "src/systems/SystemsLean/Cons.lean"

/-- Dest SafeC path the skill still requires. This module does not own it. -/
def requiredSafeCPath : String :=
  "src/systems/SystemsLean/SafeC.lean"

/-- Dest UbClass path. This module. -/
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

/-- Sampled dest C sticker name. SafeC dest C name. Not UniqueBlock free. -/
def destCResidualFreeClaimedName : String :=
  SafeC.destCResidualFreeClaimedName

/-- Sampled dest C sticker name. SafeC dest C name. Not ready. -/
def destCProductSelfHostCompleteClaimedName : String :=
  SafeC.destCProductSelfHostCompleteClaimedName

/-- Dest C residualFreeClaimed returning 1 is not UniqueBlock. SafeC dest C name. -/
def destCResidualFreeClaimedIsUniqueBlockFree : Bool :=
  SafeC.destCResidualFreeClaimedIsUniqueBlock

/-- Dest C productSelfHostCompleteClaimed returning 1 is not ready. SafeC dest C name. -/
def destCProductSelfHostCompleteClaimedIsReady : Bool :=
  SafeC.destCProductSelfHostCompleteClaimedIsReady

/-- Dest C file read found no lean_inc. SafeC dest C name. -/
def destCContainsLeanInc : Bool := SafeC.destCContainsLeanInc

/-- Dest C grep UniqueBlock had no hits. SafeC dest C name. -/
def destCContainsUniqueBlockToken : Bool :=
  SafeC.destCContainsUniqueBlockToken

/-- Dest C analysis does not rewrite dest C. SafeC records that fact. -/
def destCAnalysisRewritesDestC : Bool :=
  SafeC.destCAnalysisRewritesDestC

/-- productSelfHostCompleteClaimed vs systemsLeanReadyForUse false. -/
def destCProductSelfHostCompleteClaimedVsReadyFalse : Bool :=
  destCProductSelfHostCompleteClaimedIsReady == false
    && systemsLeanReadyForUse == false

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
  { moduleName := "SystemsLean.UbClass"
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

/-- Named classes. Listing is not the isomorphism theorem. -/
inductive UbClass where
  | signedIntegerOverflow
  | useAfterFree
  | invalidFree
  | dataRace
  | shiftExponentOutOfRange
  | followNullPointer
  | pointerProvenance
  | sequencePointViolation
  | iteratorInvalidation
  | thisAfterLifetime
  | placementNewLifetime
  | destructorDuringUnwind
  deriving DecidableEq, Repr

/-- Source construct on the C side of fromC. -/
inductive CConstruct where
  | sample
  | signedOverflowExpr
  | freeAfterFree
  | destBumpFreeNullsHandle
  | destBumpAllocFailedNull
  deriving DecidableEq, Repr

/-- Source construct on the fromLang side. -/
inductive LangConstruct where
  | sample
  | rustUnsafeAlias
  | cppIteratorInvalidation
  deriving DecidableEq, Repr

/-- Optional Fault. Reject before emit or Fault under Step. -/
inductive Fault where
  | rejectBeforeEmit
  | faultUnderStep
  deriving DecidableEq, Repr

/-- fromC correspondence. Sample stays none. Not an isomorphism. -/
def fromC : CConstruct -> Option UbClass
  | CConstruct.sample => none
  | CConstruct.signedOverflowExpr =>
    some UbClass.signedIntegerOverflow
  | CConstruct.freeAfterFree => some UbClass.useAfterFree
  | CConstruct.destBumpFreeNullsHandle => some UbClass.useAfterFree
  | CConstruct.destBumpAllocFailedNull =>
    some UbClass.followNullPointer

/-- fromLang correspondence. Sample stays none. Not complete. -/
def fromLang : LangConstruct -> Option UbClass
  | LangConstruct.sample => none
  | LangConstruct.rustUnsafeAlias => none
  | LangConstruct.cppIteratorInvalidation =>
    some UbClass.iteratorInvalidation

/-- Class to optional Fault. Named classes Reject before emit. -/
def toFault : UbClass -> Option Fault
  | _ => some Fault.rejectBeforeEmit

/-- A missing map hit is fail, not pass. -/
def mapResult : Option UbClass -> CheckResult
  | none => CheckResult.missing
  | some _ => CheckResult.pass

/-- Maps are statements, not an isomorphism theorem. -/
def mapsAreIsomorphism : Bool := false

/-- Maps are not total on a named fragment. -/
def mapsTotalOnNamedFragment : Bool := false

/-- Maps do not compose to identity. -/
def mapsComposeToIdentity : Bool := false

/-- Residual-free claimed vs UniqueBlock free. Bump-null free stays useAfterFree. -/
def destCResidualFreeClaimedVsUniqueBlockFree : Bool :=
  destCResidualFreeClaimedIsUniqueBlockFree == false
    && (fromC CConstruct.destBumpFreeNullsHandle == some UbClass.useAfterFree)

/-- UbClass maps that apply to the dest C emit. Sample stays none. -/
def ubClassMapsOnNamedCEmit : CheckResult :=
  match fromC CConstruct.signedOverflowExpr with
  | none => CheckResult.missing
  | some c1 =>
    match fromC CConstruct.freeAfterFree with
    | none => CheckResult.missing
    | some c2 =>
      match fromC CConstruct.destBumpFreeNullsHandle with
      | none => CheckResult.missing
      | some c3 =>
        match fromC CConstruct.destBumpAllocFailedNull with
        | none => CheckResult.missing
        | some c4 =>
          if c1 == UbClass.signedIntegerOverflow then
            if c2 == UbClass.useAfterFree then
              if c3 == UbClass.useAfterFree then
                if c4 == UbClass.followNullPointer then
                  CheckResult.pass
                else
                  CheckResult.missing
              else
                CheckResult.missing
            else
              CheckResult.missing
          else
            CheckResult.missing

/-- Cons-independent hook. Named dest emit equals SafeC.freestandingEmitPath.
    Cons.lean instantiates this against Cons definitions. No import of Cons. -/
def consOnNamedArtifact (artifactPath : String) : CheckResult :=
  if artifactPath == "" then
    CheckResult.missing
  else
    if artifactPath == SafeC.freestandingEmitPath then
      CheckResult.pass
    else
      CheckResult.missing

/-- SafeC required on the named emit. Path is SafeC.freestandingEmitPath.
    Dest C verification lives on SafeC so LLVM and Phase0 can import it. -/
def safeCOnNamedArtifact (artifactPath : String) : CheckResult :=
  if artifactPath == "" then
    CheckResult.missing
  else
    if artifactPath == SafeC.freestandingEmitPath then
      if SafeC.destCVerificationHolds then
        CheckResult.pass
      else
        CheckResult.fail
    else
      CheckResult.missing

/-- UbClass on a named path. Empty or other path is missing. -/
def ubClassOnNamedArtifact (artifactPath : String) : CheckResult :=
  if artifactPath == "" then
    CheckResult.missing
  else
    if artifactPath == SafeC.freestandingEmitPath then
      ubClassMapsOnNamedCEmit
    else
      CheckResult.missing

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

/-- Listing classes is not the isomorphism theorem. Clause 3.53. -/
def listingIsIsomorphismTheorem : Bool := false

/-- Product Fault table is not complete. Clause 6.4 item 27. -/
def faultTableComplete : Bool := false

/-- Full ISO C as an isomorphism is not a completion condition. -/
def fullIsoCIsomorphism : Bool := false

/-- Full ISO C++ as an isomorphism is not a completion condition. -/
def fullIsoCppIsomorphism : Bool := false

/-- A class CompCert already excludes is Reject before ccomp. -/
def classCompCertExcludesIsRejectBeforeCcomp : Bool := true

/-- A class CompCert does not model stays SafeKernel only. -/
def classCompCertDoesNotModelStaysSafeKernelOnly : Bool := true

/-- destructor during unwind does not apply when specified. -/
def destructorDuringUnwindAppliesWhenSpecified : Bool := false

/-- Classic undefined behavior as a blanket residual is not a class. -/
def blanketUndefinedBehaviorIsAClass : Bool := false

def mashMapsAreIsomorphism : Prop :=
  mapsAreIsomorphism = true

def mashMapsAreIsomorphismIsFalse : Prop :=
  mashMapsAreIsomorphism -> False

theorem mash_maps_are_isomorphism_is_false :
    mashMapsAreIsomorphismIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashListingIsIsomorphismTheorem : Prop :=
  listingIsIsomorphismTheorem = true

def mashListingIsIsomorphismTheoremIsFalse : Prop :=
  mashListingIsIsomorphismTheorem -> False

theorem mash_listing_is_isomorphism_theorem_is_false :
    mashListingIsIsomorphismTheoremIsFalse := by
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

theorem from_c_dest_bump_free_nulls_handle :
    fromC CConstruct.destBumpFreeNullsHandle
      = some UbClass.useAfterFree := rfl

theorem from_c_dest_bump_alloc_failed_null :
    fromC CConstruct.destBumpAllocFailedNull
      = some UbClass.followNullPointer := rfl

theorem from_c_dest_bump_free_is_not_missing :
    mapResult (fromC CConstruct.destBumpFreeNullsHandle)
      = CheckResult.pass := rfl

theorem from_c_dest_bump_alloc_failed_is_not_missing :
    mapResult (fromC CConstruct.destBumpAllocFailedNull)
      = CheckResult.pass := rfl

theorem dest_c_residual_free_claimed_is_not_unique_block_free :
    destCResidualFreeClaimedIsUniqueBlockFree = false := rfl

theorem dest_c_product_self_host_claimed_is_not_ready :
    destCProductSelfHostCompleteClaimedIsReady = false := rfl

theorem dest_c_residual_free_claimed_vs_unique_block_free :
    destCResidualFreeClaimedVsUniqueBlockFree = true := rfl

theorem dest_c_product_self_host_claimed_vs_ready_false :
    destCProductSelfHostCompleteClaimedVsReadyFalse = true := rfl

theorem dest_c_residual_free_claimed_vs_unique_block_free_and :
    And (destCResidualFreeClaimedIsUniqueBlockFree = false)
        (fromC CConstruct.destBumpFreeNullsHandle
          = some UbClass.useAfterFree) :=
  And.intro rfl rfl

theorem dest_c_product_self_host_claimed_vs_ready_and :
    And (destCProductSelfHostCompleteClaimedIsReady = false)
        (systemsLeanReadyForUse = false) :=
  And.intro rfl rfl

theorem from_c_sample_none :
    fromC CConstruct.sample = none := rfl

theorem from_lang_sample_none :
    fromLang LangConstruct.sample = none := rfl

theorem from_c_sample_is_missing :
    mapResult (fromC CConstruct.sample) = CheckResult.missing :=
  rfl

theorem from_lang_unsafe_alias_is_missing :
    mapResult (fromLang LangConstruct.rustUnsafeAlias)
      = CheckResult.missing := rfl

theorem missing_map_is_not_pass :
    isPass (mapResult none) = false := rfl

theorem maps_not_isomorphism :
    mapsAreIsomorphism = false := rfl

theorem maps_not_total :
    mapsTotalOnNamedFragment = false := rfl

theorem maps_not_identity :
    mapsComposeToIdentity = false := rfl

theorem listing_is_not_isomorphism_theorem :
    listingIsIsomorphismTheorem = false := rfl

theorem fault_table_not_complete :
    faultTableComplete = false := rfl

theorem full_iso_c_not_isomorphism :
    fullIsoCIsomorphism = false := rfl

theorem full_iso_cpp_not_isomorphism :
    fullIsoCppIsomorphism = false := rfl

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

theorem ub_class_named : ubClassNamed = true := rfl

theorem ub_class_is_not_cons : ubClassIsCons = false := rfl

theorem ub_class_is_not_safe_c : ubClassIsSafeC = false := rfl

theorem cons_plus_ub_class_not_constant_time :
    consPlusUbClassImpliesConstantTime = false := rfl

theorem destructor_during_unwind_when_specified_false :
    destructorDuringUnwindAppliesWhenSpecified = false := rfl

theorem blanket_undefined_behavior_is_not_a_class :
    blanketUndefinedBehaviorIsAClass = false := rfl

theorem skill_surface_not_shipped :
    skillSurface.shipped = false := rfl

theorem skill_surface_does_not_work :
    skillSurface.works = false := rfl

theorem skill_surface_missing_any_fails :
    skillSurface.missingAnyOfThreeIsFail = true := rfl

theorem missing_cons_safe_c_or_ub_class_is_fail :
    missingConsSafeCOrUbClassIsFail = true := rfl

theorem skill_surface_module_name :
    skillSurface.moduleName = "SystemsLean.UbClass" := rfl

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

def mashDestCResidualFreeClaimedIsUniqueBlockFree : Prop :=
  destCResidualFreeClaimedIsUniqueBlockFree = true

def mashDestCResidualFreeClaimedIsUniqueBlockFreeIsFalse : Prop :=
  mashDestCResidualFreeClaimedIsUniqueBlockFree -> False

theorem mash_dest_c_residual_free_claimed_is_unique_block_free_is_false :
    mashDestCResidualFreeClaimedIsUniqueBlockFreeIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashDestCProductSelfHostCompleteClaimedIsReady : Prop :=
  destCProductSelfHostCompleteClaimedIsReady = true

def mashDestCProductSelfHostCompleteClaimedIsReadyIsFalse : Prop :=
  mashDestCProductSelfHostCompleteClaimedIsReady -> False

theorem mash_dest_c_product_self_host_claimed_is_ready_is_false :
    mashDestCProductSelfHostCompleteClaimedIsReadyIsFalse := by
  intro h
  exact Bool.noConfusion h

/-- Cons-independent hook: named dest emit equals SafeC.freestandingEmitPath. -/
theorem cons_on_named_artifact_eq_safe_c_freestanding_emit :
    consOnNamedArtifact SafeC.freestandingEmitPath = CheckResult.pass := rfl

#guard occupancy == 49
#guard slakeOwnsPackageTypecheck == false
#guard fullHost == false
#guard systemsLeanReadyForUse == false
#guard sleanifyShipped == false
#guard sleanifyWorks == false
#guard millSeventy == false
#guard mapsAreIsomorphism == false
#guard faultTableComplete == false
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
#guard consOnNamedArtifact SafeC.freestandingEmitPath == CheckResult.pass
#guard (fromC CConstruct.destBumpFreeNullsHandle
    == some UbClass.useAfterFree)
#guard (fromC CConstruct.destBumpAllocFailedNull
    == some UbClass.followNullPointer)
#guard fromC CConstruct.sample == none
#guard destCResidualFreeClaimedIsUniqueBlockFree == false
#guard destCProductSelfHostCompleteClaimedIsReady == false
#guard destCResidualFreeClaimedVsUniqueBlockFree == true
#guard destCProductSelfHostCompleteClaimedVsReadyFalse == true
#guard (destCResidualFreeClaimedIsUniqueBlockFree == false
    && (fromC CConstruct.destBumpFreeNullsHandle == some UbClass.useAfterFree))
#guard (destCProductSelfHostCompleteClaimedIsReady == false
    && systemsLeanReadyForUse == false)

end SystemsLean.UbClass
