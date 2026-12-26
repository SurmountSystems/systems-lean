/-
  SYSTEMS_LEAN_HOST partial -- Slake kernel walk of lean_lib SystemsLean.
  Side: classic Lean elaborator under src/systems/ (not freestanding C).
  Driver for just slake-typecheck-src-systems. Same kernel compile as
  ElabMeet tryCompileOnDiskModuleIO (header+body, leakEnv false).
  Does not import ElabMeetCompile: that module runs live probes on load.
  .olean files go under build/package-typecheck (durable; SLAKE_OLEAN_DIR),
  never IO.FS.createTempDir. A check that returns true also writes the
  .olean sibling of the compiled .lean.
  Chunked: parent is a native ELF; it spawns IO.appPath --compile-one.
  Ready-queue: a module runs only when every in-walk import already has
  an olean (or the import is omitted from the default walk). Up to
  SLAKE_TYPECHECK_JOBS concurrent children (Lean default 4, min 1,
  max 64; recipe exports 32). Child --compile-one does not spawn
  (nested skip). Skip a module when the durable olean is newer than
  that .lean and newer than import oleans, unless --force.
  --only NAME (repeat or comma list) walks those names plus in-walk
  deps. Summary lines: names= pass= fail=.
  Default walk omits leftover isolation-test Lean files
  (SystemsLean.ElabMeetNamed*Probe), occupancy living files, and
  kitchen-sink barrel SystemsLean. Transitive omit when a remaining
  module lists an omitted import.
  Walks product host modules, not occupancy 49.
  slakeOwnsPackageTypecheck stays false. FullHost stays false.

  Greppable: slake-typecheck-src-systems, slakeOwnsPackageTypecheck,
  tryCompileOnDiskModuleIO, PackageTypecheck, printMessageLog,
  SLAKE_PACKAGE_TYPECHECK, SystemsLean.PackageTypecheck,
  HOST-ELAB-MEET, SLAKE_OLEAN_DIR, SLAKE_TYPECHECK_JOBS, SKELETON,
  --only, --force.
  --slake-check NAME reads that on-disk module and calls tryCompileOnDiskModuleIO.
  That helper calls Lean.Elab.IO.processCommands on the original file text.
  Accept only when the elaborator message log has no error.
  A second declaration is not a reject by itself.
  The no-name path still checks the Mult fixture through HostKernel.slakeChecker.
  slakeOwnsPackageTypecheck stays false.
  --walk-root DIR with --slake-check NAME resolves NAME under DIR.
  Dots become slashes, then .lean. One module per process.
  That path does not require SystemsLean/Mult.lean.
  Without --walk-root, the SystemsLean library walk is unchanged.
  Module: SystemsLean.PackageTypecheck
  Short role name (not ProductPathFreestanding*).
  Red/green: just slake-typecheck-src-systems (chunked product walk;
  slakeOwnsPackageTypecheck stays false). Module must stay ASCII.
  Not freestanding residual free. Not PROVABLY. Not llvm unlock.
  Not FullHost. Not Lake gone. Not occupancy 50. Not mill 70.
-/

import Lean
import SystemsLean.HostKernel
import SystemsLean.SlakeCheckSource
import SystemsLean.WalkRoot

namespace SystemsLean.PackageTypecheck

open Lean Elab Command

/-- Occupancy isolation living files. Not this package typecheck. -/
def isOccupancyLiving (n : String) : Bool :=
  n == "SystemsLean.OccupancyProbe"
    || n == "SystemsLean.OccupancyTheorems"
    || n == "SystemsLean.OccupancyWalk"

/-- Leftover isolation-test Lean files (ElabMeetNamed*Probe). Not product. -/
def isLeftoverIsolationTest (n : String) : Bool :=
  n.startsWith "SystemsLean.ElabMeetNamed" && n.endsWith "Probe"

/-- Kitchen-sink barrel module SystemsLean (package root import shell). -/
def isKitchenSinkBarrel (n : String) : Bool :=
  n == "SystemsLean"

/-- Default walk omit: occupancy living, leftover isolation-test, or barrel. -/
def isDefaultWalkOmit (n : String) : Bool :=
  isOccupancyLiving n || isLeftoverIsolationTest n || isKitchenSinkBarrel n

/-- Host prelude imports are not followed from the package dir. -/
def isPreludeImport (n : String) : Bool :=
  n == "Init" || n.startsWith "Init."
    || n == "Lean" || n.startsWith "Lean."
    || n == "Std" || n.startsWith "Std."

/-- Command `import Name` lines only (column 0). Indented prose is not an import. -/
def importsInSource (src : String) : List String :=
  src.splitOn "\n" |>.filterMap fun line =>
    if line.startsWith "import " then
      let rest := (line.dropPrefix "import ").trimAscii.copy
      match rest.splitOn " " with
      | [] => none
      | n :: _ => if n.isEmpty then none else some n
    else
      none

