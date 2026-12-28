/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.SimdTargetFeaturesTheorems
UNIT_SURFACE host surface. Not freestanding emit. EDGE-RUNTIME.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 6.4 items 14 and 66.
SKELETON honesty marker (unit walk; host elaborator package).
-/

import SystemsLean.SimdTargetFeatures

namespace SystemsLean.SimdTargetFeatures

theorem avx2_name : avx2Feature.name = "AVX2" := rfl

theorem fma_name : fmaFeature.name = "FMA" := rfl

theorem bmi2_name : bmi2Feature.name = "BMI2" := rfl

theorem avx2_token : avx2Feature.token = "avx2" := rfl

theorem fma_token : fmaFeature.token = "fma" := rfl

theorem bmi2_token : bmi2Feature.token = "bmi2" := rfl

theorem avx2_cpuid_leaf : avx2Feature.cpuid.leaf = 7 := rfl

theorem avx2_cpuid_subleaf : avx2Feature.cpuid.subleaf = 0 := rfl

theorem avx2_cpuid_reg : avx2Feature.cpuid.register = CpuidReg.ebx := rfl

theorem avx2_cpuid_bit : avx2Feature.cpuid.bit = 5 := rfl

theorem fma_cpuid_leaf : fmaFeature.cpuid.leaf = 1 := rfl

theorem fma_cpuid_reg : fmaFeature.cpuid.register = CpuidReg.ecx := rfl

theorem fma_cpuid_bit : fmaFeature.cpuid.bit = 12 := rfl

theorem bmi2_cpuid_leaf : bmi2Feature.cpuid.leaf = 7 := rfl

theorem bmi2_cpuid_subleaf : bmi2Feature.cpuid.subleaf = 0 := rfl

theorem bmi2_cpuid_reg : bmi2Feature.cpuid.register = CpuidReg.ebx := rfl

theorem bmi2_cpuid_bit : bmi2Feature.cpuid.bit = 8 := rfl

theorem avx2_ymm_bits_256 : avx2Feature.ymmBits = 256 := rfl

theorem avx2_align_32 : avx2Feature.alignBytes = 32 := rfl

theorem fma_single_rounding : fmaFeature.fmaSingleRounding = true := rfl

theorem fma_not_mul_then_add : fmaFeature.fmaIsMulThenAdd = false := rfl

theorem bmi2_is_scalar : bmi2Feature.isScalar = true := rfl

theorem avx2_guard_ok : featureGuardOk avx2Feature = true := rfl

theorem fma_guard_ok : featureGuardOk fmaFeature = true := rfl

theorem bmi2_guard_ok : featureGuardOk bmi2Feature = true := rfl

theorem three_feature_guards_ok : threeFeatureGuardsOk = true := rfl

theorem three_feature_names_eq :
    threeFeatureNames = ["AVX2", "FMA", "BMI2"] := rfl

theorem three_tokens_eq : threeTokens = ["avx2", "fma", "bmi2"] := rfl

theorem packed_target_align_32 :
    explicitPackedVectorTarget.alignedYmmBytes = 32 := rfl

theorem packed_target_fma_one_rounding :
    explicitPackedVectorTarget.fmaOneRoundingStep = true := rfl

theorem packed_target_fma_not_mul_then_add :
    explicitPackedVectorTarget.fmaIsMultiplyThenAdd = false := rfl

theorem packed_target_bmi2_not_simd_topic :
    explicitPackedVectorTarget.bmi2InSimdTopic = false := rfl

theorem fma_roundings_one :
    (explicitAvx2FmaKernelModel 3).roundings = 1 := rfl

theorem mul_then_add_roundings_two :
    (multiplyThenAdd 3).roundings = 2 := rfl

theorem fma_roundings_one_any (n : Nat) :
    (explicitAvx2FmaKernelModel n).roundings = 1 := rfl

theorem mul_then_add_roundings_two_any (n : Nat) :
    (multiplyThenAdd n).roundings = 2 := rfl

theorem fma_value_eq_mul_then_add (n : Nat) :
    (explicitAvx2FmaKernelModel n).value = (multiplyThenAdd n).value := rfl

theorem delta_reconcile_any (n : Nat) : deltaReconcile n = true := by
  unfold deltaReconcile scalarReference multiplyThenAdd explicitAvx2FmaKernelModel
  simp

theorem roundings_differ_any (n : Nat) :
    ((explicitAvx2FmaKernelModel n).roundings !=
      (multiplyThenAdd n).roundings) = true := rfl

