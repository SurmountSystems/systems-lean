/-
  Dest Step PanicFree remaining-fuel kernelCheckD versus dest stepFn
  kernelFuel on later var, litNat, litString, litBool, and a non-panic
  const. Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  Clause 3.21, Clause 3.22, Clause 3.24, Clause 6.4 item 8.
  This file does not restate the specification encoding.
  HostKernel.Step is imported. HostKernel is not rewritten.
  HostTerm.Term has no lam, forall, or let. Those names are not missing
  constructors. kernelCheckD decreases remaining fuel after each
  accepted command. Dest stepFn uses kernelFuel on every command.
  Dest C slake_HostKernel_stepFn is the same. Dest C is Quant write set.
  That disagreement is why later-command fuel monotonicity remains
  unproved. Dest C PanicFreeAOT remains unproved.
  Dest Config has no panic constructor. Named panic const dest-Faults
  as illegal in PanicFreeAotStepKindMatch. That is not dest C
  PanicFreeAOT. PanicFreeAOT is not TyperSound. iris-lean is not a
  dependency. No sorry.
  SPDX: Unlicense
  UNIT_SURFACE host surface. RUNTIME-FS. Module: SystemsLean.PanicFreeAotStepKindLit
  not freestanding C. EDGE-RUNTIME. SKELETON honesty marker.
-/

import SystemsLean.HostKernel
import SystemsLean.HostKernelReduce
import SystemsLean.TyperSoundStep
import SystemsLean.PanicFreeAotStep
import SystemsLean.PanicFreeAotStepKinds
import SystemsLean.PanicFreeAotStepKindNest
import SystemsLean.TyperSoundStepFuelLater
import SystemsLean.TyperSoundStepFuelKernel

namespace SystemsLean.PanicFreeAotStepKindLit

open SystemsLean.HostTerm
open SystemsLean.HostKernel
open SystemsLean.HostKernelReduce
open SystemsLean.TyperSoundStep
open SystemsLean.PanicFreeAotStep
open SystemsLean.PanicFreeAotStepKinds
open SystemsLean.PanicFreeAotStepKindNest
open SystemsLean.TyperSoundStepFuelLater
open SystemsLean.TyperSoundStepFuelKernel

def occupancy : Nat := 49
def slakeOwnsPackageTypecheck : Bool := false
def irisLeanRequired : Bool := false
def systemsLeanReadyForUse : Bool := false
def panicFreeAotStepIsTyperSound : Bool := false
def laterCommandFuelMonotonicityProved : Bool := false

/-- Dest C PanicFreeAOT remains unproved. Dest C is Quant write set. -/
def destCPanicFreeAotProved : Bool := false

/-- Non-panic name already in env. Later var and const use this. -/
def kEnv : Env :=
  [("k", HostType.nat)]

def kEnvState : EnvState :=
  { env := kEnv, defs := [], ss := [] }

def laterVar : Term :=
  Term.var (n "k")

/-- Non-panic const. Named panic const is KindMatch dest-Fault. -/
def laterConst : Term :=
  Term.const (n "k")

def laterLitNatCheckModule : Module :=
  SystemsLean.TyperSoundStepFuelLater.laterLitNatCheckModule

def laterLitStringCheckModule : Module :=
  {
    name := n "LaterLitStringCheck"
    commands := [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.litString "") HostType.string
    ]
  }

def laterLitBoolCheckModule : Module :=
  {
    name := n "LaterLitBoolCheck"
    commands := [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.litBool true) HostType.bool
    ]
  }

/-- Later var is panic-free. Dest from empty env still Faults. -/
def laterVarCheckModule : Module :=
  {
    name := n "LaterVarCheck"
    commands := [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterVar HostType.nat
    ]
  }

/-- Later non-panic const is panic-free. Dest from empty env still Faults. -/
def laterConstCheckModule : Module :=
  {
    name := n "LaterConstCheck"
    commands := [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterConst HostType.nat
    ]
  }

theorem later_litNat_module_panic_free :
    modulePanicFree laterLitNatCheckModule = true :=
  rfl

theorem later_litString_module_panic_free :
    modulePanicFree laterLitStringCheckModule = true :=
  rfl

theorem later_litBool_module_panic_free :
    modulePanicFree laterLitBoolCheckModule = true :=
  rfl

