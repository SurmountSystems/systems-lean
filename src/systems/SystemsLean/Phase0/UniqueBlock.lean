/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.UniqueBlock
UNIT_SURFACE host surface. Not freestanding emit. linear resource.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.26, 3.27, 4.5, 3.57.
SKELETON honesty marker (unit walk; host elaborator package).
-/

namespace SystemsLean.Phase0.UniqueBlock

/-- Process identifier. Argument of UniqueBlock, not a header field. -/
structure ProcessId where
  val : Nat
  deriving DecidableEq, Repr

/-- Heap block identifier. -/
structure BlockId where
  val : Nat
  deriving DecidableEq, Repr

/-- UniqueBlock of one process and one block. Owner set size is not a header. -/
structure UniqueBlock where
  process : ProcessId
  block : BlockId
  ownerSetSize : Nat
  defaultRefCountHeader : Bool
  deriving DecidableEq, Repr

def UniqueBlock.holds (u : UniqueBlock) : Bool :=
  (u.ownerSetSize == 1) && (u.defaultRefCountHeader == false)

/-- UniqueBlock judgment: owner set size one, no default reference count
header. Not UniqueBlock.holds = true. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.26,
Clause 3.27. -/
inductive UniqueBlock.Ok : UniqueBlock -> Prop where
  | intro (process : ProcessId) (block : BlockId) :
      UniqueBlock.Ok {
        process := process
        block := block
        ownerSetSize := 1
        defaultRefCountHeader := false
      }

/-- A loan is not an owner. liveLoans does not change ownerSetSize. -/
structure BlockState where
  unique : UniqueBlock
  liveLoans : Nat
  deriving DecidableEq, Repr

def BlockState.uniqueHolds (s : BlockState) : Bool :=
  UniqueBlock.holds s.unique

def uniqueSample : UniqueBlock where
  process := { val := 1 }
  block := { val := 7 }
  ownerSetSize := 1
  defaultRefCountHeader := false

def uniqueWithHeader : UniqueBlock :=
  { uniqueSample with defaultRefCountHeader := true }

def uniqueTwoOwners : UniqueBlock :=
  { uniqueSample with ownerSetSize := 2 }

def uniqueZeroOwners : UniqueBlock :=
  { uniqueSample with ownerSetSize := 0 }

def uniqueThreeOwners : UniqueBlock :=
  { uniqueSample with ownerSetSize := 3 }

def uniqueFourOwners : UniqueBlock :=
  { uniqueSample with ownerSetSize := 4 }

def uniqueWithHeaderAndTwoOwners : UniqueBlock :=
  { uniqueSample with ownerSetSize := 2, defaultRefCountHeader := true }

def uniqueWithLiveLoan : BlockState where
  unique := uniqueSample
  liveLoans := 1

def uniqueBlockDefaultRefCountHeader : Bool := false

def processIdIsRefCount : Bool := false

def processIdIsHeaderField : Bool := false

def uniqueBlockAboutOtherProcess : Bool := false

end SystemsLean.Phase0.UniqueBlock
