/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.SendSync
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.12, 6.4.
SKELETON honesty marker (unit walk; host elaborator package).
-/

namespace SystemsLean.Phase0.SendSync

/-- Send: the value may MoveOwner across threads. -/
inductive Send where
  | holds
  deriving DecidableEq, Repr

/-- Sync: the value may be loaned across threads. -/
inductive Sync where
  | holds
  deriving DecidableEq, Repr

def sendMeansMoveAcrossThreads : Bool := true

def syncMeansLoanAcrossThreads : Bool := true

def sendIsSync : Bool := false

def sendSyncFinishedModel : Bool := false

end SystemsLean.Phase0.SendSync
