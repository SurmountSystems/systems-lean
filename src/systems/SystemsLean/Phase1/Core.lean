/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase1.Core
UNIT_SURFACE host surface. Not freestanding emit. EDGE-RUNTIME.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.11, 3.26, 3.30, 3.31, 3.5, 3.57, 4.5, 6.4 items 5-6, 10, 18, and 26.
SKELETON honesty marker (unit walk; host elaborator package).
-/

import SystemsLean.Phase1.HostedLinuxLibcEmit
import SystemsLean.Phase1.Theorems

namespace SystemsLean.Phase1.Core

def phase1HostedLinuxLibcEmitContractModelExists : Bool :=
  SystemsLean.Phase1.HostedLinuxLibcEmit.phase1HostedLinuxLibcEmitContractModelExists

def phase1HostedLinuxLibcEmitDone : Bool :=
  SystemsLean.Phase1.HostedLinuxLibcEmit.phase1HostedLinuxLibcEmitDone

def phase1FinishedModel : Bool :=
  SystemsLean.Phase1.HostedLinuxLibcEmit.phase1FinishedModel

theorem phase1_hosted_linux_libc_emit_contract_model_exists :
    phase1HostedLinuxLibcEmitContractModelExists = true := rfl

theorem phase1_hosted_linux_libc_emit_not_done :
    phase1HostedLinuxLibcEmitDone = false := rfl

theorem phase1_finished_model_false :
    phase1FinishedModel = false := rfl

end SystemsLean.Phase1.Core
