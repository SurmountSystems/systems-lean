/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.RejectFixtureTheorems
UNIT_SURFACE host surface. Not freestanding emit. erasure rule.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.57, 4.5, 3.33.
SKELETON honesty marker (unit walk; host elaborator package).
-/

import SystemsLean.Phase0.RejectFixture

namespace SystemsLean.Phase0.RejectFixture

theorem copy_handle_of_owner_handle_false :
    copyHandleOfOwnerHandleAccepted = false := rfl

theorem copy_handle_of_lock_token_false :
    copyHandleOfLockTokenAccepted = false := rfl

theorem copy_handle_of_permit_false :
    copyHandleOfPermitAccepted = false := rfl

theorem copy_handle_of_secret_false :
    copyHandleOfSecretAccepted = false := rfl

theorem trivial_grade_on_handle_false :
    trivialGradeOnHandleAccepted = false := rfl

theorem erased_used_at_runtime_false :
    erasedUsedAtRuntimeAccepted = false := rfl

theorem once_used_twice_false :
    onceUsedTwiceInOneBodyAccepted = false := rfl

theorem free_while_owner_set_size_at_least_two_false :
    freeWhileOwnerSetSizeAtLeastTwoAccepted = false := rfl

theorem free_while_interior_loan_live_false :
    freeWhileInteriorLoanLiveAccepted = false := rfl

theorem object_cow_write_in_place_while_shared_false :
    objectCowWriteInPlaceWhileSharedAccepted = false := rfl

theorem page_cow_write_in_place_while_shared_false :
    pageCowWriteInPlaceWhileSharedAccepted = false := rfl

theorem posix_fork_unique_only_false :
    posixForkUniqueOnlyAccepted = false := rfl

theorem posix_fork_while_dont_fork_secret_live_false :
    posixForkWhileDontForkSecretLiveAccepted = false := rfl

theorem move_owner_of_pinned_device_registers_false :
    moveOwnerOfPinnedDeviceRegistersAccepted = false := rfl

theorem data_race_on_non_atomic_thread_shared_false :
    dataRaceOnNonAtomicThreadSharedAccepted = false := rfl

theorem unique_block_default_ref_count_header_without_protocol_false :
    uniqueBlockDefaultRefCountHeaderWithoutProtocolAccepted = false := rfl

theorem load_with_release_false : loadWithReleaseAccepted = false := rfl

theorem store_with_acquire_false : storeWithAcquireAccepted = false := rfl

theorem compare_and_swap_on_non_atomic_cell_false :
    compareAndSwapOnNonAtomicCellAccepted = false := rfl

theorem unmap_while_loan_live_false : unmapWhileLoanLiveAccepted = false := rfl

theorem unique_block_exported_as_bits_false :
    uniqueBlockExportedAsBitsAccepted = false := rfl

theorem stash_loan_into_global_false : stashLoanIntoGlobalAccepted = false := rfl

theorem forget_live_lock_token_false : forgetLiveLockTokenAccepted = false := rfl

theorem reachable_unwrap_on_panic_free_false :
    reachableUnwrapOnPanicFreeAccepted = false := rfl

theorem unlock_mutex_without_lock_token_false :
    unlockMutexWithoutLockTokenAccepted = false := rfl

theorem second_rwlock_write_while_read_lives_false :
    secondRwLockWriteWhileReadLivesAccepted = false := rfl

theorem copy_handle_of_crypto_key_false :
    copyHandleOfCryptoKeyAccepted = false := rfl

theorem secret_with_object_cow_false : secretWithObjectCowAccepted = false := rfl

theorem secret_with_page_cow_false : secretWithPageCowAccepted = false := rfl

theorem compcert_fragment_with_container_of_false :
    compCertFragmentWithContainerOfAccepted = false := rfl

theorem panic_free_with_reachable_unwrap_false :
    panicFreeWithReachableUnwrapAccepted = false := rfl

theorem unique_only_with_posix_fork_false :
    uniqueOnlyWithPosixForkAccepted = false := rfl

theorem compcert_fragment_with_inline_asm_false :
    compCertFragmentWithInlineAsmAccepted = false := rfl

