/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.MaybeUninitTheorems
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.11, 3.53, 6.4.
SKELETON honesty marker (unit walk; host elaborator package).
-/

import SystemsLean.Phase0.MaybeUninit

namespace SystemsLean.Phase0.MaybeUninit

theorem read_init_ok : readOwnedOk initCell = true := rfl

theorem read_owned_ok_of_state_init (c : MaybeUninit)
    (h : c.state = InitState.init) : readOwnedOk c = true := by
  unfold readOwnedOk
  rw [h]

theorem read_owned_not_ok_of_state_uninit (c : MaybeUninit)
    (h : c.state = InitState.uninit) : readOwnedOk c = false := by
  unfold readOwnedOk
  rw [h]

theorem read_uninit_reject : readOwnedOk uninitCell = false := rfl

theorem uninit_read_accepted_false : uninitReadAccepted = false := rfl

theorem maybe_uninit_finished_model_false :
    maybeUninitFinishedModel = false := rfl

def mashUninitRead : Prop := uninitReadAccepted = true

def mashUninitReadIsFalse : Prop := mashUninitRead -> False

theorem mash_uninit_read_is_false : mashUninitReadIsFalse := by
  intro h
  exact Bool.noConfusion h

end SystemsLean.Phase0.MaybeUninit
