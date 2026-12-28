/-
  kernelCheckD remaining-fuel versus dest stepFn kernelFuel on later
  app of a user function, none_, and nested terms. Product Typer.lean
  imports this module.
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
  SystemsLean.TyperSoundStepFuelKernelApp
  not freestanding C. EDGE-RUNTIME. SKELETON honesty marker.
-/

import SystemsLean.HostKernel
import SystemsLean.HostKernelReduce
import SystemsLean.TyperSoundStep
import SystemsLean.TyperSoundStepFuelKernel

namespace SystemsLean.TyperSoundStepFuelKernelApp

open SystemsLean.HostTerm
open SystemsLean.HostKernel
open SystemsLean.HostKernelReduce
open SystemsLean.TyperSoundStep
open SystemsLean.TyperSoundStepFuelKernel

def occupancy : Nat := 49
def slakeOwnsPackageTypecheck : Bool := false
def irisLeanRequired : Bool := false
def systemsLeanReadyForUse : Bool := false
def laterCommandFuelMonotonicityProved : Bool := false

/-- Identity arrow already in env. Later app of a user function uses this. -/
def idEnv : Env :=
  [("id", HostType.arrow HostType.nat HostType.nat)]

def idEnvState : EnvState :=
  { env := idEnv, defs := [], ss := [] }

/-- Later app of a user function. Not rfl, isSome, or isEmpty. -/
def laterIdApp : Term :=
  Term.app (Term.const (n "id")) (Term.litNat 0)

/-- Nested some_ of none_. Inner none_ needs remaining fuel 1. -/
def laterNestedSomeNone : Term :=
  Term.some_ Term.none_

/-- Nested some_ of a user-function app. Inner app needs remaining fuel 2. -/
def laterNestedSomeIdApp : Term :=
  Term.some_ laterIdApp

/-- Fuel 0 rejects later none_. -/
theorem checkCmdN_check_none_fuel_zero
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN 0 env defs ss
        (Cmd.check Term.none_ (HostType.option HostType.nat)) = none :=
  rfl

/-- Fuel 1 accepts later none_ at option Nat. Leaf uses the succ frame. -/
theorem checkCmdN_check_none_fuel_one
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN (Nat.succ 0) env defs ss
        (Cmd.check Term.none_ (HostType.option HostType.nat)) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

/-- Dest still uses kernelFuel on that later none_. -/
theorem dest_checkCmdN_none_kernelFuel
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN kernelFuel env defs ss
        (Cmd.check Term.none_ (HostType.option HostType.nat)) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

/-- Remaining fuel 0 after a dummy import rejects a later none_. -/
theorem kernelCheckD_one_later_none_false
    (env : Env) (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ 0) env defs ss [
      Cmd.importModule (n "Dummy"),
      Cmd.check Term.none_ (HostType.option HostType.nat)
    ] = false := by
  rw [kernelCheckD_dummy_import_cons]
  simp [kernelCheckD, checkCmdN_check_none_fuel_zero]

/-- Product remaining fuel 0 disagrees with dest kernelFuel on none_. -/
theorem later_none_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ 0) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check Term.none_ (HostType.option HostType.nat)
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.check Term.none_ (HostType.option HostType.nat)) =
        some { env := env, defs := defs, ss := ss }) :=
  And.intro
    (kernelCheckD_one_later_none_false env defs ss)
    (dest_checkCmdN_none_kernelFuel env defs ss)

/-- Dest dummy import uses kernelFuel and does not consume remaining fuel. -/
theorem dest_stepFn_dummy_then_none :
    stepFn
        (Config.go emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check Term.none_ (HostType.option HostType.nat)
        ]) =
      Config.go emptyEnvState
        [Cmd.check Term.none_ (HostType.option HostType.nat)] :=
  rfl

/-- Dest stepFn of a later none_ uses kernelFuel, not remaining 0. -/
theorem dest_stepFn_later_none :
    stepFn
        (Config.go emptyEnvState
          [Cmd.check Term.none_ (HostType.option HostType.nat)]) =
      Config.go emptyEnvState [] :=
  rfl

/-- Two dest steps of dummy then none_ stay Go. Remaining 0 Faults. -/
theorem dest_execStepN_dummy_then_none_go :
    execStepN 2
        (Config.go emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check Term.none_ (HostType.option HostType.nat)
        ]) =
      Config.go emptyEnvState [] :=
  rfl

