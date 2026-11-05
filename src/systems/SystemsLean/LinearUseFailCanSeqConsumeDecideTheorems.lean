/-
  SYSTEMS_LEAN_HOST partial -- LINEAR-USE-FAIL consume/consume
  decide-eq-not theorems (same namespace).
  Side: classic Lean elaborator under src/systems/ (not freestanding C).
  Long-file split from SystemsLean.LinearUseFailCanSeqConsumeTheorems:
  later consume/consume decide-eq-not theorems live here. Later
  reverse/not decide-eq-not theorems live in
  LinearUseFailCanSeqConsumeDecideNotTheorems. Earlier
  consume/consume decide-not theorems stay in
  LinearUseFailCanSeqConsumeTheorems. Earlier consume/consume decide,
  true_iff, and decide_eq family stay in LinearUseFailCanSeqConsume.
  canSeq iff, keep/consume duals, and keep-keep algebra stay in
  LinearUseFailCanSeq. onceUse, bind, illegalSeq, early
  canSeq_consume_consume_false, and illegalLinearUseFailReady_true
  stay in LinearUseFailTheorems. Same namespace
  SystemsLean.LinearUseFail. This helper imports
  LinearUseFailCanSeqConsumeTheorems (uses decide_not_eq_true_iff /
  decide_not_false_eq_iff / decide_not_true_iff).

  Spec (readable; proofs follow):
  - Later consume/consume decide-eq-not:
    canSeq_consume_consume_decide_eq_not_true_iff,
    canSeq_consume_consume_decide_eq_not_false_iff,
    canSeq_consume_consume_decide_eq_not_false_eq_iff,
    canSeq_consume_consume_decide_eq_not_true_eq_iff,
    canSeq_consume_consume_decide_eq_not_true_false_iff,
    canSeq_consume_consume_decide_eq_not_false_true_iff,
    canSeq_consume_consume_decide_eq_not_false_true_eq_iff,
    canSeq_consume_consume_decide_eq_not_true_false_eq_iff,
    canSeq_consume_consume_decide_eq_not_true_eq_false_iff,
    canSeq_consume_consume_decide_eq_not_false_eq_true_iff,
    canSeq_consume_consume_decide_eq_not_false_eq_true_eq_iff,
    canSeq_consume_consume_decide_eq_not_true_eq_false_eq_iff,
    canSeq_consume_consume_decide_eq_not_true_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_not_eq_eq_iff,
    canSeq_consume_consume_decide_eq_not_true_not_eq_eq_iff,
    canSeq_consume_consume_decide_eq_not_true_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_eq_not_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_eq_not_eq_eq_iff,
    canSeq_consume_consume_decide_eq_not_true_eq_not_eq_eq_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_symm_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_symm_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_eq_symm_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_eq_symm_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_symm_eq_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_symm_eq_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_symm_eq_symm_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_symm_eq_symm_iff,
    canSeq_consume_consume_decide_eq_not_true_ne_symm_symm_iff,
    canSeq_consume_consume_decide_eq_not_false_ne_symm_symm_iff.
    Later reverse/not decide-eq-not proofs:
    SystemsLean.LinearUseFailCanSeqConsumeDecideNotTheorems.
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
  theorem canSeq_consume_consume_decide_eq_not_true_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_false_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_true_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_true_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_false_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_eq_false_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_eq_true_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_eq_true_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_eq_false_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_not_eq_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_not_eq_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_eq_not_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_eq_not_eq_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_eq_not_eq_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_symm_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_symm_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_symm_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_symm_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_symm_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_symm_eq_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_symm_eq_symm_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_symm_eq_symm_iff,
  theorem canSeq_consume_consume_decide_eq_not_true_ne_symm_symm_iff,
  theorem canSeq_consume_consume_decide_eq_not_false_ne_symm_symm_iff,
  UNIT_SURFACE host surface.
  Module: SystemsLean.LinearUseFailCanSeqConsumeDecideTheorems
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

namespace SystemsLean.LinearUseFail

