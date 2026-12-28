/-
  SPDX: Unlicense
  UNIT_SURFACE host surface. Module: SystemsLean.FastSafeC
  SKELETON honesty marker (unit walk; host elaborator package).
  RUNTIME-FS. ASCII only. Not freestanding emit. not freestanding C.
  Not product self-host complete.
  FastSafeC is the overlap of SafeC and FastC. Specification 0002
  Clause 3.18, Clause 4.2 item 6, and Clause 6.3. This file does not
  copy that specification. It imports the living SafeC overlap. It does
  not invent FastSafeC block syntax. Named metrics live in
  SystemsLean.FastSafeCMetric. Slice lock-freedom, slice IR typecheck,
  and slice emit identity are asTheorem. Product FastC lock-freedom
  proofs, Slake typecheck of Slake, and dest-C byte identity stay
  unfinished. ccomp is optional. Silence does not select FastSafeC.
  A FastSafeC mark does not waive byte identity of emit. Occupancy
  stays 49. systemsLeanReadyForUse stays false.
  Module: SystemsLean.FastSafeC
  ASCII only. Zero sorry.
-/

import SystemsLean.SafeC
import SystemsLean.FastSafeCMetric
import SystemsLean.LlvmInstr
import SystemsLean.LlvmMem
import SystemsLean.LlvmMultSsa

namespace SystemsLean.FastSafeC

open SystemsLean.SafeC
open SystemsLean.FastSafeCMetric

/-- Occupancy stays 49 names. -/
def occupancy : Nat := FastSafeCMetric.occupancy

/-- Systems Lean remains not ready for use. -/
def systemsLeanReadyForUse : Bool :=
  FastSafeCMetric.systemsLeanReadyForUse

/-- This module does not own package typecheck. -/
def slakeOwnsPackageTypecheck : Bool :=
  FastSafeCMetric.slakeOwnsPackageTypecheck

/-- FullHost stays false. -/
def fullHost : Bool := SafeC.fullHost

/-- The overlap is SafeC and FastC together. Living structure from SafeC. -/
abbrev Overlap := FastSafeCOverlap

/-- FastC side of the overlap. Living inductive from SafeC. -/
abbrev Fast := FastC

/-- Imported uniqueness. Not a second encoding of the specification. -/
theorem overlap_is_best_balance
    (c : BalanceChoice)
    (hs : keepsSafety c)
    (hp : keepsPerformance c) :
    c = BalanceChoice.overlap :=
  best_balance_is_overlap c hs hp

/-- Imported eta. Every overlap still has both sides. -/
theorem overlap_has_both (o : Overlap) :
    o = { safe := o.safe, fast := o.fast } :=
  overlap_eta o

/-- Imported iff form of the uniqueness theorem. -/
theorem overlap_iff (c : BalanceChoice) :
    Iff (And (keepsSafety c) (keepsPerformance c))
      (c = BalanceChoice.overlap) :=
  keeps_both_iff_overlap c

/-- Overlap uniqueness compiled in SafeC. These modules import it.
    Slice lock-freedom, slice IR typecheck, and slice emit identity are
    asTheorem. Product FastC proofs, Slake typecheck of Slake, and
    dest-C identity stay unfinished. -/
def importedBalanceProof : Bool := SafeC.balanceProofCarriedOut

theorem imported_balance_proof_true :
    importedBalanceProof = true := rfl

theorem occupancy_is_49 : occupancy = 49 := rfl

theorem systems_lean_ready_for_use_false :
    systemsLeanReadyForUse = false := rfl

theorem slake_owns_package_typecheck_false :
    slakeOwnsPackageTypecheck = false := rfl

theorem full_host_false : fullHost = false := rfl

theorem silence_does_not_select_fast_safe_c :
    FastSafeCMetric.silenceSelects = false := rfl

theorem mark_does_not_waive_byte_identity :
    FastSafeCMetric.markWaivesByteIdentity = false := rfl