/-- Listed command `import Name` lines that name another module in `names`. -/
def listedImportsInSource (src : String) (names : List String) : List String :=
  let lines := src.splitOn "\n"
  names.filter fun n =>
    lines.any fun line =>
      line == s!"import {n}" || line.startsWith s!"import {n} "

/-- Listed deps of one name. Empty if the name is missing from `deps`. -/
def listedDepsOf (n : String) (deps : List (Prod String (List String))) :
    List String :=
  match deps.find? (fun p => p.fst == n) with
  | some p => p.snd
  | none => []

/-- Dependencies first. None if a listed import cycle remains. -/
partial def compileOrderLoop (remaining acc : List String)
    (deps : List (Prod String (List String))) : Option (List String) :=
  match remaining with
  | [] => some acc
  | _ =>
    match remaining.find? fun n =>
        (listedDepsOf n deps).all fun d =>
          !(remaining.any (fun r => r == d)) with
    | none => none
    | some n =>
      compileOrderLoop (remaining.filter (fun r => r != n)) (acc ++ [n]) deps

/-- Compute compile order among listed names. Dependencies first. -/
def compileOrderAmong (names : List String)
    (deps : List (Prod String (List String))) : Option (List String) :=
  compileOrderLoop names [] deps

/-- Resolve live src/systems (repo root cwd or Lake cwd). -/
def findLiveSrcRoot : IO (Option System.FilePath) := do
  let candA : System.FilePath := "SystemsLean/Mult.lean"
  let candB : System.FilePath := "src/systems/SystemsLean/Mult.lean"
  if (<- candA.pathExists) then
    return some "."
  if (<- candB.pathExists) then
    return some "src/systems"
  return none

/-- Recursively collect SystemsLean.* module names and source paths. -/
partial def collectLibraryLean (dir : System.FilePath) (modPrefix : String) :
    IO (List (Prod String System.FilePath)) := do
  let entries <- dir.readDir
  let mut acc : List (Prod String System.FilePath) := []
  for ent in entries do
    let p := ent.path
    if (<- p.isDir) then
      let nested <- collectLibraryLean p (modPrefix ++ ent.fileName ++ ".")
      acc := acc ++ nested
    else if ent.fileName.endsWith ".lean" then
      let stem := ent.fileName.dropEnd 5
      acc := acc ++ [(modPrefix ++ stem, p)]
  pure acc

/-- On-disk lean_lib SystemsLean: library dir plus package root. -/
def collectPackageModules (srcRoot : System.FilePath) :
    IO (List (Prod String System.FilePath)) := do
  let libDir := srcRoot / "SystemsLean"
  let pkgRoot := srcRoot / "SystemsLean.lean"
  unless (<- libDir.pathExists) do
    return []
  unless (<- libDir.isDir) do
    return []
  let mut mods <- collectLibraryLean libDir "SystemsLean."
  if (<- pkgRoot.pathExists) then
    mods := ("SystemsLean", pkgRoot) :: mods
  let sorted :=
    (mods.toArray.qsort (fun a b => a.fst < b.fst)).toList
  pure sorted

/-- Durable olean dir. Never temp. This dir is not the source tree. -/
def resolveOleanDir : IO System.FilePath := do
  match <- IO.getEnv "SLAKE_OLEAN_DIR" with
  | some d =>
    if d.isEmpty then
      pure "build/package-typecheck"
    else
      pure d
  | none =>
    pure "build/package-typecheck"

/-- Read-only Lean package library (`lib/lean`). Not an olean write root.
    `LEAN_SYSROOT`, or `lean --print-prefix`, then `getLibDir`.
    Does not read or set `SLAKE_OLEAN_DIR`. -/
def resolveLeanLibDir : IO System.FilePath := do
  try
    let sysroot <- findSysroot
    let libDir <- getLibDir sysroot
    let marker := libDir / "Lean" / "Elab" / "Frontend.olean"
    if (<- marker.pathExists) then
      pure libDir
    else
      IO.eprintln s!"resolveLeanLibDir: missing {marker}"
      pure "/no-lean-lib"
  catch e =>
    IO.eprintln s!"resolveLeanLibDir failed: {e.toString}"
    pure "/no-lean-lib"

/-- True when args or env ask for collect+omit only. -/
def wantListCheck (args : List String) : IO Bool := do
  if args.any (fun a => a == "--list-check") then
    return true
  match <- IO.getEnv "SLAKE_PACKAGE_TYPECHECK_LIST_CHECK" with
  | some "1" => pure true
  | _ => pure false

/-- `--compile-one NAME` from remaining lean --run args. -/
def compileOneName (args : List String) : Option String :=
  match args.dropWhile (fun a => a != "--compile-one") with
  | "--compile-one" :: n :: _ =>
    if n.isEmpty || n.startsWith "--" then none else some n
  | _ => none

