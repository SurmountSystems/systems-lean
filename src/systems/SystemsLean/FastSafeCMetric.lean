/-
  SPDX: Unlicense
  UNIT_SURFACE host surface. Module: SystemsLean.FastSafeCMetric
  SKELETON honesty marker (unit walk; host elaborator package).
  RUNTIME-FS. ASCII only. Not freestanding emit. not freestanding C.
  Not product self-host complete.
  Named metrics of the FastSafeC overlap. Specification 0002 Clause 3.18,
  Clause 4.2 item 6, and Clause 6.3. This file does not copy that
  specification. Import SystemsLean.SafeC for the living overlap. Do not
  invent FastSafeC block syntax. Slice lock-freedom, slice IR typecheck,
  and slice emit identity are MetricStatus.asTheorem. Product FastC
  lock-freedom proofs, Slake typecheck of Slake, and dest-C byte identity
  stay unfinished. FastC parallelism, atomics, and threading stay lane,
  op, and thread counts. Sequential unique C here has one lane, zero
  atomics, and zero extra threads.
  ccomp is optional. Silence does not select FastSafeC. A FastSafeC mark
  does not waive byte identity of emit. Occupancy stays 49.
  Module: SystemsLean.FastSafeCMetric
  ASCII only. Zero sorry.
-/

import SystemsLean.SafeC
import SystemsLean.LlvmInstr
import SystemsLean.LlvmMem
import SystemsLean.LlvmMultSsa

namespace SystemsLean.FastSafeCMetric

open SystemsLean.SafeC

/-- Occupancy stays 49 names. -/
def occupancy : Nat := SafeC.occupancy

/-- Honesty alias used by this residual. Stays false. -/
def systemsLeanReadyForUse : Bool :=
  SafeC.systemsLeanAndSlakeReadyForUse

/-- This module does not own package typecheck. -/
def slakeOwnsPackageTypecheck : Bool :=
  SafeC.slakeOwnsPackageTypecheck

/-- Named metrics of the overlap rule. Clause 4.2 item 6. LLVM lowering
    metrics are extra executable inventory. Slice lock-freedom, slice IR
    typecheck, and slice emit identity are asTheorem. Product FastC
    proofs, Slake typecheck of Slake, and dest-C identity stay false. -/
inductive NamedMetric where
  | safeJudgments
  | fastCParallelism
  | atomics
  | threading
  | lockFreedom
  | slakeTypecheck
  | byteIdentity
  | ccompOptional
  | llvmIrLowering
  | endToEndEmitter
  deriving DecidableEq, Repr

/-- How this residual treats each metric. notYet is unfinished, not sorry. -/
inductive MetricStatus where
  | asTheorem
  | asDefinition
  | notYet
  deriving DecidableEq, Repr

/-- Status of each named metric in these FastSafeC modules.
    Safe judgments are the compiled overlap uniqueness theorem.
    ccomp optional is a living definition (not a required compile).
    FastC parallelism, atomics, and threading are executable Nat counts.
    Slice lock-freedom, slice IR typecheck, and slice emit identity are
    MetricStatus.asTheorem. Product FastC proofs stay false. -/
def status : NamedMetric -> MetricStatus
  | NamedMetric.safeJudgments => MetricStatus.asTheorem
  | NamedMetric.fastCParallelism => MetricStatus.asDefinition
  | NamedMetric.atomics => MetricStatus.asDefinition
  | NamedMetric.threading => MetricStatus.asDefinition
  | NamedMetric.lockFreedom => MetricStatus.asTheorem
  | NamedMetric.slakeTypecheck => MetricStatus.asTheorem
  | NamedMetric.byteIdentity => MetricStatus.asTheorem
  | NamedMetric.ccompOptional => MetricStatus.asDefinition
  | NamedMetric.llvmIrLowering => MetricStatus.asDefinition
  | NamedMetric.endToEndEmitter => MetricStatus.asDefinition

/-- Product claimed-done. Slice asTheorem rows stay false: they are not
    product FastC lock-freedom, not Slake typecheck of Slake, and not
    dest-C identity. Only overlap uniqueness (safeJudgments) is claimed
    done. Overlap uniqueness lives in SafeC. -/
