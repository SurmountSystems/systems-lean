/-
  Nested HostTerm panic kinds and dest Fault of named kind modules.
  Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  Clause 3.21, Clause 3.23, Clause 3.24, Clause 4.5 item 3,
  Clause 6.4 item 8.
  This file does not restate the specification encoding.
  HostKernel.Step is imported. HostKernel is not rewritten.
  Product PanicFreeAOT.lean imports this module.
  Dest Config has no panic constructor. Named kinds dest-Fault as illegal.
  That is not dest C PanicFreeAOT. PanicFreeAOT is not TyperSound.
  Match, structLit, decideEq, and later-command kinds live in
  PanicFreeAotStepKindMatch.
  iris-lean is not a dependency. No sorry.
  SPDX: Unlicense
  UNIT_SURFACE host surface. RUNTIME-FS. Module: SystemsLean.PanicFreeAotStepKindNest
  not freestanding C. EDGE-RUNTIME. SKELETON honesty marker.
-/

import SystemsLean.HostKernel
import SystemsLean.TyperSoundStep
import SystemsLean.PanicFreeAotStep
import SystemsLean.PanicFreeAotStepKinds
import SystemsLean.TyperSoundStepFuelLater

namespace SystemsLean.PanicFreeAotStepKindNest

open SystemsLean.HostTerm
open SystemsLean.HostKernel
open SystemsLean.TyperSoundStep
open SystemsLean.PanicFreeAotStep
open SystemsLean.PanicFreeAotStepKinds

def occupancy : Nat := 49
def slakeOwnsPackageTypecheck : Bool := false
def irisLeanRequired : Bool := false
def systemsLeanReadyForUse : Bool := false
def panicFreeAotStepIsTyperSound : Bool := false

theorem termHasPanicKind_var (x : Name) :
    termHasPanicKind (Term.var x) = false :=
  rfl

theorem termHasPanicKind_litNat (k : Nat) :
    termHasPanicKind (Term.litNat k) = false :=
  rfl

theorem termHasPanicKind_litString (s : String) :
    termHasPanicKind (Term.litString s) = false :=
  rfl

theorem termHasPanicKind_litBool (b : Bool) :
    termHasPanicKind (Term.litBool b) = false :=
  rfl

theorem termHasPanicKind_none : termHasPanicKind Term.none_ = false :=
  rfl

theorem termHasPanicKind_const (x : Name) :
    termHasPanicKind (Term.const x) = panicName x.raw :=
  rfl

theorem termHasPanicKind_app (f a : Term) :
    termHasPanicKind (Term.app f a) =
      (termHasPanicKind f || termHasPanicKind a) :=
  rfl

theorem termHasPanicKind_some (t : Term) :
    termHasPanicKind (Term.some_ t) = termHasPanicKind t :=
  rfl

theorem termHasPanicKind_ite (c t e : Term) :
    termHasPanicKind (Term.ite c t e) =
      (termHasPanicKind c || termHasPanicKind t || termHasPanicKind e) :=
  rfl

theorem termHasPanicKind_decideEq (a b : Term) :
    termHasPanicKind (Term.decideEq a b) =
      (termHasPanicKind a || termHasPanicKind b) :=
  rfl

theorem termHasPanicKind_proj (o : Term) (f : Name) :
    termHasPanicKind (Term.proj o f) = termHasPanicKind o :=
  rfl

theorem cmdHasPanicKind_import (x : Name) :
    cmdHasPanicKind (Cmd.importModule x) = false :=
  rfl

theorem cmdHasPanicKind_namespace (x : Name) :
    cmdHasPanicKind (Cmd.namespace x) = false :=
  rfl

theorem cmdHasPanicKind_endNamespace (x : Name) :
    cmdHasPanicKind (Cmd.endNamespace x) = false :=
  rfl

theorem cmdHasPanicKind_openNs (xs : List Name) :
    cmdHasPanicKind (Cmd.openNs xs) = false :=
  rfl

theorem cmdHasPanicKind_inductive
    (name : Name) (ctors : List CtorDecl) (dc : List Name) :
    cmdHasPanicKind (Cmd.inductive_ name ctors dc) = false :=
  rfl

theorem cmdHasPanicKind_structure
    (name : Name) (fields : List FieldDecl) (dc : List Name) :
    cmdHasPanicKind (Cmd.structure_ name fields dc) = false :=
  rfl

