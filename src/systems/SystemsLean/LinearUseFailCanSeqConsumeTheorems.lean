/-
  SYSTEMS_LEAN_HOST partial -- LINEAR-USE-FAIL consume/consume decide-not
  theorems (same namespace).
  Side: classic Lean elaborator under src/systems/ (not freestanding C).
  Long-file split from SystemsLean.LinearUseFailCanSeqConsume: later
  consume/consume decide-not theorems live here. Earlier consume/consume
  decide, true_iff, and decide_eq family stay in
  LinearUseFailCanSeqConsume. Later consume/consume decide-eq-not
  theorems live in LinearUseFailCanSeqConsumeDecideTheorems. canSeq iff,
  keep/consume duals, and keep-keep algebra stay in LinearUseFailCanSeq.
  onceUse, bind, illegalSeq, early canSeq_consume_consume_false, and
  illegalLinearUseFailReady_true stay in LinearUseFailTheorems.
  Same namespace SystemsLean.LinearUseFail. This helper imports
  LinearUseFailCanSeqConsume (uses decide_eq_false / decide true_iff).

  Spec (readable; proofs follow):
  - Later consume/consume decide-not: canSeq_consume_consume_decide_not,
    canSeq_consume_consume_decide_not_eq,
    canSeq_consume_consume_decide_not_false_neq,
    canSeq_consume_consume_decide_not_neq_false,
    canSeq_consume_consume_decide_not_true_iff,
    canSeq_consume_consume_decide_not_false_iff,
    canSeq_consume_consume_decide_not_eq_true,
    canSeq_consume_consume_decide_not_true_eq,
    canSeq_consume_consume_decide_not_false_eq,
    canSeq_consume_consume_decide_not_eq_false,
    canSeq_consume_consume_decide_not_eq_iff,
    canSeq_consume_consume_decide_not_false_eq_iff,
    canSeq_consume_consume_decide_not_true_eq_iff,
    canSeq_consume_consume_decide_not_eq_false_iff,
    canSeq_consume_consume_decide_not_eq_true_iff.
    Later decide-eq-not proofs:
    SystemsLean.LinearUseFailCanSeqConsumeDecideTheorems.
    consume/consume stays false.

  These theorems do NOT set SpecProof.proofCompleteClaimed true.
  Indexed MULT-1 fail-to-check != host proof complete != residual free.

  Intentional non-claims:
  - Not freestanding residual free. Not product C residual free.
  - Not PROVABLY. Not freestanding emit residual free.
  - Not proof complete (SpecProof.proofCompleteClaimed stays false).
  - Not FullHost. Occupancy stays 49 names. Lake-gone unclaimed.
  - Affine not first-class. Not all-types use-check.

  Greppable: SYSTEMS_LEAN_HOST, LINEAR-USE-FAIL, SystemsLean.LinearUseFail,
  theorem canSeq_consume_consume_decide_not,
  theorem canSeq_consume_consume_decide_not_eq,
  theorem canSeq_consume_consume_decide_not_false_neq,
  theorem canSeq_consume_consume_decide_not_neq_false,
  theorem canSeq_consume_consume_decide_not_true_iff,
  theorem canSeq_consume_consume_decide_not_false_iff,
  theorem canSeq_consume_consume_decide_not_eq_true,
  theorem canSeq_consume_consume_decide_not_true_eq,
  theorem canSeq_consume_consume_decide_not_false_eq,
  theorem canSeq_consume_consume_decide_not_eq_false,
  theorem canSeq_consume_consume_decide_not_eq_iff,
  theorem canSeq_consume_consume_decide_not_false_eq_iff,
  theorem canSeq_consume_consume_decide_not_true_eq_iff,
  theorem canSeq_consume_consume_decide_not_eq_false_iff,
  theorem canSeq_consume_consume_decide_not_eq_true_iff,
  UNIT_SURFACE host surface.
  Module: SystemsLean.LinearUseFailCanSeqConsumeTheorems
  Red/green: just systems-host.
  Named lake prove of LinearUseFailTheorems (and this helper) remains
  unrun this slice. Host-presence GREEN is not lake GREEN.
  FullHost stays false.
  Module must stay ASCII.
  Not freestanding residual free. Not PROVABLY.
-/

import SystemsLean.LinearUseFail
import SystemsLean.LinearUseFailCanSeq
import SystemsLean.LinearUseFailCanSeqConsume

namespace SystemsLean.LinearUseFail

