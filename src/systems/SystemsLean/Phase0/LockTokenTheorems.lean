/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.LockTokenTheorems
UNIT_SURFACE host surface. Not freestanding emit. ConsumeToken.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.5, 3.29, 3.35, 3.36, 3.57, 4.5, 6.4 items 5-6 and 9.
SKELETON honesty marker (unit walk; host elaborator package).
-/

import SystemsLean.Phase0.LockToken

namespace SystemsLean.Phase0.LockToken

theorem lock_token_grade_once : lockTokenGrade = Grade.once := rfl

theorem lock_token_held_once_ok : lockTokenOk lockHeldOnce = true := rfl

theorem lock_token_copy_reject : lockTokenOk lockCopied = false := rfl

theorem lock_token_forget_reject : lockTokenOk lockForgotten = false := rfl

theorem lock_token_second_unlock_reject :
    lockTokenOk lockUnlockedTwice = false := rfl

theorem affine_unlock_drop_ok : affineUnlockOk lockForgotten = true := rfl

theorem affine_unlock_consume_ok : affineUnlockOk lockHeldOnce = true := rfl

theorem affine_unlock_twice_reject :
    affineUnlockOk lockUnlockedTwice = false := rfl

theorem affine_unlock_copy_reject : affineUnlockOk lockCopied = false := rfl

theorem copy_handle_of_lock_token_false :
    copyHandleOfLockTokenAccepted = false := rfl

theorem second_unlock_false : secondUnlockAccepted = false := rfl

theorem missing_unlock_false : missingUnlockAccepted = false := rfl

theorem forget_live_lock_token_false :
    forgetLiveLockTokenAccepted = false := rfl

theorem unlock_mutex_without_token_false :
    unlockMutexWithoutTokenAccepted = false := rfl

def mashCopyHandleOfLockToken : Prop :=
  copyHandleOfLockTokenAccepted = true

def mashCopyHandleOfLockTokenIsFalse : Prop :=
  mashCopyHandleOfLockToken -> False

theorem mash_copy_handle_of_lock_token_is_false :
    mashCopyHandleOfLockTokenIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashSecondUnlock : Prop := secondUnlockAccepted = true

def mashSecondUnlockIsFalse : Prop := mashSecondUnlock -> False

theorem mash_second_unlock_is_false : mashSecondUnlockIsFalse := by
  intro h
  exact Bool.noConfusion h

theorem mint_empty_ok :
    mint emptyStore lock1 = some sampleMinted := rfl

theorem mint_twice_rejects :
    mint sampleMinted lock1 = none := rfl

theorem unlock_empty_rejects :
    unlock emptyStore lock1 = none := rfl

theorem drop_unlock_empty_rejects :
    dropUnlock emptyStore lock1 = none := rfl

theorem copy_token_always_rejects :
    copyToken sampleMinted lock1 = none := rfl

theorem mint_unlock_body_ok :
    bodyOk [LockOp.mint lock1, LockOp.unlock lock1] = true := rfl

theorem mint_unlock_unlock_body_rejects :
    bodyOk [LockOp.mint lock1, LockOp.unlock lock1, LockOp.unlock lock1] = false :=
  rfl

theorem mint_forget_body_rejects :
    bodyOk [LockOp.mint lock1] = false := rfl

theorem mint_copy_body_rejects :
    bodyOk [LockOp.mint lock1, LockOp.copyHandle lock1] = false := rfl

theorem mint_drop_forget_body_rejects :
    bodyOk [LockOp.mint lock1, LockOp.dropUnlock lock1] = false := rfl

theorem mint_drop_then_unlock_body_ok :
    bodyOk [LockOp.mint lock1, LockOp.dropUnlock lock1, LockOp.unlock lock1] =
      true := rfl

theorem empty_body_closed : bodyOk [] = true := rfl

theorem linear_closed_empty : linearClosed emptyStore = true := rfl

theorem linear_closed_minted : linearClosed sampleMinted = false := rfl

theorem has_token_minted : hasToken sampleMinted lock1 = true := rfl

