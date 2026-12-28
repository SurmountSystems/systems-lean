/-
  kernelCheckD remaining-fuel versus dest stepFn kernelFuel on later
  var, litNat, litString, litBool, const, structLit, and decideEq.
  Barrel SystemsLean.lean imports this module. Product Typer.lean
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
  SystemsLean.TyperSoundStepFuelKernelLit
  not freestanding C. EDGE-RUNTIME. SKELETON honesty marker.
-/

import SystemsLean.HostKernel
import SystemsLean.HostKernelReduce
import SystemsLean.TyperSoundStep
import SystemsLean.TyperSoundStepFuelLater
import SystemsLean.TyperSoundStepFuelNest
import SystemsLean.TyperSoundStepFuelKernel
import SystemsLean.TyperSoundStepFuelKernelTheorems

namespace SystemsLean.TyperSoundStepFuelKernelLit

open SystemsLean.HostTerm
open SystemsLean.HostKernel
open SystemsLean.HostKernelReduce
open SystemsLean.TyperSoundStep
open SystemsLean.TyperSoundStepFuelLater
open SystemsLean.TyperSoundStepFuelNest
open SystemsLean.TyperSoundStepFuelKernel
open SystemsLean.TyperSoundStepFuelKernelTheorems

def occupancy : Nat := 49
def slakeOwnsPackageTypecheck : Bool := false
def irisLeanRequired : Bool := false
def systemsLeanReadyForUse : Bool := false
def laterCommandFuelMonotonicityProved : Bool := false

theorem later_command_fuel_monotonicity_unproved :
    laterCommandFuelMonotonicityProved = false :=
  rfl

/-- Non-panic name already in env. Later var and const use this. -/
def kEnv : Env :=
  [("k", HostType.nat)]

def kEnvState : EnvState :=
  { env := kEnv, defs := [], ss := [] }

def pairEnvState : EnvState :=
  { env := [], defs := [], ss := pairStructs }

def laterVar : Term :=
  Term.var (n "k")

def laterConst : Term :=
  Term.const (n "k")

def laterDecideEqNat : Term :=
  Term.decideEq (Term.litNat 0) (Term.litNat 0)

def laterLitNatCheckModule : Module :=
  SystemsLean.TyperSoundStepFuelLater.laterLitNatCheckModule

def laterLitStringCheckModule : Module :=
  {
    name := n "LaterLitStringCheck"
    commands := [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.litString "") HostType.string
    ]
  }

def laterLitBoolCheckModule : Module :=
  {
    name := n "LaterLitBoolCheck"
    commands := [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.litBool true) HostType.bool
    ]
  }

def laterVarCheckModule : Module :=
  {
    name := n "LaterVarCheck"
    commands := [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterVar HostType.nat
    ]
  }

def laterConstCheckModule : Module :=
  {
    name := n "LaterConstCheck"
    commands := [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterConst HostType.nat
    ]
  }

def laterDecideEqCheckModule : Module :=
  SystemsLean.TyperSoundStepFuelKernel.laterDecideEqCheckModule

def laterStructLitCheckModule : Module :=
  SystemsLean.TyperSoundStepFuelKernel.laterStructLitCheckModule

/-- Fuel 0 rejects a well-typed String literal check. -/
theorem checkCmdN_check_litString_string_zero
    (env : Env) (defs : DefEnv) (ss : Structs) (s : String) :
    checkCmdN 0 env defs ss
        (Cmd.check (Term.litString s) HostType.string) = none :=
  rfl

/-- Fuel 0 rejects a well-typed Bool literal check. -/
theorem checkCmdN_check_litBool_bool_zero
    (env : Env) (defs : DefEnv) (ss : Structs) (b : Bool) :
    checkCmdN 0 env defs ss
        (Cmd.check (Term.litBool b) HostType.bool) = none :=
  rfl

/-- Fuel 0 rejects later var already in env. -/
theorem checkCmdN_check_var_k_zero
    (defs : DefEnv) (ss : Structs) :
    checkCmdN 0 kEnv defs ss
        (Cmd.check laterVar HostType.nat) = none :=
  rfl

