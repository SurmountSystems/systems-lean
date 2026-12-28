/-
  Dest remaining-fuel walk. Dest C slake_HostKernel_stepFn uses remaining
  from before.fuel, not kernelFuel() on every command.
  Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  Clause 3.21, Clause 3.22, Clause 3.24, Clause 6.4 item 8.
  This file does not restate the specification encoding.
  HostKernel.Step is imported. HostKernel is not rewritten.
  Dest C is Quant write set. Dest C is not edited here.
  Dest C CHECK/DEF/DEFBIND use dest checkTermN (inferTermN then
  hostTypeEq). termOkN stays well-formedness. Dest C is not claimed
  to match Lean checkCmdN (missing Lean command tags; dest DEF is
  not checkFunBodyN). This Lean remaining-fuel model still uses Lean checkCmdN.
  Lean HostKernel.stepFn still uses kernelFuel every command.
  Dest remaining-fuel later-command monotonicity is proved.
  iris-lean is not a dependency. No sorry.
  SPDX: Unlicense
  UNIT_SURFACE host surface. RUNTIME-FS. Module: SystemsLean.DestRemainingFuel
  not freestanding C. EDGE-RUNTIME. SKELETON honesty marker.
-/

import SystemsLean.HostKernel
import SystemsLean.HostKernelReduce

namespace SystemsLean.DestRemainingFuel

open SystemsLean.HostTerm
open SystemsLean.HostKernel
open SystemsLean.HostKernelReduce

def occupancy : Nat := 49
def slakeOwnsPackageTypecheck : Bool := false
def irisLeanRequired : Bool := false
def fullHost : Bool := false
def systemsLeanReadyForUse : Bool := false

/-- Lean HostKernel.stepFn still uses kernelFuel on every command. -/
def leanHostKernelStepFnUsesKernelFuel : Bool := true

/-- Dest C has dest checkTermN. Not claimed equal to Lean checkCmdN. -/
def destCMatchesLeanCheckCmdN : Bool := false

/-- Dest remaining-fuel later-command monotonicity. Dest C remaining
    replaced kernelFuel() at dest stepFn. -/
def laterCommandFuelMonotonicityProved : Bool := true

inductive DestRemainingTag where
  | go
  | done
  | fault
  deriving DecidableEq, Repr

/-- Dest C Config has a fuel field. Lean HostKernel.Config does not. -/
structure DestRemainingConfig where
  tag : DestRemainingTag
  st : EnvState
  rest : List Cmd
  fuel : Nat

def destRemainingIsFault (cfg : DestRemainingConfig) : Bool :=
  match cfg.tag with
  | DestRemainingTag.fault => true
  | DestRemainingTag.go => false
  | DestRemainingTag.done => false

/-- One dest remaining-fuel step. Twin of dest C slake_HostKernel_stepFn. -/
def destRemainingStepFn (before : DestRemainingConfig) : DestRemainingConfig :=
  match before.tag with
  | DestRemainingTag.fault => before
  | DestRemainingTag.done => before
  | DestRemainingTag.go =>
    match before.rest with
    | [] =>
      {
        tag := DestRemainingTag.done
        st := before.st
        rest := []
        fuel := before.fuel
      }
    | c :: rest =>
      match checkCmdN before.fuel before.st.env before.st.defs before.st.ss c with
      | none =>
        {
          tag := DestRemainingTag.fault
          st := before.st
          rest := []
          fuel := before.fuel
        }
      | some st2 =>
        match before.fuel with
        | 0 =>
          {
            tag := DestRemainingTag.fault
            st := before.st
            rest := []
            fuel := before.fuel
          }
        | Nat.succ n =>
          if evalInStep st2.defs c then
            { tag := DestRemainingTag.go, st := st2, rest := rest, fuel := n }
          else
            {
              tag := DestRemainingTag.fault
              st := before.st
              rest := []
              fuel := before.fuel
            }

/-- Multi-step dest remaining-fuel. Twin of dest C slake_HostKernel_execGo. -/
def destRemainingExecGo (fuel : Nat) (st : EnvState) :
    List Cmd -> DestRemainingConfig
  | [] =>
    { tag := DestRemainingTag.done, st := st, rest := [], fuel := fuel }
  | c :: rest =>
    match checkCmdN fuel st.env st.defs st.ss c with
    | none =>
      { tag := DestRemainingTag.fault, st := st, rest := [], fuel := fuel }
    | some st2 =>
      match fuel with
      | 0 =>
        { tag := DestRemainingTag.fault, st := st, rest := [], fuel := fuel }
      | Nat.succ n =>
        if evalInStep st2.defs c then
          destRemainingExecGo n st2 rest
        else
          { tag := DestRemainingTag.fault, st := st, rest := [], fuel := fuel }

def destRemainingExecN : Nat -> DestRemainingConfig -> DestRemainingConfig
  | 0, cfg => cfg
  | Nat.succ n, cfg => destRemainingExecN n (destRemainingStepFn cfg)

