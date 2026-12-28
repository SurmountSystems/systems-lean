/-
  dest_c_blocker And wrappers for later app, some_, none_, match_,
  ite, and proj. Remaining-fuel Ands already live on
  TyperSoundStepFuelKernelMatch and TyperSoundStepFuelKernel.
  This file does not rewrite Match. Barrel SystemsLean.lean
  imports this module. Product Typer.lean does not import this
  module.
  Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  Clause 3.21, Clause 3.22, Clause 3.24, Clause 6.4 item 8.
  This file does not restate the specification encoding.
  HostKernel.Step is imported. HostKernel is not rewritten.
  kernelCheckD decreases remaining fuel after each accepted command.
  Dest stepFn uses kernelFuel on every command. Dest C
  slake_HostKernel_stepFn is the same. Dest C is Quant write set.
  That disagreement is why later-command fuel monotonicity remains
  unproved. iris-lean is not a dependency. No sorry.
  SPDX: Unlicense
  UNIT_SURFACE host surface. RUNTIME-FS. Module:
  SystemsLean.TyperSoundStepFuelKernelWrap
  not freestanding C. EDGE-RUNTIME. SKELETON honesty marker.
-/

import SystemsLean.HostKernel
import SystemsLean.HostKernelReduce
import SystemsLean.TyperSoundStep
import SystemsLean.TyperSoundStepFuelNest
import SystemsLean.TyperSoundStepFuelKernel
import SystemsLean.TyperSoundStepFuelKernelMatch

namespace SystemsLean.TyperSoundStepFuelKernelWrap

open SystemsLean.HostTerm
open SystemsLean.HostKernel
open SystemsLean.HostKernelReduce
open SystemsLean.TyperSoundStep
open SystemsLean.TyperSoundStepFuelNest
open SystemsLean.TyperSoundStepFuelKernel
open SystemsLean.TyperSoundStepFuelKernelMatch

def occupancy : Nat := 49
def slakeOwnsPackageTypecheck : Bool := false
def irisLeanRequired : Bool := false
def systemsLeanReadyForUse : Bool := false
def laterCommandFuelMonotonicityProved : Bool := false

theorem later_command_fuel_monotonicity_unproved :
    laterCommandFuelMonotonicityProved = false :=
  rfl

/-- Dest C still uses kernelFuel. Later-command fuel monotonicity
    remains unproved. Dest C is Quant write set. -/
theorem dest_c_blocker_and_later_app_kernelCheckD_vs_dest :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ 0)) idEnv [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterIdApp HostType.nat
        ] = false)
        (checkCmdN kernelFuel idEnv [] []
            (Cmd.check laterIdApp HostType.nat) =
          some { env := idEnv, defs := [], ss := [] })) :=
  And.intro later_command_fuel_monotonicity_unproved
    (later_id_app_kernelCheckD_vs_dest [] [])

theorem dest_c_blocker_and_later_app_execGo_vs_dest_stepFn :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (isFault
          (execGo (Nat.succ 0) idEnvState
            [Cmd.check laterIdApp HostType.nat]) = true)
        (isFault
          (stepFn
            (Config.go idEnvState
              [Cmd.check laterIdApp HostType.nat])) = false)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_id_app_execGo_one_vs_dest_stepFn

theorem dest_c_blocker_and_later_app_kernelCheckD_vs_stepCheckD :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ 0)) idEnv [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterIdApp HostType.nat
        ] = false)
        (stepCheckD idEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterIdApp HostType.nat
        ] = true)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_id_app_kernelCheckD_vs_stepCheckD

theorem dest_c_blocker_and_later_some_kernelCheckD_vs_dest :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ 0)) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.some_ (Term.litNat 0))
            (HostType.option HostType.nat)
        ] = false)
        (checkCmdN kernelFuel [] [] []
            (Cmd.check (Term.some_ (Term.litNat 0))
              (HostType.option HostType.nat)) =
          some { env := [], defs := [], ss := [] })) :=
  And.intro later_command_fuel_monotonicity_unproved
    (later_some_check_kernelCheckD_vs_dest [] [] [])

theorem dest_c_blocker_and_later_nested_some_none_kernelCheckD_vs_dest :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ 0)) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterNestedSomeNone
            (HostType.option (HostType.option HostType.nat))
        ] = false)
        (checkCmdN kernelFuel [] [] []
            (Cmd.check laterNestedSomeNone
              (HostType.option (HostType.option HostType.nat))) =
          some { env := [], defs := [], ss := [] })) :=
  And.intro later_command_fuel_monotonicity_unproved
    (later_nested_some_none_kernelCheckD_vs_dest [] [] [])

theorem dest_c_blocker_and_later_nested_some_none_execGo_vs_dest_stepFn :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (isFault
          (execGo (Nat.succ 0) emptyEnvState
            [Cmd.check laterNestedSomeNone
              (HostType.option (HostType.option HostType.nat))]) = true)
        (isFault
          (stepFn
            (Config.go emptyEnvState
              [Cmd.check laterNestedSomeNone
                (HostType.option (HostType.option HostType.nat))])) =
            false)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_nested_some_none_execGo_one_vs_dest_stepFn

theorem dest_c_blocker_and_later_nested_some_none_kernelCheckD_vs_stepCheckD :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ 0)) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterNestedSomeNone
            (HostType.option (HostType.option HostType.nat))
        ] = false)
        (stepCheckD emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterNestedSomeNone
            (HostType.option (HostType.option HostType.nat))
        ] = true)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_nested_some_none_kernelCheckD_vs_stepCheckD

