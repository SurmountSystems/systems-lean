/-
  SYSTEMS_LEAN_HOST partial -- LINEAR-USE-FAIL consume/consume
  later reverse/not wrapping decide-eq-not theorems (same namespace).
  Side: classic Lean elaborator under src/systems/ (not freestanding C).
  Long-file split from SystemsLean.LinearUseFailCanSeqConsumeDecideNotRevTheorems:
  later reverse/not wrapping decide-eq-not theorems live here. Earlier
  reverse/not wrapping decide-eq-not theorems stay in
  LinearUseFailCanSeqConsumeDecideNotRevTheorems. Earlier reverse/not
  decide-eq-not theorems stay in LinearUseFailCanSeqConsumeDecideNotTheorems.
  Earlier consume/consume decide-eq-not theorems stay in
  LinearUseFailCanSeqConsumeDecideTheorems. Earlier consume/consume
  decide-not theorems stay in LinearUseFailCanSeqConsumeTheorems.
  Earlier consume/consume decide, true_iff, and decide_eq family stay
  in LinearUseFailCanSeqConsume. canSeq iff, keep/consume duals, and
  keep-keep algebra stay in LinearUseFailCanSeq. onceUse, bind,
  illegalSeq, early canSeq_consume_consume_false, and
  illegalLinearUseFailReady_true stay in LinearUseFailTheorems.
  Same namespace SystemsLean.LinearUseFail. This helper imports
  LinearUseFailCanSeqConsumeDecideNotRevTheorems (uses earlier wrapping
  as premises).

  Spec (readable; proofs follow):
  - Later consume/consume reverse/not wrapping decide-eq-not:
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff.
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
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff,
  UNIT_SURFACE host surface.
  Module: SystemsLean.LinearUseFailCanSeqConsumeDecideNotRevWrapTheorems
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
import SystemsLean.LinearUseFailCanSeqConsumeDecideNotRevTheorems

namespace SystemsLean.LinearUseFail

/-- Dual of the last theorem via Decidable.not_iff_comm then Iff.symm. Dual of
    the prior unwrapped true wrapping (Not wrapping the not_iff_comm reverse
    fourteen times vs thirteen, because the last ..._not_iff has fourteen Nots
    on the right so not_iff_comm lands with fifteen). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (true/false plus fifteen Nots wrapping not true = decide vs fourteen Nots
    wrapping not false = decide). Joins Iff.symm with
    Decidable.not_iff_comm.mp of the last theorem. consume/consume stays
    canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!true) = decide (0 = 1)))))))))))))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> sixteen Nots around
    not false = decide vs Not (0 = 1) <-> fifteen Nots around
    not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (Not wrapping the not_iff_comm reverse fifteen times vs fourteen, because
    false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not has
    fifteen Nots on the right so not_iff_comm lands with sixteen). Dual of
    the last theorem
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (false/true plus sixteen Nots wrapping not false = decide vs fifteen
    Nots wrapping not true = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not false = decide vs decide = not false). Joins
    Iff.symm with Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!false) = decide (0 = 1))))))))))))))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (not_congr wrapping: Not (0 = 1) <-> seventeen Nots around not false = decide
    vs 0 = 1 <-> sixteen Nots around not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (false/true plus seventeen Nots wrapping not false = decide vs fifteen Nots
    wrapping not true = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not false = decide vs decide = not false). Joins
    not_congr with
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff :
    Not (0 = 1) <->
      Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!false) = decide (0 = 1)))))))))))))))))) :=
  not_congr
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff

/-- Dual of canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (not_congr wrapping: Not (0 = 1) <-> sixteen Nots around not true = decide
    vs 0 = 1 <-> fifteen Nots around not true = decide). Dual of the last
    theorem
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff
    (true/false plus sixteen Nots wrapping not true = decide vs seventeen Nots
    wrapping not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not true = decide vs decide = not true). Joins
    not_congr with
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff :
    Not (0 = 1) <->
      Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!true) = decide (0 = 1))))))))))))))))) :=
  not_congr
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff

