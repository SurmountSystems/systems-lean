/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase5.LlvmFragment
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.13, 3.5, 3.57, 4.5, 6.4 items 22 and 26.
SKELETON honesty marker (unit walk; host elaborator package).
LLVM fragment face of the Phase 5 model.
This module is not the LLVM cluster and not freestanding emit.
-/

namespace SystemsLean.Phase5.LlvmFragment

/-- IrFragCompat ops: alloca, load, store, getelementptr, call, ret. -/
inductive IrFragOp where
  | alloca
  | load
  | store
  | getelementptr
  | call
  | ret
  deriving DecidableEq, Repr

def irFragOps : List IrFragOp :=
  [ IrFragOp.alloca
  , IrFragOp.load
  , IrFragOp.store
  , IrFragOp.getelementptr
  , IrFragOp.call
  , IrFragOp.ret
  ]

structure LlvmFragmentFace where
  irFragNamed : Bool
  allocaLoadStoreGepCallRet : Bool
  undefInCompletion : Bool
  poisonInCompletion : Bool
  invokeInCompletion : Bool
  landingpadInCompletion : Bool
  fullVectorSetInCompletion : Bool
  addrspacecastInCompletion : Bool
  thisModuleIsLlvmCluster : Bool
  thisModuleIsFreestandingEmit : Bool
  irFragCompatClaimedProved : Bool
  deriving DecidableEq, Repr

def llvmFragmentFace : LlvmFragmentFace where
  irFragNamed := true
  allocaLoadStoreGepCallRet := true
  undefInCompletion := false
  poisonInCompletion := false
  invokeInCompletion := false
  landingpadInCompletion := false
  fullVectorSetInCompletion := false
  addrspacecastInCompletion := false
  thisModuleIsLlvmCluster := false
  thisModuleIsFreestandingEmit := false
  irFragCompatClaimedProved := false

def llvmFragmentFaceNamed (f : LlvmFragmentFace) : Bool :=
  f.irFragNamed
    && f.allocaLoadStoreGepCallRet
    && (f.undefInCompletion == false)
    && (f.poisonInCompletion == false)
    && (f.invokeInCompletion == false)
    && (f.landingpadInCompletion == false)
    && (f.fullVectorSetInCompletion == false)
    && (f.addrspacecastInCompletion == false)
    && (f.thisModuleIsLlvmCluster == false)
    && (f.thisModuleIsFreestandingEmit == false)
    && (f.irFragCompatClaimedProved == false)
    && (irFragOps.length == 6)

def llvmFragmentModelExists : Bool :=
  llvmFragmentFaceNamed llvmFragmentFace

def llvmFragmentEmitDone : Bool := false

#guard llvmFragmentModelExists = true

#guard llvmFragmentFace.thisModuleIsLlvmCluster = false

#guard llvmFragmentFace.thisModuleIsFreestandingEmit = false

#guard llvmFragmentFace.irFragCompatClaimedProved = false

#guard llvmFragmentEmitDone = false

end SystemsLean.Phase5.LlvmFragment
