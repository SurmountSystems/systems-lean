/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase1.Theorems
UNIT_SURFACE host surface. Not freestanding emit. EDGE-RUNTIME.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.11, 3.26, 3.30, 3.31, 3.5, 3.57, 4.5, 6.4 items 5-6, 10, 18, and 26.
SKELETON honesty marker (unit walk; host elaborator package).
-/

import SystemsLean.Phase1.HostedLinuxLibcEmit

namespace SystemsLean.Phase1.HostedLinuxLibcEmit

theorem unique_c_emit_face_named :
    uniqueCEmitFaceNamed uniqueCEmitFace = true := rfl

theorem allocate_free_pairing_named :
    allocateFreePairingNamed allocateFreePairing = true := rfl

theorem hosted_linux_libc_tcb_face_named :
    hostedLinuxLibcTcbFaceNamed hostedLinuxLibcTcbFace = true := rfl

theorem this_module_is_not_the_emit :
    namesThisModuleIsNotTheEmit hostedLinuxLibcEmitContract = true := rfl

theorem malloc_holds_as_unique_block :
    mallocHoldsAsUniqueBlock = true := rfl

theorem phase1_hosted_linux_libc_emit_contract_model_exists :
    phase1HostedLinuxLibcEmitContractModelExists = true := rfl

theorem phase1_hosted_linux_libc_emit_not_done :
    phase1HostedLinuxLibcEmitDone = false := rfl

theorem phase1_finished_model_false :
    phase1FinishedModel = false := rfl

theorem unique_c_emit_face_not_dest_c :
    uniqueCEmitFace.thisFaceIsDestC = false := rfl

theorem glibc_malloc_not_proved :
    allocateFreePairing.glibcMallocProved = false := rfl

theorem tcb_does_not_replace_freestanding_wire :
    hostedLinuxLibcTcbFace.replacesFreestandingWire = false := rfl

def mashPhase1HostedLinuxLibcEmitDone : Prop :=
  phase1HostedLinuxLibcEmitDone = true

def mashPhase1HostedLinuxLibcEmitDoneIsFalse : Prop :=
  mashPhase1HostedLinuxLibcEmitDone -> False

theorem mash_phase1_hosted_linux_libc_emit_done_is_false :
    mashPhase1HostedLinuxLibcEmitDoneIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashPhase1FinishedModel : Prop :=
  phase1FinishedModel = true

def mashPhase1FinishedModelIsFalse : Prop :=
  mashPhase1FinishedModel -> False

theorem mash_phase1_finished_model_is_false :
    mashPhase1FinishedModelIsFalse := by
  intro h
  exact Bool.noConfusion h

end SystemsLean.Phase1.HostedLinuxLibcEmit