/-- Dual of the last theorem via Decidable.not_iff_comm then Iff.symm. Dual of
    the prior unwrapped true wrapping (Not wrapping the not_iff_comm reverse
    sixteen times vs fifteen, because the last ..._not_iff has sixteen Nots
    on the right so not_iff_comm lands with seventeen). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (true/false plus seventeen Nots wrapping not true = decide vs sixteen
    Nots wrapping not false = decide). Joins Iff.symm with
    Decidable.not_iff_comm.mp of the last theorem. consume/consume stays
    canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!true) = decide (0 = 1)))))))))))))))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> eighteen Nots around
    not false = decide vs Not (0 = 1) <-> seventeen Nots around
    not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (Not wrapping the not_iff_comm reverse seventeen times vs sixteen, because
    false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not
    has seventeen Nots on the right so not_iff_comm lands with eighteen). Dual of
    the last theorem
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (false/true plus eighteen Nots wrapping not false = decide vs seventeen
    Nots wrapping not true = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not false = decide vs decide = not false). Joins
    Iff.symm with Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!false) = decide (0 = 1))))))))))))))))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (not_congr wrapping: Not (0 = 1) <-> nineteen Nots around not false = decide
    vs 0 = 1 <-> eighteen Nots around not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (false/true plus nineteen Nots wrapping not false = decide vs seventeen Nots
    wrapping not true = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not false = decide vs decide = not false). Joins
    not_congr with
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff :
    Not (0 = 1) <->
      Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!false) = decide (0 = 1)))))))))))))))))))) :=
  not_congr
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff

/-- Dual of canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (not_congr wrapping: Not (0 = 1) <-> eighteen Nots around not true = decide
    vs 0 = 1 <-> seventeen Nots around not true = decide). Dual of the last
    theorem
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff
    (true/false plus eighteen Nots wrapping not true = decide vs nineteen Nots
    wrapping not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not true = decide vs decide = not true). Joins
    not_congr with
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff :
    Not (0 = 1) <->
      Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!true) = decide (0 = 1))))))))))))))))))) :=
  not_congr
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff

/-- Dual of the last theorem via Decidable.not_iff_comm then Iff.symm. Dual of
    the prior unwrapped true wrapping (Not wrapping the not_iff_comm reverse
    eighteen times vs seventeen, because the last ..._not_iff has eighteen Nots
    on the right so not_iff_comm lands with nineteen). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (true/false plus nineteen Nots wrapping not true = decide vs eighteen
    Nots wrapping not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not true = decide vs decide = not true). Joins Iff.symm with
    Decidable.not_iff_comm.mp of the last theorem. consume/consume stays
    canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!true) = decide (0 = 1)))))))))))))))))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> twenty Nots around
    not false = decide vs Not (0 = 1) <-> nineteen Nots around
    not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (Not wrapping the not_iff_comm reverse nineteen times vs eighteen, because
    false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not
    has nineteen Nots on the right so not_iff_comm lands with twenty). Dual of
    the last theorem
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (false/true plus twenty Nots wrapping not false = decide vs nineteen
    Nots wrapping not true = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not false = decide vs decide = not false). Joins
    Iff.symm with Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!false) = decide (0 = 1))))))))))))))))))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (not_congr wrapping: Not (0 = 1) <-> twenty-one Nots around not false = decide
    vs 0 = 1 <-> twenty Nots around not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (false/true plus twenty-one Nots wrapping not false = decide vs nineteen Nots
    wrapping not true = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not false = decide vs decide = not false). Joins
    not_congr with
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff :
    Not (0 = 1) <->
      Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!false) = decide (0 = 1)))))))))))))))))))))) :=
  not_congr
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff

/-- Dual of canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (not_congr wrapping: Not (0 = 1) <-> twenty Nots around not true = decide
    vs 0 = 1 <-> nineteen Nots around not true = decide). Dual of the last
    theorem
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff
    (true/false plus twenty Nots wrapping not true = decide vs twenty-one Nots
    wrapping not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not true = decide vs decide = not true). Joins
    not_congr with
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff :
    Not (0 = 1) <->
      Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!true) = decide (0 = 1))))))))))))))))))))) :=
  not_congr
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff

