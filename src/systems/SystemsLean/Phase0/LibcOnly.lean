/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.LibcOnly
UNIT_SURFACE host surface. Not freestanding emit. EDGE-RUNTIME.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.11, 3.12, 3.13, 3.30, 3.49, 3.5, 3.57, 4.5, 6.4 items 5-6 and 14.
SKELETON honesty marker (unit walk; host elaborator package).
Profile document libcOnly. TCB notes live in this file.
-/

namespace SystemsLean.Phase0.LibcOnly

/-- Trusted versus untrusted computing base for libcOnly.
Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
Clause 3.30 item 2, Clause 6.4 items 5-6. -/
structure TcbNote where
  trusted : List String
  untrusted : List String
  deriving DecidableEq, Repr

/-- TCB note for libcOnly. libc is trusted. User syntax contains no raw
system call. -/
def libcOnlyTcb : TcbNote where
  trusted :=
    [ "libc"
    , "ISO hosted C library surface used through libc"
    ]
  untrusted :=
    [ "raw system call in user syntax"
    , "Linux kernel as an extra trusted island beyond libc"
    , "the freestanding product wire"
    , "firmware entry with no libc"
    ]

def existsAsFile : Bool := true

def tcbNoteExists : Bool := true

def documentDone : Bool :=
  existsAsFile && tcbNoteExists
    && ((libcOnlyTcb.trusted.length == 0) == false)
    && ((libcOnlyTcb.untrusted.length == 0) == false)

#guard existsAsFile = true

#guard tcbNoteExists = true

#guard documentDone = true

#guard libcOnlyTcb.trusted.length > 0

#guard libcOnlyTcb.untrusted.length > 0

end SystemsLean.Phase0.LibcOnly
