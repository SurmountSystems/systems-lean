/-
  CheckQuantitativeGrade calls the existing QTT judgment on grade values.
  Spec 0002 clause 3.5 is linear or affine use: exactly once or at most once.
  Grade 1 in this file is exactly once. An at-most-once accept stays absent.
  Rejecting an unused linear value is not clause 3.5 by itself.
  These declarations call SystemsLean.Mult. They do not scan source text.
  SPDX: Unlicense
  UNIT_SURFACE host surface. Module: SystemsLean.CheckQuantitativeGrade
  not freestanding C. linear resource.
  Occupancy grade.
-/

import SystemsLean.Mult

namespace SystemsLean.CheckQuantitativeGrade

open SystemsLean.Mult

/-- A grade-1 binder used once is ok. -/
def grade1UsedOnceOk : Bool :=
  match judgeBinder Mult.mult1 Mult.mult1 true with
  | .ok () => true
  | .error _ => false

/-- A grade-1 binder used twice is not ok. -/
def grade1UsedTwiceIsNotOk : Bool :=
  match judgeBinder Mult.mult1 Mult.multOmega true with
  | .ok _ => false
  | .error "linear value used twice" => true
  | .error _ => false

/-- A grade-1 binder used zero times is not an at-most-once accept. -/
def grade1UnusedIsNotOk : Bool :=
  match judgeBinder Mult.mult1 Mult.mult0 false with
  | .ok _ => false
  | .error "linear value not used" => true
  | .error _ => false

/-- A grade-0 binder demanded at runtime is an error. -/
def grade0DemandedAtRuntime : Bool :=
  match judgeBinder Mult.mult0 Mult.mult1 true with
  | .ok _ => false
  | .error "erased value demanded at runtime" => true
  | .error _ => false

/-- One runtime use of the named binder. -/
def usageOnce (var : String) : GradeUsage :=
  { ctx := [(var, Mult.mult1)]
    present := [var]
    runtimeAbsent := []
    sawExactOnce := false }

/-- applyLam accepts one use and records that the use was exactly once. -/
def applyLamOnceOk : Bool :=
  match applyLam "x" Mult.mult1 (usageOnce "x") with
  | .ok u => u.sawExactOnce && ctxAmount u.ctx "x" == Mult.mult0
  | .error _ => false

/-- applyApp adds two grade-1 uses. applyLam then rejects that sum. -/
def applyLamTwiceFromApp : Bool :=
  let summed := applyApp Mult.mult1 (usageOnce "x") (usageOnce "x")
  match applyLam "x" Mult.mult1 summed with
  | .ok _ => false
  | .error "linear value used twice" => true
  | .error _ => false

/-- An empty body leaves the grade-1 binder unused. -/
def applyLamUnused : Bool :=
  match applyLam "x" Mult.mult1 usageEmpty with
  | .ok _ => false
  | .error "linear value not used" => true
  | .error _ => false

/-- applyLam rejects a grade-0 binder that the body demands at runtime. -/
def applyLamErased : Bool :=
  match applyLam "x" Mult.mult0 (usageOnce "x") with
  | .ok _ => false
  | .error "erased value demanded at runtime" => true
  | .error _ => false

def checkExactlyOnce : Bool :=
  checkQuantitativeGrade GradeCase.exactlyOnce == "accepted exactly-once"

def checkUsedTwice : Bool :=
  checkQuantitativeGrade GradeCase.usedTwice == "linear value used twice"

def checkUnused : Bool :=
  checkQuantitativeGrade GradeCase.unused == "linear value not used"

def checkErased : Bool :=
  checkQuantitativeGrade GradeCase.erasedAtRuntime ==
    "erased value demanded at runtime"

/-- Weakening a grade-1 binder to zero uses is not accepted. -/
def atMostOnceAcceptAbsent : Bool :=
  match judgeBinder Mult.mult1 Mult.mult0 false with
  | .ok _ => false
  | .error _ => true

theorem grade1UsedOnceOk_true : grade1UsedOnceOk = true := by decide

theorem grade1UsedTwiceIsNotOk_true : grade1UsedTwiceIsNotOk = true := by decide

theorem grade1UnusedIsNotOk_true : grade1UnusedIsNotOk = true := by decide

theorem grade0DemandedAtRuntime_true : grade0DemandedAtRuntime = true := by decide

theorem applyLamOnceOk_true : applyLamOnceOk = true := by decide

theorem applyLamTwiceFromApp_true : applyLamTwiceFromApp = true := by decide

theorem applyLamUnused_true : applyLamUnused = true := by decide

theorem applyLamErased_true : applyLamErased = true := by decide

theorem checkExactlyOnce_true : checkExactlyOnce = true := by decide

theorem checkUsedTwice_true : checkUsedTwice = true := by decide

theorem checkUnused_true : checkUnused = true := by decide

theorem checkErased_true : checkErased = true := by decide

theorem atMostOnceAcceptAbsent_true : atMostOnceAcceptAbsent = true := by decide

end SystemsLean.CheckQuantitativeGrade
