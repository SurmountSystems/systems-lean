/-
  Match, structLit, decideEq, and later-command panic kinds.
  Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  Clause 3.21, Clause 3.23, Clause 3.24, Clause 4.5 item 3,
  Clause 6.4 item 8.
  This file does not restate the specification encoding.
  HostKernel.Step is imported. HostKernel is not rewritten.
  Nested app, some_, ite, and proj kinds live in
  PanicFreeAotStepKindNest. Dest Config has no panic constructor.
  Named kinds dest-Fault as illegal. That is not dest C PanicFreeAOT.
  PanicFreeAOT is not TyperSound. iris-lean is not a dependency.
  No sorry.
  SPDX: Unlicense
  UNIT_SURFACE host surface. RUNTIME-FS. Module: SystemsLean.PanicFreeAotStepKindMatch
  not freestanding C. EDGE-RUNTIME. SKELETON honesty marker.
-/

import SystemsLean.HostKernel
import SystemsLean.TyperSoundStep
import SystemsLean.PanicFreeAotStep
import SystemsLean.PanicFreeAotStepKinds
import SystemsLean.PanicFreeAotStepKindNest

namespace SystemsLean.PanicFreeAotStepKindMatch

open SystemsLean.HostTerm
open SystemsLean.HostKernel
open SystemsLean.TyperSoundStep
open SystemsLean.PanicFreeAotStep
open SystemsLean.PanicFreeAotStepKinds
open SystemsLean.PanicFreeAotStepKindNest

def occupancy : Nat := 49
def slakeOwnsPackageTypecheck : Bool := false
def irisLeanRequired : Bool := false
def systemsLeanReadyForUse : Bool := false
def panicFreeAotStepIsTyperSound : Bool := false

theorem termHasPanicKind_match (s : Term) (arms : List (Prod Pat Term)) :
    termHasPanicKind (Term.match_ s arms) =
      (termHasPanicKind s || armsHavePanicKind arms) :=
  rfl

theorem termHasPanicKind_structLit (fs : List (Prod Name Term)) :
    termHasPanicKind (Term.structLit fs) = fieldsHavePanicKind fs :=
  rfl

theorem armsHavePanicKind_nil : armsHavePanicKind [] = false :=
  rfl

theorem armsHavePanicKind_cons
    (p : Pat) (body : Term) (rest : List (Prod Pat Term)) :
    armsHavePanicKind ((p, body) :: rest) =
      (termHasPanicKind body || armsHavePanicKind rest) :=
  rfl

theorem fieldsHavePanicKind_nil : fieldsHavePanicKind [] = false :=
  rfl

theorem fieldsHavePanicKind_cons
    (nm : Name) (body : Term) (rest : List (Prod Name Term)) :
    fieldsHavePanicKind ((nm, body) :: rest) =
      (termHasPanicKind body || fieldsHavePanicKind rest) :=
  rfl

theorem cmdsHavePanicKind_cons (c : Cmd) (rest : List Cmd) :
    cmdsHavePanicKind (c :: rest) =
      (cmdHasPanicKind c || cmdsHavePanicKind rest) :=
  rfl

def panicMatchScrutModule : Module :=
  {
    name := n "PanicKindMatchScrut"
    commands :=
      [Cmd.check
        (Term.match_ (Term.const (n "panic"))
          [(Pat.wild, Term.litBool true)]) HostType.bool]
  }

def panicMatchArmModule : Module :=
  {
    name := n "PanicKindMatchArm"
    commands :=
      [Cmd.check
        (Term.match_ (Term.litNat 0)
          [(Pat.wild, Term.const (n "panic"))]) HostType.bool]
  }

def panicStructLitModule : Module :=
  {
    name := n "PanicKindStructLit"
    commands :=
      [Cmd.check
        (Term.structLit [(n "x", Term.const (n "panic"))])
        (HostType.named (n "Pair"))]
  }

def panicDecideEqModule : Module :=
  {
    name := n "PanicKindDecideEq"
    commands :=
      [Cmd.check
        (Term.decideEq (Term.const (n "panic")) (Term.litNat 0))
        HostType.bool]
  }