theorem later_var_module_panic_free :
    modulePanicFree laterVarCheckModule = true :=
  rfl

theorem later_const_module_panic_free :
    modulePanicFree laterConstCheckModule = true :=
  rfl

theorem later_litNat_term_not_panic :
    termHasPanicKind (Term.litNat 0) = false :=
  termHasPanicKind_litNat 0

theorem later_litString_term_not_panic :
    termHasPanicKind (Term.litString "") = false :=
  termHasPanicKind_litString ""

theorem later_litBool_term_not_panic :
    termHasPanicKind (Term.litBool true) = false :=
  termHasPanicKind_litBool true

theorem later_var_term_not_panic :
    termHasPanicKind laterVar = false :=
  termHasPanicKind_var (n "k")

theorem later_const_term_not_panic :
    termHasPanicKind laterConst = false := by
  native_decide

theorem later_litNat_module_dest_never_panics :
    Not
      (configPanicOutcome
          (execStepN (laterLitNatCheckModule.commands.length + 1)
            (startConfig laterLitNatCheckModule)) =
        ProductPanicOutcome.panic) :=
  config_never_panic _

theorem later_litString_module_dest_never_panics :
    Not
      (configPanicOutcome
          (execStepN (laterLitStringCheckModule.commands.length + 1)
            (startConfig laterLitStringCheckModule)) =
        ProductPanicOutcome.panic) :=
  config_never_panic _

theorem later_litBool_module_dest_never_panics :
    Not
      (configPanicOutcome
          (execStepN (laterLitBoolCheckModule.commands.length + 1)
            (startConfig laterLitBoolCheckModule)) =
        ProductPanicOutcome.panic) :=
  config_never_panic _

theorem later_var_module_dest_never_panics :
    Not
      (configPanicOutcome
          (execStepN (laterVarCheckModule.commands.length + 1)
            (startConfig laterVarCheckModule)) =
        ProductPanicOutcome.panic) :=
  config_never_panic _

theorem later_const_module_dest_never_panics :
    Not
      (configPanicOutcome
          (execStepN (laterConstCheckModule.commands.length + 1)
            (startConfig laterConstCheckModule)) =
        ProductPanicOutcome.panic) :=
  config_never_panic _

theorem dest_c_panic_free_aot_unproved :
    destCPanicFreeAotProved = false :=
  rfl

/-- Fuel 0 rejects a well-typed String literal check. -/
theorem checkCmdN_check_litString_string_zero
    (env : Env) (defs : DefEnv) (ss : Structs) (s : String) :
    checkCmdN 0 env defs ss
        (Cmd.check (Term.litString s) HostType.string) = none :=
  rfl

/-- Fuel 0 rejects a well-typed Bool literal check. -/
theorem checkCmdN_check_litBool_bool_zero
    (env : Env) (defs : DefEnv) (ss : Structs) (b : Bool) :
    checkCmdN 0 env defs ss
        (Cmd.check (Term.litBool b) HostType.bool) = none :=
  rfl

/-- Fuel 0 rejects later var already in env. -/
theorem checkCmdN_check_var_k_zero
    (defs : DefEnv) (ss : Structs) :
    checkCmdN 0 kEnv defs ss
        (Cmd.check laterVar HostType.nat) = none :=
  rfl

/-- Fuel 1 accepts later var already in env. Leaf uses the succ frame. -/
theorem checkCmdN_check_var_k_succ
    (fuel : Nat) (defs : DefEnv) (ss : Structs) :
    checkCmdN (Nat.succ fuel) kEnv defs ss
        (Cmd.check laterVar HostType.nat) =
      some { env := kEnv, defs := defs, ss := ss } :=
  rfl

/-- Fuel 0 rejects later non-panic const already in env. -/
theorem checkCmdN_check_const_k_zero
    (defs : DefEnv) (ss : Structs) :
    checkCmdN 0 kEnv defs ss
        (Cmd.check laterConst HostType.nat) = none :=
  rfl

/-- Fuel 1 accepts later non-panic const already in env. -/
theorem checkCmdN_check_const_k_succ
    (fuel : Nat) (defs : DefEnv) (ss : Structs) :
    checkCmdN (Nat.succ fuel) kEnv defs ss
        (Cmd.check laterConst HostType.nat) =
      some { env := kEnv, defs := defs, ss := ss } :=
  rfl

