/-
  SPDX: Unlicense
  UNIT_SURFACE host surface. Module: SystemsLean.LlvmMem
  SKELETON honesty marker (unit walk; host elaborator package).
  RUNTIME-FS. ASCII only. Not freestanding emit. not freestanding C.
  Not product self-host complete.
  SYSTEMS_LEAN_HOST partial -- LLVM memory instruction lowering.
  Named forms: alloca, load, store, getelementptr. Builds SSA-shaped IR
  text for a single i32 cell. Opaque ptr syntax for llc/clang smoke.
  Not a production LLVM backend.
  Not llvm-as success. Not Rust-native link. ASCII only. Zero sorry.
  Specification 0002 Clause 4.2 item 3. This file does not copy that
  specification.
  Module: SystemsLean.LlvmMem
-/

import SystemsLean.LlvmInstr

namespace SystemsLean.LlvmMem

open SystemsLean.LlvmInstr
  (InstrKind opcode LoweredOp emitOps isMemory)

/-- Occupancy stays 49 names. -/
def occupancy : Nat := 49

/-- Systems Lean remains not ready for use. -/
def systemsLeanReadyForUse : Bool := false

/-- Full production LLVM backend claim. MUST stay false. -/
def llvmMemFullBackendClaimed : Bool := false

/-- Opaque pointer token used by load/store/gep. LLVM 15+ default. -/
def ptrTy : String := "ptr"

/-- Alignment used by i32 cell and [3 x i32] band. -/
def alignBytes : Nat := 4

/-- Alloca i32 cell. -/
def allocaI32 (dest : String) : String :=
  "  " ++ dest ++ " = alloca i32, align 4\n"

/-- Store i32 into a cell pointer. Opaque ptr. -/
def storeI32 (val ptr : String) : String :=
  "  store i32 " ++ val ++ ", ptr " ++ ptr ++ ", align 4\n"

/-- Load i32 from a cell pointer. Opaque ptr. -/
def loadI32 (dest ptr : String) : String :=
  "  " ++ dest ++ " = load i32, ptr " ++ ptr ++ ", align 4\n"

/-- getelementptr i32, one index. Opaque ptr. -/
def gepI32 (dest ptr idx : String) : String :=
  "  " ++ dest ++ " = getelementptr i32, ptr " ++ ptr ++ ", i32 " ++ idx
    ++ "\n"

/-- True if hay contains needle (ASCII scan). -/
def containsSub (hay needle : String) : Bool :=
  (hay.splitOn needle).length > 1

/-- Lower alloca as a named op. -/
def lowerAllocaI32 (dest : String) : LoweredOp :=
  { kind := InstrKind.alloca, text := allocaI32 dest }

/-- Lower store as a named op. -/
def lowerStoreI32 (val ptr : String) : LoweredOp :=
  { kind := InstrKind.store, text := storeI32 val ptr }

/-- Lower load as a named op. -/
def lowerLoadI32 (dest ptr : String) : LoweredOp :=
  { kind := InstrKind.load, text := loadI32 dest ptr }

/-- Lower gep as a named op. -/
def lowerGepI32 (dest ptr idx : String) : LoweredOp :=
  { kind := InstrKind.getelementptr, text := gepI32 dest ptr idx }

/-- Mult-band grade cell: alloca, store, gep, load. Call and ret stay
    in the Mult SSA package that composes this fragment. -/
def gradeCellBody (ix : String) : String :=
  allocaI32 "%cell"
    ++ storeI32 ix "%cell"
    ++ gepI32 "%p" "%cell" "0"
    ++ loadI32 "%v" "%p"

/-- Same cell via the structured lower path. -/
def gradeCellOps (ix : String) : List LoweredOp :=
  [ lowerAllocaI32 "%cell"
  , lowerStoreI32 ix "%cell"
  , lowerGepI32 "%p" "%cell" "0"
  , lowerLoadI32 "%v" "%p"
  ]

/-- Same cell via emitOps on the structured lower path. -/
def gradeCellBodyFromOps (ix : String) : String :=
  emitOps (gradeCellOps ix)