/-- Dest walk of dummy then none_ uses kernelFuel on both commands. -/
theorem later_none_stepCheckD_true :
    stepCheckD emptyEnvState [
      Cmd.importModule (n "Dummy"),
      Cmd.check Term.none_ (HostType.option HostType.nat)
    ] = true :=
  rfl

/-- Product remaining 0 Faults a later none_. Dest stepFn accepts. -/
theorem later_none_execGo_zero_vs_dest_stepFn :
    And
      (isFault
        (execGo 0 emptyEnvState
          [Cmd.check Term.none_ (HostType.option HostType.nat)]) = true)
      (isFault
        (stepFn
          (Config.go emptyEnvState
            [Cmd.check Term.none_ (HostType.option HostType.nat)])) =
          false) :=
  And.intro rfl rfl

/-- Product remaining-fuel walk disagrees with dest kernelFuel walk. -/
theorem later_none_kernelCheckD_vs_stepCheckD :
    And
      (kernelCheckD (Nat.succ 0) [] [] [] [
        Cmd.importModule (n "Dummy"),
        Cmd.check Term.none_ (HostType.option HostType.nat)
      ] = false)
      (stepCheckD emptyEnvState [
        Cmd.importModule (n "Dummy"),
        Cmd.check Term.none_ (HostType.option HostType.nat)
      ] = true) :=
  And.intro
    (kernelCheckD_one_later_none_false [] [] [])
    later_none_stepCheckD_true

/-- Fuel 0 rejects later app of a user function. -/
theorem checkCmdN_check_id_app_fuel_zero
    (defs : DefEnv) (ss : Structs) :
    checkCmdN 0 idEnv defs ss
        (Cmd.check laterIdApp HostType.nat) = none :=
  rfl

/-- Fuel 1 rejects later app of a user function. Inner infer remaining is 0. -/
theorem checkCmdN_check_id_app_fuel_one
    (defs : DefEnv) (ss : Structs) :
    checkCmdN (Nat.succ 0) idEnv defs ss
        (Cmd.check laterIdApp HostType.nat) = none :=
  rfl

/-- Fuel 2 accepts later app of a user function already in env. -/
theorem checkCmdN_check_id_app_fuel_two
    (defs : DefEnv) (ss : Structs) :
    checkCmdN (Nat.succ (Nat.succ 0)) idEnv defs ss
        (Cmd.check laterIdApp HostType.nat) =
      some { env := idEnv, defs := defs, ss := ss } :=
  rfl

/-- Dest still uses kernelFuel on that later user-function app. -/
theorem dest_checkCmdN_id_app_kernelFuel
    (defs : DefEnv) (ss : Structs) :
    checkCmdN kernelFuel idEnv defs ss
        (Cmd.check laterIdApp HostType.nat) =
      some { env := idEnv, defs := defs, ss := ss } :=
  rfl

/-- Remaining fuel 1 after a dummy import rejects a later user-function app. -/
theorem kernelCheckD_two_later_id_app_false
    (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ (Nat.succ 0)) idEnv defs ss [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterIdApp HostType.nat
    ] = false := by
  rw [kernelCheckD_dummy_import_cons]
  simp [kernelCheckD, checkCmdN_check_id_app_fuel_one]

/-- Product remaining fuel 1 disagrees with dest kernelFuel on later app. -/
theorem later_id_app_kernelCheckD_vs_dest
    (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ (Nat.succ 0)) idEnv defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterIdApp HostType.nat
      ] = false)
      (checkCmdN kernelFuel idEnv defs ss
          (Cmd.check laterIdApp HostType.nat) =
        some { env := idEnv, defs := defs, ss := ss }) :=
  And.intro
    (kernelCheckD_two_later_id_app_false defs ss)
    (dest_checkCmdN_id_app_kernelFuel defs ss)

/-- Dest dummy import uses kernelFuel and does not consume remaining fuel. -/
theorem dest_stepFn_dummy_then_id_app :
    stepFn
        (Config.go idEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterIdApp HostType.nat
        ]) =
      Config.go idEnvState
        [Cmd.check laterIdApp HostType.nat] :=
  rfl

