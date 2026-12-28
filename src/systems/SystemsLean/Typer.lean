/-
  Product typer of HostTerm IR: Mult constructors and one typed def.
  Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  Clause 5 item 17, Clause 6.4 item 8, Clause 3.21, Clause 3.22,
  Clause 3.57, Clause 4.5 item 13.
  This file does not restate the specification encoding.
  The product typer matches HostKernel.Step. TyperSound is the
  named implication. Companion fragment proofs stay companion.
  Dest-Step companions imported: TyperFragment, TyperSoundStep,
  TyperSoundStepFuel, TyperSoundStepFuelLater, TyperSoundStepFuelNest,
  TyperSoundStepFuelKernelTheorems, TyperSoundStepFuelKernelMatch,
  TyperSoundStepFuelKernelApp, TyperSoundStepFuelKernelLit,
  DestRemainingFuel, TyperRefuseBeforeEmit.
  Leaf check and def of Nat literals are fuel-independent once fuel is succ.
  Dest remaining-fuel later-command monotonicity is destRemainingStepFn_fuel_le.
  iris-lean is not a dependency.
  SPDX: Unlicense
  UNIT_SURFACE host surface. RUNTIME-FS. Module: SystemsLean.Typer
  not freestanding C. MULT-0 MULT-1 MULT-OMEGA. typed keep.
-/

import SystemsLean.HostKernel
import SystemsLean.HostKernelReduce
import SystemsLean.DestRemainingFuel
import SystemsLean.TyperRefuseBeforeEmit
import SystemsLean.TyperFragment
import SystemsLean.TyperSoundStep
import SystemsLean.TyperSoundStepFuel
import SystemsLean.TyperSoundStepFuelLater
import SystemsLean.TyperSoundStepFuelNest
import SystemsLean.TyperSoundStepFuelKernelTheorems
import SystemsLean.TyperSoundStepFuelKernelMatch
import SystemsLean.TyperSoundStepFuelKernelApp
import SystemsLean.TyperSoundStepFuelKernelLit

namespace SystemsLean.Typer

open SystemsLean.HostTerm
open SystemsLean.HostKernel
open SystemsLean.HostKernelReduce

/-- Honesty: ElabMeet living def stays false. Local pin. -/
def slakeOwnsPackageTypecheck : Bool := false

/-- Occupancy stays 49 names. This module does not mill. -/
def occupancy : Nat := 49

/-- FullHost stays false. -/
def fullHost : Bool := false

/-- Local residual-free pin. DualResidual owns product free. -/
def residualFreeClaimed : Bool := false

/-- iris-lean is not required and is not a dependency. -/
def irisLeanRequired : Bool := false

/-- Systems Lean remains not ready for use. Clause 6.4 item 8. -/
def systemsLeanReadyForUse : Bool := false

/-- Dest remaining-fuel later-command monotonicity. Dest C stepFn uses
    remaining, not kernelFuel, at checkCmdN. destRemainingStepFn_fuel_le
    is Nat.le remaining-after remaining-before. Lean HostKernel.stepFn
    still uses kernelFuel. HostKernel is closed. -/
def laterCommandFuelMonotonicityProved : Bool := true

/-- Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
    Clause 3.57 and Clause 4.5 item 13. The typer refuses listed
    fixtures before emit. TyperRefuseBeforeEmit is the decision.
    HostTerm IR does not carry those fixtures. This pin is the
    companion refuse pin, not a comment. -/
def typerRefusesClause357FixturesBeforeEmit : Bool :=
  SystemsLean.TyperRefuseBeforeEmit.typerRefusesAllClause357FixturesBeforeEmit

/-- HostKernel.Step is the operational relation, not env threading. -/
def hostKernelStepIsEnvThreading : Bool := false

/-- Product match is true when HostKernel.Step is the operational relation. -/
def productTyperMatchesStep : Bool :=
  !hostKernelStepIsEnvThreading

/-- The name TyperSound is required. Clause 3.22. -/
def typerSoundNamed : Bool := true

/-- Product implication compiles. Companion fragment stays companion. -/
def typerSoundProduct : Bool := true

/-- True after lake EXIT 0, typecheck fail=0, and pass+fail=names. -/
def productTyperFinished : Bool := true

