/-
SPDX-License-Identifier: Unlicense

UNIT_SURFACE host surface. Module: SystemsLean.MemoryPairMain
namespace SystemsLean.MemoryPairMain
not freestanding C. linear resource.

Lake executable slake-memory-pair is not a mill row. Mill fence stays 69.
Pairs scheduler SAMPLE lines with an independent monitor log by calling
SlakeCheckLogCompare.pairByNearestTimestamp, memoryPairInsideTolerance,
absDiffBytes, and absDiffPercentOfLarger.
`--slake-check-pid` and `--baseline-pid` read `/proc` and print two named
pids, RSS, and VmRSS. A same-pid pair is REJECTED self-pair. nix-daemon
is not slake-check. PackageTypecheck `--compile-one` counts as slake-check.
sleep is not a comparable Lean baseline. A second `--slake-check` is.
`--print-live` reprints the last quoted two-pid sample when one exists.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.lean clause 3.11.
Tool log lines use SystemsLean.ToolLog at the default threshold log.
-/

import SystemsLean.SlakeCheckLogCompare
import SystemsLean.ToolLog

-- toolLogWrite at defaultToolLogThreshold. Open failure keeps the caller's exit code.
def writeDefaultToolLog (level : ToolLogLevel) (message : String) : IO Unit := do
  let ms <- IO.monoMsNow
  try
    IO.FS.withFile "/dev/stderr" IO.FS.Mode.append fun handle =>
      toolLogWrite handle defaultToolLogThreshold level (toString ms) message
  catch _ =>
    pure ()

def usage : String :=
  "slake-memory-pair --slake-check-pid PID --baseline-pid PID\n" ++
  "slake-memory-pair --print-live\n" ++
  "slake-memory-pair --scheduler-log PATH --monitor-log PATH\n" ++
  "Named pids read /proc/<pid>/{comm,cmdline,statm,status}.\n" ++
  "slake-check cmdline must contain --slake-check, --compile-one,\n" ++
  "or slake-package-typecheck. baseline must be a Lean process.\n" ++
  "sleep is not a comparable Lean baseline.\n" ++
  "A second --slake-check is a valid baseline.\n" ++
  "Same pid is REJECTED self-pair. nix-daemon is not slake-check.\n" ++
  "Scheduler lines: SAMPLE ts=<sec> resident_bytes=<bytes>\n" ++
  "Monitor lines: ts=<sec> rss_kib=<kibibytes> " ++
  "or ts=<sec> resident_bytes=<bytes>\n" ++
  "rss_kib is converted to bytes by multiplying by 1024.\n"

structure PairArgs where
  schedulerLog : Option String
  monitorLog : Option String
  slakeCheckPid : Option Nat
  baselinePid : Option Nat
  printLive : Bool

def parsePairArgs (args : List String) : Except String PairArgs :=
  go {
    schedulerLog := none
    monitorLog := none
    slakeCheckPid := none
    baselinePid := none
    printLive := false
  } args
where
  go (acc : PairArgs) : List String -> Except String PairArgs
    | [] => Except.ok acc
    | "--" :: rest => go acc rest
    | "--scheduler-log" :: path :: rest =>
      go { acc with schedulerLog := some path } rest
    | "--monitor-log" :: path :: rest =>
      go { acc with monitorLog := some path } rest
    | "--slake-check-pid" :: n :: rest =>
      match n.toNat? with
      | some pid => go { acc with slakeCheckPid := some pid } rest
      | none => Except.error usage
    | "--baseline-pid" :: n :: rest =>
      match n.toNat? with
      | some pid => go { acc with baselinePid := some pid } rest
      | none => Except.error usage
    | "--print-live" :: rest =>
      go { acc with printLive := true } rest
    | _ => Except.error usage

def lineKVs (line : String) : List (Prod String String) :=
  (line.splitOn " ").filterMap SlakeCheckLogCompare.parseKV