/-- Dest stepFn of a later user-function app uses kernelFuel, not remaining 1. -/
theorem dest_stepFn_later_id_app :
    stepFn
        (Config.go idEnvState
          [Cmd.check laterIdApp HostType.nat]) =
      Config.go idEnvState [] :=
  rfl

/-- Two dest steps of dummy then later app stay Go. Remaining 1 Faults. -/
theorem dest_execStepN_dummy_then_id_app_go :
    execStepN 2
        (Config.go idEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterIdApp HostType.nat
        ]) =
      Config.go idEnvState [] :=
  rfl

/-- Dest walk of dummy then later app uses kernelFuel on both commands. -/
theorem later_id_app_stepCheckD_true :
    stepCheckD idEnvState [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterIdApp HostType.nat
    ] = true :=
  rfl

/-- Product remaining 1 Faults a later user-function app. Dest stepFn accepts. -/
theorem later_id_app_execGo_one_vs_dest_stepFn :
    And
      (isFault
        (execGo (Nat.succ 0) idEnvState
          [Cmd.check laterIdApp HostType.nat]) = true)
      (isFault
        (stepFn
          (Config.go idEnvState
            [Cmd.check laterIdApp HostType.nat])) = false) :=
  And.intro rfl rfl

/-- Product remaining-fuel walk disagrees with dest kernelFuel walk. -/
theorem later_id_app_kernelCheckD_vs_stepCheckD :
    And
      (kernelCheckD (Nat.succ (Nat.succ 0)) idEnv [] [] [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterIdApp HostType.nat
      ] = false)
      (stepCheckD idEnvState [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterIdApp HostType.nat
      ] = true) :=
  And.intro
    (kernelCheckD_two_later_id_app_false [] [])
    later_id_app_stepCheckD_true

/-- Fuel 0 rejects nested some_ of none_. -/
theorem checkCmdN_check_nested_some_none_fuel_zero
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN 0 env defs ss
        (Cmd.check laterNestedSomeNone
          (HostType.option (HostType.option HostType.nat))) = none :=
  rfl

/-- Fuel 1 rejects nested some_ of none_. Inner none_ remaining is 0. -/
theorem checkCmdN_check_nested_some_none_fuel_one
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN (Nat.succ 0) env defs ss
        (Cmd.check laterNestedSomeNone
          (HostType.option (HostType.option HostType.nat))) = none :=
  rfl

/-- Fuel 2 accepts nested some_ of none_ at option option Nat. -/
theorem checkCmdN_check_nested_some_none_fuel_two
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN (Nat.succ (Nat.succ 0)) env defs ss
        (Cmd.check laterNestedSomeNone
          (HostType.option (HostType.option HostType.nat))) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

/-- Dest still uses kernelFuel on that nested some_ of none_. -/
theorem dest_checkCmdN_nested_some_none_kernelFuel
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN kernelFuel env defs ss
        (Cmd.check laterNestedSomeNone
          (HostType.option (HostType.option HostType.nat))) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

/-- Remaining fuel 1 after a dummy import rejects nested some_ of none_. -/
theorem kernelCheckD_two_later_nested_some_none_false
    (env : Env) (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ (Nat.succ 0)) env defs ss [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterNestedSomeNone
        (HostType.option (HostType.option HostType.nat))
    ] = false := by
  rw [kernelCheckD_dummy_import_cons]
  simp [kernelCheckD, checkCmdN_check_nested_some_none_fuel_one]

/-- Product remaining fuel 1 disagrees with dest kernelFuel on nested none_. -/
theorem later_nested_some_none_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ (Nat.succ 0)) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterNestedSomeNone
          (HostType.option (HostType.option HostType.nat))
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.check laterNestedSomeNone
            (HostType.option (HostType.option HostType.nat))) =
        some { env := env, defs := defs, ss := ss }) :=
  And.intro
    (kernelCheckD_two_later_nested_some_none_false env defs ss)
    (dest_checkCmdN_nested_some_none_kernelFuel env defs ss)

/-- Dest dummy import uses kernelFuel and does not consume remaining fuel. -/
theorem dest_stepFn_dummy_then_nested_some_none :
    stepFn
        (Config.go emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterNestedSomeNone
            (HostType.option (HostType.option HostType.nat))
        ]) =
      Config.go emptyEnvState
        [Cmd.check laterNestedSomeNone
          (HostType.option (HostType.option HostType.nat))] :=
  rfl