/-- consume then consume has decide (0 = 1) equal to not true iff
    Not (decide (0 = 1) equal to true). Dual of
    canSeq_consume_consume_decide_not_eq_true_iff (decide = not true
    vs not decide = true). Dual of
    canSeq_consume_consume_decide_not_eq_iff (Not (decide = true)
    vs decide = false). Joins Bool.eq_not (stdlib dual of Bool.not_eq)
    with canSeq_consume_consume_decide_not_eq_true_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_iff :
    decide (0 = 1) = (!true) <-> Not (decide (0 = 1) = true) :=
  Iff.trans
    (Iff.trans
      (Bool.eq_not (a := decide (0 = 1)) (b := true))
      (Iff.symm (Bool.not_eq (a := decide (0 = 1)) (b := true))))
    canSeq_consume_consume_decide_not_eq_true_iff

/-- consume then consume has decide (0 = 1) equal to not false iff
    Not (decide (0 = 1) equal to false). Dual of
    canSeq_consume_consume_decide_eq_not_true_iff (false side). Dual of
    canSeq_consume_consume_decide_not_false_eq_iff (decide = not false
    vs not decide = false). Joins Bool.eq_not (stdlib dual of Bool.not_eq)
    with canSeq_consume_consume_decide_not_false_eq_iff and
    Bool.ne_false_iff. consume/consume stays
    canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_iff :
    decide (0 = 1) = (!false) <-> Not (decide (0 = 1) = false) :=
  Iff.trans
    (Iff.trans
      (Bool.eq_not (a := decide (0 = 1)) (b := false))
      (Iff.symm (Bool.not_eq (a := decide (0 = 1)) (b := false))))
    (Iff.trans
      canSeq_consume_consume_decide_not_false_eq_iff
      (Iff.symm Bool.ne_false_iff))

/-- consume then consume has not false equal to decide (0 = 1) iff
    Not (decide (0 = 1) equal to false). Dual of
    canSeq_consume_consume_decide_eq_not_false_iff (swapped left:
    not false = decide vs decide = not false). Dual of
    canSeq_consume_consume_decide_eq_not_true_iff (false-side swapped
    vs true-side unswapped). Joins Eq.comm with
    canSeq_consume_consume_decide_eq_not_false_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_eq_iff :
    (!false) = decide (0 = 1) <-> Not (decide (0 = 1) = false) :=
  Iff.trans
    (Eq.comm (a := (!false)) (b := decide (0 = 1)))
    canSeq_consume_consume_decide_eq_not_false_iff

/-- consume then consume has not true equal to decide (0 = 1) iff
    Not (decide (0 = 1) equal to true). Dual of
    canSeq_consume_consume_decide_eq_not_true_iff (swapped left:
    not true = decide vs decide = not true). Dual of
    canSeq_consume_consume_decide_eq_not_false_eq_iff (true-side swapped
    vs false-side swapped). Joins Eq.comm with
    canSeq_consume_consume_decide_eq_not_true_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_eq_iff :
    (!true) = decide (0 = 1) <-> Not (decide (0 = 1) = true) :=
  Iff.trans
    (Eq.comm (a := (!true)) (b := decide (0 = 1)))
    canSeq_consume_consume_decide_eq_not_true_iff

/-- consume then consume has decide (0 = 1) equal to not true iff
    decide (0 = 1) equal to false. Dual of
    canSeq_consume_consume_decide_eq_not_true_iff (decide = false vs
    Not (decide = true)). Dual of
    canSeq_consume_consume_decide_not_eq_iff (decide = not true vs
    not decide = true). Dual of
    canSeq_consume_consume_decide_eq_not_true_eq_iff (unswapped left,
    false RHS vs swapped left, Not RHS). Joins
    canSeq_consume_consume_decide_eq_not_true_iff with Bool.eq_false_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_false_iff :
    decide (0 = 1) = (!true) <-> decide (0 = 1) = false :=
  Iff.trans
    canSeq_consume_consume_decide_eq_not_true_iff
    (Iff.symm Bool.eq_false_iff)