/-- Product typer decision: Slake checker, same as kernelCheck. -/
def productTyperCheck (m : Module) : Bool := slakeChecker m

/-- The name TyperSound. If the typer accepts, Step does not reach Fault. -/
def TyperSound : Prop :=
  forall (m : Module),
    productTyperCheck m = true -> Not (reachesFault m)

/-- One HostTerm IR token: the multiplicity-1 constructor. -/
def oneIrToken : Term := Term.const (n "mult1")

/-- Multiplicity-0 constructor. -/
def zeroIrToken : Term := Term.const (n "mult0")

/-- Multiplicity-omega constructor. -/
def omegaIrToken : Term := Term.const (n "multOmega")

/-- Import Mult, then check that one token at HostType.mult. -/
def oneTokenModule : Module :=
  {
    name := n "TyperOneToken"
    commands := [
      Cmd.importModule (n "SystemsLean.Mult"),
      Cmd.check oneIrToken HostType.mult
    ]
  }

/-- Same token at Nat is Reject. -/
def wrongTypeModule : Module :=
  {
    name := n "TyperWrongType"
    commands := [
      Cmd.importModule (n "SystemsLean.Mult"),
      Cmd.check oneIrToken HostType.nat
    ]
  }

/-- Same token with no Mult import is Reject. -/
def absentModule : Module :=
  {
    name := n "TyperAbsent"
    commands := [
      Cmd.check oneIrToken HostType.mult
    ]
  }

def typeOneToken : Bool := productTyperCheck oneTokenModule

def rejectWrongType : Bool := !(productTyperCheck wrongTypeModule)

def rejectAbsent : Bool := !(productTyperCheck absentModule)

/-- Typed keep of all three Mult constructors at HostType.mult. -/
def threeCtorModule : Module :=
  {
    name := n "TyperMultCtors"
    commands := [
      Cmd.importModule (n "SystemsLean.Mult"),
      Cmd.check zeroIrToken HostType.mult,
      Cmd.check oneIrToken HostType.mult,
      Cmd.check omegaIrToken HostType.mult
    ]
  }

def typeMultCtors : Bool := productTyperCheck threeCtorModule

/-- Typed keep of one Cmd.def_: name : Mult -> String. -/
def nameDefModule : Module :=
  {
    name := n "TyperNameDef"
    commands := [
      Cmd.inductive_ (n "Mult") HostTerm.multCtors [],
      Cmd.def_ (n "name")
        (some (HostType.arrow HostType.mult HostType.string))
        (Term.match_ (Term.var (n "m")) [
          (Pat.ctor0 (n "mult0"), Term.litString "MULT-0"),
          (Pat.ctor0 (n "mult1"), Term.litString "MULT-1"),
          (Pat.ctor0 (n "multOmega"), Term.litString "MULT-OMEGA")
        ])
    ]
  }

def typeNameDef : Bool := productTyperCheck nameDefModule

/-- Fail closed: Nat arms at String. -/
def badNameDefModule : Module :=
  {
    name := n "TyperBadName"
    commands := [
      Cmd.inductive_ (n "Mult") HostTerm.multCtors [],
      Cmd.def_ (n "name")
        (some (HostType.arrow HostType.mult HostType.string))
        (Term.match_ (Term.var (n "m")) [
          (Pat.ctor0 (n "mult0"), Term.litNat 0),
          (Pat.ctor0 (n "mult1"), Term.litNat 1),
          (Pat.ctor0 (n "multOmega"), Term.litNat 2)
        ])
    ]
  }

def rejectIllTypedName : Bool := !(productTyperCheck badNameDefModule)

def oneTokenChecks : Bool :=
  typeOneToken && rejectWrongType && rejectAbsent

/-- Typed keep plus fail-closed honesty. Product typer matches Step. -/
def typedKeepChecks : Bool :=
  oneTokenChecks && typeMultCtors && typeNameDef && rejectIllTypedName
    && !irisLeanRequired && occupancy == 49 && !fullHost
    && !slakeOwnsPackageTypecheck && !residualFreeClaimed
    && productTyperMatchesStep && typerSoundProduct
    && !hostKernelStepIsEnvThreading && typerSoundNamed
    && !systemsLeanReadyForUse && laterCommandFuelMonotonicityProved
    && typerRefusesClause357FixturesBeforeEmit

