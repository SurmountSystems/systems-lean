/-
  SYSTEMS_LEAN_HOST partial -- LINEAR-USE-FAIL canSeq theorems (same namespace).
  Side: classic Lean elaborator under src/systems/ (not freestanding C).
  Long-file split from SystemsLean.LinearUseFailTheorems: canSeq iff,
  keep/consume duals, and keep-keep algebra live here. Later
  consume/consume theorems live in LinearUseFailCanSeqConsume
  (same namespace); later decide-not theorems live in
  LinearUseFailCanSeqConsumeTheorems. onceUse, bind, illegalSeq, early
  canSeq_consume_consume_false, and illegalLinearUseFailReady_true
  stay in LinearUseFailTheorems. Same namespace SystemsLean.LinearUseFail.

  Spec (readable; proofs follow):
  - canSeq_iff: CanSeqIff (Bool canSeq is true iff Prop CanSeq).
  - canSeq_false_iff: CanSeqFalseIff (Bool canSeq is false iff
    not Prop CanSeq). Dual of canSeq_iff.
  - Later consume/consume proofs: SystemsLean.LinearUseFailCanSeqConsume.
    Later decide-not proofs: SystemsLean.LinearUseFailCanSeqConsumeTheorems.
    consume/consume stays false.
  - Keep-keep algebra (symm / comm / trans / cancel / congr / decide)
    and consume/keep duals stay with this canSeq cluster. Not map.

  These theorems do NOT set SpecProof.proofCompleteClaimed true.
  Indexed MULT-1 fail-to-check != host proof complete != residual free.

  Intentional non-claims:
  - Not freestanding residual free. Not product C residual free.
  - Not PROVABLY. Not freestanding emit residual free.
  - Not proof complete (SpecProof.proofCompleteClaimed stays false).
  - Not FullHost. Occupancy stays 49 names. Lake-gone unclaimed.
  - Affine not first-class. Not all-types use-check.

  Greppable: SYSTEMS_LEAN_HOST, LINEAR-USE-FAIL, SystemsLean.LinearUseFail,
  theorem canSeq_iff, theorem canSeq_false_iff,
  UNIT_SURFACE host surface.
  Module: SystemsLean.LinearUseFailCanSeq
  Red/green: just systems-host.
  Named lake prove of LinearUseFailTheorems (and this helper) remains
  unrun this slice. Host-presence GREEN is not lake GREEN.
  FullHost stays false.
  Module must stay ASCII.
  Not freestanding residual free. Not PROVABLY.
-/

import SystemsLean.LinearUseFail

namespace SystemsLean.LinearUseFail

/-- Bool canSeq is true iff Prop CanSeq. Spec CanSeqIff.
    LINEAR-USE-FAIL. consume/consume stays false. Not map. -/