/-- `--slake-check` from remaining lean --run args. Not `--compile-one`. -/
def wantSlakeCheck (args : List String) : Bool :=
  args.any (fun a => a == "--slake-check")

/-- Module name after `--slake-check`, if one was given.
    `--slake-check` alone is the fixture path. -/
def slakeCheckModuleName (args : List String) : Option String :=
  match args.dropWhile (fun a => a != "--slake-check") with
  | "--slake-check" :: n :: _ =>
    if n.isEmpty || n.startsWith "--" then none else some n
  | _ => none

/-- Parent walk jobs. Lean default 4. Clamp 1 .. 64. Child path does not read this. -/
def clampTypecheckJobs (n : Nat) : Nat :=
  if n < 1 then 1 else if n > 64 then 64 else n

/-- `--force` skips no oleans. -/
def wantForce (args : List String) : Bool :=
  args.any (fun a => a == "--force")

/-- True when `n` is in the list. -/
def nameListed (n : String) : List String -> Bool
  | [] => false
  | h :: t => h == n || nameListed n t

/-- Append names not already listed. -/
def unionNames (acc : List String) : List String -> List String
  | [] => acc
  | h :: t =>
    if nameListed h acc then unionNames acc t else unionNames (acc ++ [h]) t

/-- `--only NAME` repeated, or `--only A,B`. Empty means the whole walk. -/
def parseOnlyNames (args : List String) : List String :=
  let rec go (xs : List String) (acc : List String) : List String :=
    match xs with
    | [] => acc
    | "--only" :: n :: rest =>
      if n.isEmpty || n.startsWith "--" then
        go rest acc
      else
        let parts := (n.splitOn ",").filter (fun p => !p.isEmpty)
        go rest (unionNames acc parts)
    | _ :: rest => go rest acc
  go args []

/-- Close --only names under listed in-walk imports. Fuel is |order|+1. -/
def closeOnlyFuel : Nat -> List String -> List (Prod String (List String)) ->
    List String
  | 0, acc, _ => acc
  | Nat.succ f, acc, deps =>
    let more := acc.foldl (fun a n => unionNames a (listedDepsOf n deps)) acc
    if more.length == acc.length then acc else closeOnlyFuel f more deps

/-- Walk order for --only: targeted names plus in-walk deps, same order. -/
def neededForOnly (only order : List String)
    (deps : List (Prod String (List String))) : List String :=
  let seed := only.filter (fun n => nameListed n order)
  let closed := closeOnlyFuel (order.length + 1) seed deps
  order.filter (fun n => nameListed n closed)

/-- Durable olean / source mtime. none if missing. -/
def fileMtime (p : System.FilePath) : IO (Option IO.FS.SystemTime) := do
  if !(<- p.pathExists) then
    return none
  try
    let m <- p.metadata
    return some m.modified
  catch _ =>
    return none

/-- True when durable olean is newer than the .lean and newer than import oleans. -/
def canSkipFreshOlean (n : String) (srcPath oleanDir : System.FilePath)
    (deps : List (Prod String (List String))) : IO Bool := do
  let olean := Lean.modToFilePath oleanDir (String.toName n) "olean"
  match <- fileMtime olean with
  | none => return false
  | some ot =>
    match <- fileMtime srcPath with
    | none => return false
    | some st =>
      if !(ot > st) then
        return false
      let imps := listedDepsOf n deps
      for d in imps do
        let importOlean := Lean.modToFilePath oleanDir (String.toName d) "olean"
        match <- fileMtime importOlean with
        | none => return false
        | some dt =>
          if !(ot > dt) then
            return false
      return true

def parseTypecheckJobs : IO Nat := do
  match <- IO.getEnv "SLAKE_TYPECHECK_JOBS" with
  | none => pure 4
  | some s =>
    if s.isEmpty then
      pure 4
    else
      match s.toNat? with
      | none => pure 4
      | some n => pure (clampTypecheckJobs n)

/-- One remaining module lists an omitted import. -/
def listsOmittedImport (src : String) (omitted : List String) : Bool :=
  (importsInSource src).any fun imp => omitted.any (fun o => o == imp)

/-- Close omit under listed imports of omitted names. -/
partial def closeTransitiveOmit
    (remaining : List (Prod String System.FilePath))
    (srcByName : List (Prod String String))
    (omitted transAcc : List String) :
    Prod (List (Prod String System.FilePath)) (List String) :=
  let extra := remaining.filter fun p =>
    match srcByName.find? (fun q => q.fst == p.fst) with
    | some q => listsOmittedImport q.snd omitted
    | none => false
  match extra with
  | [] => (remaining, transAcc)
  | _ =>
    let extraNames := extra.map (fun p => p.fst)
    let nextRem := remaining.filter fun p =>
      !(extraNames.any (fun e => e == p.fst))
    closeTransitiveOmit nextRem srcByName (omitted ++ extraNames)
      (transAcc ++ extraNames)