/-- Body honesty: four named memory opcodes are present. -/
def gradeCellBodyOk : Bool :=
  containsSub (gradeCellBody "%grade_ix") (opcode InstrKind.alloca)
    && containsSub (gradeCellBody "%grade_ix") (opcode InstrKind.store)
    && containsSub (gradeCellBody "%grade_ix") (opcode InstrKind.load)
    && containsSub (gradeCellBody "%grade_ix") (opcode InstrKind.getelementptr)
    && containsSub (gradeCellBody "%grade_ix") ptrTy
    && (gradeCellBody "%grade_ix" == gradeCellBodyFromOps "%grade_ix")

/-- Alloca a three-cell i32 band for the Mult kernel end-to-end lower. -/
def allocaI32x3 (dest : String) : String :=
  "  " ++ dest ++ " = alloca [3 x i32], align 4\n"

/-- getelementptr into a [3 x i32] band. Opaque ptr. -/
def gepI32x3 (dest base idx : String) : String :=
  "  " ++ dest ++ " = getelementptr [3 x i32], ptr " ++ base
    ++ ", i32 0, i32 " ++ idx ++ "\n"

/-- Lower [3 x i32] alloca as a named op. -/
def lowerAllocaI32x3 (dest : String) : LoweredOp :=
  { kind := InstrKind.alloca, text := allocaI32x3 dest }

/-- Lower [3 x i32] gep as a named op. -/
def lowerGepI32x3 (dest base idx : String) : LoweredOp :=
  { kind := InstrKind.getelementptr, text := gepI32x3 dest base idx }

/-- Three-cell Mult band: store tags 0/1/2 then load them back. -/
def threeCellBandBody : String :=
  allocaI32x3 "%band"
    ++ gepI32x3 "%p0" "%band" "0"
    ++ storeI32 "0" "%p0"
    ++ gepI32x3 "%p1" "%band" "1"
    ++ storeI32 "1" "%p1"
    ++ gepI32x3 "%p2" "%band" "2"
    ++ storeI32 "2" "%p2"
    ++ loadI32 "%v0" "%p0"
    ++ loadI32 "%v1" "%p1"
    ++ loadI32 "%v2" "%p2"

/-- Same three-cell band as named ops. GEP text is the [3 x i32] form. -/
def threeCellBandOps : List LoweredOp :=
  [ lowerAllocaI32x3 "%band"
  , lowerGepI32x3 "%p0" "%band" "0"
  , lowerStoreI32 "0" "%p0"
  , lowerGepI32x3 "%p1" "%band" "1"
  , lowerStoreI32 "1" "%p1"
  , lowerGepI32x3 "%p2" "%band" "2"
  , lowerStoreI32 "2" "%p2"
  , lowerLoadI32 "%v0" "%p0"
  , lowerLoadI32 "%v1" "%p1"
  , lowerLoadI32 "%v2" "%p2"
  ]

/-- Honesty: structured ops emit the same three-cell body. -/
def threeCellBandFromOps : String :=
  emitOps threeCellBandOps

theorem occupancy_is_49 : occupancy = 49 := rfl

theorem systems_lean_ready_for_use_false :
    systemsLeanReadyForUse = false := rfl

theorem full_backend_false :
    llvmMemFullBackendClaimed = false := rfl

theorem ptrTy_eq : ptrTy = "ptr" := rfl

theorem allocaI32_eq (d : String) :
    allocaI32 d = "  " ++ d ++ " = alloca i32, align 4\n" := rfl

theorem storeI32_eq (v p : String) :
    storeI32 v p
      = "  store i32 " ++ v ++ ", ptr " ++ p ++ ", align 4\n" := rfl

theorem loadI32_eq (d p : String) :
    loadI32 d p
      = "  " ++ d ++ " = load i32, ptr " ++ p ++ ", align 4\n" := rfl

theorem gepI32_eq (d p i : String) :
    gepI32 d p i
      = "  " ++ d ++ " = getelementptr i32, ptr " ++ p ++ ", i32 " ++ i
        ++ "\n" := rfl

theorem gradeCellBody_eq :
    gradeCellBody "%grade_ix"
      = allocaI32 "%cell"
        ++ storeI32 "%grade_ix" "%cell"
        ++ gepI32 "%p" "%cell" "0"
        ++ loadI32 "%v" "%p" := rfl

