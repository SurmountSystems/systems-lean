/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase5.VirtualTable
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.13, 3.5, 3.57, 4.5, 6.4 items 22 and 26.
SKELETON honesty marker (unit walk; host elaborator package).
Virtual table face of the Phase 5 model. Not dest C. Not the LLVM cluster.
-/

namespace SystemsLean.Phase5.VirtualTable

/-- VTableCompat names fat pointer and virtual pointer at offset zero. -/
structure VirtualTableFace where
  vtableCompat : Bool
  fatPointerNamed : Bool
  virtualPointerAtOffsetZeroNamed : Bool
  deriving DecidableEq, Repr

def virtualTableFace : VirtualTableFace where
  vtableCompat := true
  fatPointerNamed := true
  virtualPointerAtOffsetZeroNamed := true

def virtualTableFaceNamed (f : VirtualTableFace) : Bool :=
  f.vtableCompat
    && f.fatPointerNamed
    && f.virtualPointerAtOffsetZeroNamed

def virtualTableModelExists : Bool :=
  virtualTableFaceNamed virtualTableFace

def virtualTableEmitDone : Bool := false

#guard virtualTableModelExists = true

#guard virtualTableEmitDone = false

end SystemsLean.Phase5.VirtualTable