theorem cmdHasPanicKind_check (tm : Term) (ty : HostType) :
    cmdHasPanicKind (Cmd.check tm ty) = termHasPanicKind tm :=
  rfl

theorem cmdHasPanicKind_def (name : Name) (ty : Option HostType) (body : Term) :
    cmdHasPanicKind (Cmd.def_ name ty body) = termHasPanicKind body :=
  rfl

theorem cmdHasPanicKind_defBind
    (name : Name) (bs : List (Prod Name HostType)) (ret : HostType)
    (body : Term) :
    cmdHasPanicKind (Cmd.defBind name bs ret body) = termHasPanicKind body :=
  rfl

theorem cmdsHavePanicKind_nil : cmdsHavePanicKind [] = false :=
  rfl

def unreachableModule : Module :=
  {
    name := n "PanicKindUnreachable"
    commands := [Cmd.check (Term.const (n "unreachable")) HostType.bool]
  }

def panicAppModule : Module :=
  {
    name := n "PanicKindApp"
    commands :=
      [Cmd.check
        (Term.app (Term.const (n "panic")) (Term.litNat 0)) HostType.bool]
  }

def panicSomeModule : Module :=
  {
    name := n "PanicKindSome"
    commands := [Cmd.check (Term.some_ (Term.const (n "panic"))) HostType.bool]
  }

def panicIteModule : Module :=
  {
    name := n "PanicKindIte"
    commands :=
      [Cmd.check
        (Term.ite (Term.const (n "panic")) (Term.litBool true)
          (Term.litBool false)) HostType.bool]
  }

def panicProjModule : Module :=
  {
    name := n "PanicKindProj"
    commands :=
      [Cmd.check (Term.proj (Term.const (n "panic")) (n "msg")) HostType.bool]
  }

def panicDefModule : Module :=
  {
    name := n "PanicKindDef"
    commands :=
      [Cmd.def_ (n "boom") (some HostType.bool) (Term.const (n "panic"))]
  }

def panicDefBindModule : Module :=
  {
    name := n "PanicKindDefBind"
    commands :=
      [Cmd.defBind (n "boom") [(n "x", HostType.nat)] HostType.bool
        (Term.const (n "panic"))]
  }

def importOnlyModule : Module :=
  {
    name := n "PanicKindImportOnly"
    commands := [Cmd.importModule (n "Dummy")]
  }

theorem unreachable_const_is_panic_kind :
    termHasPanicKind (Term.const (n "unreachable")) = true := by
  native_decide

theorem unreachable_module_not_panic_free :
    modulePanicFree unreachableModule = false := by
  native_decide

theorem panic_free_reachable_unreachable_rejected :
    Not (modulePanicFree unreachableModule = true) := by
  intro h
  have hn : modulePanicFree unreachableModule = false :=
    unreachable_module_not_panic_free
  simp [hn] at h

theorem panic_app_is_panic_kind :
    termHasPanicKind
      (Term.app (Term.const (n "panic")) (Term.litNat 0)) = true := by
  native_decide

theorem panic_app_module_not_panic_free :
    modulePanicFree panicAppModule = false := by
  native_decide

theorem panic_some_is_panic_kind :
    termHasPanicKind (Term.some_ (Term.const (n "panic"))) = true := by
  native_decide

theorem panic_some_module_not_panic_free :
    modulePanicFree panicSomeModule = false := by
  native_decide

theorem panic_ite_is_panic_kind :
    termHasPanicKind
      (Term.ite (Term.const (n "panic")) (Term.litBool true)
        (Term.litBool false)) = true := by
  native_decide

theorem panic_ite_module_not_panic_free :
    modulePanicFree panicIteModule = false := by
  native_decide

theorem panic_proj_is_panic_kind :
    termHasPanicKind (Term.proj (Term.const (n "panic")) (n "msg")) = true := by
  native_decide

theorem panic_proj_module_not_panic_free :
    modulePanicFree panicProjModule = false := by
  native_decide

theorem panic_def_module_not_panic_free :
    modulePanicFree panicDefModule = false := by
  native_decide

theorem panic_defBind_module_not_panic_free :
    modulePanicFree panicDefBindModule = false := by
  native_decide

theorem import_only_module_panic_free :
    modulePanicFree importOnlyModule = true :=
  rfl

