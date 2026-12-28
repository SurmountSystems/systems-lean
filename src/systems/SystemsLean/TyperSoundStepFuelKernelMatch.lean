/-
  kernelCheckD remaining-fuel versus dest stepFn kernelFuel on later
  match, ite, proj, app, none_, and one nested term. Product
  Typer.lean imports this module.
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
  SystemsLean.TyperSoundStepFuelKernelMatch
  not freestanding C. EDGE-RUNTIME. SKELETON honesty marker.
-/

import SystemsLean.HostKernel
import SystemsLean.HostKernelReduce
import SystemsLean.TyperSoundStep
import SystemsLean.TyperSoundStepFuelNest
import SystemsLean.TyperSoundStepFuelKernel

namespace SystemsLean.TyperSoundStepFuelKernelMatch

open SystemsLean.HostTerm
open SystemsLean.HostKernel
open SystemsLean.HostKernelReduce
open SystemsLean.TyperSoundStep
open SystemsLean.TyperSoundStepFuelNest
open SystemsLean.TyperSoundStepFuelKernel

def occupancy : Nat := 49
def slakeOwnsPackageTypecheck : Bool := false
def irisLeanRequired : Bool := false
def systemsLeanReadyForUse : Bool := false

/-- Later-command fuel monotonicity remains. Dest stepFn still uses
    kernelFuel on every command. Not claimed proved. -/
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

/-- Fuel 0 rejects a later match of a Nat literal. -/
theorem checkCmdN_check_match_litNat_wild_fuel_zero
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN 0 env defs ss
        (Cmd.check laterMatchLitNat HostType.nat) = none :=
  rfl

/-- Fuel 1 rejects a later match. inferArms remaining is 0. -/
theorem checkCmdN_check_match_litNat_wild_fuel_one
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN (Nat.succ 0) env defs ss
        (Cmd.check laterMatchLitNat HostType.nat) = none :=
  rfl

/-- Fuel 2 rejects a later match. Body infer remaining is 0. -/
theorem checkCmdN_check_match_litNat_wild_fuel_two
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN (Nat.succ (Nat.succ 0)) env defs ss
        (Cmd.check laterMatchLitNat HostType.nat) = none :=
  rfl

/-- Dest still uses kernelFuel on that later match. -/
theorem dest_checkCmdN_match_kernelFuel
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN kernelFuel env defs ss
        (Cmd.check laterMatchLitNat HostType.nat) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

/-- Remaining fuel 2 after a dummy import rejects a later match. -/
theorem kernelCheckD_three_later_match_false
    (env : Env) (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ (Nat.succ (Nat.succ 0))) env defs ss [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterMatchLitNat HostType.nat
    ] = false := by
  rw [kernelCheckD_dummy_import_cons]
  simp [kernelCheckD, checkCmdN_check_match_litNat_wild_fuel_two]

/-- Product remaining fuel 2 disagrees with dest kernelFuel on match. -/
theorem later_match_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ (Nat.succ (Nat.succ 0))) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterMatchLitNat HostType.nat
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.check laterMatchLitNat HostType.nat) =
        some { env := env, defs := defs, ss := ss }) :=
  And.intro
    (kernelCheckD_three_later_match_false env defs ss)
    (dest_checkCmdN_match_kernelFuel env defs ss)

/-- Dest dummy import uses kernelFuel and does not consume remaining fuel. -/
theorem dest_stepFn_dummy_then_match :
    stepFn
        (Config.go emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterMatchLitNat HostType.nat
        ]) =
      Config.go emptyEnvState
        [Cmd.check laterMatchLitNat HostType.nat] :=
  rfl

/-- Dest stepFn of a later match uses kernelFuel, not remaining 2. -/
theorem dest_stepFn_later_match :
    stepFn
        (Config.go emptyEnvState
          [Cmd.check laterMatchLitNat HostType.nat]) =
      Config.go emptyEnvState [] :=
  rfl

/-- Two dest steps of dummy then match stay Go. Remaining 2 Faults. -/
theorem dest_execStepN_dummy_then_match_go :
    execStepN 2
        (Config.go emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterMatchLitNat HostType.nat
        ]) =
      Config.go emptyEnvState [] :=
  rfl