/-- Dest stepFn of nested some_ of none_ uses kernelFuel, not remaining 1. -/
theorem dest_stepFn_later_nested_some_none :
    stepFn
        (Config.go emptyEnvState
          [Cmd.check laterNestedSomeNone
            (HostType.option (HostType.option HostType.nat))]) =
      Config.go emptyEnvState [] :=
  rfl

/-- Two dest steps of dummy then nested some_ of none_ stay Go. -/
theorem dest_execStepN_dummy_then_nested_some_none_go :
    execStepN 2
        (Config.go emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterNestedSomeNone
            (HostType.option (HostType.option HostType.nat))
        ]) =
      Config.go emptyEnvState [] :=
  rfl

/-- Dest walk of dummy then nested some_ of none_ uses kernelFuel. -/
theorem later_nested_some_none_stepCheckD_true :
    stepCheckD emptyEnvState [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterNestedSomeNone
        (HostType.option (HostType.option HostType.nat))
    ] = true :=
  rfl

/-- Product remaining 1 Faults nested some_ of none_. Dest stepFn accepts. -/
theorem later_nested_some_none_execGo_one_vs_dest_stepFn :
    And
      (isFault
        (execGo (Nat.succ 0) emptyEnvState
          [Cmd.check laterNestedSomeNone
            (HostType.option (HostType.option HostType.nat))]) = true)
      (isFault
        (stepFn
          (Config.go emptyEnvState
            [Cmd.check laterNestedSomeNone
              (HostType.option (HostType.option HostType.nat))])) =
          false) :=
  And.intro rfl rfl

/-- Product remaining-fuel walk disagrees with dest kernelFuel walk. -/
theorem later_nested_some_none_kernelCheckD_vs_stepCheckD :
    And
      (kernelCheckD (Nat.succ (Nat.succ 0)) [] [] [] [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterNestedSomeNone
          (HostType.option (HostType.option HostType.nat))
      ] = false)
      (stepCheckD emptyEnvState [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterNestedSomeNone
          (HostType.option (HostType.option HostType.nat))
      ] = true) :=
  And.intro
    (kernelCheckD_two_later_nested_some_none_false [] [] [])
    later_nested_some_none_stepCheckD_true

/-- Fuel 2 rejects nested some_ of a user-function app. Inner app remaining is 1. -/
theorem checkCmdN_check_nested_some_id_app_fuel_two
    (defs : DefEnv) (ss : Structs) :
    checkCmdN (Nat.succ (Nat.succ 0)) idEnv defs ss
        (Cmd.check laterNestedSomeIdApp (HostType.option HostType.nat)) =
      none :=
  rfl

/-- Fuel 3 accepts nested some_ of a user-function app. -/
theorem checkCmdN_check_nested_some_id_app_fuel_three
    (defs : DefEnv) (ss : Structs) :
    checkCmdN (Nat.succ (Nat.succ (Nat.succ 0))) idEnv defs ss
        (Cmd.check laterNestedSomeIdApp (HostType.option HostType.nat)) =
      some { env := idEnv, defs := defs, ss := ss } :=
  rfl

/-- Dest still uses kernelFuel on nested some_ of a user-function app. -/
theorem dest_checkCmdN_nested_some_id_app_kernelFuel
    (defs : DefEnv) (ss : Structs) :
    checkCmdN kernelFuel idEnv defs ss
        (Cmd.check laterNestedSomeIdApp (HostType.option HostType.nat)) =
      some { env := idEnv, defs := defs, ss := ss } :=
  rfl

/-- Remaining fuel 2 after a dummy import rejects nested some_ of later app. -/
theorem kernelCheckD_three_later_nested_some_id_app_false
    (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ (Nat.succ (Nat.succ 0))) idEnv defs ss [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterNestedSomeIdApp (HostType.option HostType.nat)
    ] = false := by
  rw [kernelCheckD_dummy_import_cons]
  simp [kernelCheckD, checkCmdN_check_nested_some_id_app_fuel_two]