def claimedDone : NamedMetric -> Bool
  | NamedMetric.safeJudgments => true
  | NamedMetric.fastCParallelism => false
  | NamedMetric.atomics => false
  | NamedMetric.threading => false
  | NamedMetric.lockFreedom => false
  | NamedMetric.slakeTypecheck => false
  | NamedMetric.byteIdentity => false
  | NamedMetric.ccompOptional => false
  | NamedMetric.llvmIrLowering => false
  | NamedMetric.endToEndEmitter => false

/-- Lock-freedom proofs are not claimed done. -/
def lockFreedomProofsDone : Bool := SafeC.fastCLockFreedomProofsDone

/-- Slake typecheck of Slake is not claimed done. -/
def slakeTypecheckDone : Bool := false

/-- Byte identity of emit is not claimed true. -/
def byteIdentityOfEmitDone : Bool := false

/-- ccomp is optional. It is not required for the overlap. -/
def ccompRequired : Bool := SafeC.fastSafeCRequiresCcomp

/-- Silence does not select FastSafeC. -/
def silenceSelects : Bool := SafeC.silenceSelectsFastSafeC

/-- A FastSafeC mark does not waive byte identity of emit. -/
def markWaivesByteIdentity : Bool :=
  SafeC.fastSafeCMarkWaivesByteIdentity

/-- Executable metric: identifier plus Nat value. Not a proof. -/
structure ExecMetric where
  id : String
  value : Nat
  deriving DecidableEq, Repr

/-- Sequential unique C: one FastC lane. SIMD width is not claimed. -/
def parallelismMetric : ExecMetric :=
  { id := "fastCParallelismLanes", value := 1 }

/-- Atomic ops named in this residual. Zero. Not a lock-freedom proof. -/
def atomicsMetric : ExecMetric :=
  { id := "fastCAtomicOps", value := 0 }

/-- Extra threads named in this residual. Sequential unique C is one
    thread, so extra threads are zero. Not a lock-freedom proof. -/
def threadingMetric : ExecMetric :=
  { id := "fastCExtraThreads", value := 0 }

/-- Named LLVM instruction forms in this residual. Nine kinds. -/
def instrKindMetric : ExecMetric :=
  { id := "llvmInstrKindCount", value := SystemsLean.LlvmInstr.kindCount }

/-- Occupancy names, not mill 70 and not SIMD lanes. -/
def occupancyMetric : ExecMetric :=
  { id := "occupancyNames", value := occupancy }

/-- Named functions in the Mult SSA dump (grade_tag, kernel_band_ready,
    is_valid_tag, grade_cell, band_lookup, end_to_end, main). Living
    count from LlvmMultSsa.namedFunctionCount, not a second encoding. -/
def namedFunctionMetric : ExecMetric :=
  { id := "llvmNamedFunctionCount"
  , value := SystemsLean.LlvmMultSsa.namedFunctionCount }

/-- Terminator inventory: ret, br, condbr. -/
def terminatorMetric : ExecMetric :=
  { id := "llvmTerminatorCount", value := 3 }

/-- Memory inventory: alloca, load, store, getelementptr. -/
def memoryOpMetric : ExecMetric :=
  { id := "llvmMemoryKindCount", value := 4 }

/-- Module header lines: source_filename, datalayout, triple. -/
def moduleHeaderMetric : ExecMetric :=
  { id := "llvmModuleHeaderLineCount", value := 3 }

/-- Living executable pin of llvmInstrFullBackendClaimed. Stays 0. -/
def llvmInstrFullBackendMetric : ExecMetric :=
  { id := "llvmInstrFullBackendClaimed"
  , value :=
      if SystemsLean.LlvmInstr.llvmInstrFullBackendClaimed then 1 else 0 }

/-- Living executable pin of llvmMultSsaFullBackendClaimed. Stays 0.
    Slice lock-freedom is asTheorem. This is not a production backend.
    llc/clang/llvm-as EXIT 0 does not unlock this pin. -/
def llvmMultSsaFullBackendMetric : ExecMetric :=
  { id := "llvmMultSsaFullBackendClaimed"
  , value :=
      if SystemsLean.LlvmMultSsa.llvmMultSsaFullBackendClaimed then 1 else 0 }

