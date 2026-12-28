/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.LinkFaceTheorems
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.49, 3.28, 3.57, 4.5.
SKELETON honesty marker (unit walk; host elaborator package).
-/

import SystemsLean.Phase0.LinkFace

namespace SystemsLean.Phase0.LinkFace

theorem move_owner_unique_not_bits :
    uniqueBlockAsBits sampleMoveOwner = false := rfl

theorem unique_as_bits_clash : uniqueBlockAsBits sampleBitsUnique = true := rfl

theorem unique_block_as_bits_accepted_false :
    uniqueBlockAsBitsAccepted = false := rfl

theorem unique_block_as_bits_implies_bits_passing (f : LinkFace)
    (h : uniqueBlockAsBits f = true) : f.passing = LinkPassingMode.bits := by
  simp [uniqueBlockAsBits, Bool.and_eq_true, beq_iff_eq] at h
  exact h.right

/-- UniqueBlock exported as Bits is Reject. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.49. -/
theorem unique_block_as_bits_implies_exports (f : LinkFace)
    (h : uniqueBlockAsBits f = true) : f.exportsUniqueBlock = true := by
  simp [uniqueBlockAsBits, Bool.and_eq_true] at h
  exact h.left

theorem unique_block_as_bits_true_of_exports_bits (f : LinkFace)
    (he : f.exportsUniqueBlock = true)
    (hp : f.passing = LinkPassingMode.bits) :
    uniqueBlockAsBits f = true := by
  simp [uniqueBlockAsBits, he, hp]

theorem unique_block_as_bits_false_of_not_exports (f : LinkFace)
    (h : f.exportsUniqueBlock = false) :
    uniqueBlockAsBits f = false := by
  simp [uniqueBlockAsBits, h]

theorem unique_block_as_bits_false_of_not_bits (f : LinkFace)
    (h : (f.passing == LinkPassingMode.bits) = false) :
    uniqueBlockAsBits f = false := by
  simp [uniqueBlockAsBits, h]

theorem wild_child_does_not_exist : wildChildExists = false := rfl

theorem classic_linker_does_not_preserve_unique :
    classicLinkerPreservesUniqueBlock = false := rfl

def mashUniqueBlockAsBitsAccepted : Prop :=
  uniqueBlockAsBitsAccepted = true

def mashUniqueBlockAsBitsAcceptedIsFalse : Prop :=
  mashUniqueBlockAsBitsAccepted -> False

theorem mash_unique_block_as_bits_accepted_is_false :
    mashUniqueBlockAsBitsAcceptedIsFalse := by
  intro h
  exact Bool.noConfusion h

end SystemsLean.Phase0.LinkFace
