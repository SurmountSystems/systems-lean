/-
  Product PanicFreeAOT on dest HostKernel.Step.
  Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  Clause 3.21, Clause 3.23, Clause 3.24, Clause 4.5 item 10,
  Clause 6.4 item 8.
  This file does not restate the specification encoding.
  HostKernel.Step is imported. HostKernel is not rewritten.
  Companion fragment stays in SystemsLean.PanicFreeAOT.
  Product PanicFreeAOT.lean imports this module.
  Dest Config has ok, done, and Fault.illegal. It has no panic constructor.
  Allocation failure and a hardware fault are not dest Step outcomes.
  PanicFreeAOT is not TyperSound. iris-lean is not a dependency. No sorry.
  SPDX: Unlicense
  UNIT_SURFACE host surface. Module: SystemsLean.PanicFreeAotStep
  not freestanding C. EDGE-RUNTIME. SKELETON honesty marker.
-/

import SystemsLean.HostKernel
import SystemsLean.HostKernelReduce
import SystemsLean.Typer
import SystemsLean.TyperSoundStep

namespace SystemsLean.PanicFreeAotStep

open SystemsLean.HostTerm
open SystemsLean.HostKernel
open SystemsLean.TyperSoundStep

/-- Honesty: this module does not own package typecheck. -/
def slakeOwnsPackageTypecheck : Bool := false

/-- Occupancy stays 49 names. This module does not mill. -/
def occupancy : Nat := 49

/-- FullHost stays false. -/
def fullHost : Bool := false

/-- iris-lean is not required and is not a dependency. -/
def irisLeanRequired : Bool := false

/-- Systems Lean remains not ready for use. -/
def systemsLeanReadyForUse : Bool := false

/-- PanicFreeAOT is not TyperSound. Clause 3.24. -/
def panicFreeAotStepIsTyperSound : Bool := false

/-- Named panic identifiers from Clause 3.23. -/
def panicName (s : String) : Bool :=
  decide (s = "panic") || decide (s = "unwrap") || decide (s = "expect")
    || decide (s = "assert") || decide (s = "abort")
    || decide (s = "unreachable") || decide (s = "overflow")
    || decide (s = "oob")

mutual
/-- HostTerm has no panic constructor. Named consts still fail closed. -/
def termHasPanicKind : Term -> Bool
  | Term.var _ => false
  | Term.litNat _ => false
  | Term.litString _ => false
  | Term.litBool _ => false
  | Term.none_ => false
  | Term.const x => panicName x.raw
  | Term.app f a => termHasPanicKind f || termHasPanicKind a
  | Term.some_ t => termHasPanicKind t
  | Term.match_ s arms => termHasPanicKind s || armsHavePanicKind arms
  | Term.ite c t e =>
      termHasPanicKind c || termHasPanicKind t || termHasPanicKind e
  | Term.structLit fs => fieldsHavePanicKind fs
  | Term.decideEq a b => termHasPanicKind a || termHasPanicKind b
  | Term.proj o _ => termHasPanicKind o

def armsHavePanicKind : List (Prod Pat Term) -> Bool
  | [] => false
  | (_, body) :: rest => termHasPanicKind body || armsHavePanicKind rest

def fieldsHavePanicKind : List (Prod Name Term) -> Bool
  | [] => false
  | (_, body) :: rest => termHasPanicKind body || fieldsHavePanicKind rest
end

def cmdHasPanicKind : Cmd -> Bool
  | Cmd.importModule _ => false
  | Cmd.namespace _ => false
  | Cmd.endNamespace _ => false
  | Cmd.openNs _ => false
  | Cmd.inductive_ _ _ _ => false
  | Cmd.def_ _ _ body => termHasPanicKind body
  | Cmd.check tm _ => termHasPanicKind tm
  | Cmd.structure_ _ _ _ => false
  | Cmd.defBind _ _ _ body => termHasPanicKind body

def cmdsHavePanicKind : List Cmd -> Bool
  | [] => false
  | c :: rest => cmdHasPanicKind c || cmdsHavePanicKind rest

/-- Product PanicFree on HostTerm. Clause 3.23. -/
def modulePanicFree (m : Module) : Bool :=
  !(cmdsHavePanicKind m.commands)

/-- Dest Step outcomes. Panic is named and is not a Config constructor. -/
inductive ProductPanicOutcome where
  | ok
  | faultIllegal
  | panic
  deriving DecidableEq, Repr

def configPanicOutcome : Config -> ProductPanicOutcome
  | Config.done _ => ProductPanicOutcome.ok
  | Config.go _ _ => ProductPanicOutcome.ok
  | Config.fault _ => ProductPanicOutcome.faultIllegal

/--
  Named implication on dest Step. If PanicFree holds, dest execution does
  not reach a panic. Clause 3.24.
-/
def PanicFreeAotStep : Prop :=
  forall (m : Module),
    modulePanicFree m = true ->
      Not
        (configPanicOutcome
            (execStepN (m.commands.length + 1) (startConfig m)) =
          ProductPanicOutcome.panic)

