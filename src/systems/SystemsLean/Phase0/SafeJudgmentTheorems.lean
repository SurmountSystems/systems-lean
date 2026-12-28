/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.SafeJudgmentTheorems
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.11, 3.12, 3.13, 3.23, 3.49, 4.5.
SKELETON honesty marker (unit walk; host elaborator package).
-/

import SystemsLean.Phase0.SafeMem
import SystemsLean.Phase0.SafeThr
import SystemsLean.Phase0.SafeLayout

namespace SystemsLean.Phase0.SafeMem

theorem safe_mem_all_hold : SafeMem.holds allHold = true := rfl

theorem safe_mem_holds_implies_no_uninit (f : SafeMemFacts)
    (h : SafeMem.holds f = true) : f.noUninitOwnedRead = true := by
  simp [SafeMem.holds, Bool.and_eq_true] at h
  exact h.1.1.1.1.2

/-- SafeMem.holds is a Bool conjunct. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.11. -/
theorem safe_mem_holds_implies_no_use_after_free (f : SafeMemFacts)
    (h : SafeMem.holds f = true) : f.noUseAfterFree = true := by
  simp [SafeMem.holds, Bool.and_eq_true] at h
  exact h.1.1.1.1.1.1.1

theorem safe_mem_holds_implies_no_double_free (f : SafeMemFacts)
    (h : SafeMem.holds f = true) : f.noDoubleFree = true := by
  simp [SafeMem.holds, Bool.and_eq_true] at h
  exact h.1.1.1.1.1.1.2

theorem safe_mem_holds_implies_no_oob (f : SafeMemFacts)
    (h : SafeMem.holds f = true) : f.noOob = true := by
  simp [SafeMem.holds, Bool.and_eq_true] at h
  exact h.1.1.1.1.1.2

theorem safe_mem_holds_implies_no_free_with_other_owner (f : SafeMemFacts)
    (h : SafeMem.holds f = true) : f.noFreeWithOtherOwner = true := by
  simp [SafeMem.holds, Bool.and_eq_true] at h
  exact h.1.1.1.2

theorem safe_mem_holds_implies_no_loan_outlives_owner (f : SafeMemFacts)
    (h : SafeMem.holds f = true) : f.noLoanOutlivesOwner = true := by
  simp [SafeMem.holds, Bool.and_eq_true] at h
  exact h.1.1.2

theorem safe_mem_holds_implies_no_copy_handle_without_alias (f : SafeMemFacts)
    (h : SafeMem.holds f = true) : f.noCopyHandleWithoutAlias = true := by
  simp [SafeMem.holds, Bool.and_eq_true] at h
  exact h.1.2

theorem safe_mem_holds_implies_no_cow_write_when_shared (f : SafeMemFacts)
    (h : SafeMem.holds f = true) : f.noCowWriteWhenShared = true := by
  simp [SafeMem.holds, Bool.and_eq_true] at h
  exact h.2

theorem safe_mem_holds_false_of_use_after_free (f : SafeMemFacts)
    (h : f.noUseAfterFree = false) : SafeMem.holds f = false := by
  simp [SafeMem.holds, h]

theorem safe_mem_holds_false_of_double_free (f : SafeMemFacts)
    (h : f.noDoubleFree = false) : SafeMem.holds f = false := by
  simp [SafeMem.holds, h]

theorem safe_mem_holds_false_of_oob (f : SafeMemFacts)
    (h : f.noOob = false) : SafeMem.holds f = false := by
  simp [SafeMem.holds, h]

theorem safe_mem_holds_false_of_uninit (f : SafeMemFacts)
    (h : f.noUninitOwnedRead = false) : SafeMem.holds f = false := by
  simp [SafeMem.holds, h]

theorem safe_mem_holds_false_of_free_with_other_owner (f : SafeMemFacts)
    (h : f.noFreeWithOtherOwner = false) : SafeMem.holds f = false := by
  simp [SafeMem.holds, h]

theorem safe_mem_holds_false_of_loan_outlives_owner (f : SafeMemFacts)
    (h : f.noLoanOutlivesOwner = false) : SafeMem.holds f = false := by
  simp [SafeMem.holds, h]

theorem safe_mem_holds_false_of_copy_handle_without_alias (f : SafeMemFacts)
    (h : f.noCopyHandleWithoutAlias = false) : SafeMem.holds f = false := by
  simp [SafeMem.holds, h]

