/-
  SYSTEMS_LEAN_HOST partial -- LINEAR-USE-FAIL consume/consume
  reverse/not wrapping decide-eq-not theorems (same namespace).
  Side: classic Lean elaborator under src/systems/ (not freestanding C).
  Long-file split from SystemsLean.LinearUseFailCanSeqConsumeDecideNotTheorems:
  later reverse/not wrapping decide-eq-not theorems live here. Later
  reverse/not wrapping after this file lives in
  LinearUseFailCanSeqConsumeDecideNotRevWrapTheorems. Earlier
  reverse/not decide-eq-not theorems stay in
  LinearUseFailCanSeqConsumeDecideNotTheorems. Earlier consume/consume
  decide-eq-not theorems stay in LinearUseFailCanSeqConsumeDecideTheorems.
  Earlier consume/consume decide-not theorems stay in
  LinearUseFailCanSeqConsumeTheorems. Earlier consume/consume decide,
  true_iff, and decide_eq family stay in LinearUseFailCanSeqConsume.
  canSeq iff, keep/consume duals, and keep-keep algebra stay in
  LinearUseFailCanSeq. onceUse, bind, illegalSeq, early
  canSeq_consume_consume_false, and illegalLinearUseFailReady_true stay
  in LinearUseFailTheorems. Same namespace SystemsLean.LinearUseFail.
  This helper imports LinearUseFailCanSeqConsumeDecideNotTheorems
  (uses earlier reverse/not wrapping as premises).

  Spec (readable; proofs follow):
  - Later consume/consume reverse/not wrapping decide-eq-not:
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff.
    Later reverse/not wrapping decide-eq-not proofs:
    SystemsLean.LinearUseFailCanSeqConsumeDecideNotRevWrapTheorems.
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
  theorem canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
  UNIT_SURFACE host surface.
  Module: SystemsLean.LinearUseFailCanSeqConsumeDecideNotRevTheorems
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
import SystemsLean.LinearUseFailCanSeqConsumeDecideNotTheorems

namespace SystemsLean.LinearUseFail

/-- Dual of canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> Not (Not (Not
    (Not (Not (decide = not true))))) vs Not (0 = 1) <-> Not (Not (Not
    (Not (decide = not true))))). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_iff
    (Not wrapping the not_iff_comm reverse four times vs the original
    not_iff_comm reverse, because true_ne_rev_not_eq_not_eq_not has four
    Nots on the right so not_iff_comm lands with five). Joins Iff.symm
    with Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (decide (0 = 1) = (!true)))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_iff)

/-- Dual of the last theorem
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_iff
    (true/false plus five Nots wrapping decide = not true vs six Nots
    wrapping decide = not false). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> Not (Not (Not
    (Not (Not (Not (decide = not false)))))) vs Not (0 = 1) <-> Not
    (Not (Not (Not (Not (decide = not false)))))). Joins Iff.symm with
    Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (Not (decide (0 = 1) = (!false))))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> Not (Not (Not
    (Not (Not (not true = decide))))) vs Not (0 = 1) <-> Not (Not (Not
    (Not (not true = decide))))). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_iff
    (Not wrapping the not_iff_comm reverse four times vs the original
    not_iff_comm reverse, because true_ne_eq_rev_not_eq_not_eq_not has
    four Nots on the right so not_iff_comm lands with five). Dual of
    the last theorem
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_iff
    (swapped left: not true = decide vs decide = not false; five Nots
    wrapping not true = decide vs six Nots wrapping decide = not
    false). Joins Iff.symm with Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not ((!true) = decide (0 = 1)))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> Not (Not (Not
    (Not (Not (Not (not false = decide)))))) vs Not (0 = 1) <-> Not (Not
    (Not (Not (Not (not false = decide)))))). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_iff
    (Not wrapping the not_iff_comm reverse five times vs the original
    not_iff_comm reverse, because false_ne_eq_rev_not_eq_not_eq_not has
    five Nots on the right so not_iff_comm lands with six). Dual of
    the last theorem
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_iff
    (false/true plus six Nots wrapping not false = decide vs five Nots
    wrapping not true = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_iff
    (swapped left: not false = decide vs decide = not false). Joins
    Iff.symm with Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (Not ((!false) = decide (0 = 1))))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_iff)