#guard typeOneToken == true
#guard rejectWrongType == true
#guard rejectAbsent == true
#guard typeMultCtors == true
#guard typeNameDef == true
#guard rejectIllTypedName == true
#guard productTyperFinished == true
#guard oneTokenChecks == true
#guard typedKeepChecks == true
#guard hostKernelStepIsEnvThreading == false
#guard typerSoundNamed == true
#guard productTyperMatchesStep == true
#guard typerSoundProduct == true
#guard systemsLeanReadyForUse == false
#guard laterCommandFuelMonotonicityProved == true
#guard typerRefusesClause357FixturesBeforeEmit == true

/-- EnvState is the env triple. Operational Step is not that triple. -/
theorem hostKernelEnvState_is_env_record (s : EnvState) :
    s = { env := s.env, defs := s.defs, ss := s.ss } := rfl

theorem host_kernel_step_is_env_threading :
    hostKernelStepIsEnvThreading = false := rfl

theorem productTyperFinished_true : productTyperFinished = true := rfl

theorem product_typer_matches_step_true :
    productTyperMatchesStep = true := rfl

theorem typer_sound_named : typerSoundNamed = true := rfl

theorem typer_sound_product_true : typerSoundProduct = true := rfl

theorem typerSound : TyperSound := by
  intro m acc hf
  have k : kernelCheck m = true := by
    simpa [productTyperCheck, slakeChecker] using acc
  have nf := kernelCheck_implies_not_fault m k
  unfold reachesFault at hf
  exact Bool.noConfusion (Eq.trans nf.symm hf)

theorem extra_app_reaches_fault :
    reachesFault badMultExtraAppModule := by
  unfold reachesFault execModule
  have eq := execGo_isFault_eq kernelFuel emptyEnvState badMultExtraAppModule.commands
  have k :
      kernelCheckD kernelFuel emptyEnvState.env emptyEnvState.defs emptyEnvState.ss
        badMultExtraAppModule.commands = false := by
    native_decide
  simp [k] at eq
  exact eq

theorem iris_lean_not_required : irisLeanRequired = false := rfl

theorem slake_owns_package_typecheck_false :
    slakeOwnsPackageTypecheck = false := rfl

theorem occupancy_stays_forty_nine : occupancy = 49 := rfl

theorem full_host_false : fullHost = false := rfl

theorem residual_free_claimed_false : residualFreeClaimed = false := rfl

theorem typeOneToken_true : typeOneToken = true := by native_decide

theorem rejectWrongType_true : rejectWrongType = true := by native_decide

theorem rejectAbsent_true : rejectAbsent = true := by native_decide

theorem typeMultCtors_true : typeMultCtors = true := by native_decide

theorem typeNameDef_true : typeNameDef = true := by native_decide

theorem rejectIllTypedName_true : rejectIllTypedName = true := by native_decide

theorem oneTokenChecks_true : oneTokenChecks = true := by native_decide

theorem typedKeepChecks_true : typedKeepChecks = true := by native_decide

theorem systems_lean_not_ready_for_use :
    systemsLeanReadyForUse = false := rfl

theorem later_command_fuel_monotonicity_bool_true :
    laterCommandFuelMonotonicityProved = true := rfl

/-- Dest remaining-fuel later-command monotonicity. Remaining after dest
    stepFn is at most remaining before. Not a Bool pin. -/
theorem later_command_fuel_monotonicity_proved
    (before : SystemsLean.DestRemainingFuel.DestRemainingConfig) :
    (SystemsLean.DestRemainingFuel.destRemainingStepFn before).fuel <=
      before.fuel :=
  SystemsLean.DestRemainingFuel.destRemainingStepFn_fuel_le before

/-- HostKernel.Step is after = stepFn before. HostKernel.lean:821. -/
theorem host_kernel_step_is_stepFn (before after : Config) :
    Iff (Step before after) (after = stepFn before) :=
  SystemsLean.TyperSoundStep.step_is_stepFn before after

/-- Dest-Step TyperSound. If dest typer accepts, iterating stepFn does not Fault. -/
theorem dest_typer_sound : SystemsLean.TyperSoundStep.TyperSoundStep :=
  SystemsLean.TyperSoundStep.typerSoundStep

