/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.RejectFixture
UNIT_SURFACE host surface. Not freestanding emit. erasure rule.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.57, 4.5, 3.33.
SKELETON honesty marker (unit walk; host elaborator package).
-/

namespace SystemsLean.Phase0.RejectFixture

/-- 3.57 item 1. UniqueBlock plus CopyHandle mash lives in SafeCJudgment. -/
def copyHandleOfOwnerHandleAccepted : Bool := false

def copyHandleOfLockTokenAccepted : Bool := false

def copyHandleOfPermitAccepted : Bool := false

def copyHandleOfSecretAccepted : Bool := false

def trivialGradeOnHandleAccepted : Bool := false

def erasedUsedAtRuntimeAccepted : Bool := false

def onceUsedTwiceInOneBodyAccepted : Bool := false

def freeWhileOwnerSetSizeAtLeastTwoAccepted : Bool := false

def freeWhileInteriorLoanLiveAccepted : Bool := false

def objectCowWriteInPlaceWhileSharedAccepted : Bool := false

def pageCowWriteInPlaceWhileSharedAccepted : Bool := false

def posixForkUniqueOnlyAccepted : Bool := false

def posixForkWhileDontForkSecretLiveAccepted : Bool := false

def moveOwnerOfPinnedDeviceRegistersAccepted : Bool := false

def dataRaceOnNonAtomicThreadSharedAccepted : Bool := false

def uniqueBlockDefaultRefCountHeaderWithoutProtocolAccepted : Bool := false

def loadWithReleaseAccepted : Bool := false

def storeWithAcquireAccepted : Bool := false

def compareAndSwapOnNonAtomicCellAccepted : Bool := false

def unmapWhileLoanLiveAccepted : Bool := false

def uniqueBlockExportedAsBitsAccepted : Bool := false

def stashLoanIntoGlobalAccepted : Bool := false

def forgetLiveLockTokenAccepted : Bool := false

def reachableUnwrapOnPanicFreeAccepted : Bool := false

def unlockMutexWithoutLockTokenAccepted : Bool := false

def secondRwLockWriteWhileReadLivesAccepted : Bool := false

def copyHandleOfCryptoKeyAccepted : Bool := false

/-- 4.5 item 3 Cons fixtures. UniqueBlock plus CopyHandle is not remashed here. -/
def secretWithObjectCowAccepted : Bool := false

def secretWithPageCowAccepted : Bool := false

def compCertFragmentWithContainerOfAccepted : Bool := false

def panicFreeWithReachableUnwrapAccepted : Bool := false

def uniqueOnlyWithPosixForkAccepted : Bool := false

def compCertFragmentWithInlineAsmAccepted : Bool := false

def lockFreeFreeWithoutReclamationAccepted : Bool := false

def safeMemWithDataRaceOnNonAtomicAccepted : Bool := false

def heapOmegaAsOwnerAccepted : Bool := false

def pinSurvivesPosixForkAccepted : Bool := false

def theoremNamedIsomorphismAccepted : Bool := false

def glibcMallocAsUniqueBlockAgainstUntypedCAccepted : Bool := false

def fileLackingMutexTreatedAsLockFreeAccepted : Bool := false

def pageCacheTreatedAsRcuAccepted : Bool := false

def automaticPackedVectorIsSimdProofAccepted : Bool := false

/-- Phase0 Reject fixtures exist as Bool encodings. Typer.lean is outside
this write set. Clause 3.57 refuse-before-emit is a typer obligation.
Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.57.
-/
def phase0RejectFixturesExist : Bool := true

def typerRefuseBeforeEmitLivesInThisWriteSet : Bool := false

end SystemsLean.Phase0.RejectFixture