/-- Dest walk of dummy then match uses kernelFuel on both commands. -/
theorem later_match_stepCheckD_true :
    stepCheckD emptyEnvState [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterMatchLitNat HostType.nat
    ] = true :=
  rfl

theorem kernelCheckD_two_match_false
    (env : Env) (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ (Nat.succ 0)) env defs ss
        [Cmd.check laterMatchLitNat HostType.nat] = false := by
  simp [kernelCheckD, checkCmdN_check_match_litNat_wild_fuel_two]

/-- Product remaining 2 Faults a later match. Dest stepFn accepts. -/
theorem later_match_execGo_two_vs_dest_stepFn :
    And
      (isFault
        (execGo (Nat.succ (Nat.succ 0)) emptyEnvState
          [Cmd.check laterMatchLitNat HostType.nat]) = true)
      (isFault
        (stepFn
          (Config.go emptyEnvState
            [Cmd.check laterMatchLitNat HostType.nat])) = false) :=
  And.intro rfl rfl

/-- Product remaining-fuel walk disagrees with dest kernelFuel walk. -/
theorem later_match_kernelCheckD_vs_stepCheckD :
    And
      (kernelCheckD (Nat.succ (Nat.succ (Nat.succ 0))) [] [] [] [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterMatchLitNat HostType.nat
      ] = false)
      (stepCheckD emptyEnvState [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterMatchLitNat HostType.nat
      ] = true) :=
  And.intro
    (kernelCheckD_three_later_match_false [] [] [])
    later_match_stepCheckD_true

/-- Fuel 0 rejects a later ite of Bool then Nat. -/
theorem checkCmdN_check_ite_nat_fuel_zero
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN 0 env defs ss
        (Cmd.check laterIteNat HostType.nat) = none :=
  rfl

/-- Fuel 1 rejects a later ite. Inner infer remaining is 0. -/
theorem checkCmdN_check_ite_nat_fuel_one
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN (Nat.succ 0) env defs ss
        (Cmd.check laterIteNat HostType.nat) = none :=
  rfl

/-- Dest still uses kernelFuel on that later ite. -/
theorem dest_checkCmdN_ite_kernelFuel
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN kernelFuel env defs ss
        (Cmd.check laterIteNat HostType.nat) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

/-- Remaining fuel 1 after a dummy import rejects a later ite. -/
theorem kernelCheckD_two_later_ite_false
    (env : Env) (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ (Nat.succ 0)) env defs ss [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterIteNat HostType.nat
    ] = false := by
  rw [kernelCheckD_dummy_import_cons]
  simp [kernelCheckD, checkCmdN_check_ite_nat_fuel_one]

/-- Product remaining fuel 1 disagrees with dest kernelFuel on ite. -/
theorem later_ite_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ (Nat.succ 0)) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterIteNat HostType.nat
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.check laterIteNat HostType.nat) =
        some { env := env, defs := defs, ss := ss }) :=
  And.intro
    (kernelCheckD_two_later_ite_false env defs ss)
    (dest_checkCmdN_ite_kernelFuel env defs ss)

/-- Dest stepFn of a later ite uses kernelFuel, not remaining 1. -/
theorem dest_stepFn_later_ite :
    stepFn
        (Config.go emptyEnvState
          [Cmd.check laterIteNat HostType.nat]) =
      Config.go emptyEnvState [] :=
  rfl

theorem dest_execStepN_dummy_then_ite_go :
    execStepN 2
        (Config.go emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterIteNat HostType.nat
        ]) =
      Config.go emptyEnvState [] :=
  rfl

theorem later_ite_stepCheckD_true :
    stepCheckD emptyEnvState [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterIteNat HostType.nat
    ] = true :=
  rfl

theorem kernelCheckD_one_ite_false
    (env : Env) (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ 0) env defs ss
        [Cmd.check laterIteNat HostType.nat] = false := by
  simp [kernelCheckD, checkCmdN_check_ite_nat_fuel_one]

/-- Product remaining 1 Faults a later ite. Dest stepFn accepts. -/
theorem later_ite_execGo_one_vs_dest_stepFn :
    And
      (isFault
        (execGo (Nat.succ 0) emptyEnvState
          [Cmd.check laterIteNat HostType.nat]) = true)
      (isFault
        (stepFn
          (Config.go emptyEnvState
            [Cmd.check laterIteNat HostType.nat])) = false) :=
  And.intro rfl rfl

