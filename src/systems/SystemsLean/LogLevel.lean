/-
SPDX-License-Identifier: Unlicense

UNIT_SURFACE host surface. Module: SystemsLean.LogLevel
not freestanding C. EDGE-PROP.
Logging.

Driver diagnostic levels for the Lean check driver.
This is not a freestanding C log runtime. No GC_malloc. No new C allocator.
FullHost stays false. slakeOwnsPackageTypecheck stays false.
occupancy 49. Mills 55 through 69 stay built.
-/

import Lean

namespace SystemsLean.LogLevel

/-- Severity, most severe first. `error` is 1 and `trace` is 5. -/
inductive Severity where
  | error
  | warn
  | info
  | debug
  | trace
  deriving DecidableEq, Repr

namespace Severity

/-- Numeric order. Error < Warn < Info < Debug < Trace. -/
def toNat : Severity -> Nat
  | .error => 1
  | .warn => 2
  | .info => 3
  | .debug => 4
  | .trace => 5

/-- Text of the level in the IO record. -/
def label : Severity -> String
  | .error => "error"
  | .warn => "warn"
  | .info => "info"
  | .debug => "debug"
  | .trace => "trace"

end Severity

instance : LT Severity where
  lt a b := a.toNat < b.toNat

instance : LE Severity where
  le a b := a.toNat <= b.toNat

instance : DecidableRel (fun a b : Severity => a < b) := fun a b =>
  inferInstanceAs (Decidable (a.toNat < b.toNat))

instance : DecidableRel (fun a b : Severity => a <= b) := fun a b =>
  inferInstanceAs (Decidable (a.toNat <= b.toNat))

/-- Default max. error, warn, and info are kept. debug and trace are not. -/
def defaultMax : Severity := .info

/-- A record is kept when its level is less than or equal to the max. -/
def kept (level maxLevel : Severity) : Bool :=
  decide (level.toNat <= maxLevel.toNat)

theorem severity_toNat :
    (Severity.error.toNat, Severity.warn.toNat, Severity.info.toNat,
      Severity.debug.toNat, Severity.trace.toNat) = (1, 2, 3, 4, 5) := rfl

theorem kept_at_defaultMax :
    (kept .error defaultMax, kept .warn defaultMax, kept .info defaultMax,
      kept .debug defaultMax, kept .trace defaultMax) =
      (true, true, true, false, false) := rfl

/-- Level, caller position, target, and fact. Lean IO text, not a C allocator. -/
structure Record where
  level : Severity
  file : String
  line : Nat
  target : String
  fact : String
  deriving Repr

def Record.render (r : Record) : String :=
  s!"{r.level.label} {r.file}:{r.line} target={r.target} {r.fact}"

def emit (r : Record) : IO Unit := do
  IO.eprintln (Record.render r)

private def severityTerm (level : Severity) :
    Lean.Elab.Term.TermElabM (Lean.TSyntax `term) :=
  match level with
  | .error => `(SystemsLean.LogLevel.Severity.error)
  | .warn => `(SystemsLean.LogLevel.Severity.warn)
  | .info => `(SystemsLean.LogLevel.Severity.info)
  | .debug => `(SystemsLean.LogLevel.Severity.debug)
  | .trace => `(SystemsLean.LogLevel.Severity.trace)

/-- Build the IO record, or `pure ()` when the level is above `defaultMax`.
    The omitted branch does not elaborate `msg`, so the fact is not typechecked. -/
private def expandLog (level : Severity) (ref : Lean.Syntax)
    (msg : Lean.TSyntax `term) : Lean.Elab.Term.TermElabM Lean.Expr := do
  if kept level defaultMax then
    let fileName <- Lean.getFileName
    let fileMap <- Lean.getFileMap
    let line :=
      match ref.getPos? with
      | some pos => (fileMap.toPosition pos).line
      | none => 0
    let levelStx <- severityTerm level
    let fileStx : Lean.TSyntax `term := { raw := Lean.Syntax.mkStrLit fileName }
    let lineStx : Lean.TSyntax `term := { raw := Lean.Syntax.mkNumLit (toString line) }
    let targetStx : Lean.TSyntax `term := { raw := Lean.Syntax.mkStrLit fileName }
    let expected <- Lean.Elab.Term.elabType (<- `(IO Unit))
    let stx <-
      `(SystemsLean.LogLevel.emit
        ({ level := $levelStx,
           file := $fileStx,
           line := $lineStx,
           target := $targetStx,
           fact := $msg } : SystemsLean.LogLevel.Record))
    Lean.Elab.Term.elabTerm stx (some expected)
  else
    -- Compile-time omission. `msg` is not spliced and is not typechecked.
    let expected <- Lean.Elab.Term.elabType (<- `(IO Unit))
    -- No `()` inside the quotation. That `)` closes `` `(...) `` and leaves `:`.
    Lean.Elab.Term.elabTerm (<- `(pure Unit.unit)) (some expected)

/-- Kept. File and line come from this syntax node. Target defaults to that path. -/
elab tk:"error!" msg:term : term => do
  expandLog .error tk msg

/-- Kept. File and line come from this syntax node. Target defaults to that path. -/
elab tk:"warn!" msg:term : term => do
  expandLog .warn tk msg

/-- Kept. Info is the default max, so this stays. -/
elab tk:"info!" msg:term : term => do
  expandLog .info tk msg

/-- Omitted at the default max. Expands to no work. The fact is not typechecked. -/
elab tk:"debug!" msg:term : term => do
  expandLog .debug tk msg

/-- Omitted at the default max. Expands to no work. The fact is not typechecked. -/
elab tk:"trace!" msg:term : term => do
  expandLog .trace tk msg

/-- `log! error "fact"`. The level name uses the same keep rule as the five macros. -/
elab tk:"log!" lvl:ident msg:term : term => do
  let level <-
    match lvl.getId with
    | `error => pure Severity.error
    | `warn => pure Severity.warn
    | `info => pure Severity.info
    | `debug => pure Severity.debug
    | `trace => pure Severity.trace
    | _ =>
      Lean.throwErrorAt lvl
        "log level must be error, warn, info, debug, or trace"
  expandLog level tk msg

end SystemsLean.LogLevel
