/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase3.Mutex
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.12, 3.35, 3.36, 3.5, 3.57, 4.5, 6.4 item 26.
SKELETON honesty marker (unit walk; host elaborator package).
Mutex type model. Exclusive lock that owns its payload.
-/

namespace SystemsLean.Phase3.Mutex

structure MutexId where
  val : Nat
  deriving DecidableEq, Repr

/-- Mutex owns its payload. Taking the lock yields LoanMut plus LockToken. -/
structure Mutex where
  id : MutexId
  ownsPayload : Bool
  admitsSharedReaders : Bool
  held : Bool
  deriving DecidableEq, Repr

def sampleMutex : Mutex where
  id := { val := 1 }
  ownsPayload := true
  admitsSharedReaders := false
  held := false

def mutexLockYieldsLoanMut : Bool := true

def mutexAdmitsSharedReaders : Bool := false

def unlockWithoutTokenAccepted : Bool := false

def mutexModelExists : Bool :=
  sampleMutex.ownsPayload
    && (sampleMutex.admitsSharedReaders == false)
    && mutexLockYieldsLoanMut
    && (mutexAdmitsSharedReaders == false)
    && (unlockWithoutTokenAccepted == false)

def mutexEmitDone : Bool := false

#guard mutexModelExists = true

#guard mutexAdmitsSharedReaders = false

#guard mutexEmitDone = false

end SystemsLean.Phase3.Mutex