theorem safe_mem_holds_false_of_cow_write_when_shared (f : SafeMemFacts)
    (h : f.noCowWriteWhenShared = false) : SafeMem.holds f = false := by
  simp [SafeMem.holds, h]

def safeMemHoldsIsKernelLinearType : Bool := false

theorem safe_mem_holds_is_not_kernel_linear_type :
    safeMemHoldsIsKernelLinearType = false := rfl

theorem safe_mem_uninit_read_rejects :
    SafeMem.holds uninitReadFacts = false := rfl

theorem safe_mem_use_after_free_rejects :
    SafeMem.holds useAfterFreeFacts = false := rfl

theorem safe_mem_double_free_rejects :
    SafeMem.holds doubleFreeFacts = false := rfl

theorem safe_mem_oob_rejects :
    SafeMem.holds oobFacts = false := rfl

theorem safe_mem_free_with_other_owner_rejects :
    SafeMem.holds freeWithOtherOwnerFacts = false := rfl

theorem safe_mem_loan_outlives_owner_rejects :
    SafeMem.holds loanOutlivesOwnerFacts = false := rfl

theorem safe_mem_copy_handle_without_alias_rejects :
    SafeMem.holds copyHandleWithoutAliasFacts = false := rfl

theorem safe_mem_cow_write_when_shared_rejects :
    SafeMem.holds cowWriteWhenSharedFacts = false := rfl

theorem safe_mem_use_after_free_and_double_free_rejects :
    SafeMem.holds useAfterFreeAndDoubleFreeFacts = false := rfl

theorem safe_mem_oob_and_uninit_read_rejects :
    SafeMem.holds oobAndUninitReadFacts = false := rfl

theorem safe_mem_does_not_imply_panic_free :
    safeMemImpliesPanicFree = false := rfl

theorem safe_mem_holds_of (f : SafeMemFacts)
    (h1 : f.noUseAfterFree = true) (h2 : f.noDoubleFree = true)
    (h3 : f.noOob = true) (h4 : f.noUninitOwnedRead = true)
    (h5 : f.noFreeWithOtherOwner = true) (h6 : f.noLoanOutlivesOwner = true)
    (h7 : f.noCopyHandleWithoutAlias = true)
    (h8 : f.noCowWriteWhenShared = true) :
    SafeMem.holds f = true := by
  simp [SafeMem.holds, h1, h2, h3, h4, h5, h6, h7, h8]

/-- safe_mem_holds_of is above this theorem so SafeJudgmentTheorems order compiles. -/
theorem safe_mem_holds_iff (f : SafeMemFacts) :
    SafeMem.holds f = true <->
      (f.noUseAfterFree = true /\ f.noDoubleFree = true /\ f.noOob = true /\
        f.noUninitOwnedRead = true /\ f.noFreeWithOtherOwner = true /\
        f.noLoanOutlivesOwner = true /\ f.noCopyHandleWithoutAlias = true /\
        f.noCowWriteWhenShared = true) :=
  Iff.intro
    (fun h =>
      And.intro (safe_mem_holds_implies_no_use_after_free f h)
        (And.intro (safe_mem_holds_implies_no_double_free f h)
          (And.intro (safe_mem_holds_implies_no_oob f h)
            (And.intro (safe_mem_holds_implies_no_uninit f h)
              (And.intro (safe_mem_holds_implies_no_free_with_other_owner f h)
                (And.intro (safe_mem_holds_implies_no_loan_outlives_owner f h)
                  (And.intro
                    (safe_mem_holds_implies_no_copy_handle_without_alias f h)
                    (safe_mem_holds_implies_no_cow_write_when_shared f h))))))))
    (fun h =>
      safe_mem_holds_of f h.1 h.2.1 h.2.2.1 h.2.2.2.1 h.2.2.2.2.1
        h.2.2.2.2.2.1 h.2.2.2.2.2.2.1 h.2.2.2.2.2.2.2)

/-- SafeMem.holds stays a Bool conjunct. Prop companion is not a kernel
linear type. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.11. -/
theorem mem_conjunct_eq_true {b : Bool} (h : MemConjunct b) : b = true := by
  cases h
  rfl

theorem mem_conjunct_of_true {b : Bool} (h : b = true) : MemConjunct b :=
  match b, h with
  | true, rfl => MemConjunct.hold

