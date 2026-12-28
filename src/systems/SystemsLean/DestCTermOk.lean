/-
  Dest C checkCmdN twin. Dest C CHECK/DEF/DEFBIND use dest checkTermN
  (inferTermN then hostTypeEq), not termOkN. Dest inferTermN is a
  subset of Lean inferTermN. dest C has no LET tag (Term.let_ is none).
  destCMatchesLeanCheckCmdN stays false:
  dest C missing instance_/syntax_/
  macro_rules_/class_/abbrev_/axiom_/example_/mutual_/universe_,
  dest C DEF is not checkFunBodyN, dest C import does not special-case
  SystemsLean.Mult/Erasure/Types, dest C has no LET tag.
  Dest C Config tags are go, done, fault. Dest C stepFn never assigns
  panic. destCPanicFreeAotProved stays false: dest C is Quant write
  set. Dest-C-twin never panics is not dest C PanicFreeAOT.
  iris-lean is not a dependency.
  No sorry.
  SPDX: Unlicense
  UNIT_SURFACE host surface. RUNTIME-FS. Module: SystemsLean.DestCTermOk
  not freestanding C. EDGE-RUNTIME. SKELETON honesty marker.
-/

import SystemsLean.HostKernel
import SystemsLean.HostKernelReduce

namespace SystemsLean.DestCTermOk

open SystemsLean.HostTerm
open SystemsLean.HostKernel
open SystemsLean.HostKernelReduce

def occupancy : Nat := 49
def slakeOwnsPackageTypecheck : Bool := false
def irisLeanRequired : Bool := false
def fullHost : Bool := false
def systemsLeanReadyForUse : Bool := false

/-- Dest remaining-fuel later-command monotonicity is DestRemainingFuel.
    This module does not redo that Nat.le proof. -/
def laterCommandFuelMonotonicityProved : Bool := true

/-- Dest C has dest checkTermN (subset). Not Lean checkCmdN.
    Remaining disagreements: dest C has no LET tag, dest C DEF is not
    checkFunBodyN, dest C import does not seed Mult/Erasure/Types,
    dest C instance_/syntax_ and empty defBind disagree, dest C missing
    macro_rules_/class_/abbrev_/axiom_/example_/mutual_/universe_.
    Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
    Clause 3.21, Clause 3.24, Clause 6.4 item 8. -/
def destCMatchesLeanCheckCmdN : Bool := false

/-- Dest C emits slake_HostKernel_checkTermN. Not dest C matching Lean. -/
def destCEmitsCheckTermN : Bool := true

/-- Dest C is Quant write set. Dest-C-twin never panics is not dest C. -/
def destCPanicFreeAotProved : Bool := false

inductive DestCTag where
  | go
  | done
  | fault
  deriving DecidableEq, Repr

/-- Dest C Config has a fuel field. Lean HostKernel.Config does not. -/
structure DestCConfig where
  tag : DestCTag
  st : EnvState
  rest : List Cmd
  fuel : Nat

def destCIsFault (cfg : DestCConfig) : Bool :=
  match cfg.tag with
  | DestCTag.fault => true
  | DestCTag.go => false
  | DestCTag.done => false

/-- Dest C evalInStep always returns 1. -/
def destCEvalInStep (_defs : DefEnv) (_c : Cmd) : Bool := true

/-- Dest C binder walk is foldl (cons as dest C walks the list). Lean
    checkCmdN defBind is foldr. Remaining disagreement. -/
def destCExtendBinders (env : Env) : List (Prod Name HostType) -> Env
  | [] => env
  | (nm, ty) :: rest => destCExtendBinders ((nm.raw, ty) :: env) rest

/-- Dest C slake_HostKernel_inferTermN. Subset of Lean inferTermN.
    No rfl / isSome / isEmpty / judgeBy / judgeTactic / forwardMain /
    iteType extras / List.all / structLit without expected named.
    Dest C has no LET tag. Term.let_ is none. -/