theorem ccomp_optional :
    FastSafeCMetric.ccompRequired = false := rfl

theorem lock_freedom_not_claimed :
    FastSafeCMetric.lockFreedomProofsDone = false := rfl

theorem slake_typecheck_not_claimed :
    FastSafeCMetric.slakeTypecheckDone = false := rfl

theorem byte_identity_not_claimed :
    FastSafeCMetric.byteIdentityOfEmitDone = false := rfl

theorem fast_c_not_security_priority :
    SafeC.fastCIsSecurityPriority = false := rfl

theorem overlap_does_not_replace_safe_c :
    SafeC.fastSafeCReplacesSafeC = false := rfl

theorem overlap_does_not_replace_fast_c :
    SafeC.fastSafeCReplacesFastC = false := rfl

theorem product_emit_uses_no_garbage_collector :
    SafeC.productEmitUsesGarbageCollector = false := rfl

theorem safe_judgments_as_theorem :
    FastSafeCMetric.status NamedMetric.safeJudgments
      = MetricStatus.asTheorem := rfl

theorem parallelism_as_definition :
    FastSafeCMetric.status NamedMetric.fastCParallelism
      = MetricStatus.asDefinition := rfl

theorem atomics_as_definition :
    FastSafeCMetric.status NamedMetric.atomics
      = MetricStatus.asDefinition := rfl

theorem threading_as_definition :
    FastSafeCMetric.status NamedMetric.threading
      = MetricStatus.asDefinition := rfl

theorem lock_freedom_as_theorem :
    FastSafeCMetric.status NamedMetric.lockFreedom
      = MetricStatus.asTheorem := rfl

theorem slake_typecheck_as_theorem :
    FastSafeCMetric.status NamedMetric.slakeTypecheck
      = MetricStatus.asTheorem := rfl

theorem byte_identity_as_theorem :
    FastSafeCMetric.status NamedMetric.byteIdentity
      = MetricStatus.asTheorem := rfl

theorem parallelism_lanes_one :
    FastSafeCMetric.parallelismMetric.value = 1 := rfl

theorem atomics_ops_zero :
    FastSafeCMetric.atomicsMetric.value = 0 := rfl

theorem extra_threads_zero :
    FastSafeCMetric.threadingMetric.value = 0 := rfl

theorem instr_kind_count_nine :
    FastSafeCMetric.instrKindMetric.value = 9 := rfl

theorem occupancy_metric_forty_nine :
    FastSafeCMetric.occupancyMetric.value = 49 := rfl

theorem named_function_metric_seven :
    FastSafeCMetric.namedFunctionMetric.value = 7 := rfl

theorem terminator_metric_three :
    FastSafeCMetric.terminatorMetric.value = 3 := rfl

theorem memory_op_metric_four :
    FastSafeCMetric.memoryOpMetric.value = 4 := rfl

theorem module_header_metric_three :
    FastSafeCMetric.moduleHeaderMetric.value = 3 := rfl

theorem llvm_ir_lowering_as_definition :
    FastSafeCMetric.status NamedMetric.llvmIrLowering
      = MetricStatus.asDefinition := rfl

theorem end_to_end_emitter_as_definition :
    FastSafeCMetric.status NamedMetric.endToEndEmitter
      = MetricStatus.asDefinition := rfl

theorem beyond_not_yet_count_ten :
    FastSafeCMetric.beyondNotYetCount = 10 := by
  native_decide

theorem exec_metrics_length_eleven :
    FastSafeCMetric.execMetrics.length = 11 := rfl

theorem not_yet_count_zero :
    FastSafeCMetric.notYetCount = 0 := by
  native_decide

theorem named_metrics_length_ten :
    FastSafeCMetric.namedMetrics.length = 10 := rfl

theorem llvm_full_backend_metric_zero :
    FastSafeCMetric.llvmInstrFullBackendMetric.value = 0 := rfl

