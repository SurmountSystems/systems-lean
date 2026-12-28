/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.Loan
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.28, 3.27, 3.57, 6.4.
SKELETON honesty marker (unit walk; host elaborator package).
-/

namespace SystemsLean.Phase0.Loan

/-- Five passing modes. No sixth mode. -/
inductive PassingMode where
  | copyBits
  | moveOwner
  | loanShared
  | loanMut
  | copyHandle
  deriving DecidableEq, Repr

def passingModeCount : Nat := 5

def PassingMode.toFin : PassingMode -> Fin 5
  | PassingMode.copyBits => (0 : Fin 5)
  | PassingMode.moveOwner => (1 : Fin 5)
  | PassingMode.loanShared => (2 : Fin 5)
  | PassingMode.loanMut => (3 : Fin 5)
  | PassingMode.copyHandle => (4 : Fin 5)

def PassingMode.ofFin (i : Fin 5) : PassingMode :=
  match i.val with
  | 0 => PassingMode.copyBits
  | 1 => PassingMode.moveOwner
  | 2 => PassingMode.loanShared
  | 3 => PassingMode.loanMut
  | _ => PassingMode.copyHandle

/-- Alias protocol constructors. Default is none. -/
inductive AliasProtocol where
  | none
  | counted
  | mutexOwns
  | joinBeforeFree
  deriving DecidableEq, Repr

def copyHandleOk (p : AliasProtocol) : Bool :=
  !(p == AliasProtocol.none)

/-- Range loan on one block. A field loan is a range, not a new block. -/
structure RangeLoan where
  mode : PassingMode
  start : Nat
  stop : Nat
  deriving DecidableEq, Repr

def rangeOverlap (a b : RangeLoan) : Bool :=
  Nat.blt a.start b.stop && Nat.blt b.start a.stop

/-- Exclusive loans of overlapping ranges conflict. Shared overlap is allowed. -/
def exclusiveConflict (a b : RangeLoan) : Bool :=
  rangeOverlap a b
    && ((a.mode == PassingMode.loanMut) || (b.mode == PassingMode.loanMut))

def moveOwnerSourceRemainsOwner : Bool := false

def sixthPassingMode : Bool := false

def copyHandleNoAliasAccepted : Bool := false

def freeWhileInteriorLoanLiveAccepted : Bool := false

def stashLoanIntoGlobalAccepted : Bool := false

end SystemsLean.Phase0.Loan
