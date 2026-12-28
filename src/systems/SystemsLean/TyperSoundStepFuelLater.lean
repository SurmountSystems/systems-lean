/-
  Later-command fuel lemmas for Cmd.check, Cmd.def_, and Cmd.defBind.
  Product Typer.lean imports this module. This file does not import Typer.
  Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  Clause 3.21, Clause 3.22, Clause 4.5 item 10, Clause 6.4 item 8.
  This file does not restate the specification encoding.
  HostKernel.Step is imported. HostKernel is not rewritten.
  Leaf check and def of Nat literals are independent once fuel is succ.
  Fuel 0 still rejects those leaves. Nested some_, decideEq, isSome,
  proj, match, ite, and structLit lemmas live in TyperSoundStepFuelNest.
  kernelCheckD remaining-fuel lemmas live in TyperSoundStepFuelKernel.
  Dest stepFn still uses kernelFuel on every command. General
  later-command fuel monotonicity remains unproved. iris-lean is not a
  dependency. No sorry.
  SPDX: Unlicense
  UNIT_SURFACE host surface. RUNTIME-FS. Module: SystemsLean.TyperSoundStepFuelLater
  not freestanding C. EDGE-RUNTIME. SKELETON honesty marker.
-/

import SystemsLean.HostKernel
import SystemsLean.HostKernelReduce
import SystemsLean.TyperSoundStep

namespace SystemsLean.TyperSoundStepFuelLater

open SystemsLean.HostTerm
open SystemsLean.HostKernel
open SystemsLean.HostKernelReduce
open SystemsLean.TyperSoundStep

def occupancy : Nat := 49
def slakeOwnsPackageTypecheck : Bool := false
def irisLeanRequired : Bool := false
def systemsLeanReadyForUse : Bool := false

/-- Later-command fuel monotonicity remains. Not claimed proved. -/
def laterCommandFuelMonotonicityProved : Bool := false

theorem inferTermN_zero
    (env : Env) (defs : DefEnv) (ss : Structs)
    (expected : Option HostType) (t : Term) :
    inferTermN 0 env defs ss expected t = none :=
  rfl

