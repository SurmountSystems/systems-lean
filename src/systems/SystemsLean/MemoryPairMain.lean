/-
SPDX-License-Identifier: Unlicense

UNIT_SURFACE host surface. Module: SystemsLean.MemoryPairMain
namespace SystemsLean.MemoryPairMain
not freestanding C. linear resource.

Lake executable slake-memory-pair.
Pairs scheduler SAMPLE lines with an independent monitor log by calling
SlakeCheckLogCompare.pairByNearestTimestamp, memoryPairInsideTolerance,
absDiffBytes, and absDiffPercentOfLarger.
Quotes one live paired RSS/memory sample. The executable does not sample
resident memory. It reads scheduler and monitor logs.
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
  "slake-memory-pair --scheduler-log PATH --monitor-log PATH\n" ++
  "Scheduler lines: SAMPLE ts=<sec> resident_bytes=<bytes>\n" ++
  "Monitor lines: ts=<sec> rss_kib=<kibibytes> " ++
  "or ts=<sec> resident_bytes=<bytes>\n" ++
  "rss_kib is converted to bytes by multiplying by 1024.\n"

structure PairArgs where
  schedulerLog : Option String
  monitorLog : Option String

def parsePairArgs (args : List String) : Except String PairArgs :=
  go { schedulerLog := none, monitorLog := none } args
where
  go (acc : PairArgs) : List String -> Except String PairArgs
    | [] => Except.ok acc
    | "--" :: rest => go acc rest
    | "--scheduler-log" :: path :: rest =>
      go { acc with schedulerLog := some path } rest
    | "--monitor-log" :: path :: rest =>
      go { acc with monitorLog := some path } rest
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

-- Live paired RSS/memory sample on surmount-2 2026-12-25T22:48:49Z.
-- Process: nix-daemon pid 1904.
-- RSS is `ps -o rss=` kibibytes 38656.
-- Memory is `/proc/1904/status` VmRSS kibibytes 38656 times 1024.
-- Spec: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.lean clause 3.11.
-- Log: /mnt/hdd/projects/iso/var/memory-pair-live-2026-12-25.log
-- sha256: 38e60f6291cd0062e0c6d321e2f1fb310dde8c3942f264a0f3072ea1862a5197
-- Both readings share ts=1798238929. Timestamp gap is 0, inside 1 second.
-- 38656 * 1024 = 39583744.
-- RSS bytes = 39583744. Memory resident_bytes = 39583744.
-- diff = 0. larger = 39583744.
-- diff * 100 = 0. larger * 1 = 39583744.
-- 0 <= 39583744 is true.
def liveMonitorRssKib : Nat := 38656
def liveMemoryResidentBytes : Nat := 39583744
def livePairTimestampSec : Nat := 1798238929

def liveSchedulerSampleLine : String :=
  "SAMPLE ts=1798238929 resident_bytes=39583744"

def liveMonitorSampleLine : String :=
  "ts=1798238929 rss_kib=38656"

-- guard_live_pair_rss_kib_times_1024
#guard liveMonitorRssKib * 1024 == liveMemoryResidentBytes

-- guard_live_pair_within_one_percent
-- 0 * 100 = 0. 39583744 * 1 = 39583744. 0 <= 39583744.
#guard
  SlakeCheckLogCompare.withinLockedTolerance
    liveMemoryResidentBytes (liveMonitorRssKib * 1024) == true &&
    decide
      (SlakeCheckLogCompare.absDiffBytes
          liveMemoryResidentBytes (liveMonitorRssKib * 1024) * 100 <=
        Nat.max liveMemoryResidentBytes (liveMonitorRssKib * 1024) * 1)

-- guard_live_pair_parsers_and_timestamp_window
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
        sched.residentBytes == liveMemoryResidentBytes &&
        mon.residentBytes == liveMonitorRssKib * 1024
    | none => false
  | _, _ => false

def main (args : List String) : IO UInt32 := do
  writeDefaultToolLog ToolLogLevel.log "memory-pair start"
  match parsePairArgs args with
  | Except.error msg =>
    writeDefaultToolLog ToolLogLevel.error "memory-pair argument error"
    IO.eprintln msg
    return 2
  | Except.ok parsed =>
    match parsed.schedulerLog, parsed.monitorLog with
    | some schedPath, some monPath =>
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
    | _, _ =>
      writeDefaultToolLog ToolLogLevel.error "memory-pair missing log path"
      IO.eprintln usage
      return 2