/-- consume then consume has decide (0 = 1) equal to not false iff
    decide (0 = 1) equal to true. Dual of
    canSeq_consume_consume_decide_eq_not_true_false_iff (false side). Dual of
    canSeq_consume_consume_decide_eq_not_false_iff (decide = true vs
    Not (decide = false)). Dual of
    canSeq_consume_consume_decide_eq_not_false_eq_iff (unswapped left,
    true RHS vs swapped left, Not RHS). Joins
    canSeq_consume_consume_decide_eq_not_false_iff with Bool.ne_false_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_true_iff :
    decide (0 = 1) = (!false) <-> decide (0 = 1) = true :=
  Iff.trans
    canSeq_consume_consume_decide_eq_not_false_iff
    Bool.ne_false_iff

/-- consume then consume has not false equal to decide (0 = 1) iff
    decide (0 = 1) equal to true. Dual of
    canSeq_consume_consume_decide_eq_not_false_true_iff (swapped left:
    not false = decide vs decide = not false). Dual of
    canSeq_consume_consume_decide_eq_not_true_false_iff (false-side swapped
    vs true-side unswapped). Dual of
    canSeq_consume_consume_decide_eq_not_false_eq_iff (true RHS vs
    Not (decide = false) RHS). Joins Eq.comm with
    canSeq_consume_consume_decide_eq_not_false_true_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_true_eq_iff :
    (!false) = decide (0 = 1) <-> decide (0 = 1) = true :=
  Iff.trans
    (Eq.comm (a := (!false)) (b := decide (0 = 1)))
    canSeq_consume_consume_decide_eq_not_false_true_iff

/-- consume then consume has not true equal to decide (0 = 1) iff
    decide (0 = 1) equal to false. Dual of
    canSeq_consume_consume_decide_eq_not_true_false_iff (swapped left:
    not true = decide vs decide = not true). Dual of
    canSeq_consume_consume_decide_eq_not_false_true_eq_iff (true-side
    swapped vs false-side swapped). Dual of
    canSeq_consume_consume_decide_eq_not_true_eq_iff (false RHS vs
    Not (decide = true) RHS). Joins Eq.comm with
    canSeq_consume_consume_decide_eq_not_true_false_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_false_eq_iff :
    (!true) = decide (0 = 1) <-> decide (0 = 1) = false :=
  Iff.trans
    (Eq.comm (a := (!true)) (b := decide (0 = 1)))
    canSeq_consume_consume_decide_eq_not_true_false_iff

/-- consume then consume has decide (0 = 1) equal to not true iff
    false equal to decide (0 = 1). Dual of
    canSeq_consume_consume_decide_eq_not_true_false_iff (swapped right:
    false = decide vs decide = false). Dual of
    canSeq_consume_consume_decide_eq_not_true_false_eq_iff (unswapped left,
    swapped right vs swapped left, unswapped right). Dual of
    canSeq_consume_consume_decide_eq_not_true_eq_iff (false = decide vs
    Not (decide = true)). Joins
    canSeq_consume_consume_decide_eq_not_true_false_iff with Eq.comm.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_eq_false_iff :
    decide (0 = 1) = (!true) <-> false = decide (0 = 1) :=
  Iff.trans
    canSeq_consume_consume_decide_eq_not_true_false_iff
    (Eq.comm (a := decide (0 = 1)) (b := false))

/-- consume then consume has decide (0 = 1) equal to not false iff
    true equal to decide (0 = 1). Dual of
    canSeq_consume_consume_decide_eq_not_true_eq_false_iff (false side). Dual of
    canSeq_consume_consume_decide_eq_not_false_true_iff (swapped right:
    true = decide vs decide = true). Dual of
    canSeq_consume_consume_decide_eq_not_false_true_eq_iff (unswapped left,
    swapped right vs swapped left, unswapped right). Dual of
    canSeq_consume_consume_decide_eq_not_false_eq_iff (true = decide vs
    Not (decide = false)). Joins
    canSeq_consume_consume_decide_eq_not_false_true_iff with Eq.comm.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_eq_true_iff :
    decide (0 = 1) = (!false) <-> true = decide (0 = 1) :=
  Iff.trans
    canSeq_consume_consume_decide_eq_not_false_true_iff
    (Eq.comm (a := decide (0 = 1)) (b := true))