/-- Dual of the last theorem via Decidable.not_iff_comm then Iff.symm. Dual of
    the prior unwrapped true wrapping (Not wrapping the not_iff_comm reverse
    twenty times vs nineteen, because the last ..._not_iff has twenty Nots
    on the right so not_iff_comm lands with twenty-one). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (true/false plus twenty-one Nots wrapping not true = decide vs twenty
    Nots wrapping not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not true = decide vs decide = not true). Joins Iff.symm with
    Decidable.not_iff_comm.mp of the last theorem. consume/consume stays
    canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!true) = decide (0 = 1)))))))))))))))))))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> twenty-two Nots around
    not false = decide vs Not (0 = 1) <-> twenty-one Nots around
    not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (Not wrapping the not_iff_comm reverse twenty-one times vs twenty, because
    false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not
    has twenty-one Nots on the right so not_iff_comm lands with twenty-two). Dual of
    the last theorem
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (false/true plus twenty-two Nots wrapping not false = decide vs twenty-one
    Nots wrapping not true = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not false = decide vs decide = not false). Joins
    Iff.symm with Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!false) = decide (0 = 1))))))))))))))))))))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (not_congr wrapping: Not (0 = 1) <-> twenty-three Nots around not false = decide
    vs 0 = 1 <-> twenty-two Nots around not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (false/true plus twenty-three Nots wrapping not false = decide vs twenty-one Nots
    wrapping not true = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not false = decide vs decide = not false). Joins
    not_congr with
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff :
    Not (0 = 1) <->
      Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!false) = decide (0 = 1)))))))))))))))))))))))) :=
  not_congr
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff

/-- Dual of canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (not_congr wrapping: Not (0 = 1) <-> twenty-two Nots around not true = decide
    vs 0 = 1 <-> twenty-one Nots around not true = decide). Dual of the last
    theorem
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff
    (true/false plus twenty-two Nots wrapping not true = decide vs twenty-three Nots
    wrapping not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not true = decide vs decide = not true). Joins
    not_congr with
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff :
    Not (0 = 1) <->
      Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!true) = decide (0 = 1))))))))))))))))))))))) :=
  not_congr
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff

/-- Dual of the last theorem via Decidable.not_iff_comm then Iff.symm. Dual of
    the prior unwrapped true wrapping (Not wrapping the not_iff_comm reverse
    twenty-two times vs twenty-one, because the last ..._not_iff has twenty-two Nots
    on the right so not_iff_comm lands with twenty-three). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (true/false plus twenty-three Nots wrapping not true = decide vs twenty-two
    Nots wrapping not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not true = decide vs decide = not true). Joins Iff.symm with
    Decidable.not_iff_comm.mp of the last theorem. consume/consume stays
    canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!true) = decide (0 = 1)))))))))))))))))))))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff)

/-- Dual of canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff
    (Decidable.not_iff_comm then Iff.symm: 0 = 1 <-> twenty-four Nots around
    not false = decide vs Not (0 = 1) <-> twenty-three Nots around
    not false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (Not wrapping the not_iff_comm reverse twenty-three times vs twenty-two, because
    false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not
    has twenty-three Nots on the right so not_iff_comm lands with twenty-four). Dual of
    the last theorem
    canSeq_consume_consume_decide_eq_not_true_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff
    (false/true plus twenty-four Nots wrapping not false = decide vs twenty-three
    Nots wrapping not true = decide). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_rev_not_eq_not_eq_not_eq_not_eq_iff
    (swapped left: not false = decide vs decide = not false). Joins
    Iff.symm with Decidable.not_iff_comm.mp of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_iff :
    0 = 1 <-> Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not (Not ((!false) = decide (0 = 1))))))))))))))))))))))))) :=
  Iff.symm (Decidable.not_iff_comm.mp
    canSeq_consume_consume_decide_eq_not_false_ne_eq_rev_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_eq_not_iff)

end SystemsLean.LinearUseFail

