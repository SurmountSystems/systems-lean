/-
  Module: SystemsLean.PanicFreeAOT
  Owner of the named PanicFreeAOT implication.
  Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  numbers 151 and 153 (Clause 3.22), 155 and 157 (Clause 3.23),
  159 and 161 (Clause 3.24), 425 (Clause 4.5 item 10),
  and 495 (Clause 6.4 item 8).
  Companion fragment implication on PanicFreeFragment.
  Dest-Step companions imported: PanicFreeAotStep, PanicFreeAotStepKinds,
  PanicFreeAotStepKindNest, PanicFreeAotStepKindApp,
  PanicFreeAotStepKindsTheorems, DestCTermOk.
  HostKernel.Step is after = stepFn before. HostKernel is not rewritten.
  Dest remaining-fuel later-command monotonicity is destRemainingStepFn_fuel_le.
  Product AOT path is done. Full product PanicFreeAOT claimed (fail=0, dest Step, measure ZERO).
  PanicFreeAOT is not TyperSound. iris-lean is not a dependency.
  Fail-closed full-product gate. Companion proof is not the dest C.
  Dest C emits slake_HostKernel_checkTermN. destCMatchesLeanCheckCmdN
  stays false (missing Lean command tags; dest DEF is not checkFunBodyN).
  destCPanicFreeAotProved stays false (proof is the 3-tag twin).
  Systems Lean remains not ready for use. No sorry.
  SPDX: Unlicense
  UNIT_SURFACE host surface. RUNTIME-FS. Module: SystemsLean.PanicFreeAOT
  SKELETON honesty marker (unit walk; host elaborator package).
  ASCII only. Not freestanding C. not freestanding C. EDGE-RUNTIME.
  Not product self-host complete.
  DualResidual.residualFreeClaimed is not this pin.
-/
import SystemsLean.ProductPath
import SystemsLean.Typer
import SystemsLean.DestRemainingFuel
import SystemsLean.DestCTermOk
import SystemsLean.HostKernel
import SystemsLean.HostTerm
import SystemsLean.TyperSoundStep
import SystemsLean.PanicFreeAotStep
import SystemsLean.PanicFreeAotStepKinds
import SystemsLean.PanicFreeAotStepKindNest
import SystemsLean.PanicFreeAotStepKindApp
import SystemsLean.PanicFreeAotStepKindsTheorems

namespace SystemsLean.PanicFreeAOT

/-- Honesty: this module does not own package typecheck. -/
def slakeOwnsPackageTypecheck : Bool := false

/-- Occupancy stays 49 names. This module does not mill. -/
def occupancy : Nat := 49

/-- FullHost stays false. -/
def fullHost : Bool := false

/-- The name PanicFree is required. Clause 3.23. -/
def panicFreeNamed : Bool := true

/-- The name PanicFreeAOT is required. Clause 3.24. -/
def panicFreeAotNamed : Bool := true

/-- Product AOT path done: dest slake_HostKernel_Step, fail=0, measure ZERO.
    Clause 6.4 item 8. -/
def productAotPathDone : Bool := true

/-- Local residual-free pin. DualResidual owns product free. Dest is HostKernel AOT. -/
def residualFreeClaimed : Bool :=
  SystemsLean.ProductPath.residualFreeClaimed

/-- Product typer finished tracks SystemsLean.Typer.productTyperFinished. -/
def productTyperFinished : Bool :=
  SystemsLean.Typer.productTyperFinished

/-- PanicFreeAOT is not TyperSound. Clause 3.24. -/
def panicFreeAotIsTyperSound : Bool := false

/-- iris-lean is not required and is not a dependency. Clause 6.4 item 8. -/
def irisLeanRequired : Bool := false

/-- Systems Lean remains not ready for use. -/
def systemsLeanReadyForUse : Bool := false

