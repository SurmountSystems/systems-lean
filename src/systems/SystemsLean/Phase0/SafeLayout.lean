/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.SafeLayout
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.13, 6.4.
SKELETON honesty marker (unit walk; host elaborator package).
-/

namespace SystemsLean.Phase0.SafeLayout

/-- LayoutCompat is required. VTableCompat and AbiCompat apply at a Fargo gate. -/
structure SafeLayoutFacts where
  layoutCompat : Bool
  fargoGate : Bool
  vtableCompat : Bool
  abiCompat : Bool
  irFragCompatClaimedProved : Bool
  deriving DecidableEq, Repr

def SafeLayout.holds (f : SafeLayoutFacts) : Bool :=
  f.layoutCompat
    && (if f.fargoGate then f.vtableCompat && f.abiCompat else true)
    && (f.irFragCompatClaimedProved == false)

/-- LayoutCompat holds. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.13. -/
inductive LayoutCompatHolds : Bool -> Prop where
  | yes : LayoutCompatHolds true

/-- IrFragCompat is not claimed proved. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.13. -/
inductive IrFragNotClaimed : Bool -> Prop where
  | yes : IrFragNotClaimed false

/-- Fargo gate off, or both VTableCompat and AbiCompat. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.13. -/
inductive FargoConjuncts : Bool -> Bool -> Bool -> Prop where
  | off (vtable abi : Bool) : FargoConjuncts false vtable abi
  | on : FargoConjuncts true true true

/-- SafeLayout judgment as proofs of Clause 3.13 conjuncts. Not
SafeLayout.holds = true. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.13. -/
structure SafeLayout.Ok (f : SafeLayoutFacts) : Prop where
  layout : LayoutCompatHolds f.layoutCompat
  irFrag : IrFragNotClaimed f.irFragCompatClaimedProved
  fargo : FargoConjuncts f.fargoGate f.vtableCompat f.abiCompat

def layoutOnly : SafeLayoutFacts where
  layoutCompat := true
  fargoGate := false
  vtableCompat := false
  abiCompat := false
  irFragCompatClaimedProved := false

def fargoOk : SafeLayoutFacts where
  layoutCompat := true
  fargoGate := true
  vtableCompat := true
  abiCompat := true
  irFragCompatClaimedProved := false

def fargoMissingVtable : SafeLayoutFacts :=
  { fargoOk with vtableCompat := false }

def fargoMissingAbi : SafeLayoutFacts :=
  { fargoOk with abiCompat := false }

def fargoMissingBoth : SafeLayoutFacts :=
  { fargoOk with vtableCompat := false, abiCompat := false }

def layoutIncompat : SafeLayoutFacts :=
  { layoutOnly with layoutCompat := false }

def irFragClaimed : SafeLayoutFacts :=
  { layoutOnly with irFragCompatClaimedProved := true }

def fargoOkIrFragClaimed : SafeLayoutFacts :=
  { fargoOk with irFragCompatClaimedProved := true }

def layoutIncompatFargo : SafeLayoutFacts :=
  { fargoOk with layoutCompat := false }

end SystemsLean.Phase0.SafeLayout
