/-
  SYSTEMS_LEAN_HOST partial -- LINEAR-USE-FAIL consume/consume
  reverse/not decide-eq-not theorems (same namespace).
  Side: classic Lean elaborator under src/systems/ (not freestanding C).
  Long-file split from SystemsLean.LinearUseFailCanSeqConsumeDecideTheorems:
  later reverse/not decide-eq-not theorems live here. Later reverse/not
  wrapping decide-eq-not theorems live in
  LinearUseFailCanSeqConsumeDecideNotRevTheorems. Later wrapping
  after DecideNotRev lives in DecideNotRevWrapTheorems. Earlier
  consume/consume decide-eq-not theorems stay in
  LinearUseFailCanSeqConsumeDecideTheorems. Earlier consume/consume
  decide-not theorems stay in LinearUseFailCanSeqConsumeTheorems.
  Earlier consume/consume decide, true_iff, and decide_eq family stay
  in LinearUseFailCanSeqConsume. canSeq iff, keep/consume duals, and
  keep-keep algebra stay in LinearUseFailCanSeq. onceUse, bind,
  illegalSeq, early canSeq_consume_consume_false, and
  illegalLinearUseFailReady_true stay in LinearUseFailTheorems.
  Same namespace SystemsLean.LinearUseFail. This helper imports
  LinearUseFailCanSeqConsumeDecideTheorems (uses ne_iff / ne_eq_iff).

  Spec (readable; proofs follow):
  - Later consume/consume reverse/not decide-eq-not:
    canSeq_consume_consume_decide_eq_not_true_ne_rev_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_rev_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_iff.
    Later reverse/not wrapping decide-eq-not proofs:
    SystemsLean.LinearUseFailCanSeqConsumeDecideNotRevTheorems.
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
  theorem canSeq_consume_consume_decide_eq_not_true_ne_rev_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_rev_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_rev_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_rev_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_iff,
  UNIT_SURFACE host surface.
  Module: SystemsLean.LinearUseFailCanSeqConsumeDecideNotTheorems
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
import SystemsLean.LinearUseFailCanSeqConsumeTheorems
import SystemsLean.LinearUseFailCanSeqConsumeDecideTheorems

namespace SystemsLean.LinearUseFail

/-- consume then consume has Not (0 = 1) iff decide (0 = 1) equal to
    not true. Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_iff (Iff.symm:
    Not (0 = 1) <-> decide = not true vs decide = not true <->
    Not (0 = 1)). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_symm_iff (unswapped
    left vs swapped left). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_symm_symm_iff
    (Not (0 = 1) vs Not (1 = 0)). Joins Iff.symm with
    canSeq_consume_consume_decide_eq_not_true_ne_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_rev_iff :
    Not (0 = 1) <-> decide (0 = 1) = (!true) :=
  Iff.symm canSeq_consume_consume_decide_eq_not_true_ne_iff

/-- consume then consume has 0 = 1 iff decide (0 = 1) equal to
    not false. Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_iff (Iff.symm:
    0 = 1 <-> decide = not false vs decide = not false <->
    0 = 1). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_iff (false/true
    swapped; 0 = 1 vs Not (0 = 1)). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_symm_iff
    (unswapped left vs swapped left). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_symm_symm_iff
    (0 = 1 vs 1 = 0). Joins Iff.symm with
    canSeq_consume_consume_decide_eq_not_false_ne_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_rev_iff :
    0 = 1 <-> decide (0 = 1) = (!false) :=
  Iff.symm canSeq_consume_consume_decide_eq_not_false_ne_iff

/-- consume then consume has Not (0 = 1) iff not true equal to
    decide (0 = 1). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_iff (Iff.symm:
    Not (0 = 1) <-> not true = decide vs not true = decide <->
    Not (0 = 1)). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_iff (swapped left:
    not true = decide vs decide = not true). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_iff (true/false
    swapped; Not (0 = 1) vs 0 = 1, after the unswapped Iff reverse
    pairing closed). Joins Iff.symm with
    canSeq_consume_consume_decide_eq_not_true_ne_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_iff :
    Not (0 = 1) <-> (!true) = decide (0 = 1) :=
  Iff.symm canSeq_consume_consume_decide_eq_not_true_ne_eq_iff

