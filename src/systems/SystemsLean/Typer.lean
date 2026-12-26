/-
  Product typer of HostTerm IR: Mult constructors and one typed def.
  Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.lean
  Clause 5 item 17, Clause 6.4 item 8, Clause 3.21, Clause 3.22.
  This file does not restate the specification encoding.
  The product typer is not finished. Full TyperSound still lags.
  iris-lean is not a dependency.
  SPDX: Unlicense
  UNIT_SURFACE host surface. Module: SystemsLean.Typer
  not freestanding C. MULT-0 MULT-1 MULT-OMEGA. typed keep.
-/

import SystemsLean.HostKernel
import SystemsLean.HostKernelReduce

namespace SystemsLean.Typer

open SystemsLean.HostTerm
open SystemsLean.HostKernel
open SystemsLean.HostKernelReduce

/-- Honesty: ElabMeet living def stays false. Local pin. -/
def slakeOwnsPackageTypecheck : Bool := false

/-- Occupancy stays 49 names. This module does not mill. -/
def occupancy : Nat := 49

/-- FullHost stays false. -/
def fullHost : Bool := false

/-- Local residual-free pin. DualResidual owns product free. -/
def residualFreeClaimed : Bool := false

/-- iris-lean is not required and is not a dependency. -/
def irisLeanRequired : Bool := false

/-- HostKernel.Step is environment threading of Env, DefEnv, and Structs. -/
def hostKernelStepIsEnvThreading : Bool := true

/-- Product match stays false while HostKernel.Step is env threading. -/
def productTyperMatchesStep : Bool :=
  !hostKernelStepIsEnvThreading

/-- The name TyperSound is required. Clause 3.22. -/
def typerSoundNamed : Bool := true

/-- Full product TyperSound still lags. Companion fragment is not this. -/
def typerSoundProduct : Bool := false

/-- The name TyperSound. Product implication is not claimed. -/
def TyperSound : Prop := typerSoundProduct = true

/-- True only when the typer matches Clause 3.21 Step and TyperSound holds. -/
def productTyperFinished : Bool :=
  productTyperMatchesStep && typerSoundProduct

/-- Product typer decision: Slake checker, same as kernelCheck. -/
def productTyperCheck (m : Module) : Bool := slakeChecker m

/-- One HostTerm IR token: the multiplicity-1 constructor. -/
def oneIrToken : Term := Term.const (n "mult1")

/-- Multiplicity-0 constructor. -/
def zeroIrToken : Term := Term.const (n "mult0")

/-- Multiplicity-omega constructor. -/
def omegaIrToken : Term := Term.const (n "multOmega")

/-- Import Mult, then check that one token at HostType.mult. -/
def oneTokenModule : Module :=
  {
    name := n "TyperOneToken"
    commands := [
      Cmd.importModule (n "SystemsLean.Mult"),
      Cmd.check oneIrToken HostType.mult
    ]
  }

/-- Same token at Nat is Reject. -/
def wrongTypeModule : Module :=
  {
    name := n "TyperWrongType"
    commands := [
      Cmd.importModule (n "SystemsLean.Mult"),
      Cmd.check oneIrToken HostType.nat
    ]
  }

/-- Same token with no Mult import is Reject. -/
def absentModule : Module :=
  {
    name := n "TyperAbsent"
    commands := [
      Cmd.check oneIrToken HostType.mult
    ]
  }

def typeOneToken : Bool := productTyperCheck oneTokenModule

def rejectWrongType : Bool := !(productTyperCheck wrongTypeModule)

def rejectAbsent : Bool := !(productTyperCheck absentModule)

/-- Typed keep of all three Mult constructors at HostType.mult. -/
def threeCtorModule : Module :=
  {
    name := n "TyperMultCtors"
    commands := [
      Cmd.importModule (n "SystemsLean.Mult"),
      Cmd.check zeroIrToken HostType.mult,
      Cmd.check oneIrToken HostType.mult,
      Cmd.check omegaIrToken HostType.mult
    ]
  }

def typeMultCtors : Bool := productTyperCheck threeCtorModule