/-- consume then consume has not false equal to decide (0 = 1) iff
    true equal to decide (0 = 1). Dual of
    canSeq_consume_consume_decide_eq_not_false_eq_true_iff (swapped left:
    not false = decide vs decide = not false). Dual of
    canSeq_consume_consume_decide_eq_not_false_true_eq_iff (true = decide vs
    decide = true). Dual of
    canSeq_consume_consume_decide_eq_not_true_eq_false_iff (false-side swapped
    both vs true-side unswapped left, swapped right). Joins Eq.comm with
    canSeq_consume_consume_decide_eq_not_false_eq_true_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_eq_true_eq_iff :
    (!false) = decide (0 = 1) <-> true = decide (0 = 1) :=
  Iff.trans
    (Eq.comm (a := (!false)) (b := decide (0 = 1)))
    canSeq_consume_consume_decide_eq_not_false_eq_true_iff

/-- consume then consume has not true equal to decide (0 = 1) iff
    false equal to decide (0 = 1). Dual of
    canSeq_consume_consume_decide_eq_not_false_eq_true_eq_iff (true/false
    swapped). Dual of
    canSeq_consume_consume_decide_eq_not_true_eq_false_iff (swapped left:
    not true = decide vs decide = not true). Dual of
    canSeq_consume_consume_decide_eq_not_true_false_eq_iff (false = decide vs
    decide = false). Joins Eq.comm with
    canSeq_consume_consume_decide_eq_not_true_eq_false_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_eq_false_eq_iff :
    (!true) = decide (0 = 1) <-> false = decide (0 = 1) :=
  Iff.trans
    (Eq.comm (a := (!true)) (b := decide (0 = 1)))
    canSeq_consume_consume_decide_eq_not_true_eq_false_iff

/-- consume then consume has decide (0 = 1) equal to not true iff
    not decide (0 = 1) equal to true. Dual of
    canSeq_consume_consume_decide_eq_not_true_false_iff (not decide =
    true vs decide = false). Dual of
    canSeq_consume_consume_decide_not_eq_iff (decide = not true vs
    not decide = true). Dual of
    canSeq_consume_consume_decide_eq_not_true_eq_false_eq_iff
    (unswapped left, not-eq RHS vs swapped left, false = decide RHS).
    Joins canSeq_consume_consume_decide_eq_not_true_false_iff with
    Iff.symm of canSeq_consume_consume_decide_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_not_eq_iff :
    decide (0 = 1) = (!true) <-> (!decide (0 = 1)) = true :=
  Iff.trans
    canSeq_consume_consume_decide_eq_not_true_false_iff
    (Iff.symm canSeq_consume_consume_decide_not_eq_iff)

/-- consume then consume has decide (0 = 1) equal to not false iff
    not decide (0 = 1) equal to false. Dual of
    canSeq_consume_consume_decide_eq_not_true_not_eq_iff (false side). Dual of
    canSeq_consume_consume_decide_eq_not_false_true_iff (not decide =
    false vs decide = true). Dual of
    canSeq_consume_consume_decide_not_false_eq_iff (decide = not false vs
    not decide = false). Joins canSeq_consume_consume_decide_eq_not_false_true_iff
    with Iff.symm of canSeq_consume_consume_decide_not_false_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_not_eq_iff :
    decide (0 = 1) = (!false) <-> (!decide (0 = 1)) = false :=
  Iff.trans
    canSeq_consume_consume_decide_eq_not_false_true_iff
    (Iff.symm canSeq_consume_consume_decide_not_false_eq_iff)

/-- consume then consume has not false equal to decide (0 = 1) iff
    not decide (0 = 1) equal to false. Dual of
    canSeq_consume_consume_decide_eq_not_false_not_eq_iff (swapped left:
    not false = decide vs decide = not false). Dual of
    canSeq_consume_consume_decide_eq_not_true_not_eq_iff (false-side swapped
    vs true-side unswapped). Dual of
    canSeq_consume_consume_decide_eq_not_false_true_eq_iff (not decide =
    false vs decide = true). Joins Eq.comm with
    canSeq_consume_consume_decide_eq_not_false_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_not_eq_eq_iff :
    (!false) = decide (0 = 1) <-> (!decide (0 = 1)) = false :=
  Iff.trans
    (Eq.comm (a := (!false)) (b := decide (0 = 1)))
    canSeq_consume_consume_decide_eq_not_false_not_eq_iff

