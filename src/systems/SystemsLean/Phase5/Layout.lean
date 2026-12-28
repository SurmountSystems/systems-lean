/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase5.Layout
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.13, 3.5, 3.57, 4.5, 6.4 items 22 and 26.
SKELETON honesty marker (unit walk; host elaborator package).
Layout face of the Phase 5 model. Not dest C. Not the LLVM cluster.
-/

namespace SystemsLean.Phase5.Layout

/-- LayoutCompat on the Linux x86_64 fragment. C representation first. -/
structure LayoutFace where
  layoutCompat : Bool
  linuxX86_64 : Bool
  cRepresentationFirst : Bool
  rustRepresentationSecondFragment : Bool
  deriving DecidableEq, Repr

def layoutFace : LayoutFace where
  layoutCompat := true
  linuxX86_64 := true
  cRepresentationFirst := true
  rustRepresentationSecondFragment := true

def layoutFaceNamed (f : LayoutFace) : Bool :=
  f.layoutCompat
    && f.linuxX86_64
    && f.cRepresentationFirst
    && f.rustRepresentationSecondFragment

def layoutModelExists : Bool :=
  layoutFaceNamed layoutFace

def layoutEmitDone : Bool := false

#guard layoutModelExists = true

#guard layoutEmitDone = false

end SystemsLean.Phase5.Layout
