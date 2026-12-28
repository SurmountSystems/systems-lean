/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.UniqueBlockTheorems
UNIT_SURFACE host surface. Not freestanding emit. linear resource.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.26, 3.27, 4.5, 3.57.
SKELETON honesty marker (unit walk; host elaborator package).
-/

import SystemsLean.Phase0.UniqueBlock

namespace SystemsLean.Phase0.UniqueBlock

theorem unique_sample_holds : UniqueBlock.holds uniqueSample = true := rfl

theorem unique_holds_implies_owner_set_one (u : UniqueBlock)
    (h : UniqueBlock.holds u = true) : u.ownerSetSize = 1 := by
  simp [UniqueBlock.holds, Bool.and_eq_true, beq_iff_eq] at h
  exact h.left

theorem unique_holds_implies_no_default_header (u : UniqueBlock)
    (h : UniqueBlock.holds u = true) : u.defaultRefCountHeader = false := by
  simp [UniqueBlock.holds, Bool.and_eq_true, beq_iff_eq] at h
  exact h.right

theorem unique_with_header_rejects :
    UniqueBlock.holds uniqueWithHeader = false := rfl

theorem unique_two_owners_rejects :
    UniqueBlock.holds uniqueTwoOwners = false := rfl

theorem unique_zero_owners_rejects :
    UniqueBlock.holds uniqueZeroOwners = false := rfl

theorem unique_three_owners_rejects :
    UniqueBlock.holds uniqueThreeOwners = false := rfl

theorem unique_four_owners_rejects :
    UniqueBlock.holds uniqueFourOwners = false := rfl

theorem unique_with_header_and_two_owners_rejects :
    UniqueBlock.holds uniqueWithHeaderAndTwoOwners = false := rfl

theorem unique_holds_of (u : UniqueBlock)
    (h1 : u.ownerSetSize = 1) (h2 : u.defaultRefCountHeader = false) :
    UniqueBlock.holds u = true := by
  simp [UniqueBlock.holds, Bool.and_eq_true, beq_iff_eq]
  exact And.intro h1 h2

/-- unique_holds_of is above this theorem so UniqueBlockTheorems order compiles. -/
theorem unique_holds_iff (u : UniqueBlock) :
    UniqueBlock.holds u = true <->
      (u.ownerSetSize = 1 /\ u.defaultRefCountHeader = false) :=
  Iff.intro
    (fun h => And.intro (unique_holds_implies_owner_set_one u h)
      (unique_holds_implies_no_default_header u h))
    (fun h => unique_holds_of u h.left h.right)

theorem unique_holds_false_of_header (u : UniqueBlock)
    (h : u.defaultRefCountHeader = true) :
    UniqueBlock.holds u = false := by
  simp [UniqueBlock.holds, h]

/-- UniqueBlock.holds is a Bool conjunct. Lean 4.37.1 kernel has no linear types.
Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.26.
This theorem is above unique_holds_false_of_owner_set_zero so order compiles. -/
theorem unique_holds_false_of_owner_set_ne_one (u : UniqueBlock)
    (h : (u.ownerSetSize == 1) = false) :
    UniqueBlock.holds u = false := by
  simp [UniqueBlock.holds, h]

theorem unique_holds_false_of_owner_set_zero (u : UniqueBlock)
    (h : u.ownerSetSize = 0) :
    UniqueBlock.holds u = false := by
  have hne : (u.ownerSetSize == 1) = false := by
    simp [h]
  exact unique_holds_false_of_owner_set_ne_one u hne

theorem unique_holds_false_of_owner_set_two (u : UniqueBlock)
    (h : u.ownerSetSize = 2) :
    UniqueBlock.holds u = false := by
  have hne : (u.ownerSetSize == 1) = false := by
    simp [h]
  exact unique_holds_false_of_owner_set_ne_one u hne

theorem unique_holds_false_of_owner_set_three (u : UniqueBlock)
    (h : u.ownerSetSize = 3) :
    UniqueBlock.holds u = false := by
  have hne : (u.ownerSetSize == 1) = false := by
    simp [h]
  exact unique_holds_false_of_owner_set_ne_one u hne

theorem unique_holds_false_of_owner_set_four (u : UniqueBlock)
    (h : u.ownerSetSize = 4) :
    UniqueBlock.holds u = false := by
  have hne : (u.ownerSetSize == 1) = false := by
    simp [h]
  exact unique_holds_false_of_owner_set_ne_one u hne

/-- UniqueBlock.holds stays a Bool conjunct. Prop companion is not a kernel
linear type. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.26,
Clause 3.27. -/
theorem unique_holds_false_of_owner_set_ne (u : UniqueBlock)
    (h : Not (u.ownerSetSize = 1)) :
    UniqueBlock.holds u = false := by
  have hne : (u.ownerSetSize == 1) = false := by
    cases hbeq : (u.ownerSetSize == 1) with
    | true =>
      have heq : u.ownerSetSize = 1 := by
        simp [beq_iff_eq] at hbeq
        exact hbeq
      exact absurd heq h
    | false => rfl
  exact unique_holds_false_of_owner_set_ne_one u hne