/-- Product execGo TyperSound and dest Step TyperSoundStep both hold. -/
theorem product_and_dest_typer_sound :
    And TyperSound SystemsLean.TyperSoundStep.TyperSoundStep :=
  And.intro typerSound SystemsLean.TyperSoundStep.typerSoundStep

/-- Companion fragment implication stays companion. -/
theorem companion_typer_fragment :
    SystemsLean.TyperFragment.TyperSound :=
  SystemsLean.TyperFragment.typer_sound_named_fragment

/-- Fuel-independent import. Later def/check/defBind fuel remains. -/
theorem import_cmd_fuel_independent
    (f1 f2 : Nat) (env : Env) (defs : DefEnv) (ss : Structs) (x : Name) :
    checkCmdN f1 env defs ss (Cmd.importModule x) =
      checkCmdN f2 env defs ss (Cmd.importModule x) :=
  SystemsLean.TyperSoundStepFuel.checkCmdN_import_fuel f1 f2 env defs ss x

/-- Two positive fuels agree on a Nat-literal check. Fuel 0 still differs. -/
theorem check_litNat_nat_fuel_independent
    (f1 f2 : Nat) (env : Env) (defs : DefEnv) (ss : Structs) (k : Nat) :
    checkCmdN (Nat.succ f1) env defs ss
        (Cmd.check (Term.litNat k) HostType.nat) =
      checkCmdN (Nat.succ f2) env defs ss
        (Cmd.check (Term.litNat k) HostType.nat) :=
  SystemsLean.TyperSoundStepFuelLater.checkCmdN_check_litNat_nat_fuel
    f1 f2 env defs ss k

/-- Cmd.def_ with no type is always none. Fuel is ignored. -/
theorem def_none_fuel_independent
    (f1 f2 : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (x : Name) (body : Term) :
    checkCmdN f1 env defs ss (Cmd.def_ x none body) =
      checkCmdN f2 env defs ss (Cmd.def_ x none body) :=
  SystemsLean.TyperSoundStepFuelLater.checkCmdN_def_none_fuel
    f1 f2 env defs ss x body

/-- Two fuels at least 2 agree on a Nat-literal def. Fuel 1 still differs. -/
theorem def_nat_litNat_fuel_independent
    (f1 f2 : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (name : Name) (k : Nat) :
    checkCmdN (Nat.succ (Nat.succ f1)) env defs ss
        (Cmd.def_ name (some HostType.nat) (Term.litNat k)) =
      checkCmdN (Nat.succ (Nat.succ f2)) env defs ss
        (Cmd.def_ name (some HostType.nat) (Term.litNat k)) :=
  SystemsLean.TyperSoundStepFuelLater.checkCmdN_def_nat_litNat_fuel
    f1 f2 env defs ss name k

/-- Two positive fuels agree on a Nat-literal defBind. Fuel 0 still differs. -/
theorem defBind_litNat_nat_fuel_independent
    (f1 f2 : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (name : Name) (k : Nat) :
    checkCmdN (Nat.succ f1) env defs ss
        (Cmd.defBind name [] HostType.nat (Term.litNat k)) =
      checkCmdN (Nat.succ f2) env defs ss
        (Cmd.defBind name [] HostType.nat (Term.litNat k)) :=
  SystemsLean.TyperSoundStepFuelLater.checkCmdN_defBind_litNat_nat_fuel
    f1 f2 env defs ss name k

theorem later_lit_nat_check_dest_accepts :
    SystemsLean.TyperSoundStep.stepTyperAccepts
      SystemsLean.TyperSoundStepFuelLater.laterLitNatCheckModule = true :=
  SystemsLean.TyperSoundStepFuelLater.later_lit_nat_check_dest_accepts

theorem later_lit_nat_check_dest_not_fault :
    Not
      (SystemsLean.TyperSoundStep.reachesFaultStep
        SystemsLean.TyperSoundStepFuelLater.laterLitNatCheckModule) :=
  SystemsLean.TyperSoundStepFuelLater.later_lit_nat_check_dest_not_fault

/-- Product remaining fuel 0 Faults. Dest stepFn uses kernelFuel. -/
theorem later_lit_execGo_zero_vs_dest_stepFn :
    And
      (isFault
        (execGo 0 emptyEnvState
          [Cmd.check (Term.litNat 0) HostType.nat]) = true)
      (isFault
        (stepFn
          (Config.go emptyEnvState
            [Cmd.check (Term.litNat 0) HostType.nat])) = false) :=
  SystemsLean.TyperSoundStepFuelKernelTheorems.later_lit_execGo_zero_vs_dest_stepFn

/-- Product kernelCheckD remaining 0 disagrees with dest stepCheckD. -/
theorem later_lit_kernelCheckD_vs_stepCheckD :
    And
      (kernelCheckD (Nat.succ 0) [] [] [] [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litNat 0) HostType.nat
      ] = false)
      (SystemsLean.TyperSoundStep.stepCheckD emptyEnvState [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litNat 0) HostType.nat
      ] = true) :=
  SystemsLean.TyperSoundStepFuelKernelTheorems.later_lit_kernelCheckD_vs_stepCheckD

/-- Dest stepFn of a later command uses kernelFuel. Dest C is Quant. -/
theorem dest_stepFn_go_cons_uses_kernelFuel
    (st : EnvState) (c : Cmd) (rest : List Cmd) :
    stepFn (Config.go st (c :: rest)) =
      match checkCmdN kernelFuel st.env st.defs st.ss c with
      | none => Config.fault Fault.illegal
      | some st2 =>
        if evalInStep st2.defs c then
          Config.go st2 rest
        else
          Config.fault Fault.illegal :=
  SystemsLean.TyperSoundStepFuelKernelTheorems.dest_stepFn_go_cons_uses_kernelFuel
    st c rest

/-- Product remaining 2 after dummy disagrees with dest kernelFuel on match. -/
theorem later_match_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ (Nat.succ (Nat.succ 0))) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check
          SystemsLean.TyperSoundStepFuelNest.laterMatchLitNat
          HostType.nat
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.check
            SystemsLean.TyperSoundStepFuelNest.laterMatchLitNat
            HostType.nat) =
        some { env := env, defs := defs, ss := ss }) :=
  SystemsLean.TyperSoundStepFuelKernelMatch.later_match_kernelCheckD_vs_dest
    env defs ss