/-- Fuel 1 accepts later var already in env. Leaf uses the succ frame. -/
theorem checkCmdN_check_var_k_succ
    (fuel : Nat) (defs : DefEnv) (ss : Structs) :
    checkCmdN (Nat.succ fuel) kEnv defs ss
        (Cmd.check laterVar HostType.nat) =
      some { env := kEnv, defs := defs, ss := ss } :=
  rfl

/-- Fuel 0 rejects later const already in env. -/
theorem checkCmdN_check_const_k_zero
    (defs : DefEnv) (ss : Structs) :
    checkCmdN 0 kEnv defs ss
        (Cmd.check laterConst HostType.nat) = none :=
  rfl

/-- Fuel 1 accepts later const already in env. -/
theorem checkCmdN_check_const_k_succ
    (fuel : Nat) (defs : DefEnv) (ss : Structs) :
    checkCmdN (Nat.succ fuel) kEnv defs ss
        (Cmd.check laterConst HostType.nat) =
      some { env := kEnv, defs := defs, ss := ss } :=
  rfl

theorem kernelCheckD_zero_check_litString_cons
    (env : Env) (defs : DefEnv) (ss : Structs) (s : String)
    (rest : List Cmd) :
    kernelCheckD 0 env defs ss
        (Cmd.check (Term.litString s) HostType.string :: rest) = false := by
  simp [kernelCheckD, checkCmdN_check_litString_string_zero]

theorem kernelCheckD_zero_check_litBool_cons
    (env : Env) (defs : DefEnv) (ss : Structs) (b : Bool)
    (rest : List Cmd) :
    kernelCheckD 0 env defs ss
        (Cmd.check (Term.litBool b) HostType.bool :: rest) = false := by
  simp [kernelCheckD, checkCmdN_check_litBool_bool_zero]

theorem kernelCheckD_zero_check_var_cons
    (defs : DefEnv) (ss : Structs) (rest : List Cmd) :
    kernelCheckD 0 kEnv defs ss
        (Cmd.check laterVar HostType.nat :: rest) = false := by
  simp [kernelCheckD, checkCmdN_check_var_k_zero]

theorem kernelCheckD_zero_check_const_cons
    (defs : DefEnv) (ss : Structs) (rest : List Cmd) :
    kernelCheckD 0 kEnv defs ss
        (Cmd.check laterConst HostType.nat :: rest) = false := by
  simp [kernelCheckD, checkCmdN_check_const_k_zero]

/-- Remaining fuel 0 after a dummy import rejects a later String check. -/
theorem kernelCheckD_one_later_litString_false
    (env : Env) (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ 0) env defs ss [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.litString "") HostType.string
    ] = false := by
  rw [kernelCheckD_dummy_import_cons]
  exact kernelCheckD_zero_check_litString_cons env defs ss "" []

theorem kernelCheckD_one_later_litBool_false
    (env : Env) (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ 0) env defs ss [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.litBool true) HostType.bool
    ] = false := by
  rw [kernelCheckD_dummy_import_cons]
  exact kernelCheckD_zero_check_litBool_cons env defs ss true []

theorem kernelCheckD_one_later_var_false
    (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ 0) kEnv defs ss [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterVar HostType.nat
    ] = false := by
  rw [kernelCheckD_dummy_import_cons]
  exact kernelCheckD_zero_check_var_cons defs ss []

theorem kernelCheckD_one_later_const_false
    (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ 0) kEnv defs ss [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterConst HostType.nat
    ] = false := by
  rw [kernelCheckD_dummy_import_cons]
  exact kernelCheckD_zero_check_const_cons defs ss []

/-- Dest still uses kernelFuel on that later String check. -/
theorem dest_checkCmdN_later_litString_kernelFuel
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN kernelFuel env defs ss
        (Cmd.check (Term.litString "") HostType.string) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

theorem dest_checkCmdN_later_litBool_kernelFuel
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN kernelFuel env defs ss
        (Cmd.check (Term.litBool true) HostType.bool) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

theorem dest_checkCmdN_later_var_kernelFuel
    (defs : DefEnv) (ss : Structs) :
    checkCmdN kernelFuel kEnv defs ss
        (Cmd.check laterVar HostType.nat) =
      some { env := kEnv, defs := defs, ss := ss } :=
  rfl

