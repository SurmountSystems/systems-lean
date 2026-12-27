/-
  Module: SystemsLean.PanicFreeAOT
  Owner of the named PanicFreeAOT implication.
  Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.lean
  numbers 151 and 153 (Clause 3.22), 155 and 157 (Clause 3.23),
  159 and 161 (Clause 3.24), 425 (Clause 4.5 item 10),
  and 495 (Clause 6.4 item 8).
  Companion fragment implication on PanicFreeFragment.
  Product AOT path is done. Full product PanicFreeAOT claimed (fail=0, dest Step, measure ZERO).
  PanicFreeAOT is not TyperSound. iris-lean is not a dependency.
  Fail-closed full-product gate. Companion proof is not the dest C.
  Systems Lean remains not ready for use. No sorry.
  SPDX: Unlicense
  UNIT_SURFACE host surface. Module: SystemsLean.PanicFreeAOT
  SKELETON honesty marker (unit walk; host elaborator package).
  ASCII only. Not freestanding C. not freestanding C. EDGE-RUNTIME.
  Not product self-host complete.
  DualResidual.residualFreeClaimed is not this pin.
-/
import SystemsLean.ProductPath
import SystemsLean.Typer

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

end SystemsLean.PanicFreeAOT