def kvNat (key : String) (toks : List (Prod String String)) : Option Nat :=
  match toks with
  | [] => none
  | (k, v) :: rest =>
    if k == key then v.toNat? else kvNat key rest

def monitorSample (line : String) : Option SlakeCheckLogCompare.ResidentSample :=
  let toks := lineKVs line
  match kvNat "ts" toks with
  | none => none
  | some ts =>
    let bytes :=
      match kvNat "rss_kib" toks with
      | some kib => some (kib * 1024)
      | none => kvNat "resident_bytes" toks
    match bytes with
    | none => none
    | some resident => some { timestampSec := ts, residentBytes := resident }

def schedulerSample (line : String) : Option SlakeCheckLogCompare.ResidentSample :=
  if !String.startsWith line "SAMPLE " then
    none
  else
    let toks := lineKVs line
    match kvNat "ts" toks, kvNat "resident_bytes" toks with
    | some ts, some resident => some { timestampSec := ts, residentBytes := resident }
    | _, _ => none

def collect (parse : String -> Option SlakeCheckLogCompare.ResidentSample)
    (text : String) : List SlakeCheckLogCompare.ResidentSample :=
  (text.splitOn "\n").foldl (fun acc line =>
    match parse line with
    | none => acc
    | some sample => acc ++ [sample]) []

def meanOf : List Nat -> Nat
  | [] => 0
  | xs => xs.foldl (fun acc n => acc + n) 0 / xs.length

def maxOf (xs : List Nat) : Nat :=
  xs.foldl Nat.max 0

def timeOk (pair : SlakeCheckLogCompare.MemoryPair) : Bool :=
  let gap := SlakeCheckLogCompare.natAbsDiff
    pair.scheduler.timestampSec pair.monitor.timestampSec
  decide (gap <= SlakeCheckLogCompare.pairTimestampWindowSec)

structure PairFold where
  outside : Nat
  unpaired : Nat
  diffBytes : List Nat
  diffPercent : List Nat

def renderPair (sched : SlakeCheckLogCompare.ResidentSample)
    (paired : Option SlakeCheckLogCompare.MemoryPair) : String :=
  match paired with
  | none =>
    s!"UNPAIRED ts={sched.timestampSec} resident_bytes={sched.residentBytes} " ++
    "cause=outside-1-second-window\n"
  | some pair =>
    let inside := SlakeCheckLogCompare.memoryPairInsideTolerance pair
    let diffB := SlakeCheckLogCompare.absDiffBytes
      pair.scheduler.residentBytes pair.monitor.residentBytes
    let diffP := SlakeCheckLogCompare.absDiffPercentOfLarger
      pair.scheduler.residentBytes pair.monitor.residentBytes
    let cause :=
      if inside then "inside"
      else if timeOk pair then "byte-gap"
      else "timestamp-window"
    s!"PAIR ts={pair.scheduler.timestampSec} " ++
    s!"scheduler_bytes={pair.scheduler.residentBytes} " ++
    s!"monitor_bytes={pair.monitor.residentBytes} " ++
    s!"diff_bytes={diffB} diff_percent={diffP} " ++
    s!"inside={inside} cause={cause}\n"

def foldPair (acc : PairFold) (sched : SlakeCheckLogCompare.ResidentSample)
    (monitors : List SlakeCheckLogCompare.ResidentSample) : IO PairFold := do
  let paired := SlakeCheckLogCompare.pairByNearestTimestamp sched monitors
  IO.print (renderPair sched paired)
  match paired with
  | none =>
    return { acc with unpaired := acc.unpaired + 1 }
  | some pair =>
    let inside := SlakeCheckLogCompare.memoryPairInsideTolerance pair
    let diffB := SlakeCheckLogCompare.absDiffBytes
      pair.scheduler.residentBytes pair.monitor.residentBytes
    let diffP := SlakeCheckLogCompare.absDiffPercentOfLarger
      pair.scheduler.residentBytes pair.monitor.residentBytes
    return {
      acc with
      outside := acc.outside + (if inside then 0 else 1)
      diffBytes := acc.diffBytes ++ [diffB]
      diffPercent := acc.diffPercent ++ [diffP]
    }