/-- Typed keep of one Cmd.def_: name : Mult -> String. -/
def nameDefModule : Module :=
  {
    name := n "TyperNameDef"
    commands := [
      Cmd.inductive_ (n "Mult") HostTerm.multCtors [],
      Cmd.def_ (n "name")
        (some (HostType.arrow HostType.mult HostType.string))
        (Term.match_ (Term.var (n "m")) [
          (Pat.ctor0 (n "mult0"), Term.litString "MULT-0"),
          (Pat.ctor0 (n "mult1"), Term.litString "MULT-1"),
          (Pat.ctor0 (n "multOmega"), Term.litString "MULT-OMEGA")
        ])
    ]
  }

def typeNameDef : Bool := productTyperCheck nameDefModule

/-- Fail closed: Nat arms at String. -/
def badNameDefModule : Module :=
  {
    name := n "TyperBadName"
    commands := [
      Cmd.inductive_ (n "Mult") HostTerm.multCtors [],
      Cmd.def_ (n "name")
        (some (HostType.arrow HostType.mult HostType.string))
        (Term.match_ (Term.var (n "m")) [
          (Pat.ctor0 (n "mult0"), Term.litNat 0),
          (Pat.ctor0 (n "mult1"), Term.litNat 1),
          (Pat.ctor0 (n "multOmega"), Term.litNat 2)
        ])
    ]
  }

def rejectIllTypedName : Bool := !(productTyperCheck badNameDefModule)

def oneTokenChecks : Bool :=
  typeOneToken && rejectWrongType && rejectAbsent && !productTyperFinished

/-- Typed keep plus fail-closed honesty. Product typer is not finished. -/
def typedKeepChecks : Bool :=
  oneTokenChecks && typeMultCtors && typeNameDef && rejectIllTypedName
    && !irisLeanRequired && occupancy == 49 && !fullHost
    && !slakeOwnsPackageTypecheck && !residualFreeClaimed
    && !productTyperMatchesStep && !typerSoundProduct
    && hostKernelStepIsEnvThreading && typerSoundNamed

#guard typeOneToken == true
#guard rejectWrongType == true
#guard rejectAbsent == true
#guard typeMultCtors == true
#guard typeNameDef == true
#guard rejectIllTypedName == true
#guard productTyperFinished == false
#guard oneTokenChecks == true
#guard typedKeepChecks == true
#guard hostKernelStepIsEnvThreading == true
#guard typerSoundNamed == true
#guard productTyperMatchesStep == false
#guard typerSoundProduct == false

/-- HostKernel.Step is the environment triple. That is not Clause 3.21 Step. -/
theorem hostKernelStep_is_env_triple :
    HostKernel.Step = Prod Env (Prod DefEnv Structs) := rfl

theorem host_kernel_step_is_env_threading :
    hostKernelStepIsEnvThreading = true := rfl

theorem productTyperFinished_false : productTyperFinished = false := rfl

theorem product_typer_matches_step_false :
    productTyperMatchesStep = false := rfl

theorem typer_sound_named : typerSoundNamed = true := rfl

theorem typer_sound_product_false : typerSoundProduct = false := rfl

theorem typer_sound_not_product : Not TyperSound := by
  intro h
  exact Bool.noConfusion h

theorem iris_lean_not_required : irisLeanRequired = false := rfl

theorem slake_owns_package_typecheck_false :
    slakeOwnsPackageTypecheck = false := rfl

theorem occupancy_stays_forty_nine : occupancy = 49 := rfl

theorem full_host_false : fullHost = false := rfl

theorem residual_free_claimed_false : residualFreeClaimed = false := rfl

theorem typeOneToken_true : typeOneToken = true := by native_decide

theorem rejectWrongType_true : rejectWrongType = true := by native_decide

theorem rejectAbsent_true : rejectAbsent = true := by native_decide

theorem typeMultCtors_true : typeMultCtors = true := by native_decide

theorem typeNameDef_true : typeNameDef = true := by native_decide

theorem rejectIllTypedName_true : rejectIllTypedName = true := by native_decide

theorem oneTokenChecks_true : oneTokenChecks = true := by native_decide

theorem typedKeepChecks_true : typedKeepChecks = true := by native_decide

end SystemsLean.Typer
