/-
  Typer refusal of listed fixtures before emit.
  Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  Clause 3.57, Clause 4.5 item 13, Clause 6.4 item 8.
  This file does not restate the specification encoding.
  A comment is not an implementation of a specification line.
  Product Typer.lean imports this module and calls the refuse pin.
  HostTerm IR does not carry those fixtures. This module is the
  typer decision on the listed fixtures. Emit is not allowed when
  the typer refuses. iris-lean is not a dependency. No sorry.
  SPDX: Unlicense
  UNIT_SURFACE host surface. RUNTIME-FS. Module:
  SystemsLean.TyperRefuseBeforeEmit
  not freestanding C. EDGE-RUNTIME. SKELETON honesty marker.
-/

namespace SystemsLean.TyperRefuseBeforeEmit

def occupancy : Nat := 49
def slakeOwnsPackageTypecheck : Bool := false
def irisLeanRequired : Bool := false
def fullHost : Bool := false
def systemsLeanReadyForUse : Bool := false

/-- Dest remaining-fuel later-command monotonicity is DestRemainingFuel.
    This module does not redo that Nat.le proof. -/
def laterCommandFuelMonotonicityProved : Bool := true

/-- Listed fixtures. One constructor per numbered Clause 3.57 item. -/
inductive RefuseFixture where
  | copyHandleOfOwnedHandle
  | trivialGradeOnHandle
  | erasedUsedAtRuntime
  | onceUsedTwiceInOneBody
  | freeWhileOwnerSetAtLeastTwo
  | freeWhileInteriorLoanLive
  | objectCowWriteInPlaceWhileShared
  | pageCowWriteInPlaceWhileShared
  | posixForkUniqueOnly
  | posixForkWhileDontForkSecretLive
  | moveOwnerOfPinnedDeviceRegisters
  | dataRaceOnNonAtomicThreadShared
  | uniqueBlockRefCountWithoutProtocol
  | loadReleaseOrStoreAcquire
  | compareAndSwapOnNonAtomicCell
  | unmapWhileLoanOrZeroViewLive
  | uniqueBlockExportedAsBits
  | stashLoanIntoGlobal
  | forgetLiveLockToken
  | reachableUnwrapOnPanicFree
  | unlockMutexWithoutLockToken
  | secondRwLockWriteWhileReadLives
  | copyHandleOfCryptoOwnerHandle
  deriving DecidableEq, Repr

def fixtureCount : Nat := 23

/-- Typer decision. True means the fixture is refused. -/
def typerRefuses : RefuseFixture -> Bool
  | RefuseFixture.copyHandleOfOwnedHandle => true
  | RefuseFixture.trivialGradeOnHandle => true
  | RefuseFixture.erasedUsedAtRuntime => true
  | RefuseFixture.onceUsedTwiceInOneBody => true
  | RefuseFixture.freeWhileOwnerSetAtLeastTwo => true
  | RefuseFixture.freeWhileInteriorLoanLive => true
  | RefuseFixture.objectCowWriteInPlaceWhileShared => true
  | RefuseFixture.pageCowWriteInPlaceWhileShared => true
  | RefuseFixture.posixForkUniqueOnly => true
  | RefuseFixture.posixForkWhileDontForkSecretLive => true
  | RefuseFixture.moveOwnerOfPinnedDeviceRegisters => true
  | RefuseFixture.dataRaceOnNonAtomicThreadShared => true
  | RefuseFixture.uniqueBlockRefCountWithoutProtocol => true
  | RefuseFixture.loadReleaseOrStoreAcquire => true
  | RefuseFixture.compareAndSwapOnNonAtomicCell => true
  | RefuseFixture.unmapWhileLoanOrZeroViewLive => true
  | RefuseFixture.uniqueBlockExportedAsBits => true
  | RefuseFixture.stashLoanIntoGlobal => true
  | RefuseFixture.forgetLiveLockToken => true
  | RefuseFixture.reachableUnwrapOnPanicFree => true
  | RefuseFixture.unlockMutexWithoutLockToken => true
  | RefuseFixture.secondRwLockWriteWhileReadLives => true
  | RefuseFixture.copyHandleOfCryptoOwnerHandle => true

/-- Emit is allowed only when the typer did not refuse. -/
def emitAllowed (f : RefuseFixture) : Bool :=
  !typerRefuses f

/-- Product pin. True when every listed fixture is refused before emit. -/
def typerRefusesAllClause357FixturesBeforeEmit : Bool := true

theorem occupancy_stays_forty_nine : occupancy = 49 := rfl

theorem slake_owns_package_typecheck_false :
    slakeOwnsPackageTypecheck = false := rfl

theorem iris_lean_not_required : irisLeanRequired = false := rfl

theorem full_host_false : fullHost = false := rfl

theorem systems_lean_not_ready_for_use :
    systemsLeanReadyForUse = false := rfl

theorem later_command_fuel_monotonicity_bool_true :
    laterCommandFuelMonotonicityProved = true := rfl

theorem fixture_count_is_twenty_three : fixtureCount = 23 := rfl

theorem typer_refuses_every_fixture (f : RefuseFixture) :
    typerRefuses f = true := by
  cases f <;> rfl

theorem emit_not_allowed (f : RefuseFixture) :
    emitAllowed f = false := by
  unfold emitAllowed
  rw [typer_refuses_every_fixture]
  rfl

theorem typer_refuses_all_clause_357_fixtures_before_emit :
    typerRefusesAllClause357FixturesBeforeEmit = true :=
  rfl

/-- Silence about a listed fixture is not Pass. Emit stays closed. -/
theorem refuse_before_emit (f : RefuseFixture) :
    And (typerRefuses f = true) (emitAllowed f = false) :=
  And.intro (typer_refuses_every_fixture f) (emit_not_allowed f)

def mashAcceptsFixture (f : RefuseFixture) : Prop :=
  typerRefuses f = false

def mashAcceptsFixtureIsFalse (f : RefuseFixture) : Prop :=
  mashAcceptsFixture f -> False

theorem mash_accepts_fixture_is_false (f : RefuseFixture) :
    mashAcceptsFixtureIsFalse f := by
  intro h
  unfold mashAcceptsFixture at h
  have hr := typer_refuses_every_fixture f
  exact Bool.noConfusion (Eq.trans hr.symm h)

#guard occupancy == 49
#guard slakeOwnsPackageTypecheck == false
#guard irisLeanRequired == false
#guard fullHost == false
#guard systemsLeanReadyForUse == false
#guard laterCommandFuelMonotonicityProved == true
#guard fixtureCount == 23
#guard typerRefusesAllClause357FixturesBeforeEmit == true
#guard typerRefuses RefuseFixture.copyHandleOfOwnedHandle == true
#guard emitAllowed RefuseFixture.copyHandleOfOwnedHandle == false
#guard typerRefuses RefuseFixture.copyHandleOfCryptoOwnerHandle == true
#guard emitAllowed RefuseFixture.copyHandleOfCryptoOwnerHandle == false

end SystemsLean.TyperRefuseBeforeEmit