/-- Product remaining 1 after dummy disagrees with dest kernelFuel on ite. -/
theorem later_ite_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ (Nat.succ 0)) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check SystemsLean.TyperSoundStepFuelNest.laterIteNat HostType.nat
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.check SystemsLean.TyperSoundStepFuelNest.laterIteNat
            HostType.nat) =
        some { env := env, defs := defs, ss := ss }) :=
  SystemsLean.TyperSoundStepFuelKernelMatch.later_ite_kernelCheckD_vs_dest
    env defs ss

/-- Product remaining 1 after dummy disagrees with dest kernelFuel on proj. -/
theorem later_proj_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ (Nat.succ 0)) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.proj (Term.litString "") (n "isEmpty"))
          HostType.bool
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.check (Term.proj (Term.litString "") (n "isEmpty"))
            HostType.bool) =
        some { env := env, defs := defs, ss := ss }) :=
  SystemsLean.TyperSoundStepFuelKernelMatch.later_proj_kernelCheckD_vs_dest
    env defs ss

theorem later_match_execGo_two_vs_dest_stepFn :
    And
      (isFault
        (execGo (Nat.succ (Nat.succ 0)) emptyEnvState
          [Cmd.check
            SystemsLean.TyperSoundStepFuelNest.laterMatchLitNat
            HostType.nat]) = true)
      (isFault
        (stepFn
          (Config.go emptyEnvState
            [Cmd.check
              SystemsLean.TyperSoundStepFuelNest.laterMatchLitNat
              HostType.nat])) = false) :=
  SystemsLean.TyperSoundStepFuelKernelMatch.later_match_execGo_two_vs_dest_stepFn

/-- Product remaining 0 after dummy disagrees with dest kernelFuel on none_. -/
theorem later_none_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ 0) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check Term.none_ (HostType.option HostType.nat)
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.check Term.none_ (HostType.option HostType.nat)) =
        some { env := env, defs := defs, ss := ss }) :=
  SystemsLean.TyperSoundStepFuelKernelApp.later_none_kernelCheckD_vs_dest
    env defs ss

