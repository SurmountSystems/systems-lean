/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase5.Theorems
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.13, 3.5, 3.57, 4.5, 6.4 items 22 and 26.
SKELETON honesty marker (unit walk; host elaborator package).
-/

import SystemsLean.Phase5.Layout
import SystemsLean.Phase5.VirtualTable
import SystemsLean.Phase5.BinaryInterface
import SystemsLean.Phase5.LlvmFragment

namespace SystemsLean.Phase5

theorem layout_model_exists :
    Layout.layoutModelExists = true := rfl

theorem virtual_table_model_exists :
    VirtualTable.virtualTableModelExists = true := rfl

theorem binary_interface_model_exists :
    BinaryInterface.binaryInterfaceModelExists = true := rfl

theorem llvm_fragment_model_exists :
    LlvmFragment.llvmFragmentModelExists = true := rfl

theorem layout_emit_not_done :
    Layout.layoutEmitDone = false := rfl

theorem virtual_table_emit_not_done :
    VirtualTable.virtualTableEmitDone = false := rfl

theorem binary_interface_emit_not_done :
    BinaryInterface.binaryInterfaceEmitDone = false := rfl

theorem llvm_fragment_emit_not_done :
    LlvmFragment.llvmFragmentEmitDone = false := rfl

theorem llvm_fragment_is_not_llvm_cluster :
    LlvmFragment.llvmFragmentFace.thisModuleIsLlvmCluster = false := rfl

theorem llvm_fragment_is_not_freestanding_emit :
    LlvmFragment.llvmFragmentFace.thisModuleIsFreestandingEmit = false := rfl

theorem ir_frag_compat_not_claimed_proved :
    LlvmFragment.llvmFragmentFace.irFragCompatClaimedProved = false := rfl

def mashIrFragCompatClaimedProved : Prop :=
  LlvmFragment.llvmFragmentFace.irFragCompatClaimedProved = true

def mashIrFragCompatClaimedProvedIsFalse : Prop :=
  mashIrFragCompatClaimedProved -> False

theorem mash_ir_frag_compat_claimed_proved_is_false :
    mashIrFragCompatClaimedProvedIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashThisModuleIsLlvmCluster : Prop :=
  LlvmFragment.llvmFragmentFace.thisModuleIsLlvmCluster = true

def mashThisModuleIsLlvmClusterIsFalse : Prop :=
  mashThisModuleIsLlvmCluster -> False

theorem mash_this_module_is_llvm_cluster_is_false :
    mashThisModuleIsLlvmClusterIsFalse := by
  intro h
  exact Bool.noConfusion h

end SystemsLean.Phase5