/-- consume then consume has 0 = 1 iff not false equal to
    decide (0 = 1). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_iff (Iff.symm:
    0 = 1 <-> not false = decide vs not false = decide <->
    0 = 1). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_iff (swapped left:
    not false = decide vs decide = not false). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_iff (true/false
    swapped; 0 = 1 vs Not (0 = 1), after the swapped-left Iff reverse
    pairing closed). Joins Iff.symm with
    canSeq_consume_consume_decide_eq_not_false_ne_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_iff :
    0 = 1 <-> (!false) = decide (0 = 1) :=
  Iff.symm canSeq_consume_consume_decide_eq_not_false_ne_eq_iff

/-- consume then consume has Not (0 = 1) iff Not (not false equal to
    decide (0 = 1)). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_iff (not_congr:
    Not wrapping both sides vs unwrapped 0 = 1 <-> not false = decide).
    Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_iff (false/true
    swapped; Not wrapping the false-side reverse vs unwrapped true-side
    reverse). Joins not_congr with
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_iff :
    Not (0 = 1) <-> Not ((!false) = decide (0 = 1)) :=
  not_congr canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_iff

/-- consume then consume has Not (Not (0 = 1)) iff Not (not true
    equal to decide (0 = 1)). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_iff (not_congr:
    Not wrapping both sides vs unwrapped Not (0 = 1) <-> not true =
    decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_iff
    (true/false swapped; Not wrapping the true-side reverse vs Not
    wrapping the false-side reverse). Joins not_congr with
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_iff :
    Not (Not (0 = 1)) <-> Not ((!true) = decide (0 = 1)) :=
  not_congr canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_iff

/-- consume then consume has Not (0 = 1) iff Not (decide (0 = 1)
    equal to not false). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_iff (not_congr:
    Not wrapping both sides vs unwrapped 0 = 1 <-> decide = not false).
    Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_iff
    (unswapped left decide = not false vs swapped left not false =
    decide, after the swapped-left not_congr pairing closed). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_iff
    (false-side unswapped not_congr vs true-side swapped not_congr).
    Joins not_congr with
    canSeq_consume_consume_decide_eq_not_false_ne_rev_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_rev_not_iff :
    Not (0 = 1) <-> Not (decide (0 = 1) = (!false)) :=
  not_congr canSeq_consume_consume_decide_eq_not_false_ne_rev_iff

/-- consume then consume has Not (Not (0 = 1)) iff Not (decide (0 = 1)
    equal to not true). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_iff (not_congr:
    Not wrapping both sides vs unwrapped Not (0 = 1) <-> decide = not
    true). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_iff
    (true/false swapped; Not wrapping the true-side unswapped reverse
    vs Not wrapping the false-side unswapped reverse). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_iff
    (unswapped left decide = not true vs swapped left not true =
    decide, after the swapped-left not_congr pairing closed). Joins
    not_congr with
    canSeq_consume_consume_decide_eq_not_true_ne_rev_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_rev_not_iff :
    Not (Not (0 = 1)) <-> Not (decide (0 = 1) = (!true)) :=
  not_congr canSeq_consume_consume_decide_eq_not_true_ne_rev_iff

/-- consume then consume has 0 = 1 iff Not (decide (0 = 1) equal to
    not true). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> Not (decide =
    not true) vs Not (0 = 1) <-> decide = not true). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_iff
    (Not (Not (0 = 1)) vs 0 = 1 on the left; both keep Not (decide =
    not true) on the right). Joins Iff.symm with
    Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_iff :
    0 = 1 <-> Not (decide (0 = 1) = (!true)) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_true_ne_rev_iff)

