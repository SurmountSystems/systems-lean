/-
  Dest Step PanicFree of later none_, nested some_ of none_, and
  user-function app. Remaining-fuel kernelCheckD versus dest stepFn
  kernelFuel on later user-function app and nested some_ of that app.
  Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  Clause 3.21, Clause 3.22, Clause 3.23, Clause 3.24, Clause 4.5 item 3,
  Clause 6.4 item 8.
  This file does not restate the specification encoding.
  HostKernel.Step is imported. HostKernel is not rewritten.
  Product PanicFreeAOT.lean imports this module.
  kernelCheckD decreases remaining fuel after each accepted command.
  Dest stepFn uses kernelFuel on every command. Dest C
  slake_HostKernel_stepFn is the same. Dest C is Quant write set.
  That disagreement is why later-command fuel monotonicity remains
  unproved. Dest C PanicFreeAOT remains unproved.
  Dest Config has no panic constructor. Named kinds dest-Fault as illegal.
  That is not dest C PanicFreeAOT. PanicFreeAOT is not TyperSound.
  iris-lean is not a dependency. No sorry.
  SPDX: Unlicense
  UNIT_SURFACE host surface. RUNTIME-FS. Module: SystemsLean.PanicFreeAotStepKindApp
  not freestanding C. EDGE-RUNTIME. SKELETON honesty marker.
-/

import SystemsLean.HostKernel
import SystemsLean.HostKernelReduce
import SystemsLean.TyperSoundStep
import SystemsLean.PanicFreeAotStep
import SystemsLean.PanicFreeAotStepKinds
import SystemsLean.PanicFreeAotStepKindNest
import SystemsLean.TyperSoundStepFuelKernelApp

namespace SystemsLean.PanicFreeAotStepKindApp

open SystemsLean.HostTerm
open SystemsLean.HostKernel
open SystemsLean.HostKernelReduce
open SystemsLean.TyperSoundStep
open SystemsLean.PanicFreeAotStep
open SystemsLean.PanicFreeAotStepKinds
open SystemsLean.PanicFreeAotStepKindNest
open SystemsLean.TyperSoundStepFuelKernelApp

def occupancy : Nat := 49
def slakeOwnsPackageTypecheck : Bool := false
def irisLeanRequired : Bool := false
def systemsLeanReadyForUse : Bool := false
def panicFreeAotStepIsTyperSound : Bool := false
def laterCommandFuelMonotonicityProved : Bool := false

/-- Dest C PanicFreeAOT remains unproved. Dest C is Quant write set. -/
def destCPanicFreeAotProved : Bool := false

def laterNoneCheckModule : Module :=
  SystemsLean.TyperSoundStepFuelKernelApp.laterNoneCheckModule

def laterNestedSomeNoneCheckModule : Module :=
  SystemsLean.TyperSoundStepFuelKernelApp.laterNestedSomeNoneCheckModule

/-- User-function app is panic-free. Dest from empty env still Faults. -/
def laterIdAppCheckModule : Module :=
  {
    name := n "LaterIdAppCheck"
    commands := [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterIdApp HostType.nat
    ]
  }

theorem later_none_module_panic_free :
    modulePanicFree laterNoneCheckModule = true :=
  rfl

theorem later_nested_some_none_module_panic_free :
    modulePanicFree laterNestedSomeNoneCheckModule = true :=
  rfl

theorem later_id_app_module_panic_free :
    modulePanicFree laterIdAppCheckModule = true :=
  rfl

theorem later_none_term_not_panic :
    termHasPanicKind Term.none_ = false :=
  termHasPanicKind_none

theorem later_nested_some_none_term_not_panic :
    termHasPanicKind laterNestedSomeNone = false :=
  rfl

theorem later_id_app_term_not_panic :
    termHasPanicKind laterIdApp = false :=
  rfl

theorem later_nested_some_id_app_term_not_panic :
    termHasPanicKind laterNestedSomeIdApp = false :=
  rfl

/-- Later none_ dest-walks to done. Dest C is not this lemma. -/
theorem later_none_module_dest_never_panics :
    Not
      (configPanicOutcome
          (execStepN (laterNoneCheckModule.commands.length + 1)
            (startConfig laterNoneCheckModule)) =
        ProductPanicOutcome.panic) :=
  config_never_panic _

theorem later_nested_some_none_module_dest_never_panics :
    Not
      (configPanicOutcome
          (execStepN (laterNestedSomeNoneCheckModule.commands.length + 1)
            (startConfig laterNestedSomeNoneCheckModule)) =
        ProductPanicOutcome.panic) :=
  config_never_panic _

theorem later_id_app_module_dest_never_panics :
    Not
      (configPanicOutcome
          (execStepN (laterIdAppCheckModule.commands.length + 1)
            (startConfig laterIdAppCheckModule)) =
        ProductPanicOutcome.panic) :=
  config_never_panic _

/-- Named panic app dest-Faults as illegal. Dest C is Quant write set. -/
theorem panic_app_module_dest_outcome_illegal :
    configPanicOutcome
        (execStepN
          (SystemsLean.PanicFreeAotStepKindNest.panicAppModule.commands.length
            + 1)
          (startConfig
            SystemsLean.PanicFreeAotStepKindNest.panicAppModule)) =
      ProductPanicOutcome.faultIllegal := by
  native_decide

theorem dest_c_panic_free_aot_unproved :
    destCPanicFreeAotProved = false :=
  rfl