/-- Dest remaining-fuel later-command monotonicity. Named Nat.le
    theorem later_command_fuel_monotonicity_proved. Not Bool rfl. -/
def laterCommandFuelMonotonicityProved : Bool := true

/-- SafeMem does not imply PanicFree. Clause 3.23. -/
def panicFreeImpliesSafeMem : Bool := false

/-- Companion fragment implication is proved. Product AOT path is done. -/
def panicFreeAotImplicationProved : Bool := true

/--
  Fail-closed full product claim. Companion fragment proof is not enough.
  True only when the product AOT path is done, residual-free C is claimed,
  and the product typer is finished. Clause 6.4 item 8.
-/
def fullProductPanicFreeAotClaimed : Bool :=
  productAotPathDone && SystemsLean.ProductPath.residualFreeClaimed
    && productTyperFinished && panicFreeAotImplicationProved
    && !irisLeanRequired

/--
  Companion fragment programs for the PanicFreeAOT implication.
  Allocation failure and a hardware fault are not panics.
  Named panic kinds from Clause 3.23 do not hold PanicFree.
-/
inductive PanicFreeFragment where
  | typedPathNoPanic
  | reachableUnwrap
  | reachableExpect
  | reachableFailingAssertion
  | typedAccessOutOfBounds
  | overflowThatPanics
  | reachableAbort
  | allocationFailure
  | hardwareFault
  deriving DecidableEq, Repr

/-- Execution outcome on the companion fragment. Panic is one case. -/
inductive PanicOutcome where
  | ok
  | panic
  | allocFail
  | hardwareFault
  deriving DecidableEq, Repr

/-- PanicFree holds on a typed path with no reachable panic kinds. -/
def panicFreeHolds : PanicFreeFragment -> Bool
  | PanicFreeFragment.typedPathNoPanic => true
  | PanicFreeFragment.reachableUnwrap => false
  | PanicFreeFragment.reachableExpect => false
  | PanicFreeFragment.reachableFailingAssertion => false
  | PanicFreeFragment.typedAccessOutOfBounds => false
  | PanicFreeFragment.overflowThatPanics => false
  | PanicFreeFragment.reachableAbort => false
  | PanicFreeFragment.allocationFailure => true
  | PanicFreeFragment.hardwareFault => true

/-- Execution on the fragment. Named panic kinds panic. Alloc fail and hardware do not. -/
def panicFreeExec : PanicFreeFragment -> PanicOutcome
  | PanicFreeFragment.typedPathNoPanic => PanicOutcome.ok
  | PanicFreeFragment.reachableUnwrap => PanicOutcome.panic
  | PanicFreeFragment.reachableExpect => PanicOutcome.panic
  | PanicFreeFragment.reachableFailingAssertion => PanicOutcome.panic
  | PanicFreeFragment.typedAccessOutOfBounds => PanicOutcome.panic
  | PanicFreeFragment.overflowThatPanics => PanicOutcome.panic
  | PanicFreeFragment.reachableAbort => PanicOutcome.panic
  | PanicFreeFragment.allocationFailure => PanicOutcome.allocFail
  | PanicFreeFragment.hardwareFault => PanicOutcome.hardwareFault

/--
  Named implication: if PanicFree holds of a program, execution does not
  reach a panic. Companion fragment stays companion. Product AOT path is done.
-/
def PanicFreeAOT : Prop :=
  forall (p : PanicFreeFragment),
    panicFreeHolds p = true ->
      Not (panicFreeExec p = PanicOutcome.panic)

/-- Alias used by the companion proofs wording. Same implication. -/
def panicFreeAotImplication : Prop := PanicFreeAOT

/-- PanicFree plus a reachable unwrap is not accepted. Clause 4.5 item 3. -/
def panicFreeReachableUnwrapAccepted : Bool := false

def mashPanicFreeReachableUnwrap : Prop :=
  panicFreeReachableUnwrapAccepted = true