def destCInferTermN :
    Nat -> Env -> DefEnv -> Structs -> Option HostType -> Term -> Option HostType
  | 0, _, _, _, _, _ => none
  | Nat.succ fuel, env, defs, ss, expected, t =>
    match t with
    | Term.litNat _ => some HostType.nat
    | Term.litString _ => some HostType.string
    | Term.litBool _ => some HostType.bool
    | Term.none_ =>
      match expected with
      | some (HostType.option e) => some (HostType.option e)
      | _ => none
    | Term.some_ u =>
      let innerExp : Option HostType :=
        match expected with
        | some (HostType.option e) => some e
        | _ => none
      match destCInferTermN fuel env defs ss innerExp u with
      | some ty => some (HostType.option ty)
      | none => none
    | Term.var x => lookupEnv env x.raw
    | Term.const x => lookupEnv env x.raw
    | Term.app f a =>
      match destCInferTermN fuel env defs ss none f with
      | some (HostType.arrow d c) =>
        match destCInferTermN fuel env defs ss (some d) a with
        | some aty => if hostTypeEq aty d then some c else none
        | none => none
      | _ => none
    | Term.match_ scrut arms =>
      match destCInferTermN fuel env defs ss none scrut with
      | none => none
      | some sty =>
        let rec inferArms : Nat -> List (Prod Pat Term) -> Option HostType
          | 0, _ | _, [] => none
          | Nat.succ m, (p, body) :: rest =>
            match bindPat env sty p with
            | none => none
            | some env2 =>
              match destCInferTermN m env2 defs ss expected body with
              | none => none
              | some bty =>
                match rest with
                | [] => some bty
                | _ =>
                  match inferArms m rest with
                  | some rty =>
                    if hostTypeEq bty rty then some bty else none
                  | none => none
        inferArms fuel arms
    | Term.ite c t1 e =>
      match destCInferTermN fuel env defs ss (some HostType.bool) c with
      | some cty =>
        if !hostTypeEq cty HostType.bool then none
        else
          match destCInferTermN fuel env defs ss expected t1 with
          | some tty =>
            match destCInferTermN fuel env defs ss expected e with
            | some ety =>
              if hostTypeEq tty ety then some tty else none
            | none => none
          | none => none
      | none => none
    | Term.let_ _ _ _ => none
    | Term.decideEq a b =>
      match destCInferTermN fuel env defs ss none a with
      | none => none
      | some aty =>
        match destCInferTermN fuel env defs ss (some aty) b with
        | some bty =>
          if hostTypeEq aty bty then some HostType.bool else none
        | none => none
    | Term.proj obj field =>
      match destCInferTermN fuel env defs ss none obj with
      | none => none
      | some (HostType.named x) =>
        if x.raw == "List" then
          if field.raw == "length" then some HostType.nat
          else if field.raw == "isEmpty" then some HostType.bool
          else
            match lookupStruct ss x.raw field.raw with
            | some fty => some fty
            | none =>
              match lookupEnv env field.raw with
              | some (HostType.arrow d c) =>
                if hostTypeEq d (HostType.named x) then some c else none
              | _ => none
        else
          match lookupStruct ss x.raw field.raw with
          | some fty => some fty
          | none =>
            match lookupEnv env field.raw with
            | some (HostType.arrow d c) =>
              if hostTypeEq d (HostType.named x) then some c else none
            | _ => none
      | some HostType.string =>
        if field.raw == "isEmpty" then some HostType.bool
        else
          match lookupEnv env field.raw with
          | some (HostType.arrow d c) =>
            if hostTypeEq d HostType.string then some c else none
          | _ => none
      | some oty =>
        match lookupEnv env field.raw with
        | some (HostType.arrow d c) =>
          if hostTypeEq d oty then some c else none
        | _ => none
    | Term.structLit fs =>
      match expected with
      | some (HostType.named x) =>
        match lookupStructDecl ss x.raw with
        | none => none
        | some decl =>
          let rec checkFs : Nat -> List (Prod Name Term) -> Bool
            | 0, _ => false
            | _, [] => true
            | Nat.succ m, (fn, tm) :: rest =>
              match lookupField decl fn.raw with
              | none => false
              | some fty =>
                match destCInferTermN m env defs ss (some fty) tm with
                | some got =>
                  hostTypeEq got fty && checkFs m rest
                | none => false
          if fs.length == decl.length && checkFs fuel fs then
            some (HostType.named x)
          else
            none
      | _ => none

/-- Dest C slake_HostKernel_checkTermN: inferTermN with expected, then
    hostTypeEq. Not a rename of termOkN. -/
