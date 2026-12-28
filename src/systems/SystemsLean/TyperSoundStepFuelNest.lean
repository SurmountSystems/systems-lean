/-
  Nested-term fuel lemmas for some_, decideEq, isSome, proj, match,
  ite, and structLit. Product Typer.lean imports this module.
  Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  Clause 3.21, Clause 3.22, Clause 4.5 item 10, Clause 6.4 item 8.
  This file does not restate the specification encoding.
  HostKernel.Step is imported. HostKernel is not rewritten.
  Leaf Nat checks live in TyperSoundStepFuelLater. kernelCheckD
  decrease lives in TyperSoundStepFuelKernel. Nested terms still
  read remaining fuel. Dest stepFn still uses kernelFuel on every
  command. General later-command fuel monotonicity remains unproved.
  iris-lean is not a dependency. No sorry.
  SPDX: Unlicense
  UNIT_SURFACE host surface. RUNTIME-FS. Module: SystemsLean.TyperSoundStepFuelNest
  not freestanding C. EDGE-RUNTIME. SKELETON honesty marker.
-/

import SystemsLean.HostKernel
import SystemsLean.HostKernelReduce

namespace SystemsLean.TyperSoundStepFuelNest

open SystemsLean.HostTerm
open SystemsLean.HostKernel
open SystemsLean.HostKernelReduce

def occupancy : Nat := 49
def slakeOwnsPackageTypecheck : Bool := false
def irisLeanRequired : Bool := false
def systemsLeanReadyForUse : Bool := false

/-- Later-command fuel monotonicity remains. Not claimed proved. -/
def laterCommandFuelMonotonicityProved : Bool := false

/-- Fuel 1 is not enough for some_ of a Nat literal. Inner infer is 0. -/
theorem inferTermN_some_litNat_fuel_one
    (env : Env) (defs : DefEnv) (ss : Structs)
    (expected : Option HostType) (k : Nat) :
    inferTermN (Nat.succ 0) env defs ss expected
        (Term.some_ (Term.litNat k)) = none :=
  rfl

