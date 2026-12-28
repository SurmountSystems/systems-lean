/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase3.ForkJoin
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.12, 3.42, 3.5, 3.57, 4.5, 6.4 items 26 and 30.
SKELETON honesty marker (unit walk; host elaborator package).
ForkJoin type model. ForkJoin is not PosixFork.
-/

namespace SystemsLean.Phase3.ForkJoin

structure ProcessId where
  val : Nat
  deriving DecidableEq, Repr

structure ThreadId where
  val : Nat
  deriving DecidableEq, Repr

/-- ForkJoin joins threads inside one process. -/
structure ForkJoin where
  process : ProcessId
  parent : ThreadId
  child : ThreadId
  joined : Bool
  deriving DecidableEq, Repr

inductive ChannelPayload where
  | moveOwner
  | copyBits
  deriving DecidableEq, Repr

/-- Channel traffic stays inside one process. -/
structure Channel where
  payload : ChannelPayload
  sameProcess : Bool
  deriving DecidableEq, Repr

def sampleParent : ThreadId where
  val := 1

def sampleChild : ThreadId where
  val := 2

def sampleProcess : ProcessId where
  val := 1

def sampleForkJoin : ForkJoin where
  process := sampleProcess
  parent := sampleParent
  child := sampleChild
  joined := true

def sampleMoveOwnerChannel : Channel where
  payload := ChannelPayload.moveOwner
  sameProcess := true

def sampleCopyBitsChannel : Channel where
  payload := ChannelPayload.copyBits
  sameProcess := true

def forkJoinIsPosixFork : Bool := false

def forkJoinSameProcess (f : ForkJoin) : Bool :=
  (f.parent == f.child) == false

def channelIsSecondProcess (c : Channel) : Bool :=
  c.sameProcess == false

def forkJoinModelExists : Bool :=
  (forkJoinIsPosixFork == false)
    && sampleForkJoin.joined
    && forkJoinSameProcess sampleForkJoin
    && (sampleForkJoin.parent == sampleChild) == false
    && sampleMoveOwnerChannel.sameProcess
    && sampleCopyBitsChannel.sameProcess
    && (channelIsSecondProcess sampleMoveOwnerChannel == false)

def forkJoinEmitDone : Bool := false

#guard forkJoinModelExists = true

#guard forkJoinIsPosixFork = false

#guard forkJoinEmitDone = false

end SystemsLean.Phase3.ForkJoin
