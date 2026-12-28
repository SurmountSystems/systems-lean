/-
  Dest Step PanicFree named-kind theorems. Dest C PanicFreeAOT remains
  unproved. Dest C is Quant write set.
  Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  Clause 3.21, Clause 3.23, Clause 3.24, Clause 4.5 item 3,
  Clause 6.4 item 8.
  This file does not restate the specification encoding.
  HostKernel.Step is imported. HostKernel is not rewritten.
  Dest Config has no panic constructor. Named kinds dest-Fault as
  illegal. That is not dest C PanicFreeAOT. Dest C
  slake_HostKernel_stepFn uses kernelFuel on every command. Dest C
  Config tag is go, done, or fault. iris-lean is not a dependency.
  No sorry.
  SPDX: Unlicense
  UNIT_SURFACE host surface. RUNTIME-FS. Module:
  SystemsLean.PanicFreeAotStepKindsTheorems
  not freestanding C. EDGE-RUNTIME. SKELETON honesty marker.
-/

import SystemsLean.HostKernel
import SystemsLean.TyperSoundStep
import SystemsLean.PanicFreeAotStep
import SystemsLean.PanicFreeAotStepKinds
import SystemsLean.PanicFreeAotStepKindNest
import SystemsLean.PanicFreeAotStepKindMatch
import SystemsLean.PanicFreeAotStepKindApp

namespace SystemsLean.PanicFreeAotStepKindsTheorems

open SystemsLean.HostTerm
open SystemsLean.HostKernel
open SystemsLean.TyperSoundStep
open SystemsLean.PanicFreeAotStep
open SystemsLean.PanicFreeAotStepKinds
open SystemsLean.PanicFreeAotStepKindNest
open SystemsLean.PanicFreeAotStepKindMatch

def occupancy : Nat := 49
def slakeOwnsPackageTypecheck : Bool := false
def irisLeanRequired : Bool := false
def systemsLeanReadyForUse : Bool := false
def panicFreeAotStepIsTyperSound : Bool := false
def laterCommandFuelMonotonicityProved : Bool := false

/-- Dest C PanicFreeAOT remains unproved. Dest C is Quant write set. -/
def destCPanicFreeAotProved : Bool := false

theorem dest_c_panic_free_aot_unproved :
    destCPanicFreeAotProved = false :=
  rfl

/-- Dest Config never panics. Dest C has the same constructors. -/
theorem dest_config_never_panic (cfg : Config) :
    Not (configPanicOutcome cfg = ProductPanicOutcome.panic) :=
  config_never_panic cfg

theorem dest_config_ok_or_illegal (cfg : Config) :
    Or (configPanicOutcome cfg = ProductPanicOutcome.ok)
      (configPanicOutcome cfg = ProductPanicOutcome.faultIllegal) :=
  dest_step_outcomes_are_ok_or_illegal cfg

/-- Named panic kind dest-Faults as illegal, not as panic. -/
theorem panic_module_dest_outcome_illegal :
    configPanicOutcome
        (execStepN (panicModule.commands.length + 1)
          (startConfig panicModule)) =
      ProductPanicOutcome.faultIllegal := by
  have hf := panic_module_dest_is_fault
  revert hf
  cases execStepN (panicModule.commands.length + 1)
      (startConfig panicModule) with
  | go _ _ =>
    intro hf
    exact Bool.noConfusion hf
  | done _ =>
    intro hf
    exact Bool.noConfusion hf
  | fault _ =>
    intro _
    rfl

theorem expect_module_dest_outcome_illegal :
    configPanicOutcome
        (execStepN (expectModule.commands.length + 1)
          (startConfig expectModule)) =
      ProductPanicOutcome.faultIllegal := by
  have hf := expect_module_dest_is_fault
  revert hf
  cases execStepN (expectModule.commands.length + 1)
      (startConfig expectModule) with
  | go _ _ =>
    intro hf
    exact Bool.noConfusion hf
  | done _ =>
    intro hf
    exact Bool.noConfusion hf
  | fault _ =>
    intro _
    rfl

theorem abort_module_dest_outcome_illegal :
    configPanicOutcome
        (execStepN (abortModule.commands.length + 1)
          (startConfig abortModule)) =
      ProductPanicOutcome.faultIllegal := by
  have hf := abort_module_dest_is_fault
  revert hf
  cases execStepN (abortModule.commands.length + 1)
      (startConfig abortModule) with
  | go _ _ =>
    intro hf
    exact Bool.noConfusion hf
  | done _ =>
    intro hf
    exact Bool.noConfusion hf
  | fault _ =>
    intro _
    rfl

theorem overflow_module_dest_outcome_illegal :
    configPanicOutcome
        (execStepN (overflowModule.commands.length + 1)
          (startConfig overflowModule)) =
      ProductPanicOutcome.faultIllegal := by
  have hf := overflow_module_dest_is_fault
  revert hf
  cases execStepN (overflowModule.commands.length + 1)
      (startConfig overflowModule) with
  | go _ _ =>
    intro hf
    exact Bool.noConfusion hf
  | done _ =>
    intro hf
    exact Bool.noConfusion hf
  | fault _ =>
    intro _
    rfl

theorem oob_module_dest_outcome_illegal :
    configPanicOutcome
        (execStepN (oobModule.commands.length + 1)
          (startConfig oobModule)) =
      ProductPanicOutcome.faultIllegal := by
  have hf := oob_module_dest_is_fault
  revert hf
  cases execStepN (oobModule.commands.length + 1)
      (startConfig oobModule) with
  | go _ _ =>
    intro hf
    exact Bool.noConfusion hf
  | done _ =>
    intro hf
    exact Bool.noConfusion hf
  | fault _ =>
    intro _
    rfl

