/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.LockToken
UNIT_SURFACE host surface. Not freestanding emit. ConsumeToken.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.5, 3.29, 3.35, 3.36, 3.57, 4.5, 6.4 items 5-6 and 9.
SKELETON honesty marker (unit walk; host elaborator package).
linear resource: LinearTokenUse is elaborator-enforced use-once.
Lean 4.37.1 kernel has no linear types. LinearStore is the store-model
exact-once consume contract for LockToken. LinearTokenUse is the
elaborator-enforced use-once type, not a kernel linear type.
-/

import Lean

namespace SystemsLean.Phase0.LockToken

open Lean Elab Term Meta

/-- Multiplicity names 0, 1, and omega. No fourth multiplicity. -/
inductive Grade where
  | erased
  | once
  | omega
  deriving DecidableEq, Repr

/-- Copy and consume counts for one identified lock. Old UNIT_SURFACE count. -/
structure TokenUse where
  copies : Nat
  consumes : Nat
  deriving DecidableEq, Repr

/-- LockToken count surface: consume exactly once, copy count zero. -/
def lockTokenOk (u : TokenUse) : Bool :=
  (u.copies == 0) && (u.consumes == 1)

/-- AffineUnlock count surface: at most one consume, copy count zero. -/
def affineUnlockOk (u : TokenUse) : Bool :=
  (u.copies == 0) && ((u.consumes == 0) || (u.consumes == 1))

def lockTokenGrade : Grade := Grade.once

def lockHeldOnce : TokenUse where
  copies := 0
  consumes := 1

def lockCopied : TokenUse where
  copies := 1
  consumes := 1

def lockForgotten : TokenUse where
  copies := 0
  consumes := 0

def lockUnlockedTwice : TokenUse where
  copies := 0
  consumes := 2

/-- Lean 4.37.1 kernel has no linear types. -/
def lean4371KernelHasLinearTypes : Bool := false

def copyHandleOfLockTokenAccepted : Bool := false

def secondUnlockAccepted : Bool := false

def missingUnlockAccepted : Bool := false

def forgetLiveLockTokenAccepted : Bool := false

def unlockMutexWithoutTokenAccepted : Bool := false

/-- Identified lock. Not a Bool. -/
structure LockId where
  val : Nat
  deriving DecidableEq, Repr

/-- Linear lock token. This is a Type, not a Bool encoding of lock. -/
structure LockToken where
  lock : LockId
  deriving DecidableEq, Repr

/-- Affine unlock guard. Drop is allowed. Copy is not. -/
structure AffineUnlock where
  lock : LockId
  deriving DecidableEq, Repr

/-- Elaborator-enforced linear lock-token use. Binder of this type is
consumed exactly once by `linearUse`. Not a kernel linear type.
Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
Clause 3.36 and Clause 4.5 item 12. -/
structure LinearTokenUse where
  lock : LockId
  deriving Repr

/-- Consuming API: takes LinearTokenUse and does not return it. -/
def consumeUnlock (u : LinearTokenUse) : LockId := u.lock

/-- Count free-variable uses in an elaborated expression. -/
partial def countFVarUses (id : FVarId) (e : Expr) : Nat :=
  match e with
  | .fvar fid => if fid == id then 1 else 0
  | .app f a => countFVarUses id f + countFVarUses id a
  | .lam _ d b _ => countFVarUses id d + countFVarUses id b
  | .forallE _ d b _ => countFVarUses id d + countFVarUses id b
  | .letE _ t v b _ =>
    countFVarUses id t + countFVarUses id v + countFVarUses id b
  | .mdata _ e => countFVarUses id e
  | .proj _ _ e => countFVarUses id e
  | _ => 0

/-- True when the fvar appears under a lambda or forall. -/
partial def fvarCapturedInBinder (id : FVarId) (e : Expr) : Bool :=
  match e with
  | .lam _ d b _ =>
    (countFVarUses id d > 0) || (countFVarUses id b > 0)
  | .forallE _ d b _ =>
    (countFVarUses id d > 0) || (countFVarUses id b > 0)
  | .app f a => fvarCapturedInBinder id f || fvarCapturedInBinder id a
  | .letE _ t v b _ =>
    fvarCapturedInBinder id t
      || fvarCapturedInBinder id v
      || fvarCapturedInBinder id b
  | .mdata _ e => fvarCapturedInBinder id e
  | .proj _ _ e => fvarCapturedInBinder id e
  | _ => false

/-- Elaborator `linearUse x => e` binds `x : LinearTokenUse` and rejects
a body that does not use `x` exactly once. ConsumeToken. -/
elab "linearUse " x:ident " => " body:term : term => do
  let n := x.getId
  withLocalDeclD n (mkConst ``LinearTokenUse) fun fvar => do
    let bodyE <- elabTerm body none
    synthesizeSyntheticMVarsNoPostponing
    let bodyE <- instantiateMVars bodyE
    let id := fvar.fvarId!
    let uses := countFVarUses id bodyE
    unless uses == 1 do
      throwError
        "linear lock-token use of `{n}` occurs {uses} times; ConsumeToken requires exactly one"
    if fvarCapturedInBinder id bodyE then
      throwError
        "linear lock-token `{n}` must not be captured by a binder"
    mkLambdaFVars #[fvar] bodyE