def destCCheckTermN (fuel : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (ty : HostType) (t : Term) : Bool :=
  match destCInferTermN fuel env defs ss (some ty) t with
  | some got => hostTypeEq got ty
  | none => false

/-- Dest C slake_HostKernel_checkCmdN. Import typechecks at fuel 0.
    Other Cmd tags fail at fuel 0. CHECK / DEF / DEFBIND use
    destCCheckTermN, not termOkN. Remaining Cmd tags fail. -/
def destCCheckCmdN (fuel : Nat) (st : EnvState) : Cmd -> Option EnvState :=
  fun c =>
    match c, fuel with
    | Cmd.importModule x, _ => if nameOk x then some st else none
    | _, 0 => none
    | Cmd.namespace x, Nat.succ _ => if nameOk x then some st else none
    | Cmd.endNamespace x, Nat.succ _ => if nameOk x then some st else none
    | Cmd.openNs _, Nat.succ _ => some st
    | Cmd.inductive_ name ctors _, Nat.succ _ =>
      if ctors.isEmpty then none
      else if !nameOk name then none
      else
        some
          {
            env := addCtors st.env (inductiveHostType name) ctors
            defs := st.defs
            ss := st.ss
          }
    | Cmd.def_ name (some ty) body, Nat.succ _ =>
      if nameOk name && hostTypeOk ty &&
          destCCheckTermN fuel st.env st.defs st.ss ty body then
        some
          {
            env := (name.raw, ty) :: st.env
            defs := consDef name.raw "" body st.defs
            ss := st.ss
          }
      else
        none
    | Cmd.def_ _ none _, Nat.succ _ => none
    | Cmd.check tm ty, Nat.succ _ =>
      if hostTypeOk ty &&
          destCCheckTermN fuel st.env st.defs st.ss ty tm then
        some st
      else
        none
    | Cmd.structure_ name fields _, Nat.succ _ =>
      if fields.isEmpty then none
      else if !nameOk name then none
      else
        some
          {
            env := st.env
            defs := st.defs
            ss :=
              (name.raw, fields.map (fun f => (f.name.raw, f.ty))) :: st.ss
          }
    | Cmd.defBind name bs ret body, Nat.succ _ =>
      match bs with
      | [] => none
      | (b, _) :: _ =>
        if nameOk name && hostTypeOk ret &&
            destCCheckTermN fuel (destCExtendBinders st.env bs)
              st.defs st.ss ret body then
          some
            {
              env := (name.raw, ret) :: st.env
              defs := consDef name.raw b.raw body st.defs
              ss := st.ss
            }
        else
          none
    | Cmd.instance_ _ _ _, Nat.succ _ => none
    | Cmd.syntax_ _ _, Nat.succ _ => none
    | Cmd.macro_rules_ _ _, Nat.succ _ => none
    | Cmd.class_ _ _ _, Nat.succ _ => none
    | Cmd.abbrev_ _ _, Nat.succ _ => none
    | Cmd.axiom_ _ _, Nat.succ _ => none
    | Cmd.example_ _ _, Nat.succ _ => none
    | Cmd.mutual_ _, Nat.succ _ => none
    | Cmd.universe_ _, Nat.succ _ => none

/-- One dest C step. Twin of dest C slake_HostKernel_stepFn. -/
def destCStepFn (before : DestCConfig) : DestCConfig :=
  match before.tag with
  | DestCTag.fault => before
  | DestCTag.done => before
  | DestCTag.go =>
    match before.rest with
    | [] =>
      {
        tag := DestCTag.done
        st := before.st
        rest := []
        fuel := before.fuel
      }
    | c :: rest =>
      match destCCheckCmdN before.fuel before.st c with
      | none =>
        {
          tag := DestCTag.fault
          st := before.st
          rest := []
          fuel := before.fuel
        }
      | some st2 =>
        match before.fuel with
        | 0 =>
          {
            tag := DestCTag.fault
            st := before.st
            rest := []
            fuel := before.fuel
          }
        | Nat.succ n =>
          if destCEvalInStep st2.defs c then
            { tag := DestCTag.go, st := st2, rest := rest, fuel := n }
          else
            {
              tag := DestCTag.fault
              st := before.st
              rest := []
              fuel := before.fuel
            }

/-- Multi-step dest C. Twin of dest C slake_HostKernel_execGo. -/
def destCExecGo (fuel : Nat) (st : EnvState) : List Cmd -> DestCConfig
  | [] =>
    { tag := DestCTag.done, st := st, rest := [], fuel := fuel }
  | c :: rest =>
    match destCCheckCmdN fuel st c with
    | none =>
      { tag := DestCTag.fault, st := st, rest := [], fuel := fuel }
    | some st2 =>
      match fuel with
      | 0 =>
        { tag := DestCTag.fault, st := st, rest := [], fuel := fuel }
      | Nat.succ n =>
        if destCEvalInStep st2.defs c then
          destCExecGo n st2 rest
        else
          { tag := DestCTag.fault, st := st, rest := [], fuel := fuel }

def destCExecN : Nat -> DestCConfig -> DestCConfig
  | 0, cfg => cfg
  | Nat.succ n, cfg => destCExecN n (destCStepFn cfg)

inductive DestCOutcome where
  | ok
  | faultIllegal
  | panic
  deriving DecidableEq, Repr

/-- Dest C header Config_tag is go, done, or fault. No panic tag. -/
def destCOutcome (cfg : DestCConfig) : DestCOutcome :=
  match cfg.tag with
  | DestCTag.done => DestCOutcome.ok
  | DestCTag.go => DestCOutcome.ok
  | DestCTag.fault => DestCOutcome.faultIllegal

/-- Dest-C-twin AOT never panics. Dest C Config has no panic constructor.
    This is not dest C PanicFreeAOT of dest C. -/
def DestCPanicFreeAot : Prop :=
  forall (cfg : DestCConfig),
    Not (destCOutcome cfg = DestCOutcome.panic)

theorem occupancy_stays_forty_nine : occupancy = 49 := rfl

theorem slake_owns_package_typecheck_false :
    slakeOwnsPackageTypecheck = false := rfl

theorem iris_lean_not_required : irisLeanRequired = false := rfl

theorem full_host_false : fullHost = false := rfl

theorem systems_lean_not_ready_for_use :
    systemsLeanReadyForUse = false := rfl

theorem later_command_fuel_monotonicity_bool_true :
    laterCommandFuelMonotonicityProved = true := rfl

theorem dest_c_does_not_match_lean_checkCmdN :
    destCMatchesLeanCheckCmdN = false := rfl

theorem dest_c_emits_checkTermN :
    destCEmitsCheckTermN = true := rfl

theorem dest_c_panic_free_aot_unproved :
    destCPanicFreeAotProved = false := rfl

theorem destCEvalInStep_true (defs : DefEnv) (c : Cmd) :
    destCEvalInStep defs c = true :=
  rfl

theorem destCCheckCmdN_zero (st : EnvState) (tm : Term) (ty : HostType) :
    destCCheckCmdN 0 st (Cmd.check tm ty) = none :=
  rfl

/-- Dest C fuel 0 Dummy import succeeds. Lean checkCmdN 0 Dummy import succeeds. -/
theorem dest_c_zero_fuel_import_agrees :
    And
      (destCCheckCmdN 0 emptyEnvState
          (Cmd.importModule (n "Dummy")) =
        some emptyEnvState)
      (checkCmdN 0 [] [] [] (Cmd.importModule (n "Dummy")) =
        some emptyEnvState) :=
  And.intro rfl rfl

/-- Dest C instance_ is none. Lean checkCmdN instance_ with a type succeeds. -/
theorem dest_c_instance_disagrees :
    And
      (destCCheckCmdN (Nat.succ 0) emptyEnvState
          (Cmd.instance_ (n "I") HostType.nat none) =
        none)
      (checkCmdN (Nat.succ 0) [] [] []
          (Cmd.instance_ (n "I") HostType.nat none) =
        some { env := [("I", HostType.nat)], defs := [], ss := [] }) :=
  And.intro rfl rfl

/-- Dest C check of litNat at Bool is dest checkTermN. Both dest and Lean
    reject. This is not dest C matching Lean checkCmdN. -/
theorem dest_c_check_litNat_at_bool_none :
    destCCheckCmdN (Nat.succ 0) emptyEnvState
        (Cmd.check (Term.litNat 0) HostType.bool) =
      none :=
  rfl

theorem dest_c_check_litNat_at_nat_some :
    destCCheckCmdN (Nat.succ 0) emptyEnvState
        (Cmd.check (Term.litNat 0) HostType.nat) =
      some emptyEnvState :=
  rfl

/-- Bool if is ite on (b = true). false = true is not definitional False.
    Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
    Clause 3.21. -/
theorem if_false_eq_true_else {t : Sort u} (a b : t) :
    (if false = true then a else b) = b :=
  ite_eq_right Bool.false_ne_true

/-- Lean checkCmdN on Cmd.check is the checkTermN Bool gate then okStep.
    Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
    Clause 3.21, Clause 6.4 item 8. -/
theorem checkCmdN_check_eq
    (fuel : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (tm : Term) (ty : HostType) :
    checkCmdN fuel env defs ss (Cmd.check tm ty) =
      (if checkTermN fuel env defs ss ty tm then okStep env defs ss
        else none) :=
  rfl

/-- Lean checkCmdN on Cmd.def_ with a type is checkFunBodyN then the
    isFunByBody hatch. Cite Clause 3.21, Clause 6.4 item 8. -/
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

theorem lean_checkCmdN_litNat_at_bool_none :
    checkCmdN (Nat.succ 0) [] [] []
        (Cmd.check (Term.litNat 0) HostType.bool) =
      none := by
  have hterm :
      checkTermN (Nat.succ 0) [] [] [] HostType.bool (Term.litNat 0) =
        false :=
    rfl
  rw [checkCmdN_check_eq, hterm, if_false_eq_true_else]

/-- dest C checkTermN and Lean checkCmdN both reject litNat at Bool. -/
theorem dest_c_check_litNat_at_bool_agrees_none :
    And
      (destCCheckCmdN (Nat.succ 0) emptyEnvState
          (Cmd.check (Term.litNat 0) HostType.bool) =
        none)
      (checkCmdN (Nat.succ 0) [] [] []
          (Cmd.check (Term.litNat 0) HostType.bool) =
        none) :=
  And.intro dest_c_check_litNat_at_bool_none
    lean_checkCmdN_litNat_at_bool_none

/-- Dest C defBind with no binders fails. Lean checkCmdN can accept. -/
theorem dest_c_defBind_empty_binders_none :
    destCCheckCmdN (Nat.succ 0) emptyEnvState
        (Cmd.defBind (n "k") [] HostType.nat (Term.litNat 0)) =
      none :=
  rfl

/-- Dest C has no LET tag. inferTermN on let_ is none. -/
theorem dest_c_let_none
    (n : Nat) (env : Env) (defs : DefEnv) (ss : Structs)
    (expected : Option HostType) (x : Name) (v b : Term) :
    destCInferTermN (Nat.succ n) env defs ss expected (Term.let_ x v b) =
      none :=
  rfl

/-- Bool equality is Decidable. Option EnvState is not: HostType has
    no DecidableEq, so native_decide cannot decide
    checkCmdN = some emptyEnvState. lookupEnv of n "x" is not rfl. -/
theorem checkTermN_let_litNat_var_nat :
    checkTermN (Nat.succ (Nat.succ 0)) [] [] [] HostType.nat
      (Term.let_ (n "x") (Term.litNat 0) (Term.var (n "x"))) = true := by
  native_decide

/-- Dest C has no LET tag, so destCInferTermN on Term.let_ is none.
    Lean inferTermN binds the let value and checks the body at fuel 2.
    native_decide is only the Bool checkTermN residual, then checkCmdN_check_eq.
    Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
    Clause 3.21, Clause 3.24, Clause 6.4 item 8. -/
theorem dest_c_check_let_litNat_disagrees :
    And
      (destCCheckCmdN (Nat.succ (Nat.succ 0)) emptyEnvState
          (Cmd.check
            (Term.let_ (n "x") (Term.litNat 0) (Term.var (n "x")))
            HostType.nat) =
        none)
      (checkCmdN (Nat.succ (Nat.succ 0)) [] [] []
          (Cmd.check
            (Term.let_ (n "x") (Term.litNat 0) (Term.var (n "x")))
            HostType.nat) =
        some emptyEnvState) :=
  And.intro rfl (by
    rw [checkCmdN_check_eq, checkTermN_let_litNat_var_nat]
    rfl)

/-- Dest C DEF uses destCCheckTermN at the given fuel. Lean checkFunBodyN
    spends one fuel before checkTermN. Fuel 1 Nat-literal def is dest some
    and Lean none: isFunByBody on litNat is false, so the hatch is
    nameOk && hostTypeOk && termOk && false. destCMatchesLeanCheckCmdN
    stays false. Cite Clause 3.21, Clause 6.4 item 8. -/
theorem dest_c_def_nat_litNat_fuel_one_disagrees :
    And
      (destCCheckCmdN (Nat.succ 0) emptyEnvState
          (Cmd.def_ (n "k") (some HostType.nat) (Term.litNat 0)) =
        some
          {
            env := [("k", HostType.nat)]
            defs := consDef "k" "" (Term.litNat 0) []
            ss := []
          })
      (checkCmdN (Nat.succ 0) [] [] []
          (Cmd.def_ (n "k") (some HostType.nat) (Term.litNat 0)) =
        none) :=
  And.intro (by rfl) (by
    have hbody :
        checkFunBodyN (Nat.succ 0) [] [] [] HostType.nat (Term.litNat 0) =
          false :=
      rfl
    have hby : isFunByBody (Term.litNat 0) = false := rfl
    have hgate :
        (nameOk (n "k") && hostTypeOk HostType.nat &&
          termOk (Term.litNat 0) && isFunByBody (Term.litNat 0)) = false := by
      rw [hby, Bool.and_false]
    rw [checkCmdN_def_some_eq, hbody, hgate, if_false_eq_true_else,
      if_false_eq_true_else])

/-- Dest C Mult import is nameOk only. Lean Mult import seeds seedMult
    and multDefEnv. destCMatchesLeanCheckCmdN stays false. -/
theorem dest_c_import_mult_seed_disagrees :
    And
      (destCCheckCmdN 0 emptyEnvState
          (Cmd.importModule (n "SystemsLean.Mult")) =
        some emptyEnvState)
      (checkCmdN 0 [] [] [] (Cmd.importModule (n "SystemsLean.Mult")) =
        some { env := seedMult [], defs := multDefEnv, ss := [] }) :=
  And.intro rfl rfl

/-- Dest C syntax_ is none. Lean checkCmdN syntax_ with a type succeeds. -/
theorem dest_c_syntax_disagrees :
    And
      (destCCheckCmdN (Nat.succ 0) emptyEnvState
          (Cmd.syntax_ (n "s") HostType.nat) =
        none)
      (checkCmdN (Nat.succ 0) [] [] []
          (Cmd.syntax_ (n "s") HostType.nat) =
        some { env := [("s", HostType.nat)], defs := [], ss := [] }) :=
  And.intro rfl rfl

theorem destCOutcome_never_panic (cfg : DestCConfig) :
    Not (destCOutcome cfg = DestCOutcome.panic) := by
  unfold destCOutcome
  split <;> intro h <;> cases h

theorem destCPanicFreeAot : DestCPanicFreeAot :=
  destCOutcome_never_panic

theorem destCStepFn_never_panic (cfg : DestCConfig) :
    Not (destCOutcome (destCStepFn cfg) = DestCOutcome.panic) :=
  destCOutcome_never_panic _

theorem destCExecGo_never_panic
    (fuel : Nat) (st : EnvState) (cmds : List Cmd) :
    Not
      (destCOutcome (destCExecGo fuel st cmds) = DestCOutcome.panic) :=
  destCOutcome_never_panic _

theorem destCExecN_never_panic (n : Nat) (cfg : DestCConfig) :
    Not (destCOutcome (destCExecN n cfg) = DestCOutcome.panic) :=
  destCOutcome_never_panic _

/-- Dest C AOT of a PanicFree walk still cannot panic. -/
theorem dest_c_panic_free_aot_of_any_walk
    (fuel : Nat) (st : EnvState) (cmds : List Cmd) :
    Not
      (destCOutcome (destCExecGo fuel st cmds) = DestCOutcome.panic) :=
  destCExecGo_never_panic fuel st cmds

#guard occupancy == 49
#guard slakeOwnsPackageTypecheck == false
#guard irisLeanRequired == false
#guard fullHost == false
#guard systemsLeanReadyForUse == false
#guard laterCommandFuelMonotonicityProved == true
#guard destCMatchesLeanCheckCmdN == false
#guard destCEmitsCheckTermN == true
#guard destCPanicFreeAotProved == false

end SystemsLean.DestCTermOk
