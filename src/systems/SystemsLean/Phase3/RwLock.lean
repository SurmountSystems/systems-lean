/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase3.RwLock
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.12, 3.35, 3.5, 3.57, 4.5, 6.4 item 26.
SKELETON honesty marker (unit walk; host elaborator package).
RwLock type model. Many LoanShared or one LoanMut, not both.
-/

namespace SystemsLean.Phase3.RwLock

structure RwLockId where
  val : Nat
  deriving DecidableEq, Repr

/-- Readers and at most one writer. A write needs no reader and no writer. -/
structure RwLock where
  id : RwLockId
  readers : Nat
  writer : Bool
  deriving DecidableEq, Repr

def writePermitted (r : RwLock) : Bool :=
  (r.readers == 0) && (r.writer == false)

def sampleIdle : RwLock where
  id := { val := 1 }
  readers := 0
  writer := false

def sampleTwoReaders : RwLock where
  id := { val := 1 }
  readers := 2
  writer := false

def sampleWriter : RwLock where
  id := { val := 1 }
  readers := 0
  writer := true

def sampleWriterWhileReaders : RwLock where
  id := { val := 1 }
  readers := 1
  writer := true

def secondRwLockWriteWhileReadLivesAccepted : Bool := false

def rwLockFairnessClaimed : Bool := false

def rwLockModelExists : Bool :=
  writePermitted sampleIdle
    && (writePermitted sampleTwoReaders == false)
    && (writePermitted sampleWriter == false)
    && (writePermitted sampleWriterWhileReaders == false)
    && (secondRwLockWriteWhileReadLivesAccepted == false)
    && (rwLockFairnessClaimed == false)

def rwLockEmitDone : Bool := false

#guard rwLockModelExists = true

#guard writePermitted sampleIdle = true

#guard writePermitted sampleTwoReaders = false

#guard rwLockEmitDone = false

end SystemsLean.Phase3.RwLock
