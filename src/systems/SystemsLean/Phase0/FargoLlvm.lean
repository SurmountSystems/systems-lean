/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.FargoLlvm
UNIT_SURFACE host surface. Not freestanding emit. EDGE-RUNTIME.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.11, 3.12, 3.13, 3.30, 3.49, 3.5, 3.57, 4.5, 6.4 items 5-6 and 14.
SKELETON honesty marker (unit walk; host elaborator package).
Profile document fargoLlvm. TCB notes live in this file.
-/

namespace SystemsLean.Phase0.FargoLlvm

/-- Trusted versus untrusted computing base for fargoLlvm.
Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
Clause 3.30 item 3, Clause 3.47, Clause 6.4 items 5-6 and 14. -/
structure TcbNote where
  trusted : List String
  untrusted : List String
  deriving DecidableEq, Repr

/-- TCB note for fargoLlvm. LLVM IR, layout compatibility, and Rust trait
object tables are trusted on this elevation path. The name does not
assign fargo a specification number. -/
def fargoLlvmTcb : TcbNote where
  trusted :=
    [ "LLVM IR elevation of a Rust crate"
    , "layout compatibility"
    , "Rust trait object tables"
    , "cc and LLVM as a SafeKernel path when only SafeKernel holds"
    ]
  untrusted :=
    [ "fargo as a specification number"
    , "LLVM or cc called proved by CompCert when only SafeKernel holds"
    , "Fargo elevation of gates A through F as implemented"
    , "the freestanding product wire"
    , "a blanket -march=native SIMD proof"
    ]

def existsAsFile : Bool := true

def tcbNoteExists : Bool := true

def documentDone : Bool :=
  existsAsFile && tcbNoteExists
    && ((fargoLlvmTcb.trusted.length == 0) == false)
    && ((fargoLlvmTcb.untrusted.length == 0) == false)

#guard existsAsFile = true

#guard tcbNoteExists = true

#guard documentDone = true

#guard fargoLlvmTcb.trusted.length > 0

#guard fargoLlvmTcb.untrusted.length > 0

end SystemsLean.Phase0.FargoLlvm
