/-
  kernelCheckD remaining-fuel lemmas versus dest kernelFuel.
  Product Typer.lean does not import this module.
  Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  Clause 3.21, Clause 3.22, Clause 4.5 item 10, Clause 6.4 item 8.
  This file does not restate the specification encoding.
  HostKernel.Step is imported. HostKernel is not rewritten.
  Nested infer lemmas live in TyperSoundStepFuelNest. Leaf Nat
  checks live in TyperSoundStepFuelLater. kernelCheckD remaining-fuel
  theorems continue in TyperSoundStepFuelKernelTheorems.
  kernelCheckD decreases fuel after each accepted command. Dest
  stepFn uses kernelFuel on every command. That disagreement is why
  later-command fuel monotonicity remains unproved. iris-lean is not
  a dependency.
  No sorry.
  SPDX: Unlicense
  UNIT_SURFACE host surface. RUNTIME-FS. Module: SystemsLean.TyperSoundStepFuelKernel
  not freestanding C. EDGE-RUNTIME. SKELETON honesty marker.
-/

import SystemsLean.HostKernel
import SystemsLean.HostKernelReduce
import SystemsLean.TyperSoundStep
import SystemsLean.TyperSoundStepFuelLater
import SystemsLean.TyperSoundStepFuelNest

namespace SystemsLean.TyperSoundStepFuelKernel

open SystemsLean.HostTerm
open SystemsLean.HostKernel
open SystemsLean.HostKernelReduce
open SystemsLean.TyperSoundStep
open SystemsLean.TyperSoundStepFuelLater
open SystemsLean.TyperSoundStepFuelNest

def occupancy : Nat := 49
def slakeOwnsPackageTypecheck : Bool := false
def irisLeanRequired : Bool := false
def systemsLeanReadyForUse : Bool := false

/-- Later-command fuel monotonicity remains. Not claimed proved. -/
def laterCommandFuelMonotonicityProved : Bool := false

/-- kernelCheckD is well-founded on fuel. The nil equation is not rfl. -/
theorem kernelCheckD_nil
    (fuel : Nat) (env : Env) (defs : DefEnv) (ss : Structs) :
    kernelCheckD fuel env defs ss [] = true := by
  simp [kernelCheckD]

/-- Dummy import does not read fuel. Remaining fuel still decreases. -/
theorem checkCmdN_dummy_import
    (fuel : Nat) (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN fuel env defs ss (Cmd.importModule (n "Dummy")) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

theorem kernelCheckD_dummy_import_cons
    (fuel : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (rest : List Cmd) :
    kernelCheckD (Nat.succ fuel) env defs ss
        (Cmd.importModule (n "Dummy") :: rest) =
      kernelCheckD fuel env defs ss rest := by
  simp [kernelCheckD, checkCmdN_dummy_import]

/-- Fuel 0 after a dummy import is false even when rest is empty. -/
theorem kernelCheckD_zero_dummy_import_cons
    (env : Env) (defs : DefEnv) (ss : Structs) (rest : List Cmd) :
    kernelCheckD 0 env defs ss
        (Cmd.importModule (n "Dummy") :: rest) = false := by
  simp [kernelCheckD, checkCmdN_dummy_import]

theorem kernelCheckD_zero_check_litNat_cons
    (env : Env) (defs : DefEnv) (ss : Structs) (k : Nat)
    (rest : List Cmd) :
    kernelCheckD 0 env defs ss
        (Cmd.check (Term.litNat k) HostType.nat :: rest) = false := by
  simp [kernelCheckD, checkCmdN_check_litNat_nat_zero]

/-- Remaining fuel 0 after a dummy import rejects a later Nat check. -/
theorem kernelCheckD_one_later_lit_check_false
    (env : Env) (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ 0) env defs ss [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.litNat 0) HostType.nat
    ] = false := by
  rw [kernelCheckD_dummy_import_cons]
  exact kernelCheckD_zero_check_litNat_cons env defs ss 0 []

/-- Dest still uses kernelFuel on that later Nat check. -/
theorem dest_checkCmdN_later_lit_check_kernelFuel
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN kernelFuel env defs ss
        (Cmd.check (Term.litNat 0) HostType.nat) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

/-- Product remaining fuel 0 disagrees with dest kernelFuel. -/
theorem later_lit_check_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ 0) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litNat 0) HostType.nat
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.check (Term.litNat 0) HostType.nat) =
        some { env := env, defs := defs, ss := ss }) :=
  And.intro
    (kernelCheckD_one_later_lit_check_false env defs ss)
    (dest_checkCmdN_later_lit_check_kernelFuel env defs ss)

/-- Remaining fuel 1 after a dummy import rejects some_ of a Nat. -/
theorem kernelCheckD_two_later_some_check_false
    (env : Env) (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ (Nat.succ 0)) env defs ss [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.some_ (Term.litNat 0))
        (HostType.option HostType.nat)
    ] = false := by
  rw [kernelCheckD_dummy_import_cons]
  simp [kernelCheckD, checkCmdN_check_some_litNat_fuel_one]