theorem dest_checkCmdN_later_const_kernelFuel
    (defs : DefEnv) (ss : Structs) :
    checkCmdN kernelFuel kEnv defs ss
        (Cmd.check laterConst HostType.nat) =
      some { env := kEnv, defs := defs, ss := ss } :=
  rfl

/-- Dest still uses kernelFuel on that later Pair structLit. -/
theorem dest_checkCmdN_structLit_kernelFuel
    (env : Env) (defs : DefEnv) :
    checkCmdN kernelFuel env defs pairStructs
        (Cmd.check (pairLit 0) (HostType.named (n "Pair"))) =
      some { env := env, defs := defs, ss := pairStructs } :=
  rfl

/-- Product remaining fuel 0 disagrees with dest kernelFuel on litString. -/
theorem later_litString_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ 0) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litString "") HostType.string
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.check (Term.litString "") HostType.string) =
        some { env := env, defs := defs, ss := ss }) :=
  And.intro
    (kernelCheckD_one_later_litString_false env defs ss)
    (dest_checkCmdN_later_litString_kernelFuel env defs ss)

theorem later_litBool_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ 0) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litBool true) HostType.bool
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.check (Term.litBool true) HostType.bool) =
        some { env := env, defs := defs, ss := ss }) :=
  And.intro
    (kernelCheckD_one_later_litBool_false env defs ss)
    (dest_checkCmdN_later_litBool_kernelFuel env defs ss)

theorem later_var_kernelCheckD_vs_dest
    (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ 0) kEnv defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterVar HostType.nat
      ] = false)
      (checkCmdN kernelFuel kEnv defs ss
          (Cmd.check laterVar HostType.nat) =
        some { env := kEnv, defs := defs, ss := ss }) :=
  And.intro
    (kernelCheckD_one_later_var_false defs ss)
    (dest_checkCmdN_later_var_kernelFuel defs ss)

theorem later_const_kernelCheckD_vs_dest
    (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ 0) kEnv defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterConst HostType.nat
      ] = false)
      (checkCmdN kernelFuel kEnv defs ss
          (Cmd.check laterConst HostType.nat) =
        some { env := kEnv, defs := defs, ss := ss }) :=
  And.intro
    (kernelCheckD_one_later_const_false defs ss)
    (dest_checkCmdN_later_const_kernelFuel defs ss)

/-- Product remaining fuel 2 disagrees with dest kernelFuel on structLit. -/
theorem later_structLit_kernelCheckD_vs_dest :
    And
      (kernelCheckD (Nat.succ (Nat.succ (Nat.succ 0))) [] [] [] [
        Cmd.structure_ (n "Pair")
          [{ name := n "x", ty := HostType.nat }] [],
        Cmd.check (pairLit 0) (HostType.named (n "Pair"))
      ] = false)
      (checkCmdN kernelFuel [] [] pairStructs
          (Cmd.check (pairLit 0) (HostType.named (n "Pair"))) =
        some { env := [], defs := [], ss := pairStructs }) :=
  And.intro
    kernelCheckD_three_later_structLit_false
    (dest_checkCmdN_structLit_kernelFuel [] [])

/-- Dest stepFn of a later String check uses kernelFuel, not remaining 0. -/
theorem dest_stepFn_later_litString :
    stepFn
        (Config.go emptyEnvState
          [Cmd.check (Term.litString "") HostType.string]) =
      Config.go emptyEnvState [] :=
  rfl

theorem dest_stepFn_later_litBool :
    stepFn
        (Config.go emptyEnvState
          [Cmd.check (Term.litBool true) HostType.bool]) =
      Config.go emptyEnvState [] :=
  rfl

theorem dest_stepFn_later_var :
    stepFn
        (Config.go kEnvState
          [Cmd.check laterVar HostType.nat]) =
      Config.go kEnvState [] :=
  rfl

theorem dest_stepFn_later_const :
    stepFn
        (Config.go kEnvState
          [Cmd.check laterConst HostType.nat]) =
      Config.go kEnvState [] :=
  rfl

theorem dest_stepFn_later_decideEq :
    stepFn
        (Config.go emptyEnvState
          [Cmd.check laterDecideEqNat HostType.bool]) =
      Config.go emptyEnvState [] :=
  rfl