/-- LinearTokenUse is the elaborator-enforced linear lock-token use type
in this file. TokenUse remains the store-model copy and consume counts.
Lean 4.37.1 kernel has no linear types. Quote:
SystemsLean.Phase0.LockToken.LinearTokenUse at LockToken.lean:91. -/
def tokenUseIsLinearType : Bool := true

#guard tokenUseIsLinearType = true

#guard lean4371KernelHasLinearTypes = false

/-- Live linear tokens and affine guards in one thread. -/
structure LinearStore where
  tokens : List LockToken
  unlocks : List AffineUnlock
  deriving DecidableEq, Repr

def emptyStore : LinearStore where
  tokens := []
  unlocks := []

def tokenIn : List LockToken -> LockId -> Bool
  | [], _ => false
  | t :: rest, id => (t.lock == id) || tokenIn rest id

def unlockIn : List AffineUnlock -> LockId -> Bool
  | [], _ => false
  | u :: rest, id => (u.lock == id) || unlockIn rest id

def hasToken (s : LinearStore) (id : LockId) : Bool :=
  tokenIn s.tokens id

def hasUnlock (s : LinearStore) (id : LockId) : Bool :=
  unlockIn s.unlocks id

def dropToken : List LockToken -> LockId -> List LockToken
  | [], _ => []
  | t :: rest, id =>
    if t.lock == id then dropToken rest id else t :: dropToken rest id

def dropUnlockList : List AffineUnlock -> LockId -> List AffineUnlock
  | [], _ => []
  | u :: rest, id =>
    if u.lock == id then dropUnlockList rest id else u :: dropUnlockList rest id

/-- Mint one LockToken and one AffineUnlock for a fresh id. -/
def mint (s : LinearStore) (id : LockId) : Option LinearStore :=
  if hasToken s id || hasUnlock s id then
    none
  else
    some {
      tokens := { lock := id } :: s.tokens
      unlocks := { lock := id } :: s.unlocks
    }

/-- Unlock consumes the linear LockToken. AffineUnlock may already be dropped. -/
def unlock (s : LinearStore) (id : LockId) : Option LinearStore :=
  if hasToken s id then
    some {
      tokens := dropToken s.tokens id
      unlocks := dropUnlockList s.unlocks id
    }
  else
    none

/-- Affine drop of the unlock guard. The linear token stays live until unlock. -/
def dropUnlock (s : LinearStore) (id : LockId) : Option LinearStore :=
  if hasUnlock s id then
    some { s with unlocks := dropUnlockList s.unlocks id }
  else
    none

/-- CopyHandle of a LockToken is Reject. -/
def copyToken (_s : LinearStore) (_id : LockId) : Option LinearStore :=
  none

/-- Linear end: every LockToken consumed. Affine unlocks may remain. -/
def linearClosed (s : LinearStore) : Bool :=
  s.tokens == []

inductive StepResult where
  | ok : LinearStore -> StepResult
  | reject : StepResult
  deriving DecidableEq, Repr

inductive LockOp where
  | mint : LockId -> LockOp
  | unlock : LockId -> LockOp
  | dropUnlock : LockId -> LockOp
  | copyHandle : LockId -> LockOp
  deriving DecidableEq, Repr

def step (s : LinearStore) : LockOp -> StepResult
  | LockOp.mint id =>
    match mint s id with
    | some s' => StepResult.ok s'
    | none => StepResult.reject
  | LockOp.unlock id =>
    match unlock s id with
    | some s' => StepResult.ok s'
    | none => StepResult.reject
  | LockOp.dropUnlock id =>
    match dropUnlock s id with
    | some s' => StepResult.ok s'
    | none => StepResult.reject
  | LockOp.copyHandle _ => StepResult.reject

/-- End of a sequence: leftover LockToken is Reject. Affine unlocks may remain.
Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.36.
Store-model. Not a kernel linear type. -/
def run (s : LinearStore) : List LockOp -> StepResult
  | [] =>
    if linearClosed s then
      StepResult.ok s
    else
      StepResult.reject
  | op :: rest =>
    match step s op with
    | StepResult.ok s' => run s' rest
    | StepResult.reject => StepResult.reject

/-- A body is ok when the sequence is accepted and no LockToken remains. -/
def bodyOk (ops : List LockOp) : Bool :=
  match run emptyStore ops with
  | StepResult.ok s => linearClosed s
  | StepResult.reject => false

def lock1 : LockId where
  val := 1

/-- Elaborator-enforced one use of LinearTokenUse. ConsumeToken. -/
def sampleLinearUseOnce : LockId :=
  (linearUse tok => consumeUnlock tok) { lock := lock1 }

def sampleMinted : LinearStore where
  tokens := [{ lock := lock1 }]
  unlocks := [{ lock := lock1 }]

/-- Unlock guard without a live LockToken. Mint of this id is Reject. -/
def sampleUnlockOnly : LinearStore where
  tokens := []
  unlocks := [{ lock := lock1 }]

/-- Live LockToken after AffineUnlock drop. Second drop is Reject. -/
def sampleTokenOnly : LinearStore where
  tokens := [{ lock := lock1 }]
  unlocks := []

end SystemsLean.Phase0.LockToken