theorem safe_mem_ok_all_hold : SafeMem.Ok allHold where
  noUseAfterFree := MemConjunct.hold
  noDoubleFree := MemConjunct.hold
  noOob := MemConjunct.hold
  noUninitOwnedRead := MemConjunct.hold
  noFreeWithOtherOwner := MemConjunct.hold
  noLoanOutlivesOwner := MemConjunct.hold
  noCopyHandleWithoutAlias := MemConjunct.hold
  noCowWriteWhenShared := MemConjunct.hold

theorem safe_mem_holds_of_proof (f : SafeMemFacts)
    (p : SafeMem.Ok f) : SafeMem.holds f = true :=
  safe_mem_holds_of f
    (mem_conjunct_eq_true p.noUseAfterFree)
    (mem_conjunct_eq_true p.noDoubleFree)
    (mem_conjunct_eq_true p.noOob)
    (mem_conjunct_eq_true p.noUninitOwnedRead)
    (mem_conjunct_eq_true p.noFreeWithOtherOwner)
    (mem_conjunct_eq_true p.noLoanOutlivesOwner)
    (mem_conjunct_eq_true p.noCopyHandleWithoutAlias)
    (mem_conjunct_eq_true p.noCowWriteWhenShared)

theorem safe_mem_proof_of_holds (f : SafeMemFacts)
    (h : SafeMem.holds f = true) : SafeMem.Ok f where
  noUseAfterFree :=
    mem_conjunct_of_true (safe_mem_holds_implies_no_use_after_free f h)
  noDoubleFree :=
    mem_conjunct_of_true (safe_mem_holds_implies_no_double_free f h)
  noOob := mem_conjunct_of_true (safe_mem_holds_implies_no_oob f h)
  noUninitOwnedRead :=
    mem_conjunct_of_true (safe_mem_holds_implies_no_uninit f h)
  noFreeWithOtherOwner :=
    mem_conjunct_of_true (safe_mem_holds_implies_no_free_with_other_owner f h)
  noLoanOutlivesOwner :=
    mem_conjunct_of_true (safe_mem_holds_implies_no_loan_outlives_owner f h)
  noCopyHandleWithoutAlias :=
    mem_conjunct_of_true
      (safe_mem_holds_implies_no_copy_handle_without_alias f h)
  noCowWriteWhenShared :=
    mem_conjunct_of_true (safe_mem_holds_implies_no_cow_write_when_shared f h)

theorem safe_mem_uninit_read_not_ok
    (h : SafeMem.Ok uninitReadFacts) : False := by
  have hu : uninitReadFacts.noUninitOwnedRead = true :=
    mem_conjunct_eq_true h.noUninitOwnedRead
  simp [uninitReadFacts] at hu

def mashSafeMemUninitRead : Prop :=
  SafeMem.holds uninitReadFacts = true

def mashSafeMemUninitReadIsFalse : Prop := mashSafeMemUninitRead -> False

theorem mash_safe_mem_uninit_read_is_false :
    mashSafeMemUninitReadIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashSafeMemUseAfterFree : Prop :=
  SafeMem.holds useAfterFreeFacts = true

def mashSafeMemUseAfterFreeIsFalse : Prop := mashSafeMemUseAfterFree -> False

theorem mash_safe_mem_use_after_free_is_false :
    mashSafeMemUseAfterFreeIsFalse := by
  intro h
  exact Bool.noConfusion h

end SystemsLean.Phase0.SafeMem

namespace SystemsLean.Phase0.SafeThr

theorem no_race_is_not_data_race : isDataRace noRace = false := rfl

theorem race_on_non_atomic : isDataRace raceOnNonAtomic = true := rfl

theorem is_data_race_implies_two_threads (r : RaceFacts)
    (h : isDataRace r = true) : r.twoThreads = true := by
  simp [isDataRace, Bool.and_eq_true] at h
  exact h.1.1.1.1

theorem is_data_race_implies_one_location (r : RaceFacts)
    (h : isDataRace r = true) : r.oneLocation = true := by
  simp [isDataRace, Bool.and_eq_true] at h
  exact h.1.1.1.2

theorem is_data_race_implies_not_atomic (r : RaceFacts)
    (h : isDataRace r = true) : r.notAtomic = true := by
  simp [isDataRace, Bool.and_eq_true] at h
  exact h.1.1.2

