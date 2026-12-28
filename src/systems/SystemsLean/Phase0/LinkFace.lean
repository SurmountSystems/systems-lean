/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.LinkFace
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.49, 3.28, 3.57, 4.5.
SKELETON honesty marker (unit walk; host elaborator package).
-/

namespace SystemsLean.Phase0.LinkFace

/-- LinkFace passing modes: MoveOwner, LoanShared, LoanMut, CopyHandle, Bits. -/
inductive LinkPassingMode where
  | moveOwner
  | loanShared
  | loanMut
  | copyHandle
  | bits
  deriving DecidableEq, Repr

structure LinkFace where
  symbol : String
  passing : LinkPassingMode
  exportsUniqueBlock : Bool
  deriving DecidableEq, Repr

/-- UniqueBlock exported as Bits is Reject. -/
def uniqueBlockAsBits (f : LinkFace) : Bool :=
  f.exportsUniqueBlock && (f.passing == LinkPassingMode.bits)

def uniqueBlockAsBitsAccepted : Bool := false

def wildChildExists : Bool := false

def classicLinkerPreservesUniqueBlock : Bool := false

def sampleMoveOwner : LinkFace where
  symbol := "take"
  passing := LinkPassingMode.moveOwner
  exportsUniqueBlock := true

def sampleBitsUnique : LinkFace where
  symbol := "raw"
  passing := LinkPassingMode.bits
  exportsUniqueBlock := true

end SystemsLean.Phase0.LinkFace