/-- consume then consume has not true equal to decide (0 = 1) iff
    not decide (0 = 1) equal to true. Dual of
    canSeq_consume_consume_decide_eq_not_false_not_eq_eq_iff (true/false
    swapped). Dual of
    canSeq_consume_consume_decide_eq_not_true_not_eq_iff (swapped left:
    not true = decide vs decide = not true). Dual of
    canSeq_consume_consume_decide_eq_not_true_eq_false_eq_iff
    (not decide = true vs false = decide). Joins Eq.comm with
    canSeq_consume_consume_decide_eq_not_true_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_not_eq_eq_iff :
    (!true) = decide (0 = 1) <-> (!decide (0 = 1)) = true :=
  Iff.trans
    (Eq.comm (a := (!true)) (b := decide (0 = 1)))
    canSeq_consume_consume_decide_eq_not_true_not_eq_iff

/-- consume then consume has decide (0 = 1) equal to not true iff
    true equal to not decide (0 = 1). Dual of
    canSeq_consume_consume_decide_eq_not_true_not_eq_iff (swapped right:
    true = not decide vs not decide = true). Dual of
    canSeq_consume_consume_decide_eq_not_true_eq_false_iff (not decide
    swapped vs false = decide). Dual of
    canSeq_consume_consume_decide_eq_not_true_not_eq_eq_iff
    (unswapped left, swapped right vs swapped left, unswapped right).
    Joins canSeq_consume_consume_decide_eq_not_true_not_eq_iff with Eq.comm.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_eq_not_eq_iff :
    decide (0 = 1) = (!true) <-> true = (!decide (0 = 1)) :=
  Iff.trans
    canSeq_consume_consume_decide_eq_not_true_not_eq_iff
    (Eq.comm (a := (!decide (0 = 1))) (b := true))

/-- consume then consume has decide (0 = 1) equal to not false iff
    false equal to not decide (0 = 1). Dual of
    canSeq_consume_consume_decide_eq_not_true_eq_not_eq_iff (false side). Dual of
    canSeq_consume_consume_decide_eq_not_false_not_eq_iff (swapped right:
    false = not decide vs not decide = false). Dual of
    canSeq_consume_consume_decide_eq_not_false_not_eq_eq_iff
    (unswapped left, swapped right vs swapped left, unswapped right).
    Joins canSeq_consume_consume_decide_eq_not_false_not_eq_iff with Eq.comm.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_eq_not_eq_iff :
    decide (0 = 1) = (!false) <-> false = (!decide (0 = 1)) :=
  Iff.trans
    canSeq_consume_consume_decide_eq_not_false_not_eq_iff
    (Eq.comm (a := (!decide (0 = 1))) (b := false))

/-- consume then consume has not false equal to decide (0 = 1) iff
    false equal to not decide (0 = 1). Dual of
    canSeq_consume_consume_decide_eq_not_false_eq_not_eq_iff (swapped left:
    not false = decide vs decide = not false). Dual of
    canSeq_consume_consume_decide_eq_not_false_not_eq_eq_iff (false =
    not decide vs not decide = false). Dual of
    canSeq_consume_consume_decide_eq_not_true_eq_not_eq_iff
    (false-side swapped vs true-side unswapped). Joins Eq.comm with
    canSeq_consume_consume_decide_eq_not_false_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_eq_not_eq_eq_iff :
    (!false) = decide (0 = 1) <-> false = (!decide (0 = 1)) :=
  Iff.trans
    (Eq.comm (a := (!false)) (b := decide (0 = 1)))
    canSeq_consume_consume_decide_eq_not_false_eq_not_eq_iff

