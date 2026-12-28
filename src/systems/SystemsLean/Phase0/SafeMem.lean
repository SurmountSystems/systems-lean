/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.SafeMem
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.11, 3.23, 4.5.
SKELETON honesty marker (unit walk; host elaborator package).
-/

namespace SystemsLean.Phase0.SafeMem

/-- Conjuncts of SafeMem. Inhabiting holds is not a product proof. -/
structure SafeMemFacts where
  noUseAfterFree : Bool
  noDoubleFree : Bool
  noOob : Bool
  noUninitOwnedRead : Bool
  noFreeWithOtherOwner : Bool
  noLoanOutlivesOwner : Bool
  noCopyHandleWithoutAlias : Bool
  noCowWriteWhenShared : Bool
  deriving DecidableEq, Repr

def SafeMem.holds (f : SafeMemFacts) : Bool :=
  f.noUseAfterFree
    && f.noDoubleFree
    && f.noOob
    && f.noUninitOwnedRead
    && f.noFreeWithOtherOwner
    && f.noLoanOutlivesOwner
    && f.noCopyHandleWithoutAlias
    && f.noCowWriteWhenShared

/-- One SafeMem conjunct. Inhabited only at true. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.11. -/
inductive MemConjunct : Bool -> Prop where
  | hold : MemConjunct true

/-- SafeMem judgment as proofs of Clause 3.11 conjuncts. Not
SafeMem.holds = true. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.11. -/
structure SafeMem.Ok (f : SafeMemFacts) : Prop where
  noUseAfterFree : MemConjunct f.noUseAfterFree
  noDoubleFree : MemConjunct f.noDoubleFree
  noOob : MemConjunct f.noOob
  noUninitOwnedRead : MemConjunct f.noUninitOwnedRead
  noFreeWithOtherOwner : MemConjunct f.noFreeWithOtherOwner
  noLoanOutlivesOwner : MemConjunct f.noLoanOutlivesOwner
  noCopyHandleWithoutAlias : MemConjunct f.noCopyHandleWithoutAlias
  noCowWriteWhenShared : MemConjunct f.noCowWriteWhenShared

def allHold : SafeMemFacts where
  noUseAfterFree := true
  noDoubleFree := true
  noOob := true
  noUninitOwnedRead := true
  noFreeWithOtherOwner := true
  noLoanOutlivesOwner := true
  noCopyHandleWithoutAlias := true
  noCowWriteWhenShared := true

def uninitReadFacts : SafeMemFacts :=
  { allHold with noUninitOwnedRead := false }

def useAfterFreeFacts : SafeMemFacts :=
  { allHold with noUseAfterFree := false }

def doubleFreeFacts : SafeMemFacts :=
  { allHold with noDoubleFree := false }

def oobFacts : SafeMemFacts :=
  { allHold with noOob := false }

def freeWithOtherOwnerFacts : SafeMemFacts :=
  { allHold with noFreeWithOtherOwner := false }

def loanOutlivesOwnerFacts : SafeMemFacts :=
  { allHold with noLoanOutlivesOwner := false }

def copyHandleWithoutAliasFacts : SafeMemFacts :=
  { allHold with noCopyHandleWithoutAlias := false }

def cowWriteWhenSharedFacts : SafeMemFacts :=
  { allHold with noCowWriteWhenShared := false }

/-- Two Reject conjuncts together. Still SafeMem.holds false. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.11. -/
def useAfterFreeAndDoubleFreeFacts : SafeMemFacts :=
  { allHold with noUseAfterFree := false, noDoubleFree := false }

def oobAndUninitReadFacts : SafeMemFacts :=
  { allHold with noOob := false, noUninitOwnedRead := false }

def safeMemImpliesPanicFree : Bool := false

end SystemsLean.Phase0.SafeMem