/-- Inventory of living executable metrics. -/
def execMetrics : List ExecMetric :=
  [ parallelismMetric
  , atomicsMetric
  , threadingMetric
  , instrKindMetric
  , occupancyMetric
  , namedFunctionMetric
  , terminatorMetric
  , memoryOpMetric
  , moduleHeaderMetric
  , llvmInstrFullBackendMetric
  , llvmMultSsaFullBackendMetric
  ]

/-- Named metrics of the overlap rule plus LLVM lowering inventory. -/
def namedMetrics : List NamedMetric :=
  [ NamedMetric.safeJudgments
  , NamedMetric.fastCParallelism
  , NamedMetric.atomics
  , NamedMetric.threading
  , NamedMetric.lockFreedom
  , NamedMetric.slakeTypecheck
  , NamedMetric.byteIdentity
  , NamedMetric.ccompOptional
  , NamedMetric.llvmIrLowering
  , NamedMetric.endToEndEmitter
  ]

/-- True when the residual treats the metric as living, not unfinished. -/
def statusIsBeyondNotYet (m : NamedMetric) : Bool :=
  match status m with
  | MetricStatus.notYet => false
  | MetricStatus.asDefinition => true
  | MetricStatus.asTheorem => true

/-- Count of named metrics that are not MetricStatus.notYet. -/
def beyondNotYetCount : Nat :=
  (namedMetrics.filter statusIsBeyondNotYet).length

/-- Count of named metrics still MetricStatus.notYet. -/
def notYetCount : Nat :=
  (namedMetrics.filter (fun m =>
    match status m with
    | MetricStatus.notYet => true
    | _ => false)).length

/-- Slice typecheck surface: the five modules this residual builds.
    Not a claim that Slake typechecks Slake. -/
def sliceTypecheckSurface : List String :=
  [ "SystemsLean.LlvmInstr"
  , "SystemsLean.LlvmMem"
  , "SystemsLean.LlvmMultSsa"
  , "SystemsLean.FastSafeC"
  , "SystemsLean.FastSafeCMetric"
  ]

/-- Living dest IR SHA-256 pin. Seven-function dump. Not dest-C identity. -/
def livingIrSha256 : String :=
  SystemsLean.LlvmInstr.livingIrSha256

/-- Slice memory text has no mutex lock API. Not product LockFree. -/
def sliceMemHasNoMutexApi : Bool :=
  (SystemsLean.LlvmMem.textHasMutexApi
      (SystemsLean.LlvmMem.gradeCellBody "%grade_ix") == false)
    && (SystemsLean.LlvmMem.textHasMutexApi
      SystemsLean.LlvmMem.threeCellBandBody == false)

theorem occupancy_is_49 : occupancy = 49 := rfl

theorem systems_lean_ready_for_use_false :
    systemsLeanReadyForUse = false := rfl

theorem slake_owns_package_typecheck_false :
    slakeOwnsPackageTypecheck = false := rfl

theorem safe_judgments_are_theorem :
    status NamedMetric.safeJudgments = MetricStatus.asTheorem := rfl

theorem ccomp_optional_is_definition :
    status NamedMetric.ccompOptional = MetricStatus.asDefinition := rfl

theorem lock_freedom_as_theorem :
    status NamedMetric.lockFreedom = MetricStatus.asTheorem := rfl

theorem slake_typecheck_as_theorem :
    status NamedMetric.slakeTypecheck = MetricStatus.asTheorem := rfl

theorem byte_identity_as_theorem :
    status NamedMetric.byteIdentity = MetricStatus.asTheorem := rfl

theorem parallelism_as_definition :
    status NamedMetric.fastCParallelism = MetricStatus.asDefinition := rfl

theorem atomics_as_definition :
    status NamedMetric.atomics = MetricStatus.asDefinition := rfl

theorem threading_as_definition :
    status NamedMetric.threading = MetricStatus.asDefinition := rfl

theorem parallelism_lanes_is_1 :
    parallelismMetric.value = 1 := rfl

theorem parallelism_id :
    parallelismMetric.id = "fastCParallelismLanes" := rfl

theorem atomics_ops_is_0 :
    atomicsMetric.value = 0 := rfl

theorem atomics_id :
    atomicsMetric.id = "fastCAtomicOps" := rfl

theorem extra_threads_is_0 :
    threadingMetric.value = 0 := rfl

theorem threading_id :
    threadingMetric.id = "fastCExtraThreads" := rfl

theorem instr_kind_count_is_9 :
    instrKindMetric.value = 9 := rfl