def words (line : String) : List String :=
  (line.splitOn " ").filter fun word => word != ""

/-- `ps -o rss=` and `/proc/<pid>/status` VmRSS use a leading space or tab,
    the kibibyte count, and a unit. Trim before parsing. -/
def parseLeadingNat (text : String) : Option Nat :=
  let trimmed := text.trimAscii.copy
  match words trimmed with
  | n :: _ => n.toNat?
  | [] => none

def cmdlineTokens (cmdline : String) : List String :=
  let nulSplit :=
    (cmdline.splitOn (String.singleton (Char.ofNat 0))).filter fun t => t != ""
  nulSplit.foldl (fun acc t =>
    acc ++ ((t.splitOn " ").filter fun x => x != "")) []

def hasToken (needle : String) : List String -> Bool
  | [] => false
  | t :: rest => t == needle || hasToken needle rest

def hasNeedle (needle hay : String) : Bool :=
  decide ((hay.splitOn needle).length >= 2)

def cmdlineMarksNativeTypecheck (cmdline : String) : Bool :=
  (cmdlineTokens cmdline).any fun t => hasNeedle "slake-package-typecheck" t

/-- slake-check argv, PackageTypecheck `--compile-one`, or the native typecheck ELF. -/
def cmdlineMarksSlakeCheck (cmdline : String) : Bool :=
  let toks := cmdlineTokens cmdline
  hasToken "--slake-check" toks || hasToken "--compile-one" toks ||
    cmdlineMarksNativeTypecheck cmdline

def slakeCheckMark (cmdline : String) : String :=
  let toks := cmdlineTokens cmdline
  if hasToken "--compile-one" toks then "--compile-one"
  else if hasToken "--slake-check" toks then "--slake-check"
  else if cmdlineMarksNativeTypecheck cmdline then "native-typecheck"
  else "none"

def commLooksLikeSleep (comm : String) : Bool :=
  comm.trimAscii.copy == "sleep"

def cmdlineLooksLikeSleep (cmd : String) : Bool :=
  hasToken "sleep" (cmdlineTokens cmd)

/-- Host `lean` argv or a slake-check-class cmdline. -/
def cmdlineMarksLeanBaseline (cmdline : String) : Bool :=
  cmdlineMarksSlakeCheck cmdline || hasToken "lean" (cmdlineTokens cmdline)

def isNixDaemonComm (comm : String) : Bool :=
  comm.trimAscii.copy == "nix-daemon"

def distinctProcessPair (checkPid baselinePid : Nat) : Bool :=
  decide (checkPid != baselinePid)

/-- None means slake-check versus a Lean baseline. sleep is rejected. -/
def rejectReason (checkPid baselinePid : Nat)
    (checkComm baselineComm checkCmd baselineCmd : String) : Option String :=
  if !distinctProcessPair checkPid baselinePid then
    some "self-pair"
  else if isNixDaemonComm checkComm then
    some "slake-check-is-nix-daemon"
  else if !cmdlineMarksSlakeCheck checkCmd then
    some "slake-check-cmdline-missing"
  else if commLooksLikeSleep baselineComm || cmdlineLooksLikeSleep baselineCmd then
    some "baseline-is-sleep"
  else if !cmdlineMarksLeanBaseline baselineCmd then
    some "baseline-not-lean"
  else
    none

def fieldAfterLabel (label : String) (line : String) : Option String :=
  let pref := label ++ ":"
  if String.startsWith line pref then
    some (String.drop line pref.length).copy
  else
    none