/-- consume then consume has 0 = 1 iff Not (Not (decide (0 = 1)
    equal to not false)). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> Not (Not (decide =
    not false)) vs Not (0 = 1) <-> Not (decide = not false)). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_iff
    (false/true swapped; Not wrapping the false-side decide equality
    twice vs one Not wrapping the true-side decide equality, because
    false_ne_rev starts without Not on the left so not_iff_comm lands
    on false_ne_rev_not). Joins Iff.symm with
    Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_iff :
    0 = 1 <-> Not (Not (decide (0 = 1) = (!false))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_iff)

/-- consume then consume has 0 = 1 iff Not (not true equal to
    decide (0 = 1)). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_iff
    (Decidable.not_iff_comm then Iff.symm). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_iff
    (swapped left: not true = decide vs decide = not true). Joins
    Iff.symm with Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_iff :
    0 = 1 <-> Not ((!true) = decide (0 = 1)) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_iff)

/-- consume then consume has 0 = 1 iff Not (Not (not false equal to
    decide (0 = 1))). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> Not (Not (not
    false = decide)) vs Not (0 = 1) <-> Not (not false = decide)). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_iff
    (false/true swapped; Not wrapping the false-side swapped-left decide
    equality twice vs one Not wrapping the true-side swapped-left decide
    equality, because false_ne_eq_rev starts without Not on the left so
    not_iff_comm lands on false_ne_eq_rev_not). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_iff
    (swapped left: not false = decide vs decide = not false). Joins
    Iff.symm with Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_iff :
    0 = 1 <-> Not (Not ((!false) = decide (0 = 1))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_iff)

/-- consume then consume has Not (0 = 1) iff Not (Not (Not (not false
    equal to decide (0 = 1)))). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_iff
    (not_congr: Not wrapping both sides vs unwrapped 0 = 1 <->
    Not (Not (not false = decide))). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_iff
    (Not wrapping the not_iff_comm reverse vs the original not_congr
    of the swapped-left reverse). Joins not_congr with
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_iff :
    Not (0 = 1) <-> Not (Not (Not ((!false) = decide (0 = 1)))) :=
  not_congr canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_iff

/-- consume then consume has Not (0 = 1) iff Not (Not (not true
    equal to decide (0 = 1))). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_iff
    (not_congr: Not wrapping both sides vs unwrapped 0 = 1 <->
    Not (not true = decide)). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_iff
    (true/false swapped; Not wrapping the true-side not_iff_comm reverse
    once vs Not wrapping the false-side not_iff_comm reverse, because
    true_ne_eq_rev_not_eq has one Not on the right so not_congr lands
    with two Nots vs three). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_iff
    (Not wrapping the not_iff_comm reverse vs the original not_congr
    of the swapped-left reverse). Joins not_congr with
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_iff :
    Not (0 = 1) <-> Not (Not ((!true) = decide (0 = 1))) :=
  not_congr canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_iff

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_iff
    (not_congr wrapping both sides). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_iff
    (unswapped left decide = not false vs swapped left not false =
    decide). Dual of the last theorem
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_iff
    (false/true plus unswapped vs swapped left). Joins not_congr with
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_iff :
    Not (0 = 1) <-> Not (Not (Not (decide (0 = 1) = (!false)))) :=
  not_congr canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_iff

/-- Dual of canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_iff
    (not_congr wrapping both sides). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_iff
    (unswapped left decide = not true vs swapped left not true =
    decide). Dual of the last theorem
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_iff
    (true/false plus one Not wrapping the true-side not_iff_comm reverse
    vs two Nots wrapping the false-side not_iff_comm reverse, because
    true_ne_rev_not_eq has one Not on the right so not_congr lands
    with two Nots vs three). Joins not_congr with
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_iff :
    Not (0 = 1) <-> Not (Not (decide (0 = 1) = (!true))) :=
  not_congr canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_iff