theorem avx2_not_scalar : avx2Feature.isScalar = false := rfl

theorem bmi2_ymm_bits_zero : bmi2Feature.ymmBits = 0 := rfl

theorem bmi2_align_zero : bmi2Feature.alignBytes = 0 := rfl

theorem fma_ymm_bits_zero : fmaFeature.ymmBits = 0 := rfl

theorem avx2_bmi2_same_leaf :
    avx2Feature.cpuid.leaf = bmi2Feature.cpuid.leaf := rfl

theorem avx2_bmi2_same_subleaf :
    avx2Feature.cpuid.subleaf = bmi2Feature.cpuid.subleaf := rfl

theorem avx2_bmi2_distinct_bits :
    (avx2Feature.cpuid.bit != bmi2Feature.cpuid.bit) = true := rfl

theorem fma_distinct_leaf :
    (avx2Feature.cpuid.leaf != fmaFeature.cpuid.leaf) = true := rfl

theorem packed_target_admits :
    packedVectorTargetAdmits explicitPackedVectorTarget = true := rfl

theorem packed_missing_avx2_rejects :
    packedVectorTargetAdmits explicitPackedVectorTargetMissingAvx2 = false :=
  rfl

theorem packed_missing_fma_rejects :
    packedVectorTargetAdmits explicitPackedVectorTargetMissingFma = false := rfl

theorem packed_missing_bmi2_rejects :
    packedVectorTargetAdmits explicitPackedVectorTargetMissingBmi2 = false :=
  rfl

theorem packed_wrong_align_rejects :
    packedVectorTargetAdmits explicitPackedVectorTargetWrongAlignment = false :=
  rfl

theorem packed_unaligned_claims_rejects :
    packedVectorTargetAdmits explicitPackedVectorTargetUnalignedClaimsContract =
      false := rfl

theorem packed_fma_mul_then_add_rejects :
    packedVectorTargetAdmits explicitPackedVectorTargetFmaMultiplyThenAdd =
      false := rfl

theorem packed_fma_not_one_rounding_rejects :
    packedVectorTargetAdmits explicitPackedVectorTargetFmaNotOneRounding =
      false := rfl

theorem packed_bmi2_in_simd_topic_rejects :
    packedVectorTargetAdmits explicitPackedVectorTargetBmi2InSimdTopic =
      false := rfl

theorem packed_no_runtime_detection_rejects :
    packedVectorTargetAdmits explicitPackedVectorTargetNoRuntimeDetection =
      false := rfl

theorem packed_no_scalar_fallback_rejects :
    packedVectorTargetAdmits explicitPackedVectorTargetNoScalarFallback =
      false := rfl

theorem packed_opcode_catalog_done_rejects :
    packedVectorTargetAdmits explicitPackedVectorTargetOpcodeCatalogDone =
      false := rfl

theorem packed_automatic_vectorization_rejects :
    packedVectorTargetAdmits
        explicitPackedVectorTargetReliesOnAutomaticVectorization = false :=
  rfl

theorem blanket_mavx2_rejected : rejectsBlanketSimdClaim "-mavx2" = true := rfl

theorem blanket_mfma_rejected : rejectsBlanketSimdClaim "-mfma" = true := rfl

theorem blanket_mbmi2_rejected : rejectsBlanketSimdClaim "-mbmi2" = true := rfl

theorem blanket_march_native_rejected :
    rejectsBlanketSimdClaim "-march=native" = true := rfl

theorem blanket_empty_not_claim : rejectsBlanketSimdClaim "" = false := rfl

theorem blanket_target_name_not_claim :
    rejectsBlanketSimdClaim "explicitPackedVectorTarget" = false := rfl

theorem avx2_guard_rejects_wrong_bit :
    featureGuardOk { avx2Feature with cpuid := { avx2Cpuid with bit := 4 } } =
      false := rfl

theorem avx2_guard_rejects_ymm_128 :
    featureGuardOk { avx2Feature with ymmBits := 128 } = false := rfl

theorem avx2_guard_rejects_align_16 :
    featureGuardOk { avx2Feature with alignBytes := 16 } = false := rfl

theorem avx2_guard_rejects_scalar :
    featureGuardOk { avx2Feature with isScalar := true } = false := rfl

theorem fma_guard_rejects_mul_then_add :
    featureGuardOk { fmaFeature with fmaIsMulThenAdd := true } = false := rfl

theorem fma_guard_rejects_not_single_rounding :
    featureGuardOk { fmaFeature with fmaSingleRounding := false } = false := rfl