/-- Print Lean MessageLog (reported and unreported). Error evidence. -/
def printMessageLog (msgs : MessageLog) : IO Unit := do
  let dump (arr : PersistentArray Message) : IO Unit := do
    arr.toList.forM fun msg => do
      IO.eprint (<- msg.toString)
  dump msgs.reported
  dump msgs.unreported
  (<- IO.getStderr).flush

/-- Same kernel compile as ElabMeet.tryCompileOnDiskModuleIO.
    leakEnv false. Writes .olean under oleanDir and beside srcPath.
    On fail, print Lean messages (parse / header / commands / write). -/
unsafe def tryCompileOnDiskModuleIO (srcPath : System.FilePath)
    (libMod : Name) (oleanDir : System.FilePath) : IO Bool := do
  enableInitializersExecution
  let input <-
    try
      IO.FS.readFile srcPath
    catch e =>
      IO.eprintln s!"readFile failed: {e.toString}"
      return false
  let oleanPath := Lean.modToFilePath oleanDir libMod "olean"
  match oleanPath.parent with
  | some parent => IO.FS.createDirAll parent
  | none => pure ()
  let fileName := srcPath.toString
  let inputCtx := Parser.mkInputContext input fileName
  let (header, parserState, messages) <- Parser.parseHeader inputCtx
  if messages.hasErrors then
    IO.eprintln s!"parseHeader failed: {libMod}"
    printMessageLog messages
    return false
  let (env, messages) <-
    Lean.Elab.processHeader header {} messages inputCtx
      (leakEnv := false) (mainModule := libMod)
  if messages.hasErrors then
    IO.eprintln s!"processHeader failed: {libMod}"
    printMessageLog messages
    return false
  let commandState := Command.mkState env messages {}
  let s <- Lean.Elab.IO.processCommands inputCtx parserState commandState
  if s.commandState.messages.hasErrors then
    IO.eprintln s!"processCommands failed: {libMod}"
    printMessageLog s.commandState.messages
    return false
  let besideSrc := srcPath.withExtension "olean"
  try
    writeModule s.commandState.env oleanPath (writeIR := false)
    writeModule s.commandState.env besideSrc (writeIR := false)
    pure true
  catch e =>
    IO.eprintln s!"writeModule failed: {libMod} {e.toString}"
    pure false

/-- Flush so ssh / just logs show the named miss before exit. -/
def flushOut : IO Unit := do
  (<- IO.getStdout).flush
  (<- IO.getStderr).flush

/-- Print the named miss. Package remains unowned. -/
def printMiss (why : String) : IO Unit := do
  IO.eprintln s!"slake-typecheck-src-systems RED: miss {why}"
  IO.eprintln "package is not owned"
  IO.eprintln "slakeOwnsPackageTypecheck false"
  IO.eprintln "FullHost false"
  IO.eprintln "occupancy 49 is not lean_lib SystemsLean"
  flushOut

/-- Product walk plan after omit (direct + transitive). -/
structure WalkPlan where
  srcRoot : System.FilePath
  packed : List (Prod String System.FilePath)
  names : List String
  order : List String
  deps : List (Prod String (List String))
  omitDirectN : Nat
  omitTransitiveN : Nat
  transNames : List String

/-- Collect, omit leftover isolation-test / occupancy / barrel, order. -/
def loadWalkPlan : IO (Option WalkPlan) := do
  let srcRoot? <- findLiveSrcRoot
  match srcRoot? with
  | none =>
    printMiss "cannot resolve src/systems (need SystemsLean/Mult.lean)"
    return none
  | some srcRoot =>
    let packedAll <- collectPackageModules srcRoot
    if packedAll.isEmpty then
      printMiss "no on-disk SystemsLean modules"
      return none
    let remaining0 := packedAll.filter (fun p => !isDefaultWalkOmit p.fst)
    let omitDirectN := packedAll.length - remaining0.length
    let mut srcByName : List (Prod String String) := []
    for p in remaining0 do
      let src <-
        try
          IO.FS.readFile p.snd
        catch _ =>
          printMiss s!"{p.fst} unreadable"
          return none
      srcByName := srcByName ++ [(p.fst, src)]
    let directNames :=
      (packedAll.filter (fun p => isDefaultWalkOmit p.fst)).map (fun p => p.fst)
    let closed :=
      closeTransitiveOmit remaining0 srcByName directNames []
    let packed := closed.fst
    let transNames := closed.snd
    if packed.isEmpty then
      printMiss "omit left no product modules"
      return none
    let names := packed.map (fun p => p.fst)
    for p in packed do
      let src :=
        match srcByName.find? (fun q => q.fst == p.fst) with
        | some q => q.snd
        | none => ""
      for imp in importsInSource src do
        if !isPreludeImport imp then
          let inWalk := names.any (fun n => n == imp)
          if !inWalk then
            printMiss s!"{p.fst} imports unowned {imp}"
            return none
    let mut deps : List (Prod String (List String)) := []
    for p in packed do
      let src :=
        match srcByName.find? (fun q => q.fst == p.fst) with
        | some q => q.snd
        | none => ""
      deps := deps ++ [(p.fst, listedImportsInSource src names)]
    let some order := compileOrderAmong names deps
      | do
        printMiss "import cycle among package modules"
        return none
    pure (some {
      srcRoot := srcRoot
      packed := packed
      names := names
      order := order
      deps := deps
      omitDirectN := omitDirectN
      omitTransitiveN := transNames.length
      transNames := transNames
    })