/-- SafeThr data race conjuncts. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.12. -/
theorem is_data_race_implies_at_least_one_write (r : RaceFacts)
    (h : isDataRace r = true) : r.atLeastOneWrite = true := by
  simp [isDataRace, Bool.and_eq_true] at h
  exact h.1.2

theorem is_data_race_implies_no_happens_before (r : RaceFacts)
    (h : isDataRace r = true) : r.noHappensBefore = true := by
  simp [isDataRace, Bool.and_eq_true] at h
  exact h.2

theorem safe_thr_holds_implies_atomics_follow (f : SafeThrFacts)
    (h : SafeThr.holds f = true) : f.atomicsFollowProgramOrder = true := by
  simp [SafeThr.holds, Bool.and_eq_true] at h
  exact h.2

theorem safe_thr_holds_implies_not_data_race (f : SafeThrFacts)
    (h : SafeThr.holds f = true) : isDataRace f.race = false := by
  unfold SafeThr.holds at h
  cases hr : isDataRace f.race with
  | false => rfl
  | true =>
    rw [hr] at h
    simp at h

def safeThrHoldsIsKernelLinearType : Bool := false

theorem safe_thr_holds_is_not_kernel_linear_type :
    safeThrHoldsIsKernelLinearType = false := rfl

theorem safe_thr_no_race : SafeThr.holds safeNoRace = true := rfl

theorem safe_thr_race_rejects : SafeThr.holds unsafeRace = false := rfl

theorem safe_thr_atomics_ignore_program_order_rejects :
    SafeThr.holds atomicsIgnoreProgramOrder = false := rfl

theorem thread_shared_is_not_process_shared :
    threadSharedIsProcessShared = false := rfl

def mashThreadSharedIsProcessShared : Prop :=
  threadSharedIsProcessShared = true

def mashThreadSharedIsProcessSharedIsFalse : Prop :=
  mashThreadSharedIsProcessShared -> False

theorem mash_thread_shared_is_process_shared_is_false :
    mashThreadSharedIsProcessSharedIsFalse := by
  intro h
  exact Bool.noConfusion h

theorem is_data_race_false_of_not_two_threads (r : RaceFacts)
    (h : r.twoThreads = false) : isDataRace r = false := by
  simp [isDataRace, h]

theorem is_data_race_false_of_not_one_location (r : RaceFacts)
    (h : r.oneLocation = false) : isDataRace r = false := by
  simp [isDataRace, h]

theorem is_data_race_false_of_atomic (r : RaceFacts)
    (h : r.notAtomic = false) : isDataRace r = false := by
  simp [isDataRace, h]

theorem is_data_race_false_of_no_write (r : RaceFacts)
    (h : r.atLeastOneWrite = false) : isDataRace r = false := by
  simp [isDataRace, h]

theorem is_data_race_false_of_happens_before (r : RaceFacts)
    (h : r.noHappensBefore = false) : isDataRace r = false := by
  simp [isDataRace, h]

theorem race_atomic_location_not_data_race :
    isDataRace raceAtomicLocation = false := rfl

theorem race_no_write_not_data_race : isDataRace raceNoWrite = false := rfl

theorem race_has_happens_before_not_data_race :
    isDataRace raceHasHappensBefore = false := rfl

theorem race_two_locations_not_data_race :
    isDataRace raceTwoLocations = false := rfl

theorem safe_thr_holds_false_of_data_race (f : SafeThrFacts)
    (h : isDataRace f.race = true) : SafeThr.holds f = false := by
  simp [SafeThr.holds, h]

theorem safe_thr_holds_false_of_atomics_ignore (f : SafeThrFacts)
    (h : f.atomicsFollowProgramOrder = false) :
    SafeThr.holds f = false := by
  simp [SafeThr.holds, h]

theorem safe_thr_holds_of (f : SafeThrFacts)
    (h1 : isDataRace f.race = false) (h2 : f.atomicsFollowProgramOrder = true) :
    SafeThr.holds f = true := by
  simp [SafeThr.holds, h1, h2]

theorem is_data_race_of (r : RaceFacts)
    (h1 : r.twoThreads = true) (h2 : r.oneLocation = true)
    (h3 : r.notAtomic = true) (h4 : r.atLeastOneWrite = true)
    (h5 : r.noHappensBefore = true) : isDataRace r = true := by
  simp [isDataRace, h1, h2, h3, h4, h5]

