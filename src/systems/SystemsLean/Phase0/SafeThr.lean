/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.SafeThr
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.12, 3.50, 4.5.
SKELETON honesty marker (unit walk; host elaborator package).
-/

namespace SystemsLean.Phase0.SafeThr

/-- A data race is two threads, one non-atomic location, a write, no happens-before. -/
structure RaceFacts where
  twoThreads : Bool
  oneLocation : Bool
  notAtomic : Bool
  atLeastOneWrite : Bool
  noHappensBefore : Bool
  deriving DecidableEq, Repr

def isDataRace (r : RaceFacts) : Bool :=
  r.twoThreads
    && r.oneLocation
    && r.notAtomic
    && r.atLeastOneWrite
    && r.noHappensBefore

/-- SafeThr: no data race on a non-atomic cell, atomics follow program order. -/
structure SafeThrFacts where
  race : RaceFacts
  atomicsFollowProgramOrder : Bool
  deriving DecidableEq, Repr

def SafeThr.holds (f : SafeThrFacts) : Bool :=
  (!(isDataRace f.race)) && f.atomicsFollowProgramOrder

/-- No data race: at least one Clause 3.12 race conjunct is absent. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.12. -/
inductive NotDataRace : RaceFacts -> Prop where
  | notTwoThreads (r : RaceFacts) (h : r.twoThreads = false) : NotDataRace r
  | notOneLocation (r : RaceFacts) (h : r.oneLocation = false) : NotDataRace r
  | isAtomic (r : RaceFacts) (h : r.notAtomic = false) : NotDataRace r
  | noWrite (r : RaceFacts) (h : r.atLeastOneWrite = false) : NotDataRace r
  | happensBefore (r : RaceFacts) (h : r.noHappensBefore = false) :
      NotDataRace r

/-- Atomic operations follow program order. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.12. -/
inductive AtomicsFollow : Bool -> Prop where
  | yes : AtomicsFollow true

/-- SafeThr judgment as proofs of Clause 3.12 conjuncts. Not
SafeThr.holds = true. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.12. -/
structure SafeThr.Ok (f : SafeThrFacts) : Prop where
  noRace : NotDataRace f.race
  order : AtomicsFollow f.atomicsFollowProgramOrder

def noRace : RaceFacts where
  twoThreads := false
  oneLocation := true
  notAtomic := true
  atLeastOneWrite := true
  noHappensBefore := true

def raceOnNonAtomic : RaceFacts where
  twoThreads := true
  oneLocation := true
  notAtomic := true
  atLeastOneWrite := true
  noHappensBefore := true

def safeNoRace : SafeThrFacts where
  race := noRace
  atomicsFollowProgramOrder := true

def unsafeRace : SafeThrFacts where
  race := raceOnNonAtomic
  atomicsFollowProgramOrder := true

def atomicsIgnoreProgramOrder : SafeThrFacts where
  race := noRace
  atomicsFollowProgramOrder := false

def raceAtomicLocation : RaceFacts :=
  { raceOnNonAtomic with notAtomic := false }

def raceNoWrite : RaceFacts :=
  { raceOnNonAtomic with atLeastOneWrite := false }

def raceHasHappensBefore : RaceFacts :=
  { raceOnNonAtomic with noHappensBefore := false }

def raceTwoLocations : RaceFacts :=
  { raceOnNonAtomic with oneLocation := false }

def raceOneThread : RaceFacts :=
  { raceOnNonAtomic with twoThreads := false }

def unsafeRaceAndIgnoreOrder : SafeThrFacts where
  race := raceOnNonAtomic
  atomicsFollowProgramOrder := false

def safeAtomicLocation : SafeThrFacts where
  race := raceAtomicLocation
  atomicsFollowProgramOrder := true

def threadSharedIsProcessShared : Bool := false

end SystemsLean.Phase0.SafeThr