/-- Print omit counts and remaining packageModules. -/
def printWalkCounts (plan : WalkPlan) : IO Unit := do
  IO.println s!"omitDirect={plan.omitDirectN} leftover isolation-test / occupancy living / barrel"
  IO.println s!"omitTransitive={plan.omitTransitiveN}"
  for n in plan.transNames do
    IO.println s!"omitTransitive {n} (listed import of omitted name)"
  IO.println s!"packageModules={plan.names.length}"
  flushOut

/-- Collect+omit only. Exit 1 if omit-class names remain in the walk. -/
def runListCheckIO : IO UInt32 := do
  IO.println "slake-typecheck-src-systems: list-check (collect+omit, no kernel compile)"
  IO.println "slakeOwnsPackageTypecheck false"
  IO.println "FullHost false"
  let plan? <- loadWalkPlan
  match plan? with
  | none => return 1
  | some plan =>
    printWalkCounts plan
    let mut bad : List String := []
    for n in plan.order do
      if isDefaultWalkOmit n then
        bad := bad ++ [n]
    if !bad.isEmpty then
      printMiss "default walk still lists leftover isolation-test / occupancy living / barrel"
      for n in bad do
        IO.eprintln s!"list-check still has {n}"
      flushOut
      return 1
    IO.println "list-check walk names:"
    for n in plan.order do
      IO.println n
    IO.println "list-check GREEN: leftover isolation-test Lean files omitted"
    IO.println "slakeOwnsPackageTypecheck false"
    IO.println "FullHost false"
    flushOut
    return 0

/-- One on-disk module through tryCompileOnDiskModuleIO.
    Resolves the .lean path the same way compile-one finds a source.
    That helper reads the original file text and calls
    Lean.Elab.IO.processCommands. Accept only when it returns true,
    which is the elaborator message log having no error.
    Does not addDecl a second time. Does not build a Lean.Expr by hand.
    A second declaration is not a reject by itself.
    A false result is an elaborator error, not package ownership. -/
unsafe def runSlakeCheckOnDiskIO (n : String) : IO UInt32 := do
  IO.println s!"slake-check on-disk {n}"
  IO.println "path is tryCompileOnDiskModuleIO then Lean.Elab.IO.processCommands"
  IO.println "accept only when the elaborator message log has no error"
  IO.println "a second declaration is not a reject by itself"
  IO.println "this invocation does not by itself claim package ownership"
  IO.println "slakeOwnsPackageTypecheck false"
  IO.println "FullHost false"
  let srcRoot? <- findLiveSrcRoot
  match srcRoot? with
  | none =>
    printMiss "cannot resolve src/systems (need SystemsLean/Mult.lean)"
    return 1
  | some srcRoot =>
    let packed <- collectPackageModules srcRoot
    let srcPath :=
      match packed.find? (fun p => p.fst == n) with
      | some p => p.snd
      | none => srcRoot / "missing.lean"
    if !(<- srcPath.pathExists) then
      printMiss s!"{n} missing source"
      return 1
    let oleanDir <- resolveOleanDir
    IO.FS.createDirAll oleanDir
    let leanLib <- resolveLeanLibDir
    let prev <- searchPathRef.get
    searchPathRef.set (srcRoot :: oleanDir :: leanLib :: prev)
    try
      let compiled <- tryCompileOnDiskModuleIO srcPath (String.toName n) oleanDir
      if compiled then
        IO.println s!"slake-check checker returned true for {n}"
        IO.println "slakeOwnsPackageTypecheck false"
        flushOut
        return 0
      else
        IO.eprintln s!"slake-check checker returned false for {n}"
        IO.eprintln "elaborator message log has an error"
        IO.eprintln "that is not package ownership"
        IO.eprintln "slakeOwnsPackageTypecheck false"
        flushOut
        return 1
    finally
      searchPathRef.set prev