theorem kernelCheckD_zero_check_litString_cons
    (env : Env) (defs : DefEnv) (ss : Structs) (s : String)
    (rest : List Cmd) :
    kernelCheckD 0 env defs ss
        (Cmd.check (Term.litString s) HostType.string :: rest) = false := by
  simp [kernelCheckD, checkCmdN_check_litString_string_zero]

theorem kernelCheckD_zero_check_litBool_cons
    (env : Env) (defs : DefEnv) (ss : Structs) (b : Bool)
    (rest : List Cmd) :
    kernelCheckD 0 env defs ss
        (Cmd.check (Term.litBool b) HostType.bool :: rest) = false := by
  simp [kernelCheckD, checkCmdN_check_litBool_bool_zero]

theorem kernelCheckD_zero_check_var_cons
    (defs : DefEnv) (ss : Structs) (rest : List Cmd) :
    kernelCheckD 0 kEnv defs ss
        (Cmd.check laterVar HostType.nat :: rest) = false := by
  simp [kernelCheckD, checkCmdN_check_var_k_zero]

theorem kernelCheckD_zero_check_const_cons
    (defs : DefEnv) (ss : Structs) (rest : List Cmd) :
    kernelCheckD 0 kEnv defs ss
        (Cmd.check laterConst HostType.nat :: rest) = false := by
  simp [kernelCheckD, checkCmdN_check_const_k_zero]

/-- Remaining fuel 0 after a dummy import rejects a later String check. -/
theorem kernelCheckD_one_later_litString_false
    (env : Env) (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ 0) env defs ss [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.litString "") HostType.string
    ] = false := by
  rw [kernelCheckD_dummy_import_cons]
  exact kernelCheckD_zero_check_litString_cons env defs ss "" []

theorem kernelCheckD_one_later_litBool_false
    (env : Env) (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ 0) env defs ss [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.litBool true) HostType.bool
    ] = false := by
  rw [kernelCheckD_dummy_import_cons]
  exact kernelCheckD_zero_check_litBool_cons env defs ss true []

theorem kernelCheckD_one_later_var_false
    (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ 0) kEnv defs ss [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterVar HostType.nat
    ] = false := by
  rw [kernelCheckD_dummy_import_cons]
  exact kernelCheckD_zero_check_var_cons defs ss []

theorem kernelCheckD_one_later_const_false
    (defs : DefEnv) (ss : Structs) :
    kernelCheckD (Nat.succ 0) kEnv defs ss [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterConst HostType.nat
    ] = false := by
  rw [kernelCheckD_dummy_import_cons]
  exact kernelCheckD_zero_check_const_cons defs ss []

/-- Dest still uses kernelFuel on that later String check. -/
theorem dest_checkCmdN_later_litString_kernelFuel
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN kernelFuel env defs ss
        (Cmd.check (Term.litString "") HostType.string) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

theorem dest_checkCmdN_later_litBool_kernelFuel
    (env : Env) (defs : DefEnv) (ss : Structs) :
    checkCmdN kernelFuel env defs ss
        (Cmd.check (Term.litBool true) HostType.bool) =
      some { env := env, defs := defs, ss := ss } :=
  rfl

theorem dest_checkCmdN_later_var_kernelFuel
    (defs : DefEnv) (ss : Structs) :
    checkCmdN kernelFuel kEnv defs ss
        (Cmd.check laterVar HostType.nat) =
      some { env := kEnv, defs := defs, ss := ss } :=
  rfl

theorem dest_checkCmdN_later_const_kernelFuel
    (defs : DefEnv) (ss : Structs) :
    checkCmdN kernelFuel kEnv defs ss
        (Cmd.check laterConst HostType.nat) =
      some { env := kEnv, defs := defs, ss := ss } :=
  rfl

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
  And.intro
    (kernelCheckD_one_later_litString_false env defs ss)
    (dest_checkCmdN_later_litString_kernelFuel env defs ss)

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
  And.intro
    (kernelCheckD_one_later_litBool_false env defs ss)
    (dest_checkCmdN_later_litBool_kernelFuel env defs ss)