theorem is_data_race_iff (r : RaceFacts) :
    isDataRace r = true <->
      (r.twoThreads = true /\ r.oneLocation = true /\ r.notAtomic = true /\
        r.atLeastOneWrite = true /\ r.noHappensBefore = true) :=
  Iff.intro
    (fun h =>
      And.intro (is_data_race_implies_two_threads r h)
        (And.intro (is_data_race_implies_one_location r h)
          (And.intro (is_data_race_implies_not_atomic r h)
            (And.intro (is_data_race_implies_at_least_one_write r h)
              (is_data_race_implies_no_happens_before r h)))))
    (fun h => is_data_race_of r h.1 h.2.1 h.2.2.1 h.2.2.2.1 h.2.2.2.2)

theorem safe_thr_holds_iff (f : SafeThrFacts) :
    SafeThr.holds f = true <->
      (isDataRace f.race = false /\ f.atomicsFollowProgramOrder = true) :=
  Iff.intro
    (fun h =>
      And.intro (safe_thr_holds_implies_not_data_race f h)
        (safe_thr_holds_implies_atomics_follow f h))
    (fun h => safe_thr_holds_of f h.left h.right)

/-- SafeThr.holds stays a Bool conjunct. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.12. -/
theorem race_one_thread_not_data_race :
    isDataRace raceOneThread = false := rfl

theorem safe_thr_race_and_ignore_order_rejects :
    SafeThr.holds unsafeRaceAndIgnoreOrder = false := rfl

theorem safe_thr_atomic_location_holds :
    SafeThr.holds safeAtomicLocation = true := rfl

theorem not_data_race_no_race : NotDataRace noRace :=
  NotDataRace.notTwoThreads noRace rfl

theorem atomics_follow_eq_true {b : Bool} (h : AtomicsFollow b) :
    b = true := by
  cases h
  rfl

theorem atomics_follow_of_true {b : Bool} (h : b = true) : AtomicsFollow b :=
  match b, h with
  | true, rfl => AtomicsFollow.yes

theorem not_data_race_implies_is_data_race_false (r : RaceFacts)
    (h : NotDataRace r) : isDataRace r = false := by
  cases h with
  | notTwoThreads hr => exact is_data_race_false_of_not_two_threads r hr
  | notOneLocation hr => exact is_data_race_false_of_not_one_location r hr
  | isAtomic hr => exact is_data_race_false_of_atomic r hr
  | noWrite hr => exact is_data_race_false_of_no_write r hr
  | happensBefore hr => exact is_data_race_false_of_happens_before r hr

theorem not_data_race_of_is_data_race_false (r : RaceFacts)
    (h : isDataRace r = false) : NotDataRace r := by
  cases h2 : r.twoThreads with
  | false => exact NotDataRace.notTwoThreads r h2
  | true =>
    cases h3 : r.oneLocation with
    | false => exact NotDataRace.notOneLocation r h3
    | true =>
      cases h4 : r.notAtomic with
      | false => exact NotDataRace.isAtomic r h4
      | true =>
        cases h5 : r.atLeastOneWrite with
        | false => exact NotDataRace.noWrite r h5
        | true =>
          cases h6 : r.noHappensBefore with
          | false => exact NotDataRace.happensBefore r h6
          | true =>
            have ht : isDataRace r = true :=
              is_data_race_of r h2 h3 h4 h5 h6
            simp [ht] at h

theorem safe_thr_ok_no_race : SafeThr.Ok safeNoRace where
  noRace := not_data_race_no_race
  order := AtomicsFollow.yes

theorem safe_thr_holds_of_proof (f : SafeThrFacts)
    (p : SafeThr.Ok f) : SafeThr.holds f = true :=
  safe_thr_holds_of f
    (not_data_race_implies_is_data_race_false f.race p.noRace)
    (atomics_follow_eq_true p.order)

theorem safe_thr_proof_of_holds (f : SafeThrFacts)
    (h : SafeThr.holds f = true) : SafeThr.Ok f where
  noRace :=
    not_data_race_of_is_data_race_false f.race
      (safe_thr_holds_implies_not_data_race f h)
  order :=
    atomics_follow_of_true (safe_thr_holds_implies_atomics_follow f h)