/-- consume then consume has not decide (0 = 1) equal to true.
    Dual of canSeq_consume_consume_decide_eq_false (Bool.not vs
    false). Dual of canSeq_consume_consume_decide_false_eq (not
    decide = true vs false = decide). Dual of
    canSeq_consume_consume_decide_false_neq (closed Bool.not, no
    hypothesis). Joins canSeq_consume_consume_decide_eq_false.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_not :
    (!decide (0 = 1)) = true :=
  congrArg (fun b => !b) canSeq_consume_consume_decide_eq_false

/-- consume then consume has true equal to not decide (0 = 1) (swapped).
    Dual of canSeq_consume_consume_decide_not (Eq.symm). Dual of
    canSeq_consume_consume_decide_false_eq (true = not decide vs
    false = decide). Joins canSeq_consume_consume_decide_not.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_not_eq :
    true = (!decide (0 = 1)) :=
  Eq.symm canSeq_consume_consume_decide_not

/-- consume then consume has not decide (0 = 1) not equal to false
    (swapped). Dual of canSeq_consume_consume_decide_not_eq
    (Not (false = not decide) vs true = not decide). Dual of
    canSeq_consume_consume_true_neq for the decide-not family.
    Joins canSeq_consume_consume_decide_not. consume/consume stays
    canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_not_false_neq :
    Not (false = (!decide (0 = 1))) :=
  fun h =>
    Bool.noConfusion (Eq.trans h canSeq_consume_consume_decide_not)

/-- consume then consume has not decide (0 = 1) not equal to false
    (unswapped). Dual of canSeq_consume_consume_decide_not_false_neq
    (Not (not decide = false) vs Not (false = not decide)). Dual of
    canSeq_consume_consume_neq_true for the decide-not family.
    Joins canSeq_consume_consume_decide_not. consume/consume stays
    canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_not_neq_false :
    Not ((!decide (0 = 1)) = false) :=
  fun h =>
    Bool.noConfusion
      (Eq.trans (Eq.symm h) canSeq_consume_consume_decide_not)

/-- consume then consume has not decide (0 = 1) equal to true iff
    Not (0 = 1). Dual of canSeq_consume_consume_decide_not_neq_false
    (Prop iff vs Not (not decide = false)). Dual of
    canSeq_consume_consume_decide_true_iff for the decide-not family.
    Joins Bool.not_eq with not_congr of
    canSeq_consume_consume_decide_true_iff. consume/consume stays
    canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_not_true_iff :
    (!decide (0 = 1)) = true <-> Not (0 = 1) :=
  Iff.trans
    (@Bool.not_eq (decide (0 = 1)) true)
    (not_congr canSeq_consume_consume_decide_true_iff)

