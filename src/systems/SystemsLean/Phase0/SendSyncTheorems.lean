/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.SendSyncTheorems
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.12, 6.4.
SKELETON honesty marker (unit walk; host elaborator package).
-/

import SystemsLean.Phase0.SendSync

namespace SystemsLean.Phase0.SendSync

theorem send_means_move : sendMeansMoveAcrossThreads = true := rfl

theorem sync_means_loan : syncMeansLoanAcrossThreads = true := rfl

theorem send_is_not_sync : sendIsSync = false := rfl

theorem send_sync_finished_model_false :
    sendSyncFinishedModel = false := rfl

def mashSendIsSync : Prop := sendIsSync = true

def mashSendIsSyncIsFalse : Prop := mashSendIsSync -> False

theorem mash_send_is_sync_is_false : mashSendIsSyncIsFalse := by
  intro h
  exact Bool.noConfusion h

end SystemsLean.Phase0.SendSync