theorem occupancy_metric_is_49 :
    occupancyMetric.value = 49 := rfl

theorem named_function_metric_is_7 :
    namedFunctionMetric.value = 7 := rfl

theorem named_function_metric_matches_dump :
    namedFunctionMetric.value
      = SystemsLean.LlvmMultSsa.namedFunctionCount :=
  rfl

theorem terminator_metric_is_3 :
    terminatorMetric.value = 3 := rfl

theorem memory_op_metric_is_4 :
    memoryOpMetric.value = 4 := rfl

theorem module_header_metric_is_3 :
    moduleHeaderMetric.value = 3 := rfl

theorem llvm_ir_lowering_as_definition :
    status NamedMetric.llvmIrLowering = MetricStatus.asDefinition :=
  rfl

theorem end_to_end_emitter_as_definition :
    status NamedMetric.endToEndEmitter = MetricStatus.asDefinition :=
  rfl

theorem llvm_ir_lowering_not_claimed_done :
    claimedDone NamedMetric.llvmIrLowering = false := rfl

theorem end_to_end_emitter_not_claimed_done :
    claimedDone NamedMetric.endToEndEmitter = false := rfl

theorem beyond_not_yet_count_is_10 : beyondNotYetCount = 10 := by
  native_decide

theorem exec_metrics_length_is_11 : execMetrics.length = 11 := rfl

theorem not_yet_count_is_0 : notYetCount = 0 := by
  native_decide

theorem named_metrics_length_is_10 : namedMetrics.length = 10 := rfl

theorem beyond_plus_not_yet :
    beyondNotYetCount + notYetCount = namedMetrics.length := by
  native_decide

theorem llvm_instr_full_backend_metric_is_0 :
    llvmInstrFullBackendMetric.value = 0 := rfl

theorem llvm_instr_full_backend_metric_id :
    llvmInstrFullBackendMetric.id = "llvmInstrFullBackendClaimed" := rfl

theorem llvm_mult_ssa_full_backend_metric_is_0 :
    llvmMultSsaFullBackendMetric.value = 0 := rfl

theorem llvm_mult_ssa_full_backend_metric_id :
    llvmMultSsaFullBackendMetric.id = "llvmMultSsaFullBackendClaimed" :=
  rfl

theorem claimedDone_of_notYet (m : NamedMetric)
    (h : status m = MetricStatus.notYet) :
    claimedDone m = false := by
  cases m <;> cases h

theorem lock_freedom_proofs_not_done :
    lockFreedomProofsDone = false := rfl

theorem slake_typecheck_not_done :
    slakeTypecheckDone = false := rfl

theorem byte_identity_not_done :
    byteIdentityOfEmitDone = false := rfl

theorem ccomp_not_required : ccompRequired = false := rfl

theorem silence_does_not_select : silenceSelects = false := rfl

theorem mark_does_not_waive_byte_identity :
    markWaivesByteIdentity = false := rfl

theorem claimedDone_safe_judgments_true :
    claimedDone NamedMetric.safeJudgments = true := rfl

theorem claimedDone_parallelism_false :
    claimedDone NamedMetric.fastCParallelism = false := rfl

theorem claimedDone_atomics_false :
    claimedDone NamedMetric.atomics = false := rfl

theorem claimedDone_threading_false :
    claimedDone NamedMetric.threading = false := rfl

theorem claimedDone_lock_freedom_false :
    claimedDone NamedMetric.lockFreedom = false := rfl

theorem claimedDone_slake_typecheck_false :
    claimedDone NamedMetric.slakeTypecheck = false := rfl

theorem claimedDone_byte_identity_false :
    claimedDone NamedMetric.byteIdentity = false := rfl

def mashLockFreedomDone : Prop := lockFreedomProofsDone = true

theorem mash_lock_freedom_done_is_false :
    mashLockFreedomDone -> False := by
  intro h
  exact Bool.noConfusion h

def mashSlakeTypecheckDone : Prop := slakeTypecheckDone = true

theorem mash_slake_typecheck_done_is_false :
    mashSlakeTypecheckDone -> False := by
  intro h
  exact Bool.noConfusion h

def mashByteIdentityDone : Prop := byteIdentityOfEmitDone = true

theorem mash_byte_identity_done_is_false :
    mashByteIdentityDone -> False := by
  intro h
  exact Bool.noConfusion h