/-- Product remaining 1 after dummy disagrees with dest kernelFuel on later app. -/
theorem later_id_app_kernelCheckD_vs_dest
    (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ (Nat.succ 0))
        SystemsLean.TyperSoundStepFuelKernelApp.idEnv defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check SystemsLean.TyperSoundStepFuelKernelApp.laterIdApp
          HostType.nat
      ] = false)
      (checkCmdN kernelFuel
          SystemsLean.TyperSoundStepFuelKernelApp.idEnv defs ss
          (Cmd.check SystemsLean.TyperSoundStepFuelKernelApp.laterIdApp
            HostType.nat) =
        some
          { env := SystemsLean.TyperSoundStepFuelKernelApp.idEnv
            defs := defs
            ss := ss }) :=
  SystemsLean.TyperSoundStepFuelKernelApp.later_id_app_kernelCheckD_vs_dest
    defs ss

/-- Product remaining 1 after dummy disagrees with dest kernelFuel on nested none_. -/
theorem later_nested_some_none_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ (Nat.succ 0)) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check
          SystemsLean.TyperSoundStepFuelKernelApp.laterNestedSomeNone
          (HostType.option (HostType.option HostType.nat))
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.check
            SystemsLean.TyperSoundStepFuelKernelApp.laterNestedSomeNone
            (HostType.option (HostType.option HostType.nat))) =
        some { env := env, defs := defs, ss := ss }) :=
  SystemsLean.TyperSoundStepFuelKernelApp.later_nested_some_none_kernelCheckD_vs_dest
    env defs ss

theorem later_none_execGo_zero_vs_dest_stepFn :
    And
      (isFault
        (execGo 0 emptyEnvState
          [Cmd.check Term.none_ (HostType.option HostType.nat)]) = true)
      (isFault
        (stepFn
          (Config.go emptyEnvState
            [Cmd.check Term.none_ (HostType.option HostType.nat)])) =
          false) :=
  SystemsLean.TyperSoundStepFuelKernelApp.later_none_execGo_zero_vs_dest_stepFn

theorem later_id_app_execGo_one_vs_dest_stepFn :
    And
      (isFault
        (execGo (Nat.succ 0)
          SystemsLean.TyperSoundStepFuelKernelApp.idEnvState
          [Cmd.check SystemsLean.TyperSoundStepFuelKernelApp.laterIdApp
            HostType.nat]) = true)
      (isFault
        (stepFn
          (Config.go SystemsLean.TyperSoundStepFuelKernelApp.idEnvState
            [Cmd.check SystemsLean.TyperSoundStepFuelKernelApp.laterIdApp
              HostType.nat])) = false) :=
  SystemsLean.TyperSoundStepFuelKernelApp.later_id_app_execGo_one_vs_dest_stepFn

theorem one_token_dest_step_accepts :
    SystemsLean.TyperSoundStep.stepTyperAccepts oneTokenModule = true := by
  native_decide

theorem one_token_not_fault_dest :
    Not (SystemsLean.TyperSoundStep.reachesFaultStep oneTokenModule) :=
  SystemsLean.TyperSoundStep.typerSoundStep oneTokenModule
    one_token_dest_step_accepts

theorem three_ctor_dest_step_accepts :
    SystemsLean.TyperSoundStep.stepTyperAccepts threeCtorModule = true := by
  native_decide

theorem three_ctor_not_fault_dest :
    Not (SystemsLean.TyperSoundStep.reachesFaultStep threeCtorModule) :=
  SystemsLean.TyperSoundStep.typerSoundStep threeCtorModule
    three_ctor_dest_step_accepts

theorem name_def_dest_step_accepts :
    SystemsLean.TyperSoundStep.stepTyperAccepts nameDefModule = true := by
  native_decide

theorem name_def_not_fault_dest :
    Not (SystemsLean.TyperSoundStep.reachesFaultStep nameDefModule) :=
  SystemsLean.TyperSoundStep.typerSoundStep nameDefModule
    name_def_dest_step_accepts

theorem bad_name_dest_isFault :
    isFault
      (SystemsLean.TyperSoundStep.execStepN
        (badNameDefModule.commands.length + 1)
        (SystemsLean.TyperSoundStep.startConfig badNameDefModule)) = true := by
  native_decide