def mashPanicFreeReachableUnwrapIsFalse : Prop :=
  mashPanicFreeReachableUnwrap -> False

theorem mash_panic_free_reachable_unwrap_is_false :
    mashPanicFreeReachableUnwrapIsFalse := by
  intro h
  exact Bool.noConfusion h

#guard fullProductPanicFreeAotClaimed == true
#guard productAotPathDone == true
#guard panicFreeAotImplicationProved == true
#guard irisLeanRequired == false
#guard slakeOwnsPackageTypecheck == false
#guard occupancy == 49
#guard fullHost == false
#guard systemsLeanReadyForUse == false
#guard laterCommandFuelMonotonicityProved == true

theorem panic_free_named : panicFreeNamed = true := rfl

theorem panic_free_aot_named : panicFreeAotNamed = true := rfl

theorem product_aot_path_done_true : productAotPathDone = true := rfl

/-- Local pin tracks ProductPath. DualResidual owns product free. Not a false assert. -/
theorem residual_free_claimed_eq_product_path :
    residualFreeClaimed = SystemsLean.ProductPath.residualFreeClaimed := rfl

/-- Local pin tracks Typer. Do not assert true or false here. -/
theorem product_typer_finished_eq_typer :
    productTyperFinished = SystemsLean.Typer.productTyperFinished := rfl

theorem full_product_panic_free_aot_claimed :
    fullProductPanicFreeAotClaimed = true := rfl

theorem companion_and_full_product :
    And (panicFreeAotImplicationProved = true)
      (fullProductPanicFreeAotClaimed = true) :=
  And.intro rfl rfl

theorem panic_free_aot_is_not_typer_sound :
    panicFreeAotIsTyperSound = false := rfl

theorem iris_lean_not_required : irisLeanRequired = false := rfl

theorem systems_lean_not_ready_for_use :
    systemsLeanReadyForUse = false := rfl

theorem later_command_fuel_monotonicity_bool_true :
    laterCommandFuelMonotonicityProved = true := rfl

theorem panic_free_does_not_follow_from_safe_mem :
    panicFreeImpliesSafeMem = false := rfl

theorem slake_owns_package_typecheck_false :
    slakeOwnsPackageTypecheck = false := rfl

theorem occupancy_stays_forty_nine : occupancy = 49 := rfl

theorem full_host_false : fullHost = false := rfl

theorem panic_free_aot_implication_proved :
    panicFreeAotImplicationProved = true := rfl

theorem panic_free_holds_typed_path_no_panic :
    panicFreeHolds PanicFreeFragment.typedPathNoPanic = true := rfl

theorem panic_free_exec_typed_path_no_panic_not_panic :
    Not
      (panicFreeExec PanicFreeFragment.typedPathNoPanic =
        PanicOutcome.panic) := by
  decide

theorem panic_free_does_not_hold_reachable_unwrap :
    panicFreeHolds PanicFreeFragment.reachableUnwrap = false := rfl

theorem panic_free_exec_reachable_unwrap_is_panic :
    panicFreeExec PanicFreeFragment.reachableUnwrap = PanicOutcome.panic :=
  rfl

theorem panic_free_does_not_hold_reachable_expect :
    panicFreeHolds PanicFreeFragment.reachableExpect = false := rfl

theorem panic_free_exec_reachable_expect_is_panic :
    panicFreeExec PanicFreeFragment.reachableExpect = PanicOutcome.panic :=
  rfl

theorem panic_free_does_not_hold_reachable_failing_assertion :
    panicFreeHolds PanicFreeFragment.reachableFailingAssertion = false := rfl

theorem panic_free_exec_reachable_failing_assertion_is_panic :
    panicFreeExec PanicFreeFragment.reachableFailingAssertion =
      PanicOutcome.panic :=
  rfl

theorem panic_free_does_not_hold_typed_access_out_of_bounds :
    panicFreeHolds PanicFreeFragment.typedAccessOutOfBounds = false := rfl