def parseVmRssKib (status : String) : Option Nat :=
  let rec go : List String -> Option Nat
    | [] => none
    | line :: rest =>
      match fieldAfterLabel "VmRSS" line with
      | some restLine => parseLeadingNat restLine
      | none => go rest
  go (status.splitOn "\n")

/-- Second field of `/proc/<pid>/statm` is RSS pages. Pages are 4096 bytes. -/
def parseStatmRssKib (statm : String) : Option Nat :=
  match words statm.trimAscii.copy with
  | _size :: rssPages :: _ =>
    match rssPages.toNat? with
    | some pages => some (pages * 4)
    | none => none
  | _ => none

def renderNamedPairText
    (checkPid baselinePid : Nat)
    (checkComm baselineComm : String)
    (checkRssKib baselineRssKib : Nat)
    (checkVmRssKib baselineVmRssKib : Nat)
    (checkCmd baselineCmd : String) : String :=
  let checkBytes := checkRssKib * 1024
  let baseBytes := baselineRssKib * 1024
  let diffB := SlakeCheckLogCompare.absDiffBytes checkBytes baseBytes
  let diffP := SlakeCheckLogCompare.absDiffPercentOfLarger checkBytes baseBytes
  let inside := SlakeCheckLogCompare.withinLockedTolerance checkBytes baseBytes
  let selfPair := decide (checkPid == baselinePid)
  s!"SLAKE_CHECK pid={checkPid} comm={checkComm.trimAscii.copy} " ++
    s!"mark={slakeCheckMark checkCmd} rss_kib={checkRssKib} " ++
    s!"vmrss_kib={checkVmRssKib} rss_bytes={checkBytes} " ++
    s!"vmrss_bytes={checkVmRssKib * 1024}\n" ++
  s!"BASELINE pid={baselinePid} comm={baselineComm.trimAscii.copy} " ++
    s!"mark={slakeCheckMark baselineCmd} rss_kib={baselineRssKib} " ++
    s!"vmrss_kib={baselineVmRssKib} rss_bytes={baseBytes} " ++
    s!"vmrss_bytes={baselineVmRssKib * 1024}\n" ++
  s!"PAIR slake_check_pid={checkPid} baseline_pid={baselinePid} " ++
    s!"slake_check_rss_bytes={checkBytes} baseline_rss_bytes={baseBytes} " ++
    s!"diff_bytes={diffB} diff_percent={diffP} inside={inside} " ++
    s!"self_pair={selfPair}\n"

structure ProcRss where
  pid : Nat
  comm : String
  cmdline : String
  rssKib : Nat
  vmRssKib : Nat

def parseProcRss (pid : Nat) (status comm cmdline statm : String) : Option ProcRss :=
  match parseStatmRssKib statm, parseVmRssKib status with
  | some rss, some vm =>
    some {
      pid
      comm := comm.trimAscii.copy
      cmdline
      rssKib := rss
      vmRssKib := vm
    }
  | _, _ => none

def readProcText (pid : Nat) (name : String) : IO (Option String) := do
  try
    let text <- IO.FS.readFile s!"/proc/{pid}/{name}"
    return some text
  catch _ =>
    return none

def loadProcRss (pid : Nat) : IO (Option ProcRss) := do
  let status <- readProcText pid "status"
  let comm <- readProcText pid "comm"
  let cmdline <- readProcText pid "cmdline"
  let statm <- readProcText pid "statm"
  match status, comm, cmdline, statm with
  | some st, some co, some cmd, some sm =>
    return parseProcRss pid st co cmd sm
  | _, _, _, _ => return none

-- Fixture pair for #guard only. Two pids. Not a live sample.
-- slake-check cmdline has --slake-check. Baseline does not.
def fixtureNul : String := String.singleton (Char.ofNat 0)
def fixtureSlakeCheckPid : Nat := 11
def fixtureBaselinePid : Nat := 22
def fixtureSlakeCheckComm : String := "slake-bootstrap"
def fixtureBaselineComm : String := "lean"
def fixtureSlakeCheckCmd : String :=
  "--slake-check" ++ fixtureNul ++ "SystemsLean.MemoryPairMain"
