/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.Core
UNIT_SURFACE host surface. Not freestanding emit. linear resource.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.11, 3.12, 3.13, 3.5, 3.49, 3.57, 4.5, 6.4 items 5-6 and 14.
SKELETON honesty marker (unit walk; host elaborator package).
-/

import SystemsLean.Phase0.LockToken
import SystemsLean.Phase0.LockTokenTheorems
import SystemsLean.Phase0.UniqueBlock
import SystemsLean.Phase0.UniqueBlockTheorems
import SystemsLean.Phase0.Loan
import SystemsLean.Phase0.LoanTheorems
import SystemsLean.Phase0.MaybeUninit
import SystemsLean.Phase0.MaybeUninitTheorems
import SystemsLean.Phase0.SendSync
import SystemsLean.Phase0.SendSyncTheorems
import SystemsLean.Phase0.LinkFace
import SystemsLean.Phase0.LinkFaceTheorems
import SystemsLean.Phase0.SafeMem
import SystemsLean.Phase0.SafeThr
import SystemsLean.Phase0.SafeLayout
import SystemsLean.Phase0.SafeJudgmentTheorems
import SystemsLean.Phase0.RejectFixture
import SystemsLean.Phase0.RejectFixtureTheorems
import SystemsLean.Phase0.Toolbox
import SystemsLean.Phase0.ToolboxTheorems
import SystemsLean.SafeC
import SystemsLean.Phase1.Core
import SystemsLean.Phase2.Core
import SystemsLean.Phase3.Core
import SystemsLean.Phase4.Core
import SystemsLean.Phase5.Core

namespace SystemsLean.Phase0.Core

def slakeOwnsPackageTypecheck : Bool := false

def occupancy : Nat := 49

def fullHost : Bool := false

def systemsLeanReadyForUse : Bool := false

def millFence : Nat := 69

theorem slake_owns_package_typecheck_false :
    slakeOwnsPackageTypecheck = false := rfl

theorem occupancy_eq_49 : occupancy = 49 := rfl

theorem full_host_false : fullHost = false := rfl

theorem systems_lean_ready_for_use_false :
    systemsLeanReadyForUse = false := rfl

theorem mill_fence_eq_69 : millFence = 69 := rfl

def v28SafeCLakePackagePhase0Done : Bool :=
  SystemsLean.Phase0.Toolbox.v28SafeCLakePackagePhase0Done

theorem v28_safec_lake_package_phase0_not_done :
    v28SafeCLakePackagePhase0Done = false := rfl

def tokenUseIsLinearType : Bool :=
  SystemsLean.Phase0.LockToken.tokenUseIsLinearType

/-- Quote: SystemsLean.Phase0.LockToken.LinearTokenUse at
LockToken.lean:91. Not a kernel linear type. -/
theorem token_use_is_linear_type : tokenUseIsLinearType = true := rfl

end SystemsLean.Phase0.Core
