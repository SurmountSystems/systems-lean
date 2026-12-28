/-
  Fuel-independent checkCmdN. Product Typer.lean imports this module.
  This file does not import Typer. Fixture dest Step lives in Typer.lean.
  Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  Clause 3.21, Clause 3.22, Clause 4.5 item 10, Clause 6.4 item 8.
  This file does not restate the specification encoding.
  HostKernel.Step is imported. HostKernel is not rewritten.
  Later leaf check and def lemmas live in TyperSoundStepFuelLater.
  Nested some_, decideEq, isSome, proj, match, ite, and structLit
  lemmas live in TyperSoundStepFuelNest. kernelCheckD remaining-fuel
  lemmas live in TyperSoundStepFuelKernel. General later-command fuel
  monotonicity remains unproved.
  iris-lean is not a dependency. No sorry.
  SPDX: Unlicense
  UNIT_SURFACE host surface. RUNTIME-FS. Module: SystemsLean.TyperSoundStepFuel
  not freestanding C. EDGE-RUNTIME. SKELETON honesty marker.
-/

import SystemsLean.HostKernel
import SystemsLean.HostKernelReduce

namespace SystemsLean.TyperSoundStepFuel

open SystemsLean.HostTerm
open SystemsLean.HostKernel
open SystemsLean.HostKernelReduce

def occupancy : Nat := 49
def slakeOwnsPackageTypecheck : Bool := false
def irisLeanRequired : Bool := false
def systemsLeanReadyForUse : Bool := false

/-- Later-command fuel monotonicity remains. Cmd.def_, Cmd.check, and
    Cmd.defBind still read fuel. Not claimed proved. -/
def laterCommandFuelMonotonicityProved : Bool := false

/-- Import does not read fuel. Dest Step and kernelCheck match on this command. -/
theorem checkCmdN_import_fuel
    (f1 f2 : Nat) (env : Env) (defs : DefEnv) (ss : Structs) (x : Name) :
    checkCmdN f1 env defs ss (Cmd.importModule x) =
      checkCmdN f2 env defs ss (Cmd.importModule x) :=
  rfl

theorem checkCmdN_namespace_fuel
    (f1 f2 : Nat) (env : Env) (defs : DefEnv) (ss : Structs) (x : Name) :
    checkCmdN f1 env defs ss (Cmd.namespace x) =
      checkCmdN f2 env defs ss (Cmd.namespace x) :=
  rfl

theorem checkCmdN_endNamespace_fuel
    (f1 f2 : Nat) (env : Env) (defs : DefEnv) (ss : Structs) (x : Name) :
    checkCmdN f1 env defs ss (Cmd.endNamespace x) =
      checkCmdN f2 env defs ss (Cmd.endNamespace x) :=
  rfl

theorem checkCmdN_openNs_fuel
    (f1 f2 : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (xs : List Name) :
    checkCmdN f1 env defs ss (Cmd.openNs xs) =
      checkCmdN f2 env defs ss (Cmd.openNs xs) :=
  rfl

theorem checkCmdN_inductive_fuel
    (f1 f2 : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (name : Name) (ctors : List CtorDecl) (dc : List Name) :
    checkCmdN f1 env defs ss (Cmd.inductive_ name ctors dc) =
      checkCmdN f2 env defs ss (Cmd.inductive_ name ctors dc) :=
  rfl

theorem checkCmdN_structure_fuel
    (f1 f2 : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (name : Name) (fields : List FieldDecl) (dc : List Name) :
    checkCmdN f1 env defs ss (Cmd.structure_ name fields dc) =
      checkCmdN f2 env defs ss (Cmd.structure_ name fields dc) :=
  rfl

theorem occupancy_stays_forty_nine : occupancy = 49 := rfl

theorem slake_owns_package_typecheck_false :
    slakeOwnsPackageTypecheck = false := rfl

theorem iris_lean_not_required : irisLeanRequired = false := rfl

theorem systems_lean_ready_for_use_false :
    systemsLeanReadyForUse = false := rfl

theorem later_command_fuel_monotonicity_unproved :
    laterCommandFuelMonotonicityProved = false := rfl

#guard occupancy == 49
#guard slakeOwnsPackageTypecheck == false
#guard irisLeanRequired == false
#guard systemsLeanReadyForUse == false
#guard laterCommandFuelMonotonicityProved == false

end SystemsLean.TyperSoundStepFuel