theorem unique_ok_sample : UniqueBlock.Ok uniqueSample :=
  UniqueBlock.Ok.intro uniqueSample.process uniqueSample.block

theorem unique_ok_implies_owner_one (u : UniqueBlock)
    (h : UniqueBlock.Ok u) : u.ownerSetSize = 1 := by
  cases h
  rfl

theorem unique_ok_implies_no_header (u : UniqueBlock)
    (h : UniqueBlock.Ok u) : u.defaultRefCountHeader = false := by
  cases h
  rfl

theorem unique_holds_of_proof (u : UniqueBlock)
    (p : UniqueBlock.Ok u) : UniqueBlock.holds u = true := by
  cases p
  rfl

theorem unique_proof_of_holds (u : UniqueBlock)
    (h : UniqueBlock.holds u = true) : UniqueBlock.Ok u :=
  match u, unique_holds_implies_owner_set_one u h,
      unique_holds_implies_no_default_header u h with
  | { process := p, block := b, ownerSetSize := 1,
      defaultRefCountHeader := false }, rfl, rfl =>
    UniqueBlock.Ok.intro p b

theorem unique_two_owners_not_ok (h : UniqueBlock.Ok uniqueTwoOwners) :
    False := by
  have hone : uniqueTwoOwners.ownerSetSize = 1 :=
    unique_ok_implies_owner_one uniqueTwoOwners h
  simp [uniqueTwoOwners] at hone

theorem unique_with_header_not_ok (h : UniqueBlock.Ok uniqueWithHeader) :
    False := by
  have hhdr : uniqueWithHeader.defaultRefCountHeader = false :=
    unique_ok_implies_no_header uniqueWithHeader h
  simp [uniqueWithHeader] at hhdr

theorem unique_zero_owners_not_ok (h : UniqueBlock.Ok uniqueZeroOwners) :
    False := by
  have hone : uniqueZeroOwners.ownerSetSize = 1 :=
    unique_ok_implies_owner_one uniqueZeroOwners h
  simp [uniqueZeroOwners] at hone

theorem unique_with_live_loan_ok :
    UniqueBlock.Ok uniqueWithLiveLoan.unique :=
  UniqueBlock.Ok.intro uniqueWithLiveLoan.unique.process
    uniqueWithLiveLoan.unique.block

def uniqueBlockHoldsIsKernelLinearType : Bool := false

theorem unique_block_holds_is_not_kernel_linear_type :
    uniqueBlockHoldsIsKernelLinearType = false := rfl

theorem unique_with_live_loan_still_holds :
    BlockState.uniqueHolds uniqueWithLiveLoan = true := rfl

theorem unique_with_live_loan_owner_set_one :
    uniqueWithLiveLoan.unique.ownerSetSize = 1 := rfl

theorem unique_with_live_loan_no_header :
    uniqueWithLiveLoan.unique.defaultRefCountHeader = false := rfl

theorem unique_block_no_default_ref_count_header :
    uniqueBlockDefaultRefCountHeader = false := rfl

theorem process_id_is_not_ref_count : processIdIsRefCount = false := rfl

theorem process_id_is_not_header_field : processIdIsHeaderField = false := rfl

theorem unique_block_not_about_other_process :
    uniqueBlockAboutOtherProcess = false := rfl

theorem unique_sample_process_eq : uniqueSample.process.val = 1 := rfl

theorem unique_sample_block_eq : uniqueSample.block.val = 7 := rfl

def mashDefaultRefCountHeader : Prop :=
  uniqueBlockDefaultRefCountHeader = true

def mashDefaultRefCountHeaderIsFalse : Prop :=
  mashDefaultRefCountHeader -> False

theorem mash_default_ref_count_header_is_false :
    mashDefaultRefCountHeaderIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashUniqueTwoOwnersHolds : Prop :=
  UniqueBlock.holds uniqueTwoOwners = true

def mashUniqueTwoOwnersHoldsIsFalse : Prop :=
  mashUniqueTwoOwnersHolds -> False

theorem mash_unique_two_owners_holds_is_false :
    mashUniqueTwoOwnersHoldsIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashUniqueFourOwnersHolds : Prop :=
  UniqueBlock.holds uniqueFourOwners = true

def mashUniqueFourOwnersHoldsIsFalse : Prop :=
  mashUniqueFourOwnersHolds -> False

theorem mash_unique_four_owners_holds_is_false :
    mashUniqueFourOwnersHoldsIsFalse := by
  intro h
  exact Bool.noConfusion h

end SystemsLean.Phase0.UniqueBlock