def fixtureBaselineCmd : String := "lean"
def fixtureRssKib : Nat := 10000
def fixtureVmRssKib : Nat := 10000
def fixturePairTimestampSec : Nat := 1
def fixtureSchedulerSampleLine : String :=
  "SAMPLE ts=1 resident_bytes=10240000"
def fixtureMonitorSampleLine : String :=
  "ts=1 rss_kib=10000"

-- guard_parseLeadingNat_vmrss_tab
#guard parseLeadingNat "\t38656 kB" == some 38656

-- guard_parseStatmRssKib_pages_to_kib
#guard parseStatmRssKib "100 2500 1 0 0 0 0\n" == some 10000

-- guard_parseVmRssKib_status
#guard parseVmRssKib "Name:\tlean\nVmRSS:\t10000 kB\n" == some 10000

-- guard_cmdlineMarksSlakeCheck_nul_token
#guard cmdlineMarksSlakeCheck fixtureSlakeCheckCmd == true

-- guard_cmdlineMarksSlakeCheck_compile_one
#guard cmdlineMarksSlakeCheck "elf --compile-one SystemsLean.Foo" == true

-- guard_cmdlineMarksSlakeCheck_nix_daemon_false
#guard cmdlineMarksSlakeCheck "nix-daemon --daemon" == false

-- guard_cmdlineMarksSlakeCheck_native_typecheck_elf
#guard cmdlineMarksSlakeCheck
    "/mnt/hdd/projects/iso/build/package-typecheck/slake-package-typecheck" == true

-- guard_slakeCheckMark_native_typecheck
#guard slakeCheckMark
    "/mnt/hdd/projects/iso/build/package-typecheck/slake-package-typecheck" ==
    "native-typecheck"

-- guard_just_typecheck_is_not_slake_check
#guard cmdlineMarksSlakeCheck "just slake-typecheck-src-systems" == false

-- guard_reject_nix_daemon_self_pair
#guard rejectReason 1904 1904 "nix-daemon" "nix-daemon"
    "nix-daemon" "nix-daemon" == some "self-pair"

-- guard_reject_same_pid_even_with_slake_check
#guard rejectReason 7 7 "slake-bootstrap" "slake-bootstrap"
    fixtureSlakeCheckCmd fixtureSlakeCheckCmd == some "self-pair"

-- guard_named_pair_two_pids_ok
#guard rejectReason fixtureSlakeCheckPid fixtureBaselinePid
    fixtureSlakeCheckComm fixtureBaselineComm
    fixtureSlakeCheckCmd fixtureBaselineCmd == none

-- guard_reject_sleep_baseline
#guard rejectReason fixtureSlakeCheckPid 23 "slake-bootstrap" "sleep"
    fixtureSlakeCheckCmd "sleep 40" == some "baseline-is-sleep"

-- guard_reject_non_lean_baseline
#guard rejectReason fixtureSlakeCheckPid 24 "slake-bootstrap" "bash"
    fixtureSlakeCheckCmd "bash" == some "baseline-not-lean"

-- guard_render_self_pair_flag_true
#guard hasNeedle "self_pair=true"
    (renderNamedPairText 1904 1904 "nix-daemon" "nix-daemon"
      38656 38656 38656 38656 "nix-daemon" "nix-daemon")

-- guard_render_named_two_pids
#guard
  let text := renderNamedPairText
    fixtureSlakeCheckPid fixtureBaselinePid
    fixtureSlakeCheckComm fixtureBaselineComm
    fixtureRssKib fixtureRssKib fixtureVmRssKib fixtureVmRssKib
    fixtureSlakeCheckCmd fixtureBaselineCmd
  hasNeedle "SLAKE_CHECK pid=11" text &&
    hasNeedle "BASELINE pid=22" text &&
    hasNeedle "self_pair=false" text &&
    hasNeedle "mark=--slake-check" text &&
    hasNeedle "mark=none" text &&
    hasNeedle "inside=true" text