/-- Product remaining fuel 2 disagrees with dest kernelFuel on nested app. -/
theorem later_nested_some_id_app_kernelCheckD_vs_dest
    (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ (Nat.succ (Nat.succ 0))) idEnv defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterNestedSomeIdApp (HostType.option HostType.nat)
      ] = false)
      (checkCmdN kernelFuel idEnv defs ss
          (Cmd.check laterNestedSomeIdApp (HostType.option HostType.nat)) =
        some { env := idEnv, defs := defs, ss := ss }) :=
  And.intro
    (kernelCheckD_three_later_nested_some_id_app_false defs ss)
    (dest_checkCmdN_nested_some_id_app_kernelFuel defs ss)

/-- Dest stepFn of nested some_ of later app uses kernelFuel, not remaining 2. -/
theorem dest_stepFn_later_nested_some_id_app :
    stepFn
        (Config.go idEnvState
          [Cmd.check laterNestedSomeIdApp (HostType.option HostType.nat)]) =
      Config.go idEnvState [] :=
  rfl

/-- Product remaining 2 Faults nested some_ of later app. Dest stepFn accepts. -/
theorem later_nested_some_id_app_execGo_two_vs_dest_stepFn :
    And
      (isFault
        (execGo (Nat.succ (Nat.succ 0)) idEnvState
          [Cmd.check laterNestedSomeIdApp (HostType.option HostType.nat)]) =
          true)
      (isFault
        (stepFn
          (Config.go idEnvState
            [Cmd.check laterNestedSomeIdApp
              (HostType.option HostType.nat)])) = false) :=
  And.intro rfl rfl

/-- Dest walk of dummy then nested some_ of later app uses kernelFuel. -/
theorem later_nested_some_id_app_stepCheckD_true :
    stepCheckD idEnvState [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterNestedSomeIdApp (HostType.option HostType.nat)
    ] = true :=
  rfl

/-- Product remaining-fuel walk disagrees with dest kernelFuel walk. -/
theorem later_nested_some_id_app_kernelCheckD_vs_stepCheckD :
    And
      (kernelCheckD (Nat.succ (Nat.succ (Nat.succ 0))) idEnv [] [] [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterNestedSomeIdApp (HostType.option HostType.nat)
      ] = false)
      (stepCheckD idEnvState [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterNestedSomeIdApp (HostType.option HostType.nat)
      ] = true) :=
  And.intro
    (kernelCheckD_three_later_nested_some_id_app_false [] [])
    later_nested_some_id_app_stepCheckD_true

def laterNoneCheckModule : Module :=
  {
    name := n "LaterNoneCheck"
    commands := [
      Cmd.importModule (n "Dummy"),
      Cmd.check Term.none_ (HostType.option HostType.nat)
    ]
  }

def laterNestedSomeNoneCheckModule : Module :=
  {
    name := n "LaterNestedSomeNoneCheck"
    commands := [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterNestedSomeNone
        (HostType.option (HostType.option HostType.nat))
    ]
  }

theorem later_none_well_formed :
    isWellFormed laterNoneCheckModule = true := by
  native_decide

/-- kernelFuel remaining 63 is enough for a later none_. -/
theorem later_none_kernelCheck :
    kernelCheck laterNoneCheckModule = true := by
  native_decide

theorem later_none_dest_accepts :
    stepTyperAccepts laterNoneCheckModule = true := by
  native_decide

theorem later_none_dest_not_fault :
    Not (reachesFaultStep laterNoneCheckModule) :=
  typerSoundStep laterNoneCheckModule later_none_dest_accepts

theorem later_nested_some_none_well_formed :
    isWellFormed laterNestedSomeNoneCheckModule = true := by
  native_decide

theorem later_nested_some_none_kernelCheck :
    kernelCheck laterNestedSomeNoneCheckModule = true := by
  native_decide

theorem later_nested_some_none_dest_accepts :
    stepTyperAccepts laterNestedSomeNoneCheckModule = true := by
  native_decide

theorem later_nested_some_none_dest_not_fault :
    Not (reachesFaultStep laterNestedSomeNoneCheckModule) :=
  typerSoundStep laterNestedSomeNoneCheckModule
    later_nested_some_none_dest_accepts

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
#guard laterCommandFuelMonotonicityProved == false

end SystemsLean.TyperSoundStepFuelKernelApp