theorem dest_checkCmdN_some_litNat_kernelFuel
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN kernelFuel env defs ss
        (Cmd.check (Term.some_ (Term.litNat 0))
          (HostType.option HostType.nat)) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

/-- Nested some_ at remaining fuel 1 disagrees with dest kernelFuel. -/
theorem later_some_check_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ (Nat.succ 0)) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.some_ (Term.litNat 0))
          (HostType.option HostType.nat)
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.check (Term.some_ (Term.litNat 0))
            (HostType.option HostType.nat)) =
        some { env := env, defs := defs, ss := ss }) :=
  And.intro
    (kernelCheckD_two_later_some_check_false env defs ss)
    (dest_checkCmdN_some_litNat_kernelFuel env defs ss)

/-- Remaining fuel 2 after a Pair structure still fails a one-field structLit. -/
theorem checkCmdN_pair_structure
    (fuel : Nat) :
    checkCmdN fuel [] [] []
        (Cmd.structure_ (n "Pair")
          [{ name := n "x", ty := HostType.nat }] []) =
      some { env := [], defs := [], ss := pairStructs } :=
  rfl

theorem checkCmdN_check_structLit_pair_fuel_two :
    checkCmdN (Nat.succ (Nat.succ 0)) [] [] pairStructs
        (Cmd.check (pairLit 0) (HostType.named (n "Pair"))) = none :=
  rfl

theorem kernelCheckD_three_later_structLit_false :
    kernelCheckD (Nat.succ (Nat.succ (Nat.succ 0))) [] [] [] [
      Cmd.structure_ (n "Pair")
        [{ name := n "x", ty := HostType.nat }] [],
      Cmd.check (pairLit 0) (HostType.named (n "Pair"))
    ] = false := by
  simp [kernelCheckD, checkCmdN_pair_structure,
    checkCmdN_check_structLit_pair_fuel_two]

def laterSomeLitNatCheckModule : Module :=
  {
    name := n "LaterSomeLitNatCheck"
    commands := [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.some_ (Term.litNat 0))
        (HostType.option HostType.nat)
    ]
  }

def laterDecideEqCheckModule : Module :=
  {
    name := n "LaterDecideEqCheck"
    commands := [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.decideEq (Term.litNat 0) (Term.litNat 0))
        HostType.bool
    ]
  }

def laterStructLitCheckModule : Module :=
  {
    name := n "LaterStructLitCheck"
    commands := [
      Cmd.structure_ (n "Pair")
        [{ name := n "x", ty := HostType.nat }] [],
      Cmd.check (pairLit 0) (HostType.named (n "Pair"))
    ]
  }

theorem later_some_lit_nat_check_well_formed :
    isWellFormed laterSomeLitNatCheckModule = true := by
  native_decide

/-- kernelFuel is 64. Remaining 63 is enough for some_ of a Nat. -/
theorem later_some_lit_nat_check_kernelCheck :
    kernelCheck laterSomeLitNatCheckModule = true := by
  native_decide

theorem later_some_lit_nat_check_dest_accepts :
    stepTyperAccepts laterSomeLitNatCheckModule = true := by
  native_decide

theorem later_some_lit_nat_check_dest_not_fault :
    Not (reachesFaultStep laterSomeLitNatCheckModule) :=
  typerSoundStep laterSomeLitNatCheckModule
    later_some_lit_nat_check_dest_accepts

theorem later_decideEq_check_well_formed :
    isWellFormed laterDecideEqCheckModule = true := by
  native_decide

theorem later_decideEq_check_kernelCheck :
    kernelCheck laterDecideEqCheckModule = true := by
  native_decide

theorem later_decideEq_check_dest_accepts :
    stepTyperAccepts laterDecideEqCheckModule = true := by
  native_decide

theorem later_structLit_check_well_formed :
    isWellFormed laterStructLitCheckModule = true := by
  native_decide

/-- kernelFuel remaining 63 is enough for a one-field Pair literal. -/
theorem later_structLit_check_kernelCheck :
    kernelCheck laterStructLitCheckModule = true := by
  native_decide

theorem later_structLit_check_dest_accepts :
    stepTyperAccepts laterStructLitCheckModule = true := by
  native_decide

theorem later_structLit_check_dest_not_fault :
    Not (reachesFaultStep laterStructLitCheckModule) :=
  typerSoundStep laterStructLitCheckModule
    later_structLit_check_dest_accepts

/-- Dest stepFn of a later Nat check uses kernelFuel, not remaining 0. -/
theorem dest_stepFn_later_lit_check :
    stepFn
        (Config.go emptyEnvState
          [Cmd.check (Term.litNat 0) HostType.nat]) =
      Config.go emptyEnvState [] :=
  rfl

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

end SystemsLean.TyperSoundStepFuelKernel
