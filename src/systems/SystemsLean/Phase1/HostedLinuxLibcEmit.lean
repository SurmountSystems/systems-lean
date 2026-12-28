/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase1.HostedLinuxLibcEmit
UNIT_SURFACE host surface. Not freestanding emit. EDGE-RUNTIME.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.11, 3.26, 3.30, 3.31, 3.5, 3.57, 4.5, 6.4 items 5-6, 10, 18, and 26.
SKELETON honesty marker (unit walk; host elaborator package).
Unique HostedLinuxLibc emit CONTRACT as a model.
This module is not dest C and not the Phase0 TCB document.
-/

import SystemsLean.Phase0.UniqueBlock

namespace SystemsLean.Phase1.HostedLinuxLibcEmit

/-- Unique C emit face. Sequential unique C. Not dest C source. -/
structure UniqueCEmitFace where
  sequentialUniqueC : Bool
  uniqueBlockMalloc : Bool
  entryNamedMain : Bool
  thisFaceIsDestC : Bool
  deriving DecidableEq, Repr

def uniqueCEmitFace : UniqueCEmitFace where
  sequentialUniqueC := true
  uniqueBlockMalloc := true
  entryNamedMain := true
  thisFaceIsDestC := false

def uniqueCEmitFaceNamed (f : UniqueCEmitFace) : Bool :=
  f.sequentialUniqueC
    && f.uniqueBlockMalloc
    && f.entryNamedMain
    && (f.thisFaceIsDestC == false)

/-- Allocate and free pairing: malloc introduces UniqueBlock, free consumes it.
Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
Clause 3.26, Clause 6.4 items 10 and 18. -/
structure AllocateFreePairing where
  allocateIntroducesUniqueBlock : Bool
  freeConsumesUniqueBlock : Bool
  defaultRefCountHeader : Bool
  glibcMallocProved : Bool
  deriving DecidableEq, Repr

def allocateFreePairing : AllocateFreePairing where
  allocateIntroducesUniqueBlock := true
  freeConsumesUniqueBlock := true
  defaultRefCountHeader := false
  glibcMallocProved := false

def allocateFreePairingNamed (p : AllocateFreePairing) : Bool :=
  p.allocateIntroducesUniqueBlock
    && p.freeConsumesUniqueBlock
    && (p.defaultRefCountHeader == false)
    && (p.glibcMallocProved == false)

/-- Hosted Linux libc TCB named on this emit contract as Bool faces.
This is not a second copy of Phase0.HostedLinuxLibc TcbNote lists. -/
structure HostedLinuxLibcTcbFace where
  libcInTcb : Bool
  linuxInTcb : Bool
  entryNamedMain : Bool
  ccLdLldUntilWildChild : Bool
  replacesFreestandingWire : Bool
  deriving DecidableEq, Repr

def hostedLinuxLibcTcbFace : HostedLinuxLibcTcbFace where
  libcInTcb := true
  linuxInTcb := true
  entryNamedMain := true
  ccLdLldUntilWildChild := true
  replacesFreestandingWire := false

def hostedLinuxLibcTcbFaceNamed (t : HostedLinuxLibcTcbFace) : Bool :=
  t.libcInTcb
    && t.linuxInTcb
    && t.entryNamedMain
    && t.ccLdLldUntilWildChild
    && (t.replacesFreestandingWire == false)

/-- Phase 1 HostedLinuxLibc emit contract. Four named pieces. Not dest C. -/
structure HostedLinuxLibcEmitContract where
  emitFace : UniqueCEmitFace
  pairing : AllocateFreePairing
  tcbFace : HostedLinuxLibcTcbFace
  thisModuleIsTheEmit : Bool
  thisModuleIsPhase0TcbDocument : Bool
  deriving DecidableEq, Repr

def hostedLinuxLibcEmitContract : HostedLinuxLibcEmitContract where
  emitFace := uniqueCEmitFace
  pairing := allocateFreePairing
  tcbFace := hostedLinuxLibcTcbFace
  thisModuleIsTheEmit := false
  thisModuleIsPhase0TcbDocument := false

def namesThisModuleIsNotTheEmit (c : HostedLinuxLibcEmitContract) : Bool :=
  (c.thisModuleIsTheEmit == false)
    && (c.thisModuleIsPhase0TcbDocument == false)

/-- malloc as UniqueBlock. Owner set size one, no default header. -/
def uniqueSampleMalloc : SystemsLean.Phase0.UniqueBlock.UniqueBlock :=
  SystemsLean.Phase0.UniqueBlock.uniqueSample

def mallocHoldsAsUniqueBlock : Bool :=
  SystemsLean.Phase0.UniqueBlock.UniqueBlock.holds uniqueSampleMalloc

/-- Contract model exists when the four named pieces are present.
This is not Phase 1 emit done. -/
def phase1HostedLinuxLibcEmitContractModelExists : Bool :=
  uniqueCEmitFaceNamed hostedLinuxLibcEmitContract.emitFace
    && allocateFreePairingNamed hostedLinuxLibcEmitContract.pairing
    && hostedLinuxLibcTcbFaceNamed hostedLinuxLibcEmitContract.tcbFace
    && namesThisModuleIsNotTheEmit hostedLinuxLibcEmitContract
    && mallocHoldsAsUniqueBlock

def phase1HostedLinuxLibcEmitDone : Bool := false

def phase1FinishedModel : Bool := false

#guard uniqueCEmitFaceNamed uniqueCEmitFace = true

#guard allocateFreePairingNamed allocateFreePairing = true

#guard hostedLinuxLibcTcbFaceNamed hostedLinuxLibcTcbFace = true

#guard namesThisModuleIsNotTheEmit hostedLinuxLibcEmitContract = true

#guard mallocHoldsAsUniqueBlock = true

#guard phase1HostedLinuxLibcEmitContractModelExists = true

#guard phase1HostedLinuxLibcEmitDone = false

#guard phase1FinishedModel = false

end SystemsLean.Phase1.HostedLinuxLibcEmit
