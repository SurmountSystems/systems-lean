/-
  Dest Step PanicFree remaining-fuel kernelCheckD versus dest stepFn
  kernelFuel on later match_, ite, structLit, decideEq, and proj.
  Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  Clause 3.21, Clause 3.22, Clause 3.24, Clause 6.4 item 8.
  This file does not restate the specification encoding.
  HostKernel.Step is imported. HostKernel is not rewritten.
  KindMatch remains panic-kind dest-Fault only. This companion does
  not rewrite KindMatch. kernelCheckD decreases remaining fuel after
  each accepted command. Dest stepFn uses kernelFuel on every command.
  Dest C slake_HostKernel_stepFn is the same. Dest C is Quant write set.
  That disagreement is why later-command fuel monotonicity remains
  unproved. Dest C PanicFreeAOT remains unproved.
  Dest Config has no panic constructor. Named panic match dest-Faults
  as illegal in PanicFreeAotStepKindMatch. That is not dest C
  PanicFreeAOT. PanicFreeAOT is not TyperSound. iris-lean is not a
  dependency. No sorry.
  SPDX: Unlicense
  UNIT_SURFACE host surface. RUNTIME-FS. Module:
  SystemsLean.PanicFreeAotStepKindMatchFuel
  not freestanding C. EDGE-RUNTIME. SKELETON honesty marker.
-/

import SystemsLean.HostKernel
import SystemsLean.HostKernelReduce
import SystemsLean.TyperSoundStep
import SystemsLean.PanicFreeAotStep
import SystemsLean.PanicFreeAotStepKinds
import SystemsLean.PanicFreeAotStepKindNest
import SystemsLean.TyperSoundStepFuelLater
import SystemsLean.TyperSoundStepFuelNest
import SystemsLean.TyperSoundStepFuelKernel
import SystemsLean.TyperSoundStepFuelKernelTheorems
import SystemsLean.TyperSoundStepFuelKernelMatch

namespace SystemsLean.PanicFreeAotStepKindMatchFuel

open SystemsLean.HostTerm
open SystemsLean.HostKernel
open SystemsLean.HostKernelReduce
open SystemsLean.TyperSoundStep
open SystemsLean.PanicFreeAotStep
open SystemsLean.PanicFreeAotStepKinds
open SystemsLean.PanicFreeAotStepKindNest
open SystemsLean.TyperSoundStepFuelLater
open SystemsLean.TyperSoundStepFuelNest
open SystemsLean.TyperSoundStepFuelKernel
open SystemsLean.TyperSoundStepFuelKernelTheorems
open SystemsLean.TyperSoundStepFuelKernelMatch

def occupancy : Nat := 49
def slakeOwnsPackageTypecheck : Bool := false
def irisLeanRequired : Bool := false
def systemsLeanReadyForUse : Bool := false
def panicFreeAotStepIsTyperSound : Bool := false
def laterCommandFuelMonotonicityProved : Bool := false

/-- Dest C PanicFreeAOT remains unproved. Dest C is Quant write set. -/
def destCPanicFreeAotProved : Bool := false

def pairEnvState : EnvState :=
  { env := [], defs := [], ss := pairStructs }

def laterMatchCheckModule : Module :=
  SystemsLean.TyperSoundStepFuelKernelMatch.laterMatchCheckModule

def laterIteCheckModule : Module :=
  SystemsLean.TyperSoundStepFuelKernelMatch.laterIteCheckModule

def laterProjCheckModule : Module :=
  SystemsLean.TyperSoundStepFuelKernelMatch.laterProjCheckModule

def laterDecideEqCheckModule : Module :=
  SystemsLean.TyperSoundStepFuelKernel.laterDecideEqCheckModule

def laterStructLitCheckModule : Module :=
  SystemsLean.TyperSoundStepFuelKernel.laterStructLitCheckModule

def laterDecideEqNat : Term :=
  Term.decideEq (Term.litNat 0) (Term.litNat 0)

def laterProjIsEmpty : Term :=
  Term.proj (Term.litString "") (n "isEmpty")

theorem later_match_module_panic_free :
    modulePanicFree laterMatchCheckModule = true :=
  rfl

theorem later_ite_module_panic_free :
    modulePanicFree laterIteCheckModule = true :=
  rfl

theorem later_proj_module_panic_free :
    modulePanicFree laterProjCheckModule = true :=
  rfl

theorem later_decideEq_module_panic_free :
    modulePanicFree laterDecideEqCheckModule = true :=
  rfl