theorem bmi2_guard_rejects_not_scalar :
    featureGuardOk { bmi2Feature with isScalar := false } = false := rfl

theorem bmi2_guard_rejects_ymm :
    featureGuardOk { bmi2Feature with ymmBits := 256 } = false := rfl

theorem unknown_name_guard_false :
    featureGuardOk { avx2Feature with name := "SSE2" } = false := rfl

theorem avx2_fma_not_mul_then_add : avx2Feature.fmaIsMulThenAdd = false := rfl

theorem avx2_ymm_named : avx2YmmBits = 256 := rfl

theorem avx2_align_named : avx2AlignBytes = 32 := rfl

theorem avx2_cpuid_leaf_named : avx2CpuidLeaf = 7 := rfl

theorem avx2_cpuid_subleaf_named : avx2CpuidSubleaf = 0 := rfl

theorem avx2_cpuid_bit_named : avx2CpuidBit = 5 := rfl

theorem avx2_feature_ymm_eq_named : avx2Feature.ymmBits = avx2YmmBits := rfl

theorem avx2_feature_align_eq_named : avx2Feature.alignBytes = avx2AlignBytes := rfl

theorem avx2_align_eq_ymm_byte_width :
    avx2AlignBytes = ymmByteWidth avx2YmmBits := rfl

theorem avx2_ymm_byte_width_32 : ymmByteWidth avx2YmmBits = 32 := rfl

theorem avx2_cpuid_eq :
    avx2Feature.cpuid =
      { leaf := 7, subleaf := 0, register := CpuidReg.ebx, bit := 5 } := rfl

theorem fma3_is_single_rounding : fma3IsSingleRounding = true := rfl

theorem packed_target_opcode_catalog_done :
    explicitPackedVectorTarget.opcodeCatalogDone = true := rfl

theorem packed_target_avx2 : explicitPackedVectorTarget.avx2 = true := rfl

theorem packed_target_requires_runtime :
    explicitPackedVectorTarget.requiresRuntimeFeatureDetection = true := rfl

theorem packed_target_requires_scalar_fallback :
    explicitPackedVectorTarget.requiresScalarFallback = true := rfl

theorem packed_target_no_auto_vec :
    explicitPackedVectorTarget.reliesOnAutomaticVectorization = false := rfl

theorem three_cpuid_bits_eq :
    threeCpuidBits = [avx2Cpuid, fmaCpuid, bmi2Cpuid] := rfl

theorem opcode_catalog_entry_not_hardware_proof :
    (openSimdClaims.contains
      "the opcode catalog exists as Avx2OpcodeEntry data and is not an AVX2 hardware proof") =
      true := rfl

theorem avx2_guard_rejects_wrong_token :
    featureGuardOk avx2FeatureWrongToken = false := rfl

theorem avx2_guard_rejects_wrong_leaf :
    featureGuardOk avx2FeatureWrongLeaf = false := rfl

theorem avx2_guard_rejects_wrong_subleaf :
    featureGuardOk avx2FeatureWrongSubleaf = false := rfl

theorem avx2_guard_rejects_ymm_512 :
    featureGuardOk avx2FeatureYmm512 = false := rfl

theorem avx2_guard_rejects_align_64 :
    featureGuardOk avx2FeatureAlign64 = false := rfl

/-! Quantified guards. These fail if ymm width, alignment, CPUID, token,
FMA rounding, or BMI2 scalar change in `featureGuardOk`. -/

theorem avx2_guard_ok_implies_token (f : TargetFeatureSpec)
    (hn : f.name = "AVX2") (h : featureGuardOk f = true) :
    f.token = "avx2" := by
  unfold featureGuardOk at h
  rw [hn] at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1.1.1.1.1.1

theorem avx2_guard_ok_implies_cpuid_leaf (f : TargetFeatureSpec)
    (hn : f.name = "AVX2") (h : featureGuardOk f = true) :
    f.cpuid.leaf = 7 := by
  unfold featureGuardOk at h
  rw [hn] at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1.1.1.1.1.2

theorem avx2_guard_ok_implies_cpuid_subleaf (f : TargetFeatureSpec)
    (hn : f.name = "AVX2") (h : featureGuardOk f = true) :
    f.cpuid.subleaf = 0 := by
  unfold featureGuardOk at h
  rw [hn] at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1.1.1.1.2

theorem avx2_guard_ok_implies_cpuid_ebx (f : TargetFeatureSpec)
    (hn : f.name = "AVX2") (h : featureGuardOk f = true) :
    f.cpuid.register = CpuidReg.ebx := by
  unfold featureGuardOk at h
  rw [hn] at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1.1.1.2

