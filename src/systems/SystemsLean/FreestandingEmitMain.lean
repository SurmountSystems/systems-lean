/-
  SYSTEMS_LEAN_HOST partial -- thin Lake exe main for freestanding emit (SKELETON).
  Root for lake exe slake-emit-freestanding-c. Body lives in
  SystemsLean.FreestandingEmit (emitAtRoot / emitFromLean). Thin main so other
  host modules may import FreestandingEmit without top-level main clash
  (e.g. ProductPathWriteHc). Dest paths live in emitFromLean: both
  src/systems/emit/slake_freestanding.{h,c} and
  out/freestanding-c/slake_freestanding.{h,c} (same bytes). emitFromLean
  lowers QuantElab 0/1/omega into dest C (allocate/free). This module does
  not write dests. Greppable: slake-emit-freestanding-c, FreestandingEmitMain,
  FreestandingEmit, emitAtRoot, emitFromLean, SLAKE_EMIT_FREESTANDING_C_V0,
  SYSTEMS_LEAN_HOST, SKELETON, out/freestanding-c, QuantElab,
  SLAKE_QTT_ELAB_EMIT_V1, slake_qtt_walk_heap_owner, slake_qtt_heap_leaf,
  slake_qtt_elab_alloc, hostElabAllocNotCellWrap, Not a CELL wrap,
  remaining fuel, slake_HostKernel_stepFn, slake_HostKernel_execGo,
  dest remaining, not kernelFuel() on every command.
  Module must stay ASCII. Not freestanding residual free. Not PROVABLY.
  Occupancy stays 49. Not mill 70. Spec 0002 Clause 3.4-3.6.
-/

import SystemsLean.FreestandingEmit
import SystemsLean.QuantElab

/-- QTT 0/1/omega stage the from-lean producer lowers. -/
def quantElabStageId : String := SystemsLean.QuantElab.stageId

/-- Lake / lean --run entry: host QTT judgment, then FreestandingEmit dest write. -/
def main (args : List String) : IO UInt32 := do
  if not SystemsLean.QuantElab.hostReady then
    IO.eprintln "QuantElab 0/1/omega host judgment failed"
    return 1
  if not SystemsLean.QuantElab.hostLeafNotFourCase then
    IO.eprintln "QuantElab heap leaf is still a four-case table"
    return 1
  if not SystemsLean.QuantElab.hostElabAllocNotCellWrap then
    IO.eprintln "QuantElab slake_qtt_elab_alloc still wraps a CELL"
    return 1
  if quantElabStageId != "SLAKE_QTT_ELAB_EMIT_V1" then
    IO.eprintln "QuantElab stageId mismatch"
    return 1
  SystemsLean.FreestandingEmit.main args