theorem later_structLit_module_panic_free :
    modulePanicFree laterStructLitCheckModule = true :=
  rfl

theorem later_match_term_not_panic :
    termHasPanicKind laterMatchLitNat = false :=
  rfl

theorem later_ite_term_not_panic :
    termHasPanicKind laterIteNat = false :=
  rfl

theorem later_proj_term_not_panic :
    termHasPanicKind laterProjIsEmpty = false :=
  rfl

theorem later_decideEq_term_not_panic :
    termHasPanicKind laterDecideEqNat = false :=
  rfl

theorem later_structLit_term_not_panic :
    termHasPanicKind (pairLit 0) = false :=
  rfl

/-- Later match_ dest-walks. Dest C is not this lemma. -/
theorem later_match_module_dest_never_panics :
    Not
      (configPanicOutcome
          (execStepN (laterMatchCheckModule.commands.length + 1)
            (startConfig laterMatchCheckModule)) =
        ProductPanicOutcome.panic) :=
  config_never_panic _

theorem later_ite_module_dest_never_panics :
    Not
      (configPanicOutcome
          (execStepN (laterIteCheckModule.commands.length + 1)
            (startConfig laterIteCheckModule)) =
        ProductPanicOutcome.panic) :=
  config_never_panic _

theorem later_proj_module_dest_never_panics :
    Not
      (configPanicOutcome
          (execStepN (laterProjCheckModule.commands.length + 1)
            (startConfig laterProjCheckModule)) =
        ProductPanicOutcome.panic) :=
  config_never_panic _

theorem later_decideEq_module_dest_never_panics :
    Not
      (configPanicOutcome
          (execStepN (laterDecideEqCheckModule.commands.length + 1)
            (startConfig laterDecideEqCheckModule)) =
        ProductPanicOutcome.panic) :=
  config_never_panic _

theorem later_structLit_module_dest_never_panics :
    Not
      (configPanicOutcome
          (execStepN (laterStructLitCheckModule.commands.length + 1)
            (startConfig laterStructLitCheckModule)) =
        ProductPanicOutcome.panic) :=
  config_never_panic _

theorem dest_c_panic_free_aot_unproved :
    destCPanicFreeAotProved = false :=
  rfl

/-- Dest still uses kernelFuel on that later Pair structLit. -/
theorem dest_checkCmdN_structLit_kernelFuel
    (env : Env) (defs : DefEnv) :
    checkCmdN kernelFuel env defs pairStructs
        (Cmd.check (pairLit 0) (HostType.named (n "Pair"))) =
      some { env := env, defs := defs, ss := pairStructs } :=
  rfl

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

/-- Dest stepFn of a later structLit uses kernelFuel, not remaining 2. -/
theorem dest_stepFn_later_structLit :
    stepFn
        (Config.go pairEnvState
          [Cmd.check (pairLit 0) (HostType.named (n "Pair"))]) =
      Config.go pairEnvState [] :=
  rfl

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

theorem later_structLit_stepCheckD_true :
    stepCheckD emptyEnvState [
      Cmd.structure_ (n "Pair")
        [{ name := n "x", ty := HostType.nat }] [],
      Cmd.check (pairLit 0) (HostType.named (n "Pair"))
    ] = true :=
  rfl

/-- Product remaining-fuel walk disagrees with dest kernelFuel walk. -/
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

/-- Dest stepFn of a later decideEq uses kernelFuel, not remaining 1. -/
theorem dest_stepFn_later_decideEq :
    stepFn
        (Config.go emptyEnvState
          [Cmd.check laterDecideEqNat HostType.bool]) =
      Config.go emptyEnvState [] :=
  rfl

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

theorem later_decideEq_stepCheckD_true :
    stepCheckD emptyEnvState [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterDecideEqNat HostType.bool
    ] = true :=
  rfl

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