-- guard_fixture_rss_kib_times_1024
#guard fixtureRssKib * 1024 == 10240000

-- guard_fixture_within_one_percent
#guard
  SlakeCheckLogCompare.withinLockedTolerance
    (fixtureRssKib * 1024) (fixtureRssKib * 1024) == true

-- guard_fixture_parsers_and_timestamp_window
#guard
  match schedulerSample fixtureSchedulerSampleLine,
      monitorSample fixtureMonitorSampleLine with
  | some sched, some mon =>
    match SlakeCheckLogCompare.pairByNearestTimestamp sched [mon] with
    | some pair =>
      timeOk pair &&
        SlakeCheckLogCompare.memoryPairInsideTolerance pair &&
        sched.timestampSec == fixturePairTimestampSec &&
        mon.timestampSec == fixturePairTimestampSec &&
        sched.residentBytes == fixtureRssKib * 1024 &&
        mon.residentBytes == fixtureRssKib * 1024
    | none => false
  | _, _ => false

-- Live two-pid sample on surmount-2 2026-12-26T02:06:31Z.
-- slake-check: pid 837831 comm slake-package-t. STAT TNl. Threads 2.
-- cmdline: /mnt/hdd/projects/iso/build/package-typecheck/slake-package-typecheck --slake-check SystemsLean.LivePair
-- RSS is `ps -o rss=` kibibytes 48696. VmRSS kibibytes 48696.
-- statm RSS pages 12174 times 4 kibibytes = 48696.
-- baseline: pid 837832 comm slake-package-t. STAT TNl. Threads 2.
-- cmdline: /mnt/hdd/projects/iso/build/package-typecheck/slake-package-typecheck --slake-check SystemsLean.LoadPair
-- RSS kibibytes 48748. VmRSS kibibytes 48748.
-- statm RSS pages 12187 times 4 kibibytes = 48748.
-- Spec: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.lean clause 3.11.
-- Log: /mnt/hdd/projects/iso/var/memory-pair-lean-baseline-l3.log
-- sha256: 7ef812e770757e99f615ec95efb780c97d542038d99d4a2e0b893d5d7c1b8ed5
-- Distinct pids. Not a nix-daemon self-pair. Not sleep. Timestamp gap is 0.
-- Each process RSS matches that process VmRSS (diff 0, inside 1 percent).
-- 48696 * 1024 = 49864704.
-- 48748 * 1024 = 49917952.
-- diff = 53248. larger = 49917952.
-- diff * 100 = 5324800. larger * 1 = 49917952.
-- 5324800 <= 49917952 is true, so the two-process pair is inside 1 percent.
-- Truncated percent of the larger is 0.
def livePairSampled : Bool := true
def liveSlakeCheckPid : Nat := 837831
def liveBaselinePid : Nat := 837832
def liveSlakeCheckComm : String := "slake-package-t"
def liveBaselineComm : String := "slake-package-t"
def liveSlakeCheckCmd : String :=
  "/mnt/hdd/projects/iso/build/package-typecheck/slake-package-typecheck --slake-check SystemsLean.LivePair"
def liveBaselineCmd : String :=
  "/mnt/hdd/projects/iso/build/package-typecheck/slake-package-typecheck --slake-check SystemsLean.LoadPair"
def liveSlakeCheckRssKib : Nat := 48696
def liveBaselineRssKib : Nat := 48748
def liveSlakeCheckVmRssKib : Nat := 48696
def liveBaselineVmRssKib : Nat := 48748
def livePairTimestampSec : Nat := 1798250791
def liveSchedulerSampleLine : String :=
  "SAMPLE ts=1798250791 resident_bytes=49864704"