theorem occupancy_stays_forty_nine : occupancy = 49 := rfl

theorem slake_owns_package_typecheck_false :
    slakeOwnsPackageTypecheck = false := rfl

theorem iris_lean_not_required : irisLeanRequired = false := rfl

theorem full_host_false : fullHost = false := rfl

theorem systems_lean_not_ready_for_use :
    systemsLeanReadyForUse = false := rfl

theorem dest_c_does_not_match_lean_checkCmdN :
    destCMatchesLeanCheckCmdN = false := rfl

theorem lean_hostKernel_stepFn_uses_kernelFuel_true :
    leanHostKernelStepFnUsesKernelFuel = true := rfl

theorem later_command_fuel_monotonicity_bool_true :
    laterCommandFuelMonotonicityProved = true := rfl

/-- Lean HostKernel.stepFn still uses kernelFuel. HostKernel is closed. -/
theorem lean_hostKernel_stepFn_go_cons_uses_kernelFuel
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

/-- Dest remaining-fuel step uses remaining, not kernelFuel. -/
theorem destRemainingStepFn_go_cons_uses_remaining
    (st : EnvState) (c : Cmd) (rest : List Cmd) (fuel : Nat) :
    destRemainingStepFn
        {
          tag := DestRemainingTag.go
          st := st
          rest := c :: rest
          fuel := fuel
        } =
      match checkCmdN fuel st.env st.defs st.ss c with
      | none =>
        {
          tag := DestRemainingTag.fault
          st := st
          rest := []
          fuel := fuel
        }
      | some st2 =>
        match fuel with
        | 0 =>
          {
            tag := DestRemainingTag.fault
            st := st
            rest := []
            fuel := fuel
          }
        | Nat.succ n =>
          if evalInStep st2.defs c then
            { tag := DestRemainingTag.go, st := st2, rest := rest, fuel := n }
          else
            {
              tag := DestRemainingTag.fault
              st := st
              rest := []
              fuel := fuel
            } :=
  rfl

/-- Successful dest remaining-fuel step decreases remaining by one. -/
theorem destRemainingStepFn_go_cons_succ_fuel
    (st : EnvState) (c : Cmd) (rest : List Cmd) (n : Nat)
    (st2 : EnvState)
    (h : checkCmdN (Nat.succ n) st.env st.defs st.ss c = some st2) :
    (destRemainingStepFn
        {
          tag := DestRemainingTag.go
          st := st
          rest := c :: rest
          fuel := Nat.succ n
        }).fuel =
      n := by
  simp [destRemainingStepFn, h, evalInStep_true]

theorem destRemainingStepFn_go_cons_succ_fuel_le
    (st : EnvState) (c : Cmd) (rest : List Cmd) (n : Nat)
    (st2 : EnvState)
    (h : checkCmdN (Nat.succ n) st.env st.defs st.ss c = some st2) :
    (destRemainingStepFn
        {
          tag := DestRemainingTag.go
          st := st
          rest := c :: rest
          fuel := Nat.succ n
        }).fuel <=
      Nat.succ n := by
  have hf := destRemainingStepFn_go_cons_succ_fuel st c rest n st2 h
  simp [hf]

/-- Dest remaining-fuel is monotonic: later remaining is at most earlier. -/
theorem destRemainingStepFn_fuel_le (before : DestRemainingConfig) :
    (destRemainingStepFn before).fuel <= before.fuel := by
  cases ht : before.tag with
  | fault =>
    simp [destRemainingStepFn, ht]
  | done =>
    simp [destRemainingStepFn, ht]
  | go =>
    cases hr : before.rest with
    | nil =>
      simp [destRemainingStepFn, ht, hr]
    | cons c rest =>
      simp [destRemainingStepFn, ht, hr]
      cases hck :
          checkCmdN before.fuel before.st.env before.st.defs before.st.ss c with
      | none =>
        simp
      | some st2 =>
        cases hf : before.fuel with
        | zero =>
          simp
        | succ n =>
          simp [evalInStep_true]

/-- Dest remaining-fuel walk: remaining after later commands is at most fuel. -/
theorem destRemainingExecGo_fuel_le
    (fuel : Nat) (st : EnvState) (cmds : List Cmd) :
    (destRemainingExecGo fuel st cmds).fuel <= fuel := by
  induction cmds generalizing fuel st with
  | nil =>
    simp [destRemainingExecGo]
  | cons c rest ih =>
    simp [destRemainingExecGo]
    cases checkCmdN fuel st.env st.defs st.ss c with
    | none =>
      simp
    | some st2 =>
      cases fuel with
      | zero =>
        simp
      | succ n =>
        simp [evalInStep_true]
        have h := ih n st2
        exact Nat.le_trans h (Nat.le_succ n)