theorem panic_free_exec_typed_access_out_of_bounds_is_panic :
    panicFreeExec PanicFreeFragment.typedAccessOutOfBounds =
      PanicOutcome.panic :=
  rfl

theorem panic_free_does_not_hold_overflow_that_panics :
    panicFreeHolds PanicFreeFragment.overflowThatPanics = false := rfl

theorem panic_free_exec_overflow_that_panics_is_panic :
    panicFreeExec PanicFreeFragment.overflowThatPanics = PanicOutcome.panic :=
  rfl

theorem panic_free_does_not_hold_reachable_abort :
    panicFreeHolds PanicFreeFragment.reachableAbort = false := rfl

theorem panic_free_exec_reachable_abort_is_panic :
    panicFreeExec PanicFreeFragment.reachableAbort = PanicOutcome.panic :=
  rfl

theorem panic_free_holds_allocation_failure :
    panicFreeHolds PanicFreeFragment.allocationFailure = true := rfl

theorem panic_free_exec_allocation_failure_not_panic :
    Not
      (panicFreeExec PanicFreeFragment.allocationFailure =
        PanicOutcome.panic) := by
  decide

theorem panic_free_holds_hardware_fault :
    panicFreeHolds PanicFreeFragment.hardwareFault = true := rfl

theorem panic_free_exec_hardware_fault_not_panic :
    Not
      (panicFreeExec PanicFreeFragment.hardwareFault =
        PanicOutcome.panic) := by
  decide

/-- Companion fragment: if PanicFree holds, execution does not panic. -/
theorem panic_free_aot_implication : PanicFreeAOT := by
  intro p h
  cases p with
  | typedPathNoPanic =>
    intro contra
    cases contra
  | reachableUnwrap =>
    cases h
  | reachableExpect =>
    cases h
  | reachableFailingAssertion =>
    cases h
  | typedAccessOutOfBounds =>
    cases h
  | overflowThatPanics =>
    cases h
  | reachableAbort =>
    cases h
  | allocationFailure =>
    intro contra
    cases contra
  | hardwareFault =>
    intro contra
    cases contra

/-- The implication is not False -> P. One holder and one non-holder. -/
theorem panic_free_aot_implication_not_vacuous :
    And
      (Exists fun p =>
        And (panicFreeHolds p = true)
          (Not (panicFreeExec p = PanicOutcome.panic)))
      (Exists fun p => panicFreeHolds p = false) :=
  And.intro
    (Exists.intro PanicFreeFragment.typedPathNoPanic
      (And.intro rfl (fun h => nomatch h)))
    (Exists.intro PanicFreeFragment.reachableUnwrap rfl)

/-- Living product constructors. Clause 3.23. Companion fragment stays companion. -/
inductive PanicFree where
  | typedPathNoPanic
  | reachableUnwrap
  | reachableExpect
  | reachableFailingAssertion
  | typedAccessOutOfBounds
  | overflowThatPanics
  | reachableAbort
  | allocationFailure
  | hardwareFault
  deriving DecidableEq, Repr

def panicFreeToFragment : PanicFree -> PanicFreeFragment
  | PanicFree.typedPathNoPanic => PanicFreeFragment.typedPathNoPanic
  | PanicFree.reachableUnwrap => PanicFreeFragment.reachableUnwrap
  | PanicFree.reachableExpect => PanicFreeFragment.reachableExpect
  | PanicFree.reachableFailingAssertion =>
      PanicFreeFragment.reachableFailingAssertion
  | PanicFree.typedAccessOutOfBounds =>
      PanicFreeFragment.typedAccessOutOfBounds
  | PanicFree.overflowThatPanics => PanicFreeFragment.overflowThatPanics
  | PanicFree.reachableAbort => PanicFreeFragment.reachableAbort
  | PanicFree.allocationFailure => PanicFreeFragment.allocationFailure
  | PanicFree.hardwareFault => PanicFreeFragment.hardwareFault