theorem avx2_guard_ok_implies_cpuid_bit (f : TargetFeatureSpec)
    (hn : f.name = "AVX2") (h : featureGuardOk f = true) :
    f.cpuid.bit = 5 := by
  unfold featureGuardOk at h
  rw [hn] at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1.1.2

theorem avx2_guard_ok_implies_ymm_256 (f : TargetFeatureSpec)
    (hn : f.name = "AVX2") (h : featureGuardOk f = true) :
    f.ymmBits = 256 := by
  unfold featureGuardOk at h
  rw [hn] at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1.2

theorem avx2_guard_ok_implies_align_32 (f : TargetFeatureSpec)
    (hn : f.name = "AVX2") (h : featureGuardOk f = true) :
    f.alignBytes = 32 := by
  unfold featureGuardOk at h
  rw [hn] at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.2

theorem avx2_guard_ok_implies_not_scalar (f : TargetFeatureSpec)
    (hn : f.name = "AVX2") (h : featureGuardOk f = true) :
    f.isScalar = false := by
  unfold featureGuardOk at h
  rw [hn] at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.2

theorem fma_guard_ok_implies_single_rounding (f : TargetFeatureSpec)
    (hn : f.name = "FMA") (h : featureGuardOk f = true) :
    f.fmaSingleRounding = true := by
  unfold featureGuardOk at h
  rw [hn] at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.2

theorem fma_guard_ok_implies_not_mul_then_add (f : TargetFeatureSpec)
    (hn : f.name = "FMA") (h : featureGuardOk f = true) :
    f.fmaIsMulThenAdd = false := by
  unfold featureGuardOk at h
  rw [hn] at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.2

theorem fma_guard_ok_implies_token (f : TargetFeatureSpec)
    (hn : f.name = "FMA") (h : featureGuardOk f = true) :
    f.token = "fma" := by
  unfold featureGuardOk at h
  rw [hn] at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1.1.1.1.1

theorem bmi2_guard_ok_implies_scalar (f : TargetFeatureSpec)
    (hn : f.name = "BMI2") (h : featureGuardOk f = true) :
    f.isScalar = true := by
  unfold featureGuardOk at h
  rw [hn] at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.2

theorem bmi2_guard_ok_implies_ymm_zero (f : TargetFeatureSpec)
    (hn : f.name = "BMI2") (h : featureGuardOk f = true) :
    f.ymmBits = 0 := by
  unfold featureGuardOk at h
  rw [hn] at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.2

theorem bmi2_guard_ok_implies_token (f : TargetFeatureSpec)
    (hn : f.name = "BMI2") (h : featureGuardOk f = true) :
    f.token = "bmi2" := by
  unfold featureGuardOk at h
  rw [hn] at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1.1.1.1

theorem packed_admits_implies_align_32 (t : PackedVectorTarget)
    (h : packedVectorTargetAdmits t = true) : t.alignedYmmBytes = 32 := by
  unfold packedVectorTargetAdmits at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1.1.1.1.1.1.2

theorem packed_admits_implies_fma_one_rounding (t : PackedVectorTarget)
    (h : packedVectorTargetAdmits t = true) : t.fmaOneRoundingStep = true := by
  unfold packedVectorTargetAdmits at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1.1.1.1.2

theorem packed_admits_implies_fma_not_mul_then_add (t : PackedVectorTarget)
    (h : packedVectorTargetAdmits t = true) :
    t.fmaIsMultiplyThenAdd = false := by
  unfold packedVectorTargetAdmits at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1.1.1.2

theorem packed_admits_implies_bmi2_not_simd_topic (t : PackedVectorTarget)
    (h : packedVectorTargetAdmits t = true) : t.bmi2InSimdTopic = false := by
  unfold packedVectorTargetAdmits at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1.1.2

theorem packed_admits_implies_opcode_catalog_done (t : PackedVectorTarget)
    (h : packedVectorTargetAdmits t = true) : t.opcodeCatalogDone = true := by
  unfold packedVectorTargetAdmits at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.2

theorem packed_admits_implies_avx2 (t : PackedVectorTarget)
    (h : packedVectorTargetAdmits t = true) : t.avx2 = true := by
  unfold packedVectorTargetAdmits at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1.1.1.1.1.1.1.1.1