/-- Named kind check of an unbound const dest-Faults. Not a panic ctor. -/
theorem named_kind_check_dest_is_fault (x : Name) :
    isFault
      (execStepN 2
        (Config.go emptyEnvState [Cmd.check (Term.const x) HostType.bool])) =
      true := by
  have hc :
      checkCmdN kernelFuel emptyEnvState.env emptyEnvState.defs
        emptyEnvState.ss (Cmd.check (Term.const x) HostType.bool) = none :=
    SystemsLean.TyperSoundStepFuelLater.checkCmdN_check_unknown_const_kernelFuel
      x HostType.bool
  have hstep :=
    stepFn_fault_of_reject emptyEnvState
      (Cmd.check (Term.const x) HostType.bool) [] hc
  have h2 : (2 : Nat) = 1 + 1 := rfl
  rw [h2, execStepN_succ, hstep, execStepN_fault_stable]
  rfl

theorem panic_module_dest_is_fault :
    isFault
      (execStepN (panicModule.commands.length + 1) (startConfig panicModule)) =
      true :=
  named_kind_check_dest_is_fault (n "panic")

theorem expect_module_dest_is_fault :
    isFault
      (execStepN (expectModule.commands.length + 1)
        (startConfig expectModule)) = true :=
  named_kind_check_dest_is_fault (n "expect")

theorem assert_module_dest_is_fault :
    isFault
      (execStepN (assertModule.commands.length + 1)
        (startConfig assertModule)) = true :=
  named_kind_check_dest_is_fault (n "assert")

theorem abort_module_dest_is_fault :
    isFault
      (execStepN (abortModule.commands.length + 1) (startConfig abortModule)) =
      true :=
  named_kind_check_dest_is_fault (n "abort")

theorem overflow_module_dest_is_fault :
    isFault
      (execStepN (overflowModule.commands.length + 1)
        (startConfig overflowModule)) = true :=
  named_kind_check_dest_is_fault (n "overflow")

theorem oob_module_dest_is_fault :
    isFault
      (execStepN (oobModule.commands.length + 1) (startConfig oobModule)) =
      true :=
  named_kind_check_dest_is_fault (n "oob")

theorem unreachable_module_dest_is_fault :
    isFault
      (execStepN (unreachableModule.commands.length + 1)
        (startConfig unreachableModule)) = true :=
  named_kind_check_dest_is_fault (n "unreachable")

theorem unwrap_module_dest_is_fault :
    isFault
      (execStepN (unwrapModule.commands.length + 1)
        (startConfig unwrapModule)) = true :=
  named_kind_check_dest_is_fault (n "unwrap")

theorem panic_def_module_dest_is_fault :
    isFault
      (execStepN (panicDefModule.commands.length + 1)
        (startConfig panicDefModule)) = true := by
  native_decide

theorem panic_app_module_dest_is_fault :
    isFault
      (execStepN (panicAppModule.commands.length + 1)
        (startConfig panicAppModule)) = true := by
  native_decide

/-- Nested kinds still cannot dest-panic. Dest Config has no panic ctor. -/
theorem nest_dest_step_never_panic (m : Module) :
    Not
      (configPanicOutcome
          (execStepN (m.commands.length + 1) (startConfig m)) =
        ProductPanicOutcome.panic) :=
  config_never_panic _

theorem nest_dest_step_ok_or_illegal (m : Module) :
    Or
      (configPanicOutcome
          (execStepN (m.commands.length + 1) (startConfig m)) =
        ProductPanicOutcome.ok)
      (configPanicOutcome
          (execStepN (m.commands.length + 1) (startConfig m)) =
        ProductPanicOutcome.faultIllegal) :=
  dest_step_outcomes_are_ok_or_illegal _

theorem import_only_dest_not_fault :
    isFault
      (execStepN (importOnlyModule.commands.length + 1)
        (startConfig importOnlyModule)) = false := by
  native_decide

theorem import_only_dest_never_panic :
    Not
      (configPanicOutcome
          (execStepN (importOnlyModule.commands.length + 1)
            (startConfig importOnlyModule)) =
        ProductPanicOutcome.panic) :=
  config_never_panic _

/-- One nested non-holder and one import-only holder. -/
theorem nest_panic_free_not_vacuous :
    And
      (Exists fun m => modulePanicFree m = true)
      (Exists fun m => modulePanicFree m = false) :=
  And.intro
    (Exists.intro importOnlyModule import_only_module_panic_free)
    (Exists.intro panicAppModule panic_app_module_not_panic_free)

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

end SystemsLean.PanicFreeAotStepKindNest