/-- Dest C PanicFreeAOT remains. Later match_ dest never panics. -/
theorem dest_c_blocker_and_later_match_never_panics :
    And (destCPanicFreeAotProved = false)
      (Not
        (configPanicOutcome
            (execStepN (laterMatchCheckModule.commands.length + 1)
              (startConfig laterMatchCheckModule)) =
          ProductPanicOutcome.panic)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_match_module_dest_never_panics

theorem dest_c_blocker_and_later_ite_never_panics :
    And (destCPanicFreeAotProved = false)
      (Not
        (configPanicOutcome
            (execStepN (laterIteCheckModule.commands.length + 1)
              (startConfig laterIteCheckModule)) =
          ProductPanicOutcome.panic)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_ite_module_dest_never_panics

theorem dest_c_blocker_and_later_proj_never_panics :
    And (destCPanicFreeAotProved = false)
      (Not
        (configPanicOutcome
            (execStepN (laterProjCheckModule.commands.length + 1)
              (startConfig laterProjCheckModule)) =
          ProductPanicOutcome.panic)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_proj_module_dest_never_panics

theorem dest_c_blocker_and_later_decideEq_never_panics :
    And (destCPanicFreeAotProved = false)
      (Not
        (configPanicOutcome
            (execStepN (laterDecideEqCheckModule.commands.length + 1)
              (startConfig laterDecideEqCheckModule)) =
          ProductPanicOutcome.panic)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_decideEq_module_dest_never_panics

theorem dest_c_blocker_and_later_structLit_never_panics :
    And (destCPanicFreeAotProved = false)
      (Not
        (configPanicOutcome
            (execStepN (laterStructLitCheckModule.commands.length + 1)
              (startConfig laterStructLitCheckModule)) =
          ProductPanicOutcome.panic)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_structLit_module_dest_never_panics

/-- Product remaining fuel 2 disagrees with dest kernelFuel on later match_.
    Dest C PanicFreeAOT remains unproved. Dest C is Quant write set. -/
theorem dest_c_blocker_and_later_match_kernelCheckD_vs_dest :
    And (destCPanicFreeAotProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ (Nat.succ 0))) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterMatchLitNat HostType.nat
        ] = false)
        (checkCmdN kernelFuel [] [] []
            (Cmd.check laterMatchLitNat HostType.nat) =
          some { env := [], defs := [], ss := [] })) :=
  And.intro dest_c_panic_free_aot_unproved
    (later_match_kernelCheckD_vs_dest [] [] [])

/-- Product remaining 2 Faults later match_. Dest stepFn uses kernelFuel. -/
theorem dest_c_blocker_and_later_match_execGo_vs_dest_stepFn :
    And (destCPanicFreeAotProved = false)
      (And
        (isFault
          (execGo (Nat.succ (Nat.succ 0)) emptyEnvState
            [Cmd.check laterMatchLitNat HostType.nat]) = true)
        (isFault
          (stepFn
            (Config.go emptyEnvState
              [Cmd.check laterMatchLitNat HostType.nat])) = false)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_match_execGo_two_vs_dest_stepFn

/-- Product remaining-fuel walk disagrees with dest kernelFuel walk. -/
theorem dest_c_blocker_and_later_match_kernelCheckD_vs_stepCheckD :
    And (destCPanicFreeAotProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ (Nat.succ 0))) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterMatchLitNat HostType.nat
        ] = false)
        (stepCheckD emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterMatchLitNat HostType.nat
        ] = true)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_match_kernelCheckD_vs_stepCheckD

/-- Product remaining fuel 1 disagrees with dest kernelFuel on later ite.
    Dest C PanicFreeAOT remains unproved. Dest C is Quant write set. -/
theorem dest_c_blocker_and_later_ite_kernelCheckD_vs_dest :
    And (destCPanicFreeAotProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ 0)) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterIteNat HostType.nat
        ] = false)
        (checkCmdN kernelFuel [] [] []
            (Cmd.check laterIteNat HostType.nat) =
          some { env := [], defs := [], ss := [] })) :=
  And.intro dest_c_panic_free_aot_unproved
    (later_ite_kernelCheckD_vs_dest [] [] [])

theorem dest_c_blocker_and_later_ite_execGo_vs_dest_stepFn :
    And (destCPanicFreeAotProved = false)
      (And
        (isFault
          (execGo (Nat.succ 0) emptyEnvState
            [Cmd.check laterIteNat HostType.nat]) = true)
        (isFault
          (stepFn
            (Config.go emptyEnvState
              [Cmd.check laterIteNat HostType.nat])) = false)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_ite_execGo_one_vs_dest_stepFn

theorem dest_c_blocker_and_later_ite_kernelCheckD_vs_stepCheckD :
    And (destCPanicFreeAotProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ 0)) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterIteNat HostType.nat
        ] = false)
        (stepCheckD emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterIteNat HostType.nat
        ] = true)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_ite_kernelCheckD_vs_stepCheckD

/-- Product remaining fuel 1 disagrees with dest kernelFuel on later proj.
    Dest C PanicFreeAOT remains unproved. Dest C is Quant write set. -/