theorem dest_stepFn_later_structLit :
    stepFn
        (Config.go pairEnvState
          [Cmd.check (pairLit 0) (HostType.named (n "Pair"))]) =
      Config.go pairEnvState [] :=
  rfl

/-- Product remaining 0 Faults a later String check. Dest stepFn accepts. -/
theorem later_litString_execGo_zero_vs_dest_stepFn :
    And
      (isFault
        (execGo 0 emptyEnvState
          [Cmd.check (Term.litString "") HostType.string]) = true)
      (isFault
        (stepFn
          (Config.go emptyEnvState
            [Cmd.check (Term.litString "") HostType.string])) = false) :=
  And.intro rfl rfl

theorem later_litBool_execGo_zero_vs_dest_stepFn :
    And
      (isFault
        (execGo 0 emptyEnvState
          [Cmd.check (Term.litBool true) HostType.bool]) = true)
      (isFault
        (stepFn
          (Config.go emptyEnvState
            [Cmd.check (Term.litBool true) HostType.bool])) = false) :=
  And.intro rfl rfl

theorem later_var_execGo_zero_vs_dest_stepFn :
    And
      (isFault
        (execGo 0 kEnvState
          [Cmd.check laterVar HostType.nat]) = true)
      (isFault
        (stepFn
          (Config.go kEnvState
            [Cmd.check laterVar HostType.nat])) = false) :=
  And.intro rfl rfl

theorem later_const_execGo_zero_vs_dest_stepFn :
    And
      (isFault
        (execGo 0 kEnvState
          [Cmd.check laterConst HostType.nat]) = true)
      (isFault
        (stepFn
          (Config.go kEnvState
            [Cmd.check laterConst HostType.nat])) = false) :=
  And.intro rfl rfl

theorem later_litNat_execGo_zero_vs_dest_stepFn :
    And
      (isFault
        (execGo 0 emptyEnvState
          [Cmd.check (Term.litNat 0) HostType.nat]) = true)
      (isFault
        (stepFn
          (Config.go emptyEnvState
            [Cmd.check (Term.litNat 0) HostType.nat])) = false) :=
  And.intro rfl rfl

/-- Product remaining 1 Faults a later decideEq. Dest stepFn accepts. -/
theorem later_decideEq_execGo_one_vs_dest_stepFn :
    And
      (isFault
        (execGo (Nat.succ 0) emptyEnvState
          [Cmd.check laterDecideEqNat HostType.bool]) = true)
      (isFault
        (stepFn
          (Config.go emptyEnvState
            [Cmd.check laterDecideEqNat HostType.bool])) = false) :=
  And.intro rfl rfl

/-- Product remaining 2 Faults a later structLit. Dest stepFn accepts. -/
theorem later_structLit_execGo_two_vs_dest_stepFn :
    And
      (isFault
        (execGo (Nat.succ (Nat.succ 0)) pairEnvState
          [Cmd.check (pairLit 0) (HostType.named (n "Pair"))]) = true)
      (isFault
        (stepFn
          (Config.go pairEnvState
            [Cmd.check (pairLit 0) (HostType.named (n "Pair"))])) =
          false) :=
  And.intro rfl rfl

theorem later_litString_stepCheckD_true :
    stepCheckD emptyEnvState [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.litString "") HostType.string
    ] = true :=
  rfl

theorem later_litBool_stepCheckD_true :
    stepCheckD emptyEnvState [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.litBool true) HostType.bool
    ] = true :=
  rfl

theorem later_var_stepCheckD_true :
    stepCheckD kEnvState [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterVar HostType.nat
    ] = true :=
  rfl

theorem later_const_stepCheckD_true :
    stepCheckD kEnvState [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterConst HostType.nat
    ] = true :=
  rfl

theorem later_decideEq_stepCheckD_true :
    stepCheckD emptyEnvState [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterDecideEqNat HostType.bool
    ] = true :=
  rfl

theorem later_structLit_stepCheckD_true :
    stepCheckD emptyEnvState [
      Cmd.structure_ (n "Pair")
        [{ name := n "x", ty := HostType.nat }] [],
      Cmd.check (pairLit 0) (HostType.named (n "Pair"))
    ] = true :=
  rfl

