/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase4.Theorems
UNIT_SURFACE host surface. Not freestanding emit. EDGE-RUNTIME.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.5, 3.57, 4.5, 6.4 items 14, 26, and 66.
SKELETON honesty marker (unit walk; host elaborator package).
-/

import SystemsLean.Phase4.PackedVector

namespace SystemsLean.Phase4.PackedVector

theorem packed_vector_op_ok :
    packedVectorOpOk samplePackedVectorOp = true := rfl

theorem packed_vector_ymm_256 :
    samplePackedVectorOp.ymmBits = 256 := rfl

theorem packed_vector_align_32 :
    samplePackedVectorOp.alignBytes = 32 := rfl

theorem packed_vector_cpuid_leaf_7 :
    samplePackedVectorOp.cpuidLeaf = 7 := rfl

theorem packed_vector_cpuid_subleaf_0 :
    samplePackedVectorOp.cpuidSubleaf = 0 := rfl

theorem packed_vector_cpuid_bit_5 :
    samplePackedVectorOp.cpuidBit = 5 := rfl

theorem packed_vector_token_avx2 :
    samplePackedVectorOp.token = "avx2" := rfl

theorem packed_vector_not_automatic :
    samplePackedVectorOp.automatic = false := rfl

theorem cites_avx2_catalog :
    citesAvx2Catalog = true := rfl

theorem fma_single_rounding :
    fmaSingleRounding = true := rfl

theorem bmi2_is_scalar :
    bmi2IsScalar = true := rfl

theorem phase4_packed_vector_model_exists :
    phase4PackedVectorModelExists = true := rfl

theorem phase4_packed_vector_emit_not_done :
    phase4PackedVectorEmitDone = false := rfl

theorem phase4_finished_model_false :
    phase4FinishedModel = false := rfl

def mashPhase4PackedVectorEmitDone : Prop :=
  phase4PackedVectorEmitDone = true

def mashPhase4PackedVectorEmitDoneIsFalse : Prop :=
  mashPhase4PackedVectorEmitDone -> False

theorem mash_phase4_packed_vector_emit_done_is_false :
    mashPhase4PackedVectorEmitDoneIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashAutomaticPackedVectorIsSimdProof : Prop :=
  automaticPackedVectorIsSimdProof = true

def mashAutomaticPackedVectorIsSimdProofIsFalse : Prop :=
  mashAutomaticPackedVectorIsSimdProof -> False

theorem mash_automatic_packed_vector_is_simd_proof_is_false :
    mashAutomaticPackedVectorIsSimdProofIsFalse := by
  intro h
  exact Bool.noConfusion h

end SystemsLean.Phase4.PackedVector
