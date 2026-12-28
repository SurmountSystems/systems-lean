/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.MaybeUninit
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.11, 3.53, 6.4.
SKELETON honesty marker (unit walk; host elaborator package).
-/

namespace SystemsLean.Phase0.MaybeUninit

/-- Owned storage is uninitialized or initialized. -/
inductive InitState where
  | uninit
  | init
  deriving DecidableEq, Repr

structure MaybeUninit where
  state : InitState
  deriving DecidableEq, Repr

/-- Read of owned storage that is uninit is Reject. -/
def readOwnedOk (c : MaybeUninit) : Bool :=
  match c.state with
  | InitState.init => true
  | InitState.uninit => false

def uninitCell : MaybeUninit := { state := InitState.uninit }

def initCell : MaybeUninit := { state := InitState.init }

def uninitReadAccepted : Bool := false

def maybeUninitFinishedModel : Bool := false

end SystemsLean.Phase0.MaybeUninit