theorem later_litString_kernelCheckD_vs_stepCheckD :
    And
      (kernelCheckD (Nat.succ 0) [] [] [] [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litString "") HostType.string
      ] = false)
      (stepCheckD emptyEnvState [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litString "") HostType.string
      ] = true) :=
  And.intro
    (kernelCheckD_one_later_litString_false [] [] [])
    later_litString_stepCheckD_true

theorem later_litBool_kernelCheckD_vs_stepCheckD :
    And
      (kernelCheckD (Nat.succ 0) [] [] [] [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litBool true) HostType.bool
      ] = false)
      (stepCheckD emptyEnvState [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litBool true) HostType.bool
      ] = true) :=
  And.intro
    (kernelCheckD_one_later_litBool_false [] [] [])
    later_litBool_stepCheckD_true

theorem later_var_kernelCheckD_vs_stepCheckD :
    And
      (kernelCheckD (Nat.succ 0) kEnv [] [] [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterVar HostType.nat
      ] = false)
      (stepCheckD kEnvState [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterVar HostType.nat
      ] = true) :=
  And.intro
    (kernelCheckD_one_later_var_false [] [])
    later_var_stepCheckD_true

theorem later_const_kernelCheckD_vs_stepCheckD :
    And
      (kernelCheckD (Nat.succ 0) kEnv [] [] [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterConst HostType.nat
      ] = false)
      (stepCheckD kEnvState [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterConst HostType.nat
      ] = true) :=
  And.intro
    (kernelCheckD_one_later_const_false [] [])
    later_const_stepCheckD_true

theorem later_decideEq_kernelCheckD_vs_stepCheckD :
    And
      (kernelCheckD (Nat.succ (Nat.succ 0)) [] [] [] [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterDecideEqNat HostType.bool
      ] = false)
      (stepCheckD emptyEnvState [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterDecideEqNat HostType.bool
      ] = true) :=
  And.intro
    (kernelCheckD_two_later_decideEq_false [] [] [])
    later_decideEq_stepCheckD_true

theorem later_structLit_kernelCheckD_vs_stepCheckD :
    And
      (kernelCheckD (Nat.succ (Nat.succ (Nat.succ 0))) [] [] [] [
        Cmd.structure_ (n "Pair")
          [{ name := n "x", ty := HostType.nat }] [],
        Cmd.check (pairLit 0) (HostType.named (n "Pair"))
      ] = false)
      (stepCheckD emptyEnvState [
        Cmd.structure_ (n "Pair")
          [{ name := n "x", ty := HostType.nat }] [],
        Cmd.check (pairLit 0) (HostType.named (n "Pair"))
      ] = true) :=
  And.intro
    kernelCheckD_three_later_structLit_false
    later_structLit_stepCheckD_true

/-- Dest C still uses kernelFuel. Later-command fuel monotonicity
    remains unproved. Dest C is Quant write set. -/
theorem dest_c_blocker_and_later_litNat_kernelCheckD_vs_dest :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ 0) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.litNat 0) HostType.nat
        ] = false)
        (checkCmdN kernelFuel [] [] []
            (Cmd.check (Term.litNat 0) HostType.nat) =
          some { env := [], defs := [], ss := [] })) :=
  And.intro later_command_fuel_monotonicity_unproved
    (later_lit_check_kernelCheckD_vs_dest [] [] [])

theorem dest_c_blocker_and_later_litNat_execGo_vs_dest_stepFn :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (isFault
          (execGo 0 emptyEnvState
            [Cmd.check (Term.litNat 0) HostType.nat]) = true)
        (isFault
          (stepFn
            (Config.go emptyEnvState
              [Cmd.check (Term.litNat 0) HostType.nat])) = false)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_litNat_execGo_zero_vs_dest_stepFn

theorem dest_c_blocker_and_later_litNat_kernelCheckD_vs_stepCheckD :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ 0) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.litNat 0) HostType.nat
        ] = false)
        (stepCheckD emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.litNat 0) HostType.nat
        ] = true)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_lit_kernelCheckD_vs_stepCheckD