unsafe def runSlakeCheckAtRoot (n : String) (root : System.FilePath) : IO UInt32 := do
  IO.println s!"slake-check on-disk {n}"
  IO.println "path is tryCompileOnDiskModuleIO then Lean.Elab.IO.processCommands"
  IO.println "accept only when the elaborator message log has no error"
  IO.println "a second declaration is not a reject by itself"
  IO.println "this invocation does not by itself claim package ownership"
  IO.println "slakeOwnsPackageTypecheck false"
  IO.println "FullHost false"
  IO.println s!"walk-root {root}"
  match <- SystemsLean.WalkRoot.resolveModule root n with
  | none =>
    printMiss s!"{n} missing source"
    return 1
  | some srcPath =>
    if !(<- srcPath.pathExists) then
      printMiss s!"{n} missing source"
      return 1
    let oleanDir <- resolveOleanDir
    IO.FS.createDirAll oleanDir
    let leanLib <- resolveLeanLibDir
    let prev <- searchPathRef.get
    searchPathRef.set (root :: oleanDir :: leanLib :: prev)
    try
      let compiled <- tryCompileOnDiskModuleIO srcPath (String.toName n) oleanDir
      if compiled then
        IO.println s!"slake-check checker returned true for {n}"
        IO.println "slakeOwnsPackageTypecheck false"
        flushOut
        return 0
      else
        IO.eprintln s!"slake-check checker returned false for {n}"
        IO.eprintln "elaborator message log has an error"
        IO.eprintln "that is not package ownership"
        IO.eprintln "slakeOwnsPackageTypecheck false"
        flushOut
        return 1
    finally
      searchPathRef.set prev

/-- Slake's checker path.
    A module name checks that one on-disk file through
    tryCompileOnDiskModuleIO (Lean.Elab.IO.processCommands).
    Accept only when the elaborator message log has no error.
    No name checks the fixture.
    Neither claims package ownership. slakeOwnsPackageTypecheck stays false. -/
unsafe def runSlakeCheckIO (args : List String) : IO UInt32 := do
  match slakeCheckModuleName args with
  | some n =>
    match SystemsLean.WalkRoot.walkRootFromArgs args with
    | some root =>
      return (<- runSlakeCheckAtRoot n root)
    | none =>
      return (<- runSlakeCheckOnDiskIO n)
  | none =>
    IO.println "slake-check: Slake checker (HostKernel.slakeChecker)"
    IO.println "accepts a HostTerm.Module when slakeCheckerAccepts"
    IO.println "does not call Lean.Elab.processCommands"
    IO.println "a missing object file is not a rejection"
    IO.println "no module name was given, so this invocation checks the Mult fixture only, and it does not claim on-disk sources were accepted"
    IO.println "slakeOwnsPackageTypecheck false"
    IO.println "FullHost false"
    let accepted :=
      SystemsLean.HostKernel.slakeChecker SystemsLean.HostTerm.multFixtureModule
    let rejects :=
      SystemsLean.HostKernel.kernelRejectIllTypedName
        && SystemsLean.HostKernel.kernelRejectIllTypedIsValid
        && SystemsLean.HostKernel.kernelRejectIllTypedApp
    if accepted && rejects then
      IO.println "slake-check fixture SystemsLean.Mult accepted"
      IO.println "slake-check ill-typed Mult fixtures rejected"
      flushOut
      return 0
    else
      IO.eprintln "slake-check RED: fixture acceptance failed"
      IO.eprintln "slakeOwnsPackageTypecheck false"
      flushOut
      return 1

/-- Child: one module into the durable olean dir. Must not spawn. -/
unsafe def runCompileOneIO (n : String) : IO UInt32 := do
  IO.println s!"slake-typecheck-src-systems: compile-one {n}"
  IO.println "slakeOwnsPackageTypecheck false"
  IO.println "FullHost false"
  if isDefaultWalkOmit n then
    printMiss s!"{n} omitted from default product walk"
    return 1
  let srcRoot? <- findLiveSrcRoot
  match srcRoot? with
  | none =>
    printMiss "cannot resolve src/systems (need SystemsLean/Mult.lean)"
    return 1
  | some srcRoot =>
    let packed <- collectPackageModules srcRoot
    let srcPath :=
      match packed.find? (fun p => p.fst == n) with
      | some p => p.snd
      | none => srcRoot / "missing.lean"
    if !(<- srcPath.pathExists) then
      printMiss s!"{n} missing source"
      return 1
    let oleanDir <- resolveOleanDir
    IO.FS.createDirAll oleanDir
    IO.println s!"oleanDir={oleanDir} (durable; never src/systems sources)"
    flushOut
    let leanLib <- resolveLeanLibDir
    let prev <- searchPathRef.get
    searchPathRef.set (oleanDir :: leanLib :: prev)
    try
      let modName := String.toName n
      let compiled <- tryCompileOnDiskModuleIO srcPath modName oleanDir
      let olean := Lean.modToFilePath oleanDir modName "olean"
      if !(compiled && (<- olean.pathExists)) then
        printMiss s!"{n} kernel compile failed"
        return 1
      IO.println s!"compile-one GREEN {n}"
      flushOut
      return 0
    finally
      searchPathRef.set prev