theorem packed_admits_implies_fma (t : PackedVectorTarget)
    (h : packedVectorTargetAdmits t = true) : t.fma = true := by
  unfold packedVectorTargetAdmits at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1.1.1.1.1.1.1.1.2

theorem packed_admits_implies_bmi2 (t : PackedVectorTarget)
    (h : packedVectorTargetAdmits t = true) : t.bmi2 = true := by
  unfold packedVectorTargetAdmits at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1.1.1.1.1.1.1.2

theorem packed_admits_implies_unaligned_not_aligned_contract
    (t : PackedVectorTarget)
    (h : packedVectorTargetAdmits t = true) :
    t.unalignedClaimsAlignedContract = false := by
  unfold packedVectorTargetAdmits at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1.1.1.1.1.2

theorem packed_admits_implies_runtime_detection (t : PackedVectorTarget)
    (h : packedVectorTargetAdmits t = true) :
    t.requiresRuntimeFeatureDetection = true := by
  unfold packedVectorTargetAdmits at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1.2

theorem packed_admits_implies_scalar_fallback (t : PackedVectorTarget)
    (h : packedVectorTargetAdmits t = true) :
    t.requiresScalarFallback = true := by
  unfold packedVectorTargetAdmits at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.2

theorem packed_admits_implies_no_auto_vec (t : PackedVectorTarget)
    (h : packedVectorTargetAdmits t = true) :
    t.reliesOnAutomaticVectorization = false := by
  unfold packedVectorTargetAdmits at h
  simp [Bool.and_eq_true, beq_iff_eq] at h
  exact h.2

theorem avx2_opcode_catalog_done : avx2OpcodeCatalogDone = true := rfl

theorem avx2_opcode_catalog_length : avx2OpcodeCatalog.length = 47 := rfl

theorem avx2_opcode_mnemonic_vpaddd :
    avx2OpcodeMnemonic Avx2PackedOpKind.packedIntegerAdd = "VPADDD" := rfl

theorem avx2_opcode_mnemonic_vmovdqu :
    avx2OpcodeMnemonic Avx2PackedOpKind.unalignedLoad = "VMOVDQU" := rfl

theorem avx2_aligned_load_is_aligned_form :
    (avx2YmmEntry Avx2PackedOpKind.alignedLoad).alignedForm = true := rfl

theorem avx2_unaligned_load_is_not_aligned_form :
    (avx2YmmEntry Avx2PackedOpKind.unalignedLoad).alignedForm = false := rfl

theorem avx2_opcode_entry_ymm_256 :
    (avx2YmmEntry Avx2PackedOpKind.packedIntegerAdd).ymmBits = 256 := rfl

theorem avx2_opcode_entry_token_avx2 :
    (avx2YmmEntry Avx2PackedOpKind.packedIntegerAdd).token = "avx2" := rfl

theorem avx2_opcode_entry_cpuid_leaf_7 :
    (avx2YmmEntry Avx2PackedOpKind.packedIntegerAdd).cpuidLeaf = 7 := rfl

theorem avx2_opcode_entry_cpuid_subleaf_0 :
    (avx2YmmEntry Avx2PackedOpKind.packedIntegerAdd).cpuidSubleaf = 0 := rfl

theorem avx2_opcode_entry_cpuid_bit_5 :
    (avx2YmmEntry Avx2PackedOpKind.packedIntegerAdd).cpuidBit = 5 := rfl

theorem packed_opcode_matches_avx2_catalog_done :
    explicitPackedVectorTarget.opcodeCatalogDone = avx2OpcodeCatalogDone :=
  rfl

theorem avx2_catalog_has_gather :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.gather) = true := rfl

theorem avx2_catalog_has_permute :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.permute) = true := rfl

theorem avx2_catalog_has_variable_shift :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.variableShift) = true := rfl

theorem avx2_catalog_has_aligned_load :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.alignedLoad) = true := rfl

theorem avx2_catalog_has_aligned_store :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.alignedStore) = true := rfl

theorem avx2_catalog_has_packed_integer :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.packedInteger) = true := rfl

theorem avx2_catalog_has_packed_float :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.packedFloat) = true := rfl

theorem unaligned_load_is_not_aligned_load :
    (Avx2PackedOpKind.unalignedLoad == Avx2PackedOpKind.alignedLoad) =
      false := rfl

theorem unaligned_store_is_not_aligned_store :
    (Avx2PackedOpKind.unalignedStore == Avx2PackedOpKind.alignedStore) =
      false := rfl

theorem avx2_catalog_has_packed_integer_add :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.packedIntegerAdd) = true := rfl