theorem has_unlock_minted : hasUnlock sampleMinted lock1 = true := rfl

theorem has_token_empty : hasToken emptyStore lock1 = false := rfl

theorem unlock_after_mint :
    unlock sampleMinted lock1 = some emptyStore := rfl

theorem drop_unlock_keeps_token :
    dropUnlock sampleMinted lock1 =
      some { tokens := [{ lock := lock1 }], unlocks := [] } := rfl

theorem affine_drop_then_unlock :
    unlock { tokens := [{ lock := lock1 }], unlocks := [] } lock1 =
      some emptyStore := rfl

/-- Quote: SystemsLean.Phase0.LockToken.LinearTokenUse at
LockToken.lean:91. Elaborator linearUse enforces one use. -/
theorem token_use_is_linear_type : tokenUseIsLinearType = true := rfl

theorem lock_token_ok_implies_zero_copies (u : TokenUse)
    (h : lockTokenOk u = true) : u.copies = 0 := by
  simp [lockTokenOk, Bool.and_eq_true, beq_iff_eq] at h
  exact h.left

theorem lock_token_ok_implies_one_consume (u : TokenUse)
    (h : lockTokenOk u = true) : u.consumes = 1 := by
  simp [lockTokenOk, Bool.and_eq_true, beq_iff_eq] at h
  exact h.right

theorem affine_unlock_ok_implies_zero_copies (u : TokenUse)
    (h : affineUnlockOk u = true) : u.copies = 0 := by
  simp [affineUnlockOk, Bool.and_eq_true, beq_iff_eq] at h
  exact h.left