/-- consume then consume has not true equal to decide (0 = 1) iff
    true equal to not decide (0 = 1). Dual of
    canSeq_consume_consume_decide_eq_not_false_eq_not_eq_eq_iff (true/false
    swapped). Dual of
    canSeq_consume_consume_decide_eq_not_true_eq_not_eq_iff (swapped left:
    not true = decide vs decide = not true). Dual of
    canSeq_consume_consume_decide_eq_not_true_not_eq_eq_iff (true =
    not decide vs not decide = true). Joins Eq.comm with
    canSeq_consume_consume_decide_eq_not_true_eq_not_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_eq_not_eq_eq_iff :
    (!true) = decide (0 = 1) <-> true = (!decide (0 = 1)) :=
  Iff.trans
    (Eq.comm (a := (!true)) (b := decide (0 = 1)))
    canSeq_consume_consume_decide_eq_not_true_eq_not_eq_iff

/-- consume then consume has decide (0 = 1) equal to not true iff
    Not (0 = 1). Dual of
    canSeq_consume_consume_decide_eq_not_true_eq_not_eq_eq_iff (Not (0 = 1)
    vs true = not decide, after the eq_not_eq pairing closed). Dual of
    canSeq_consume_consume_decide_not_true_iff (decide = not true vs
    not decide = true). Dual of
    canSeq_consume_consume_decide_eq_not_true_iff (Not (0 = 1) vs
    Not (decide = true)). Joins
    canSeq_consume_consume_decide_eq_not_true_not_eq_iff with
    canSeq_consume_consume_decide_not_true_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_iff :
    decide (0 = 1) = (!true) <-> Not (0 = 1) :=
  Iff.trans
    canSeq_consume_consume_decide_eq_not_true_not_eq_iff
    canSeq_consume_consume_decide_not_true_iff

/-- consume then consume has decide (0 = 1) equal to not false iff
    0 = 1. Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_iff (false side). Dual of
    canSeq_consume_consume_decide_not_false_iff (decide = not false vs
    not decide = false). Dual of
    canSeq_consume_consume_decide_eq_not_false_iff (0 = 1 vs
    Not (decide = false)). Joins
    canSeq_consume_consume_decide_eq_not_false_not_eq_iff with
    canSeq_consume_consume_decide_not_false_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_iff :
    decide (0 = 1) = (!false) <-> 0 = 1 :=
  Iff.trans
    canSeq_consume_consume_decide_eq_not_false_not_eq_iff
    canSeq_consume_consume_decide_not_false_iff

/-- consume then consume has not false equal to decide (0 = 1) iff
    0 = 1. Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_iff (swapped left:
    not false = decide vs decide = not false). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_iff (false-side swapped
    vs true-side unswapped). Dual of
    canSeq_consume_consume_decide_eq_not_false_not_eq_eq_iff (0 = 1 vs
    not decide = false). Joins Eq.comm with
    canSeq_consume_consume_decide_eq_not_false_ne_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_iff :
    (!false) = decide (0 = 1) <-> 0 = 1 :=
  Iff.trans
    (Eq.comm (a := (!false)) (b := decide (0 = 1)))
    canSeq_consume_consume_decide_eq_not_false_ne_iff

/-- consume then consume has not true equal to decide (0 = 1) iff
    Not (0 = 1). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_iff (swapped left:
    not true = decide vs decide = not true). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_iff (true/false
    swapped). Dual of
    canSeq_consume_consume_decide_eq_not_true_not_eq_eq_iff (Not (0 = 1)
    vs not decide = true). Joins Eq.comm with
    canSeq_consume_consume_decide_eq_not_true_ne_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_iff :
    (!true) = decide (0 = 1) <-> Not (0 = 1) :=
  Iff.trans
    (Eq.comm (a := (!true)) (b := decide (0 = 1)))
    canSeq_consume_consume_decide_eq_not_true_ne_iff