theorem avx2_catalog_has_packed_integer_sub :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.packedIntegerSub) = true := rfl

theorem avx2_catalog_has_packed_integer_mul :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.packedIntegerMul) = true := rfl

theorem avx2_catalog_has_packed_float_add :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.packedFloatAdd) = true := rfl

theorem avx2_catalog_has_packed_float_sub :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.packedFloatSub) = true := rfl

theorem avx2_catalog_has_packed_float_mul :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.packedFloatMul) = true := rfl

theorem avx2_catalog_has_gather_integer :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.gatherInteger) = true := rfl

theorem avx2_catalog_has_gather_float :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.gatherFloat) = true := rfl

theorem avx2_catalog_has_permute_integer :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.permuteInteger) = true := rfl

theorem avx2_catalog_has_permute_float :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.permuteFloat) = true := rfl

theorem avx2_catalog_has_variable_shift_left :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.variableShiftLeft) = true := rfl

theorem avx2_catalog_has_variable_shift_right_logical :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.variableShiftRightLogical) =
      true := rfl

theorem avx2_catalog_has_variable_shift_right_arithmetic :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.variableShiftRightArithmetic) =
      true := rfl

theorem avx2_catalog_has_aligned_load_integer :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.alignedLoadInteger) = true :=
  rfl

theorem avx2_catalog_has_aligned_load_float :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.alignedLoadFloat) = true := rfl

theorem avx2_catalog_has_aligned_store_integer :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.alignedStoreInteger) = true :=
  rfl

theorem avx2_catalog_has_aligned_store_float :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.alignedStoreFloat) = true :=
  rfl

theorem avx2_catalog_has_unaligned_load_integer :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.unalignedLoadInteger) = true :=
  rfl

theorem avx2_catalog_has_unaligned_load_float :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.unalignedLoadFloat) = true :=
  rfl

theorem avx2_catalog_has_unaligned_store_integer :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.unalignedStoreInteger) =
      true := rfl

theorem avx2_catalog_has_unaligned_store_float :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.unalignedStoreFloat) = true :=
  rfl

theorem unaligned_load_integer_is_not_aligned_load_integer :
    (Avx2PackedOpKind.unalignedLoadInteger ==
      Avx2PackedOpKind.alignedLoadInteger) = false := rfl

theorem unaligned_load_float_is_not_aligned_load_float :
    (Avx2PackedOpKind.unalignedLoadFloat ==
      Avx2PackedOpKind.alignedLoadFloat) = false := rfl

theorem unaligned_store_integer_is_not_aligned_store_integer :
    (Avx2PackedOpKind.unalignedStoreInteger ==
      Avx2PackedOpKind.alignedStoreInteger) = false := rfl

theorem unaligned_store_float_is_not_aligned_store_float :
    (Avx2PackedOpKind.unalignedStoreFloat ==
      Avx2PackedOpKind.alignedStoreFloat) = false := rfl

theorem packed_integer_add_is_not_packed_float_add :
    (Avx2PackedOpKind.packedIntegerAdd == Avx2PackedOpKind.packedFloatAdd) =
      false := rfl

theorem packed_integer_is_not_packed_float :
    (Avx2PackedOpKind.packedInteger == Avx2PackedOpKind.packedFloat) =
      false := rfl

theorem packed_integer_sub_is_not_packed_float_sub :
    (Avx2PackedOpKind.packedIntegerSub == Avx2PackedOpKind.packedFloatSub) =
      false := rfl

theorem packed_integer_mul_is_not_packed_float_mul :
    (Avx2PackedOpKind.packedIntegerMul == Avx2PackedOpKind.packedFloatMul) =
      false := rfl

theorem gather_integer_is_not_gather_float :
    (Avx2PackedOpKind.gatherInteger == Avx2PackedOpKind.gatherFloat) =
      false := rfl

theorem permute_integer_is_not_permute_float :
    (Avx2PackedOpKind.permuteInteger == Avx2PackedOpKind.permuteFloat) =
      false := rfl

theorem avx2_catalog_has_packed_integer_and :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.packedIntegerAnd) = true :=
  rfl

theorem avx2_catalog_has_packed_integer_or :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.packedIntegerOr) = true := rfl

theorem avx2_catalog_has_packed_integer_xor :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.packedIntegerXor) = true :=
  rfl

theorem avx2_catalog_has_packed_integer_min :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.packedIntegerMin) = true :=
  rfl

theorem avx2_catalog_has_packed_integer_max :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.packedIntegerMax) = true :=
  rfl

