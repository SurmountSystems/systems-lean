/-
  kernelCheckD remaining-fuel theorems versus dest stepFn kernelFuel.
  Product Typer.lean imports this module.
  Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  Clause 3.21, Clause 3.22, Clause 4.5 item 10, Clause 6.4 item 8.
  This file does not restate the specification encoding.
  HostKernel.Step is imported. HostKernel is not rewritten.
  kernelCheckD remaining fuel decreases after each accepted command.
  Dest stepFn uses kernelFuel on every command. Dest C
  slake_HostKernel_stepFn is the same. Dest C is Quant write set.
  That disagreement is why later-command fuel monotonicity remains
  unproved. iris-lean is not a dependency. No sorry.
  SPDX: Unlicense
  UNIT_SURFACE host surface. RUNTIME-FS. Module:
  SystemsLean.TyperSoundStepFuelKernelTheorems
  not freestanding C. EDGE-RUNTIME. SKELETON honesty marker.
-/

import SystemsLean.HostKernel
import SystemsLean.HostKernelReduce
import SystemsLean.TyperSoundStep
import SystemsLean.TyperSoundStepFuelLater
import SystemsLean.TyperSoundStepFuelNest
import SystemsLean.TyperSoundStepFuelKernel

namespace SystemsLean.TyperSoundStepFuelKernelTheorems

open SystemsLean.HostTerm
open SystemsLean.HostKernel
open SystemsLean.HostKernelReduce
open SystemsLean.TyperSoundStep
open SystemsLean.TyperSoundStepFuelLater
open SystemsLean.TyperSoundStepFuelNest
open SystemsLean.TyperSoundStepFuelKernel

def occupancy : Nat := 49
def slakeOwnsPackageTypecheck : Bool := false
def irisLeanRequired : Bool := false
def systemsLeanReadyForUse : Bool := false

/-- Later-command fuel monotonicity remains. Dest stepFn still uses
    kernelFuel on every command. Not claimed proved. -/
def laterCommandFuelMonotonicityProved : Bool := false

/-- Product remaining fuel 0 rejects every later command. -/
theorem kernelCheckD_zero_cons
    (env : Env) (defs : DefEnv) (ss : Structs)
    (c : Cmd) (rest : List Cmd) :
    kernelCheckD 0 env defs ss (c :: rest) = false := by
  cases h : checkCmdN 0 env defs ss c with
  | none => simp [kernelCheckD, h]
  | some st => simp [kernelCheckD, h]

/-- Product remaining fuel decreases after an accepted command. -/
theorem kernelCheckD_cons_succ
    (fuel : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (c : Cmd) (rest : List Cmd) (st : EnvState)
    (h : checkCmdN (Nat.succ fuel) env defs ss c = some st) :
    kernelCheckD (Nat.succ fuel) env defs ss (c :: rest) =
      kernelCheckD fuel st.env st.defs st.ss rest := by
  simp [kernelCheckD, h]

/-- Product execGo remaining fuel 0 Faults every later command. -/
theorem execGo_zero_cons_is_fault
    (st : EnvState) (c : Cmd) (rest : List Cmd) :
    isFault (execGo 0 st (c :: rest)) = true := by
  have eq := execGo_isFault_eq 0 st (c :: rest)
  have k := kernelCheckD_zero_cons st.env st.defs st.ss c rest
  simp [k] at eq
  exact eq

/-- Dest stepFn of a later command uses kernelFuel, not remaining 0.
    Twin of dest C slake_HostKernel_stepFn. Dest C is Quant write set. -/
theorem dest_stepFn_go_cons_uses_kernelFuel
    (st : EnvState) (c : Cmd) (rest : List Cmd) :
    stepFn (Config.go st (c :: rest)) =
      match checkCmdN kernelFuel st.env st.defs st.ss c with
      | none => Config.fault Fault.illegal
      | some st2 =>
        if evalInStep st2.defs c then
          Config.go st2 rest
        else
          Config.fault Fault.illegal :=
  rfl

/-- Dest dummy import uses kernelFuel and does not consume remaining fuel. -/
theorem dest_stepFn_dummy_import :
    stepFn
        (Config.go emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.litNat 0) HostType.nat
        ]) =
      Config.go emptyEnvState
        [Cmd.check (Term.litNat 0) HostType.nat] :=
  rfl