/-- consume then consume has decide (0 = 1) equal to not true iff
    Not (1 = 0). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_iff (Not (1 = 0) vs
    Not (0 = 1), after the ne swap-left pairing closed). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_iff (unswapped left,
    Nat-comm RHS vs swapped left, unswapped Nat). Dual of
    canSeq_consume_consume_decide_eq_not_true_eq_not_eq_iff (Not (1 = 0)
    vs true = not decide). Joins
    canSeq_consume_consume_decide_eq_not_true_ne_iff with not_congr
    Eq.comm. consume/consume stays canSeq_consume_consume_false.
    LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_symm_iff :
    decide (0 = 1) = (!true) <-> Not (1 = 0) :=
  Iff.trans
    canSeq_consume_consume_decide_eq_not_true_ne_iff
    (not_congr (Eq.comm (a := 0) (b := 1)))

/-- consume then consume has decide (0 = 1) equal to not false iff
    1 = 0. Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_iff (1 = 0 vs
    0 = 1, after the ne swap-left pairing closed). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_symm_iff (false/true
    swapped; 1 = 0 vs Not (1 = 0)). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_iff (unswapped left,
    Nat-comm RHS vs swapped left, unswapped Nat). Dual of
    canSeq_consume_consume_decide_eq_not_false_eq_not_eq_iff (1 = 0 vs
    false = not decide). Joins
    canSeq_consume_consume_decide_eq_not_false_ne_iff with Eq.comm.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_symm_iff :
    decide (0 = 1) = (!false) <-> 1 = 0 :=
  Iff.trans
    canSeq_consume_consume_decide_eq_not_false_ne_iff
    (Eq.comm (a := 0) (b := 1))

/-- consume then consume has Not (0 = 1) iff not true equal to
    decide (0 = 1). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_iff (Iff.symm:
    Not (0 = 1) <-> not true = decide vs not true = decide <->
    Not (0 = 1)). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_symm_iff (Iff reverse
    of swapped-left vs Nat-comm RHS of unswapped left). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_iff (true/false
    swapped; Iff reverse vs unreversed swapped-left false). Joins
    Iff.symm with
    canSeq_consume_consume_decide_eq_not_true_ne_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_eq_symm_iff :
    Not (0 = 1) <-> (!true) = decide (0 = 1) :=
  Iff.symm canSeq_consume_consume_decide_eq_not_true_ne_eq_iff

/-- consume then consume has 0 = 1 iff not false equal to
    decide (0 = 1). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_iff (Iff.symm:
    0 = 1 <-> not false = decide vs not false = decide <->
    0 = 1). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_symm_iff (Iff reverse
    of swapped-left vs Nat-comm RHS of unswapped left). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_symm_iff (true/false
    swapped; Iff reverse vs unreversed swapped-left true). Joins
    Iff.symm with
    canSeq_consume_consume_decide_eq_not_false_ne_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_eq_symm_iff :
    0 = 1 <-> (!false) = decide (0 = 1) :=
  Iff.symm canSeq_consume_consume_decide_eq_not_false_ne_eq_iff

/-- consume then consume has not true equal to decide (0 = 1) iff
    Not (1 = 0). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_iff (Not (1 = 0) vs
    Not (0 = 1), after the Iff.symm pairing of swapped-left closed). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_symm_iff (swapped left,
    Nat-comm RHS vs unswapped left, Nat-comm RHS). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_symm_iff (unreversed
    swapped-left Nat-comm vs Iff reverse of swapped-left unswapped Nat).
    Joins canSeq_consume_consume_decide_eq_not_true_ne_eq_iff with
    not_congr Eq.comm. consume/consume stays
    canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_symm_eq_iff :
    (!true) = decide (0 = 1) <-> Not (1 = 0) :=
  Iff.trans
    canSeq_consume_consume_decide_eq_not_true_ne_eq_iff
    (not_congr (Eq.comm (a := 0) (b := 1)))

/-- consume then consume has not false equal to decide (0 = 1) iff
    1 = 0. Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_iff (1 = 0 vs
    0 = 1, after the Iff.symm pairing of swapped-left closed). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_symm_eq_iff (false/true
    swapped; 1 = 0 vs Not (1 = 0)). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_symm_iff (swapped left,
    Nat-comm RHS vs unswapped left, Nat-comm RHS). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_symm_iff (unreversed
    swapped-left Nat-comm vs Iff reverse of swapped-left unswapped Nat).
    Joins canSeq_consume_consume_decide_eq_not_false_ne_eq_iff with
    Eq.comm. consume/consume stays
    canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_symm_eq_iff :
    (!false) = decide (0 = 1) <-> 1 = 0 :=
  Iff.trans
    canSeq_consume_consume_decide_eq_not_false_ne_eq_iff
    (Eq.comm (a := 0) (b := 1))