theorem canSeq_iff {pre mid mid' post : Nat}
    (s1 : LinearStep pre mid) (s2 : LinearStep mid' post) :
    CanSeqIff s1 s2 :=
  decide_eq_true_iff

/-- Bool canSeq is false iff not Prop CanSeq. Spec CanSeqFalseIff.
    LINEAR-USE-FAIL. Dual of canSeq_iff. consume/consume stays
    false. Not map. -/
theorem canSeq_false_iff {pre mid mid' post : Nat}
    (s1 : LinearStep pre mid) (s2 : LinearStep mid' post) :
    CanSeqFalseIff s1 s2 :=
  decide_eq_false_iff_not

/-- consume then keep sequences: post remaining 0 equals keep pre 0.
    Dual of canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_keep_true :
    canSeq consume (keep : LinearStep 0 0) = true := rfl

/-- keep (remaining 1) then consume sequences: post 1 equals consume pre 1.
    Dual of canSeq_consume_keep_true. LINEAR-USE-FAIL. -/
theorem canSeq_keep_consume_true :
    canSeq (keep : LinearStep 1 1) consume = true := rfl

/-- keep then keep sequences: post remaining k equals keep pre k.
    Dual of canSeq_consume_consume_false on matching remaining. LINEAR-USE-FAIL. -/
theorem canSeq_keep_keep_true {k : Nat} :
    canSeq (keep : LinearStep k k) (keep : LinearStep k k) = true :=
  decide_eq_true (Eq.refl k)

/-- keep remaining 0 then consume does not sequence: post 0 != consume pre 1.
    Dual of canSeq_keep_consume_true. LINEAR-USE-FAIL. -/
theorem canSeq_keep_zero_consume_false :
    canSeq (keep : LinearStep 0 0) consume = false := rfl

/-- consume then keep remaining 1 does not sequence: post 0 != keep pre 1.
    Dual of canSeq_consume_keep_true. LINEAR-USE-FAIL. -/
theorem canSeq_consume_keep_one_false :
    canSeq consume (keep : LinearStep 1 1) = false := rfl

/-- keep remaining 0 then keep remaining 1 does not sequence: post 0 != keep pre 1.
    Dual of canSeq_keep_keep_true. LINEAR-USE-FAIL. -/
theorem canSeq_keep_zero_keep_one_false :
    canSeq (keep : LinearStep 0 0) (keep : LinearStep 1 1) = false := rfl

/-- keep remaining 1 then keep remaining 0 does not sequence: post 1 != keep pre 0.
    Dual of canSeq_keep_zero_keep_one_false (swapped operands). LINEAR-USE-FAIL. -/
theorem canSeq_keep_one_keep_zero_false :
    canSeq (keep : LinearStep 1 1) (keep : LinearStep 0 0) = false := rfl

/-- keep remaining k then keep remaining m does not sequence when k != m.
    Generalizes canSeq_keep_zero_keep_one_false and
    canSeq_keep_one_keep_zero_false. Matching remaining is
    canSeq_keep_keep_true. LINEAR-USE-FAIL. -/
theorem canSeq_keep_keep_neq_false {k m : Nat} (h : Not (k = m)) :
    canSeq (keep : LinearStep k k) (keep : LinearStep m m) = false :=
  (canSeq_false_iff (keep : LinearStep k k) (keep : LinearStep m m)).mpr h

/-- keep remaining k then keep remaining m sequences iff k = m.
    Spec CanSeqKeepKeepTrueIff. LINEAR-USE-FAIL. Joins
    canSeq_keep_keep_true and canSeq_keep_keep_neq_false. -/
theorem canSeq_keep_keep_true_iff {k m : Nat} :
    CanSeqKeepKeepTrueIff k m :=
  canSeq_iff (keep : LinearStep k k) (keep : LinearStep m m)

/-- keep remaining k then keep remaining m does not sequence iff Not (k = m).
    Spec CanSeqKeepKeepFalseIff. LINEAR-USE-FAIL. Dual of
    canSeq_keep_keep_true_iff (false side). Joins
    canSeq_keep_keep_neq_false. Matching remaining is
    canSeq_keep_keep_true. -/
theorem canSeq_keep_keep_false_iff {k m : Nat} :
    CanSeqKeepKeepFalseIff k m :=
  canSeq_false_iff (keep : LinearStep k k) (keep : LinearStep m m)

/-- consume then keep remaining k sequences iff k = 0.
    Spec CanSeqConsumeKeepTrueIff. LINEAR-USE-FAIL. Joins
    canSeq_consume_keep_true and canSeq_consume_keep_one_false
    for general k. CanSeq is 0 = k; k = 0 is Eq.comm. -/
theorem canSeq_consume_keep_true_iff {k : Nat} :
    CanSeqConsumeKeepTrueIff k :=
  Iff.trans
    (canSeq_iff consume (keep : LinearStep k k))
    Eq.comm

/-- keep remaining k then consume sequences iff k = 1.
    Spec CanSeqKeepConsumeTrueIff. LINEAR-USE-FAIL. Joins
    canSeq_keep_consume_true and canSeq_keep_zero_consume_false
    for general k. Dual of canSeq_consume_keep_true_iff.
    CanSeq is k = 1 by unfolding. -/
theorem canSeq_keep_consume_true_iff {k : Nat} :
    CanSeqKeepConsumeTrueIff k :=
  canSeq_iff (keep : LinearStep k k) consume

/-- keep remaining k then consume does not sequence iff Not (k = 1).
    Spec CanSeqKeepConsumeFalseIff. LINEAR-USE-FAIL. Dual of
    canSeq_keep_consume_true_iff (false side). Joins
    canSeq_keep_zero_consume_false for general k. CanSeq is
    k = 1 by unfolding. -/
theorem canSeq_keep_consume_false_iff {k : Nat} :
    CanSeqKeepConsumeFalseIff k :=
  canSeq_false_iff (keep : LinearStep k k) consume

/-- consume then keep remaining k does not sequence iff Not (k = 0).
    Spec CanSeqConsumeKeepFalseIff. LINEAR-USE-FAIL. Dual of
    canSeq_consume_keep_true_iff (false side). Dual of
    canSeq_keep_consume_false_iff (swap order). Joins
    canSeq_consume_keep_one_false for general k. CanSeq is
    0 = k; Not (k = 0) is Not of Eq.comm. -/
theorem canSeq_consume_keep_false_iff {k : Nat} :
    CanSeqConsumeKeepFalseIff k :=
  Iff.trans
    (canSeq_false_iff consume (keep : LinearStep k k))
    (Iff.intro (fun h eq => h eq.symm) (fun h eq => h eq.symm))

/-- consume then keep remaining k does not sequence when k != 0.
    Dual of canSeq_keep_keep_neq_false for consume then keep.
    Joins canSeq_consume_keep_one_false for general k.
    Matching remaining 0 is canSeq_consume_keep_true. LINEAR-USE-FAIL. -/
theorem canSeq_consume_keep_neq_false {k : Nat} (h : Not (k = 0)) :
    canSeq consume (keep : LinearStep k k) = false :=
  (canSeq_consume_keep_false_iff).mpr h

/-- keep remaining k then consume does not sequence when k != 1.
    Dual of canSeq_consume_keep_neq_false (swap order). Dual of
    canSeq_keep_keep_neq_false for keep then consume.
    Joins canSeq_keep_zero_consume_false for general k.
    Matching remaining 1 is canSeq_keep_consume_true. LINEAR-USE-FAIL. -/
theorem canSeq_keep_consume_neq_false {k : Nat} (h : Not (k = 1)) :
    canSeq (keep : LinearStep k k) consume = false :=
  (canSeq_keep_consume_false_iff).mpr h

/-- consume then keep remaining k sequences when k = 0.
    Dual of canSeq_consume_keep_neq_false (true side).
    Joins canSeq_consume_keep_true for general k = 0.
    Mismatch is canSeq_consume_keep_neq_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_keep_eq_true {k : Nat} (h : k = 0) :
    canSeq consume (keep : LinearStep k k) = true :=
  (canSeq_consume_keep_true_iff).mpr h

/-- keep remaining k then consume sequences when k = 1.
    Dual of canSeq_keep_consume_neq_false (true side). Dual of
    canSeq_consume_keep_eq_true (swap order). Joins
    canSeq_keep_consume_true for general k = 1.
    Mismatch is canSeq_keep_consume_neq_false. LINEAR-USE-FAIL. -/
theorem canSeq_keep_consume_eq_true {k : Nat} (h : k = 1) :
    canSeq (keep : LinearStep k k) consume = true :=
  (canSeq_keep_consume_true_iff).mpr h

/-- keep remaining k then keep remaining m sequences when k = m.
    Dual of canSeq_keep_keep_neq_false (true side). Dual of
    canSeq_keep_consume_eq_true (keep then keep). Joins
    canSeq_keep_keep_true for general k = m.
    Mismatch is canSeq_keep_keep_neq_false. LINEAR-USE-FAIL. -/
theorem canSeq_keep_keep_eq_true {k m : Nat} (h : k = m) :
    canSeq (keep : LinearStep k k) (keep : LinearStep m m) = true :=
  (canSeq_keep_keep_true_iff).mpr h

/-- keep remaining k then keep remaining m sequences only if k = m.
    Dual of canSeq_keep_keep_eq_true (converse). Joins
    canSeq_keep_keep_true_iff mp. Mismatch is
    canSeq_keep_keep_neq_false. LINEAR-USE-FAIL. -/
theorem canSeq_keep_keep_true_eq {k m : Nat}
    (h : canSeq (keep : LinearStep k k) (keep : LinearStep m m) = true) :
    k = m :=
  (canSeq_keep_keep_true_iff).mp h

/-- keep remaining k then keep remaining m does not sequence only if
    Not (k = m). Dual of canSeq_keep_keep_true_eq (false side). Dual
    of canSeq_keep_keep_neq_false (converse). Joins
    canSeq_keep_keep_false_iff mp. Matching remaining is
    canSeq_keep_keep_true. LINEAR-USE-FAIL. -/
theorem canSeq_keep_keep_false_neq {k m : Nat}
    (h : canSeq (keep : LinearStep k k) (keep : LinearStep m m) = false) :
    Not (k = m) :=
  (canSeq_keep_keep_false_iff).mp h

/-- consume then keep remaining k does not sequence only if Not (k = 0).
    Dual of canSeq_keep_keep_false_neq for consume then keep. Dual of
    canSeq_consume_keep_neq_false (converse). Joins
    canSeq_consume_keep_false_iff mp. Matching remaining 0 is
    canSeq_consume_keep_true. LINEAR-USE-FAIL. -/
theorem canSeq_consume_keep_false_neq {k : Nat}
    (h : canSeq consume (keep : LinearStep k k) = false) :
    Not (k = 0) :=
  (canSeq_consume_keep_false_iff).mp h

/-- keep remaining k then consume does not sequence only if Not (k = 1).
    Dual of canSeq_consume_keep_false_neq (swap order). Dual of
    canSeq_keep_consume_neq_false (converse). Joins
    canSeq_keep_consume_false_iff mp. Matching remaining 1 is
    canSeq_keep_consume_true. LINEAR-USE-FAIL. -/
theorem canSeq_keep_consume_false_neq {k : Nat}
    (h : canSeq (keep : LinearStep k k) consume = false) :
    Not (k = 1) :=
  (canSeq_keep_consume_false_iff).mp h

/-- consume then keep remaining k sequences only if k = 0.
    Dual of canSeq_consume_keep_eq_true (converse). Dual of
    canSeq_keep_keep_true_eq for consume then keep. Joins
    canSeq_consume_keep_true_iff mp. Mismatch is
    canSeq_consume_keep_neq_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_keep_true_eq {k : Nat}
    (h : canSeq consume (keep : LinearStep k k) = true) :
    k = 0 :=
  (canSeq_consume_keep_true_iff).mp h

/-- keep remaining k then consume sequences only if k = 1.
    Dual of canSeq_keep_consume_eq_true (converse). Dual of
    canSeq_consume_keep_true_eq (swap order). Dual of
    canSeq_keep_keep_true_eq for keep then consume. Joins
    canSeq_keep_consume_true_iff mp. Mismatch is
    canSeq_keep_consume_neq_false. LINEAR-USE-FAIL. -/
theorem canSeq_keep_consume_true_eq {k : Nat}
    (h : canSeq (keep : LinearStep k k) consume = true) :
    k = 1 :=
  (canSeq_keep_consume_true_iff).mp h

/-- keep remaining k then keep remaining m sequences when swapped if it sequences.
    Dual of canSeq_keep_keep_true_eq (swap operands). Joins
    canSeq_keep_keep_eq_true with Eq.symm. Consume then keep
    is not symmetric with keep then consume. LINEAR-USE-FAIL. -/
theorem canSeq_keep_keep_true_symm {k m : Nat}
    (h : canSeq (keep : LinearStep k k) (keep : LinearStep m m) = true) :
    canSeq (keep : LinearStep m m) (keep : LinearStep k k) = true :=
  canSeq_keep_keep_eq_true (canSeq_keep_keep_true_eq h).symm

/-- keep remaining k then keep remaining m does not sequence when swapped
    if it does not sequence. Dual of canSeq_keep_keep_true_symm (false
    side). Joins canSeq_keep_keep_neq_false with Not of Eq.symm.
    Matching remaining is canSeq_keep_keep_true. Consume then keep
    is not symmetric with keep then consume. LINEAR-USE-FAIL. -/
theorem canSeq_keep_keep_false_symm {k m : Nat}
    (h : canSeq (keep : LinearStep k k) (keep : LinearStep m m) = false) :
    canSeq (keep : LinearStep m m) (keep : LinearStep k k) = false :=
  canSeq_keep_keep_neq_false (mt Eq.symm (canSeq_keep_keep_false_neq h))

/-- keep remaining k then keep remaining m has the same canSeq as swapped
    operands (Bool). Dual of canSeq_keep_keep_true_symm and
    canSeq_keep_keep_false_symm (Bool equality). Joins both.
    Matching remaining is canSeq_keep_keep_true. Consume then keep
    is not symmetric with keep then consume. LINEAR-USE-FAIL. -/
theorem canSeq_keep_keep_comm {k m : Nat} :
    canSeq (keep : LinearStep k k) (keep : LinearStep m m) =
    canSeq (keep : LinearStep m m) (keep : LinearStep k k) :=
  Bool.eq_iff_iff.mpr
    (Iff.intro canSeq_keep_keep_true_symm canSeq_keep_keep_true_symm)

/-- keep remaining k then keep remaining n sequences if keep k sequences
    with keep m and keep m sequences with keep n. Dual of
    canSeq_keep_keep_comm (transitivity). Joins
    canSeq_keep_keep_eq_true with Eq.trans. Matching remaining
    is canSeq_keep_keep_true. Consume then keep is not
    symmetric with keep then consume. LINEAR-USE-FAIL. -/
theorem canSeq_keep_keep_trans {k m n : Nat}
    (hkm : canSeq (keep : LinearStep k k) (keep : LinearStep m m) = true)
    (hmn : canSeq (keep : LinearStep m m) (keep : LinearStep n n) = true) :
    canSeq (keep : LinearStep k k) (keep : LinearStep n n) = true :=
  canSeq_keep_keep_eq_true
    (Eq.trans (canSeq_keep_keep_true_eq hkm) (canSeq_keep_keep_true_eq hmn))

/-- keep remaining m then keep remaining n sequences if keep k sequences
    with keep m and keep k sequences with keep n. Dual of
    canSeq_keep_keep_trans (left cancel). Joins
    canSeq_keep_keep_eq_true with Eq.symm and Eq.trans. Matching remaining
    is canSeq_keep_keep_true. Consume then keep is not
    symmetric with keep then consume. LINEAR-USE-FAIL. -/
theorem canSeq_keep_keep_cancel {k m n : Nat}
    (hkm : canSeq (keep : LinearStep k k) (keep : LinearStep m m) = true)
    (hkn : canSeq (keep : LinearStep k k) (keep : LinearStep n n) = true) :
    canSeq (keep : LinearStep m m) (keep : LinearStep n n) = true :=
  canSeq_keep_keep_eq_true
    (Eq.trans (Eq.symm (canSeq_keep_keep_true_eq hkm)) (canSeq_keep_keep_true_eq hkn))

/-- keep remaining k then keep remaining n sequences if keep k sequences
    with keep m and keep n sequences with keep m. Dual of
    canSeq_keep_keep_cancel (right cancel). Joins
    canSeq_keep_keep_cancel with canSeq_keep_keep_true_symm. Matching remaining
    is canSeq_keep_keep_true. Consume then keep is not
    symmetric with keep then consume. LINEAR-USE-FAIL. -/
theorem canSeq_keep_keep_rcancel {k m n : Nat}
    (hkm : canSeq (keep : LinearStep k k) (keep : LinearStep m m) = true)
    (hnm : canSeq (keep : LinearStep n n) (keep : LinearStep m m) = true) :
    canSeq (keep : LinearStep k k) (keep : LinearStep n n) = true :=
  canSeq_keep_keep_cancel
    (canSeq_keep_keep_true_symm hkm) (canSeq_keep_keep_true_symm hnm)

/-- keep remaining k then keep remaining n does not sequence if keep k
    does not sequence with keep m and keep n sequences with keep m.
    Dual of canSeq_keep_keep_rcancel (false side). Joins
    canSeq_keep_keep_neq_false with Not of remaining equality.
    Matching remaining is canSeq_keep_keep_true. Consume then keep
    is not symmetric with keep then consume. LINEAR-USE-FAIL. -/
theorem canSeq_keep_keep_rcancel_false {k m n : Nat}
    (hkm : canSeq (keep : LinearStep k k) (keep : LinearStep m m) = false)
    (hnm : canSeq (keep : LinearStep n n) (keep : LinearStep m m) = true) :
    canSeq (keep : LinearStep k k) (keep : LinearStep n n) = false :=
  canSeq_keep_keep_neq_false
    (fun hkn =>
      canSeq_keep_keep_false_neq hkm
        (Eq.trans hkn (canSeq_keep_keep_true_eq hnm)))

/-- keep remaining m then keep remaining n does not sequence if keep k
    does not sequence with keep m and keep k sequences with keep n.
    Dual of canSeq_keep_keep_cancel (false side). Dual of
    canSeq_keep_keep_rcancel_false (left cancel). Joins
    canSeq_keep_keep_rcancel_false with canSeq_keep_keep_false_symm
    and canSeq_keep_keep_true_symm. Matching remaining is
    canSeq_keep_keep_true. Consume then keep is not
    symmetric with keep then consume. LINEAR-USE-FAIL. -/
theorem canSeq_keep_keep_cancel_false {k m n : Nat}
    (hkm : canSeq (keep : LinearStep k k) (keep : LinearStep m m) = false)
    (hkn : canSeq (keep : LinearStep k k) (keep : LinearStep n n) = true) :
    canSeq (keep : LinearStep m m) (keep : LinearStep n n) = false :=
  canSeq_keep_keep_rcancel_false
    (canSeq_keep_keep_false_symm hkm) (canSeq_keep_keep_true_symm hkn)

/-- keep remaining k then keep remaining n does not sequence if keep k
    does not sequence with keep m and keep m sequences with keep n.
    Dual of canSeq_keep_keep_trans (false side). Dual of
    canSeq_keep_keep_cancel_false (transitivity). Joins
    canSeq_keep_keep_rcancel_false with canSeq_keep_keep_true_symm.
    Matching remaining is canSeq_keep_keep_true. Consume then keep
    is not symmetric with keep then consume. LINEAR-USE-FAIL. -/
theorem canSeq_keep_keep_trans_false {k m n : Nat}
    (hkm : canSeq (keep : LinearStep k k) (keep : LinearStep m m) = false)
    (hmn : canSeq (keep : LinearStep m m) (keep : LinearStep n n) = true) :
    canSeq (keep : LinearStep k k) (keep : LinearStep n n) = false :=
  canSeq_keep_keep_rcancel_false hkm (canSeq_keep_keep_true_symm hmn)

/-- keep remaining k then keep remaining n does not sequence if keep k
    sequences with keep m and keep m does not sequence with keep n.
    Dual of canSeq_keep_keep_trans_false (right false). Dual of
    canSeq_keep_keep_trans (false side, second hypothesis). Joins
    canSeq_keep_keep_trans_false with canSeq_keep_keep_false_symm
    and canSeq_keep_keep_true_symm. Matching remaining is
    canSeq_keep_keep_true. Consume then keep is not
    symmetric with keep then consume. LINEAR-USE-FAIL. -/
theorem canSeq_keep_keep_rtrans_false {k m n : Nat}
    (hkm : canSeq (keep : LinearStep k k) (keep : LinearStep m m) = true)
    (hmn : canSeq (keep : LinearStep m m) (keep : LinearStep n n) = false) :
    canSeq (keep : LinearStep k k) (keep : LinearStep n n) = false :=
  canSeq_keep_keep_false_symm
    (canSeq_keep_keep_trans_false
      (canSeq_keep_keep_false_symm hmn)
      (canSeq_keep_keep_true_symm hkm))

/-- keep remaining k then keep remaining n has the same canSeq as keep m
    then keep n if keep k sequences with keep m (Bool). Dual of
    canSeq_keep_keep_rtrans_false (congruence). Joins
    canSeq_keep_keep_cancel and canSeq_keep_keep_trans. Matching remaining
    is canSeq_keep_keep_true. Consume then keep is not
    symmetric with keep then consume. LINEAR-USE-FAIL. -/
theorem canSeq_keep_keep_congr {k m n : Nat}
    (hkm : canSeq (keep : LinearStep k k) (keep : LinearStep m m) = true) :
    canSeq (keep : LinearStep k k) (keep : LinearStep n n) =
      canSeq (keep : LinearStep m m) (keep : LinearStep n n) :=
  Bool.eq_iff_iff.mpr
    (Iff.intro (canSeq_keep_keep_cancel hkm) (canSeq_keep_keep_trans hkm))

/-- keep remaining k then keep remaining m has the same canSeq as keep k
    then keep n if keep m sequences with keep n (Bool). Dual of
    canSeq_keep_keep_congr (right argument). Joins
    canSeq_keep_keep_trans and canSeq_keep_keep_rcancel. Matching remaining
    is canSeq_keep_keep_true. Consume then keep is not
    symmetric with keep then consume. LINEAR-USE-FAIL. -/
theorem canSeq_keep_keep_rcongr {k m n : Nat}
    (hmn : canSeq (keep : LinearStep m m) (keep : LinearStep n n) = true) :
    canSeq (keep : LinearStep k k) (keep : LinearStep m m) =
      canSeq (keep : LinearStep k k) (keep : LinearStep n n) :=
  Bool.eq_iff_iff.mpr
    (Iff.intro
      (fun hkm => canSeq_keep_keep_trans hkm hmn)
      (fun hkn => canSeq_keep_keep_rcancel hkn hmn))

/-- keep remaining k then keep remaining m has the same canSeq as keep k'
    then keep m' if keep k sequences with keep k' and keep m sequences
    with keep m' (Bool). Dual of canSeq_keep_keep_congr and
    canSeq_keep_keep_rcongr (both arguments). Joins both. Matching remaining
    is canSeq_keep_keep_true. Consume then keep is not
    symmetric with keep then consume. LINEAR-USE-FAIL. -/
theorem canSeq_keep_keep_congr2 {k k' m m' : Nat}
    (hkk : canSeq (keep : LinearStep k k) (keep : LinearStep k' k') = true)
    (hmm : canSeq (keep : LinearStep m m) (keep : LinearStep m' m') = true) :
    canSeq (keep : LinearStep k k) (keep : LinearStep m m) =
      canSeq (keep : LinearStep k' k') (keep : LinearStep m' m') :=
  Eq.trans (canSeq_keep_keep_congr hkk) (canSeq_keep_keep_rcongr hmm)

/-- keep remaining k then keep remaining m has the same canSeq as keep k'
    then keep m' if keep k' sequences with keep k and keep m' sequences
    with keep m (Bool). Dual of canSeq_keep_keep_congr2 (right-handed:
    reverse remaining equalities). Joins canSeq_keep_keep_congr2 with
    canSeq_keep_keep_true_symm. Matching remaining is canSeq_keep_keep_true.
    Consume then keep is not symmetric with keep then consume. LINEAR-USE-FAIL. -/
theorem canSeq_keep_keep_rcongr2 {k k' m m' : Nat}
    (hkk : canSeq (keep : LinearStep k' k') (keep : LinearStep k k) = true)
    (hmm : canSeq (keep : LinearStep m' m') (keep : LinearStep m m) = true) :
    canSeq (keep : LinearStep k k) (keep : LinearStep m m) =
      canSeq (keep : LinearStep k' k') (keep : LinearStep m' m') :=
  canSeq_keep_keep_congr2
    (canSeq_keep_keep_true_symm hkk) (canSeq_keep_keep_true_symm hmm)

/-- keep remaining k then keep remaining m has the same canSeq as keep k'
    then keep m' if keep k sequences with keep k' and keep m' sequences
    with keep m (Bool). Mixed dual of canSeq_keep_keep_congr2 (left-handed
    remaining equality) and canSeq_keep_keep_rcongr2 (right-handed remaining
    equality). Joins canSeq_keep_keep_congr2 with canSeq_keep_keep_true_symm
    on the right argument only. Matching remaining is canSeq_keep_keep_true.
    Consume then keep is not symmetric with keep then consume. LINEAR-USE-FAIL. -/
theorem canSeq_keep_keep_lrcongr2 {k k' m m' : Nat}
    (hkk : canSeq (keep : LinearStep k k) (keep : LinearStep k' k') = true)
    (hmm : canSeq (keep : LinearStep m' m') (keep : LinearStep m m) = true) :
    canSeq (keep : LinearStep k k) (keep : LinearStep m m) =
      canSeq (keep : LinearStep k' k') (keep : LinearStep m' m') :=
  canSeq_keep_keep_congr2 hkk (canSeq_keep_keep_true_symm hmm)

/-- keep remaining k then keep remaining m has the same canSeq as keep k'
    then keep m' if keep k' sequences with keep k and keep m sequences
    with keep m' (Bool). Mixed dual of canSeq_keep_keep_rcongr2 (left-handed
    remaining equality) and canSeq_keep_keep_congr2 (right-handed remaining
    equality). Joins canSeq_keep_keep_congr2 with canSeq_keep_keep_true_symm
    on the left argument only. Matching remaining is canSeq_keep_keep_true.
    Consume then keep is not symmetric with keep then consume. LINEAR-USE-FAIL. -/
theorem canSeq_keep_keep_rlcongr2 {k k' m m' : Nat}
    (hkk : canSeq (keep : LinearStep k' k') (keep : LinearStep k k) = true)
    (hmm : canSeq (keep : LinearStep m m) (keep : LinearStep m' m') = true) :
    canSeq (keep : LinearStep k k) (keep : LinearStep m m) =
      canSeq (keep : LinearStep k' k') (keep : LinearStep m' m') :=
  canSeq_keep_keep_congr2 (canSeq_keep_keep_true_symm hkk) hmm

/-- keep remaining k then keep remaining m has canSeq equal to decide (k = m).
    Dual of the mixed-congr family (those substitute remaining equality
    through canSeq; this names canSeq keep keep as remaining equality
    itself). Joins canSeq_keep_keep_true_iff with decide_eq_true_iff.
    Matching remaining is canSeq_keep_keep_true. Consume then keep is not
    symmetric with keep then consume. LINEAR-USE-FAIL. -/
theorem canSeq_keep_keep_decide {k m : Nat} :
    canSeq (keep : LinearStep k k) (keep : LinearStep m m) = decide (k = m) :=
  Bool.eq_iff_iff.mpr
    (Iff.trans canSeq_keep_keep_true_iff (Iff.symm decide_eq_true_iff))

/-- consume then keep remaining k has canSeq equal to decide (k = 0).
    Dual of canSeq_keep_keep_decide for consume then keep. Joins
    canSeq_consume_keep_true_iff with decide_eq_true_iff.
    Matching remaining 0 is canSeq_consume_keep_true. Keep then
    consume stays canSeq_keep_consume_true_iff (k = 1). LINEAR-USE-FAIL. -/
theorem canSeq_consume_keep_decide {k : Nat} :
    canSeq consume (keep : LinearStep k k) = decide (k = 0) :=
  Bool.eq_iff_iff.mpr
    (Iff.trans canSeq_consume_keep_true_iff (Iff.symm decide_eq_true_iff))

/-- keep remaining k then consume has canSeq equal to decide (k = 1).
    Dual of canSeq_consume_keep_decide (swap order). Joins
    canSeq_keep_consume_true_iff with decide_eq_true_iff.
    Matching remaining 1 is canSeq_keep_consume_true. Consume then
    keep stays canSeq_consume_keep_decide (k = 0). LINEAR-USE-FAIL. -/
theorem canSeq_keep_consume_decide {k : Nat} :
    canSeq (keep : LinearStep k k) consume = decide (k = 1) :=
  Bool.eq_iff_iff.mpr
    (Iff.trans canSeq_keep_consume_true_iff (Iff.symm decide_eq_true_iff))

-- Later consume/consume theorems: SystemsLean.LinearUseFailCanSeqConsume
-- Later consume/consume decide-not: SystemsLean.LinearUseFailCanSeqConsumeTheorems
-- (same namespace). This file does not import that helper (cycle:
-- the helper uses canSeq_iff / canSeq_false_iff defined here).

end SystemsLean.LinearUseFail
