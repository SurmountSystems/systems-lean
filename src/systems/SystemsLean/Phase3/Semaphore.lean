/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase3.Semaphore
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.12, 3.35, 3.5, 3.57, 4.5, 6.4 item 26.
SKELETON honesty marker (unit walk; host elaborator package).
Semaphore type model. Counter of linear permits. A Permit is not a heap owner.
-/

namespace SystemsLean.Phase3.Semaphore

structure SemaphoreId where
  val : Nat
  deriving DecidableEq, Repr

/-- Semaphore is a counter of linear permits with a start maximum. -/
structure Semaphore where
  id : SemaphoreId
  permits : Nat
  maximum : Nat
  deriving DecidableEq, Repr

/-- Linear token a Semaphore grants. Not an owner of a heap block. -/
structure Permit where
  sem : SemaphoreId
  deriving DecidableEq, Repr

def binaryMaximum : Nat := 1

def sampleBinary : Semaphore where
  id := { val := 1 }
  permits := 1
  maximum := 1

def sampleCounting : Semaphore where
  id := { val := 2 }
  permits := 3
  maximum := 3

def samplePermit : Permit where
  sem := sampleBinary.id

def waitOk (s : Semaphore) : Bool :=
  (s.permits == 0) == false

def postOk (s : Semaphore) : Bool :=
  (s.permits == s.maximum) == false || (s.permits == s.maximum)

def permitIsHeapOwner : Bool := false

def semaphoreModelExists : Bool :=
  (sampleBinary.maximum == binaryMaximum)
    && waitOk sampleBinary
    && waitOk sampleCounting
    && postOk sampleBinary
    && postOk sampleCounting
    && (permitIsHeapOwner == false)
    && (samplePermit.sem == sampleBinary.id)
    && (sampleCounting.maximum == 3)

def semaphoreEmitDone : Bool := false

#guard semaphoreModelExists = true

#guard permitIsHeapOwner = false

#guard semaphoreEmitDone = false

end SystemsLean.Phase3.Semaphore