def laterPanicCheckModule : Module :=
  {
    name := n "LaterPanicKindCheck"
    commands := [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.const (n "panic")) HostType.bool
    ]
  }

theorem panic_match_scrut_is_panic_kind :
    termHasPanicKind
      (Term.match_ (Term.const (n "panic"))
        [(Pat.wild, Term.litBool true)]) = true := by
  native_decide

theorem panic_match_arm_is_panic_kind :
    termHasPanicKind
      (Term.match_ (Term.litNat 0)
        [(Pat.wild, Term.const (n "panic"))]) = true := by
  native_decide

theorem panic_structLit_is_panic_kind :
    termHasPanicKind
      (Term.structLit [(n "x", Term.const (n "panic"))]) = true := by
  native_decide

theorem panic_decideEq_is_panic_kind :
    termHasPanicKind
      (Term.decideEq (Term.const (n "panic")) (Term.litNat 0)) = true := by
  native_decide

theorem panic_match_scrut_module_not_panic_free :
    modulePanicFree panicMatchScrutModule = false := by
  native_decide

theorem panic_match_arm_module_not_panic_free :
    modulePanicFree panicMatchArmModule = false := by
  native_decide

theorem panic_structLit_module_not_panic_free :
    modulePanicFree panicStructLitModule = false := by
  native_decide

theorem panic_decideEq_module_not_panic_free :
    modulePanicFree panicDecideEqModule = false := by
  native_decide

theorem later_panic_check_module_not_panic_free :
    modulePanicFree laterPanicCheckModule = false := by
  native_decide

theorem panic_free_reachable_match_arm_rejected :
    Not (modulePanicFree panicMatchArmModule = true) := by
  intro h
  have hn : modulePanicFree panicMatchArmModule = false :=
    panic_match_arm_module_not_panic_free
  simp [hn] at h

theorem panic_match_scrut_module_dest_is_fault :
    isFault
      (execStepN (panicMatchScrutModule.commands.length + 1)
        (startConfig panicMatchScrutModule)) = true := by
  native_decide

theorem panic_match_arm_module_dest_is_fault :
    isFault
      (execStepN (panicMatchArmModule.commands.length + 1)
        (startConfig panicMatchArmModule)) = true := by
  native_decide

theorem panic_structLit_module_dest_is_fault :
    isFault
      (execStepN (panicStructLitModule.commands.length + 1)
        (startConfig panicStructLitModule)) = true := by
  native_decide

theorem panic_decideEq_module_dest_is_fault :
    isFault
      (execStepN (panicDecideEqModule.commands.length + 1)
        (startConfig panicDecideEqModule)) = true := by
  native_decide

theorem later_panic_check_module_dest_is_fault :
    isFault
      (execStepN (laterPanicCheckModule.commands.length + 1)
        (startConfig laterPanicCheckModule)) = true := by
  native_decide

/-- Match and structLit kinds still cannot dest-panic. -/
theorem match_dest_step_never_panic (m : Module) :
    Not
      (configPanicOutcome
          (execStepN (m.commands.length + 1) (startConfig m)) =
        ProductPanicOutcome.panic) :=
  config_never_panic _

theorem match_dest_step_ok_or_illegal (m : Module) :
    Or
      (configPanicOutcome
          (execStepN (m.commands.length + 1) (startConfig m)) =
        ProductPanicOutcome.ok)
      (configPanicOutcome
          (execStepN (m.commands.length + 1) (startConfig m)) =
        ProductPanicOutcome.faultIllegal) :=
  dest_step_outcomes_are_ok_or_illegal _

/-- One import-only holder and one match-arm non-holder. -/
theorem match_panic_free_not_vacuous :
    And
      (Exists fun m => modulePanicFree m = true)
      (Exists fun m => modulePanicFree m = false) :=
  And.intro
    (Exists.intro importOnlyModule import_only_module_panic_free)
    (Exists.intro panicMatchArmModule panic_match_arm_module_not_panic_free)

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

end SystemsLean.PanicFreeAotStepKindMatch