theorem later_ite_kernelCheckD_vs_stepCheckD :
    And
      (kernelCheckD (Nat.succ (Nat.succ 0)) [] [] [] [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterIteNat HostType.nat
      ] = false)
      (stepCheckD emptyEnvState [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterIteNat HostType.nat
      ] = true) :=
  And.intro
    (kernelCheckD_two_later_ite_false [] [] [])
    later_ite_stepCheckD_true

/-- Fuel 0 rejects proj isEmpty of a string literal. -/
theorem checkCmdN_check_proj_isEmpty_string_fuel_zero
    (env : Env) (defs : DefEnv) (ss : Structs) (s : String) :
    checkCmdN 0 env defs ss
        (Cmd.check (Term.proj (Term.litString s) (n "isEmpty"))
          HostType.bool) = none :=
  rfl

/-- Fuel 1 rejects proj isEmpty. Inner infer remaining is 0. -/
theorem checkCmdN_check_proj_isEmpty_string_fuel_one
    (env : Env) (defs : DefEnv) (ss : Structs) (s : String) :
    checkCmdN (Nat.succ 0) env defs ss
        (Cmd.check (Term.proj (Term.litString s) (n "isEmpty"))
          HostType.bool) = none :=
  rfl

/-- Dest still uses kernelFuel on that later proj. -/
theorem dest_checkCmdN_proj_kernelFuel
    (env : Env) (defs : DefEnv) (ss : Structs) (s : String) :
    checkCmdN kernelFuel env defs ss
        (Cmd.check (Term.proj (Term.litString s) (n "isEmpty"))
          HostType.bool) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

/-- Remaining fuel 1 after a dummy import rejects a later proj. -/
theorem kernelCheckD_two_later_proj_false
    (env : Env) (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ (Nat.succ 0)) env defs ss [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.proj (Term.litString "") (n "isEmpty"))
        HostType.bool
    ] = false := by
  rw [kernelCheckD_dummy_import_cons]
  simp [kernelCheckD, checkCmdN_check_proj_isEmpty_string_fuel_one]

/-- Product remaining fuel 1 disagrees with dest kernelFuel on proj. -/
theorem later_proj_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ (Nat.succ 0)) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.proj (Term.litString "") (n "isEmpty"))
          HostType.bool
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.check (Term.proj (Term.litString "") (n "isEmpty"))
            HostType.bool) =
        some { env := env, defs := defs, ss := ss }) :=
  And.intro
    (kernelCheckD_two_later_proj_false env defs ss)
    (dest_checkCmdN_proj_kernelFuel env defs ss "")

/-- Dest stepFn of a later proj uses kernelFuel, not remaining 1. -/
theorem dest_stepFn_later_proj :
    stepFn
        (Config.go emptyEnvState
          [Cmd.check (Term.proj (Term.litString "") (n "isEmpty"))
            HostType.bool]) =
      Config.go emptyEnvState [] :=
  rfl

theorem dest_execStepN_dummy_then_proj_go :
    execStepN 2
        (Config.go emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.proj (Term.litString "") (n "isEmpty"))
            HostType.bool
        ]) =
      Config.go emptyEnvState [] :=
  rfl

theorem later_proj_stepCheckD_true :
    stepCheckD emptyEnvState [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.proj (Term.litString "") (n "isEmpty"))
        HostType.bool
    ] = true :=
  rfl

theorem kernelCheckD_one_proj_false
    (env : Env) (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ 0) env defs ss
        [Cmd.check (Term.proj (Term.litString "") (n "isEmpty"))
          HostType.bool] = false := by
  simp [kernelCheckD, checkCmdN_check_proj_isEmpty_string_fuel_one]

/-- Product remaining 1 Faults a later proj. Dest stepFn accepts. -/
theorem later_proj_execGo_one_vs_dest_stepFn :
    And
      (isFault
        (execGo (Nat.succ 0) emptyEnvState
          [Cmd.check (Term.proj (Term.litString "") (n "isEmpty"))
            HostType.bool]) = true)
      (isFault
        (stepFn
          (Config.go emptyEnvState
            [Cmd.check (Term.proj (Term.litString "") (n "isEmpty"))
              HostType.bool])) = false) :=
  And.intro rfl rfl