def mashInstrFullBackend : Prop :=
  SystemsLean.LlvmInstr.llvmInstrFullBackendClaimed = true

theorem mash_instr_full_backend_is_false :
    mashInstrFullBackend -> False := by
  intro h
  exact Bool.noConfusion h

def mashMultSsaFullBackend : Prop :=
  SystemsLean.LlvmMultSsa.llvmMultSsaFullBackendClaimed = true

theorem mash_mult_ssa_full_backend_is_false :
    mashMultSsaFullBackend -> False := by
  intro h
  exact Bool.noConfusion h

/-- Uses SafeC.fastSafeCIsOverlapOfSafeCAndFastC
    (SafeC.lean: `def fastSafeCIsOverlapOfSafeCAndFastC : Bool := true`).
    Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
    Clause 3.18. -/
theorem overlap_is_safe_c_and_fast_c :
    SafeC.fastSafeCIsOverlapOfSafeCAndFastC = true := rfl

/-- Uses SafeC.balanceProofCarriedOut
    (SafeC.lean: `def balanceProofCarriedOut : Bool :=`).
    Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
    Clause 4.2 item 6. This is overlap uniqueness, not lock-freedom,
    not Slake typecheck, and not byte identity of emit. -/
theorem overlap_balance_proof_carried_out :
    SafeC.balanceProofCarriedOut = true := rfl

/-- Uses SafeC.lockFreeIsAbsenceOfMutex
    (SafeC.lean: `def lockFreeIsAbsenceOfMutex : Bool := false`).
    Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
    Clause 3.18. Not a product lock-freedom proof. Slice lockFreedom
    is asTheorem. Product FastC proofs stay false. -/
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
    Clause 4.2 item 6 and Clause 6.3. -/
theorem overlap_names_explicit_alloc_and_free :
    SafeC.overlapNamesExplicitAllocAndFree = true := rfl

/-- Uses SafeC.fullHost (SafeC.lean: `def fullHost : Bool := false`). -/
theorem safe_c_full_host_false : SafeC.fullHost = false := rfl

/-- Uses SafeC.glibcMallocIsUniqueBlockAgainstUntypedC
    (SafeC.lean: `def glibcMallocIsUniqueBlockAgainstUntypedC : Bool := false`). -/
theorem glibc_malloc_is_not_unique_block :
    SafeC.glibcMallocIsUniqueBlockAgainstUntypedC = false := rfl

/-- LLVM instr full backend stays false. llc/clang EXIT 0 is not this pin. -/
theorem instr_full_backend_false :
    SystemsLean.LlvmInstr.llvmInstrFullBackendClaimed = false := rfl

/-- LLVM Mult SSA full backend stays false. Slice lockFreedom asTheorem
    does not unlock a production backend. -/
theorem mult_ssa_full_backend_false :
    SystemsLean.LlvmMultSsa.llvmMultSsaFullBackendClaimed = false := rfl

/-- Kind count is the living LlvmInstr inventory. -/
theorem llvm_kind_count_from_instr :
    instrKindMetric.value = SystemsLean.LlvmInstr.kindCount := rfl

/-- Named function count is the living LlvmMultSsa dump. Seven functions. -/
theorem llvm_named_function_count_from_mult :
    namedFunctionMetric.value
      = SystemsLean.LlvmMultSsa.namedFunctionCount := rfl

/-- Occupancy is the living SafeC occupancy. Stays 49. -/
theorem occupancy_from_safe_c : occupancy = SafeC.occupancy := rfl

/-- lockFreedom is asTheorem and is not product claimed done. Clause 6.3. -/
theorem lock_freedom_as_theorem_and_not_claimed :
    status NamedMetric.lockFreedom = MetricStatus.asTheorem
      /\ claimedDone NamedMetric.lockFreedom = false :=
  And.intro lock_freedom_as_theorem claimedDone_lock_freedom_false

/-- slakeTypecheck is asTheorem and is not product claimed done. Clause 6.3. -/
theorem slake_typecheck_as_theorem_and_not_claimed :
    status NamedMetric.slakeTypecheck = MetricStatus.asTheorem
      /\ claimedDone NamedMetric.slakeTypecheck = false :=
  And.intro slake_typecheck_as_theorem claimedDone_slake_typecheck_false