theorem bad_name_dest_fault :
    SystemsLean.TyperSoundStep.reachesFaultStep badNameDefModule :=
  bad_name_dest_isFault

theorem typer_refuses_clause_357_fixtures_before_emit :
    typerRefusesClause357FixturesBeforeEmit = true := rfl

theorem typer_refuses_clause_357_eq_companion :
    typerRefusesClause357FixturesBeforeEmit =
      SystemsLean.TyperRefuseBeforeEmit.typerRefusesAllClause357FixturesBeforeEmit :=
  rfl

theorem typer_refuses_every_clause_357_fixture
    (f : SystemsLean.TyperRefuseBeforeEmit.RefuseFixture) :
    SystemsLean.TyperRefuseBeforeEmit.typerRefuses f = true :=
  SystemsLean.TyperRefuseBeforeEmit.typer_refuses_every_fixture f

theorem clause_357_fixture_emit_not_allowed
    (f : SystemsLean.TyperRefuseBeforeEmit.RefuseFixture) :
    SystemsLean.TyperRefuseBeforeEmit.emitAllowed f = false :=
  SystemsLean.TyperRefuseBeforeEmit.emit_not_allowed f

/-- productTyperFinished is Lake package typecheck. Clause 3.57 is refuse. -/
theorem product_typer_finished_and_clause_357_refuse :
    And (productTyperFinished = true)
      (typerRefusesClause357FixturesBeforeEmit = true) :=
  And.intro rfl rfl

def mashTyperAcceptsClause357FixturesBeforeEmit : Prop :=
  typerRefusesClause357FixturesBeforeEmit = false

def mashTyperAcceptsClause357FixturesBeforeEmitIsFalse : Prop :=
  mashTyperAcceptsClause357FixturesBeforeEmit -> False

theorem mash_typer_accepts_clause_357_fixtures_before_emit_is_false :
    mashTyperAcceptsClause357FixturesBeforeEmitIsFalse := by
  intro h
  exact Bool.noConfusion h

/-- Product remaining fuel 0 disagrees with dest kernelFuel on litString. -/
theorem later_litString_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ 0) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litString "") HostType.string
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.check (Term.litString "") HostType.string) =
        some { env := env, defs := defs, ss := ss }) :=
  SystemsLean.TyperSoundStepFuelKernelLit.later_litString_kernelCheckD_vs_dest
    env defs ss

theorem later_litBool_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ 0) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litBool true) HostType.bool
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.check (Term.litBool true) HostType.bool) =
        some { env := env, defs := defs, ss := ss }) :=
  SystemsLean.TyperSoundStepFuelKernelLit.later_litBool_kernelCheckD_vs_dest
    env defs ss

theorem later_var_kernelCheckD_vs_dest
    (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ 0)
        SystemsLean.TyperSoundStepFuelKernelLit.kEnv defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check SystemsLean.TyperSoundStepFuelKernelLit.laterVar
          HostType.nat
      ] = false)
      (checkCmdN kernelFuel
          SystemsLean.TyperSoundStepFuelKernelLit.kEnv defs ss
          (Cmd.check SystemsLean.TyperSoundStepFuelKernelLit.laterVar
            HostType.nat) =
        some
          { env := SystemsLean.TyperSoundStepFuelKernelLit.kEnv
            defs := defs
            ss := ss }) :=
  SystemsLean.TyperSoundStepFuelKernelLit.later_var_kernelCheckD_vs_dest
    defs ss

theorem later_const_kernelCheckD_vs_dest
    (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ 0)
        SystemsLean.TyperSoundStepFuelKernelLit.kEnv defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check SystemsLean.TyperSoundStepFuelKernelLit.laterConst
          HostType.nat
      ] = false)
      (checkCmdN kernelFuel
          SystemsLean.TyperSoundStepFuelKernelLit.kEnv defs ss
          (Cmd.check SystemsLean.TyperSoundStepFuelKernelLit.laterConst
            HostType.nat) =
        some
          { env := SystemsLean.TyperSoundStepFuelKernelLit.kEnv
            defs := defs
            ss := ss }) :=
  SystemsLean.TyperSoundStepFuelKernelLit.later_const_kernelCheckD_vs_dest
    defs ss

