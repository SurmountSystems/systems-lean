/-
  Product TyperSound on dest HostKernel.Step.
  Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  Clause 3.21, Clause 3.22, Clause 4.5 item 10, Clause 6.4 item 8.
  This file does not restate the specification encoding.
  HostKernel.Step is imported. HostKernel is not rewritten.
  Companion fragment stays in SystemsLean.TyperFragment.
  Product Typer.lean imports this module. This file does not import Typer.
  Product typer (slakeChecker / kernelCheck) still uses decreasing fuel.
  Dest Step uses kernelFuel on every command. Fuel-independent commands
  live in TyperSoundStepFuel. Fixture dest Step lives in Typer.lean.
  General later-command fuel monotonicity remains.
  iris-lean is not a dependency. No sorry.
  SPDX: Unlicense
  UNIT_SURFACE host surface. RUNTIME-FS. Module: SystemsLean.TyperSoundStep
  not freestanding C. EDGE-PROP. SKELETON honesty marker.
-/

import SystemsLean.HostKernel
import SystemsLean.HostKernelReduce
import SystemsLean.TyperFragment

namespace SystemsLean.TyperSoundStep

open SystemsLean.HostTerm
open SystemsLean.HostKernel
open SystemsLean.HostKernelReduce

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

/-- Iterate dest stepFn. Dest C slake_HostKernel_stepFn is this walk. -/
def execStepN : Nat -> Config -> Config
  | 0, cfg => cfg
  | Nat.succ n, cfg => execStepN n (stepFn cfg)

/-- Start configuration of a module under dest Step. -/
def startConfig (m : Module) : Config :=
  Config.go emptyEnvState m.commands

/-- Fault under dest Step walk. One extra step turns go [] into done. -/
def reachesFaultStep (m : Module) : Prop :=
  isFault (execStepN (m.commands.length + 1) (startConfig m)) = true

/--
  Dest Step typer. checkCmdN uses kernelFuel on every command, matching
  HostKernel.stepFn and dest slake_HostKernel_stepFn.
-/
def stepCheckD (st : EnvState) : List Cmd -> Bool
  | [] => true
  | c :: rest =>
    match checkCmdN kernelFuel st.env st.defs st.ss c with
    | none => false
    | some st2 =>
      if evalInStep st2.defs c then stepCheckD st2 rest else false

/-- Dest Step accepts a well-formed module whose commands check at kernelFuel. -/
def stepTyperAccepts (m : Module) : Bool :=
  isWellFormed m && stepCheckD emptyEnvState m.commands

/--
  Named implication on dest Step. If the dest typer accepts, iterating
  stepFn does not reach a Fault. Clause 3.21 and Clause 3.22.
-/
def TyperSoundStep : Prop :=
  forall (m : Module),
    stepTyperAccepts m = true -> Not (reachesFaultStep m)

theorem step_is_stepFn (before after : Config) :
    Iff (Step before after) (after = stepFn before) := Iff.rfl

theorem execStepN_succ (n : Nat) (cfg : Config) :
    execStepN (n + 1) cfg = execStepN n (stepFn cfg) :=
  rfl

theorem execStepN_done_stable (n : Nat) (st : EnvState) :
    execStepN n (Config.done st) = Config.done st := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [execStepN, stepFn, ih]

theorem execStepN_fault_stable (n : Nat) (f : Fault) :
    execStepN n (Config.fault f) = Config.fault f := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [execStepN, stepFn, ih]

theorem stepFn_go_of_check
    (st : EnvState) (c : Cmd) (rest : List Cmd) (st2 : EnvState)
    (h : checkCmdN kernelFuel st.env st.defs st.ss c = some st2) :
    stepFn (Config.go st (c :: rest)) = Config.go st2 rest := by
  have hev : evalInStep st2.defs c = true := evalInStep_true st2.defs c
  simp [stepFn, h, hev]

theorem stepFn_fault_of_reject
    (st : EnvState) (c : Cmd) (rest : List Cmd)
    (h : checkCmdN kernelFuel st.env st.defs st.ss c = none) :
    stepFn (Config.go st (c :: rest)) = Config.fault Fault.illegal := by
  simp [stepFn, h]

theorem stepFn_done_of_empty (st : EnvState) :
    stepFn (Config.go st []) = Config.done st :=
  rfl

theorem execStepN_go_cons
    (n : Nat) (st st2 : EnvState) (c : Cmd) (rest : List Cmd)
    (hc : checkCmdN kernelFuel st.env st.defs st.ss c = some st2) :
    execStepN (n + 1) (Config.go st (c :: rest)) =
      execStepN n (Config.go st2 rest) := by
  have hev : evalInStep st2.defs c = true := evalInStep_true st2.defs c
  simp [execStepN, stepFn, hc, hev]