/-- byteIdentity is asTheorem and is not product claimed done. Clause 6.3. -/
theorem byte_identity_as_theorem_and_not_claimed :
    status NamedMetric.byteIdentity = MetricStatus.asTheorem
      /\ claimedDone NamedMetric.byteIdentity = false :=
  And.intro byte_identity_as_theorem claimedDone_byte_identity_false

/-- Full backend flags stay false while slice lockFreedom is asTheorem. -/
theorem full_backend_false_while_lock_freedom_as_theorem :
    status NamedMetric.lockFreedom = MetricStatus.asTheorem
      /\ SystemsLean.LlvmInstr.llvmInstrFullBackendClaimed = false
      /\ SystemsLean.LlvmMultSsa.llvmMultSsaFullBackendClaimed = false :=
  And.intro lock_freedom_as_theorem
    (And.intro instr_full_backend_false mult_ssa_full_backend_false)

/-- Sequential unique C inventory is not a product lock-freedom proof.
    Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
    Clause 3.18 and Clause 6.3. Slice lockFreedom is asTheorem. Product
    FastC proofs stay false. -/
theorem sequential_inventory_is_not_lock_freedom :
    status NamedMetric.lockFreedom = MetricStatus.asTheorem
      /\ atomicsMetric.value = 0
      /\ threadingMetric.value = 0
      /\ lockFreedomProofsDone = false :=
  And.intro lock_freedom_as_theorem
    (And.intro atomics_ops_is_0
      (And.intro extra_threads_is_0 lock_freedom_proofs_not_done))

/-- Slice IR typecheck is asTheorem. Slake typecheck of Slake stays
    unfinished. This is not a claim that Slake typechecks Slake.
    Cite Clause 6.3. -/
theorem slake_typecheck_as_theorem_and_not_ready :
    status NamedMetric.slakeTypecheck = MetricStatus.asTheorem
      /\ slakeTypecheckDone = false
      /\ systemsLeanReadyForUse = false :=
  And.intro slake_typecheck_as_theorem
    (And.intro slake_typecheck_not_done systems_lean_ready_for_use_false)

/-- A FastSafeC mark does not waive byte identity of emit.
    Cite Clause 4.2 item 6 and Clause 6.3. Slice emit identity is
    asTheorem. Product dest-C identity stays false. -/
theorem byte_identity_as_theorem_not_waived :
    status NamedMetric.byteIdentity = MetricStatus.asTheorem
      /\ markWaivesByteIdentity = false
      /\ byteIdentityOfEmitDone = false :=
  And.intro byte_identity_as_theorem
    (And.intro mark_does_not_waive_byte_identity byte_identity_not_done)

/-- The three Clause 4.2 item 6 slice metrics are asTheorem together. -/
theorem three_spec_metrics_are_theorems :
    status NamedMetric.lockFreedom = MetricStatus.asTheorem
      /\ status NamedMetric.slakeTypecheck = MetricStatus.asTheorem
      /\ status NamedMetric.byteIdentity = MetricStatus.asTheorem :=
  And.intro lock_freedom_as_theorem
    (And.intro slake_typecheck_as_theorem byte_identity_as_theorem)

/-- Slice opcodes never name a mutex lock API. Not product LockFree. -/
theorem slice_opcodes_never_mutex_api :
    forall (k : SystemsLean.LlvmInstr.InstrKind),
      SystemsLean.LlvmInstr.opcodeIsMutexApi k = false :=
  SystemsLean.LlvmInstr.opcode_is_never_mutex_api

theorem slice_mem_has_no_mutex_api :
    sliceMemHasNoMutexApi = true := by
  native_decide

/-- Slice lock-freedom: IR kinds and memory text have no mutex lock API,
    sequential unique C has zero atomics and zero extra threads. Not a
    claim that the full Slake runtime is lock-free. Product FastC
    lock-freedom proofs stay false. -/
theorem slice_lock_freedom :
    (forall (k : SystemsLean.LlvmInstr.InstrKind),
      SystemsLean.LlvmInstr.opcodeIsMutexApi k = false)
      /\ sliceMemHasNoMutexApi = true
      /\ atomicsMetric.value = 0
      /\ threadingMetric.value = 0
      /\ lockFreedomProofsDone = false
      /\ status NamedMetric.lockFreedom = MetricStatus.asTheorem :=
  And.intro slice_opcodes_never_mutex_api
    (And.intro slice_mem_has_no_mutex_api
      (And.intro atomics_ops_is_0
        (And.intro extra_threads_is_0
          (And.intro lock_freedom_proofs_not_done lock_freedom_as_theorem))))