theorem llvm_instr_full_backend_metric_id :
    FastSafeCMetric.llvmInstrFullBackendMetric.id
      = "llvmInstrFullBackendClaimed" := rfl

theorem llvm_mult_ssa_full_backend_metric_zero :
    FastSafeCMetric.llvmMultSsaFullBackendMetric.value = 0 := rfl

theorem llvm_mult_ssa_full_backend_metric_id :
    FastSafeCMetric.llvmMultSsaFullBackendMetric.id
      = "llvmMultSsaFullBackendClaimed" := rfl

theorem claimed_done_lock_freedom_false :
    FastSafeCMetric.claimedDone NamedMetric.lockFreedom = false := rfl

theorem claimed_done_slake_typecheck_false :
    FastSafeCMetric.claimedDone NamedMetric.slakeTypecheck = false := rfl

theorem claimed_done_byte_identity_false :
    FastSafeCMetric.claimedDone NamedMetric.byteIdentity = false := rfl

/-- Uses SafeC.fastSafeCIsOverlapOfSafeCAndFastC
    (SafeC.lean: `def fastSafeCIsOverlapOfSafeCAndFastC : Bool := true`).
    Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
    Clause 3.18. -/
theorem overlap_flag_from_safe_c :
    SafeC.fastSafeCIsOverlapOfSafeCAndFastC = true := rfl

/-- Uses SafeC.lockFreeIsAbsenceOfMutex
    (SafeC.lean: `def lockFreeIsAbsenceOfMutex : Bool := false`).
    Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
    Clause 3.18. Not a lock-freedom proof. -/
theorem lock_free_is_not_absence_of_mutex :
    SafeC.lockFreeIsAbsenceOfMutex = false := rfl

/-- Uses SafeC.lockFreeIsCompareAndSwap
    (SafeC.lean: `def lockFreeIsCompareAndSwap : Bool := false`).
    Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
    Clause 3.18. Not a lock-freedom proof. -/
theorem lock_free_is_not_compare_and_swap :
    SafeC.lockFreeIsCompareAndSwap = false := rfl

/-- Uses SafeC.overlapNamesExplicitAllocAndFree
    (SafeC.lean: `def overlapNamesExplicitAllocAndFree : Bool :=`).
    Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
    Clause 4.2 item 6. -/
theorem overlap_names_explicit_alloc_and_free :
    SafeC.overlapNamesExplicitAllocAndFree = true := rfl

/-- Uses SafeC.glibcMallocIsUniqueBlockAgainstUntypedC
    (SafeC.lean: `def glibcMallocIsUniqueBlockAgainstUntypedC : Bool := false`). -/
theorem glibc_malloc_is_not_unique_block :
    SafeC.glibcMallocIsUniqueBlockAgainstUntypedC = false := rfl

/-- Uses SafeC.occupancy (SafeC.lean: `def occupancy : Nat := 49`). -/
theorem occupancy_from_safe_c : occupancy = SafeC.occupancy := rfl

/-- Sequential unique C inventory is not a product lock-freedom proof.
    Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
    Clause 3.18 and Clause 6.3. Slice lockFreedom is asTheorem. Product
    FastC proofs stay false. -/
theorem sequential_inventory_is_not_lock_freedom :
    FastSafeCMetric.status NamedMetric.lockFreedom
      = MetricStatus.asTheorem
      /\ FastSafeCMetric.atomicsMetric.value = 0
      /\ FastSafeCMetric.threadingMetric.value = 0
      /\ FastSafeCMetric.lockFreedomProofsDone = false :=
  FastSafeCMetric.sequential_inventory_is_not_lock_freedom

/-- Slice IR typecheck is asTheorem. Slake typecheck of Slake stays
    unfinished. Not a claim that Slake typechecks Slake. Cite Clause 6.3. -/