/-- Dest C PanicFreeAOT remains. Lean later none_ dest never panics. -/
theorem dest_c_blocker_and_later_none_never_panics :
    And (destCPanicFreeAotProved = false)
      (Not
        (configPanicOutcome
            (execStepN (laterNoneCheckModule.commands.length + 1)
              (startConfig laterNoneCheckModule)) =
          ProductPanicOutcome.panic)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_none_module_dest_never_panics

/-- Dest C PanicFreeAOT remains. Lean nested some_ of none_ dest never panics. -/
theorem dest_c_blocker_and_later_nested_some_none_never_panics :
    And (destCPanicFreeAotProved = false)
      (Not
        (configPanicOutcome
            (execStepN (laterNestedSomeNoneCheckModule.commands.length + 1)
              (startConfig laterNestedSomeNoneCheckModule)) =
          ProductPanicOutcome.panic)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_nested_some_none_module_dest_never_panics

/-- Dest C PanicFreeAOT remains. Later user-function app dest never panics. -/
theorem dest_c_blocker_and_later_id_app_never_panics :
    And (destCPanicFreeAotProved = false)
      (Not
        (configPanicOutcome
            (execStepN (laterIdAppCheckModule.commands.length + 1)
              (startConfig laterIdAppCheckModule)) =
          ProductPanicOutcome.panic)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_id_app_module_dest_never_panics

/-- Dest C PanicFreeAOT remains. Named panic app dest-Faults as illegal. -/
theorem dest_c_blocker_and_panic_app_illegal :
    And (destCPanicFreeAotProved = false)
      (configPanicOutcome
          (execStepN
            (SystemsLean.PanicFreeAotStepKindNest.panicAppModule.commands.length
              + 1)
            (startConfig
              SystemsLean.PanicFreeAotStepKindNest.panicAppModule)) =
        ProductPanicOutcome.faultIllegal) :=
  And.intro dest_c_panic_free_aot_unproved
    panic_app_module_dest_outcome_illegal

/-- Product remaining fuel 1 disagrees with dest kernelFuel on later app.
    Dest C PanicFreeAOT remains unproved. Dest C is Quant write set. -/
theorem dest_c_blocker_and_later_id_app_kernelCheckD_vs_dest :
    And (destCPanicFreeAotProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ 0)) idEnv [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterIdApp HostType.nat
        ] = false)
        (checkCmdN kernelFuel idEnv [] []
            (Cmd.check laterIdApp HostType.nat) =
          some { env := idEnv, defs := [], ss := [] })) :=
  And.intro dest_c_panic_free_aot_unproved
    (later_id_app_kernelCheckD_vs_dest [] [])

/-- Product remaining 1 Faults later app. Dest stepFn uses kernelFuel. -/
theorem dest_c_blocker_and_later_id_app_execGo_vs_dest_stepFn :
    And (destCPanicFreeAotProved = false)
      (And
        (isFault
          (execGo (Nat.succ 0) idEnvState
            [Cmd.check laterIdApp HostType.nat]) = true)
        (isFault
          (stepFn
            (Config.go idEnvState
              [Cmd.check laterIdApp HostType.nat])) = false)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_id_app_execGo_one_vs_dest_stepFn

/-- Product remaining-fuel walk disagrees with dest kernelFuel walk. -/
theorem dest_c_blocker_and_later_id_app_kernelCheckD_vs_stepCheckD :
    And (destCPanicFreeAotProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ 0)) idEnv [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterIdApp HostType.nat
        ] = false)
        (stepCheckD idEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterIdApp HostType.nat
        ] = true)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_id_app_kernelCheckD_vs_stepCheckD

/-- Product remaining fuel 2 disagrees with dest kernelFuel on nested app.
    Dest C PanicFreeAOT remains unproved. Dest C is Quant write set. -/
theorem dest_c_blocker_and_later_nested_some_id_app_kernelCheckD_vs_dest :
    And (destCPanicFreeAotProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ (Nat.succ 0))) idEnv [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterNestedSomeIdApp (HostType.option HostType.nat)
        ] = false)
        (checkCmdN kernelFuel idEnv [] []
            (Cmd.check laterNestedSomeIdApp (HostType.option HostType.nat)) =
          some { env := idEnv, defs := [], ss := [] })) :=
  And.intro dest_c_panic_free_aot_unproved
    (later_nested_some_id_app_kernelCheckD_vs_dest [] [])

/-- Product remaining 2 Faults nested some_ of later app. Dest stepFn uses
    kernelFuel. Dest C PanicFreeAOT remains unproved. -/
theorem dest_c_blocker_and_later_nested_some_id_app_execGo_vs_dest_stepFn :
    And (destCPanicFreeAotProved = false)
      (And
        (isFault
          (execGo (Nat.succ (Nat.succ 0)) idEnvState
            [Cmd.check laterNestedSomeIdApp (HostType.option HostType.nat)]) =
            true)
        (isFault
          (stepFn
            (Config.go idEnvState
              [Cmd.check laterNestedSomeIdApp
                (HostType.option HostType.nat)])) = false)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_nested_some_id_app_execGo_two_vs_dest_stepFn

theorem occupancy_stays_forty_nine : occupancy = 49 := rfl

theorem slake_owns_package_typecheck_false :
    slakeOwnsPackageTypecheck = false := rfl

theorem iris_lean_not_required : irisLeanRequired = false := rfl

theorem systems_lean_ready_for_use_false :
    systemsLeanReadyForUse = false := rfl

theorem later_command_fuel_monotonicity_unproved :
    laterCommandFuelMonotonicityProved = false := rfl

#guard occupancy == 49
#guard slakeOwnsPackageTypecheck == false
#guard irisLeanRequired == false
#guard systemsLeanReadyForUse == false
#guard panicFreeAotStepIsTyperSound == false
#guard laterCommandFuelMonotonicityProved == false
#guard destCPanicFreeAotProved == false

end SystemsLean.PanicFreeAotStepKindApp