theorem dest_c_blocker_and_later_none_kernelCheckD_vs_dest :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ 0) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check Term.none_ (HostType.option HostType.nat)
        ] = false)
        (checkCmdN kernelFuel [] [] []
            (Cmd.check Term.none_ (HostType.option HostType.nat)) =
          some { env := [], defs := [], ss := [] })) :=
  And.intro later_command_fuel_monotonicity_unproved
    (later_none_kernelCheckD_vs_dest [] [] [])

theorem dest_c_blocker_and_later_none_execGo_vs_dest_stepFn :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (isFault
          (execGo 0 emptyEnvState
            [Cmd.check Term.none_ (HostType.option HostType.nat)]) = true)
        (isFault
          (stepFn
            (Config.go emptyEnvState
              [Cmd.check Term.none_ (HostType.option HostType.nat)])) =
            false)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_none_execGo_zero_vs_dest_stepFn

theorem dest_c_blocker_and_later_none_kernelCheckD_vs_stepCheckD :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ 0) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check Term.none_ (HostType.option HostType.nat)
        ] = false)
        (stepCheckD emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check Term.none_ (HostType.option HostType.nat)
        ] = true)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_none_kernelCheckD_vs_stepCheckD

theorem dest_c_blocker_and_later_match_kernelCheckD_vs_dest :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ (Nat.succ 0))) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterMatchLitNat HostType.nat
        ] = false)
        (checkCmdN kernelFuel [] [] []
            (Cmd.check laterMatchLitNat HostType.nat) =
          some { env := [], defs := [], ss := [] })) :=
  And.intro later_command_fuel_monotonicity_unproved
    (later_match_kernelCheckD_vs_dest [] [] [])

theorem dest_c_blocker_and_later_match_execGo_vs_dest_stepFn :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (isFault
          (execGo (Nat.succ (Nat.succ 0)) emptyEnvState
            [Cmd.check laterMatchLitNat HostType.nat]) = true)
        (isFault
          (stepFn
            (Config.go emptyEnvState
              [Cmd.check laterMatchLitNat HostType.nat])) = false)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_match_execGo_two_vs_dest_stepFn

theorem dest_c_blocker_and_later_match_kernelCheckD_vs_stepCheckD :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ (Nat.succ 0))) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterMatchLitNat HostType.nat
        ] = false)
        (stepCheckD emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterMatchLitNat HostType.nat
        ] = true)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_match_kernelCheckD_vs_stepCheckD

theorem dest_c_blocker_and_later_ite_kernelCheckD_vs_dest :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ 0)) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterIteNat HostType.nat
        ] = false)
        (checkCmdN kernelFuel [] [] []
            (Cmd.check laterIteNat HostType.nat) =
          some { env := [], defs := [], ss := [] })) :=
  And.intro later_command_fuel_monotonicity_unproved
    (later_ite_kernelCheckD_vs_dest [] [] [])

theorem dest_c_blocker_and_later_ite_execGo_vs_dest_stepFn :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (isFault
          (execGo (Nat.succ 0) emptyEnvState
            [Cmd.check laterIteNat HostType.nat]) = true)
        (isFault
          (stepFn
            (Config.go emptyEnvState
              [Cmd.check laterIteNat HostType.nat])) = false)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_ite_execGo_one_vs_dest_stepFn

theorem dest_c_blocker_and_later_ite_kernelCheckD_vs_stepCheckD :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ 0)) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterIteNat HostType.nat
        ] = false)
        (stepCheckD emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterIteNat HostType.nat
        ] = true)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_ite_kernelCheckD_vs_stepCheckD

theorem dest_c_blocker_and_later_proj_kernelCheckD_vs_dest :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ 0)) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.proj (Term.litString "") (n "isEmpty"))
            HostType.bool
        ] = false)
        (checkCmdN kernelFuel [] [] []
            (Cmd.check (Term.proj (Term.litString "") (n "isEmpty"))
              HostType.bool) =
          some { env := [], defs := [], ss := [] })) :=
  And.intro later_command_fuel_monotonicity_unproved
    (later_proj_kernelCheckD_vs_dest [] [] [])

theorem dest_c_blocker_and_later_proj_execGo_vs_dest_stepFn :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (isFault
          (execGo (Nat.succ 0) emptyEnvState
            [Cmd.check (Term.proj (Term.litString "") (n "isEmpty"))
              HostType.bool]) = true)
        (isFault
          (stepFn
            (Config.go emptyEnvState
              [Cmd.check (Term.proj (Term.litString "") (n "isEmpty"))
                HostType.bool])) = false)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_proj_execGo_one_vs_dest_stepFn

theorem dest_c_blocker_and_later_proj_kernelCheckD_vs_stepCheckD :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ 0)) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.proj (Term.litString "") (n "isEmpty"))
            HostType.bool
        ] = false)
        (stepCheckD emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.proj (Term.litString "") (n "isEmpty"))
            HostType.bool
        ] = true)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_proj_kernelCheckD_vs_stepCheckD

theorem occupancy_stays_forty_nine : occupancy = 49 := rfl

theorem slake_owns_package_typecheck_false :
    slakeOwnsPackageTypecheck = false := rfl

theorem iris_lean_not_required : irisLeanRequired = false := rfl

theorem systems_lean_ready_for_use_false :
    systemsLeanReadyForUse = false := rfl

#guard occupancy == 49
#guard slakeOwnsPackageTypecheck == false
#guard irisLeanRequired == false
#guard systemsLeanReadyForUse == false
#guard laterCommandFuelMonotonicityProved == false

end SystemsLean.TyperSoundStepFuelKernelWrap