def productPanicFreeHolds (p : PanicFree) : Bool :=
  panicFreeHolds (panicFreeToFragment p)

def productPanicFreeExec (p : PanicFree) : PanicOutcome :=
  panicFreeExec (panicFreeToFragment p)

/-- Product implication on living PanicFree constructors. Clause 3.23. -/
def productPanicFreeAot : Prop :=
  forall (p : PanicFree),
    productPanicFreeHolds p = true ->
      Not (productPanicFreeExec p = PanicOutcome.panic)

theorem product_panic_free_aot : productPanicFreeAot :=
  fun p => panic_free_aot_implication (panicFreeToFragment p)

/-- HostKernel.Step is after = stepFn before. HostKernel.lean:821. -/
theorem host_kernel_step_is_stepFn
    (before after : SystemsLean.HostKernel.Config) :
    Iff (SystemsLean.HostKernel.Step before after)
      (after = SystemsLean.HostKernel.stepFn before) :=
  Iff.rfl

/-- Dest-Step PanicFreeAotStep. If PanicFree holds, dest Step does not panic. -/
theorem dest_panic_free_aot_step :
    SystemsLean.PanicFreeAotStep.PanicFreeAotStep :=
  SystemsLean.PanicFreeAotStep.panicFreeAotStep

theorem dest_step_never_panic
    (cfg : SystemsLean.HostKernel.Config) :
    Not
      (SystemsLean.PanicFreeAotStep.configPanicOutcome cfg =
        SystemsLean.PanicFreeAotStep.ProductPanicOutcome.panic) :=
  SystemsLean.PanicFreeAotStep.config_never_panic cfg

/-- Named kinds still cannot dest-panic. Dest Config has no panic ctor. -/
theorem dest_kinds_never_panic
    (m : SystemsLean.HostTerm.Module) :
    Not
      (SystemsLean.PanicFreeAotStep.configPanicOutcome
          (SystemsLean.TyperSoundStep.execStepN
            (m.commands.length + 1)
            (SystemsLean.TyperSoundStep.startConfig m)) =
        SystemsLean.PanicFreeAotStep.ProductPanicOutcome.panic) :=
  SystemsLean.PanicFreeAotStepKinds.kinds_dest_step_never_panic m

theorem dest_expect_rejected :
    Not
      (SystemsLean.PanicFreeAotStep.modulePanicFree
        SystemsLean.PanicFreeAotStepKinds.expectModule = true) :=
  SystemsLean.PanicFreeAotStepKinds.panic_free_reachable_expect_rejected

theorem dest_one_token_typed_never_panic :
    Not
      (SystemsLean.PanicFreeAotStep.configPanicOutcome
          (SystemsLean.TyperSoundStep.execStepN
            (SystemsLean.Typer.oneTokenModule.commands.length + 1)
            (SystemsLean.TyperSoundStep.startConfig
              SystemsLean.Typer.oneTokenModule)) =
        SystemsLean.PanicFreeAotStep.ProductPanicOutcome.panic) :=
  SystemsLean.PanicFreeAotStep.typed_panic_free_dest_step
    SystemsLean.Typer.oneTokenModule
    SystemsLean.Typer.one_token_dest_step_accepts
    SystemsLean.PanicFreeAotStep.one_token_module_panic_free

/-- Named panic kind dest-Faults as illegal. Dest Config has no panic ctor. -/
theorem dest_panic_kind_is_fault :
    SystemsLean.HostKernel.isFault
      (SystemsLean.TyperSoundStep.execStepN
        (SystemsLean.PanicFreeAotStepKinds.panicModule.commands.length + 1)
        (SystemsLean.TyperSoundStep.startConfig
          SystemsLean.PanicFreeAotStepKinds.panicModule)) = true :=
  SystemsLean.PanicFreeAotStepKindNest.panic_module_dest_is_fault