theorem later_var_kernelCheckD_vs_dest
    (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ 0) kEnv defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterVar HostType.nat
      ] = false)
      (checkCmdN kernelFuel kEnv defs ss
          (Cmd.check laterVar HostType.nat) =
        some { env := kEnv, defs := defs, ss := ss }) :=
  And.intro
    (kernelCheckD_one_later_var_false defs ss)
    (dest_checkCmdN_later_var_kernelFuel defs ss)

theorem later_const_kernelCheckD_vs_dest
    (defs : DefEnv) (ss : Structs) :
    And
      (kernelCheckD (Nat.succ 0) kEnv defs ss [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterConst HostType.nat
      ] = false)
      (checkCmdN kernelFuel kEnv defs ss
          (Cmd.check laterConst HostType.nat) =
        some { env := kEnv, defs := defs, ss := ss }) :=
  And.intro
    (kernelCheckD_one_later_const_false defs ss)
    (dest_checkCmdN_later_const_kernelFuel defs ss)

/-- Dest stepFn of a later String check uses kernelFuel, not remaining 0. -/
theorem dest_stepFn_later_litString :
    stepFn
        (Config.go emptyEnvState
          [Cmd.check (Term.litString "") HostType.string]) =
      Config.go emptyEnvState [] :=
  rfl

theorem dest_stepFn_later_litBool :
    stepFn
        (Config.go emptyEnvState
          [Cmd.check (Term.litBool true) HostType.bool]) =
      Config.go emptyEnvState [] :=
  rfl

theorem dest_stepFn_later_var :
    stepFn
        (Config.go kEnvState
          [Cmd.check laterVar HostType.nat]) =
      Config.go kEnvState [] :=
  rfl

theorem dest_stepFn_later_const :
    stepFn
        (Config.go kEnvState
          [Cmd.check laterConst HostType.nat]) =
      Config.go kEnvState [] :=
  rfl

/-- Product remaining 0 Faults a later String check. Dest stepFn accepts. -/
theorem later_litString_execGo_zero_vs_dest_stepFn :
    And
      (isFault
        (execGo 0 emptyEnvState
          [Cmd.check (Term.litString "") HostType.string]) = true)
      (isFault
        (stepFn
          (Config.go emptyEnvState
            [Cmd.check (Term.litString "") HostType.string])) = false) :=
  And.intro rfl rfl

theorem later_litBool_execGo_zero_vs_dest_stepFn :
    And
      (isFault
        (execGo 0 emptyEnvState
          [Cmd.check (Term.litBool true) HostType.bool]) = true)
      (isFault
        (stepFn
          (Config.go emptyEnvState
            [Cmd.check (Term.litBool true) HostType.bool])) = false) :=
  And.intro rfl rfl

theorem later_var_execGo_zero_vs_dest_stepFn :
    And
      (isFault
        (execGo 0 kEnvState
          [Cmd.check laterVar HostType.nat]) = true)
      (isFault
        (stepFn
          (Config.go kEnvState
            [Cmd.check laterVar HostType.nat])) = false) :=
  And.intro rfl rfl

theorem later_const_execGo_zero_vs_dest_stepFn :
    And
      (isFault
        (execGo 0 kEnvState
          [Cmd.check laterConst HostType.nat]) = true)
      (isFault
        (stepFn
          (Config.go kEnvState
            [Cmd.check laterConst HostType.nat])) = false) :=
  And.intro rfl rfl

theorem later_litNat_execGo_zero_vs_dest_stepFn :
    And
      (isFault
        (execGo 0 emptyEnvState
          [Cmd.check (Term.litNat 0) HostType.nat]) = true)
      (isFault
        (stepFn
          (Config.go emptyEnvState
            [Cmd.check (Term.litNat 0) HostType.nat])) = false) :=
  And.intro rfl rfl

/-- Dest walk of dummy then String check uses kernelFuel on both commands. -/
theorem later_litString_stepCheckD_true :
    stepCheckD emptyEnvState [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.litString "") HostType.string
    ] = true :=
  rfl

theorem later_litBool_stepCheckD_true :
    stepCheckD emptyEnvState [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.litBool true) HostType.bool
    ] = true :=
  rfl

theorem later_var_stepCheckD_true :
    stepCheckD kEnvState [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterVar HostType.nat
    ] = true :=
  rfl

