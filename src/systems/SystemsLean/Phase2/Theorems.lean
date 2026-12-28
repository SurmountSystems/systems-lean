/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase2.Theorems
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.9, 3.16, 3.17, 3.18, 3.5, 3.57, 4.5, 6.4 items 5-6 and 26.
SKELETON honesty marker (unit walk; host elaborator package).
-/

import SystemsLean.Phase2.CompCertSequentialFaithfulness

namespace SystemsLean.Phase2.CompCertSequentialFaithfulness

theorem sequential_subset_named :
    sequentialSubsetNamed sequentialSubset = true := rfl

theorem unique_c_named : uniqueCNamed uniqueC = true := rfl

theorem faithfulness_statement_named :
    faithfulnessStatementNamed faithfulnessStatement = true := rfl

theorem phase2_compcert_sequential_faithfulness_contract_model_exists :
    phase2CompCertSequentialFaithfulnessContractModelExists = true := rfl

theorem phase2_compcert_sequential_faithfulness_emit_not_done :
    phase2CompCertSequentialFaithfulnessEmitDone = false := rfl

theorem phase2_compcert_sequential_faithfulness_finished_model_false :
    phase2CompCertSequentialFaithfulnessFinishedModel = false := rfl

theorem official_compcert_does_not_prove_threads :
    sequentialSubset.officialCompCertProvesThreads = false := rfl

theorem container_of_outside_fragment :
    sequentialSubset.containerOfInFragment = false := rfl

theorem inline_asm_outside_fragment :
    sequentialSubset.inlineAsmInFragment = false := rfl

theorem full_iso_c_not_isomorphism :
    uniqueC.fullIsoCIsomorphism = false := rfl

theorem refinement_not_claimed_done :
    faithfulnessStatement.refinementClaimedDone = false := rfl

def mashPhase2CompCertSequentialFaithfulnessEmitDone : Prop :=
  phase2CompCertSequentialFaithfulnessEmitDone = true

def mashPhase2CompCertSequentialFaithfulnessEmitDoneIsFalse : Prop :=
  mashPhase2CompCertSequentialFaithfulnessEmitDone -> False

theorem mash_phase2_compcert_sequential_faithfulness_emit_done_is_false :
    mashPhase2CompCertSequentialFaithfulnessEmitDoneIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashPhase2CompCertSequentialFaithfulnessFinishedModel : Prop :=
  phase2CompCertSequentialFaithfulnessFinishedModel = true

def mashPhase2CompCertSequentialFaithfulnessFinishedModelIsFalse : Prop :=
  mashPhase2CompCertSequentialFaithfulnessFinishedModel -> False

theorem mash_phase2_compcert_sequential_faithfulness_finished_model_is_false :
    mashPhase2CompCertSequentialFaithfulnessFinishedModelIsFalse := by
  intro h
  exact Bool.noConfusion h

end SystemsLean.Phase2.CompCertSequentialFaithfulness
