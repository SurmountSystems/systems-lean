/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.Toolbox
UNIT_SURFACE host surface. Not freestanding emit. extract boundary.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.11, 3.12, 3.13, 3.30, 3.49, 3.5, 3.57, 4.5, 6.4 items 5-6, 9, and 14.
SKELETON honesty marker (unit walk; host elaborator package).
linear resource: LockToken plus four profile documents.
The v28 toolbox has no cap of two constructs. These types are not finished models.
-/

import SystemsLean.Phase0.LockToken
import SystemsLean.Phase0.UniqueBlock
import SystemsLean.Phase0.MaybeUninit
import SystemsLean.Phase0.SendSync
import SystemsLean.Phase0.HostedLinuxLibc
import SystemsLean.Phase0.LibcOnly
import SystemsLean.Phase0.FargoLlvm
import SystemsLean.Phase0.FreestandingKernel

namespace SystemsLean.Phase0.Toolbox

/-- Named region with identity. Not a finished model. -/
structure Region where
  id : Nat
  deriving DecidableEq, Repr

/-- Arena that owns child UniqueBlock values. Free of one child is Reject. -/
structure Arena where
  id : Nat
  deriving DecidableEq, Repr

/-- File descriptor capability. A capability is not Bits. -/
structure Fd where
  val : Nat
  deriving DecidableEq, Repr

/-- Dependent length on a buffer. Not a finished model. -/
structure DependentLength where
  n : Nat
  deriving DecidableEq, Repr

/-- Named PanicFree. The product AOT path is not done. -/
inductive PanicFree where
  | named
  deriving DecidableEq, Repr

/-- CompCert subset name. Official CompCert does not prove threads. -/
inductive CompCertSubset where
  | sequentialUnique
  deriving DecidableEq, Repr

/-- Optional CHERI tag. Hardware tagging does not replace UniqueBlock. -/
structure CheriTag where
  val : Nat
  deriving DecidableEq, Repr

/-- Optional MTE tag. Hardware tagging does not replace UniqueBlock. -/
structure MteTag where
  val : Nat
  deriving DecidableEq, Repr

def toolboxCapOfTwo : Bool := false

def toolboxFinishedModel : Bool := false

def regionFinishedModel : Bool := false

def arenaFinishedModel : Bool := false

def fdFinishedModel : Bool := false

def dependentLengthFinishedModel : Bool := false

def maybeUninitFinishedModel : Bool :=
  SystemsLean.Phase0.MaybeUninit.maybeUninitFinishedModel

def sendSyncFinishedModel : Bool :=
  SystemsLean.Phase0.SendSync.sendSyncFinishedModel

def panicFreeFinishedModel : Bool := false

def panicFreeAotFinished : Bool := false

def compCertSubsetFinishedModel : Bool := false

def cheriFinishedModel : Bool := false

def mteFinishedModel : Bool := false

def fdIsBits : Bool := false

def lockTokenIsBits : Bool := false

def lockTokenIsCapability : Bool := true

def fdIsCapability : Bool := true

def freeChildWhileArenaLiveAccepted : Bool := false

def hardwareTagReplacesUniqueBlock : Bool := false

def v28SafeCLakePackagePhase0Done : Bool := false

/-- Four profile names from
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.30.
Clause 6.4 item 5 names four profile documents. Those documents are
Phase0 modules HostedLinuxLibc, LibcOnly, FargoLlvm, and
FreestandingKernel. Do not invent extra filenames.
-/
inductive NamedProfile where
  | hostedLinuxLibc
  | libcOnly
  | fargoLlvm
  | freestandingKernel
  deriving DecidableEq, Repr

def namedProfileCount : Nat := 4

/-- Profile document facts. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 6.4 item 5. -/
structure ProfileDocument where
  profile : NamedProfile
  existsAsFile : Bool
  tcbNoteExists : Bool
  documentDone : Bool
  deriving DecidableEq, Repr

def hostedLinuxLibcDocument : ProfileDocument where
  profile := NamedProfile.hostedLinuxLibc
  existsAsFile := SystemsLean.Phase0.HostedLinuxLibc.existsAsFile
  tcbNoteExists := SystemsLean.Phase0.HostedLinuxLibc.tcbNoteExists
  documentDone := SystemsLean.Phase0.HostedLinuxLibc.documentDone