theorem inferTermN_some_litNat_succ_succ
    (fuel : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (expected : Option HostType) (k : Nat) :
    inferTermN (Nat.succ (Nat.succ fuel)) env defs ss expected
        (Term.some_ (Term.litNat k)) =
      some (HostType.option HostType.nat) :=
  rfl

theorem checkTermN_some_litNat_option_fuel_one
    (env : Env) (defs : DefEnv) (ss : Structs) (k : Nat) :
    checkTermN (Nat.succ 0) env defs ss (HostType.option HostType.nat)
        (Term.some_ (Term.litNat k)) = false :=
  rfl

theorem checkTermN_some_litNat_option_succ_succ
    (fuel : Nat) (env : Env) (defs : DefEnv) (ss : Structs) (k : Nat) :
    checkTermN (Nat.succ (Nat.succ fuel)) env defs ss
        (HostType.option HostType.nat) (Term.some_ (Term.litNat k)) =
      true :=
  rfl

theorem checkCmdN_check_some_litNat_fuel_one
    (env : Env) (defs : DefEnv) (ss : Structs) (k : Nat) :
    checkCmdN (Nat.succ 0) env defs ss
        (Cmd.check (Term.some_ (Term.litNat k))
          (HostType.option HostType.nat)) = none :=
  rfl

theorem checkCmdN_check_some_litNat_succ_succ
    (fuel : Nat) (env : Env) (defs : DefEnv) (ss : Structs) (k : Nat) :
    checkCmdN (Nat.succ (Nat.succ fuel)) env defs ss
        (Cmd.check (Term.some_ (Term.litNat k))
          (HostType.option HostType.nat)) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

/-- Two fuels at least 2 agree on some_ of a Nat literal. Fuel 1 differs. -/
theorem checkCmdN_check_some_litNat_fuel
    (f1 f2 : Nat) (env : Env) (defs : DefEnv) (ss : Structs) (k : Nat) :
    checkCmdN (Nat.succ (Nat.succ f1)) env defs ss
        (Cmd.check (Term.some_ (Term.litNat k))
          (HostType.option HostType.nat)) =
      checkCmdN (Nat.succ (Nat.succ f2)) env defs ss
        (Cmd.check (Term.some_ (Term.litNat k))
          (HostType.option HostType.nat)) :=
  rfl

/-- Fuel 1 is not enough for decideEq of two Nat literals. -/
theorem inferTermN_decideEq_litNat_fuel_one
    (env : Env) (defs : DefEnv) (ss : Structs)
    (expected : Option HostType) (a b : Nat) :
    inferTermN (Nat.succ 0) env defs ss expected
        (Term.decideEq (Term.litNat a) (Term.litNat b)) = none :=
  rfl

theorem inferTermN_decideEq_litNat_succ_succ
    (fuel : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (expected : Option HostType) (a b : Nat) :
    inferTermN (Nat.succ (Nat.succ fuel)) env defs ss expected
        (Term.decideEq (Term.litNat a) (Term.litNat b)) =
      some HostType.bool :=
  rfl

theorem checkCmdN_check_decideEq_litNat_fuel_one
    (env : Env) (defs : DefEnv) (ss : Structs) (a b : Nat) :
    checkCmdN (Nat.succ 0) env defs ss
        (Cmd.check (Term.decideEq (Term.litNat a) (Term.litNat b))
          HostType.bool) = none :=
  rfl

theorem checkCmdN_check_decideEq_litNat_succ_succ
    (fuel : Nat) (env : Env) (defs : DefEnv) (ss : Structs) (a b : Nat) :
    checkCmdN (Nat.succ (Nat.succ fuel)) env defs ss
        (Cmd.check (Term.decideEq (Term.litNat a) (Term.litNat b))
          HostType.bool) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

/-- Fuel 1 is not enough for isSome of some_ of a Nat literal. -/
theorem inferTermN_isSome_some_litNat_fuel_one
    (env : Env) (defs : DefEnv) (ss : Structs)
    (expected : Option HostType) (k : Nat) :
    inferTermN (Nat.succ 0) env defs ss expected
        (Term.app (Term.const (n "isSome")) (Term.some_ (Term.litNat k))) =
      none :=
  rfl

theorem inferTermN_isSome_some_litNat_fuel_two
    (env : Env) (defs : DefEnv) (ss : Structs)
    (expected : Option HostType) (k : Nat) :
    inferTermN (Nat.succ (Nat.succ 0)) env defs ss expected
        (Term.app (Term.const (n "isSome")) (Term.some_ (Term.litNat k))) =
      none :=
  rfl

theorem inferTermN_isSome_some_litNat_succ_succ_succ
    (fuel : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (expected : Option HostType) (k : Nat) :
    inferTermN (Nat.succ (Nat.succ (Nat.succ fuel))) env defs ss expected
        (Term.app (Term.const (n "isSome")) (Term.some_ (Term.litNat k))) =
      some HostType.bool :=
  rfl

theorem checkCmdN_check_isSome_some_litNat_succ_succ_succ
    (fuel : Nat) (env : Env) (defs : DefEnv) (ss : Structs) (k : Nat) :
    checkCmdN (Nat.succ (Nat.succ (Nat.succ fuel))) env defs ss
        (Cmd.check
          (Term.app (Term.const (n "isSome")) (Term.some_ (Term.litNat k)))
          HostType.bool) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

/-- Fuel 1 is not enough for proj isEmpty of a string literal. -/
theorem inferTermN_proj_isEmpty_string_fuel_one
    (env : Env) (defs : DefEnv) (ss : Structs)
    (expected : Option HostType) (s : String) :
    inferTermN (Nat.succ 0) env defs ss expected
        (Term.proj (Term.litString s) (n "isEmpty")) = none :=
  rfl

theorem inferTermN_proj_isEmpty_string_succ_succ
    (fuel : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (expected : Option HostType) (s : String) :
    inferTermN (Nat.succ (Nat.succ fuel)) env defs ss expected
        (Term.proj (Term.litString s) (n "isEmpty")) =
      some HostType.bool :=
  rfl

theorem checkCmdN_check_proj_isEmpty_string_succ_succ
    (fuel : Nat) (env : Env) (defs : DefEnv) (ss : Structs) (s : String) :
    checkCmdN (Nat.succ (Nat.succ fuel)) env defs ss
        (Cmd.check (Term.proj (Term.litString s) (n "isEmpty"))
          HostType.bool) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

def pairStructs : Structs :=
  [("Pair", [("x", HostType.nat)])]

def pairLit (k : Nat) : Term :=
  Term.structLit [(n "x", Term.litNat k)]

/-- Empty structs reject a named structLit at any positive fuel. -/
theorem inferTermN_structLit_named_empty_ss
    (fuel : Nat) (env : Env) (defs : DefEnv) (k : Nat) :
    inferTermN (Nat.succ fuel) env defs [] (some (HostType.named (n "Pair")))
        (pairLit k) = none :=
  rfl

/-- One-field Pair of a Nat literal needs fuel 3. Inner infer is 1. -/
theorem inferTermN_structLit_pair_fuel_one
    (env : Env) (defs : DefEnv) (k : Nat) :
    inferTermN (Nat.succ 0) env defs pairStructs
        (some (HostType.named (n "Pair"))) (pairLit k) = none :=
  rfl

theorem inferTermN_structLit_pair_fuel_two
    (env : Env) (defs : DefEnv) (k : Nat) :
    inferTermN (Nat.succ (Nat.succ 0)) env defs pairStructs
        (some (HostType.named (n "Pair"))) (pairLit k) = none :=
  rfl

theorem inferTermN_structLit_pair_succ_succ_succ
    (fuel : Nat) (env : Env) (defs : DefEnv) (k : Nat) :
    inferTermN (Nat.succ (Nat.succ (Nat.succ fuel))) env defs pairStructs
        (some (HostType.named (n "Pair"))) (pairLit k) =
      some (HostType.named (n "Pair")) :=
  rfl

theorem checkCmdN_check_structLit_pair_succ_succ_succ
    (fuel : Nat) (env : Env) (defs : DefEnv) (k : Nat) :
    checkCmdN (Nat.succ (Nat.succ (Nat.succ fuel))) env defs pairStructs
        (Cmd.check (pairLit k) (HostType.named (n "Pair"))) =
      some { env := env, defs := defs, ss := pairStructs } :=
  rfl

def laterMatchLitNat : Term :=
  Term.match_ (Term.litNat 0) [(Pat.wild, Term.litNat 1)]

def laterIteNat : Term :=
  Term.ite (Term.litBool true) (Term.litNat 0) (Term.litNat 1)

/-- Match of a Nat literal with one wild Nat arm needs fuel 3.
    native_decide needs Decidable. Option HostType does not provide it.
    Kernel reduction of inferTermN is enough. -/
theorem inferTermN_match_litNat_wild_fuel_three :
    inferTermN (Nat.succ (Nat.succ (Nat.succ 0))) [] [] []
        (some HostType.nat) laterMatchLitNat = some HostType.nat :=
  rfl

theorem checkCmdN_check_match_litNat_wild_fuel_three :
    checkCmdN (Nat.succ (Nat.succ (Nat.succ 0))) [] [] []
        (Cmd.check laterMatchLitNat HostType.nat) =
      some { env := [], defs := [], ss := [] } :=
  rfl

/-- ite of Bool true then Nat 0 else Nat 1 at Nat needs fuel 2. -/
theorem inferTermN_ite_nat_fuel_two :
    inferTermN (Nat.succ (Nat.succ 0)) [] [] [] (some HostType.nat)
        laterIteNat = some HostType.nat :=
  rfl

theorem checkCmdN_check_ite_nat_fuel_two :
    checkCmdN (Nat.succ (Nat.succ 0)) [] [] []
        (Cmd.check laterIteNat HostType.nat) =
      some { env := [], defs := [], ss := [] } :=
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

end SystemsLean.TyperSoundStepFuelNest