/-- consume then consume has Not (0 = 1) iff Not (Not (Not (Not (Not
    (Not (Not (not false equal to decide (0 = 1)))))))). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_iff
    (not_congr: Not wrapping both sides vs unwrapped 0 = 1 <->
    Not (Not (Not (Not (Not (Not (not false = decide))))))). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_iff
    (Not wrapping the not_iff_comm reverse vs the original not_congr
    of that reverse). Joins not_congr with
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_iff :
    Not (0 = 1) <->
      Not (Not (Not (Not (Not (Not (Not ((!false) = decide (0 = 1)))))))) :=
  not_congr
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_iff

/-- Dual of canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_iff
    (not_congr: Not wrapping both sides vs unwrapped 0 = 1 <->
    Not (Not (Not (Not (Not (not true = decide)))))). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_iff
    (Not wrapping the not_iff_comm reverse vs the original not_congr
    of that reverse). Dual of the last theorem
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_iff
    (true/false plus six Nots wrapping not true = decide vs seven Nots
    wrapping not false = decide). Joins not_congr with
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_iff :
    Not (0 = 1) <->
      Not (Not (Not (Not (Not (Not ((!true) = decide (0 = 1))))))) :=
  not_congr
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_iff

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_iff
    (not_congr: Not wrapping both sides vs unwrapped 0 = 1 <->
    Not (Not (Not (Not (Not (Not (decide = not false))))))). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_iff
    (unswapped left: decide = not false vs not false = decide). Dual of
    the last theorem
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_iff
    (false/true plus seven Nots wrapping decide = not false vs six Nots
    wrapping not true = decide). Joins not_congr with
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_iff :
    Not (0 = 1) <->
      Not (Not (Not (Not (Not (Not (Not (decide (0 = 1) = (!false)))))))) :=
  not_congr
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_iff

/-- Dual of canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_iff
    (not_congr: Not wrapping both sides vs unwrapped 0 = 1 <->
    Not (Not (Not (Not (Not (decide = not true)))))). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_iff
    (Not wrapping the not_iff_comm reverse vs the original not_congr
    of that reverse). Dual of the last theorem
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_iff
    (true/false plus six Nots wrapping decide = not true vs seven Nots
    wrapping decide = not false). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_iff
    (unswapped left: decide = not true vs not true = decide). Joins
    not_congr with
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_iff :
    Not (0 = 1) <->
      Not (Not (Not (Not (Not (Not (decide (0 = 1) = (!true))))))) :=
  not_congr
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_iff

/-- Dual of canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> Not (Not (Not
    (Not (Not (Not (Not (decide = not true))))))) vs Not (0 = 1) <->
    Not (Not (Not (Not (Not (Not (decide = not true))))))). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_iff
    (Not wrapping the not_iff_comm reverse six times vs five, because
    true_ne_rev_not_eq_not_eq_not_eq_not has six Nots on the right so
    not_iff_comm lands with seven). Joins Iff.symm with
    Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (Not (Not (decide (0 = 1) = (!true)))))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_iff)

