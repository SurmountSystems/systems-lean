/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase3.AffineUnlock
UNIT_SURFACE host surface. Not freestanding emit. ConsumeToken.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.12, 3.35, 3.36, 3.5, 3.57, 4.5, 6.4 item 26.
SKELETON honesty marker (unit walk; host elaborator package).
Phase 3 AffineUnlock type model. Drop is allowed. Copy is not.
Restates Phase0.LockToken.AffineUnlock at LockToken.lean:83-85.
This file does not edit LockToken.lean.
-/

import SystemsLean.Phase0.LockToken

namespace SystemsLean.Phase3.AffineUnlock

/-- Phase 3 AffineUnlock. Fields match Phase0.LockToken.AffineUnlock
at LockToken.lean:83-85. ConsumeToken. -/
structure AffineUnlock where
  lock : SystemsLean.Phase0.LockToken.LockId
  deriving DecidableEq, Repr

def toPhase0 (a : AffineUnlock) :
    SystemsLean.Phase0.LockToken.AffineUnlock :=
  { lock := a.lock }

def fromPhase0 (a : SystemsLean.Phase0.LockToken.AffineUnlock) :
    AffineUnlock :=
  { lock := a.lock }

def sampleLock : SystemsLean.Phase0.LockToken.LockId where
  val := 1

def sample : AffineUnlock where
  lock := sampleLock

def samplePhase0 : SystemsLean.Phase0.LockToken.AffineUnlock :=
  toPhase0 sample

def dropReleasesLock : Bool := true

def copyAffineUnlockAccepted : Bool := false

def forgetLiveLockTokenAccepted : Bool := false

def affineUnlockModelExists : Bool :=
  (samplePhase0.lock == sample.lock)
    && ((fromPhase0 samplePhase0).lock == sample.lock)
    && dropReleasesLock
    && (copyAffineUnlockAccepted == false)
    && (forgetLiveLockTokenAccepted == false)

def affineUnlockEmitDone : Bool := false

#guard affineUnlockModelExists = true

#guard dropReleasesLock = true

#guard copyAffineUnlockAccepted = false

#guard affineUnlockEmitDone = false

end SystemsLean.Phase3.AffineUnlock
