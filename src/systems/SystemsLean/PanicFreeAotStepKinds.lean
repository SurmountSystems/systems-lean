/-
  Dest Step PanicFree named kinds from Clause 3.23.
  Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  Clause 3.23, Clause 3.24, Clause 4.5 item 3, Clause 6.4 item 8.
  This file does not restate the specification encoding.
  HostKernel.Step is imported. HostKernel is not rewritten.
  Product PanicFreeAOT.lean imports this module.
  Nested kinds and dest Fault live in PanicFreeAotStepKindNest.
  Match, structLit, decideEq, and later-command kinds live in
  PanicFreeAotStepKindMatch. Dest C PanicFreeAOT theorems live in
  PanicFreeAotStepKindsTheorems. Dest C is Quant write set.
  PanicFreeAOT is not TyperSound. iris-lean is not a dependency. No sorry.
  SPDX: Unlicense
  UNIT_SURFACE host surface. RUNTIME-FS. Module: SystemsLean.PanicFreeAotStepKinds
  not freestanding C. EDGE-RUNTIME. SKELETON honesty marker.
-/

import SystemsLean.HostKernel
import SystemsLean.Typer
import SystemsLean.TyperSoundStep
import SystemsLean.PanicFreeAotStep

namespace SystemsLean.PanicFreeAotStepKinds

open SystemsLean.HostTerm
open SystemsLean.HostKernel
open SystemsLean.TyperSoundStep
open SystemsLean.PanicFreeAotStep

def occupancy : Nat := 49
def slakeOwnsPackageTypecheck : Bool := false
def irisLeanRequired : Bool := false
def systemsLeanReadyForUse : Bool := false
def panicFreeAotStepIsTyperSound : Bool := false

def panicModule : Module :=
  {
    name := n "PanicKindPanic"
    commands := [Cmd.check (Term.const (n "panic")) HostType.bool]
  }

def expectModule : Module :=
  {
    name := n "PanicKindExpect"
    commands := [Cmd.check (Term.const (n "expect")) HostType.bool]
  }

def assertModule : Module :=
  {
    name := n "PanicKindAssert"
    commands := [Cmd.check (Term.const (n "assert")) HostType.bool]
  }

def abortModule : Module :=
  {
    name := n "PanicKindAbort"
    commands := [Cmd.check (Term.const (n "abort")) HostType.bool]
  }

def overflowModule : Module :=
  {
    name := n "PanicKindOverflow"
    commands := [Cmd.check (Term.const (n "overflow")) HostType.bool]
  }

def oobModule : Module :=
  {
    name := n "PanicKindOob"
    commands := [Cmd.check (Term.const (n "oob")) HostType.bool]
  }

theorem panic_const_is_panic_kind :
    termHasPanicKind (Term.const (n "panic")) = true := by
  native_decide

theorem expect_const_is_panic_kind :
    termHasPanicKind (Term.const (n "expect")) = true := by
  native_decide

theorem assert_const_is_panic_kind :
    termHasPanicKind (Term.const (n "assert")) = true := by
  native_decide

theorem abort_const_is_panic_kind :
    termHasPanicKind (Term.const (n "abort")) = true := by
  native_decide

theorem overflow_const_is_panic_kind :
    termHasPanicKind (Term.const (n "overflow")) = true := by
  native_decide

theorem oob_const_is_panic_kind :
    termHasPanicKind (Term.const (n "oob")) = true := by
  native_decide

theorem panic_module_not_panic_free :
    modulePanicFree panicModule = false := by
  native_decide

theorem expect_module_not_panic_free :
    modulePanicFree expectModule = false := by
  native_decide

theorem assert_module_not_panic_free :
    modulePanicFree assertModule = false := by
  native_decide

theorem abort_module_not_panic_free :
    modulePanicFree abortModule = false := by
  native_decide

theorem overflow_module_not_panic_free :
    modulePanicFree overflowModule = false := by
  native_decide

theorem oob_module_not_panic_free :
    modulePanicFree oobModule = false := by
  native_decide

theorem panic_free_reachable_expect_rejected :
    Not (modulePanicFree expectModule = true) := by
  intro h
  have hn : modulePanicFree expectModule = false :=
    expect_module_not_panic_free
  simp [hn] at h

/-- Named kinds still cannot dest-panic. Dest Config has no panic ctor. -/
theorem kinds_dest_step_never_panic (m : Module) :
    Not
      (configPanicOutcome
          (execStepN (m.commands.length + 1) (startConfig m)) =
        ProductPanicOutcome.panic) :=
  config_never_panic _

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

end SystemsLean.PanicFreeAotStepKinds