def libcOnlyDocument : ProfileDocument where
  profile := NamedProfile.libcOnly
  existsAsFile := SystemsLean.Phase0.LibcOnly.existsAsFile
  tcbNoteExists := SystemsLean.Phase0.LibcOnly.tcbNoteExists
  documentDone := SystemsLean.Phase0.LibcOnly.documentDone

def fargoLlvmDocument : ProfileDocument where
  profile := NamedProfile.fargoLlvm
  existsAsFile := SystemsLean.Phase0.FargoLlvm.existsAsFile
  tcbNoteExists := SystemsLean.Phase0.FargoLlvm.tcbNoteExists
  documentDone := SystemsLean.Phase0.FargoLlvm.documentDone

def freestandingKernelDocument : ProfileDocument where
  profile := NamedProfile.freestandingKernel
  existsAsFile := SystemsLean.Phase0.FreestandingKernel.existsAsFile
  tcbNoteExists := SystemsLean.Phase0.FreestandingKernel.tcbNoteExists
  documentDone := SystemsLean.Phase0.FreestandingKernel.documentDone

def profileDocument : NamedProfile -> ProfileDocument
  | NamedProfile.hostedLinuxLibc => hostedLinuxLibcDocument
  | NamedProfile.libcOnly => libcOnlyDocument
  | NamedProfile.fargoLlvm => fargoLlvmDocument
  | NamedProfile.freestandingKernel => freestandingKernelDocument

def fourProfileDocuments : List ProfileDocument :=
  [ hostedLinuxLibcDocument
  , libcOnlyDocument
  , fargoLlvmDocument
  , freestandingKernelDocument
  ]

def profileDocumentComplete (d : ProfileDocument) : Bool :=
  d.existsAsFile && d.tcbNoteExists && d.documentDone

def namedProfileHasDocument (p : NamedProfile) : Bool :=
  profileDocumentComplete (profileDocument p)

/-- All four named profile documents complete. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 6.4 item 5.
This is not v28SafeCLakePackagePhase0Done.
-/
def fourProfileDocumentsDone : Bool :=
  namedProfileHasDocument NamedProfile.hostedLinuxLibc
    && namedProfileHasDocument NamedProfile.libcOnly
    && namedProfileHasDocument NamedProfile.fargoLlvm
    && namedProfileHasDocument NamedProfile.freestandingKernel
    && profileDocumentComplete hostedLinuxLibcDocument
    && profileDocumentComplete libcOnlyDocument
    && profileDocumentComplete fargoLlvmDocument
    && profileDocumentComplete freestandingKernelDocument

def uniqueBlockDefaultRefCountHeader : Bool :=
  SystemsLean.Phase0.UniqueBlock.uniqueBlockDefaultRefCountHeader

def sampleFd : Fd where
  val := 3

def sampleArena : Arena where
  id := 1

def sampleRegion : Region where
  id := 2

def sampleLock : SystemsLean.Phase0.LockToken.LockToken where
  lock := { val := 1 }

/-- One UniqueBlock child of an arena. Not a CopyHandle mash. -/
structure ArenaChild where
  block : SystemsLean.Phase0.UniqueBlock.BlockId
  deriving DecidableEq, Repr

/-- Arena owns children. Live means free of one child is Reject. -/
structure ArenaState where
  live : Bool
  children : List ArenaChild
  deriving DecidableEq, Repr

def childIn : List ArenaChild -> ArenaChild -> Bool
  | [], _ => false
  | c :: rest, x => (c == x) || childIn rest x

def dropChild : List ArenaChild -> ArenaChild -> List ArenaChild
  | [], _ => []
  | c :: rest, x =>
    if c == x then dropChild rest x else c :: dropChild rest x

/-- Free of one child while the arena is live is Reject. -/
def freeChild (s : ArenaState) (c : ArenaChild) : Option ArenaState :=
  if s.live then
    none
  else if childIn s.children c then
    some { s with children := dropChild s.children c }
  else
    none

def sampleArenaChild : ArenaChild where
  block := { val := 7 }

def sampleArenaLive : ArenaState where
  live := true
  children := [sampleArenaChild]

def sampleArenaDead : ArenaState where
  live := false
  children := [sampleArenaChild]

end SystemsLean.Phase0.Toolbox