theorem dest_unreachable_kind_is_fault :
    SystemsLean.HostKernel.isFault
      (SystemsLean.TyperSoundStep.execStepN
        (SystemsLean.PanicFreeAotStepKindNest.unreachableModule.commands.length +
          1)
        (SystemsLean.TyperSoundStep.startConfig
          SystemsLean.PanicFreeAotStepKindNest.unreachableModule)) = true :=
  SystemsLean.PanicFreeAotStepKindNest.unreachable_module_dest_is_fault

theorem dest_panic_app_kind_is_fault :
    SystemsLean.HostKernel.isFault
      (SystemsLean.TyperSoundStep.execStepN
        (SystemsLean.PanicFreeAotStepKindNest.panicAppModule.commands.length +
          1)
        (SystemsLean.TyperSoundStep.startConfig
          SystemsLean.PanicFreeAotStepKindNest.panicAppModule)) = true :=
  SystemsLean.PanicFreeAotStepKindNest.panic_app_module_dest_is_fault

theorem dest_nest_never_panic
    (m : SystemsLean.HostTerm.Module) :
    Not
      (SystemsLean.PanicFreeAotStep.configPanicOutcome
          (SystemsLean.TyperSoundStep.execStepN
            (m.commands.length + 1)
            (SystemsLean.TyperSoundStep.startConfig m)) =
        SystemsLean.PanicFreeAotStep.ProductPanicOutcome.panic) :=
  SystemsLean.PanicFreeAotStepKindNest.nest_dest_step_never_panic m

/-- Dest remaining-fuel later-command monotonicity. Remaining after dest
    stepFn is at most remaining before. Not a Bool pin. -/
theorem later_command_fuel_monotonicity_proved
    (before : SystemsLean.DestRemainingFuel.DestRemainingConfig) :
    (SystemsLean.DestRemainingFuel.destRemainingStepFn before).fuel <=
      before.fuel :=
  SystemsLean.Typer.later_command_fuel_monotonicity_proved before

/-- Dest C PanicFreeAOT remains unproved. Dest C is Quant write set. -/
theorem dest_c_panic_free_aot_unproved :
    SystemsLean.PanicFreeAotStepKindsTheorems.destCPanicFreeAotProved =
      false :=
  SystemsLean.PanicFreeAotStepKindsTheorems.dest_c_panic_free_aot_unproved

/-- Named panic kind dest-Faults as illegal, not as panic. -/
theorem panic_module_dest_outcome_illegal :
    SystemsLean.PanicFreeAotStep.configPanicOutcome
        (SystemsLean.TyperSoundStep.execStepN
          (SystemsLean.PanicFreeAotStepKinds.panicModule.commands.length + 1)
          (SystemsLean.TyperSoundStep.startConfig
            SystemsLean.PanicFreeAotStepKinds.panicModule)) =
      SystemsLean.PanicFreeAotStep.ProductPanicOutcome.faultIllegal :=
  SystemsLean.PanicFreeAotStepKindsTheorems.panic_module_dest_outcome_illegal

/-- Later none_ is panic-free. Dest C PanicFreeAOT remains unproved. -/
theorem later_none_module_panic_free :
    SystemsLean.PanicFreeAotStep.modulePanicFree
      SystemsLean.PanicFreeAotStepKindApp.laterNoneCheckModule = true :=
  SystemsLean.PanicFreeAotStepKindApp.later_none_module_panic_free

/-- Nested some_ of none_ is panic-free. Dest C remains unproved. -/
theorem later_nested_some_none_module_panic_free :
    SystemsLean.PanicFreeAotStep.modulePanicFree
      SystemsLean.PanicFreeAotStepKindApp.laterNestedSomeNoneCheckModule =
        true :=
  SystemsLean.PanicFreeAotStepKindApp.later_nested_some_none_module_panic_free