theorem stepCheckD_execStepN
    (st : EnvState) (cmds : List Cmd) :
    stepCheckD st cmds = true ->
      isFault (execStepN (cmds.length + 1) (Config.go st cmds)) = false := by
  induction cmds generalizing st with
  | nil =>
    intro _
    simp [execStepN, stepFn, isFault]
  | cons c rest ih =>
    intro h
    simp [stepCheckD] at h
    cases hc : checkCmdN kernelFuel st.env st.defs st.ss c with
    | none =>
      simp [hc] at h
    | some st2 =>
      simp [hc] at h
      have hev : evalInStep st2.defs c = true := evalInStep_true st2.defs c
      simp [hev] at h
      have hlen : (c :: rest).length + 1 = rest.length + 1 + 1 := rfl
      rw [hlen]
      have hwalk := execStepN_go_cons (rest.length + 1) st st2 c rest hc
      simpa [hwalk] using ih st2 h

theorem typerSoundStep : TyperSoundStep := by
  intro m h hf
  simp [stepTyperAccepts] at h
  cases hw : isWellFormed m with
  | false =>
    simp [hw] at h
  | true =>
    simp [hw] at h
    have nf := stepCheckD_execStepN emptyEnvState m.commands h
    unfold reachesFaultStep startConfig at hf
    exact Bool.noConfusion (Eq.trans nf.symm hf)

/-- Companion fragment implication stays companion. Product Typer imports this. -/
theorem companion_typer_sound_fragment :
    SystemsLean.TyperFragment.TyperSound :=
  SystemsLean.TyperFragment.typer_sound_named_fragment

theorem kernelCheck_cons_check
    (m : Module) (c : Cmd) (rest : List Cmd)
    (heq : m.commands = c :: rest)
    (hk : kernelCheck m = true) :
    Exists fun st2 =>
      checkCmdN kernelFuel [] [] [] c = some st2 := by
  unfold kernelCheck kernelCheckN at hk
  cases hw : isWellFormed m with
  | false =>
    simp [hw] at hk
  | true =>
    simp [hw] at hk
    rw [heq] at hk
    simp [kernelCheckD] at hk
    cases hc : checkCmdN kernelFuel [] [] [] c with
    | none =>
      simp [hc] at hk
    | some st2 =>
      exact Exists.intro st2 rfl

/--
  First dest Step of a kernelCheck-accepted module is Config.go.
  Later commands still use decreasing fuel in kernelCheck and kernelFuel
  in dest Step. Fixture dest Step is in Typer.lean. General
  checkCmdN fuel monotonicity remains.
-/
theorem kernelCheck_first_dest_step
    (m : Module) (c : Cmd) (rest : List Cmd)
    (heq : m.commands = c :: rest)
    (hk : kernelCheck m = true) :
    Exists fun st2 =>
      Step (Config.go emptyEnvState m.commands) (Config.go st2 rest) :=
  Exists.elim (kernelCheck_cons_check m c rest heq hk) fun st2 hc =>
    Exists.intro st2 <| by
      have hev : evalInStep st2.defs c = true := evalInStep_true st2.defs c
      simp [Step, heq, emptyEnvState, stepFn, hc, hev]

/-- One-command modules: kernelCheck and dest stepCheckD use the same fuel. -/
theorem kernelCheck_singleton_stepCheck
    (m : Module) (c : Cmd)
    (heq : m.commands = [c])
    (hk : kernelCheck m = true) :
    stepCheckD emptyEnvState m.commands = true := by
  refine Exists.elim (kernelCheck_cons_check m c [] heq hk) fun st2 hc => ?_
  rw [heq]
  have hev : evalInStep st2.defs c = true := evalInStep_true st2.defs c
  simp [stepCheckD, emptyEnvState, hc, hev]

theorem iris_lean_not_required : irisLeanRequired = false := rfl

theorem slake_owns_package_typecheck_false :
    slakeOwnsPackageTypecheck = false := rfl

theorem occupancy_stays_forty_nine : occupancy = 49 := rfl

theorem full_host_false : fullHost = false := rfl

theorem systems_lean_not_ready_for_use :
    systemsLeanReadyForUse = false := rfl

#guard occupancy == 49
#guard slakeOwnsPackageTypecheck == false
#guard fullHost == false
#guard irisLeanRequired == false
#guard systemsLeanReadyForUse == false

end SystemsLean.TyperSoundStep