theorem safe_thr_race_not_ok (h : SafeThr.Ok unsafeRace) : False := by
  have hr : isDataRace unsafeRace.race = false :=
    not_data_race_implies_is_data_race_false unsafeRace.race h.noRace
  simp [unsafeRace, raceOnNonAtomic, isDataRace] at hr

def mashSafeThrRaceHolds : Prop := SafeThr.holds unsafeRace = true

def mashSafeThrRaceHoldsIsFalse : Prop := mashSafeThrRaceHolds -> False

theorem mash_safe_thr_race_holds_is_false :
    mashSafeThrRaceHoldsIsFalse := by
  intro h
  exact Bool.noConfusion h

end SystemsLean.Phase0.SafeThr

namespace SystemsLean.Phase0.SafeLayout

theorem layout_only_holds : SafeLayout.holds layoutOnly = true := rfl

theorem safe_layout_holds_implies_layout (f : SafeLayoutFacts)
    (h : SafeLayout.holds f = true) : f.layoutCompat = true := by
  simp [SafeLayout.holds, Bool.and_eq_true] at h
  exact h.1.1

theorem safe_layout_holds_implies_ir_frag_not_claimed (f : SafeLayoutFacts)
    (h : SafeLayout.holds f = true) : f.irFragCompatClaimedProved = false := by
  simp [SafeLayout.holds, Bool.and_eq_true] at h
  exact h.2

theorem fargo_ok_holds : SafeLayout.holds fargoOk = true := rfl

theorem fargo_missing_vtable_rejects :
    SafeLayout.holds fargoMissingVtable = false := rfl

theorem fargo_missing_abi_rejects :
    SafeLayout.holds fargoMissingAbi = false := rfl

theorem fargo_missing_both_rejects :
    SafeLayout.holds fargoMissingBoth = false := rfl

theorem layout_incompat_rejects :
    SafeLayout.holds layoutIncompat = false := rfl

theorem ir_frag_claimed_proved_rejects :
    SafeLayout.holds irFragClaimed = false := rfl

/-- SafeLayout.holds is a Bool conjunct. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.13. -/
theorem safe_layout_holds_false_of_layout_compat_false (f : SafeLayoutFacts)
    (h : f.layoutCompat = false) : SafeLayout.holds f = false := by
  simp [SafeLayout.holds, h]

theorem safe_layout_holds_false_of_ir_frag_claimed (f : SafeLayoutFacts)
    (h : f.irFragCompatClaimedProved = true) :
    SafeLayout.holds f = false := by
  simp [SafeLayout.holds, h]

theorem safe_layout_holds_false_of_fargo_missing_vtable (f : SafeLayoutFacts)
    (hg : f.fargoGate = true) (hv : f.vtableCompat = false) :
    SafeLayout.holds f = false := by
  simp [SafeLayout.holds, hg, hv]

theorem safe_layout_holds_false_of_fargo_missing_abi (f : SafeLayoutFacts)
    (hg : f.fargoGate = true) (ha : f.abiCompat = false) :
    SafeLayout.holds f = false := by
  simp [SafeLayout.holds, hg, ha]

theorem safe_layout_holds_implies_fargo_vtable (f : SafeLayoutFacts)
    (hg : f.fargoGate = true) (h : SafeLayout.holds f = true) :
    f.vtableCompat = true := by
  simp [SafeLayout.holds, hg, Bool.and_eq_true] at h
  exact h.1.2.1

theorem safe_layout_holds_implies_fargo_abi (f : SafeLayoutFacts)
    (hg : f.fargoGate = true) (h : SafeLayout.holds f = true) :
    f.abiCompat = true := by
  simp [SafeLayout.holds, hg, Bool.and_eq_true] at h
  exact h.1.2.2

theorem safe_layout_holds_of_layout_only (f : SafeLayoutFacts)
    (h1 : f.layoutCompat = true) (h2 : f.fargoGate = false)
    (h3 : f.irFragCompatClaimedProved = false) :
    SafeLayout.holds f = true := by
  simp [SafeLayout.holds, h1, h2, h3]

theorem safe_layout_holds_of_fargo (f : SafeLayoutFacts)
    (h1 : f.layoutCompat = true) (h2 : f.fargoGate = true)
    (h3 : f.vtableCompat = true) (h4 : f.abiCompat = true)
    (h5 : f.irFragCompatClaimedProved = false) :
    SafeLayout.holds f = true := by
  simp [SafeLayout.holds, h1, h2, h3, h4, h5]