/-- Inherit stdio for compile-one children. -/
abbrev inheritStdio : IO.Process.StdioConfig :=
  { stdin := .inherit, stdout := .inherit, stderr := .inherit }

/-- One in-flight --compile-one child. -/
structure CompileChild where
  name : String
  child : IO.Process.Child inheritStdio

/-- In-walk imports only. Omitted names are not listed, so they do not block. -/
def inWalkImportsReady (n : String)
    (deps : List (Prod String (List String)))
    (completed : List String) : Bool :=
  (listedDepsOf n deps).all fun d => completed.any (fun c => c == d)

/-- Spawn this native ELF with --compile-one. Not lean --run.
    Child env: SLAKE_TYPECHECK_JOBS=1, LEAN_NUM_THREADS=1. -/
def spawnCompileOneChild (oleanDir : System.FilePath) (n : String) :
    IO (Option CompileChild) := do
  let appPath? <-
    try
      let p <- IO.appPath
      pure (some p.toString)
    catch _ =>
      pure none
  match appPath? with
  | none =>
    printMiss "IO.appPath failed (need native ELF)"
    return none
  | some app =>
    let base := (System.FilePath.mk app).fileName
    match base with
    | some "lean" =>
      printMiss "parent is lean, not native ELF"
      return none
    | _ =>
      let child <- IO.Process.spawn {
        cmd := app
        args := #["--compile-one", n]
        stdin := .inherit
        stdout := .inherit
        stderr := .inherit
        env := #[
          ("SLAKE_PACKAGE_TYPECHECK", some "1"),
          ("SLAKE_OLEAN_DIR", some oleanDir.toString),
          ("SLAKE_TYPECHECK_JOBS", some "1"),
          ("LEAN_NUM_THREADS", some "1")
        ]
      }
      pure (some { name := n, child := child })

/-- SIGTERM leftover children, then wait so they do not leak. -/
def reapCompileChildren (xs : Array CompileChild) : IO Unit := do
  for inf in xs do
    try
      inf.child.kill
    catch _ =>
      pure ()
  for inf in xs do
    let _ <- inf.child.wait

/-- Wait until any in-flight child exits. -/
partial def waitAnyCompileChild (xs : Array CompileChild) :
    IO (Prod String (Prod UInt32 (Array CompileChild))) := do
  let mut leftover : Array CompileChild := #[]
  let mut found : Option (Prod String UInt32) := none
  for inf in xs do
    match found with
    | some _ => leftover := leftover.push inf
    | none =>
      match <- inf.child.tryWait with
      | some code => found := some (inf.name, code)
      | none => leftover := leftover.push inf
  match found with
  | some p => pure (p.fst, p.snd, leftover)
  | none =>
    IO.sleep 50
    waitAnyCompileChild xs

/-- Print names= pass= fail= skip=. GREEN only when fail is 0 and pass+fail=names. -/
def printWalkTotals (total passN failN skipN : Nat) (failed : List String) :
    IO UInt32 := do
  IO.println s!"names={total}"
  IO.println s!"pass={passN}"
  IO.println s!"fail={failN}"
  IO.println s!"skip={skipN}"
  if failN == 0 && passN + failN == total then
    IO.println "slake-typecheck-src-systems GREEN: product walk"
    IO.println "slakeOwnsPackageTypecheck false"
    IO.println "FullHost false"
    IO.println "occupancy 49 is not this product walk"
    flushOut
    return 0
  else
    printMiss s!"fail={failN} of names={total}"
    for n in failed do
      IO.eprintln s!"fail {n}"
    flushOut
    return 1

/-- Ready-queue: spawn up to `jobs` modules whose in-walk imports completed.
    Skip when the durable olean is newer than source and import oleans,
    unless force. Continue after a child fail; blocked leftovers are fail. -/
