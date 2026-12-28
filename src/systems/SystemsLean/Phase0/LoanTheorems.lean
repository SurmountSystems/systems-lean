/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.LoanTheorems
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.28, 3.27, 3.57, 6.4.
SKELETON honesty marker (unit walk; host elaborator package).
-/

import SystemsLean.Phase0.Loan

namespace SystemsLean.Phase0.Loan

theorem passing_mode_count : passingModeCount = 5 := rfl

theorem passing_mode_roundtrip (m : PassingMode) :
    PassingMode.ofFin (PassingMode.toFin m) = m := by
  cases m <;> rfl

theorem copy_handle_none_reject :
    copyHandleOk AliasProtocol.none = false := rfl

theorem copy_handle_counted_ok :
    copyHandleOk AliasProtocol.counted = true := rfl

def sharedA : RangeLoan :=
  { mode := PassingMode.loanShared, start := 0, stop := 8 }

def sharedB : RangeLoan :=
  { mode := PassingMode.loanShared, start := 4, stop := 12 }

def mutWhole : RangeLoan :=
  { mode := PassingMode.loanMut, start := 0, stop := 16 }

def mutField : RangeLoan :=
  { mode := PassingMode.loanMut, start := 4, stop := 8 }

def disjointMut : RangeLoan :=
  { mode := PassingMode.loanMut, start := 16, stop := 24 }

theorem shared_overlap_allowed : exclusiveConflict sharedA sharedB = false := rfl

theorem loan_mut_conflicts_field : exclusiveConflict mutWhole mutField = true := rfl

theorem loan_mut_conflicts_shared : exclusiveConflict mutWhole sharedA = true := rfl

theorem disjoint_exclusive_ok : exclusiveConflict mutWhole disjointMut = false := rfl

theorem move_owner_source_does_not_remain :
    moveOwnerSourceRemainsOwner = false := rfl

theorem no_sixth_passing_mode : sixthPassingMode = false := rfl

theorem copy_handle_no_alias_false :
    copyHandleNoAliasAccepted = false := rfl

theorem free_while_interior_loan_false :
    freeWhileInteriorLoanLiveAccepted = false := rfl

theorem stash_loan_into_global_false :
    stashLoanIntoGlobalAccepted = false := rfl

def mashSixthPassingMode : Prop := sixthPassingMode = true

def mashSixthPassingModeIsFalse : Prop := mashSixthPassingMode -> False

theorem mash_sixth_passing_mode_is_false : mashSixthPassingModeIsFalse := by
  intro h
  exact Bool.noConfusion h

end SystemsLean.Phase0.Loan