theorem later_const_stepCheckD_true :
    stepCheckD kEnvState [
      Cmd.importModule (n "Dummy"),
      Cmd.check laterConst HostType.nat
    ] = true :=
  rfl

theorem later_litNat_stepCheckD_true :
    stepCheckD emptyEnvState [
      Cmd.importModule (n "Dummy"),
      Cmd.check (Term.litNat 0) HostType.nat
    ] = true :=
  rfl

/-- Product remaining-fuel walk disagrees with dest kernelFuel walk. -/
theorem later_litString_kernelCheckD_vs_stepCheckD :
    And
      (kernelCheckD (Nat.succ 0) [] [] [] [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litString "") HostType.string
      ] = false)
      (stepCheckD emptyEnvState [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litString "") HostType.string
      ] = true) :=
  And.intro
    (kernelCheckD_one_later_litString_false [] [] [])
    later_litString_stepCheckD_true

theorem later_litBool_kernelCheckD_vs_stepCheckD :
    And
      (kernelCheckD (Nat.succ 0) [] [] [] [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litBool true) HostType.bool
      ] = false)
      (stepCheckD emptyEnvState [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litBool true) HostType.bool
      ] = true) :=
  And.intro
    (kernelCheckD_one_later_litBool_false [] [] [])
    later_litBool_stepCheckD_true

theorem later_var_kernelCheckD_vs_stepCheckD :
    And
      (kernelCheckD (Nat.succ 0) kEnv [] [] [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterVar HostType.nat
      ] = false)
      (stepCheckD kEnvState [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterVar HostType.nat
      ] = true) :=
  And.intro
    (kernelCheckD_one_later_var_false [] [])
    later_var_stepCheckD_true

theorem later_const_kernelCheckD_vs_stepCheckD :
    And
      (kernelCheckD (Nat.succ 0) kEnv [] [] [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterConst HostType.nat
      ] = false)
      (stepCheckD kEnvState [
        Cmd.importModule (n "Dummy"),
        Cmd.check laterConst HostType.nat
      ] = true) :=
  And.intro
    (kernelCheckD_one_later_const_false [] [])
    later_const_stepCheckD_true

theorem later_litNat_kernelCheckD_vs_stepCheckD :
    And
      (kernelCheckD (Nat.succ 0) [] [] [] [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litNat 0) HostType.nat
      ] = false)
      (stepCheckD emptyEnvState [
        Cmd.importModule (n "Dummy"),
        Cmd.check (Term.litNat 0) HostType.nat
      ] = true) :=
  And.intro
    (kernelCheckD_one_later_lit_check_false [] [] [])
    later_litNat_stepCheckD_true