/-- Second dest command still uses kernelFuel, not remaining 0. -/
theorem dest_stepFn_after_dummy_still_kernelFuel :
    stepFn
        (Config.go emptyEnvState
          [Cmd.check (Term.litNat 0) HostType.nat]) =
      Config.go emptyEnvState [] :=
  dest_stepFn_later_lit_check

/-- Two dest steps of dummy then Nat check stay Go. Remaining 0 Faults. -/
theorem dest_execStepN_dummy_then_lit_go :
    execStepN 2
        (Config.go emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.litNat 0) HostType.nat
        ]) =
      Config.go emptyEnvState [] :=
  rfl

/-- Dest walk of dummy then Nat check uses kernelFuel on both commands. -/
theorem later_lit_stepCheckD_true :
    stepCheckD emptyEnvState [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.litNat 0) HostType.nat
    ] = true :=
  rfl

/-- Product remaining 0 Faults a later Nat check. Dest stepFn accepts. -/
theorem later_lit_execGo_zero_vs_dest_stepFn :
    And
      (isFault
        (execGo 0 emptyEnvState
          [Cmd.check (Term.litNat 0) HostType.nat]) = true)
      (isFault
        (stepFn
          (Config.go emptyEnvState
            [Cmd.check (Term.litNat 0) HostType.nat])) = false) :=
  And.intro
    (execGo_zero_cons_is_fault emptyEnvState
      (Cmd.check (Term.litNat 0) HostType.nat) [])
    (by
      have h := dest_stepFn_later_lit_check
      simp [h, isFault])

/-- Product remaining-fuel walk disagrees with dest kernelFuel walk. -/
theorem later_lit_kernelCheckD_vs_stepCheckD :
    And
      (kernelCheckD (Nat.succ 0) [] [] [] [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litNat 0) HostType.nat
      ] = false)
      (stepCheckD emptyEnvState [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litNat 0) HostType.nat
      ] = true) :=
  And.intro
    (kernelCheckD_one_later_lit_check_false [] [] [])
    later_lit_stepCheckD_true

/-- Remaining fuel 1 after a dummy import rejects a Nat-literal def. -/
theorem kernelCheckD_two_later_def_nat_false
    (env : Env) (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ (Nat.succ 0)) env defs ss [
      Cmd.importModule (n "Dummy"),
      Cmd.def_ (n "k") (some HostType.nat) (Term.litNat 0)
    ] = false := by
  rw [kernelCheckD_dummy_import_cons]
  simp [kernelCheckD, checkCmdN_def_nat_litNat_one]

/-- Dest still uses kernelFuel on that later Nat-literal def. -/
theorem dest_checkCmdN_def_nat_kernelFuel
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN kernelFuel env defs ss
        (Cmd.def_ (n "k") (some HostType.nat) (Term.litNat 0)) =
      some {
        env := ("k", HostType.nat) :: env
        defs :=
          consDef "k" (defBinder (Term.litNat 0)) (Term.litNat 0) defs
        ss := ss
      } :=
  rfl

/-- Product remaining fuel 1 disagrees with dest kernelFuel on def_. -/
theorem later_def_nat_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ (Nat.succ 0)) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.def_ (n "k") (some HostType.nat) (Term.litNat 0)
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.def_ (n "k") (some HostType.nat) (Term.litNat 0)) =
        some {
          env := ("k", HostType.nat) :: env
          defs :=
            consDef "k" (defBinder (Term.litNat 0)) (Term.litNat 0) defs
          ss := ss
        }) :=
  And.intro
    (kernelCheckD_two_later_def_nat_false env defs ss)
    (dest_checkCmdN_def_nat_kernelFuel env defs ss)