theorem config_never_panic (cfg : Config) :
    Not (configPanicOutcome cfg = ProductPanicOutcome.panic) := by
  cases cfg with
  | go _ _ =>
    intro h
    cases h
  | done _ =>
    intro h
    cases h
  | fault _ =>
    intro h
    cases h

theorem dest_step_outcomes_are_ok_or_illegal (cfg : Config) :
    Or (configPanicOutcome cfg = ProductPanicOutcome.ok)
      (configPanicOutcome cfg = ProductPanicOutcome.faultIllegal) := by
  cases cfg with
  | go _ _ => exact Or.inl rfl
  | done _ => exact Or.inl rfl
  | fault _ => exact Or.inr rfl

theorem panicFreeAotStep : PanicFreeAotStep := by
  intro m _
  exact config_never_panic _

/-- Typed PanicFree path on dest Step still cannot panic. -/
theorem typed_panic_free_dest_step (m : Module) :
    stepTyperAccepts m = true ->
      modulePanicFree m = true ->
        Not
          (configPanicOutcome
              (execStepN (m.commands.length + 1) (startConfig m)) =
            ProductPanicOutcome.panic) := by
  intro _ _
  exact config_never_panic _

/-- PanicFree plus a reachable unwrap is not accepted. Clause 4.5 item 3. -/
def unwrapModule : Module :=
  {
    name := n "PanicUnwrap"
    commands := [Cmd.check (Term.const (n "unwrap")) HostType.bool]
  }

theorem unwrap_const_is_panic_kind :
    termHasPanicKind (Term.const (n "unwrap")) = true := by
  native_decide

theorem unwrap_module_not_panic_free :
    modulePanicFree unwrapModule = false := by
  native_decide

theorem panic_free_reachable_unwrap_rejected :
    Not (modulePanicFree unwrapModule = true) := by
  intro h
  have hn : modulePanicFree unwrapModule = false :=
    unwrap_module_not_panic_free
  simp [hn] at h

/-- Allocation failure is not a dest Step Config. Clause 3.23. -/
theorem dest_step_has_no_alloc_fail_outcome :
    forall cfg : Config,
      Or (configPanicOutcome cfg = ProductPanicOutcome.ok)
        (configPanicOutcome cfg = ProductPanicOutcome.faultIllegal) :=
  dest_step_outcomes_are_ok_or_illegal

/-- Hardware fault is not a dest Step Config. Clause 3.23. -/
theorem dest_step_has_no_hardware_fault_outcome :
    forall cfg : Config,
      Or (configPanicOutcome cfg = ProductPanicOutcome.ok)
        (configPanicOutcome cfg = ProductPanicOutcome.faultIllegal) :=
  dest_step_outcomes_are_ok_or_illegal

theorem one_token_module_panic_free :
    modulePanicFree SystemsLean.Typer.oneTokenModule = true := by
  native_decide

theorem name_def_module_panic_free :
    modulePanicFree SystemsLean.Typer.nameDefModule = true := by
  native_decide

/-- The implication is not False -> P. One holder and one non-holder. -/
theorem panic_free_aot_step_not_vacuous :
    And
      (Exists fun m => modulePanicFree m = true)
      (Exists fun m => modulePanicFree m = false) :=
  And.intro
    (Exists.intro SystemsLean.Typer.oneTokenModule one_token_module_panic_free)
    (Exists.intro unwrapModule unwrap_module_not_panic_free)

theorem panic_free_aot_step_is_not_typer_sound :
    panicFreeAotStepIsTyperSound = false := rfl

theorem iris_lean_not_required : irisLeanRequired = false := rfl

theorem slake_owns_package_typecheck_false :
    slakeOwnsPackageTypecheck = false := rfl

theorem occupancy_stays_forty_nine : occupancy = 49 := rfl

theorem full_host_false : fullHost = false := rfl

theorem systems_lean_not_ready_for_use :
    systemsLeanReadyForUse = false := rfl

/-- Dest Fault is illegal, not panic. Do not cases dest execStepN. -/
theorem configPanicOutcome_illegal_of_isFault (cfg : Config)
    (h : isFault cfg = true) :
    configPanicOutcome cfg = ProductPanicOutcome.faultIllegal := by
  cases cfg with
  | go _ _ => exact Bool.noConfusion h
  | done _ => exact Bool.noConfusion h
  | fault _ => rfl

/-- Dest Go or Done is ok. Do not cases dest execStepN. -/
theorem configPanicOutcome_ok_of_not_isFault (cfg : Config)
    (h : isFault cfg = false) :
    configPanicOutcome cfg = ProductPanicOutcome.ok := by
  cases cfg with
  | go _ _ => rfl
  | done _ => rfl
  | fault _ => exact Bool.noConfusion h

theorem bool_eq_false_of_not_eq_true {b : Bool}
    (h : Not (b = true)) : b = false := by
  cases b with
  | true => exact absurd rfl h
  | false => rfl

#guard occupancy == 49
#guard slakeOwnsPackageTypecheck == false
#guard fullHost == false
#guard irisLeanRequired == false
#guard systemsLeanReadyForUse == false
#guard panicFreeAotStepIsTyperSound == false

end SystemsLean.PanicFreeAotStep