def liveMonitorSampleLine : String :=
  "ts=1798250791 rss_kib=48748"

#guard livePairSampled == true
#guard distinctProcessPair liveSlakeCheckPid liveBaselinePid == true
#guard liveSlakeCheckPid == 837831
#guard liveBaselinePid == 837832
#guard liveSlakeCheckRssKib * 1024 == 49864704
#guard liveBaselineRssKib * 1024 == 49917952
#guard liveSlakeCheckRssKib == liveSlakeCheckVmRssKib
#guard liveBaselineRssKib == liveBaselineVmRssKib
#guard cmdlineMarksSlakeCheck liveSlakeCheckCmd == true
#guard cmdlineMarksSlakeCheck liveBaselineCmd == true
#guard cmdlineMarksLeanBaseline liveSlakeCheckCmd == true
#guard cmdlineMarksLeanBaseline liveBaselineCmd == true
#guard slakeCheckMark liveSlakeCheckCmd == "--slake-check"
#guard slakeCheckMark liveBaselineCmd == "--slake-check"
#guard rejectReason liveSlakeCheckPid liveBaselinePid
    liveSlakeCheckComm liveBaselineComm
    liveSlakeCheckCmd liveBaselineCmd == none
#guard
  SlakeCheckLogCompare.withinLockedTolerance
    (liveSlakeCheckRssKib * 1024) (liveBaselineRssKib * 1024) == true
#guard hasNeedle "self_pair=false"
    (renderNamedPairText
      liveSlakeCheckPid liveBaselinePid
      liveSlakeCheckComm liveBaselineComm
      liveSlakeCheckRssKib liveBaselineRssKib
      liveSlakeCheckVmRssKib liveBaselineVmRssKib
      liveSlakeCheckCmd liveBaselineCmd)
#guard
  match schedulerSample liveSchedulerSampleLine,
      monitorSample liveMonitorSampleLine with
  | some sched, some mon =>
    match SlakeCheckLogCompare.pairByNearestTimestamp sched [mon] with
    | some pair =>
      timeOk pair &&
        SlakeCheckLogCompare.memoryPairInsideTolerance pair &&
        sched.timestampSec == livePairTimestampSec &&
        mon.timestampSec == livePairTimestampSec &&
        sched.residentBytes == liveSlakeCheckRssKib * 1024 &&
        mon.residentBytes == liveBaselineRssKib * 1024
    | none => false
  | _, _ => false

def runLogPair (schedPath monPath : String) : IO UInt32 := do
  if schedPath == monPath then
    writeDefaultToolLog ToolLogLevel.error "memory-pair monitor-is-scheduler-log"
    IO.eprintln "REJECTED monitor-is-scheduler-log"
    return 1
  else
    let schedText <- IO.FS.readFile schedPath
    let monText <- IO.FS.readFile monPath
    let schedulers := collect schedulerSample schedText
    let monitors := collect monitorSample monText
    if schedulers.isEmpty then
      writeDefaultToolLog ToolLogLevel.error "memory-pair scheduler log has no SAMPLE lines"
      IO.eprintln "scheduler log has no SAMPLE resident_bytes lines"
      return 2
    else
      let mut acc : PairFold :=
        { outside := 0, unpaired := 0, diffBytes := [], diffPercent := [] }
      for sample in schedulers do
        let next <- foldPair acc sample monitors
        acc := next
      let count := schedulers.length
      IO.println
        (s!"PAIRS count={count} inside={count - acc.unpaired - acc.outside} " ++
          s!"outside={acc.outside} unpaired={acc.unpaired}")
      IO.println
        (s!"DIFF_BYTES mean={meanOf acc.diffBytes} max={maxOf acc.diffBytes}")
      IO.println
        (s!"DIFF_PERCENT mean={meanOf acc.diffPercent} max={maxOf acc.diffPercent}")
      if acc.unpaired == 0 && acc.outside == 0 then
        return 0
      else
        writeDefaultToolLog ToolLogLevel.warn
          s!"memory-pair outside={acc.outside} unpaired={acc.unpaired}"
        return 1