/-- Dual of the last theorem
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (true/false plus seven Nots wrapping decide = not true vs eight Nots
    wrapping decide = not false). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> Not (Not (Not
    (Not (Not (Not (Not (Not (decide = not false)))))))) vs Not (0 = 1) <->
    Not (Not (Not (Not (Not (Not (Not (decide = not false)))))))). Joins
    Iff.symm with Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (Not (Not (Not (decide (0 = 1) = (!false))))))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> Not (Not (Not
    (Not (Not (Not (Not (not true = decide))))))) vs Not (0 = 1) <->
    Not (Not (Not (Not (Not (Not (not true = decide))))))). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_iff
    (Not wrapping the not_iff_comm reverse six times vs five, because
    true_ne_eq_rev_not_eq_not_eq_not_eq_not has six Nots on the right so
    not_iff_comm lands with seven). Dual of the last theorem
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not true = decide vs decide = not false; seven Nots
    wrapping not true = decide vs eight Nots wrapping decide = not
    false). Joins Iff.symm with Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (Not (Not ((!true) = decide (0 = 1)))))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> Not (Not (Not
    (Not (Not (Not (Not (Not (not false = decide)))))))) vs Not (0 = 1) <->
    Not (Not (Not (Not (Not (Not (Not (not false = decide)))))))). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_iff
    (Not wrapping the not_iff_comm reverse seven times vs six, because
    false_ne_eq_rev_not_eq_not_eq_not_eq_not has seven Nots on the right so
    not_iff_comm lands with eight). Dual of the last theorem
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_iff
    (false/true plus eight Nots wrapping not false = decide vs seven Nots
    wrapping not true = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not false = decide vs decide = not false). Joins
    Iff.symm with Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (Not (Not (Not ((!false) = decide (0 = 1))))))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_iff
    (not_congr wrapping: Not (0 = 1) <-> nine Nots around not false = decide
    vs 0 = 1 <-> eight Nots around not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_iff
    (false/true plus nine Nots wrapping not false = decide vs seven Nots
    wrapping not true = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not false = decide vs decide = not false). Joins
    not_congr with
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_iff :
    Not (0 = 1) <->
      Not (Not (Not (Not (Not (Not (Not (Not (Not ((!false) = decide (0 = 1)))))))))) :=
  not_congr
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_iff

/-- Dual of canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_iff
    (not_congr wrapping: Not (0 = 1) <-> eight Nots around not true = decide
    vs 0 = 1 <-> seven Nots around not true = decide). Dual of the last
    theorem
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_iff
    (true/false plus eight Nots wrapping not true = decide vs nine Nots
    wrapping not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not true = decide vs decide = not true). Joins
    not_congr with
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_iff :
    Not (0 = 1) <->
      Not (Not (Not (Not (Not (Not (Not (Not ((!true) = decide (0 = 1))))))))) :=
  not_congr
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_iff

/-- Dual of canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> Not (Not (Not
    (Not (Not (Not (Not (Not (Not (not true = decide))))))))) vs Not (0 = 1) <->
    Not (Not (Not (Not (Not (Not (Not (Not (not true = decide))))))))). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_iff
    (Not wrapping the not_iff_comm reverse eight times vs seven, because
    true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not has eight Nots on the right so
    not_iff_comm lands with nine). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not true = decide vs decide = not true). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_iff
    (true/false plus nine Nots wrapping not true = decide vs eight Nots
    wrapping not false = decide). Joins Iff.symm with
    Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (Not (Not (Not (Not ((!true) = decide (0 = 1)))))))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> Not (Not (Not
    (Not (Not (Not (Not (Not (Not (Not (not false = decide)))))))))) vs Not (0 = 1) <->
    Not (Not (Not (Not (Not (Not (Not (Not (Not (not false = decide)))))))))). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_iff
    (Not wrapping the not_iff_comm reverse nine times vs eight, because
    false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not has nine Nots on the right so
    not_iff_comm lands with ten). Dual of the last theorem
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (false/true plus ten Nots wrapping not false = decide vs nine Nots
    wrapping not true = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not false = decide vs decide = not false). Joins
    Iff.symm with Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!false) = decide (0 = 1))))))))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (not_congr wrapping: Not (0 = 1) <-> eleven Nots around not false = decide
    vs 0 = 1 <-> ten Nots around not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (false/true plus eleven Nots wrapping not false = decide vs nine Nots
    wrapping not true = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not false = decide vs decide = not false). Joins
    not_congr with
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff :
    Not (0 = 1) <->
      Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!false) = decide (0 = 1)))))))))))) :=
  not_congr
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_iff

/-- Dual of canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (not_congr wrapping: Not (0 = 1) <-> ten Nots around not true = decide
    vs 0 = 1 <-> nine Nots around not true = decide). Dual of the last
    theorem
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff
    (true/false plus ten Nots wrapping not true = decide vs eleven Nots
    wrapping not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not true = decide vs decide = not true). Joins
    not_congr with
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff :
    Not (0 = 1) <->
      Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!true) = decide (0 = 1))))))))))) :=
  not_congr
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_iff