theorem dest_c_blocker_and_later_litString_kernelCheckD_vs_dest :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ 0) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.litString "") HostType.string
        ] = false)
        (checkCmdN kernelFuel [] [] []
            (Cmd.check (Term.litString "") HostType.string) =
          some { env := [], defs := [], ss := [] })) :=
  And.intro later_command_fuel_monotonicity_unproved
    (later_litString_kernelCheckD_vs_dest [] [] [])

theorem dest_c_blocker_and_later_litString_execGo_vs_dest_stepFn :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (isFault
          (execGo 0 emptyEnvState
            [Cmd.check (Term.litString "") HostType.string]) = true)
        (isFault
          (stepFn
            (Config.go emptyEnvState
              [Cmd.check (Term.litString "") HostType.string])) = false)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_litString_execGo_zero_vs_dest_stepFn

theorem dest_c_blocker_and_later_litString_kernelCheckD_vs_stepCheckD :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ 0) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.litString "") HostType.string
        ] = false)
        (stepCheckD emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.litString "") HostType.string
        ] = true)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_litString_kernelCheckD_vs_stepCheckD

theorem dest_c_blocker_and_later_litBool_kernelCheckD_vs_dest :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ 0) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.litBool true) HostType.bool
        ] = false)
        (checkCmdN kernelFuel [] [] []
            (Cmd.check (Term.litBool true) HostType.bool) =
          some { env := [], defs := [], ss := [] })) :=
  And.intro later_command_fuel_monotonicity_unproved
    (later_litBool_kernelCheckD_vs_dest [] [] [])

theorem dest_c_blocker_and_later_litBool_execGo_vs_dest_stepFn :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (isFault
          (execGo 0 emptyEnvState
            [Cmd.check (Term.litBool true) HostType.bool]) = true)
        (isFault
          (stepFn
            (Config.go emptyEnvState
              [Cmd.check (Term.litBool true) HostType.bool])) = false)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_litBool_execGo_zero_vs_dest_stepFn

theorem dest_c_blocker_and_later_litBool_kernelCheckD_vs_stepCheckD :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ 0) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.litBool true) HostType.bool
        ] = false)
        (stepCheckD emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.litBool true) HostType.bool
        ] = true)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_litBool_kernelCheckD_vs_stepCheckD

theorem dest_c_blocker_and_later_var_kernelCheckD_vs_dest :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ 0) kEnv [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterVar HostType.nat
        ] = false)
        (checkCmdN kernelFuel kEnv [] []
            (Cmd.check laterVar HostType.nat) =
          some { env := kEnv, defs := [], ss := [] })) :=
  And.intro later_command_fuel_monotonicity_unproved
    (later_var_kernelCheckD_vs_dest [] [])

theorem dest_c_blocker_and_later_var_execGo_vs_dest_stepFn :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (isFault
          (execGo 0 kEnvState
            [Cmd.check laterVar HostType.nat]) = true)
        (isFault
          (stepFn
            (Config.go kEnvState
              [Cmd.check laterVar HostType.nat])) = false)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_var_execGo_zero_vs_dest_stepFn

theorem dest_c_blocker_and_later_var_kernelCheckD_vs_stepCheckD :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ 0) kEnv [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterVar HostType.nat
        ] = false)
        (stepCheckD kEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterVar HostType.nat
        ] = true)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_var_kernelCheckD_vs_stepCheckD

theorem dest_c_blocker_and_later_const_kernelCheckD_vs_dest :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ 0) kEnv [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterConst HostType.nat
        ] = false)
        (checkCmdN kernelFuel kEnv [] []
            (Cmd.check laterConst HostType.nat) =
          some { env := kEnv, defs := [], ss := [] })) :=
  And.intro later_command_fuel_monotonicity_unproved
    (later_const_kernelCheckD_vs_dest [] [])

theorem dest_c_blocker_and_later_const_execGo_vs_dest_stepFn :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (isFault
          (execGo 0 kEnvState
            [Cmd.check laterConst HostType.nat]) = true)
        (isFault
          (stepFn
            (Config.go kEnvState
              [Cmd.check laterConst HostType.nat])) = false)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_const_execGo_zero_vs_dest_stepFn

theorem dest_c_blocker_and_later_const_kernelCheckD_vs_stepCheckD :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ 0) kEnv [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterConst HostType.nat
        ] = false)
        (stepCheckD kEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterConst HostType.nat
        ] = true)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_const_kernelCheckD_vs_stepCheckD