/-- consume then consume has Not (1 = 0) iff not true equal to
    decide (0 = 1). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_symm_eq_iff (Iff.symm:
    Not (1 = 0) <-> not true = decide vs not true = decide <->
    Not (1 = 0)). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_eq_symm_iff (Not (1 = 0)
    vs Not (0 = 1), after the swapped-left Nat-comm pairing closed). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_symm_eq_iff (true/false
    swapped; Iff reverse vs unreversed swapped-left Nat-comm false). Joins
    Iff.symm with
    canSeq_consume_consume_decide_eq_not_true_ne_symm_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_symm_eq_symm_iff :
    Not (1 = 0) <-> (!true) = decide (0 = 1) :=
  Iff.symm canSeq_consume_consume_decide_eq_not_true_ne_symm_eq_iff

/-- consume then consume has 1 = 0 iff not false equal to
    decide (0 = 1). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_symm_eq_iff (Iff.symm:
    1 = 0 <-> not false = decide vs not false = decide <->
    1 = 0). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_eq_symm_iff (1 = 0
    vs 0 = 1, after the swapped-left Nat-comm pairing closed). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_symm_eq_symm_iff (true/false
    swapped; Iff reverse vs unreversed swapped-left Nat-comm true). Joins
    Iff.symm with
    canSeq_consume_consume_decide_eq_not_false_ne_symm_eq_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_symm_eq_symm_iff :
    1 = 0 <-> (!false) = decide (0 = 1) :=
  Iff.symm canSeq_consume_consume_decide_eq_not_false_ne_symm_eq_iff

/-- consume then consume has Not (1 = 0) iff decide (0 = 1) equal to
    not true. Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_symm_iff (Iff.symm:
    Not (1 = 0) <-> decide = not true vs decide = not true <->
    Not (1 = 0)). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_symm_eq_symm_iff
    (unswapped left vs swapped left, after the swapped-left Nat-comm
    Iff reverse pairing closed). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_symm_eq_symm_iff
    (true-side unswapped Iff reverse vs false-side swapped Iff reverse).
    Joins Iff.symm with
    canSeq_consume_consume_decide_eq_not_true_ne_symm_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_true_ne_symm_symm_iff :
    Not (1 = 0) <-> decide (0 = 1) = (!true) :=
  Iff.symm canSeq_consume_consume_decide_eq_not_true_ne_symm_iff

/-- consume then consume has 1 = 0 iff decide (0 = 1) equal to
    not false. Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_symm_iff (Iff.symm:
    1 = 0 <-> decide = not false vs decide = not false <->
    1 = 0). Dual of
    canSeq_consume_consume_decide_eq_not_false_ne_symm_eq_symm_iff
    (unswapped left vs swapped left, after the swapped-left Nat-comm
    Iff reverse pairing closed). Dual of
    canSeq_consume_consume_decide_eq_not_true_ne_symm_symm_iff (true/false
    swapped; Iff reverse vs unreversed unswapped-left Nat-comm true).
    Joins Iff.symm with
    canSeq_consume_consume_decide_eq_not_false_ne_symm_iff.
    consume/consume stays canSeq_consume_consume_false. LINEAR-USE-FAIL. -/
theorem canSeq_consume_consume_decide_eq_not_false_ne_symm_symm_iff :
    1 = 0 <-> decide (0 = 1) = (!false) :=
  Iff.symm canSeq_consume_consume_decide_eq_not_false_ne_symm_iff

-- Later reverse/not decide-eq-not theorems:
-- SystemsLean.LinearUseFailCanSeqConsumeDecideNotTheorems
-- Later reverse/not wrapping decide-eq-not theorems:
-- SystemsLean.LinearUseFailCanSeqConsumeDecideNotRevTheorems
end SystemsLean.LinearUseFail
