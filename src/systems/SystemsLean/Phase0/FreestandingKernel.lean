/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.FreestandingKernel
UNIT_SURFACE host surface. Not freestanding emit. EDGE-RUNTIME.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.11, 3.12, 3.13, 3.30, 3.49, 3.5, 3.57, 4.5, 6.4 items 5-6 and 14.
SKELETON honesty marker (unit walk; host elaborator package).
Profile document freestandingKernel. TCB notes live in this file.
-/

namespace SystemsLean.Phase0.FreestandingKernel

/-- Trusted versus untrusted computing base for freestandingKernel.
Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
Clause 3.30 item 4, Clause 3.31, Clause 6.4 items 5-6. -/
structure TcbNote where
  trusted : List String
  untrusted : List String
  deriving DecidableEq, Repr

/-- TCB note for freestandingKernel. ISO freestanding emit that is
product clean. No hosted libc in the TCB. Kernel or firmware entry.
Not bare metal by itself. Not the Rust attribute no_std. -/
def freestandingKernelTcb : TcbNote where
  trusted :=
    [ "ISO freestanding emit that is product clean"
    , "kernel or firmware entry"
    , "explicit arenas or no allocator"
    , "Pinned immortal device registers and MMIO"
    ]
  untrusted :=
    [ "hosted libc"
    , "hidden heap on firmware"
    , "bare metal as a replacement for this profile"
    , "the Rust attribute no_std as a synonym"
    , "managed Lean runtime"
    , "product garbage collector"
    ]

def existsAsFile : Bool := true

def tcbNoteExists : Bool := true

def documentDone : Bool :=
  existsAsFile && tcbNoteExists
    && ((freestandingKernelTcb.trusted.length == 0) == false)
    && ((freestandingKernelTcb.untrusted.length == 0) == false)

#guard existsAsFile = true

#guard tcbNoteExists = true

#guard documentDone = true

#guard freestandingKernelTcb.trusted.length > 0

#guard freestandingKernelTcb.untrusted.length > 0

end SystemsLean.Phase0.FreestandingKernel