theorem dest_c_blocker_and_later_proj_kernelCheckD_vs_dest :
    And (destCPanicFreeAotProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ 0)) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterProjIsEmpty HostType.bool
        ] = false)
        (checkCmdN kernelFuel [] [] []
            (Cmd.check laterProjIsEmpty HostType.bool) =
          some { env := [], defs := [], ss := [] })) :=
  And.intro dest_c_panic_free_aot_unproved
    (later_proj_kernelCheckD_vs_dest [] [] [])

theorem dest_c_blocker_and_later_proj_execGo_vs_dest_stepFn :
    And (destCPanicFreeAotProved = false)
      (And
        (isFault
          (execGo (Nat.succ 0) emptyEnvState
            [Cmd.check laterProjIsEmpty HostType.bool]) = true)
        (isFault
          (stepFn
            (Config.go emptyEnvState
              [Cmd.check laterProjIsEmpty HostType.bool])) = false)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_proj_execGo_one_vs_dest_stepFn

theorem dest_c_blocker_and_later_proj_kernelCheckD_vs_stepCheckD :
    And (destCPanicFreeAotProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ 0)) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterProjIsEmpty HostType.bool
        ] = false)
        (stepCheckD emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterProjIsEmpty HostType.bool
        ] = true)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_proj_kernelCheckD_vs_stepCheckD

/-- Product remaining fuel 1 disagrees with dest kernelFuel on later decideEq.
    Dest C PanicFreeAOT remains unproved. Dest C is Quant write set. -/
theorem dest_c_blocker_and_later_decideEq_kernelCheckD_vs_dest :
    And (destCPanicFreeAotProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ 0)) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterDecideEqNat HostType.bool
        ] = false)
        (checkCmdN kernelFuel [] [] []
            (Cmd.check laterDecideEqNat HostType.bool) =
          some { env := [], defs := [], ss := [] })) :=
  And.intro dest_c_panic_free_aot_unproved
    (later_decideEq_kernelCheckD_vs_dest [] [] [])

theorem dest_c_blocker_and_later_decideEq_execGo_vs_dest_stepFn :
    And (destCPanicFreeAotProved = false)
      (And
        (isFault
          (execGo (Nat.succ 0) emptyEnvState
            [Cmd.check laterDecideEqNat HostType.bool]) = true)
        (isFault
          (stepFn
            (Config.go emptyEnvState
              [Cmd.check laterDecideEqNat HostType.bool])) = false)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_decideEq_execGo_one_vs_dest_stepFn

theorem dest_c_blocker_and_later_decideEq_kernelCheckD_vs_stepCheckD :
    And (destCPanicFreeAotProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ 0)) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterDecideEqNat HostType.bool
        ] = false)
        (stepCheckD emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterDecideEqNat HostType.bool
        ] = true)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_decideEq_kernelCheckD_vs_stepCheckD

/-- Product remaining fuel 2 disagrees with dest kernelFuel on later
    structLit. Dest C PanicFreeAOT remains unproved. Dest C is Quant
    write set. -/
theorem dest_c_blocker_and_later_structLit_kernelCheckD_vs_dest :
    And (destCPanicFreeAotProved = false)
      (And
        (kernelCheckD (Nat.succ (Nat.succ (Nat.succ 0))) [] [] [] [
          Cmd.structure_ (n "Pair")
            [{ name := n "x", ty := HostType.nat }] [],
          Cmd.check (pairLit 0) (HostType.named (n "Pair"))
        ] = false)
        (checkCmdN kernelFuel [] [] pairStructs
            (Cmd.check (pairLit 0) (HostType.named (n "Pair"))) =
          some { env := [], defs := [], ss := pairStructs })) :=
  And.intro dest_c_panic_free_aot_unproved
    later_structLit_kernelCheckD_vs_dest

theorem dest_c_blocker_and_later_structLit_execGo_vs_dest_stepFn :
    And (destCPanicFreeAotProved = false)
      (And
        (isFault
          (execGo (Nat.succ (Nat.succ 0)) pairEnvState
            [Cmd.check (pairLit 0) (HostType.named (n "Pair"))]) = true)
        (isFault
          (stepFn
            (Config.go pairEnvState
              [Cmd.check (pairLit 0) (HostType.named (n "Pair"))])) =
            false)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_structLit_execGo_two_vs_dest_stepFn

theorem dest_c_blocker_and_later_structLit_kernelCheckD_vs_stepCheckD :
    And (destCPanicFreeAotProved = false)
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
  And.intro dest_c_panic_free_aot_unproved
    later_structLit_kernelCheckD_vs_stepCheckD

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

end SystemsLean.PanicFreeAotStepKindMatchFuel