/-- consume then consume has not decide (0 = 1) equal to false iff
    0 = 1. Dual of canSeq_consume_consume_decide_not_true_iff (false
    side). Dual of canSeq_consume_consume_decide_false_iff for the
    decide-not family. Joins Bool.not_eq_false' with
    canSeq_consume_consume_decide_true_iff. consume/consume stays
    canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_not_false_iff :
    (!decide (0 = 1)) = false <-> 0 = 1 :=
  Iff.trans
    (iff_of_eq (Bool.not_eq_false' (decide (0 = 1))))
    canSeq_consume_consume_decide_true_iff

/-- consume then consume has not decide (0 = 1) equal to true when
    Not (0 = 1). Dual of canSeq_consume_consume_decide_eq_true for
    the decide-not family. Dual of
    canSeq_consume_consume_decide_not_false_iff (true side mpr of
    decide_not_true_iff). Joins
    canSeq_consume_consume_decide_not_true_iff mpr.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_not_eq_true (h : Not (0 = 1)) :
    (!decide (0 = 1)) = true :=
  (canSeq_consume_consume_decide_not_true_iff).mpr h

/-- consume then consume has not decide (0 = 1) equal to true only if
    Not (0 = 1). Dual of canSeq_consume_consume_decide_not_eq_true
    (converse). Dual of canSeq_consume_consume_decide_true_eq for
    the decide-not family. Joins
    canSeq_consume_consume_decide_not_true_iff mp.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_not_true_eq
    (h : (!decide (0 = 1)) = true) :
    Not (0 = 1) :=
  (canSeq_consume_consume_decide_not_true_iff).mp h

/-- consume then consume has not decide (0 = 1) equal to false only if
    0 = 1. Dual of canSeq_consume_consume_decide_not_true_eq (false
    side). Dual of canSeq_consume_consume_decide_false_neq for the
    decide-not family. Joins
    canSeq_consume_consume_decide_not_false_iff mp.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_not_false_eq
    (h : (!decide (0 = 1)) = false) :
    0 = 1 :=
  (canSeq_consume_consume_decide_not_false_iff).mp h

/-- consume then consume has not decide (0 = 1) equal to false when
    0 = 1. Dual of canSeq_consume_consume_decide_not_false_eq
    (converse). Dual of canSeq_consume_consume_decide_neq_false
    for the decide-not family. Dual of
    canSeq_consume_consume_decide_not_eq_true (false side). Joins
    canSeq_consume_consume_decide_not_false_iff mpr.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_not_eq_false (h : 0 = 1) :
    (!decide (0 = 1)) = false :=
  (canSeq_consume_consume_decide_not_false_iff).mpr h

/-- consume then consume has not decide (0 = 1) equal to true iff
    decide (0 = 1) equal to false. Dual of
    canSeq_consume_consume_decide_not_eq_false (closed Iff vs
    hypothesis 0 = 1). Dual of
    canSeq_consume_consume_decide_not_true_iff (decide = false vs
    Not (0 = 1)). Joins canSeq_consume_consume_decide_not_true_iff
    with canSeq_consume_consume_decide_false_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_not_eq_iff :
    (!decide (0 = 1)) = true <-> decide (0 = 1) = false :=
  Iff.trans
    canSeq_consume_consume_decide_not_true_iff
    (Iff.symm canSeq_consume_consume_decide_false_iff)

/-- consume then consume has not decide (0 = 1) equal to false iff
    decide (0 = 1) equal to true. Dual of
    canSeq_consume_consume_decide_not_eq_iff (false side). Dual of
    canSeq_consume_consume_decide_not_false_iff (decide = true vs
    0 = 1). Joins canSeq_consume_consume_decide_not_false_iff
    with canSeq_consume_consume_decide_true_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_not_false_eq_iff :
    (!decide (0 = 1)) = false <-> decide (0 = 1) = true :=
  Iff.trans
    canSeq_consume_consume_decide_not_false_iff
    (Iff.symm canSeq_consume_consume_decide_true_iff)

/-- consume then consume has true equal to not decide (0 = 1) iff
    decide (0 = 1) equal to false. Dual of
    canSeq_consume_consume_decide_not_eq_iff (swapped left:
    true = not decide vs not decide = true). Dual of
    canSeq_consume_consume_decide_not_true_eq (closed Iff vs
    hypothesis). Dual of
    canSeq_consume_consume_decide_not_false_eq_iff (true-side
    swapped vs false-side unswapped). Joins Eq.comm with
    canSeq_consume_consume_decide_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_not_true_eq_iff :
    true = (!decide (0 = 1)) <-> decide (0 = 1) = false :=
  Iff.trans
    (Eq.comm (a := true) (b := (!decide (0 = 1))))
    canSeq_consume_consume_decide_not_eq_iff

/-- consume then consume has false equal to not decide (0 = 1) iff
    decide (0 = 1) equal to true. Dual of
    canSeq_consume_consume_decide_not_false_eq_iff (swapped left:
    false = not decide vs not decide = false). Dual of
    canSeq_consume_consume_decide_not_eq_false (closed Iff vs
    hypothesis). Dual of
    canSeq_consume_consume_decide_not_true_eq_iff (false-side
    swapped vs true-side swapped). Joins Eq.comm with
    canSeq_consume_consume_decide_not_false_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_not_eq_false_iff :
    false = (!decide (0 = 1)) <-> decide (0 = 1) = true :=
  Iff.trans
    (Eq.comm (a := false) (b := (!decide (0 = 1))))
    canSeq_consume_consume_decide_not_false_eq_iff

/-- consume then consume has not decide (0 = 1) equal to true iff
    Not (decide (0 = 1) equal to true). Dual of
    canSeq_consume_consume_decide_not_eq_iff (Not (decide = true)
    vs decide = false). Dual of
    canSeq_consume_consume_decide_not_true_iff (Not (decide = true)
    vs Not (0 = 1)). Dual of
    canSeq_consume_consume_decide_not_eq_false_iff (unswapped
    true-side vs swapped false-side). Joins
    canSeq_consume_consume_decide_not_eq_iff with Bool.eq_false_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_not_eq_true_iff :
    (!decide (0 = 1)) = true <-> Not (decide (0 = 1) = true) :=
  Iff.trans
    canSeq_consume_consume_decide_not_eq_iff
    Bool.eq_false_iff

-- Later consume/consume decide-eq-not theorems:
-- SystemsLean.LinearUseFailCanSeqConsumeDecideTheorems
end SystemsLean.LinearUseFail