/-- Remaining fuel 1 after a dummy import rejects decideEq of two Nats. -/
theorem kernelCheckD_two_later_decideEq_false
    (env : Env) (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ (Nat.succ 0)) env defs ss [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.decideEq (Term.litNat 0) (Term.litNat 0))
        HostType.bool
    ] = false := by
  rw [kernelCheckD_dummy_import_cons]
  simp [kernelCheckD, checkCmdN_check_decideEq_litNat_fuel_one]

theorem dest_checkCmdN_decideEq_kernelFuel
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN kernelFuel env defs ss
        (Cmd.check (Term.decideEq (Term.litNat 0) (Term.litNat 0))
          HostType.bool) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

theorem later_decideEq_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ (Nat.succ 0)) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.decideEq (Term.litNat 0) (Term.litNat 0))
          HostType.bool
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.check (Term.decideEq (Term.litNat 0) (Term.litNat 0))
            HostType.bool) =
        some { env := env, defs := defs, ss := ss }) :=
  And.intro
    (kernelCheckD_two_later_decideEq_false env defs ss)
    (dest_checkCmdN_decideEq_kernelFuel env defs ss)

/-- Fuel 2 is not enough for isSome of some_ of a Nat. -/
theorem checkCmdN_check_isSome_some_litNat_fuel_two
    (env : Env) (defs : DefEnv) (ss : Structs) (k : Nat) :
    checkCmdN (Nat.succ (Nat.succ 0)) env defs ss
        (Cmd.check
          (Term.app (Term.const (n "isSome")) (Term.some_ (Term.litNat k)))
          HostType.bool) = none :=
  rfl

/-- Remaining fuel 2 after a dummy import rejects isSome of some_ Nat. -/
theorem kernelCheckD_three_later_isSome_false
    (env : Env) (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ (Nat.succ (Nat.succ 0))) env defs ss [
      Cmd.importModule (n "Dummy"),
      Cmd.check
        (Term.app (Term.const (n "isSome")) (Term.some_ (Term.litNat 0)))
        HostType.bool
    ] = false := by
  rw [kernelCheckD_dummy_import_cons]
  simp [kernelCheckD, checkCmdN_check_isSome_some_litNat_fuel_two]

theorem dest_checkCmdN_isSome_kernelFuel
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN kernelFuel env defs ss
        (Cmd.check
          (Term.app (Term.const (n "isSome")) (Term.some_ (Term.litNat 0)))
          HostType.bool) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

theorem later_isSome_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ (Nat.succ (Nat.succ 0))) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check
          (Term.app (Term.const (n "isSome")) (Term.some_ (Term.litNat 0)))
          HostType.bool
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.check
            (Term.app (Term.const (n "isSome")) (Term.some_ (Term.litNat 0)))
            HostType.bool) =
        some { env := env, defs := defs, ss := ss }) :=
  And.intro
    (kernelCheckD_three_later_isSome_false env defs ss)
    (dest_checkCmdN_isSome_kernelFuel env defs ss)

/-- Remaining fuel 0 after two dummy imports rejects a later Nat check. -/
theorem kernelCheckD_two_dummy_then_lit_false
    (env : Env) (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ (Nat.succ 0)) env defs ss [
      Cmd.importModule (n "Dummy"),
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.litNat 0) HostType.nat
    ] = false := by
  rw [kernelCheckD_dummy_import_cons]
  rw [kernelCheckD_dummy_import_cons]
  exact kernelCheckD_zero_cons env defs ss
    (Cmd.check (Term.litNat 0) HostType.nat) []

theorem later_two_dummy_lit_stepCheckD_true :
    stepCheckD emptyEnvState [
      Cmd.importModule (n "Dummy"),
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.litNat 0) HostType.nat
    ] = true :=
  rfl

theorem later_two_dummy_lit_kernelCheckD_vs_stepCheckD :
    And
      (kernelCheckD (Nat.succ (Nat.succ 0)) [] [] [] [
        Cmd.importModule (n "Dummy"),
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litNat 0) HostType.nat
      ] = false)
      (stepCheckD emptyEnvState [
        Cmd.importModule (n "Dummy"),
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litNat 0) HostType.nat
      ] = true) :=
  And.intro
    (kernelCheckD_two_dummy_then_lit_false [] [] [])
    later_two_dummy_lit_stepCheckD_true