theorem dest_c_blocker_and_later_decideEq_kernelCheckD_vs_dest :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ 0)) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterDecideEqNat HostType.bool
        ] = false)
        (checkCmdN kernelFuel [] [] []
            (Cmd.check laterDecideEqNat HostType.bool) =
          some { env := [], defs := [], ss := [] })) :=
  And.intro later_command_fuel_monotonicity_unproved
    (later_decideEq_kernelCheckD_vs_dest [] [] [])

theorem dest_c_blocker_and_later_decideEq_execGo_vs_dest_stepFn :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (isFault
          (execGo (Nat.succ 0) emptyEnvState
            [Cmd.check laterDecideEqNat HostType.bool]) = true)
        (isFault
          (stepFn
            (Config.go emptyEnvState
              [Cmd.check laterDecideEqNat HostType.bool])) = false)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_decideEq_execGo_one_vs_dest_stepFn

theorem dest_c_blocker_and_later_decideEq_kernelCheckD_vs_stepCheckD :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ 0)) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterDecideEqNat HostType.bool
        ] = false)
        (stepCheckD emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterDecideEqNat HostType.bool
        ] = true)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_decideEq_kernelCheckD_vs_stepCheckD

theorem dest_c_blocker_and_later_structLit_kernelCheckD_vs_dest :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ (Nat.succ 0))) [] [] [] [
          Cmd.structure_ (n "Pair")
            [{ name := n "x", ty := HostType.nat }] [],
          Cmd.check (pairLit 0) (HostType.named (n "Pair"))
        ] = false)
        (checkCmdN kernelFuel [] [] pairStructs
            (Cmd.check (pairLit 0) (HostType.named (n "Pair"))) =
          some { env := [], defs := [], ss := pairStructs })) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_structLit_kernelCheckD_vs_dest

theorem dest_c_blocker_and_later_structLit_execGo_vs_dest_stepFn :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (isFault
          (execGo (Nat.succ (Nat.succ 0)) pairEnvState
            [Cmd.check (pairLit 0) (HostType.named (n "Pair"))]) = true)
        (isFault
          (stepFn
            (Config.go pairEnvState
              [Cmd.check (pairLit 0) (HostType.named (n "Pair"))])) =
            false)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_structLit_execGo_two_vs_dest_stepFn

theorem dest_c_blocker_and_later_structLit_kernelCheckD_vs_stepCheckD :
    And (laterCommandFuelMonotonicityProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ (Nat.succ 0))) [] [] [] [
          Cmd.structure_ (n "Pair")
            [{ name := n "x", ty := HostType.nat }] [],
          Cmd.check (pairLit 0) (HostType.named (n "Pair"))
        ] = false)
        (stepCheckD emptyEnvState [
          Cmd.structure_ (n "Pair")
            [{ name := n "x", ty := HostType.nat }] [],
          Cmd.check (pairLit 0) (HostType.named (n "Pair"))
        ] = true)) :=
  And.intro later_command_fuel_monotonicity_unproved
    later_structLit_kernelCheckD_vs_stepCheckD

theorem later_litString_well_formed :
    isWellFormed laterLitStringCheckModule = true := by
  native_decide

theorem later_litString_kernelCheck :
    kernelCheck laterLitStringCheckModule = true := by
  native_decide

theorem later_litString_dest_accepts :
    stepTyperAccepts laterLitStringCheckModule = true := by
  native_decide

theorem later_litString_dest_not_fault :
    Not (reachesFaultStep laterLitStringCheckModule) :=
  typerSoundStep laterLitStringCheckModule later_litString_dest_accepts

theorem later_litBool_well_formed :
    isWellFormed laterLitBoolCheckModule = true := by
  native_decide

theorem later_litBool_kernelCheck :
    kernelCheck laterLitBoolCheckModule = true := by
  native_decide

theorem later_litBool_dest_accepts :
    stepTyperAccepts laterLitBoolCheckModule = true := by
  native_decide

theorem later_litBool_dest_not_fault :
    Not (reachesFaultStep laterLitBoolCheckModule) :=
  typerSoundStep laterLitBoolCheckModule later_litBool_dest_accepts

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

end SystemsLean.TyperSoundStepFuelKernelLit