theorem lock_free_free_without_reclamation_false :
    lockFreeFreeWithoutReclamationAccepted = false := rfl

theorem safe_mem_with_data_race_on_non_atomic_false :
    safeMemWithDataRaceOnNonAtomicAccepted = false := rfl

theorem heap_omega_as_owner_false : heapOmegaAsOwnerAccepted = false := rfl

theorem pin_survives_posix_fork_false : pinSurvivesPosixForkAccepted = false := rfl

theorem theorem_named_isomorphism_false :
    theoremNamedIsomorphismAccepted = false := rfl

theorem glibc_malloc_as_unique_block_against_untyped_c_false :
    glibcMallocAsUniqueBlockAgainstUntypedCAccepted = false := rfl

theorem file_lacking_mutex_treated_as_lock_free_false :
    fileLackingMutexTreatedAsLockFreeAccepted = false := rfl

theorem page_cache_treated_as_rcu_false :
    pageCacheTreatedAsRcuAccepted = false := rfl

theorem automatic_packed_vector_is_simd_proof_false :
    automaticPackedVectorIsSimdProofAccepted = false := rfl

def mashCopyHandleOfOwnerHandle : Prop :=
  copyHandleOfOwnerHandleAccepted = true

def mashCopyHandleOfOwnerHandleIsFalse : Prop :=
  mashCopyHandleOfOwnerHandle -> False

theorem mash_copy_handle_of_owner_handle_is_false :
    mashCopyHandleOfOwnerHandleIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashHeapOmegaAsOwner : Prop := heapOmegaAsOwnerAccepted = true

def mashHeapOmegaAsOwnerIsFalse : Prop := mashHeapOmegaAsOwner -> False

theorem mash_heap_omega_as_owner_is_false : mashHeapOmegaAsOwnerIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashTheoremNamedIsomorphism : Prop :=
  theoremNamedIsomorphismAccepted = true

def mashTheoremNamedIsomorphismIsFalse : Prop :=
  mashTheoremNamedIsomorphism -> False

theorem mash_theorem_named_isomorphism_is_false :
    mashTheoremNamedIsomorphismIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashAutomaticPackedVectorIsSimdProof : Prop :=
  automaticPackedVectorIsSimdProofAccepted = true

def mashAutomaticPackedVectorIsSimdProofIsFalse : Prop :=
  mashAutomaticPackedVectorIsSimdProof -> False

theorem mash_automatic_packed_vector_is_simd_proof_is_false :
    mashAutomaticPackedVectorIsSimdProofIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashSafeMemWithDataRace : Prop :=
  safeMemWithDataRaceOnNonAtomicAccepted = true

def mashSafeMemWithDataRaceIsFalse : Prop := mashSafeMemWithDataRace -> False

theorem mash_safe_mem_with_data_race_is_false :
    mashSafeMemWithDataRaceIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashUniqueBlockExportedAsBits : Prop :=
  uniqueBlockExportedAsBitsAccepted = true

def mashUniqueBlockExportedAsBitsIsFalse : Prop :=
  mashUniqueBlockExportedAsBits -> False

theorem mash_unique_block_exported_as_bits_is_false :
    mashUniqueBlockExportedAsBitsIsFalse := by
  intro h
  exact Bool.noConfusion h

/-- Phase0 Reject fixtures exist. Typer refuse-before-emit is outside this
write set. Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
Clause 3.57. Do not pretend Typer is done. -/
theorem phase0_reject_fixtures_exist :
    phase0RejectFixturesExist = true := rfl

theorem typer_refuse_before_emit_outside_this_write_set :
    typerRefuseBeforeEmitLivesInThisWriteSet = false := rfl

def mashTyperRefuseBeforeEmitInThisWriteSet : Prop :=
  typerRefuseBeforeEmitLivesInThisWriteSet = true

def mashTyperRefuseBeforeEmitInThisWriteSetIsFalse : Prop :=
  mashTyperRefuseBeforeEmitInThisWriteSet -> False

theorem mash_typer_refuse_before_emit_in_this_write_set_is_false :
    mashTyperRefuseBeforeEmitInThisWriteSetIsFalse := by
  intro h
  exact Bool.noConfusion h

end SystemsLean.Phase0.RejectFixture