/-- Iterated dest remaining-fuel stepFn is monotonic in remaining. -/
theorem destRemainingExecN_fuel_le (n : Nat) (cfg : DestRemainingConfig) :
    (destRemainingExecN n cfg).fuel <= cfg.fuel := by
  induction n generalizing cfg with
  | zero =>
    simp [destRemainingExecN]
  | succ k ih =>
    have hs := destRemainingStepFn_fuel_le cfg
    have hi := ih (destRemainingStepFn cfg)
    simp [destRemainingExecN]
    exact Nat.le_trans hi hs

/-- Dest remaining-fuel later-command monotonicity. Remaining after dest
    stepFn is at most remaining before. Not a Bool pin. -/
theorem later_command_fuel_monotonicity_proved (before : DestRemainingConfig) :
    (destRemainingStepFn before).fuel <= before.fuel :=
  destRemainingStepFn_fuel_le before

/-- Dest remaining-fuel walk Faults iff Lean execGo Faults. Lean checkCmdN. -/
theorem destRemainingExecGo_isFault_eq
    (fuel : Nat) (st : EnvState) (cmds : List Cmd) :
    destRemainingIsFault (destRemainingExecGo fuel st cmds) =
      isFault (execGo fuel st cmds) := by
  induction cmds generalizing fuel st with
  | nil =>
    simp [destRemainingExecGo, destRemainingIsFault, execGo, isFault]
  | cons c rest ih =>
    simp [destRemainingExecGo, execGo]
    cases checkCmdN fuel st.env st.defs st.ss c with
    | none =>
      simp [destRemainingIsFault, isFault]
    | some st2 =>
      cases fuel with
      | zero =>
        simp [destRemainingIsFault, isFault]
      | succ n =>
        simp [evalInStep_true]
        exact ih n st2

theorem destRemainingExecGo_zero_cons_is_fault
    (st : EnvState) (c : Cmd) (rest : List Cmd) :
    destRemainingIsFault (destRemainingExecGo 0 st (c :: rest)) = true := by
  simp [destRemainingExecGo]
  cases checkCmdN 0 st.env st.defs st.ss c with
  | none =>
    simp [destRemainingIsFault]
  | some st2 =>
    simp [destRemainingIsFault]

/-- Later command after a dummy import sees remaining 0, not kernelFuel. -/
theorem dest_remaining_dummy_then_litNat_is_fault
    (st : EnvState) :
    destRemainingIsFault
        (destRemainingExecGo (Nat.succ 0) st
          [
            Cmd.importModule (n "Dummy"),
            Cmd.check (Term.litNat 0) HostType.nat
          ]) =
      true := by
  have himp :
      checkCmdN (Nat.succ 0) st.env st.defs st.ss
          (Cmd.importModule (n "Dummy")) =
        some { env := st.env, defs := st.defs, ss := st.ss } :=
    rfl
  have hlit :
      checkCmdN 0 st.env st.defs st.ss
          (Cmd.check (Term.litNat 0) HostType.nat) =
        none :=
    rfl
  simp [destRemainingExecGo, destRemainingIsFault, himp, evalInStep_true, hlit]

theorem dest_remaining_execN_dummy_litNat_is_fault :
    destRemainingIsFault
        (destRemainingExecN (Nat.succ (Nat.succ 0))
          {
            tag := DestRemainingTag.go
            st := emptyEnvState
            rest :=
              [
                Cmd.importModule (n "Dummy"),
                Cmd.check (Term.litNat 0) HostType.nat
              ]
            fuel := Nat.succ 0
          }) =
      true := by
  native_decide

/-- Dest remaining-fuel never panics. Dest Config has no panic constructor. -/
inductive DestRemainingOutcome where
  | ok
  | faultIllegal
  | panic
  deriving DecidableEq, Repr

def destRemainingOutcome (cfg : DestRemainingConfig) : DestRemainingOutcome :=
  match cfg.tag with
  | DestRemainingTag.done => DestRemainingOutcome.ok
  | DestRemainingTag.go => DestRemainingOutcome.ok
  | DestRemainingTag.fault => DestRemainingOutcome.faultIllegal

theorem destRemainingOutcome_never_panic (cfg : DestRemainingConfig) :
    Not (destRemainingOutcome cfg = DestRemainingOutcome.panic) := by
  unfold destRemainingOutcome
  split <;> intro h <;> cases h

theorem destRemainingExecGo_never_panic
    (fuel : Nat) (st : EnvState) (cmds : List Cmd) :
    Not
      (destRemainingOutcome (destRemainingExecGo fuel st cmds) =
        DestRemainingOutcome.panic) :=
  destRemainingOutcome_never_panic _

#guard occupancy == 49
#guard slakeOwnsPackageTypecheck == false
#guard irisLeanRequired == false
#guard systemsLeanReadyForUse == false
#guard laterCommandFuelMonotonicityProved == true
#guard leanHostKernelStepFnUsesKernelFuel == true
#guard destCMatchesLeanCheckCmdN == false

end SystemsLean.DestRemainingFuel
