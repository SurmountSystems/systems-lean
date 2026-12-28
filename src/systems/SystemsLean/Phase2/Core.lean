/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase2.Core
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.9, 3.16, 3.17, 3.18, 3.5, 3.57, 4.5, 6.4 items 5-6 and 26.
SKELETON honesty marker (unit walk; host elaborator package).
-/

import SystemsLean.Phase2.CompCertSequentialFaithfulness
import SystemsLean.Phase2.Theorems

namespace SystemsLean.Phase2.Core

def phase2CompCertSequentialFaithfulnessContractModelExists : Bool :=
  SystemsLean.Phase2.CompCertSequentialFaithfulness.phase2CompCertSequentialFaithfulnessContractModelExists

def phase2CompCertSequentialFaithfulnessEmitDone : Bool :=
  SystemsLean.Phase2.CompCertSequentialFaithfulness.phase2CompCertSequentialFaithfulnessEmitDone

def phase2CompCertSequentialFaithfulnessFinishedModel : Bool :=
  SystemsLean.Phase2.CompCertSequentialFaithfulness.phase2CompCertSequentialFaithfulnessFinishedModel

theorem phase2_compcert_sequential_faithfulness_contract_model_exists :
    phase2CompCertSequentialFaithfulnessContractModelExists = true := rfl

theorem phase2_compcert_sequential_faithfulness_emit_not_done :
    phase2CompCertSequentialFaithfulnessEmitDone = false := rfl

theorem phase2_compcert_sequential_faithfulness_finished_model_false :
    phase2CompCertSequentialFaithfulnessFinishedModel = false := rfl

end SystemsLean.Phase2.Core