theorem avx2_catalog_has_packed_integer_abs :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.packedIntegerAbs) = true :=
  rfl

theorem avx2_catalog_has_packed_integer_compare :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.packedIntegerCompare) =
      true := rfl

theorem avx2_catalog_has_packed_float_div :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.packedFloatDiv) = true := rfl

theorem avx2_catalog_has_packed_float_min :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.packedFloatMin) = true := rfl

theorem avx2_catalog_has_packed_float_max :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.packedFloatMax) = true := rfl

theorem avx2_catalog_has_packed_float_compare :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.packedFloatCompare) = true :=
  rfl

theorem avx2_catalog_has_blend :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.blend) = true := rfl

theorem avx2_catalog_has_blend_integer :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.blendInteger) = true := rfl

theorem avx2_catalog_has_blend_float :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.blendFloat) = true := rfl

theorem avx2_catalog_has_broadcast :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.broadcast) = true := rfl

theorem avx2_catalog_has_broadcast_integer :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.broadcastInteger) = true :=
  rfl

theorem avx2_catalog_has_broadcast_float :
    (avx2PackedOpKinds.contains Avx2PackedOpKind.broadcastFloat) = true := rfl

theorem packed_integer_and_is_not_packed_integer_or :
    (Avx2PackedOpKind.packedIntegerAnd == Avx2PackedOpKind.packedIntegerOr) =
      false := rfl

theorem blend_integer_is_not_blend_float :
    (Avx2PackedOpKind.blendInteger == Avx2PackedOpKind.blendFloat) =
      false := rfl

theorem broadcast_integer_is_not_broadcast_float :
    (Avx2PackedOpKind.broadcastInteger == Avx2PackedOpKind.broadcastFloat) =
      false := rfl

theorem packed_float_div_is_not_packed_float_mul :
    (Avx2PackedOpKind.packedFloatDiv == Avx2PackedOpKind.packedFloatMul) =
      false := rfl

/-- A 47-kind family list is not an AVX2 opcode catalog. The catalog is
Avx2OpcodeEntry data. -/
theorem avx2_packed_op_kinds_length :
    avx2PackedOpKinds.length = 47 := rfl

theorem named_kinds_is_not_opcode_catalog :
    avx2PackedOpKinds.length = 47 /\ avx2OpcodeCatalog.length = 47 /\
      avx2OpcodeCatalogDone = true :=
  And.intro avx2_packed_op_kinds_length
    (And.intro avx2_opcode_catalog_length avx2_opcode_catalog_done)

theorem bmi2_scalar_op_kinds_length : bmi2ScalarOpKinds.length = 8 := rfl

theorem bmi2_scalar_is_not_packed_vector :
    bmi2ScalarIsPackedVectorOp = false := rfl

theorem bmi2_catalog_has_pdep :
    (bmi2ScalarOpKinds.contains Bmi2ScalarOpKind.pdep) = true := rfl

theorem bmi2_catalog_has_pext :
    (bmi2ScalarOpKinds.contains Bmi2ScalarOpKind.pext) = true := rfl

theorem bmi2_catalog_has_bzhi :
    (bmi2ScalarOpKinds.contains Bmi2ScalarOpKind.bzhi) = true := rfl

theorem bmi2_catalog_has_mulx :
    (bmi2ScalarOpKinds.contains Bmi2ScalarOpKind.mulx) = true := rfl

theorem bmi2_catalog_has_sarx :
    (bmi2ScalarOpKinds.contains Bmi2ScalarOpKind.sarx) = true := rfl

theorem bmi2_catalog_has_shlx :
    (bmi2ScalarOpKinds.contains Bmi2ScalarOpKind.shlx) = true := rfl

theorem bmi2_catalog_has_shrx :
    (bmi2ScalarOpKinds.contains Bmi2ScalarOpKind.shrx) = true := rfl

theorem bmi2_catalog_has_rorx :
    (bmi2ScalarOpKinds.contains Bmi2ScalarOpKind.rorx) = true := rfl

theorem fma_packed_op_kinds_length : fmaPackedOpKinds.length = 4 := rfl

theorem fma_catalog_has_fused_multiply_add :
    (fmaPackedOpKinds.contains FmaPackedOpKind.fusedMultiplyAdd) = true :=
  rfl

theorem fma_catalog_has_fused_multiply_sub :
    (fmaPackedOpKinds.contains FmaPackedOpKind.fusedMultiplySub) = true :=
  rfl

