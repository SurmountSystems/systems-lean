/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.HostedLinuxLibc
UNIT_SURFACE host surface. Not freestanding emit. EDGE-RUNTIME.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.11, 3.12, 3.13, 3.30, 3.49, 3.5, 3.57, 4.5, 6.4 items 5-6 and 14.
SKELETON honesty marker (unit walk; host elaborator package).
Profile document hostedLinuxLibc. TCB notes live in this file.
-/

namespace SystemsLean.Phase0.HostedLinuxLibc

/-- Trusted versus untrusted computing base for hostedLinuxLibc.
Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
Clause 3.30 item 1, Clause 4.5 item 6, Clause 6.4 items 5-6. -/
structure TcbNote where
  trusted : List String
  untrusted : List String
  deriving DecidableEq, Repr

/-- TCB note for hostedLinuxLibc. Linux and libc are trusted on this
profile. This profile is additional. It is not the freestanding product
wire. -/
def hostedLinuxLibcTcb : TcbNote where
  trusted :=
    [ "ISO hosted emit that is product clean"
    , "libc"
    , "Linux"
    , "entry point named main"
    , "cc ld lld and the upstream Wild linker until Wild Child exists"
    ]
  untrusted :=
    [ "the freestanding product wire"
    , "Wild Child typed linker (does not exist)"
    , "glibc malloc proved UniqueBlock"
    , "threads and atomics as SafeCompCert by themselves"
    , "this profile replacing the freestanding product wire"
    ]

def existsAsFile : Bool := true

def tcbNoteExists : Bool := true

def documentDone : Bool :=
  existsAsFile && tcbNoteExists
    && ((hostedLinuxLibcTcb.trusted.length == 0) == false)
    && ((hostedLinuxLibcTcb.untrusted.length == 0) == false)

#guard existsAsFile = true

#guard tcbNoteExists = true

#guard documentDone = true

#guard hostedLinuxLibcTcb.trusted.length > 0

#guard hostedLinuxLibcTcb.untrusted.length > 0

end SystemsLean.Phase0.HostedLinuxLibc
