/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase5.Core
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.13, 3.5, 3.57, 4.5, 6.4 items 22 and 26.
SKELETON honesty marker (unit walk; host elaborator package).
Phase 5 names layout, virtual table, binary interface, and LLVM fragment.
This hub is not the LLVM cluster and not freestanding emit.
-/

import SystemsLean.Phase5.Layout
import SystemsLean.Phase5.VirtualTable
import SystemsLean.Phase5.BinaryInterface
import SystemsLean.Phase5.LlvmFragment
import SystemsLean.Phase5.Theorems

namespace SystemsLean.Phase5.Core

def phase5LayoutVtableAbiLlvmFragmentModelExists : Bool :=
  SystemsLean.Phase5.Layout.layoutModelExists
    && SystemsLean.Phase5.VirtualTable.virtualTableModelExists
    && SystemsLean.Phase5.BinaryInterface.binaryInterfaceModelExists
    && SystemsLean.Phase5.LlvmFragment.llvmFragmentModelExists

def phase5EmitDone : Bool := false

def phase5FinishedModel : Bool := false

theorem phase5_layout_vtable_abi_llvm_fragment_model_exists :
    phase5LayoutVtableAbiLlvmFragmentModelExists = true := rfl

theorem phase5_emit_not_done :
    phase5EmitDone = false := rfl

theorem phase5_finished_model_false :
    phase5FinishedModel = false := rfl

def mashPhase5EmitDone : Prop :=
  phase5EmitDone = true

def mashPhase5EmitDoneIsFalse : Prop :=
  mashPhase5EmitDone -> False

theorem mash_phase5_emit_done_is_false :
    mashPhase5EmitDoneIsFalse := by
  intro h
  exact Bool.noConfusion h

end SystemsLean.Phase5.Core