def safeLayoutHoldsIsKernelLinearType : Bool := false

theorem safe_layout_holds_is_not_kernel_linear_type :
    safeLayoutHoldsIsKernelLinearType = false := rfl

/-- SafeLayout.holds stays a Bool conjunct. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.13. -/
theorem fargo_ok_ir_frag_claimed_rejects :
    SafeLayout.holds fargoOkIrFragClaimed = false := rfl

theorem layout_incompat_fargo_rejects :
    SafeLayout.holds layoutIncompatFargo = false := rfl

theorem layout_compat_eq_true {b : Bool} (h : LayoutCompatHolds b) :
    b = true := by
  cases h
  rfl

theorem ir_frag_not_claimed_eq_false {b : Bool} (h : IrFragNotClaimed b) :
    b = false := by
  cases h
  rfl

theorem layout_compat_of_true {b : Bool} (h : b = true) :
    LayoutCompatHolds b :=
  match b, h with
  | true, rfl => LayoutCompatHolds.yes

theorem ir_frag_not_claimed_of_false {b : Bool} (h : b = false) :
    IrFragNotClaimed b :=
  match b, h with
  | false, rfl => IrFragNotClaimed.yes

theorem safe_layout_ok_layout_only : SafeLayout.Ok layoutOnly where
  layout := LayoutCompatHolds.yes
  irFrag := IrFragNotClaimed.yes
  fargo := FargoConjuncts.off false false

theorem safe_layout_ok_fargo : SafeLayout.Ok fargoOk where
  layout := LayoutCompatHolds.yes
  irFrag := IrFragNotClaimed.yes
  fargo := FargoConjuncts.on

theorem safe_layout_holds_of_proof (f : SafeLayoutFacts)
    (p : SafeLayout.Ok f) : SafeLayout.holds f = true := by
  cases f with
  | mk layoutCompat fargoGate vtableCompat abiCompat irFrag =>
    have hl := layout_compat_eq_true p.layout
    have hi := ir_frag_not_claimed_eq_false p.irFrag
    cases p.fargo with
    | off vtable abi =>
      exact safe_layout_holds_of_layout_only _ hl rfl hi
    | on =>
      exact safe_layout_holds_of_fargo _ hl rfl rfl rfl hi

theorem fargo_conjuncts_of_holds (f : SafeLayoutFacts)
    (h : SafeLayout.holds f = true) :
    FargoConjuncts f.fargoGate f.vtableCompat f.abiCompat := by
  cases f with
  | mk layoutCompat fargoGate vtableCompat abiCompat irFrag =>
    cases fargoGate with
    | false => exact FargoConjuncts.off vtableCompat abiCompat
    | true =>
      have hv := safe_layout_holds_implies_fargo_vtable _ rfl h
      have ha := safe_layout_holds_implies_fargo_abi _ rfl h
      simp at hv ha
      subst hv
      subst ha
      exact FargoConjuncts.on

theorem safe_layout_proof_of_holds (f : SafeLayoutFacts)
    (h : SafeLayout.holds f = true) : SafeLayout.Ok f where
  layout := layout_compat_of_true (safe_layout_holds_implies_layout f h)
  irFrag :=
    ir_frag_not_claimed_of_false
      (safe_layout_holds_implies_ir_frag_not_claimed f h)
  fargo := fargo_conjuncts_of_holds f h

theorem safe_layout_incompat_not_ok (h : SafeLayout.Ok layoutIncompat) :
    False := by
  have hl : layoutIncompat.layoutCompat = true :=
    layout_compat_eq_true h.layout
  simp [layoutIncompat] at hl

theorem safe_layout_ir_frag_claimed_not_ok
    (h : SafeLayout.Ok irFragClaimed) : False := by
  have hi : irFragClaimed.irFragCompatClaimedProved = false :=
    ir_frag_not_claimed_eq_false h.irFrag
  simp [irFragClaimed] at hi

def mashSafeLayoutIncompat : Prop := SafeLayout.holds layoutIncompat = true

def mashSafeLayoutIncompatIsFalse : Prop := mashSafeLayoutIncompat -> False

theorem mash_safe_layout_incompat_is_false :
    mashSafeLayoutIncompatIsFalse := by
  intro h
  exact Bool.noConfusion h

end SystemsLean.Phase0.SafeLayout
