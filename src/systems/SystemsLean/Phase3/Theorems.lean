/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase3.Theorems
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.12, 3.35, 3.36, 3.42, 3.5, 3.57, 4.5, 6.4 items 23, 26, and 30.
SKELETON honesty marker (unit walk; host elaborator package).
-/

import SystemsLean.Phase3.ForkJoin
import SystemsLean.Phase3.Mutex
import SystemsLean.Phase3.RwLock
import SystemsLean.Phase3.AffineUnlock
import SystemsLean.Phase3.ScAtomics
import SystemsLean.Phase3.Semaphore

namespace SystemsLean.Phase3

theorem fork_join_model_exists :
    ForkJoin.forkJoinModelExists = true := rfl

theorem fork_join_is_not_posix_fork :
    ForkJoin.forkJoinIsPosixFork = false := rfl

theorem mutex_model_exists :
    Mutex.mutexModelExists = true := rfl

theorem mutex_does_not_admit_shared_readers :
    Mutex.mutexAdmitsSharedReaders = false := rfl

theorem rwlock_model_exists :
    RwLock.rwLockModelExists = true := rfl

theorem rwlock_write_permitted_when_idle :
    RwLock.writePermitted RwLock.sampleIdle = true := rfl

theorem rwlock_write_not_permitted_with_readers :
    RwLock.writePermitted RwLock.sampleTwoReaders = false := rfl

theorem affine_unlock_model_exists :
    AffineUnlock.affineUnlockModelExists = true := rfl

theorem affine_unlock_copy_rejected :
    AffineUnlock.copyAffineUnlockAccepted = false := rfl

theorem sc_atomics_model_exists :
    ScAtomics.scAtomicsModelExists = true := rfl

theorem sc_weaker_order_not_proved :
    ScAtomics.weakerOrderProved = false := rfl

theorem load_with_release_rejected :
    ScAtomics.loadWithReleaseAccepted = false := rfl

theorem store_with_acquire_rejected :
    ScAtomics.storeWithAcquireAccepted = false := rfl

theorem semaphore_model_exists :
    Semaphore.semaphoreModelExists = true := rfl

theorem permit_is_not_heap_owner :
    Semaphore.permitIsHeapOwner = false := rfl

def mashMutexAdmitsSharedReaders : Prop :=
  Mutex.mutexAdmitsSharedReaders = true

def mashMutexAdmitsSharedReadersIsFalse : Prop :=
  mashMutexAdmitsSharedReaders -> False

theorem mash_mutex_admits_shared_readers_is_false :
    mashMutexAdmitsSharedReadersIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashWeakerOrderProved : Prop :=
  ScAtomics.weakerOrderProved = true

def mashWeakerOrderProvedIsFalse : Prop :=
  mashWeakerOrderProved -> False

theorem mash_weaker_order_proved_is_false :
    mashWeakerOrderProvedIsFalse := by
  intro h
  exact Bool.noConfusion h

end SystemsLean.Phase3