theorem slake_typecheck_as_theorem_and_not_ready :
    FastSafeCMetric.status NamedMetric.slakeTypecheck
      = MetricStatus.asTheorem
      /\ FastSafeCMetric.slakeTypecheckDone = false
      /\ systemsLeanReadyForUse = false :=
  FastSafeCMetric.slake_typecheck_as_theorem_and_not_ready

/-- A FastSafeC mark does not waive byte identity of emit.
    Cite Clause 4.2 item 6 and Clause 6.3. Slice emit identity is
    asTheorem. Product dest-C identity stays false. -/
theorem byte_identity_as_theorem_not_waived :
    FastSafeCMetric.status NamedMetric.byteIdentity
      = MetricStatus.asTheorem
      /\ FastSafeCMetric.markWaivesByteIdentity = false
      /\ FastSafeCMetric.byteIdentityOfEmitDone = false :=
  FastSafeCMetric.byte_identity_as_theorem_not_waived

/-- The three Clause 4.2 item 6 slice metrics are asTheorem together. -/
theorem three_spec_metrics_are_theorems :
    FastSafeCMetric.status NamedMetric.lockFreedom
      = MetricStatus.asTheorem
      /\ FastSafeCMetric.status NamedMetric.slakeTypecheck
        = MetricStatus.asTheorem
      /\ FastSafeCMetric.status NamedMetric.byteIdentity
        = MetricStatus.asTheorem :=
  FastSafeCMetric.three_spec_metrics_are_theorems

theorem slice_lock_freedom :
    (forall (k : SystemsLean.LlvmInstr.InstrKind),
      SystemsLean.LlvmInstr.opcodeIsMutexApi k = false)
      /\ FastSafeCMetric.sliceMemHasNoMutexApi = true
      /\ FastSafeCMetric.atomicsMetric.value = 0
      /\ FastSafeCMetric.threadingMetric.value = 0
      /\ FastSafeCMetric.lockFreedomProofsDone = false
      /\ FastSafeCMetric.status NamedMetric.lockFreedom
        = MetricStatus.asTheorem :=
  FastSafeCMetric.slice_lock_freedom

theorem slice_typecheck :
    FastSafeCMetric.sliceTypecheckSurface.length = 5
      /\ SystemsLean.LlvmInstr.occupancy = 49
      /\ SystemsLean.LlvmMem.occupancy = 49
      /\ occupancy = 49
      /\ SystemsLean.LlvmInstr.llvmInstrFullBackendClaimed = false
      /\ SystemsLean.LlvmMultSsa.llvmMultSsaFullBackendClaimed = false
      /\ slakeOwnsPackageTypecheck = false
      /\ FastSafeCMetric.slakeTypecheckDone = false
      /\ systemsLeanReadyForUse = false
      /\ FastSafeCMetric.status NamedMetric.slakeTypecheck
        = MetricStatus.asTheorem :=
  FastSafeCMetric.slice_typecheck

theorem slice_byte_identity :
    FastSafeCMetric.livingIrSha256
      = "a236b4d84873030a82e6e223df71198228df32f8065dccc22b5ad0b346913067"
      /\ SystemsLean.LlvmInstr.sourceFilename
        = "out/llvm-ir/slake_mult_ssa.ll"
      /\ SystemsLean.LlvmMultSsa.namedFunctionCount = 7
      /\ FastSafeCMetric.namedFunctionMetric.value = 7
      /\ SystemsLean.LlvmMem.gradeCellBody "%grade_ix"
        = SystemsLean.LlvmMem.gradeCellBodyFromOps "%grade_ix"
      /\ SystemsLean.LlvmMem.threeCellBandBody
        = SystemsLean.LlvmMem.threeCellBandFromOps
      /\ FastSafeCMetric.markWaivesByteIdentity = false
      /\ FastSafeCMetric.byteIdentityOfEmitDone = false
      /\ FastSafeCMetric.status NamedMetric.byteIdentity
        = MetricStatus.asTheorem :=
  FastSafeCMetric.slice_byte_identity

end SystemsLean.FastSafeC