theorem lowerAlloca_kind (d : String) :
    (lowerAllocaI32 d).kind = InstrKind.alloca := rfl

theorem lowerStore_kind (v p : String) :
    (lowerStoreI32 v p).kind = InstrKind.store := rfl

theorem lowerLoad_kind (d p : String) :
    (lowerLoadI32 d p).kind = InstrKind.load := rfl

theorem lowerGep_kind (d p i : String) :
    (lowerGepI32 d p i).kind = InstrKind.getelementptr := rfl

theorem gradeCellBodyOk_true : gradeCellBodyOk = true := by
  native_decide

theorem gradeCellBody_matches_ops :
    gradeCellBody "%grade_ix" = gradeCellBodyFromOps "%grade_ix" :=
  rfl

theorem allocaI32x3_eq (d : String) :
    allocaI32x3 d = "  " ++ d ++ " = alloca [3 x i32], align 4\n" := rfl

theorem threeCellBandBody_has_alloca :
    containsSub threeCellBandBody "alloca [3 x i32]" = true := by
  native_decide

theorem threeCellBandBody_has_store :
    containsSub threeCellBandBody (opcode InstrKind.store) = true := by
  native_decide

theorem threeCellBand_matches_ops :
    threeCellBandBody = threeCellBandFromOps :=
  rfl

theorem alignBytes_eq : alignBytes = 4 := rfl

theorem gepI32x3_eq (d b i : String) :
    gepI32x3 d b i
      = "  " ++ d ++ " = getelementptr [3 x i32], ptr " ++ b
        ++ ", i32 0, i32 " ++ i ++ "\n" := rfl

theorem lowerAllocaI32x3_kind (d : String) :
    (lowerAllocaI32x3 d).kind = InstrKind.alloca := rfl

theorem lowerGepI32x3_kind (d b i : String) :
    (lowerGepI32x3 d b i).kind = InstrKind.getelementptr := rfl

theorem gradeCellOps_length :
    (gradeCellOps "%grade_ix").length = 4 := rfl

theorem threeCellBandOps_length : threeCellBandOps.length = 10 := rfl

theorem gradeCellOps_all_memory :
    ((gradeCellOps "%ix").all
      (fun o => isMemory o.kind)) = true := by
  native_decide

theorem threeCellBandBody_has_load :
    containsSub threeCellBandBody "load i32" = true := by
  native_decide

theorem threeCellBandBody_has_gep :
    containsSub threeCellBandBody "getelementptr [3 x i32]" = true := by
  native_decide

theorem threeCellBandBody_has_ptr :
    containsSub threeCellBandBody ptrTy = true := by
  native_decide

theorem threeCellBandOps_all_memory :
    (threeCellBandOps.all (fun o => isMemory o.kind)) = true := by
  native_decide

/-- Slice emit identity: structured ops equal concatenated memory text. -/
theorem slice_mem_emit_identity :
    gradeCellBody "%grade_ix" = gradeCellBodyFromOps "%grade_ix"
      /\ threeCellBandBody = threeCellBandFromOps :=
  And.intro gradeCellBody_matches_ops threeCellBand_matches_ops

/-- Mutex lock API names in IR text. Slice scan, not product LockFree. -/
def textHasMutexApi (s : String) : Bool :=
  containsSub s "mutex"
    || containsSub s "pthread_mutex"
    || containsSub s "pthread_rwlock"

theorem grade_cell_has_no_mutex_api :
    textHasMutexApi (gradeCellBody "%grade_ix") = false := by
  native_decide

theorem three_cell_has_no_mutex_api :
    textHasMutexApi threeCellBandBody = false := by
  native_decide

/-- Slice memory text has no mutex lock API. Not product LockFree. -/
theorem slice_mem_has_no_mutex_api :
    textHasMutexApi (gradeCellBody "%grade_ix") = false
      /\ textHasMutexApi threeCellBandBody = false :=
  And.intro grade_cell_has_no_mutex_api three_cell_has_no_mutex_api

end SystemsLean.LlvmMem