theorem inferTermN_litNat_succ
    (n : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (expected : Option HostType) (k : Nat) :
    inferTermN (Nat.succ n) env defs ss expected (Term.litNat k) =
      some HostType.nat :=
  rfl

theorem inferTermN_litString_succ
    (n : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (expected : Option HostType) (s : String) :
    inferTermN (Nat.succ n) env defs ss expected (Term.litString s) =
      some HostType.string :=
  rfl

theorem inferTermN_litBool_succ
    (n : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (expected : Option HostType) (b : Bool) :
    inferTermN (Nat.succ n) env defs ss expected (Term.litBool b) =
      some HostType.bool :=
  rfl

theorem inferTermN_var_succ
    (n : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (expected : Option HostType) (x : Name) :
    inferTermN (Nat.succ n) env defs ss expected (Term.var x) =
      lookupEnv env x.raw :=
  rfl

theorem inferTermN_const_succ
    (n : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (expected : Option HostType) (x : Name) :
    inferTermN (Nat.succ n) env defs ss expected (Term.const x) =
      lookupEnv env x.raw :=
  rfl

theorem lookupEnv_nil (name : String) : lookupEnv [] name = none :=
  rfl

theorem checkTermN_zero
    (env : Env) (defs : DefEnv) (ss : Structs) (ty : HostType) (t : Term) :
    checkTermN 0 env defs ss ty t = false :=
  rfl

theorem checkTermN_litNat_nat_succ
    (n : Nat) (env : Env) (defs : DefEnv) (ss : Structs) (k : Nat) :
    checkTermN (Nat.succ n) env defs ss HostType.nat (Term.litNat k) = true :=
  rfl

theorem checkTermN_litString_string_succ
    (n : Nat) (env : Env) (defs : DefEnv) (ss : Structs) (s : String) :
    checkTermN (Nat.succ n) env defs ss HostType.string (Term.litString s) =
      true :=
  rfl

theorem checkTermN_litBool_bool_succ
    (n : Nat) (env : Env) (defs : DefEnv) (ss : Structs) (b : Bool) :
    checkTermN (Nat.succ n) env defs ss HostType.bool (Term.litBool b) = true :=
  rfl

theorem checkTermN_const_nil_env
    (n : Nat) (defs : DefEnv) (ss : Structs) (ty : HostType) (x : Name) :
    checkTermN (Nat.succ n) [] defs ss ty (Term.const x) = false :=
  rfl

/-- Fuel 0 rejects a well-typed Nat literal check. Dest kernelFuel is succ. -/
theorem checkCmdN_check_litNat_nat_zero
    (env : Env) (defs : DefEnv) (ss : Structs) (k : Nat) :
    checkCmdN 0 env defs ss (Cmd.check (Term.litNat k) HostType.nat) = none :=
  rfl

theorem checkCmdN_check_litNat_nat_succ
    (n : Nat) (env : Env) (defs : DefEnv) (ss : Structs) (k : Nat) :
    checkCmdN (Nat.succ n) env defs ss
        (Cmd.check (Term.litNat k) HostType.nat) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

theorem checkCmdN_check_litString_string_succ
    (n : Nat) (env : Env) (defs : DefEnv) (ss : Structs) (s : String) :
    checkCmdN (Nat.succ n) env defs ss
        (Cmd.check (Term.litString s) HostType.string) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

theorem checkCmdN_check_litBool_bool_succ
    (n : Nat) (env : Env) (defs : DefEnv) (ss : Structs) (b : Bool) :
    checkCmdN (Nat.succ n) env defs ss
        (Cmd.check (Term.litBool b) HostType.bool) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

/-- Two positive fuels agree on a Nat-literal check. Fuel 0 still differs. -/
theorem checkCmdN_check_litNat_nat_fuel
    (f1 f2 : Nat) (env : Env) (defs : DefEnv) (ss : Structs) (k : Nat) :
    checkCmdN (Nat.succ f1) env defs ss
        (Cmd.check (Term.litNat k) HostType.nat) =
      checkCmdN (Nat.succ f2) env defs ss
        (Cmd.check (Term.litNat k) HostType.nat) :=
  rfl

theorem checkCmdN_check_var_fuel
    (f1 f2 : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (ty : HostType) (x : Name) :
    checkCmdN (Nat.succ f1) env defs ss (Cmd.check (Term.var x) ty) =
      checkCmdN (Nat.succ f2) env defs ss (Cmd.check (Term.var x) ty) :=
  rfl

theorem checkCmdN_check_const_fuel
    (f1 f2 : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (ty : HostType) (x : Name) :
    checkCmdN (Nat.succ f1) env defs ss (Cmd.check (Term.const x) ty) =
      checkCmdN (Nat.succ f2) env defs ss (Cmd.check (Term.const x) ty) :=
  rfl

theorem checkCmdN_check_unknown_const
    (n : Nat) (defs : DefEnv) (ss : Structs) (ty : HostType) (x : Name) :
    checkCmdN (Nat.succ n) [] defs ss (Cmd.check (Term.const x) ty) = none :=
  rfl

theorem kernelFuel_succ_sixty_three : kernelFuel = Nat.succ 63 :=
  rfl

theorem checkCmdN_check_unknown_const_kernelFuel
    (x : Name) (ty : HostType) :
    checkCmdN kernelFuel [] [] [] (Cmd.check (Term.const x) ty) = none :=
  rfl

/-- Dest kernelFuel agrees with fuel 1 on a Nat-literal check. -/
theorem checkCmdN_check_litNat_nat_kernelFuel
    (env : Env) (defs : DefEnv) (ss : Structs) (k : Nat) :
    checkCmdN kernelFuel env defs ss
        (Cmd.check (Term.litNat k) HostType.nat) =
      checkCmdN (Nat.succ 0) env defs ss
        (Cmd.check (Term.litNat k) HostType.nat) :=
  rfl

/-- Cmd.def_ with no type is always none. Fuel is ignored. -/
theorem checkCmdN_def_none
    (fuel : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (x : Name) (body : Term) :
    checkCmdN fuel env defs ss (Cmd.def_ x none body) = none :=
  rfl

theorem checkCmdN_def_none_fuel
    (f1 f2 : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (x : Name) (body : Term) :
    checkCmdN f1 env defs ss (Cmd.def_ x none body) =
      checkCmdN f2 env defs ss (Cmd.def_ x none body) :=
  rfl

theorem checkFunBodyN_zero
    (env : Env) (defs : DefEnv) (ss : Structs) (ty : HostType) (body : Term) :
    checkFunBodyN 0 env defs ss ty body = false :=
  rfl

/-- Fuel 1 is not enough for a Nat-literal def. Remaining checkTermN is 0. -/
theorem checkFunBodyN_nat_litNat_one
    (env : Env) (defs : DefEnv) (ss : Structs) (k : Nat) :
    checkFunBodyN (Nat.succ 0) env defs ss HostType.nat (Term.litNat k) =
      false :=
  rfl

theorem checkFunBodyN_nat_litNat_succ_succ
    (n : Nat) (env : Env) (defs : DefEnv) (ss : Structs) (k : Nat) :
    checkFunBodyN (Nat.succ (Nat.succ n)) env defs ss HostType.nat
        (Term.litNat k) = true :=
  rfl

theorem isFunByBody_litNat (k : Nat) : isFunByBody (Term.litNat k) = false :=
  rfl

/-- Bool if is ite on (b = true). false = true is not definitional False.
    Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
    Clause 3.21. -/
theorem if_false_eq_true_else {t : Sort u} (a b : t) :
    (if false = true then a else b) = b :=
  ite_eq_right Bool.false_ne_true

/-- Lean checkCmdN on Cmd.def_ with a type is checkFunBodyN then the
    isFunByBody hatch. Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
    Clause 3.21, Clause 6.4 item 8. -/
theorem checkCmdN_def_some_eq
    (fuel : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (name : Name) (ty : HostType) (body : Term) :
    checkCmdN fuel env defs ss (Cmd.def_ name (some ty) body) =
      (if checkFunBodyN fuel env defs ss ty body then
        okStep ((name.raw, ty) :: env)
          (consDef name.raw (defBinder body) body defs) ss
      else if nameOk name && hostTypeOk ty && termOk body && isFunByBody body then
        okStep ((name.raw, ty) :: env)
          (consDef name.raw (defBinder body) body defs) ss
      else none) :=
  rfl

/-- Lean checkCmdN on Cmd.defBind. Fuel 0 is not a catch-all none.
    Lets are zeta-reduced so this matches the equation lemma.
    Cite Clause 3.21, Clause 3.22, Clause 6.4 item 8. -/
theorem checkCmdN_defBind_eq
    (fuel : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (name : Name) (bs : List (Prod Name HostType)) (ret : HostType) (body : Term) :
    checkCmdN fuel env defs ss (Cmd.defBind name bs ret body) =
      (if checkTermN fuel
            (bs.foldr (fun p e => (p.fst.raw, p.snd) :: e) env)
            defs ss ret body then
        okStep ((name.raw, addNamedBinderArrows bs ret) :: env)
          (consDef name.raw (firstBinder bs) body defs) ss
      else if nameOk name && namedBinderListOk bs && hostTypeOk ret
          && termOk body && (isFunByBody body || isCtor0Match body) then
        okStep ((name.raw, addNamedBinderArrows bs ret) :: env)
          (consDef name.raw (firstBinder bs) body defs) ss
      else none) :=
  rfl

/-- Empty binders: foldr is env, arrows are ret. firstBinder [] stays. -/
theorem checkCmdN_defBind_nil_nat_eq
    (fuel : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (name : Name) (body : Term) :
    checkCmdN fuel env defs ss (Cmd.defBind name [] HostType.nat body) =
      (if checkTermN fuel env defs ss HostType.nat body then
        okStep ((name.raw, HostType.nat) :: env)
          (consDef name.raw (firstBinder []) body defs) ss
      else if nameOk name && namedBinderListOk ([] : List (Prod Name HostType)) &&
          hostTypeOk HostType.nat && termOk body &&
          (isFunByBody body || isCtor0Match body) then
        okStep ((name.raw, HostType.nat) :: env)
          (consDef name.raw (firstBinder []) body defs) ss
      else none) :=
  rfl

/-- nameOk name does not reduce. Second conjunct false closes the hatch.
    Cite Clause 3.21. -/
theorem bool_and_false_second4 (a b c d : Bool) :
    (a && false && b && c && d) = false := by
  rw [Bool.and_false]
  rw [Bool.false_and]
  rw [Bool.false_and]
  rw [Bool.false_and]

/-- Fuel 1 Nat-literal def is none. checkFunBodyN spends the last fuel
    before checkTermN. The isFunByBody hatch is false on litNat.
    Not a definitional equality: nameOk name does not reduce, so
    nameOk && hostTypeOk && termOk && false is not rfl-false.
    Unfold checkCmdN via checkCmdN_def_some_eq, then Bool.and_false. -/
theorem checkCmdN_def_nat_litNat_one
    (env : Env) (defs : DefEnv) (ss : Structs) (name : Name) (k : Nat) :
    checkCmdN (Nat.succ 0) env defs ss
        (Cmd.def_ name (some HostType.nat) (Term.litNat k)) = none := by
  have hbody :
      checkFunBodyN (Nat.succ 0) env defs ss HostType.nat (Term.litNat k) =
        false :=
    checkFunBodyN_nat_litNat_one env defs ss k
  have hby : isFunByBody (Term.litNat k) = false := isFunByBody_litNat k
  have hgate :
      (nameOk name && hostTypeOk HostType.nat &&
        termOk (Term.litNat k) && isFunByBody (Term.litNat k)) = false := by
    rw [hby, Bool.and_false]
  rw [checkCmdN_def_some_eq, hbody, hgate, if_false_eq_true_else,
    if_false_eq_true_else]

theorem checkCmdN_def_nat_litNat_succ_succ
    (n : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (name : Name) (k : Nat) :
    checkCmdN (Nat.succ (Nat.succ n)) env defs ss
        (Cmd.def_ name (some HostType.nat) (Term.litNat k)) =
      some {
        env := (name.raw, HostType.nat) :: env
        defs :=
          consDef name.raw (defBinder (Term.litNat k)) (Term.litNat k) defs
        ss := ss
      } :=
  rfl

/-- Two fuels at least 2 agree on a Nat-literal def. Fuel 1 still differs. -/
theorem checkCmdN_def_nat_litNat_fuel
    (f1 f2 : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (name : Name) (k : Nat) :
    checkCmdN (Nat.succ (Nat.succ f1)) env defs ss
        (Cmd.def_ name (some HostType.nat) (Term.litNat k)) =
      checkCmdN (Nat.succ (Nat.succ f2)) env defs ss
        (Cmd.def_ name (some HostType.nat) (Term.litNat k)) :=
  rfl

/-- Fuel 2+ unknown const at Bool: checkFunBodyN is false (nil env).
    The isFunByBody hatch is the remaining residual. Not always none. -/
theorem checkCmdN_def_bool_unknown_const_nil
    (n : Nat) (defs : DefEnv) (ss : Structs) (name : Name) (x : Name)
    (hby : isFunByBody (Term.const x) = false) :
    checkCmdN (Nat.succ (Nat.succ n)) [] defs ss
        (Cmd.def_ name (some HostType.bool) (Term.const x)) = none := by
  have hbody :
      checkFunBodyN (Nat.succ (Nat.succ n)) [] defs ss HostType.bool
          (Term.const x) = false :=
    rfl
  have hgate :
      (nameOk name && hostTypeOk HostType.bool &&
        termOk (Term.const x) && isFunByBody (Term.const x)) = false := by
    rw [hby, Bool.and_false]
  rw [checkCmdN_def_some_eq, hbody, hgate, if_false_eq_true_else,
    if_false_eq_true_else]

theorem checkCmdN_defBind_litNat_nat_succ
    (n : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (name : Name) (k : Nat) :
    checkCmdN (Nat.succ n) env defs ss
        (Cmd.defBind name [] HostType.nat (Term.litNat k)) =
      some {
        env := (name.raw, HostType.nat) :: env
        defs := consDef name.raw (firstBinder []) (Term.litNat k) defs
        ss := ss
      } :=
  rfl

theorem checkCmdN_defBind_litNat_nat_fuel
    (f1 f2 : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (name : Name) (k : Nat) :
    checkCmdN (Nat.succ f1) env defs ss
        (Cmd.defBind name [] HostType.nat (Term.litNat k)) =
      checkCmdN (Nat.succ f2) env defs ss
        (Cmd.defBind name [] HostType.nat (Term.litNat k)) :=
  rfl

/-- Empty binder list is not namedBinderListOk. Hatch is false even
    though nameOk name does not reduce. Fuel 0 checkTermN is false.
    checkCmdN 0 is not none for every command. Cite Clause 3.21. -/
theorem namedBinderListOk_nil :
    namedBinderListOk ([] : List (Prod Name HostType)) = false :=
  rfl

theorem checkCmdN_defBind_litNat_nat_zero
    (env : Env) (defs : DefEnv) (ss : Structs) (name : Name) (k : Nat) :
    checkCmdN 0 env defs ss
        (Cmd.defBind name [] HostType.nat (Term.litNat k)) = none := by
  have hterm :
      checkTermN 0 env defs ss HostType.nat (Term.litNat k) = false :=
    checkTermN_zero env defs ss HostType.nat (Term.litNat k)
  have hbind :
      namedBinderListOk ([] : List (Prod Name HostType)) = false :=
    namedBinderListOk_nil
  have hgate :
      (nameOk name && namedBinderListOk ([] : List (Prod Name HostType)) &&
          hostTypeOk HostType.nat && termOk (Term.litNat k) &&
          (isFunByBody (Term.litNat k) || isCtor0Match (Term.litNat k))) =
        false := by
    rw [hbind]
    exact bool_and_false_second4 (nameOk name) (hostTypeOk HostType.nat)
      (termOk (Term.litNat k))
      (isFunByBody (Term.litNat k) || isCtor0Match (Term.litNat k))
  rw [checkCmdN_defBind_nil_nat_eq, hterm, hgate, if_false_eq_true_else,
    if_false_eq_true_else]

/-- Later Cmd.check of a Nat literal after a dummy import. Dest uses
    kernelFuel on both commands. Product kernelCheckD uses 63 on the check. -/
def laterLitNatCheckModule : Module :=
  {
    name := n "LaterLitNatCheck"
    commands := [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.litNat 0) HostType.nat
    ]
  }

theorem later_lit_nat_check_well_formed :
    isWellFormed laterLitNatCheckModule = true := by
  native_decide

theorem later_lit_nat_check_kernelCheck :
    kernelCheck laterLitNatCheckModule = true := by
  native_decide

theorem later_lit_nat_check_dest_accepts :
    stepTyperAccepts laterLitNatCheckModule = true := by
  native_decide

theorem later_lit_nat_check_dest_not_fault :
    Not (reachesFaultStep laterLitNatCheckModule) :=
  typerSoundStep laterLitNatCheckModule later_lit_nat_check_dest_accepts

/-- Product later check at remaining fuel 63 matches dest kernelFuel. -/
theorem later_lit_nat_check_decreased_fuel_agrees :
    checkCmdN (Nat.succ 62) [] [] []
        (Cmd.check (Term.litNat 0) HostType.nat) =
      checkCmdN kernelFuel [] [] []
        (Cmd.check (Term.litNat 0) HostType.nat) :=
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

end SystemsLean.TyperSoundStepFuelLater
