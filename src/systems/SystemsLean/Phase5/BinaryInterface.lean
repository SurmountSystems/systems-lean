/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase5.BinaryInterface
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.13, 3.5, 3.57, 4.5, 6.4 items 22 and 26.
SKELETON honesty marker (unit walk; host elaborator package).
Binary interface face of the Phase 5 model. Not dest C. Not the LLVM cluster.
-/

namespace SystemsLean.Phase5.BinaryInterface

/-- AbiCompat: scalars and C representation structures, Linux x86_64 System V. -/
structure BinaryInterfaceFace where
  abiCompat : Bool
  scalarsAndCReprStructs : Bool
  linuxX86_64SystemV : Bool
  deriving DecidableEq, Repr

def binaryInterfaceFace : BinaryInterfaceFace where
  abiCompat := true
  scalarsAndCReprStructs := true
  linuxX86_64SystemV := true

def binaryInterfaceFaceNamed (f : BinaryInterfaceFace) : Bool :=
  f.abiCompat
    && f.scalarsAndCReprStructs
    && f.linuxX86_64SystemV

def binaryInterfaceModelExists : Bool :=
  binaryInterfaceFaceNamed binaryInterfaceFace

def binaryInterfaceEmitDone : Bool := false

#guard binaryInterfaceModelExists = true

#guard binaryInterfaceEmitDone = false

end SystemsLean.Phase5.BinaryInterface