/-- Dest C PanicFreeAOT remains. Later litNat dest never panics. -/
theorem dest_c_blocker_and_later_litNat_never_panics :
    And (destCPanicFreeAotProved = false)
      (Not
        (configPanicOutcome
            (execStepN (laterLitNatCheckModule.commands.length + 1)
              (startConfig laterLitNatCheckModule)) =
          ProductPanicOutcome.panic)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_litNat_module_dest_never_panics

theorem dest_c_blocker_and_later_litString_never_panics :
    And (destCPanicFreeAotProved = false)
      (Not
        (configPanicOutcome
            (execStepN (laterLitStringCheckModule.commands.length + 1)
              (startConfig laterLitStringCheckModule)) =
          ProductPanicOutcome.panic)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_litString_module_dest_never_panics

theorem dest_c_blocker_and_later_litBool_never_panics :
    And (destCPanicFreeAotProved = false)
      (Not
        (configPanicOutcome
            (execStepN (laterLitBoolCheckModule.commands.length + 1)
              (startConfig laterLitBoolCheckModule)) =
          ProductPanicOutcome.panic)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_litBool_module_dest_never_panics

theorem dest_c_blocker_and_later_var_never_panics :
    And (destCPanicFreeAotProved = false)
      (Not
        (configPanicOutcome
            (execStepN (laterVarCheckModule.commands.length + 1)
              (startConfig laterVarCheckModule)) =
          ProductPanicOutcome.panic)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_var_module_dest_never_panics

theorem dest_c_blocker_and_later_const_never_panics :
    And (destCPanicFreeAotProved = false)
      (Not
        (configPanicOutcome
            (execStepN (laterConstCheckModule.commands.length + 1)
              (startConfig laterConstCheckModule)) =
          ProductPanicOutcome.panic)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_const_module_dest_never_panics

/-- Product remaining fuel 0 disagrees with dest kernelFuel on later litNat.
    Dest C PanicFreeAOT remains unproved. Dest C is Quant write set. -/
theorem dest_c_blocker_and_later_litNat_kernelCheckD_vs_dest :
    And (destCPanicFreeAotProved = false)
      (And
        (kernelCheckD (Nat.succ 0) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.litNat 0) HostType.nat
        ] = false)
        (checkCmdN kernelFuel [] [] []
            (Cmd.check (Term.litNat 0) HostType.nat) =
          some { env := [], defs := [], ss := [] })) :=
  And.intro dest_c_panic_free_aot_unproved
    (later_lit_check_kernelCheckD_vs_dest [] [] [])

/-- Product remaining 0 Faults later litNat. Dest stepFn uses kernelFuel. -/
theorem dest_c_blocker_and_later_litNat_execGo_vs_dest_stepFn :
    And (destCPanicFreeAotProved = false)
      (And
        (isFault
          (execGo 0 emptyEnvState
            [Cmd.check (Term.litNat 0) HostType.nat]) = true)
        (isFault
          (stepFn
            (Config.go emptyEnvState
              [Cmd.check (Term.litNat 0) HostType.nat])) = false)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_litNat_execGo_zero_vs_dest_stepFn

/-- Product remaining-fuel walk disagrees with dest kernelFuel walk. -/
theorem dest_c_blocker_and_later_litNat_kernelCheckD_vs_stepCheckD :
    And (destCPanicFreeAotProved = false)
      (And
        (kernelCheckD (Nat.succ 0) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.litNat 0) HostType.nat
        ] = false)
        (stepCheckD emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.litNat 0) HostType.nat
        ] = true)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_litNat_kernelCheckD_vs_stepCheckD

/-- Product remaining fuel 0 disagrees with dest kernelFuel on later litString.
    Dest C PanicFreeAOT remains unproved. Dest C is Quant write set. -/
theorem dest_c_blocker_and_later_litString_kernelCheckD_vs_dest :
    And (destCPanicFreeAotProved = false)
      (And
        (kernelCheckD (Nat.succ 0) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.litString "") HostType.string
        ] = false)
        (checkCmdN kernelFuel [] [] []
            (Cmd.check (Term.litString "") HostType.string) =
          some { env := [], defs := [], ss := [] })) :=
  And.intro dest_c_panic_free_aot_unproved
    (later_litString_kernelCheckD_vs_dest [] [] [])

theorem dest_c_blocker_and_later_litString_execGo_vs_dest_stepFn :
    And (destCPanicFreeAotProved = false)
      (And
        (isFault
          (execGo 0 emptyEnvState
            [Cmd.check (Term.litString "") HostType.string]) = true)
        (isFault
          (stepFn
            (Config.go emptyEnvState
              [Cmd.check (Term.litString "") HostType.string])) = false)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_litString_execGo_zero_vs_dest_stepFn

theorem dest_c_blocker_and_later_litString_kernelCheckD_vs_stepCheckD :
    And (destCPanicFreeAotProved = false)
      (And
        (kernelCheckD (Nat.succ 0) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.litString "") HostType.string
        ] = false)
        (stepCheckD emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.litString "") HostType.string
        ] = true)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_litString_kernelCheckD_vs_stepCheckD

/-- Product remaining fuel 0 disagrees with dest kernelFuel on later litBool.
    Dest C PanicFreeAOT remains unproved. Dest C is Quant write set. -/
theorem dest_c_blocker_and_later_litBool_kernelCheckD_vs_dest :
    And (destCPanicFreeAotProved = false)
      (And
        (kernelCheckD (Nat.succ 0) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.litBool true) HostType.bool
        ] = false)
        (checkCmdN kernelFuel [] [] []
            (Cmd.check (Term.litBool true) HostType.bool) =
          some { env := [], defs := [], ss := [] })) :=
  And.intro dest_c_panic_free_aot_unproved
    (later_litBool_kernelCheckD_vs_dest [] [] [])