/-- Remaining fuel 0 after a dummy import rejects a later Nat defBind. -/
theorem kernelCheckD_one_later_defBind_false
    (env : Env) (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ 0) env defs ss [
      Cmd.importModule (n "Dummy"),
      Cmd.defBind (n "k") [] HostType.nat (Term.litNat 0)
    ] = false := by
  rw [kernelCheckD_dummy_import_cons]
  simp [kernelCheckD, checkCmdN_defBind_litNat_nat_zero]

theorem dest_checkCmdN_defBind_kernelFuel
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN kernelFuel env defs ss
        (Cmd.defBind (n "k") [] HostType.nat (Term.litNat 0)) =
      some {
        env := ("k", HostType.nat) :: env
        defs := consDef "k" (firstBinder []) (Term.litNat 0) defs
        ss := ss
      } :=
  rfl

theorem later_defBind_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ 0) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.defBind (n "k") [] HostType.nat (Term.litNat 0)
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.defBind (n "k") [] HostType.nat (Term.litNat 0)) =
        some {
          env := ("k", HostType.nat) :: env
          defs := consDef "k" (firstBinder []) (Term.litNat 0) defs
          ss := ss
        }) :=
  And.intro
    (kernelCheckD_one_later_defBind_false env defs ss)
    (dest_checkCmdN_defBind_kernelFuel env defs ss)

def laterDefNatModule : Module :=
  {
    name := n "LaterDefNat"
    commands := [
      Cmd.importModule (n "Dummy"),
      Cmd.def_ (n "k") (some HostType.nat) (Term.litNat 0)
    ]
  }

def laterTwoDummyLitModule : Module :=
  {
    name := n "LaterTwoDummyLit"
    commands := [
      Cmd.importModule (n "Dummy"),
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.litNat 0) HostType.nat
    ]
  }

def laterIsSomeCheckModule : Module :=
  {
    name := n "LaterIsSomeCheck"
    commands := [
      Cmd.importModule (n "Dummy"),
      Cmd.check
        (Term.app (Term.const (n "isSome")) (Term.some_ (Term.litNat 0)))
        HostType.bool
    ]
  }

theorem later_def_nat_well_formed :
    isWellFormed laterDefNatModule = true := by
  native_decide

theorem later_def_nat_kernelCheck :
    kernelCheck laterDefNatModule = true := by
  native_decide

theorem later_def_nat_dest_accepts :
    stepTyperAccepts laterDefNatModule = true := by
  native_decide

theorem later_def_nat_dest_not_fault :
    Not (reachesFaultStep laterDefNatModule) :=
  typerSoundStep laterDefNatModule later_def_nat_dest_accepts

theorem later_two_dummy_lit_well_formed :
    isWellFormed laterTwoDummyLitModule = true := by
  native_decide

theorem later_two_dummy_lit_kernelCheck :
    kernelCheck laterTwoDummyLitModule = true := by
  native_decide

theorem later_two_dummy_lit_dest_accepts :
    stepTyperAccepts laterTwoDummyLitModule = true := by
  native_decide

theorem later_two_dummy_lit_dest_not_fault :
    Not (reachesFaultStep laterTwoDummyLitModule) :=
  typerSoundStep laterTwoDummyLitModule later_two_dummy_lit_dest_accepts

theorem later_isSome_check_well_formed :
    isWellFormed laterIsSomeCheckModule = true := by
  native_decide

theorem later_isSome_check_kernelCheck :
    kernelCheck laterIsSomeCheckModule = true := by
  native_decide

theorem later_isSome_check_dest_accepts :
    stepTyperAccepts laterIsSomeCheckModule = true := by
  native_decide

theorem later_isSome_check_dest_not_fault :
    Not (reachesFaultStep laterIsSomeCheckModule) :=
  typerSoundStep laterIsSomeCheckModule later_isSome_check_dest_accepts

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

end SystemsLean.TyperSoundStepFuelKernelTheorems