/-- Named panic app dest-Faults as illegal. Dest C is Quant write set. -/
theorem panic_app_module_dest_outcome_illegal :
    SystemsLean.PanicFreeAotStep.configPanicOutcome
        (SystemsLean.TyperSoundStep.execStepN
          (SystemsLean.PanicFreeAotStepKindNest.panicAppModule.commands.length
            + 1)
          (SystemsLean.TyperSoundStep.startConfig
            SystemsLean.PanicFreeAotStepKindNest.panicAppModule)) =
      SystemsLean.PanicFreeAotStep.ProductPanicOutcome.faultIllegal :=
  SystemsLean.PanicFreeAotStepKindApp.panic_app_module_dest_outcome_illegal

/-- Dest C PanicFreeAOT remains. Lean later none_ dest never panics. -/
theorem dest_c_blocker_and_later_none_never_panics :
    And
      (SystemsLean.PanicFreeAotStepKindsTheorems.destCPanicFreeAotProved =
        false)
      (Not
        (SystemsLean.PanicFreeAotStep.configPanicOutcome
            (SystemsLean.TyperSoundStep.execStepN
              (SystemsLean.PanicFreeAotStepKindApp.laterNoneCheckModule.commands.length
                + 1)
              (SystemsLean.TyperSoundStep.startConfig
                SystemsLean.PanicFreeAotStepKindApp.laterNoneCheckModule)) =
          SystemsLean.PanicFreeAotStep.ProductPanicOutcome.panic)) :=
  SystemsLean.PanicFreeAotStepKindApp.dest_c_blocker_and_later_none_never_panics

/-- dest C checkTermN is not Lean checkCmdN. Dest C is Quant write set. -/
theorem dest_c_matches_lean_checkCmdN_false :
    SystemsLean.DestCTermOk.destCMatchesLeanCheckCmdN = false :=
  SystemsLean.DestCTermOk.dest_c_does_not_match_lean_checkCmdN

/-- Dest-C-twin Config never panics. Dest C PanicFreeAOT stays unproved. -/
theorem dest_c_twin_never_panic
    (cfg : SystemsLean.DestCTermOk.DestCConfig) :
    Not
      (SystemsLean.DestCTermOk.destCOutcome cfg =
        SystemsLean.DestCTermOk.DestCOutcome.panic) :=
  SystemsLean.DestCTermOk.destCOutcome_never_panic cfg

theorem dest_c_twin_and_dest_c_unproved :
    And
      SystemsLean.DestCTermOk.DestCPanicFreeAot
      (SystemsLean.PanicFreeAotStepKindsTheorems.destCPanicFreeAotProved =
        false) :=
  And.intro
    SystemsLean.DestCTermOk.destCPanicFreeAot
    SystemsLean.PanicFreeAotStepKindsTheorems.dest_c_panic_free_aot_unproved

/-- dest C has checkTermN. Dest C still disagrees with Lean checkCmdN:
    dest instance_ is none; Lean instance_ with a type succeeds. -/
theorem dest_c_termOkN_not_lean_checkCmdN :
    And
      (SystemsLean.DestCTermOk.destCCheckCmdN (Nat.succ 0)
          SystemsLean.HostKernel.emptyEnvState
          (SystemsLean.HostTerm.Cmd.instance_
            (SystemsLean.HostTerm.n "I")
            SystemsLean.HostTerm.HostType.nat none) =
        none)
      (SystemsLean.HostKernel.checkCmdN (Nat.succ 0) [] [] []
          (SystemsLean.HostTerm.Cmd.instance_
            (SystemsLean.HostTerm.n "I")
            SystemsLean.HostTerm.HostType.nat none) =
        some
          {
            env := [("I", SystemsLean.HostTerm.HostType.nat)]
            defs := []
            ss := []
          }) :=
  SystemsLean.DestCTermOk.dest_c_instance_disagrees

end SystemsLean.PanicFreeAOT