theorem dest_c_blocker_and_later_litBool_execGo_vs_dest_stepFn :
    And (destCPanicFreeAotProved = false)
      (And
        (isFault
          (execGo 0 emptyEnvState
            [Cmd.check (Term.litBool true) HostType.bool]) = true)
        (isFault
          (stepFn
            (Config.go emptyEnvState
              [Cmd.check (Term.litBool true) HostType.bool])) = false)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_litBool_execGo_zero_vs_dest_stepFn

theorem dest_c_blocker_and_later_litBool_kernelCheckD_vs_stepCheckD :
    And (destCPanicFreeAotProved = false)
      (And
        (kernelCheckD (Nat.succ 0) [] [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.litBool true) HostType.bool
        ] = false)
        (stepCheckD emptyEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check (Term.litBool true) HostType.bool
        ] = true)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_litBool_kernelCheckD_vs_stepCheckD

/-- Product remaining fuel 0 disagrees with dest kernelFuel on later var.
    Dest C PanicFreeAOT remains unproved. Dest C is Quant write set. -/
theorem dest_c_blocker_and_later_var_kernelCheckD_vs_dest :
    And (destCPanicFreeAotProved = false)
      (And
        (kernelCheckD (Nat.succ 0) kEnv [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterVar HostType.nat
        ] = false)
        (checkCmdN kernelFuel kEnv [] []
            (Cmd.check laterVar HostType.nat) =
          some { env := kEnv, defs := [], ss := [] })) :=
  And.intro dest_c_panic_free_aot_unproved
    (later_var_kernelCheckD_vs_dest [] [])

theorem dest_c_blocker_and_later_var_execGo_vs_dest_stepFn :
    And (destCPanicFreeAotProved = false)
      (And
        (isFault
          (execGo 0 kEnvState
            [Cmd.check laterVar HostType.nat]) = true)
        (isFault
          (stepFn
            (Config.go kEnvState
              [Cmd.check laterVar HostType.nat])) = false)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_var_execGo_zero_vs_dest_stepFn

theorem dest_c_blocker_and_later_var_kernelCheckD_vs_stepCheckD :
    And (destCPanicFreeAotProved = false)
      (And
        (kernelCheckD (Nat.succ 0) kEnv [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterVar HostType.nat
        ] = false)
        (stepCheckD kEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterVar HostType.nat
        ] = true)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_var_kernelCheckD_vs_stepCheckD

/-- Product remaining fuel 0 disagrees with dest kernelFuel on later const.
    Dest C PanicFreeAOT remains unproved. Dest C is Quant write set. -/
theorem dest_c_blocker_and_later_const_kernelCheckD_vs_dest :
    And (destCPanicFreeAotProved = false)
      (And
        (kernelCheckD (Nat.succ 0) kEnv [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterConst HostType.nat
        ] = false)
        (checkCmdN kernelFuel kEnv [] []
            (Cmd.check laterConst HostType.nat) =
          some { env := kEnv, defs := [], ss := [] })) :=
  And.intro dest_c_panic_free_aot_unproved
    (later_const_kernelCheckD_vs_dest [] [])

theorem dest_c_blocker_and_later_const_execGo_vs_dest_stepFn :
    And (destCPanicFreeAotProved = false)
      (And
        (isFault
          (execGo 0 kEnvState
            [Cmd.check laterConst HostType.nat]) = true)
        (isFault
          (stepFn
            (Config.go kEnvState
              [Cmd.check laterConst HostType.nat])) = false)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_const_execGo_zero_vs_dest_stepFn

theorem dest_c_blocker_and_later_const_kernelCheckD_vs_stepCheckD :
    And (destCPanicFreeAotProved = false)
      (And
        (kernelCheckD (Nat.succ 0) kEnv [] [] [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterConst HostType.nat
        ] = false)
        (stepCheckD kEnvState [
          Cmd.importModule (n "Dummy"),
          Cmd.check laterConst HostType.nat
        ] = true)) :=
  And.intro dest_c_panic_free_aot_unproved
    later_const_kernelCheckD_vs_stepCheckD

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
#guard panicFreeAotStepIsTyperSound == false
#guard laterCommandFuelMonotonicityProved == false
#guard destCPanicFreeAotProved == false

end SystemsLean.PanicFreeAotStepKindLit
