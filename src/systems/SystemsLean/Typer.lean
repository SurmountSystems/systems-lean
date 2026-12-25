/-
  Product typer of one HostTerm IR token.
  Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.lean
  Clause 5 item 17 and Clause 6.4 item 8.
  This file does not restate the specification encoding.
  The product typer is not finished. Full TyperSound still lags.
  iris-lean is not a dependency.
  SPDX: Unlicense
  UNIT_SURFACE host surface. Module: SystemsLean.Typer
  not freestanding C. MULT-1.
-/

import SystemsLean.HostKernel

namespace SystemsLean.Typer

open SystemsLean.HostTerm
open SystemsLean.HostKernel

/-- Clause 5 item 17 does not require the product typer to be finished. -/
def productTyperFinished : Bool := false

/-- One HostTerm IR token: the multiplicity-1 constructor. -/
def oneIrToken : Term := Term.const (n "mult1")

/-- Import Mult, then check that one token at HostType.mult. -/
def oneTokenModule : Module :=
  {
    name := n "TyperOne"
    commands := [
      Cmd.importModule (n "SystemsLean.Mult"),
      Cmd.check oneIrToken HostType.mult
    ]
  }

/-- Same token at Nat is Reject. -/
def wrongTypeModule : Module :=
  {
    name := n "TyperOne"
    commands := [
      Cmd.importModule (n "SystemsLean.Mult"),
      Cmd.check oneIrToken HostType.nat
    ]
  }

/-- Same token with no Mult import is Reject. -/
def absentModule : Module :=
  {
    name := n "TyperOne"
    commands := [
      Cmd.check oneIrToken HostType.mult
    ]
  }

/-- The product typer accepts this one MULT-1 token. -/
def typeOneToken : Bool := kernelCheck oneTokenModule

/-- A Nat expected type is Reject. -/
def rejectWrongType : Bool := !(kernelCheck wrongTypeModule)

/-- The same token with no Mult import is Reject. -/
def rejectAbsent : Bool := !(kernelCheck absentModule)

def oneTokenChecks : Bool :=
  typeOneToken && rejectWrongType && rejectAbsent && !productTyperFinished

#guard typeOneToken == true
#guard rejectWrongType == true
#guard rejectAbsent == true
#guard productTyperFinished == false
#guard oneTokenChecks == true

theorem productTyperFinished_false : productTyperFinished = false := rfl

/-- kernelCheckD is not decide-reducible (lake stuck at kernelCheckD). -/
theorem typeOneToken_true : typeOneToken = true := by native_decide

theorem rejectWrongType_true : rejectWrongType = true := by native_decide

theorem rejectAbsent_true : rejectAbsent = true := by native_decide

theorem oneTokenChecks_true : oneTokenChecks = true := by native_decide

end SystemsLean.Typer
