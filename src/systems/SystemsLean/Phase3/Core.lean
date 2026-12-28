/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase3.Core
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
import SystemsLean.Phase3.Theorems

namespace SystemsLean.Phase3.Core

def phase3ConcurrencyTypesModelExists : Bool :=
  SystemsLean.Phase3.ForkJoin.forkJoinModelExists
    && SystemsLean.Phase3.Mutex.mutexModelExists
    && SystemsLean.Phase3.RwLock.rwLockModelExists
    && SystemsLean.Phase3.AffineUnlock.affineUnlockModelExists
    && SystemsLean.Phase3.ScAtomics.scAtomicsModelExists
    && SystemsLean.Phase3.Semaphore.semaphoreModelExists

def phase3EmitDone : Bool := false

def phase3FinishedModel : Bool := false

theorem phase3_concurrency_types_model_exists :
    phase3ConcurrencyTypesModelExists = true := rfl

theorem phase3_emit_not_done :
    phase3EmitDone = false := rfl

theorem phase3_finished_model_false :
    phase3FinishedModel = false := rfl

def mashPhase3EmitDone : Prop :=
  phase3EmitDone = true

def mashPhase3EmitDoneIsFalse : Prop :=
  mashPhase3EmitDone -> False

theorem mash_phase3_emit_done_is_false :
    mashPhase3EmitDoneIsFalse := by
  intro h
  exact Bool.noConfusion h

end SystemsLean.Phase3.Core
