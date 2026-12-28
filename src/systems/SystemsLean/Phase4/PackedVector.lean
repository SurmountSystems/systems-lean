/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase4.PackedVector
UNIT_SURFACE host surface. Not freestanding emit. EDGE-RUNTIME.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.5, 3.57, 4.5, 6.4 items 14, 26, and 66.
SKELETON honesty marker (unit walk; host elaborator package).
Explicit packed vector operations as a SafeC phase model.
Catalog data lives in SystemsLean.SimdTargetFeatures.
This module is not Phase 4 emit done.
-/

import SystemsLean.SimdTargetFeatures

namespace SystemsLean.Phase4.PackedVector

/-- One explicit packed vector operation on the model path.
256-bit ymm, 32-byte aligned, CPUID leaf 7 subleaf 0 EBX bit 5, token avx2. -/
structure PackedVectorOp where
  ymmBits : Nat
  alignBytes : Nat
  cpuidLeaf : Nat
  cpuidSubleaf : Nat
  cpuidRegEbx : Bool
  cpuidBit : Nat
  token : String
  automatic : Bool
  catalogModule : String
  deriving DecidableEq, Repr

def samplePackedVectorOp : PackedVectorOp where
  ymmBits := 256
  alignBytes := 32
  cpuidLeaf := 7
  cpuidSubleaf := 0
  cpuidRegEbx := true
  cpuidBit := 5
  token := "avx2"
  automatic := false
  catalogModule := "SystemsLean.SimdTargetFeatures"

def packedVectorOpOk (p : PackedVectorOp) : Bool :=
  (p.ymmBits == 256)
    && (p.alignBytes == 32)
    && (p.cpuidLeaf == 7)
    && (p.cpuidSubleaf == 0)
    && p.cpuidRegEbx
    && (p.cpuidBit == 5)
    && (p.token == "avx2")
    && (p.automatic == false)
    && (p.catalogModule == "SystemsLean.SimdTargetFeatures")

def citesAvx2Catalog : Bool :=
  packedVectorOpOk samplePackedVectorOp
    && SystemsLean.SimdTargetFeatures.avx2OpcodeCatalogDone
    && (SystemsLean.SimdTargetFeatures.avx2Feature.ymmBits == 256)
    && (SystemsLean.SimdTargetFeatures.avx2Feature.alignBytes == 32)
    && (SystemsLean.SimdTargetFeatures.avx2Feature.token == "avx2")
    && (SystemsLean.SimdTargetFeatures.avx2Feature.cpuid.leaf == 7)
    && (SystemsLean.SimdTargetFeatures.avx2Feature.cpuid.subleaf == 0)
    && (SystemsLean.SimdTargetFeatures.avx2Feature.cpuid.bit == 5)

/-- FMA/FMA3 is one rounding step. Not multiply then add. -/
def fmaSingleRounding : Bool :=
  SystemsLean.SimdTargetFeatures.fmaFeature.fmaSingleRounding
    && (SystemsLean.SimdTargetFeatures.fmaFeature.fmaIsMulThenAdd == false)
    && (SystemsLean.SimdTargetFeatures.fmaPackedOpIsAvx2MulThenAdd == false)

/-- BMI2 is scalar. Not packed. -/
def bmi2IsScalar : Bool :=
  SystemsLean.SimdTargetFeatures.bmi2Feature.isScalar
    && (SystemsLean.SimdTargetFeatures.bmi2ScalarIsPackedVectorOp == false)

def automaticPackedVectorIsSimdProof : Bool := false

def phase4PackedVectorEmitDone : Bool := false

def phase4FinishedModel : Bool := false

/-- Phase 4 packed-vector model exists. Catalog data is not this emit. -/
def phase4PackedVectorModelExists : Bool :=
  packedVectorOpOk samplePackedVectorOp
    && citesAvx2Catalog
    && fmaSingleRounding
    && bmi2IsScalar
    && (automaticPackedVectorIsSimdProof == false)

#guard packedVectorOpOk samplePackedVectorOp = true

#guard citesAvx2Catalog = true

#guard fmaSingleRounding = true

#guard bmi2IsScalar = true

#guard phase4PackedVectorModelExists = true

#guard phase4PackedVectorEmitDone = false

#guard phase4FinishedModel = false

end SystemsLean.Phase4.PackedVector