partial def runReadyQueueIO (plan : WalkPlan) (oleanDir : System.FilePath)
    (jobs : Nat) (force : Bool) : IO UInt32 :=
  let total := plan.order.length
  let rec go (pending : List String) (inflight : Array CompileChild)
      (completed failed : List String) (started skipN : Nat) : IO UInt32 := do
    if pending.isEmpty && inflight.isEmpty then
      return (<- printWalkTotals total completed.length failed.length skipN failed)
    let mut still : List String := []
    let mut inflight' := inflight
    let mut started' := started
    let mut skipN' := skipN
    let mut completed' := completed
    let mut failed' := failed
    for n in pending do
      if inflight'.size >= jobs then
        still := still ++ [n]
      else if !(inWalkImportsReady n plan.deps completed') then
        still := still ++ [n]
      else if isDefaultWalkOmit n then
        printMiss s!"{n} omitted from default product walk"
        failed' := failed' ++ [n]
      else
        let srcPath :=
          match plan.packed.find? (fun p => p.fst == n) with
          | some p => p.snd
          | none => plan.srcRoot / "missing.lean"
        if !(<- srcPath.pathExists) then
          printMiss s!"{n} missing source"
          failed' := failed' ++ [n]
        else if !force && (<- canSkipFreshOlean n srcPath oleanDir plan.deps) then
          started' := started' + 1
          skipN' := skipN' + 1
          completed' := completed' ++ [n]
          IO.println s!"skip {started'}/{total} {n} (olean newer than source and imports)"
          flushOut
        else
          started' := started' + 1
          IO.println s!"compile {started'}/{total} {n}"
          flushOut
          match <- spawnCompileOneChild oleanDir n with
          | none =>
            failed' := failed' ++ [n]
          | some ch =>
            inflight' := inflight'.push ch
    if inflight'.isEmpty then
      if still.isEmpty then
        go [] #[] completed' failed' started' skipN'
      else if completed'.length > completed.length
          || failed'.length > failed.length then
        go still #[] completed' failed' started' skipN'
      else
        printMiss "no ready module (in-walk import oleans missing)"
        go [] #[] completed' (failed' ++ still) started' skipN'
    else
      let (n, code, rest) <- waitAnyCompileChild inflight'
      let olean := Lean.modToFilePath oleanDir (String.toName n) "olean"
      if code == 0 && (<- olean.pathExists) then
        go still rest (completed' ++ [n]) failed' started' skipN'
      else
        printMiss s!"{n} kernel compile failed"
        go still rest completed' (failed' ++ [n]) started' skipN'
  go plan.order #[] [] [] 0 0

/-- Parent: omit, order, durable dir, ready-queue compile-one children. -/
def runParentWalkIO (args : List String) : IO UInt32 := do
  IO.println "slake-typecheck-src-systems: Slake kernel walk"
  IO.println "slakeOwnsPackageTypecheck false"
  IO.println "FullHost false"
  let pkgWalk? <- IO.getEnv "SLAKE_PACKAGE_TYPECHECK"
  match pkgWalk? with
  | some "1" =>
    IO.println "SLAKE_PACKAGE_TYPECHECK=1 (library walk; nested live probes skip)"
  | _ =>
    IO.println "SLAKE_PACKAGE_TYPECHECK unset (nested live probes will run)"
  let jobs <- parseTypecheckJobs
  IO.println s!"typecheckJobs={jobs} (SLAKE_TYPECHECK_JOBS; parent walk only)"
  let force := wantForce args
  if force then
    IO.println "force=1 (--force; no olean mtime skip)"
  else
    IO.println "force=0 (skip when olean newer than source and imports)"
  let only := parseOnlyNames args
  let plan? <- loadWalkPlan
  match plan? with
  | none =>
    IO.println "names=ABSENT"
    IO.println "pass=0"
    IO.println "fail=ABSENT"
    return 1
  | some plan0 =>
    if !only.isEmpty then
      let missing := only.filter (fun n => !nameListed n plan0.order)
      if !missing.isEmpty then
        printMiss s!"--only name not in walk {missing.head!}"
        IO.println "names=ABSENT"
        IO.println "pass=0"
        IO.println "fail=ABSENT"
        return 1
    let order :=
      if only.isEmpty then plan0.order
      else neededForOnly only plan0.order plan0.deps
    let plan : WalkPlan := { plan0 with order := order, names := order }
    if !only.isEmpty then
      IO.println s!"only={only.length} targeted names (plus in-walk deps -> {order.length})"
    let oleanDir <- resolveOleanDir
    IO.FS.createDirAll oleanDir
    IO.println s!"oleanDir={oleanDir} (durable; never src/systems sources)"
    printWalkCounts plan
    runReadyQueueIO plan oleanDir jobs force

unsafe def runPackageTypecheckIO (args : List String) : IO UInt32 := do
  let listCheck <- wantListCheck args
  if listCheck then
    return (<- runListCheckIO)
  if wantSlakeCheck args then
    return (<- runSlakeCheckIO args)
  match compileOneName args with
  | some n => runCompileOneIO n
  | none => runParentWalkIO args

@[implemented_by runPackageTypecheckIO]
opaque runPackageTypecheckIOSafe (args : List String) : IO UInt32

end SystemsLean.PackageTypecheck

/-- Native ELF entry. Chunked product walk. slakeOwnsPackageTypecheck false. -/
def main (args : List String) : IO UInt32 :=
  SystemsLean.PackageTypecheck.runPackageTypecheckIOSafe args