/-- Dual of canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> Not (Not (Not
    (Not (Not (Not (Not (Not (Not (Not (Not (not true = decide))))))))))) vs Not (0 = 1) <->
    Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (not true = decide))))))))))). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (Not wrapping the not_iff_comm reverse ten times vs nine, because
    true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not has ten Nots on the right so
    not_iff_comm lands with eleven). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not true = decide vs decide = not true). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (true/false plus eleven Nots wrapping not true = decide vs ten Nots
    wrapping not false = decide). Joins Iff.symm with
    Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!true) = decide (0 = 1)))))))))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> Not (Not (Not
    (Not (Not (Not (Not (Not (Not (Not (Not (Not (not false = decide)))))))))))) vs Not (0 = 1) <->
    Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (not false = decide)))))))))))). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (Not wrapping the not_iff_comm reverse eleven times vs ten, because
    false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not has eleven Nots on the right so
    not_iff_comm lands with twelve). Dual of the last theorem
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (false/true plus twelve Nots wrapping not false = decide vs eleven Nots
    wrapping not true = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not false = decide vs decide = not false). Joins
    Iff.symm with Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!false) = decide (0 = 1))))))))))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (not_congr wrapping: Not (0 = 1) <-> thirteen Nots around not false = decide
    vs 0 = 1 <-> twelve Nots around not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (false/true plus thirteen Nots wrapping not false = decide vs eleven Nots
    wrapping not true = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not false = decide vs decide = not false). Joins
    not_congr with
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff :
    Not (0 = 1) <->
      Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!false) = decide (0 = 1)))))))))))))) :=
  not_congr
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff

/-- Dual of canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (not_congr wrapping: Not (0 = 1) <-> twelve Nots around not true = decide
    vs 0 = 1 <-> eleven Nots around not true = decide). Dual of the last
    theorem
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff
    (true/false plus twelve Nots wrapping not true = decide vs thirteen Nots
    wrapping not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not true = decide vs decide = not true). Joins
    not_congr with
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff :
    Not (0 = 1) <->
      Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!true) = decide (0 = 1))))))))))))) :=
  not_congr
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff

/-- Dual of the last theorem via Decidable.not_iff_comm then Iff.symm. Dual of
    the prior unwrapped true wrapping (Not wrapping the not_iff_comm reverse
    twelve times vs eleven, because the last ..._not_iff has twelve Nots on
    the right so not_iff_comm lands with thirteen). Joins Iff.symm with
    Decidable.not_iff_comm.mp of the last theorem. consume/consume stays
    canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!true) = decide (0 = 1)))))))))))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> fourteen Nots around
    not false = decide vs Not (0 = 1) <-> thirteen Nots around
    not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (Not wrapping the not_iff_comm reverse thirteen times vs twelve, because
    false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not has thirteen
    Nots on the right so not_iff_comm lands with fourteen). Dual of the last
    theorem
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (false/true plus fourteen Nots wrapping not false = decide vs thirteen
    Nots wrapping not true = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not false = decide vs decide = not false). Joins
    Iff.symm with Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!false) = decide (0 = 1))))))))))))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (not_congr wrapping: Not (0 = 1) <-> fifteen Nots around not false = decide
    vs 0 = 1 <-> fourteen Nots around not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (false/true plus fifteen Nots wrapping not false = decide vs thirteen Nots
    wrapping not true = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not false = decide vs decide = not false). Joins
    not_congr with
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff :
    Not (0 = 1) <->
      Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!false) = decide (0 = 1)))))))))))))))) :=
  not_congr
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff

/-- Dual of canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (not_congr wrapping: Not (0 = 1) <-> fourteen Nots around not true = decide
    vs 0 = 1 <-> thirteen Nots around not true = decide). Dual of the last
    theorem
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff
    (true/false plus fourteen Nots wrapping not true = decide vs fifteen Nots
    wrapping not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not true = decide vs decide = not true). Joins
    not_congr with
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff :
    Not (0 = 1) <->
      Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!true) = decide (0 = 1))))))))))))))) :=
  not_congr
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff

-- Later reverse/not wrapping decide-eq-not theorems:
-- SystemsLean.LinearUseFailCanSeqConsumeDecideNotRevWrapTheorems
end SystemsLean.LinearUseFail