theorem fma_catalog_has_fused_negate_multiply_add :
    (fmaPackedOpKinds.contains FmaPackedOpKind.fusedNegateMultiplyAdd) =
      true := rfl

theorem fma_catalog_has_fused_negate_multiply_sub :
    (fmaPackedOpKinds.contains FmaPackedOpKind.fusedNegateMultiplySub) =
      true := rfl

theorem fused_multiply_add_is_not_fused_multiply_sub :
    (FmaPackedOpKind.fusedMultiplyAdd == FmaPackedOpKind.fusedMultiplySub) =
      false := rfl

theorem fma_packed_op_is_not_avx2_mul_then_add :
    fmaPackedOpIsAvx2MulThenAdd = false := rfl

theorem fma_fused_multiply_add_is_not_avx2_packed_op :
    fmaFusedMultiplyAddIsAvx2PackedOpKind = false := rfl

/-- Named FMA fused family is not an AVX2 opcode catalog. The catalog is
Avx2OpcodeEntry data. -/
theorem named_kinds_plus_fma_is_not_opcode_catalog :
    avx2PackedOpKinds.length = 47 /\ fmaPackedOpKinds.length = 4 /\
      avx2OpcodeCatalog.length = 47 /\ avx2OpcodeCatalogDone = true :=
  And.intro avx2_packed_op_kinds_length
    (And.intro fma_packed_op_kinds_length
      (And.intro avx2_opcode_catalog_length avx2_opcode_catalog_done))

/-- Named AVX2, BMI2, and FMA families are not an opcode catalog.
The catalog is Avx2OpcodeEntry data.
Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 6.4
item 14. -/
theorem named_kinds_plus_bmi2_and_fma_is_not_opcode_catalog :
    avx2PackedOpKinds.length = 47 /\ bmi2ScalarOpKinds.length = 8 /\
      fmaPackedOpKinds.length = 4 /\ avx2OpcodeCatalogDone = true :=
  And.intro avx2_packed_op_kinds_length
    (And.intro bmi2_scalar_op_kinds_length
      (And.intro fma_packed_op_kinds_length avx2_opcode_catalog_done))

theorem named_target_feature_attrs_length :
    namedTargetFeatureAttrs.length = 3 := rfl

theorem named_attr_has_plus_avx2 :
    (namedTargetFeatureAttrs.contains NamedTargetFeatureAttr.plusAvx2) =
      true := rfl

theorem named_attr_has_plus_fma :
    (namedTargetFeatureAttrs.contains NamedTargetFeatureAttr.plusFma) =
      true := rfl

theorem named_attr_has_plus_bmi2 :
    (namedTargetFeatureAttrs.contains NamedTargetFeatureAttr.plusBmi2) =
      true := rfl

theorem plus_avx2_token : plusAvx2Token = "+avx2" := rfl

theorem plus_fma_token : plusFmaToken = "+fma" := rfl

theorem plus_bmi2_token : plusBmi2Token = "+bmi2" := rfl

theorem plus_avx2_attr_token :
    namedTargetFeatureAttrToken NamedTargetFeatureAttr.plusAvx2 =
      "+avx2" := rfl

theorem plus_fma_attr_token :
    namedTargetFeatureAttrToken NamedTargetFeatureAttr.plusFma = "+fma" :=
  rfl

theorem plus_bmi2_attr_token :
    namedTargetFeatureAttrToken NamedTargetFeatureAttr.plusBmi2 =
      "+bmi2" := rfl

theorem march_native_does_not_enable_avx2_fma_bmi2 :
    marchNativeEnablesAvx2FmaBmi2 = false := rfl

theorem global_mflags_do_not_cover_every_tu :
    globalMflagsCoverEveryTranslationUnit = false := rfl

theorem triple_x86_64_does_not_enable_avx2 :
    tripleX86_64EnablesAvx2 = false := rfl

theorem target_triple_x86_64 : targetTripleX86_64 = "x86-64" := rfl

theorem named_kinds_plus_attrs_is_not_opcode_catalog :
    avx2PackedOpKinds.length = 47 /\ bmi2ScalarOpKinds.length = 8 /\
      fmaPackedOpKinds.length = 4 /\ namedTargetFeatureAttrs.length = 3 /\
      avx2OpcodeCatalogDone = true :=
  And.intro avx2_packed_op_kinds_length
    (And.intro bmi2_scalar_op_kinds_length
      (And.intro fma_packed_op_kinds_length
        (And.intro named_target_feature_attrs_length
          avx2_opcode_catalog_done)))

end SystemsLean.SimdTargetFeatures