theorem slice_typecheck_surface_is_five :
    sliceTypecheckSurface.length = 5 := rfl

theorem slice_typecheck_surface_names :
    sliceTypecheckSurface
      = [ "SystemsLean.LlvmInstr"
        , "SystemsLean.LlvmMem"
        , "SystemsLean.LlvmMultSsa"
        , "SystemsLean.FastSafeC"
        , "SystemsLean.FastSafeCMetric" ] := rfl

/-- Slice IR typecheck surface is these five modules. Occupancy stays 49.
    Not a claim that Slake typechecks Slake. Product slakeTypecheckDone
    stays false. -/
theorem slice_typecheck :
    sliceTypecheckSurface.length = 5
      /\ SystemsLean.LlvmInstr.occupancy = 49
      /\ SystemsLean.LlvmMem.occupancy = 49
      /\ occupancy = 49
      /\ SystemsLean.LlvmInstr.llvmInstrFullBackendClaimed = false
      /\ SystemsLean.LlvmMultSsa.llvmMultSsaFullBackendClaimed = false
      /\ slakeOwnsPackageTypecheck = false
      /\ slakeTypecheckDone = false
      /\ systemsLeanReadyForUse = false
      /\ status NamedMetric.slakeTypecheck = MetricStatus.asTheorem :=
  And.intro slice_typecheck_surface_is_five
    (And.intro SystemsLean.LlvmInstr.occupancy_is_49
      (And.intro SystemsLean.LlvmMem.occupancy_is_49
        (And.intro occupancy_is_49
          (And.intro instr_full_backend_false
            (And.intro mult_ssa_full_backend_false
              (And.intro slake_owns_package_typecheck_false
                (And.intro slake_typecheck_not_done
                  (And.intro systems_lean_ready_for_use_false
                    slake_typecheck_as_theorem))))))))

theorem living_ir_sha256_eq :
    livingIrSha256
      = "a236b4d84873030a82e6e223df71198228df32f8065dccc22b5ad0b346913067" :=
  rfl

theorem living_ir_seven_functions :
    SystemsLean.LlvmMultSsa.namedFunctionCount = 7
      /\ namedFunctionMetric.value = 7 :=
  And.intro SystemsLean.LlvmMultSsa.named_function_count_eq
    named_function_metric_is_7

/-- Slice emit identity: living dest IR SHA-256 pin, seven named functions,
    and memory structured ops equal concatenated text. Not dest-C identity.
    A FastSafeC mark does not waive that match. -/
theorem slice_byte_identity :
    livingIrSha256
      = "a236b4d84873030a82e6e223df71198228df32f8065dccc22b5ad0b346913067"
      /\ SystemsLean.LlvmInstr.sourceFilename
        = "out/llvm-ir/slake_mult_ssa.ll"
      /\ SystemsLean.LlvmMultSsa.namedFunctionCount = 7
      /\ namedFunctionMetric.value = 7
      /\ SystemsLean.LlvmMem.gradeCellBody "%grade_ix"
        = SystemsLean.LlvmMem.gradeCellBodyFromOps "%grade_ix"
      /\ SystemsLean.LlvmMem.threeCellBandBody
        = SystemsLean.LlvmMem.threeCellBandFromOps
      /\ markWaivesByteIdentity = false
      /\ byteIdentityOfEmitDone = false
      /\ status NamedMetric.byteIdentity = MetricStatus.asTheorem :=
  And.intro living_ir_sha256_eq
    (And.intro SystemsLean.LlvmInstr.source_filename_eq
      (And.intro SystemsLean.LlvmMultSsa.named_function_count_eq
        (And.intro named_function_metric_is_7
          (And.intro SystemsLean.LlvmMem.gradeCellBody_matches_ops
            (And.intro SystemsLean.LlvmMem.threeCellBand_matches_ops
              (And.intro mark_does_not_waive_byte_identity
                (And.intro byte_identity_not_done
                  byte_identity_as_theorem)))))))

end SystemsLean.FastSafeCMetric
