/-
  Companion fragment for TyperSound.
  Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  Clause 3.21, Clause 3.22, Clause 4.5 item 10, Clause 6.4 item 8.
  This file does not restate the specification encoding.
  Companion fragment stays companion. Product Typer.lean imports this.
  Product TyperSound lives in SystemsLean.Typer and dest Step proofs live
  in SystemsLean.TyperSoundStep. Later dest-Step fuel lemmas live in
  TyperSoundStepFuelLater, TyperSoundStepFuelNest, and
  TyperSoundStepFuelKernel. Nested panic kinds live in
  PanicFreeAotStepKindNest and PanicFreeAotStepKindMatch.
  iris-lean is not a dependency. No sorry.
  SPDX: Unlicense
  UNIT_SURFACE host surface. RUNTIME-FS. Module: SystemsLean.TyperFragment
  not freestanding C. EDGE-PROP. SKELETON honesty marker.
-/

namespace SystemsLean.TyperFragment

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

/-- Later-command fuel monotonicity remains. Dest-Step companions own
    those lemmas. This fragment does not claim that proof. -/
def laterCommandFuelMonotonicityProved : Bool := false

/-- Companion programs for the TyperSound implication. Clause 3.22. -/
inductive TyperFragment where
  | oneToken
  | wrongType
  | absentImport
  | threeCtors
  | nameDef
  | illTypedName
  deriving DecidableEq, Repr

/-- Companion typer decision. Accept cases match the product keep fixtures. -/
def typerFragmentAccepts : TyperFragment -> Bool
  | TyperFragment.oneToken => true
  | TyperFragment.wrongType => false
  | TyperFragment.absentImport => false
  | TyperFragment.threeCtors => true
  | TyperFragment.nameDef => true
  | TyperFragment.illTypedName => false

/--
  Companion execution. Reject is not Fault. An accepted fragment does not
  Fault. A rejected fragment Faults when Step still runs the checker.
-/
def typerFragmentReachesFault : TyperFragment -> Bool
  | TyperFragment.oneToken => false
  | TyperFragment.wrongType => true
  | TyperFragment.absentImport => true
  | TyperFragment.threeCtors => false
  | TyperFragment.nameDef => false
  | TyperFragment.illTypedName => true

/--
  Named implication on the companion fragment. If the typer accepts,
  execution does not reach a Fault. Clause 3.22.
-/
def TyperSound : Prop :=
  forall (p : TyperFragment),
    typerFragmentAccepts p = true ->
      typerFragmentReachesFault p = false

theorem typer_sound_named_fragment : TyperSound := by
  intro p h
  cases p with
  | oneToken => rfl
  | wrongType => cases h
  | absentImport => cases h
  | threeCtors => rfl
  | nameDef => rfl
  | illTypedName => cases h

/-- The implication is not False -> P. One holder and one non-holder. -/
theorem typer_sound_fragment_not_vacuous :
    And
      (Exists fun p =>
        And (typerFragmentAccepts p = true)
          (typerFragmentReachesFault p = false))
      (Exists fun p => typerFragmentAccepts p = false) :=
  And.intro
    (Exists.intro TyperFragment.oneToken (And.intro rfl rfl))
    (Exists.intro TyperFragment.wrongType rfl)

theorem iris_lean_not_required : irisLeanRequired = false := rfl

theorem slake_owns_package_typecheck_false :
    slakeOwnsPackageTypecheck = false := rfl

theorem occupancy_stays_forty_nine : occupancy = 49 := rfl

theorem full_host_false : fullHost = false := rfl

theorem systems_lean_not_ready_for_use :
    systemsLeanReadyForUse = false := rfl

theorem later_command_fuel_monotonicity_unproved :
    laterCommandFuelMonotonicityProved = false := rfl

#guard occupancy == 49
#guard slakeOwnsPackageTypecheck == false
#guard fullHost == false
#guard irisLeanRequired == false
#guard systemsLeanReadyForUse == false
#guard laterCommandFuelMonotonicityProved == false

end SystemsLean.TyperFragment