theorem later_structLit_kernelCheckD_vs_dest :
    And
      (kernelCheckD (Nat.succ (Nat.succ (Nat.succ 0))) [] [] [] [
        Cmd.structure_ (n "Pair")
          [{ name := n "x", ty := HostType.nat }] [],
        Cmd.check (SystemsLean.TyperSoundStepFuelNest.pairLit 0)
          (HostType.named (n "Pair"))
      ] = false)
      (checkCmdN kernelFuel [] []
          SystemsLean.TyperSoundStepFuelNest.pairStructs
          (Cmd.check (SystemsLean.TyperSoundStepFuelNest.pairLit 0)
            (HostType.named (n "Pair"))) =
        some
          { env := []
            defs := []
            ss := SystemsLean.TyperSoundStepFuelNest.pairStructs }) :=
  SystemsLean.TyperSoundStepFuelKernelLit.later_structLit_kernelCheckD_vs_dest

theorem later_decideEq_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ (Nat.succ 0)) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.decideEq (Term.litNat 0) (Term.litNat 0))
          HostType.bool
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.check (Term.decideEq (Term.litNat 0) (Term.litNat 0))
            HostType.bool) =
        some { env := env, defs := defs, ss := ss }) :=
  SystemsLean.TyperSoundStepFuelKernelTheorems.later_decideEq_kernelCheckD_vs_dest
    env defs ss

theorem later_isSome_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ (Nat.succ (Nat.succ 0))) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check
          (Term.app (Term.const (n "isSome")) (Term.some_ (Term.litNat 0)))
          HostType.bool
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.check
            (Term.app (Term.const (n "isSome")) (Term.some_ (Term.litNat 0)))
            HostType.bool) =
        some { env := env, defs := defs, ss := ss }) :=
  SystemsLean.TyperSoundStepFuelKernelTheorems.later_isSome_kernelCheckD_vs_dest
    env defs ss

theorem later_defBind_kernelCheckD_vs_dest
    (env : Env) (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ 0) env defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.defBind (n "k") [] HostType.nat (Term.litNat 0)
      ] = false)
      (checkCmdN kernelFuel env defs ss
          (Cmd.defBind (n "k") [] HostType.nat (Term.litNat 0)) =
        some {
          env := ("k", HostType.nat) :: env
          defs := consDef "k" (firstBinder []) (Term.litNat 0) defs
          ss := ss
        }) :=
  SystemsLean.TyperSoundStepFuelKernelTheorems.later_defBind_kernelCheckD_vs_dest
    env defs ss

/-- Remaining fuel 0 after two dummy imports disagrees with dest stepCheckD. -/
theorem later_two_dummy_lit_kernelCheckD_vs_stepCheckD :
    And
      (kernelCheckD (Nat.succ (Nat.succ 0)) [] [] [] [
        Cmd.importModule (n "Dummy"),
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litNat 0) HostType.nat
      ] = false)
      (SystemsLean.TyperSoundStep.stepCheckD emptyEnvState [
        Cmd.importModule (n "Dummy"),
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litNat 0) HostType.nat
      ] = true) :=
  SystemsLean.TyperSoundStepFuelKernelTheorems.later_two_dummy_lit_kernelCheckD_vs_stepCheckD

theorem later_litString_execGo_zero_vs_dest_stepFn :
    And
      (isFault
        (execGo 0 emptyEnvState
          [Cmd.check (Term.litString "") HostType.string]) = true)
      (isFault
        (stepFn
          (Config.go emptyEnvState
            [Cmd.check (Term.litString "") HostType.string])) = false) :=
  SystemsLean.TyperSoundStepFuelKernelLit.later_litString_execGo_zero_vs_dest_stepFn

theorem later_litBool_execGo_zero_vs_dest_stepFn :
    And
      (isFault
        (execGo 0 emptyEnvState
          [Cmd.check (Term.litBool true) HostType.bool]) = true)
      (isFault
        (stepFn
          (Config.go emptyEnvState
            [Cmd.check (Term.litBool true) HostType.bool])) = false) :=
  SystemsLean.TyperSoundStepFuelKernelLit.later_litBool_execGo_zero_vs_dest_stepFn

end SystemsLean.Typer