theorem unwrap_module_dest_outcome_illegal :
    configPanicOutcome
        (execStepN (unwrapModule.commands.length + 1)
          (startConfig unwrapModule)) =
      ProductPanicOutcome.faultIllegal := by
  have hf := unwrap_module_dest_is_fault
  revert hf
  cases execStepN (unwrapModule.commands.length + 1)
      (startConfig unwrapModule) with
  | go _ _ =>
    intro hf
    exact Bool.noConfusion hf
  | done _ =>
    intro hf
    exact Bool.noConfusion hf
  | fault _ =>
    intro _
    rfl

/-- Later-command panic kind dest-Faults as illegal. Dest uses kernelFuel. -/
theorem later_panic_check_dest_outcome_illegal :
    configPanicOutcome
        (execStepN (laterPanicCheckModule.commands.length + 1)
          (startConfig laterPanicCheckModule)) =
      ProductPanicOutcome.faultIllegal := by
  have hf := later_panic_check_module_dest_is_fault
  revert hf
  cases execStepN (laterPanicCheckModule.commands.length + 1)
      (startConfig laterPanicCheckModule) with
  | go _ _ =>
    intro hf
    exact Bool.noConfusion hf
  | done _ =>
    intro hf
    exact Bool.noConfusion hf
  | fault _ =>
    intro _
    rfl

theorem panic_module_dest_is_fault_reexport :
    isFault
      (execStepN (panicModule.commands.length + 1)
        (startConfig panicModule)) = true :=
  panic_module_dest_is_fault

theorem expect_module_dest_is_fault_reexport :
    isFault
      (execStepN (expectModule.commands.length + 1)
        (startConfig expectModule)) = true :=
  expect_module_dest_is_fault

theorem later_panic_check_dest_is_fault_reexport :
    isFault
      (execStepN (laterPanicCheckModule.commands.length + 1)
        (startConfig laterPanicCheckModule)) = true :=
  later_panic_check_module_dest_is_fault

/-- Named kinds still cannot dest-panic. Dest Config has no panic ctor. -/
theorem kinds_dest_step_never_panic_reexport (m : Module) :
    Not
      (configPanicOutcome
          (execStepN (m.commands.length + 1) (startConfig m)) =
        ProductPanicOutcome.panic) :=
  kinds_dest_step_never_panic m

/-- Lean dest PanicFreeAotStep holds. That is not dest C PanicFreeAOT. -/
theorem dest_lean_panic_free_aot_step_holds :
    PanicFreeAotStep :=
  panicFreeAotStep

/-- Dest C PanicFreeAOT remains the Quant write-set blocker. -/
theorem dest_c_blocker_and_lean_step :
    And (destCPanicFreeAotProved = false)
      PanicFreeAotStep :=
  And.intro dest_c_panic_free_aot_unproved dest_lean_panic_free_aot_step_holds

/-- Later none_ is panic-free. Dest C PanicFreeAOT remains unproved. -/
theorem later_none_module_panic_free :
    modulePanicFree
      SystemsLean.PanicFreeAotStepKindApp.laterNoneCheckModule = true :=
  SystemsLean.PanicFreeAotStepKindApp.later_none_module_panic_free

/-- Nested some_ of none_ is panic-free. Dest C remains unproved. -/
theorem later_nested_some_none_module_panic_free :
    modulePanicFree
      SystemsLean.PanicFreeAotStepKindApp.laterNestedSomeNoneCheckModule =
        true :=
  SystemsLean.PanicFreeAotStepKindApp.later_nested_some_none_module_panic_free

/-- Named panic app dest-Faults as illegal. Dest C is Quant write set. -/
theorem panic_app_module_dest_outcome_illegal :
    configPanicOutcome
        (execStepN
          (SystemsLean.PanicFreeAotStepKindNest.panicAppModule.commands.length
            + 1)
          (startConfig
            SystemsLean.PanicFreeAotStepKindNest.panicAppModule)) =
      ProductPanicOutcome.faultIllegal :=
  SystemsLean.PanicFreeAotStepKindApp.panic_app_module_dest_outcome_illegal

/-- Dest C PanicFreeAOT remains. Lean later none_ dest never panics. -/
theorem dest_c_blocker_and_later_none_never_panics :
    And (destCPanicFreeAotProved = false)
      (Not
        (configPanicOutcome
            (execStepN
              (SystemsLean.PanicFreeAotStepKindApp.laterNoneCheckModule.commands.length
                + 1)
              (startConfig
                SystemsLean.PanicFreeAotStepKindApp.laterNoneCheckModule)) =
          ProductPanicOutcome.panic)) :=
  And.intro dest_c_panic_free_aot_unproved
    SystemsLean.PanicFreeAotStepKindApp.later_none_module_dest_never_panics

/-- Later-command fuel monotonicity remains. Dest C uses kernelFuel. -/
theorem later_command_fuel_monotonicity_unproved :
    laterCommandFuelMonotonicityProved = false :=
  rfl

theorem occupancy_stays_forty_nine : occupancy = 49 := rfl

theorem slake_owns_package_typecheck_false :
    slakeOwnsPackageTypecheck = false := rfl

theorem iris_lean_not_required : irisLeanRequired = false := rfl

theorem systems_lean_ready_for_use_false :
    systemsLeanReadyForUse = false := rfl

theorem panic_free_aot_step_is_not_typer_sound :
    panicFreeAotStepIsTyperSound = false := rfl

#guard occupancy == 49
#guard slakeOwnsPackageTypecheck == false
#guard irisLeanRequired == false
#guard systemsLeanReadyForUse == false
#guard panicFreeAotStepIsTyperSound == false
#guard laterCommandFuelMonotonicityProved == false
#guard destCPanicFreeAotProved == false

end SystemsLean.PanicFreeAotStepKindsTheorems