theorem later_proj_kernelCheckD_vs_stepCheckD :
    And
      (kernelCheckD (Nat.succ (Nat.succ 0)) [] [] [] [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.proj (Term.litString "") (n "isEmpty"))
          HostType.bool
      ] = false)
      (stepCheckD emptyEnvState [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.proj (Term.litString "") (n "isEmpty"))
          HostType.bool
      ] = true) :=
  And.intro
    (kernelCheckD_two_later_proj_false [] [] [])
    later_proj_stepCheckD_true

/-- Fuel 0 rejects a later none_. -/
theorem checkCmdN_check_none_fuel_zero
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN 0 env defs ss
        (Cmd.check Term.none_ (HostType.option HostType.nat)) = none :=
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

/-- Dest stepFn of a later none_ uses kernelFuel, not remaining 0. -/
theorem dest_stepFn_later_none :
    stepFn
        (Config.go emptyEnvState
          [Cmd.check Term.none_ (HostType.option HostType.nat)]) =
      Config.go emptyEnvState [] :=
  rfl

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

/-- Dest stepFn of a later user-function app uses kernelFuel, not remaining 1. -/
theorem dest_stepFn_later_id_app :
    stepFn
        (Config.go idEnvState
          [Cmd.check laterIdApp HostType.nat]) =
      Config.go idEnvState [] :=
  rfl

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

/-- Dest stepFn of nested some_ of none_ uses kernelFuel, not remaining 1. -/
theorem dest_stepFn_later_nested_some_none :
    stepFn
        (Config.go emptyEnvState
          [Cmd.check laterNestedSomeNone
            (HostType.option (HostType.option HostType.nat))]) =
      Config.go emptyEnvState [] :=
  rfl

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

def laterMatchCheckModule : Module :=
  {
    name := n "LaterMatchCheck"
    commands := [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterMatchLitNat HostType.nat
    ]
  }

def laterIteCheckModule : Module :=
  {
    name := n "LaterIteCheck"
    commands := [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterIteNat HostType.nat
    ]
  }

def laterProjCheckModule : Module :=
  {
    name := n "LaterProjCheck"
    commands := [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.proj (Term.litString "") (n "isEmpty"))
        HostType.bool
    ]
  }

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

theorem later_match_well_formed :
    isWellFormed laterMatchCheckModule = true := by
  native_decide

/-- kernelFuel remaining 63 is enough for a later match. -/
theorem later_match_kernelCheck :
    kernelCheck laterMatchCheckModule = true := by
  native_decide

theorem later_match_dest_accepts :
    stepTyperAccepts laterMatchCheckModule = true := by
  native_decide

theorem later_match_dest_not_fault :
    Not (reachesFaultStep laterMatchCheckModule) :=
  typerSoundStep laterMatchCheckModule later_match_dest_accepts

theorem later_ite_well_formed :
    isWellFormed laterIteCheckModule = true := by
  native_decide

theorem later_ite_kernelCheck :
    kernelCheck laterIteCheckModule = true := by
  native_decide

theorem later_ite_dest_accepts :
    stepTyperAccepts laterIteCheckModule = true := by
  native_decide

theorem later_ite_dest_not_fault :
    Not (reachesFaultStep laterIteCheckModule) :=
  typerSoundStep laterIteCheckModule later_ite_dest_accepts

theorem later_proj_well_formed :
    isWellFormed laterProjCheckModule = true := by
  native_decide

theorem later_proj_kernelCheck :
    kernelCheck laterProjCheckModule = true := by
  native_decide

theorem later_proj_dest_accepts :
    stepTyperAccepts laterProjCheckModule = true := by
  native_decide

theorem later_proj_dest_not_fault :
    Not (reachesFaultStep laterProjCheckModule) :=
  typerSoundStep laterProjCheckModule later_proj_dest_accepts

theorem later_none_well_formed :
    isWellFormed laterNoneCheckModule = true := by
  native_decide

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

end SystemsLean.TyperSoundStepFuelKernelMatch