theorem affine_unlock_ok_implies_at_most_one (u : TokenUse)
    (h : affineUnlockOk u = true) : Or (u.consumes = 0) (u.consumes = 1) := by
  simp [affineUnlockOk, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at h
  exact h.right

theorem copy_token_none (s : LinearStore) (id : LockId) :
    copyToken s id = none := rfl

theorem step_copy_handle_rejects (s : LinearStore) (id : LockId) :
    step s (LockOp.copyHandle id) = StepResult.reject := rfl

/-- Store-model consume: dropToken leaves no matching LockToken. Not a kernel linear type. -/
theorem drop_token_gone (ts : List LockToken) (id : LockId) :
    tokenIn (dropToken ts id) id = false := by
  induction ts with
  | nil => rfl
  | cons t rest ih =>
    unfold dropToken
    cases h : (t.lock == id) with
    | false =>
      simp [tokenIn, h]
      exact ih
    | true =>
      exact ih

theorem unlock_none_if_no_token (s : LinearStore) (id : LockId)
    (h : hasToken s id = false) : unlock s id = none := by
  simp [unlock, h]

theorem unlock_some_token_gone (s s' : LinearStore) (id : LockId)
    (h : unlock s id = some s') : hasToken s' id = false := by
  unfold unlock at h
  cases hTok : hasToken s id with
  | false =>
    rw [hTok] at h
    simp at h
  | true =>
    rw [hTok] at h
    simp at h
    cases h
    simp [hasToken]
    exact drop_token_gone s.tokens id

/-- Unlock none maps to StepResult.reject at LockToken.step. Store-model.
Not a kernel linear type. -/
theorem step_unlock_none_is_reject (s : LinearStore) (id : LockId)
    (h : unlock s id = none) :
    step s (LockOp.unlock id) = StepResult.reject := by
  simp [step, h]

/-- Second unlock of the same id is StepResult.reject. Store-model linearity.
TokenUse stays not a linear type. Classic Lean does not reject double use. -/
theorem second_unlock_rejects (s s' : LinearStore) (id : LockId)
    (h : unlock s id = some s') :
    step s' (LockOp.unlock id) = StepResult.reject := by
  have hnone : unlock s' id = none :=
    unlock_none_if_no_token s' id (unlock_some_token_gone s s' id h)
  exact step_unlock_none_is_reject s' id hnone

theorem mint_unlock_unlock_rejects_any (id : LockId) :
    run emptyStore [LockOp.mint id, LockOp.unlock id, LockOp.unlock id] =
      StepResult.reject := by
  simp [run, step, mint, hasToken, hasUnlock, tokenIn, unlockIn,
    emptyStore, unlock, dropToken, dropUnlockList]

theorem mint_empty_ok_any (id : LockId) :
    mint emptyStore id =
      some { tokens := [{ lock := id }], unlocks := [{ lock := id }] } := by
  simp [mint, hasToken, hasUnlock, tokenIn, unlockIn, emptyStore]

theorem mint_then_unlock_closes_any (id : LockId) :
    bodyOk [LockOp.mint id, LockOp.unlock id] = true := by
  simp [bodyOk, run, step, mint, hasToken, hasUnlock, tokenIn, unlockIn,
    emptyStore, unlock, dropToken, dropUnlockList, linearClosed]

theorem mint_copy_rejects_any (id : LockId) :
    bodyOk [LockOp.mint id, LockOp.copyHandle id] = false := by
  simp [bodyOk, run, step, mint, hasToken, hasUnlock, tokenIn, unlockIn,
    emptyStore]

/-- CopyHandle is StepResult.reject at step, not only bodyOk. Store-model.
Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 4.5 item 12. -/
theorem run_copy_handle_rejects (s : LinearStore) (id : LockId)
    (rest : List LockOp) :
    run s (LockOp.copyHandle id :: rest) = StepResult.reject := by
  simp [run, step]

theorem mint_copy_handle_run_rejects (id : LockId) :
    run emptyStore [LockOp.mint id, LockOp.copyHandle id] =
      StepResult.reject := by
  simp [run, step, mint, hasToken, hasUnlock, tokenIn, unlockIn, emptyStore]

/-- Unlock of a never-minted id is StepResult.reject at step. Store-model. -/
theorem unlock_empty_rejects_any (id : LockId) :
    unlock emptyStore id = none := by
  simp [unlock, hasToken, tokenIn, emptyStore]

theorem step_unlock_never_minted_rejects (id : LockId) :
    step emptyStore (LockOp.unlock id) = StepResult.reject :=
  step_unlock_none_is_reject emptyStore id (unlock_empty_rejects_any id)

theorem step_unlock_empty_lock1 :
    step emptyStore (LockOp.unlock lock1) = StepResult.reject := rfl

/-- DropUnlock none maps to StepResult.reject at LockToken.step. Store-model.
Not a kernel linear type. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 4.5 item 12. -/
theorem drop_unlock_none_if_no_unlock (s : LinearStore) (id : LockId)
    (h : hasUnlock s id = false) : dropUnlock s id = none := by
  simp [dropUnlock, h]

theorem step_drop_unlock_none_is_reject (s : LinearStore) (id : LockId)
    (h : dropUnlock s id = none) :
    step s (LockOp.dropUnlock id) = StepResult.reject := by
  simp [step, h]

theorem drop_unlock_empty_rejects_any (id : LockId) :
    dropUnlock emptyStore id = none := by
  simp [dropUnlock, hasUnlock, unlockIn, emptyStore]

theorem step_drop_unlock_never_minted_rejects (id : LockId) :
    step emptyStore (LockOp.dropUnlock id) = StepResult.reject :=
  step_drop_unlock_none_is_reject emptyStore id
    (drop_unlock_empty_rejects_any id)

theorem step_drop_unlock_empty_lock1 :
    step emptyStore (LockOp.dropUnlock lock1) = StepResult.reject := rfl

/-- Mint of a duplicate id is StepResult.reject at step. Store-model. -/
theorem mint_none_if_has_token (s : LinearStore) (id : LockId)
    (h : hasToken s id = true) : mint s id = none := by
  simp [mint, h]

theorem mint_none_if_has_unlock (s : LinearStore) (id : LockId)
    (h : hasUnlock s id = true) : mint s id = none := by
  unfold mint
  cases hasToken s id with
  | true => simp
  | false => simp [h]

theorem step_mint_none_is_reject (s : LinearStore) (id : LockId)
    (h : mint s id = none) :
    step s (LockOp.mint id) = StepResult.reject := by
  simp [step, h]

theorem mint_some_has_token (s s' : LinearStore) (id : LockId)
    (h : mint s id = some s') : hasToken s' id = true := by
  unfold mint at h
  cases hcond : (hasToken s id || hasUnlock s id) with
  | true =>
    rw [hcond] at h
    simp at h
  | false =>
    rw [hcond] at h
    simp at h
    cases h
    simp [hasToken, tokenIn]

theorem step_mint_duplicate_rejects (s s' : LinearStore) (id : LockId)
    (h : mint s id = some s') :
    step s' (LockOp.mint id) = StepResult.reject := by
  have htok : hasToken s' id = true := mint_some_has_token s s' id h
  have hnone : mint s' id = none := mint_none_if_has_token s' id htok
  exact step_mint_none_is_reject s' id hnone

theorem step_mint_duplicate_on_sample :
    step sampleMinted (LockOp.mint lock1) = StepResult.reject := rfl

theorem mint_mint_run_rejects (id : LockId) :
    run emptyStore [LockOp.mint id, LockOp.mint id] = StepResult.reject := by
  simp [run, step, mint, hasToken, hasUnlock, tokenIn, unlockIn, emptyStore]

/-- Drop then unlock is accepted at run. Affine drop is not a missing unlock.
Store-model. Not a kernel linear type. -/
theorem mint_drop_then_unlock_run_ok :
    run emptyStore
      [LockOp.mint lock1, LockOp.dropUnlock lock1, LockOp.unlock lock1] =
      StepResult.ok emptyStore := rfl

theorem mint_drop_then_unlock_run_ok_any (id : LockId) :
    run emptyStore
      [LockOp.mint id, LockOp.dropUnlock id, LockOp.unlock id] =
      StepResult.ok emptyStore := by
  simp [run, step, mint, hasToken, hasUnlock, tokenIn, unlockIn, emptyStore,
    dropUnlock, dropUnlockList, unlock, dropToken, linearClosed]

/-- Unlock guard without a live LockToken is StepResult.reject at mint and
unlock. Store-model. Not a kernel linear type. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 4.5 item 12. -/
theorem step_mint_unlock_only_rejects :
    step sampleUnlockOnly (LockOp.mint lock1) = StepResult.reject := rfl

theorem step_unlock_unlock_only_rejects :
    step sampleUnlockOnly (LockOp.unlock lock1) = StepResult.reject := rfl

theorem step_copy_handle_unlock_only_rejects :
    step sampleUnlockOnly (LockOp.copyHandle lock1) = StepResult.reject := rfl

theorem step_mint_token_only_rejects :
    step sampleTokenOnly (LockOp.mint lock1) = StepResult.reject := rfl

theorem step_drop_unlock_token_only_rejects :
    step sampleTokenOnly (LockOp.dropUnlock lock1) = StepResult.reject := rfl

theorem copy_handle_empty_rejects :
    step emptyStore (LockOp.copyHandle lock1) = StepResult.reject := rfl

/-- Missing unlock of a live LockToken is StepResult.reject at run end.
linearClosed is false when a token remains. Store-model. Not a kernel
linear type. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.36. -/
theorem run_nil_rejects_if_open (s : LinearStore)
    (h : linearClosed s = false) :
    run s [] = StepResult.reject := by
  simp [run, h]

theorem run_nil_ok_if_closed (s : LinearStore)
    (h : linearClosed s = true) :
    run s [] = StepResult.ok s := by
  simp [run, h]

theorem mint_forget_not_closed :
    linearClosed sampleMinted = false := rfl

theorem mint_forget_leaves_token :
    hasToken sampleMinted lock1 = true := rfl

theorem mint_forget_run_rejects :
    run emptyStore [LockOp.mint lock1] = StepResult.reject := rfl

theorem mint_forget_run_rejects_any (id : LockId) :
    run emptyStore [LockOp.mint id] = StepResult.reject := by
  simp [run, step, mint, hasToken, hasUnlock, tokenIn, unlockIn, emptyStore,
    linearClosed]

theorem drop_unlock_gone (us : List AffineUnlock) (id : LockId) :
    unlockIn (dropUnlockList us id) id = false := by
  induction us with
  | nil => rfl
  | cons u rest ih =>
    unfold dropUnlockList
    cases h : (u.lock == id) with
    | false =>
      simp [unlockIn, h]
      exact ih
    | true =>
      exact ih

theorem drop_unlock_some_unlock_gone (s s' : LinearStore) (id : LockId)
    (h : dropUnlock s id = some s') : hasUnlock s' id = false := by
  unfold dropUnlock at h
  cases hU : hasUnlock s id with
  | false =>
    rw [hU] at h
    simp at h
  | true =>
    rw [hU] at h
    simp at h
    cases h
    simp [hasUnlock]
    exact drop_unlock_gone s.unlocks id

theorem second_drop_unlock_rejects (s s' : LinearStore) (id : LockId)
    (h : dropUnlock s id = some s') :
    step s' (LockOp.dropUnlock id) = StepResult.reject := by
  have hnone : dropUnlock s' id = none :=
    drop_unlock_none_if_no_unlock s' id
      (drop_unlock_some_unlock_gone s s' id h)
  exact step_drop_unlock_none_is_reject s' id hnone

theorem mint_drop_drop_run_rejects (id : LockId) :
    run emptyStore
      [LockOp.mint id, LockOp.dropUnlock id, LockOp.dropUnlock id] =
      StepResult.reject := by
  simp [run, step, mint, hasToken, hasUnlock, tokenIn, unlockIn, emptyStore,
    dropUnlock, dropUnlockList]

theorem mint_unlock_drop_run_rejects (id : LockId) :
    run emptyStore
      [LockOp.mint id, LockOp.unlock id, LockOp.dropUnlock id] =
      StepResult.reject := by
  simp [run, step, mint, hasToken, hasUnlock, tokenIn, unlockIn, emptyStore,
    unlock, dropToken, dropUnlockList, dropUnlock]

theorem second_drop_unlock_on_sample :
    step sampleTokenOnly (LockOp.dropUnlock lock1) = StepResult.reject := rfl

theorem run_unlock_never_minted_rejects (id : LockId) :
    run emptyStore [LockOp.unlock id] = StepResult.reject := by
  simp [run, step, unlock, hasToken, tokenIn, emptyStore]

theorem run_drop_unlock_never_minted_rejects (id : LockId) :
    run emptyStore [LockOp.dropUnlock id] = StepResult.reject := by
  simp [run, step, dropUnlock, hasUnlock, unlockIn, emptyStore]

theorem run_copy_handle_never_minted_rejects (id : LockId) :
    run emptyStore [LockOp.copyHandle id] = StepResult.reject :=
  run_copy_handle_rejects emptyStore id []

theorem mint_copy_then_unlock_run_rejects (id : LockId) :
    run emptyStore
      [LockOp.mint id, LockOp.copyHandle id, LockOp.unlock id] =
      StepResult.reject := by
  simp [run, step, mint, hasToken, hasUnlock, tokenIn, unlockIn, emptyStore]

theorem mint_unlock_then_copy_run_rejects (id : LockId) :
    run emptyStore
      [LockOp.mint id, LockOp.unlock id, LockOp.copyHandle id] =
      StepResult.reject := by
  simp [run, step, mint, hasToken, hasUnlock, tokenIn, unlockIn, emptyStore,
    unlock, dropToken, dropUnlockList]

/-- Lean 4.37.1 kernel has no linear types. LinearTokenUse at
LockToken.lean:91 is elaborator-enforced, not a kernel linear type.
Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
Clause 4.5 item 12. -/
theorem lean_4371_kernel_has_no_linear_types :
    lean4371KernelHasLinearTypes = false := rfl

end SystemsLean.Phase0.LockToken

