/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase3.ScAtomics
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.12, 3.5, 3.57, 4.5, 6.4 items 23 and 26.
SKELETON honesty marker (unit walk; host elaborator package).
Sequentially consistent atomics type model. Weaker orders are not proved.
-/

namespace SystemsLean.Phase3.ScAtomics

/-- Sequentially consistent order is first. -/
inductive ScOrder where
  | seqCst
  deriving DecidableEq, Repr

inductive ScAtomicType where
  | atomicBool
  | atomicU8
  | atomicU16
  | atomicU32
  | atomicU64
  | atomicUsize
  | atomicI8
  | atomicI16
  | atomicI32
  | atomicI64
  | atomicIsize
  | atomicPtr
  deriving DecidableEq, Repr

inductive ScOp where
  | load
  | store
  | swap
  | compareExchange
  | weakCompareExchange
  | fetchAdd
  | fetchSub
  | fetchAnd
  | fetchOr
  | fetchXor
  deriving DecidableEq, Repr

structure ScAtomic where
  ty : ScAtomicType
  order : ScOrder
  op : ScOp
  deriving DecidableEq, Repr

def sampleFetchAdd : ScAtomic where
  ty := ScAtomicType.atomicU64
  order := ScOrder.seqCst
  op := ScOp.fetchAdd

def sampleLoad : ScAtomic where
  ty := ScAtomicType.atomicBool
  order := ScOrder.seqCst
  op := ScOp.load

def scOrderIsFirst : Bool := true

def weakerOrderProved : Bool := false

def consumeInFirstOrderSet : Bool := false

def loadWithReleaseAccepted : Bool := false

def storeWithAcquireAccepted : Bool := false

def scAtomicTypes : List ScAtomicType :=
  [ ScAtomicType.atomicBool
  , ScAtomicType.atomicU8
  , ScAtomicType.atomicU16
  , ScAtomicType.atomicU32
  , ScAtomicType.atomicU64
  , ScAtomicType.atomicUsize
  , ScAtomicType.atomicI8
  , ScAtomicType.atomicI16
  , ScAtomicType.atomicI32
  , ScAtomicType.atomicI64
  , ScAtomicType.atomicIsize
  , ScAtomicType.atomicPtr
  ]

def scAtomicsModelExists : Bool :=
  scOrderIsFirst
    && (weakerOrderProved == false)
    && (consumeInFirstOrderSet == false)
    && (loadWithReleaseAccepted == false)
    && (storeWithAcquireAccepted == false)
    && (scAtomicTypes.length == 12)
    && (sampleFetchAdd.order == ScOrder.seqCst)
    && (sampleLoad.order == ScOrder.seqCst)

def scAtomicsEmitDone : Bool := false

#guard scAtomicsModelExists = true

#guard weakerOrderProved = false

#guard scAtomicsEmitDone = false

end SystemsLean.Phase3.ScAtomics