def printProcPair (check baseline : ProcRss) : IO Unit :=
  IO.print (renderNamedPairText
    check.pid baseline.pid check.comm baseline.comm
    check.rssKib baseline.rssKib check.vmRssKib baseline.vmRssKib
    check.cmdline baseline.cmdline)

def runNamedPids (checkPid baselinePid : Nat) : IO UInt32 := do
  let check? <- loadProcRss checkPid
  let base? <- loadProcRss baselinePid
  match check?, base? with
  | none, _ =>
    writeDefaultToolLog ToolLogLevel.error "memory-pair slake-check /proc missing"
    IO.eprintln s!"REJECTED missing-proc pid={checkPid}"
    return 1
  | _, none =>
    writeDefaultToolLog ToolLogLevel.error "memory-pair baseline /proc missing"
    IO.eprintln s!"REJECTED missing-proc pid={baselinePid}"
    return 1
  | some check, some baseline =>
    printProcPair check baseline
    match rejectReason check.pid baseline.pid check.comm baseline.comm
        check.cmdline baseline.cmdline with
    | some reason =>
      writeDefaultToolLog ToolLogLevel.error s!"memory-pair rejected {reason}"
      IO.eprintln s!"REJECTED {reason}"
      return 1
    | none =>
      let checkBytes := check.rssKib * 1024
      let baseBytes := baseline.rssKib * 1024
      if SlakeCheckLogCompare.withinLockedTolerance checkBytes baseBytes then
        return 0
      else
        writeDefaultToolLog ToolLogLevel.warn "memory-pair outside one percent"
        return 1

def runPrintLive : IO UInt32 := do
  if !livePairSampled then
    writeDefaultToolLog ToolLogLevel.error "memory-pair live-pair-not-sampled"
    IO.eprintln "REJECTED live-pair-not-sampled"
    return 1
  else
    IO.print (renderNamedPairText
      liveSlakeCheckPid liveBaselinePid
      liveSlakeCheckComm liveBaselineComm
      liveSlakeCheckRssKib liveBaselineRssKib
      liveSlakeCheckVmRssKib liveBaselineVmRssKib
      liveSlakeCheckCmd liveBaselineCmd)
    match rejectReason liveSlakeCheckPid liveBaselinePid
        liveSlakeCheckComm liveBaselineComm
        liveSlakeCheckCmd liveBaselineCmd with
    | some reason =>
      IO.eprintln s!"REJECTED {reason}"
      return 1
    | none =>
      let checkBytes := liveSlakeCheckRssKib * 1024
      let baseBytes := liveBaselineRssKib * 1024
      if SlakeCheckLogCompare.withinLockedTolerance checkBytes baseBytes then
        return 0
      else
        return 1

def main (args : List String) : IO UInt32 := do
  writeDefaultToolLog ToolLogLevel.log "memory-pair start"
  match parsePairArgs args with
  | Except.error msg =>
    writeDefaultToolLog ToolLogLevel.error "memory-pair argument error"
    IO.eprintln msg
    return 2
  | Except.ok parsed =>
    match parsed.slakeCheckPid, parsed.baselinePid, parsed.printLive,
        parsed.schedulerLog, parsed.monitorLog with
    | some checkPid, some baselinePid, _, _, _ =>
      runNamedPids checkPid baselinePid
    | none, none, true, _, _ =>
      runPrintLive
    | none, none, false, some schedPath, some monPath =>
      runLogPair schedPath monPath
    | _, _, _, _, _ =>
      writeDefaultToolLog ToolLogLevel.error "memory-pair missing log path"
      IO.eprintln usage
      return 2