/-- Dual of canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> Not (Not (Not
    (decide = not true))) vs Not (0 = 1) <-> Not (Not (decide = not
    true))). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_iff
    (Not wrapping the not_iff_comm reverse twice vs the original
    not_iff_comm reverse, because true_ne_rev_not_eq_not has two Nots
    on the right so not_iff_comm lands with three). Joins Iff.symm with
    Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (decide (0 = 1) = (!true)))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> Not (Not (Not
    (Not (decide = not false)))) vs Not (0 = 1) <-> Not (Not (Not
    (decide = not false)))). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_iff
    (Not wrapping the not_iff_comm reverse three times vs the original
    not_iff_comm reverse, because false_ne_rev_not_eq_not has three Nots
    on the right so not_iff_comm lands with four). Dual of the last
    theorem
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_iff
    (false/true plus four Nots wrapping decide = not false vs three Nots
    wrapping decide = not true). Joins Iff.symm with
    Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (decide (0 = 1) = (!false))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> Not (Not (Not
    (not true = decide))) vs Not (0 = 1) <-> Not (Not (not true =
    decide))). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_iff
    (Not wrapping the not_iff_comm reverse twice vs the original
    not_iff_comm reverse, because true_ne_eq_rev_not_eq_not has two Nots
    on the right so not_iff_comm lands with three). Dual of the last
    theorem
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_iff
    (swapped left: not true = decide vs decide = not true). Joins
    Iff.symm with Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not ((!true) = decide (0 = 1)))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> Not (Not (Not
    (Not (not false = decide)))) vs Not (0 = 1) <-> Not (Not (Not
    (not false = decide)))). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_iff
    (Not wrapping the not_iff_comm reverse three times vs the original
    not_iff_comm reverse, because false_ne_eq_rev_not_eq_not has three Nots
    on the right so not_iff_comm lands with four). Dual of the last
    theorem
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_iff
    (false/true plus four Nots wrapping not false = decide vs three Nots
    wrapping not true = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_iff
    (swapped left: not false = decide vs decide = not false). Joins
    Iff.symm with Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not ((!false) = decide (0 = 1))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_iff)

/-- consume then consume has Not (0 = 1) iff Not (Not (Not (Not (Not
    (not false equal to decide (0 = 1)))))). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_iff
    (not_congr: Not wrapping both sides vs unwrapped 0 = 1 <->
    Not (Not (Not (Not (not false = decide))))). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_iff
    (Not wrapping the not_iff_comm reverse vs the original not_congr
    of that reverse). Joins not_congr with
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_iff :
    Not (0 = 1) <-> Not (Not (Not (Not (Not ((!false) = decide (0 = 1)))))) :=
  not_congr canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_iff

/-- Dual of canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_iff
    (not_congr: Not wrapping both sides vs unwrapped 0 = 1 <->
    Not (Not (Not (not true = decide)))). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_iff
    (Not wrapping the not_iff_comm reverse vs the original not_congr
    of that reverse). Dual of the last theorem
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_iff
    (true/false plus four Nots wrapping not true = decide vs five Nots
    wrapping not false = decide). Joins not_congr with
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_iff :
    Not (0 = 1) <-> Not (Not (Not (Not ((!true) = decide (0 = 1))))) :=
  not_congr canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_iff

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_iff
    (not_congr wrapping both sides). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_iff
    (unswapped left decide = not false vs swapped left not false =
    decide). Dual of the last theorem
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_iff
    (false/true plus unswapped vs swapped left; five Nots wrapping
    decide = not false vs four Nots wrapping not true = decide).
    Joins not_congr with
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_iff :
    Not (0 = 1) <-> Not (Not (Not (Not (Not (decide (0 = 1) = (!false)))))) :=
  not_congr canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_iff

/-- Dual of canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_iff
    (not_congr wrapping both sides). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_iff
    (unswapped left decide = not true vs swapped left not true =
    decide). Dual of the last theorem
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_iff
    (true/false plus four Nots wrapping decide = not true vs five Nots
    wrapping decide = not false). Joins not_congr with
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_iff :
    Not (0 = 1) <-> Not (Not (Not (Not (decide (0 = 1) = (!true))))) :=
  not_congr canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_iff

-- Later reverse/not wrapping decide-eq-not theorems:
-- SystemsLean.LinearUseFailCanSeqConsumeDecideNotRevTheorems
end SystemsLean.LinearUseFail
