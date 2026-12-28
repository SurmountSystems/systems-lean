/-
  SYSTEMS_LEAN_HOST partial -- dual-pin live PackageTypecheck.lean bytes.
  Side: classic Lean elaborator under src/systems/ (not freestanding C).
  Short role: HostFrontLivePackageTypecheckSource. Not occupancy name 50.
  Not a remill. Mill stays 69 of 69.
  This wrap parses PackageTypecheck.lean only.
  Do not call runPackageTypecheckIOSafe. Do not elaborate the package walk.
  liveRel is the bare name PackageTypecheck.lean. Do not redefine it
  in the parser.
  Greppable: SYSTEMS_LEAN_HOST, livePackageTypecheckSource, liveRel,
  UNIT_SURFACE host surface, MULT-0.
  File module: SystemsLean.HostFrontLivePackageTypecheckSource
  Namespace: SystemsLean.HostFrontLivePackageTypecheck
  Not FullHost. Not FullBackend. Not freestanding residual free. Not PROVABLY.
  Module must stay ASCII.
-/

namespace SystemsLean.HostFrontLivePackageTypecheck

/-- Live file bare name. Not a path. Greppable: liveRel. -/
def liveRel : String := "PackageTypecheck.lean"

/-- Dual-pinned live PackageTypecheck.lean bytes (must match on-disk file).
    Greppable: livePackageTypecheckSource, PARSE-LIVE-PACKAGE-TYPECHECK. -/
def livePackageTypecheckSource : String := r#"
/-
  SYSTEMS_LEAN_HOST partial -- Slake kernel walk of lean_lib SystemsLean.
  Side: classic Lean elaborator under src/systems/ (not freestanding C).
  Driver for just slake-typecheck-src-systems. Default parent walk is
  rejectLayer then readModule then HostKernel.slakeChecker.
  Does not import ElabMeetCompile: that module runs live probes on load.
  Default parent walk does not write oleans. It does not spawn
  IO.appPath --compile-one. Leftover --compile-one is gone. This driver
  does not call Lean.Elab.IO.processCommands.
  --only NAME (repeat or comma list) walks those names plus in-walk
  deps. Summary lines: names= pass= fail=.
  Default walk omits leftover isolation-test Lean files
  (SystemsLean.ElabMeetNamed*Probe), occupancy living files, and
  kitchen-sink barrel SystemsLean. Transitive omit when a remaining
  module lists an omitted import.
  Walks product host modules, not occupancy 49.
  slakeOwnsPackageTypecheck stays false. FullHost stays false.

  Greppable: slake-typecheck-src-systems, slakeOwnsPackageTypecheck,
  PackageTypecheck, SLAKE_PACKAGE_TYPECHECK, SystemsLean.PackageTypecheck,
  HOST-ELAB-MEET, SKELETON, --only, checkSource, rejectLayer,
  --slake-check-walk.
  --slake-check NAME reads that on-disk module and calls
  SlakeCheckSource.checkSource (rejectLayer none => true).
  It does not require a HostTerm module. It does not call
  Lean.Elab.processCommands. It does not claim the sources were
  accepted. Leftover --compile-one is gone. It does not call
  processCommands.
  The no-name path still checks the Mult fixture through
  HostKernel.slakeChecker. --slake-check-walk walks the package
  through rejectLayer then readModule then HostKernel.slakeChecker.
  A rejectLayer none without a HostTerm module is not a pass on
  --slake-check-walk. That walk does not spawn. It does not write
  oleans. It does not call processCommands. It does not own the
  package. The default parent walk is that same rejectLayer then
  readModule then HostKernel.slakeChecker walk. It does not spawn
  spawnCompileOneChild. It does not call processCommands.
  slakeOwnsPackageTypecheck stays false.
  --walk-root DIR with --slake-check NAME resolves NAME under DIR.
  Dots become slashes, then .lean. One module per process.
  That path does not require SystemsLean/Mult.lean.
  Without --walk-root, the SystemsLean library walk is unchanged.
  Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
  Clause 3.2 and Clause 6.3.
  Greppable: SYSTEMS_LEAN_HOST, UNIT_SURFACE host surface, MULT-0.
  Module: SystemsLean.PackageTypecheck
  Short role name (not ProductPathFreestanding*).
  Red/green: just slake-typecheck-src-systems (default parent walk
  is rejectLayer then slakeChecker; slakeOwnsPackageTypecheck stays
  false). Module must stay ASCII.
  Not freestanding residual free. Not PROVABLY. Not llvm unlock.
  Not FullHost. Not Lake gone. Not occupancy 50. Not mill 70.
-/

import Lean
import SystemsLean.HostKernel
import SystemsLean.HostTerm
import SystemsLean.MultFront
import SystemsLean.SlakeCheckSource
import SystemsLean.WalkRoot

namespace SystemsLean.PackageTypecheck

open Lean
open SystemsLean.HostTerm
open SystemsLean.MultFront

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

/-- True when args or env ask for collect+omit only. -/
def wantListCheck (args : List String) : IO Bool := do
  if args.any (fun a => a == "--list-check") then
    return true
  match <- IO.getEnv "SLAKE_PACKAGE_TYPECHECK_LIST_CHECK" with
  | some "1" => pure true
  | _ => pure false

/-- `--slake-check` from remaining lean --run args. Not leftover `--compile-one`.
    Exact token. `--slake-check-walk` is a different flag. -/
def wantSlakeCheck (args : List String) : Bool :=
  args.any (fun a => a == "--slake-check")

/-- `--slake-check-walk` from remaining args. Not `--slake-check`.
    Package walk through rejectLayer then slakeChecker. -/
def wantSlakeCheckWalk (args : List String) : Bool :=
  args.any (fun a => a == "--slake-check-walk")

/-- Leftover `--compile-one` token. This driver does not elaborate it. -/
def leftoverCompileOne (args : List String) : Bool :=
  args.any (fun a => a == "--compile-one")

/-- Module name after `--slake-check`, if one was given.
    `--slake-check` alone is the fixture path. -/
def slakeCheckModuleName (args : List String) : Option String :=
  match args.dropWhile (fun a => a != "--slake-check") with
  | "--slake-check" :: n :: _ =>
    if n.isEmpty || n.startsWith "--" then none else some n
  | _ => none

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

/-- Next tokens are a structure field `name : T`, not a type argument. -/
def isFieldStart (ts : List String) : Bool :=
  match ts with
  | t :: ":" :: _ => isNameSeg t
  | _ => false

/-- Command start tokens. open / axiom / example / mutual / universe
    are walk checkers, not skip-fold. abbrev / structure / inductive /
    instance / syntax / macro_rules / class stay walk checkers. -/
def isWalkCmdStart (s : String) : Bool :=
  s == "def" || s == "inductive" || s == "namespace" || s == "end"
    || s == "theorem" || s == "structure" || s == "class"
    || s == "instance" || s == "import" || s == "open"
    || s == "abbrev" || s == "axiom" || s == "example"
    || s == "mutual" || s == "universe" || s == "universes"
    || s == "module" || s == "syntax" || s == "macro_rules"

/-- Drop the current leftover command, then stop at the next command start. -/
def skipOneCmd (ts : List String) : List String :=
  match ts with
  | [] => []
  | _ :: rest =>
    let rec go : List String -> List String
      | [] => []
      | t :: r => if isWalkCmdStart t then t :: r else go r
    go rest

/-- Stop at the next command start without dropping it. -/
def skipUntilWalkCmd (ts : List String) : List String :=
  let rec go : List String -> List String
    | [] => []
    | t :: r => if isWalkCmdStart t then t :: r else go r
  go ts

/-- Drop tokens until `close` (not including `close`). -/
def dropUntilClose (close : String) : List String -> List String
  | [] => []
  | t :: rest => if t == close then rest else dropUntilClose close rest

/-- Keep `:=` and the tail. Typed `let x : T := v` skips T. -/
def skipUntilAssign (ts : List String) : List String :=
  match ts with
  | [] => []
  | ":=" :: rest => ":=" :: rest
  | t :: rest =>
    if isWalkCmdStart t then t :: rest else skipUntilAssign rest

/-- Skip instance binder prefixes `[...]`, `{...}`, and `(...)`. -/
def skipInstPrefix (fuel : Nat) (ts : List String) : List String :=
  match fuel, ts with
  | 0, rest => rest
  | _, [] => []
  | Nat.succ n, "[" :: rest => skipInstPrefix n (dropUntilClose "]" rest)
  | Nat.succ n, "{" :: rest => skipInstPrefix n (dropUntilClose "}" rest)
  | Nat.succ n, "(" :: rest => skipInstPrefix n (dropUntilClose ")" rest)
  | Nat.succ _, rest => rest

/-- Drop every leading `(...)` / `{...}` / `[...]` binder group. -/
def skipInstPrefixes (fuel : Nat) (ts : List String) : List String :=
  match fuel, ts with
  | 0, rest => rest
  | _, [] => []
  | Nat.succ n, "[" :: rest =>
    skipInstPrefixes n (skipInstPrefix (Nat.succ n) ("[" :: rest))
  | Nat.succ n, "{" :: rest =>
    skipInstPrefixes n (skipInstPrefix (Nat.succ n) ("{" :: rest))
  | Nat.succ n, "(" :: rest =>
    skipInstPrefixes n (skipInstPrefix (Nat.succ n) ("(" :: rest))
  | Nat.succ _, rest => rest

/-- Keep the colon and the tail. Stop at the next command start. -/
def dropUntilColon (ts : List String) : List String :=
  match ts with
  | [] => []
  | ":" :: rest => ":" :: rest
  | t :: rest =>
    if isWalkCmdStart t then t :: rest else dropUntilColon rest

/-- First ident before `:`, else `syntaxDecl`. -/
def takeNameBeforeColon (ts : List String) : String :=
  match ts with
  | [] => "syntaxDecl"
  | ":" :: _ => "syntaxDecl"
  | t :: rest =>
    if isWalkCmdStart t then "syntaxDecl"
    else if isNameSeg t then t
    else takeNameBeforeColon rest

/-- Drop ctor type ascription or binders until the next bar, deriving, or command. -/
def skipCtorTail (fuel : Nat) (ts : List String) : List String :=
  match fuel, ts with
  | 0, rest => rest
  | _, [] => []
  | Nat.succ n, t :: rest =>
    if t == "|" || t == "deriving" || isWalkCmdStart t then
      t :: rest
    else
      skipCtorTail n rest

mutual
  /-- Walk HostType atom: List T, Prod A B, Option, parens, Mult-first, named. -/
  def parseWalkTypeAtom (fuel : Nat) (ts : List String) :
      Option (Prod HostType (List String)) :=
    match fuel with
    | 0 => none
    | Nat.succ n =>
      match ts with
      | [] => none
      | "List" :: rest =>
        match parseWalkTypeAtom n rest with
        | some (_, rest2) => some (HostType.named (HostTerm.n "List"), rest2)
        | none => some (HostType.named (HostTerm.n "List"), rest)
      | "Prod" :: rest =>
        match parseWalkTypeAtom n rest with
        | some (_, rest2) =>
          match parseWalkTypeAtom n rest2 with
          | some (_, rest3) => some (HostType.named (HostTerm.n "Prod"), rest3)
          | none => some (HostType.named (HostTerm.n "Prod"), rest2)
        | none => some (HostType.named (HostTerm.n "Prod"), rest)
      | "Option" :: rest =>
        match parseWalkTypeAtom n rest with
        | some (t, rest2) => some (HostType.option t, rest2)
        | none => none
      | "(" :: rest =>
        match parseWalkType n rest with
        | some (ty, ")" :: rest2) => some (ty, rest2)
        | _ => none
      | "Mult" :: rest => some (HostType.mult, rest)
      | "Nat" :: rest => some (HostType.nat, rest)
      | "String" :: rest => some (HostType.string, rest)
      | "Bool" :: rest => some (HostType.bool, rest)
      | t :: rest =>
        if isNameSeg t then
          if isFieldStart rest then
            some (HostType.named (HostTerm.n t), rest)
          else
            match parseWalkTypeAtom n rest with
            | none => some (HostType.named (HostTerm.n t), rest)
            | some (_, rest2) =>
              if isFieldStart rest2 then
                some (HostType.named (HostTerm.n t), rest2)
              else
                match parseWalkTypeAtom n rest2 with
                | none => some (HostType.named (HostTerm.n t), rest2)
                | some (_, rest3) =>
                  some (HostType.named (HostTerm.n t), rest3)
        else none

  /-- HostType with right-assoc arrows. -/
  def parseWalkType (fuel : Nat) (ts : List String) :
      Option (Prod HostType (List String)) :=
    match fuel with
    | 0 => none
    | Nat.succ n =>
      match parseWalkTypeAtom n ts with
      | none => none
      | some (left, "->" :: rest) =>
        match parseWalkType n rest with
        | some (right, rest2) => some (HostType.arrow left right, rest2)
        | none => none
      | some (left, rest) => some (left, rest)
end

/-- Named `(x : T)` binders. `[...]` / `{...}` still skip. A paren group
    that is not `name : type` still skipInstPrefix. Fuel like skipInstPrefixes. -/
def parseWalkNamedBinders (fuel : Nat) (ts : List String)
    (acc : List (Prod HostTerm.Name HostType)) :
    Option (Prod (List (Prod HostTerm.Name HostType)) (List String)) :=
  match fuel, ts with
  | 0, rest => some (acc, rest)
  | _, [] => some (acc, ts)
  | Nat.succ n, "[" :: rest =>
    parseWalkNamedBinders n (skipInstPrefix (Nat.succ n) ("[" :: rest)) acc
  | Nat.succ n, "{" :: rest =>
    parseWalkNamedBinders n (skipInstPrefix (Nat.succ n) ("{" :: rest)) acc
  | Nat.succ n, "(" :: bname :: ":" :: rest =>
    if !isNameSeg bname then
      parseWalkNamedBinders n
        (skipInstPrefix (Nat.succ n) ("(" :: bname :: ":" :: rest)) acc
    else
      match parseWalkType n rest with
      | some (ty, ")" :: rest2) =>
        parseWalkNamedBinders n rest2 (acc ++ [(HostTerm.n bname, ty)])
      | _ =>
        parseWalkNamedBinders n
          (skipInstPrefix (Nat.succ n) ("(" :: bname :: ":" :: rest)) acc
  | Nat.succ n, "(" :: rest =>
    parseWalkNamedBinders n (skipInstPrefix (Nat.succ n) ("(" :: rest)) acc
  | Nat.succ _, rest => some (acc, rest)

/-- Binders become Cmd.defBind. No binders stay Cmd.def_. -/
def emitWalkDef (name : HostTerm.Name) (bs : List (Prod HostTerm.Name HostType))
    (ret : HostType) (body : HostTerm.Term) : Cmd :=
  match bs with
  | [] => Cmd.def_ name (some ret) body
  | _ => Cmd.defBind name bs ret body

/-- `| Ctor` with optional type ascription or binders. Empty list is not a parse. -/
def parseWalkCtors (fuel : Nat) (ts : List String) (acc : List CtorDecl) :
    Option (Prod (List CtorDecl) (List String)) :=
  match fuel with
  | 0 => none
  | Nat.succ n =>
    match ts with
    | "|" :: name :: rest =>
      if isNameSeg name then
        parseWalkCtors n (skipCtorTail n rest)
          (acc ++ [CtorDecl.mk (HostTerm.n name)])
      else
        none
    | _ => some (acc, ts)

/-- `inductive Name where` plus ctors. Fail closed on empty ctors. -/
def parseWalkInd (fuel : Nat) (ts : List String) :
    Option (Prod Cmd (List String)) :=
  match fuel with
  | 0 => none
  | Nat.succ n =>
    match ts with
    | "inductive" :: name :: "where" :: rest =>
      if !isNameSeg name then none
      else
        match parseWalkCtors n rest [] with
        | none => none
        | some (ctors, rest2) =>
          if ctors.isEmpty then none
          else
            match parseDeriving rest2 with
            | none => none
            | some (der, rest3) =>
              some (Cmd.inductive_ (HostTerm.n name) ctors der, rest3)
    | _ => none

/-- Structure fields `x : T` until deriving or the next command. -/
def parseWalkFields (fuel : Nat) (ts : List String) (acc : List FieldDecl) :
    Option (Prod (List FieldDecl) (List String)) :=
  match fuel with
  | 0 => none
  | Nat.succ n =>
    match ts with
    | "deriving" :: _ => some (acc, ts)
    | t :: ":" :: rest =>
      if !isNameSeg t then none
      else
        match parseWalkType n rest with
        | none => none
        | some (ty, rest2) =>
          parseWalkFields n rest2
            (acc ++ [{ name := HostTerm.n t, ty := ty }])
    | t :: _ =>
      if isWalkCmdStart t then some (acc, ts) else none
    | [] => some (acc, ts)

/-- `structure Name where` plus fields. Fail closed on empty fields. -/
def parseWalkStruct (fuel : Nat) (ts : List String) :
    Option (Prod Cmd (List String)) :=
  match fuel with
  | 0 => none
  | Nat.succ n =>
    match ts with
    | "structure" :: name :: "where" :: rest =>
      if !isNameSeg name then none
      else
        match parseWalkFields n rest [] with
        | none => none
        | some (fields, rest2) =>
          if fields.isEmpty then none
          else
            match parseDeriving rest2 with
            | none => none
            | some (der, rest3) =>
              some (Cmd.structure_ (HostTerm.n name) fields der, rest3)
    | _ => none

/-- `abbrev Name := T`. Fail closed when the type is missing. -/
def parseWalkAbbrev (fuel : Nat) (ts : List String) :
    Option (Prod Cmd (List String)) :=
  match fuel with
  | 0 => none
  | Nat.succ n =>
    match ts with
    | "abbrev" :: name :: ":=" :: rest =>
      if !isNameSeg name then none
      else
        match parseWalkType n rest with
        | none => none
        | some (ty, rest2) =>
          some (Cmd.abbrev_ (HostTerm.n name) ty, rest2)
    | _ => none

/-- `class Name where` fields, else name-only class. Not dummy structure_. -/
def parseWalkClass (fuel : Nat) (ts : List String) :
    Option (Prod Cmd (List String)) :=
  match fuel with
  | 0 => none
  | Nat.succ n =>
    match ts with
    | "class" :: name :: "where" :: rest =>
      if !isNameSeg name then none
      else
        match parseWalkFields n rest [] with
        | none => none
        | some (fields, rest2) =>
          match parseDeriving rest2 with
          | none => none
          | some (der, rest3) =>
            some (Cmd.class_ (HostTerm.n name) fields der, rest3)
    | "class" :: name :: rest =>
      if isNameSeg name then
        some (Cmd.class_ (HostTerm.n name) [] [], skipUntilWalkCmd rest)
      else none
    | _ => none

/-- `instance` name or anonymous. Type after `:` is required.
    Fail closed when the type is missing. Not dummy structure_. -/
def parseWalkInstance (fuel : Nat) (ts : List String) :
    Option (Prod Cmd (List String)) :=
  match fuel with
  | 0 => none
  | Nat.succ n =>
    match ts with
    | "instance" :: rest =>
      let rest1 := skipInstPrefix n rest
      match rest1 with
      | ":" :: rest2 =>
        match parseWalkType n rest2 with
        | none => none
        | some (ty, rest3) =>
          some (Cmd.instance_ (HostTerm.n "inst") ty none, skipUntilWalkCmd rest3)
      | name :: rest2 =>
        if !isNameSeg name then none
        else
          let rest3 := skipInstPrefix n rest2
          match rest3 with
          | ":" :: rest4 =>
            match parseWalkType n rest4 with
            | none => none
            | some (ty, rest5) =>
              some (Cmd.instance_ (HostTerm.n name) ty none,
                skipUntilWalkCmd rest5)
          | _ => none
      | _ => none
    | _ => none

/-- `syntax` with a category type after `:`. Fail closed without a type. -/
def parseWalkSyntax (fuel : Nat) (ts : List String) :
    Option (Prod Cmd (List String)) :=
  match fuel with
  | 0 => none
  | Nat.succ n =>
    match ts with
    | "syntax" :: rest =>
      let nm := takeNameBeforeColon rest
      match dropUntilColon rest with
      | ":" :: rest2 =>
        match parseWalkType n rest2 with
        | none => none
        | some (ty, rest3) =>
          some (Cmd.syntax_ (HostTerm.n nm) ty, skipUntilWalkCmd rest3)
      | _ => none
    | _ => none

/-- True when a `|` rule appears before the next command. -/
def restHasMacroBar : List String -> Bool
  | [] => false
  | "|" :: _ => true
  | t :: r => if isWalkCmdStart t then false else restHasMacroBar r

/-- `macro_rules` with at least one `|` rule. Fail closed on empty rules.
    Not dummy structure_. -/
def parseWalkMacroRules (ts : List String) : Option (Prod Cmd (List String)) :=
  match ts with
  | "macro_rules" :: rest =>
    if restHasMacroBar rest then
      some (Cmd.macro_rules_ (HostTerm.n "macroRules")
        (HostType.named (HostTerm.n "macro_rules")), skipUntilWalkCmd rest)
    else none
  | _ => none

/-- Parenthesized open names. Fail closed on a missing close. -/
def parseWalkOpenParen (fuel : Nat) (ts : List String) (acc : List HostTerm.Name) :
    Option (Prod (List HostTerm.Name) (List String)) :=
  match fuel, ts with
  | 0, _ => none
  | _, [] => none
  | Nat.succ n, ")" :: rest => some (acc, rest)
  | Nat.succ n, t :: rest =>
    if isNameSeg t then
      parseWalkOpenParen n rest (acc ++ [HostTerm.n t])
    else none

/-- `open Ns` and `open Ns (a b)` names. Fail closed on empty names. -/
def parseWalkOpenItems (fuel : Nat) (ts : List String) (acc : List HostTerm.Name) :
    Option (Prod (List HostTerm.Name) (List String)) :=
  match fuel, ts with
  | 0, _ => none
  | _, [] => if acc.isEmpty then none else some (acc, [])
  | Nat.succ n, t :: rest =>
    if isWalkCmdStart t then
      if acc.isEmpty then none else some (acc, t :: rest)
    else if t == "(" then
      match parseWalkOpenParen n rest acc with
      | none => none
      | some (acc2, rest2) => parseWalkOpenItems n rest2 acc2
    else
      match parseDotted (t :: rest) with
      | none => if acc.isEmpty then none else some (acc, t :: rest)
      | some (nm, rest2) =>
        parseWalkOpenItems n rest2 (acc ++ [HostTerm.n nm])

/-- `open Ns` or `open Ns (a b)`. Fail closed on empty names.
    Emits Cmd.openNs. Not skipOneCmd. -/
def parseWalkOpen (fuel : Nat) (ts : List String) :
    Option (Prod Cmd (List String)) :=
  match ts with
  | "open" :: rest =>
    match parseWalkOpenItems fuel rest [] with
    | none => none
    | some (names, rest2) =>
      if names.isEmpty then none
      else some (Cmd.openNs names, rest2)
  | _ => none

/-- `axiom name : T`. Fail closed when the type is missing. -/
def parseWalkAxiom (fuel : Nat) (ts : List String) :
    Option (Prod Cmd (List String)) :=
  match fuel with
  | 0 => none
  | Nat.succ n =>
    match ts with
    | "axiom" :: name :: ":" :: rest =>
      if !isNameSeg name then none
      else
        match parseWalkType n rest with
        | none => none
        | some (ty, rest2) =>
          some (Cmd.axiom_ (HostTerm.n name) ty, rest2)
    | _ => none

/-- Universe identifiers until the next command. Fail closed on empty. -/
def parseWalkUniverseNames (ts : List String) (acc : List HostTerm.Name) :
    Option (Prod (List HostTerm.Name) (List String)) :=
  match ts with
  | [] => if acc.isEmpty then none else some (acc, [])
  | t :: rest =>
    if isWalkCmdStart t then
      if acc.isEmpty then none else some (acc, t :: rest)
    else if isNameSeg t then
      parseWalkUniverseNames rest (acc ++ [HostTerm.n t])
    else none

/-- `universe u` or `universes u v`. Fail closed on empty names. -/
def parseWalkUniverse (ts : List String) : Option (Prod Cmd (List String)) :=
  match ts with
  | "universe" :: rest =>
    match parseWalkUniverseNames rest [] with
    | none => none
    | some (names, rest2) => some (Cmd.universe_ names, rest2)
  | "universes" :: rest =>
    match parseWalkUniverseNames rest [] with
    | none => none
    | some (names, rest2) => some (Cmd.universe_ names, rest2)
  | _ => none

/-- Lit / const / var bodies the kernel can record without a tactic tree. -/
def walkTermIsAtom : HostTerm.Term -> Bool
  | Term.var _ => true
  | Term.litNat _ => true
  | Term.litString _ => true
  | Term.litBool _ => true
  | Term.none_ => true
  | Term.const _ => true
  | _ => false

/-- Tokens until the next command start. Empty head is allowed. -/
def takeUntilWalkCmd (ts : List String) : Prod (List String) (List String) :=
  match ts with
  | [] => ([], [])
  | t :: rest =>
    if isWalkCmdStart t then ([], t :: rest)
    else
      let p := takeUntilWalkCmd rest
      (t :: p.fst, p.snd)

/-- Skip a type ascription until `=>`. Nested parens use dropUntilClose.
    Fuel: dropUntilClose result is not a structural sublist. -/
def dropUntilArrow : Nat -> List String -> List String
  | 0, rest => rest
  | _, [] => []
  | Nat.succ _, "=>" :: rest => "=>" :: rest
  | Nat.succ n, "(" :: rest => dropUntilArrow n (dropUntilClose ")" rest)
  | Nat.succ n, t :: rest =>
    if isWalkCmdStart t then t :: rest else dropUntilArrow n rest

/-- Names inside `(x y : T)`. Type after `:` is dropped through `)`. -/
def takeParenBinderNames : Nat -> List String -> List String ->
    Option (Prod (List String) (List String))
  | 0, _, _ => none
  | _, [], _ => none
  | Nat.succ _, ")" :: rest, acc =>
    if acc.isEmpty then none else some (acc, rest)
  | Nat.succ _, ":" :: rest, acc =>
    if acc.isEmpty then none
    else some (acc, dropUntilClose ")" rest)
  | Nat.succ n, t :: rest, acc =>
    if isNameSeg t then takeParenBinderNames n rest (acc ++ [t])
    else none

/-- Fun binders until `=>`. Fail closed on empty.
    Fuel: rest after dropUntilClose / takeParenBinderNames is not structural. -/
def takeFunBinders : Nat -> List String -> List String ->
    Option (Prod (List String) (List String))
  | 0, _, _ => none
  | _, [], _ => none
  | Nat.succ _, "=>" :: rest, acc =>
    if acc.isEmpty then none else some (acc, rest)
  | Nat.succ n, "(" :: rest, acc =>
    match takeParenBinderNames n rest [] with
    | none => none
    | some (ns, rest2) => takeFunBinders n rest2 (acc ++ ns)
  | Nat.succ n, "{" :: rest, acc =>
    takeFunBinders n (dropUntilClose "}" rest) acc
  | Nat.succ n, "[" :: rest, acc =>
    takeFunBinders n (dropUntilClose "]" rest) acc
  | Nat.succ n, ":" :: rest, acc =>
    takeFunBinders n (dropUntilArrow n rest) acc
  | Nat.succ n, t :: rest, acc =>
    if isWalkCmdStart t then none
    else if isNameSeg t then takeFunBinders n rest (acc ++ [t])
    else none

/-- Nested Term.app of const `fun` and each binder var. Existing constructors. -/
def foldFunBinders (bs : List String) (body : HostTerm.Term) : HostTerm.Term :=
  match bs with
  | [] => body
  | x :: rest =>
    Term.app
      (Term.app (Term.const (HostTerm.n "fun")) (Term.var (HostTerm.n x)))
      (foldFunBinders rest body)

/-- Nested Term.app of a head onto tokens. Ident is const; else litString. -/
def foldAppConsts (head : HostTerm.Term) (ts : List String) : HostTerm.Term :=
  match ts with
  | [] => head
  | t :: rest =>
    let arg : HostTerm.Term :=
      if isNameSeg t then Term.const (HostTerm.n t)
      else if isNatTok t then
        match t.toNat? with
        | some k => Term.litNat k
        | none => Term.litString t
      else
        Term.litString t
    foldAppConsts (Term.app head arg) rest

/-- Consume tokens until the next command as nested Term.app of `head`. -/
def parseWalkApp (head : String) (ts : List String) :
    Option (Prod HostTerm.Term (List String)) :=
  let p := takeUntilWalkCmd ts
  if p.fst.isEmpty then none
  else some (foldAppConsts (Term.const (HostTerm.n head)) p.fst, p.snd)

/-- Wrap a non-atom parseTermN result so isFunByBody holds. -/
def wrapNonAtom (tm : HostTerm.Term) : HostTerm.Term :=
  if walkTermIsAtom tm then tm
  else Term.app (Term.const (HostTerm.n "fun")) tm

/-- `by` tactic tree until the next command. Existing Term.app / const. -/
def parseWalkBy (ts : List String) :
    Option (Prod HostTerm.Term (List String)) :=
  match ts with
  | "by" :: rest => parseWalkApp "by" rest
  | _ => none

/-- `do` sequence until the next command. Existing Term.app / const. -/
def parseWalkDo (ts : List String) :
    Option (Prod HostTerm.Term (List String)) :=
  match ts with
  | "do" :: rest => parseWalkApp "do" rest
  | _ => none

/-- Tokens until `then` or the next command. Empty head is allowed. -/
def takeUntilThen (ts : List String) : Prod (List String) (List String) :=
  match ts with
  | [] => ([], [])
  | t :: rest =>
    if isWalkCmdStart t then ([], t :: rest)
    else if t == "then" then ([], t :: rest)
    else
      let p := takeUntilThen rest
      (t :: p.fst, p.snd)

/-- Tokens until `else` at if-depth 0 or the next command.
    Nested `if` raises depth so inner `else` stays in the then tokens. -/
def takeUntilElse (depth : Nat) (ts : List String) :
    Prod (List String) (List String) :=
  match ts with
  | [] => ([], [])
  | t :: rest =>
    if isWalkCmdStart t then ([], t :: rest)
    else if t == "if" then
      let p := takeUntilElse (depth + 1) rest
      (t :: p.fst, p.snd)
    else if t == "else" then
      match depth with
      | 0 => ([], t :: rest)
      | Nat.succ d =>
        let p := takeUntilElse d rest
        (t :: p.fst, p.snd)
    else
      let p := takeUntilElse depth rest
      (t :: p.fst, p.snd)

/-- Tokens until `with` or the next command. Empty head is allowed. -/
def takeUntilWith (ts : List String) : Prod (List String) (List String) :=
  match ts with
  | [] => ([], [])
  | t :: rest =>
    if isWalkCmdStart t then ([], t :: rest)
    else if t == "with" then ([], t :: rest)
    else
      let p := takeUntilWith rest
      (t :: p.fst, p.snd)

/-- One match pattern. Bare ident is Pat.var (mulGrade g).
    Qualified lastSeg is Pat.ctor0 (Mult.mult0).
    `none` / `some x` / `.ctor` are body-match arms.
    `| []` is Pat.ctor0 nil. `| h :: t` is Pat.ctor0 cons. -/
def parsePatComma (ts : List String) : Option (Prod Pat (List String)) :=
  match ts with
  | "_" :: rest => some (Pat.wild, rest)
  | "none" :: rest => some (Pat.ctor0 (HostTerm.n "none"), rest)
  | "some" :: t :: rest =>
    if isNameSeg t then some (Pat.someVar (HostTerm.n t), rest)
    else none
  | "." :: t :: rest =>
    if isNameSeg t then some (Pat.ctor0 (HostTerm.n t), rest)
    else none
  | "[" :: "]" :: rest => some (Pat.ctor0 (HostTerm.n "nil"), rest)
  | t :: rest =>
    if isNatTok t then
      match t.toNat? with
      | some k => some (Pat.litNat k, rest)
      | none => none
    else
      match rest with
      | "." :: _ =>
        match parseQualLast (t :: rest) with
        | some (last, rest2) => some (Pat.ctor0 (HostTerm.n last), rest2)
        | none => none
      | ":" :: ":" :: u :: rest2 =>
        if isNameSeg t && (isNameSeg u || u == "_") then
          some (Pat.ctor0 (HostTerm.n "cons"), rest2)
        else if t == "mult0" || t == "mult1" || t == "multOmega" then
          some (Pat.ctor0 (HostTerm.n t), rest)
        else if isNameSeg t then
          some (Pat.var (HostTerm.n t), rest)
        else
          none
      | "::" :: u :: rest2 =>
        if isNameSeg t && (isNameSeg u || u == "_") then
          some (Pat.ctor0 (HostTerm.n "cons"), rest2)
        else if isNameSeg t then
          some (Pat.var (HostTerm.n t), rest)
        else
          none
      | _ =>
        if t == "mult0" || t == "mult1" || t == "multOmega" then
          some (Pat.ctor0 (HostTerm.n t), rest)
        else if isNameSeg t then
          some (Pat.var (HostTerm.n t), rest)
        else
          none
  | [] => none

/-- Comma-separated patterns. `| Mult.mult0, Mult.mult0` is two pats. -/
def parseCommaPatList (fuel : Nat) (ts : List String) :
    Option (Prod (List Pat) (List String)) :=
  match fuel with
  | 0 => none
  | Nat.succ k =>
    match parsePatComma ts with
    | none => none
    | some (p, rest) =>
      match rest with
      | "," :: rest2 =>
        match parseCommaPatList k rest2 with
        | some (ps, rest3) => some (p :: ps, rest3)
        | none => none
      | _ => some ([p], rest)

/-- Inner pats become nested Term.match_ on scrut1, scrut2, ... -/
def nestPatsFrom (i : Nat) : List Pat -> HostTerm.Term -> HostTerm.Term
  | [], body => body
  | p :: rest, body =>
    Term.match_ (Term.var (HostTerm.n s!"scrut{i}"))
      [(p, nestPatsFrom (i + 1) rest body)]

/-- First pat is the outer arm. Remaining pats nest. -/
def nestCommaArm (ps : List Pat) (body : HostTerm.Term) : Option (Prod Pat HostTerm.Term) :=
  match ps with
  | [] => none
  | p :: rest => some (p, nestPatsFrom 1 rest body)

/-- Arms as Term.match_ on the given scrut. Equation `| p =>` still uses dummy
    scrut0 via commaArmsToMatch. `match e with` uses the parsed e. -/
def armsToMatch (scrut : HostTerm.Term)
    (arms : List (Prod (List Pat) HostTerm.Term)) : Option HostTerm.Term :=
  let rec go (xs : List (Prod (List Pat) HostTerm.Term))
      (acc : List (Prod Pat HostTerm.Term)) : Option HostTerm.Term :=
    match xs with
    | [] =>
      if acc.isEmpty then none
      else some (Term.match_ scrut acc.reverse)
    | (ps, body) :: rest =>
      match nestCommaArm ps body with
      | none => none
      | some arm => go rest (arm :: acc)
  go arms []

/-- Comma-pattern equation arms as one match on dummy scrut0. -/
def commaArmsToMatch (arms : List (Prod (List Pat) HostTerm.Term)) :
    Option HostTerm.Term :=
  armsToMatch (Term.var (HostTerm.n "scrut0")) arms

/-- Tokens of a match scrutinee as a Term. `ctxFind ctx n` is parseTermN. -/
def parseWalkScrutTerm (fuel : Nat) (ts : List String) : HostTerm.Term :=
  match parseTermN fuel ts with
  | some (tm, leftover) => foldAppConsts tm leftover
  | none =>
    match ts with
    | t :: rest =>
      let head : HostTerm.Term :=
        if isNameSeg t then Term.const (HostTerm.n t)
        else Term.litString t
      foldAppConsts head rest
    | [] => Term.const (HostTerm.n "fun")

/-- Outer bar is `| Qual.ctor`, `| none`, `| some`, `| []`, or `| ident`.
    Nested match `| .ok` / `| .error` stays in the arm. -/
def isOuterBarStart (ts : List String) : Bool :=
  match ts with
  | "|" :: t :: "." :: _ => isNameSeg t
  | "|" :: "none" :: _ => true
  | "|" :: "some" :: _ => true
  | "|" :: "[" :: _ => true
  | "|" :: t :: _ => isNameSeg t
  | _ => false

/-- Tokens until the next outer bar or command. -/
def takeUntilOuterBarOrCmd (ts : List String) :
    Prod (List String) (List String) :=
  match ts with
  | [] => ([], [])
  | t :: rest =>
    if isWalkCmdStart t then ([], t :: rest)
    else if isOuterBarStart (t :: rest) then ([], t :: rest)
    else
      let p := takeUntilOuterBarOrCmd rest
      (t :: p.fst, p.snd)

/-- Tokens until any `|` or command. Dotted ctor arm bodies (`.error e`). -/
def takeUntilAnyBarOrCmd (ts : List String) :
    Prod (List String) (List String) :=
  match ts with
  | [] => ([], [])
  | t :: rest =>
    if isWalkCmdStart t then ([], t :: rest)
    else if t == "|" then ([], t :: rest)
    else
      let p := takeUntilAnyBarOrCmd rest
      (t :: p.fst, p.snd)

/-- Ctor field names and list `::` between the pattern and `=>`.
    tokenizeHostTerm emits `:` `:` for `::`. A single `::` token also skips. -/
def skipPatBinders (ts : List String) : List String :=
  match ts with
  | [] => []
  | "=>" :: rest => "=>" :: rest
  | ":" :: rest => skipPatBinders rest
  | "::" :: rest => skipPatBinders rest
  | t :: rest =>
    if isNameSeg t then skipPatBinders rest else t :: rest

/-- Last named binder as equation scrut. Empty binders stay dummy scrut0. -/
def eqScrutOfBinders (bs : List (Prod HostTerm.Name HostType)) : HostTerm.Term :=
  match bs.reverse with
  | (nm, _) :: _ => Term.var nm
  | [] => Term.var (HostTerm.n "scrut0")

/-- Remaining arrow domain is a bound binder so `| p =>` matches it.
    Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
    Clause 3.2 and Clause 6.3. -/
def peelEqArrow (bs : List (Prod HostTerm.Name HostType)) (ty : HostType) :
    Prod (List (Prod HostTerm.Name HostType)) HostType :=
  match ty with
  | HostType.arrow d c =>
    (bs ++ [(HostTerm.n "scrut0", d)], c)
  | _ => (bs, ty)

/-- Arm body the term parser cannot take, as nested Term.app of const fun. -/
def parseWalkArmApp (ts : List String) :
    Option (Prod HostTerm.Term (List String)) :=
  let p := takeUntilOuterBarOrCmd ts
  if p.fst.isEmpty then none
  else some (foldAppConsts (Term.const (HostTerm.n "fun")) p.fst, p.snd)

mutual
  /-- Fun / by / do / if / match / let / parseTermN / leftover app.
      Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
      Clause 3.2 and Clause 6.3. -/
  def parseWalkBody (fuel : Nat) (ts : List String) :
      Option (Prod HostTerm.Term (List String)) :=
    match fuel with
    | 0 => none
    | Nat.succ n =>
      match ts with
      | "fun" :: rest => parseWalkFun n rest
      | "by" :: rest => parseWalkBy ("by" :: rest)
      | "do" :: rest => parseWalkDo ("do" :: rest)
      | "if" :: rest => parseWalkIf n ("if" :: rest)
      | "let" :: rest => parseWalkLet n ("let" :: rest)
      | "match" :: rest =>
        let p := takeUntilWith rest
        if p.fst.isEmpty then parseWalkApp "fun" ("match" :: rest)
        else
          match p.snd with
          | "with" :: rest2 =>
            let scrut := parseWalkScrutTerm n p.fst
            match parseWalkMatchTerm n scrut rest2 with
            | some q => some q
            | none => parseWalkApp "fun" ("match" :: rest)
          | _ => parseWalkApp "fun" ("match" :: rest)
      | "rfl" :: rest => some (Term.const (HostTerm.n "rfl"), rest)
      | _ =>
        match parseTermN n ts with
        | some (tm, rest) => some (wrapNonAtom tm, rest)
        | none => parseWalkApp "fun" ts
  termination_by fuel

  /-- `fun x y => body` as nested Term.app of const fun. -/
  def parseWalkFun (fuel : Nat) (ts : List String) :
      Option (Prod HostTerm.Term (List String)) :=
    match fuel with
    | 0 => none
    | Nat.succ n =>
      match takeFunBinders n ts [] with
      | none => none
      | some (bs, rest) =>
        match parseWalkBody n rest with
        | none => none
        | some (body, rest2) => some (foldFunBinders bs body, rest2)
  termination_by fuel

  /-- `if c then t else e` as Term.ite. Nested `else if` is nested ite.
      Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
      Clause 3.2 and Clause 6.3. -/
  def parseWalkIf (fuel : Nat) (ts : List String) :
      Option (Prod HostTerm.Term (List String)) :=
    match fuel with
    | 0 => none
    | Nat.succ n =>
      match ts with
      | "if" :: rest =>
        let cpart := takeUntilThen rest
        if cpart.fst.isEmpty then none
        else
          match cpart.snd with
          | "then" :: rest2 =>
            let tpart := takeUntilElse 0 rest2
            if tpart.fst.isEmpty then none
            else
              match tpart.snd with
              | "else" :: rest3 =>
                match parseWalkBody n tpart.fst with
                | none => none
                | some (thn, _) =>
                  match parseWalkBody n rest3 with
                  | none => none
                  | some (els, rest4) =>
                    let cond :=
                      foldAppConsts (Term.const (HostTerm.n "fun")) cpart.fst
                    some (Term.ite cond thn els, rest4)
              | _ => none
          | _ => none
      | _ => none
  termination_by fuel

  /-- `let x := v body` as Term.let_. Nested let is nested let_.
      Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
      Clause 3.2 and Clause 6.3. -/
  def parseWalkLet (fuel : Nat) (ts : List String) :
      Option (Prod HostTerm.Term (List String)) :=
    match fuel with
    | 0 => none
    | Nat.succ n =>
      match ts with
      | "let" :: name :: rest0 =>
        if !isNameSeg name then none
        else
          let rest1 :=
            match rest0 with
            | ":" :: more => skipUntilAssign more
            | _ => rest0
          match rest1 with
          | ":=" :: rest2 =>
            match parseWalkBody n rest2 with
            | none => none
            | some (v, rest3) =>
              match parseWalkBody n rest3 with
              | none => none
              | some (b, rest4) =>
                some (Term.let_ (HostTerm.n name) v b, rest4)
          | _ => none
      | _ => none
  termination_by fuel

  /-- Arm body: if / match / let / fun / by / do / dotted ctor / parseTermN. -/
  def parseWalkArmBody (fuel : Nat) (ts : List String) :
      Option (Prod HostTerm.Term (List String)) :=
    match fuel with
    | 0 => none
    | Nat.succ n =>
      match ts with
      | "if" :: _ => parseWalkIf n ts
      | "match" :: _ => parseWalkBody n ts
      | "let" :: _ => parseWalkLet n ts
      | "fun" :: rest => parseWalkFun n rest
      | "by" :: _ => parseWalkBy ts
      | "do" :: _ => parseWalkDo ts
      | "." :: t :: _ =>
        if !isNameSeg t then parseWalkArmApp ts
        else
          let p := takeUntilAnyBarOrCmd ts
          if p.fst.isEmpty then none
          else
            some (foldAppConsts (Term.const (HostTerm.n "fun")) p.fst, p.snd)
      | _ =>
        match parseTermN n ts with
        | some (tm, rest) =>
          match rest with
          | [] => some (wrapNonAtom tm, rest)
          | t :: _ =>
            if isWalkCmdStart t || isOuterBarStart rest || t == "|" then
              some (wrapNonAtom tm, rest)
            else
              parseWalkArmApp ts
        | none => parseWalkArmApp ts
  termination_by fuel

  /-- `| p => body` arms. Nested `|` after `match` stays in parseWalkArmBody. -/
  def parseWalkMatchArms (fuel : Nat) (ts : List String) :
      Option (Prod (List (Prod (List Pat) HostTerm.Term)) (List String)) :=
    match fuel with
    | 0 => none
    | Nat.succ k =>
      match ts with
      | "|" :: rest =>
        match parseCommaPatList k rest with
        | none => none
        | some (ps, rest2) =>
          match skipPatBinders rest2 with
          | "=>" :: rest3 =>
            match parseWalkArmBody k rest3 with
            | none => none
            | some (tm, rest4) =>
              match rest4 with
              | "|" :: _ =>
                match parseWalkMatchArms k rest4 with
                | some (more, rest5) => some ((ps, tm) :: more, rest5)
                | none => none
              | _ => some ([(ps, tm)], rest4)
          | _ => none
      | _ => none
  termination_by fuel

  /-- `| p => body` arms as Term.match_ on the given scrut Term, not dummy
      scrut0. Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
      Clause 3.2 and Clause 6.3. -/
  def parseWalkMatchTerm (fuel : Nat) (scrut : HostTerm.Term) (ts : List String) :
      Option (Prod HostTerm.Term (List String)) :=
    match fuel with
    | 0 => none
    | Nat.succ n =>
      match parseWalkMatchArms n ts with
      | none => none
      | some (arms, rest) =>
        match armsToMatch scrut arms with
        | none => none
        | some body => some (body, rest)
  termination_by fuel

  /-- Equation-style `| p => body` as Term.match_ on the last named binder.
      Empty binders stay dummy scrut0. Remaining-arrow peels in
      parseWalkDefAssign. `match e with | arms` uses parseWalkMatchTerm.
      Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
      Clause 3.2 and Clause 6.3. -/
  def parseWalkMatch (fuel : Nat) (bs : List (Prod HostTerm.Name HostType))
      (ts : List String) :
      Option (Prod HostTerm.Term (List String)) :=
    match fuel with
    | 0 => none
    | Nat.succ n =>
      parseWalkMatchTerm n (eqScrutOfBinders bs) ts
end

/-- `rfl`, `fun`, `by` tactic trees, `do`, parseTermN, or leftover app. -/
def parseWalkProof (fuel : Nat) (ts : List String) :
    Option (Prod HostTerm.Term (List String)) :=
  parseWalkBody fuel ts

/-- Equality `lhs = rhs` is Prop. Else a walk HostType. -/
def parseWalkExampleTy (fuel : Nat) (ts : List String) :
    Option (Prod HostType (List String)) :=
  match parseTermN fuel ts with
  | some (_, "=" :: rest) =>
    match parseTermN fuel rest with
    | some (_, rest2) => some (HostType.named (HostTerm.n "Prop"), rest2)
    | none => none
  | _ => parseWalkType fuel ts

/-- `example : T := proof`. Optional name. Fail closed without a type or proof. -/
def parseWalkExample (fuel : Nat) (ts : List String) :
    Option (Prod Cmd (List String)) :=
  match fuel with
  | 0 => none
  | Nat.succ n =>
    match ts with
    | "example" :: rest =>
      let rest1 :=
        match rest with
        | nm :: ":" :: _ => if isNameSeg nm then rest.tail else rest
        | _ => rest
      let rest2 := skipInstPrefix n rest1
      match rest2 with
      | ":" :: rest3 =>
        match parseWalkExampleTy n rest3 with
        | none => none
        | some (ty, rest4) =>
          match rest4 with
          | ":=" :: rest5 =>
            match parseWalkProof n rest5 with
            | none => none
            | some (body, rest6) =>
              some (Cmd.example_ ty body, skipUntilWalkCmd rest6)
          | _ => none
      | _ => none
    | _ => none

/-- `theorem name binders : T := fun / by / term`. Miss is none, not skip. -/
def parseWalkTheoremAssign (fuel : Nat) (ts : List String) :
    Option (Prod Cmd (List String)) :=
  match fuel with
  | 0 => none
  | Nat.succ n =>
    match ts with
    | "theorem" :: name :: rest0 =>
      if !isNameSeg name then none
      else
        let rest1 := skipInstPrefixes n rest0
        match rest1 with
        | ":" :: rest2 =>
          match parseWalkExampleTy n rest2 with
          | none => none
          | some (ty, rest3) =>
            match rest3 with
            | ":=" :: rest4 =>
              match parseWalkProof n rest4 with
              | none => none
              | some (body, rest5) =>
                some (Cmd.def_ (HostTerm.n name) (some ty) body,
                  skipUntilWalkCmd rest5)
            | _ => none
        | _ => none
    | _ => none

/-- `| p, q => body` arms. Fuel bounds the arm list. -/
def parseCommaArms (fuel : Nat) (ts : List String) :
    Option (Prod (List (Prod (List Pat) HostTerm.Term)) (List String)) :=
  match fuel with
  | 0 => none
  | Nat.succ k =>
    match ts with
    | "|" :: rest =>
      match parseCommaPatList k rest with
      | none => none
      | some (ps, rest2) =>
        match rest2 with
        | "=>" :: rest3 =>
          match parseTermN k rest3 with
          | none => none
          | some (tm, rest4) =>
            match rest4 with
            | "|" :: _ =>
              match parseCommaArms k rest4 with
              | some (more, rest5) => some ((ps, tm) :: more, rest5)
              | none => none
            | _ => some ([(ps, tm)], rest4)
        | _ => none
    | _ => none

/-- `def name : T | p, q => body`. Unary `| p =>` stays parseDefN. -/
def parseDefComma (fuel : Nat) (ts : List String) :
    Option (Prod Cmd (List String)) :=
  match fuel with
  | 0 => none
  | Nat.succ k =>
    match ts with
    | "def" :: name :: ":" :: rest =>
      if !isNameSeg name then none
      else
        match parseType rest with
        | none => none
        | some (ty, rest2) =>
          match rest2 with
          | "|" :: _ =>
            match parseCommaArms k rest2 with
            | none => none
            | some (arms, rest3) =>
              match commaArmsToMatch arms with
              | none => none
              | some body =>
                some (Cmd.def_ (HostTerm.n name) (some ty) body, rest3)
          | _ => none
    | _ => none

/-- `def name binders : T := fun / by / do / term` or `|` equation match.
    Named binders are Cmd.defBind so checkCmdN can bind them. No binders
    stay Cmd.def_. After the type, `|` is parseWalkMatch on the last bound
    binder Term.var. A remaining arrow peels as bound scrut0. `:=` stays.
    Named `Except String Mult` is parseWalkTypeAtom args. Miss is none, not skip.
    Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
    Clause 3.2 and Clause 6.3. -/
def parseWalkDefAssign (fuel : Nat) (ts : List String) :
    Option (Prod Cmd (List String)) :=
  match fuel with
  | 0 => none
  | Nat.succ n =>
    match ts with
    | "def" :: name :: rest0 =>
      if !isNameSeg name then none
      else
        match parseWalkNamedBinders n rest0 [] with
        | none => none
        | some (bs, rest1) =>
          match rest1 with
          | ":" :: rest2 =>
            match parseWalkType n rest2 with
            | none => none
            | some (ty, rest3) =>
              match rest3 with
              | ":=" :: rest4 =>
                match parseWalkProof n rest4 with
                | none => none
                | some (body, rest5) =>
                  some (emitWalkDef (HostTerm.n name) bs ty body,
                    skipUntilWalkCmd rest5)
              | "|" :: _ =>
                let peeled := peelEqArrow bs ty
                match parseWalkMatch n peeled.fst rest3 with
                | none => none
                | some (body, rest4) =>
                  some (emitWalkDef (HostTerm.n name) peeled.fst peeled.snd body,
                    skipUntilWalkCmd rest4)
              | _ => none
          | _ => none
    | _ => none

/-- One inner mutual command. Miss is none, not skipOneCmd. -/
def parseWalkMutualOne (fuel : Nat) (ts : List String) :
    Option (Prod Cmd (List String)) :=
  match ts with
  | "inductive" :: _ => parseWalkInd fuel ts
  | "structure" :: _ => parseWalkStruct fuel ts
  | "abbrev" :: _ => parseWalkAbbrev fuel ts
  | "class" :: _ => parseWalkClass fuel ts
  | "instance" :: _ => parseWalkInstance fuel ts
  | "axiom" :: _ => parseWalkAxiom fuel ts
  | "example" :: _ => parseWalkExample fuel ts
  | "def" :: _ =>
    match parseDefN fuel ts with
    | some p => some p
    | none =>
      match parseDefComma fuel ts with
      | some p => some p
      | none => parseWalkDefAssign fuel ts
  | "theorem" :: _ =>
    match parseRflTheorem fuel ts with
    | some p => some p
    | none => parseWalkTheoremAssign fuel ts
  | _ => none

/-- Inner mutual commands until `end`. Fail closed on empty or unparsed. -/
def parseWalkMutualGo (fuel : Nat) (ts : List String) (acc : List Cmd) :
    Option (Prod Cmd (List String)) :=
  match fuel, ts with
  | 0, _ => none
  | _, [] => none
  | Nat.succ n, "end" :: rest =>
    if acc.isEmpty then none
    else
      let rest2 :=
        match rest with
        | t :: r =>
          if isNameSeg t && !isWalkCmdStart t then r else rest
        | [] => []
      some (Cmd.mutual_ acc.reverse, rest2)
  | Nat.succ n, rest =>
    match parseWalkMutualOne n rest with
    | none => none
    | some (c, rest2) => parseWalkMutualGo n rest2 (c :: acc)

/-- `mutual` ... `end`. Fail closed on empty inner cmds. -/
def parseWalkMutual (fuel : Nat) (ts : List String) :
    Option (Prod Cmd (List String)) :=
  match ts with
  | "mutual" :: rest => parseWalkMutualGo fuel rest []
  | _ => none

/-- Mult dialect plus comma-pattern defs.
    abbrev / structure / inductive / instance / syntax / macro_rules / class
    / open / axiom / example / mutual / universe are checkers (not skip-fold).
    They emit Cmd.abbrev_ / structure_ / inductive_ / instance_ / syntax_ /
    macro_rules_ / class_ / openNs / axiom_ / example_ / mutual_ / universe_.
    Dummy walkRecordCmd is gone. `end` closes. Remaining tokens after
    `end` are dropped. -/
def parseCmdsCommaN (fuel : Nat) (sawNs sawEnd : Bool) (acc : List Cmd)
    (ts : List String) : Option (List Cmd) :=
  match fuel with
  | 0 => none
  | Nat.succ k =>
    if sawEnd then
      if acc.isEmpty then none else some acc.reverse
    else
      match ts with
      | [] =>
        if acc.isEmpty then none else some acc.reverse
      | "import" :: rest =>
        if sawNs then
          parseCmdsCommaN k sawNs sawEnd acc (skipOneCmd ts)
        else
          match parseDotted rest with
          | some (nm, rest2) =>
            let c := Cmd.importModule (HostTerm.n nm)
            parseCmdsCommaN k sawNs sawEnd (c :: acc) rest2
          | none => parseCmdsCommaN k sawNs sawEnd acc (skipOneCmd ts)
      | "namespace" :: rest =>
        if sawNs then
          parseCmdsCommaN k sawNs sawEnd acc (skipOneCmd ts)
        else
          match parseDotted rest with
          | some (nm, rest2) =>
            if nm == multNs then
              let c := Cmd.namespace (HostTerm.n nm)
              parseCmdsCommaN k true sawEnd (c :: acc) rest2
            else
              parseCmdsCommaN k sawNs sawEnd acc (skipOneCmd ts)
          | none => parseCmdsCommaN k sawNs sawEnd acc (skipOneCmd ts)
      | "end" :: rest =>
        if !sawNs then
          parseCmdsCommaN k sawNs sawEnd acc (skipOneCmd ts)
        else
          match parseDotted rest with
          | some (nm, rest2) =>
            if nm == multNs then
              let c := Cmd.endNamespace (HostTerm.n nm)
              parseCmdsCommaN k sawNs true (c :: acc) rest2
            else
              parseCmdsCommaN k sawNs sawEnd acc (skipOneCmd ts)
          | none => parseCmdsCommaN k sawNs sawEnd acc (skipOneCmd ts)
      | "inductive" :: _ =>
        match parseWalkInd k ts with
        | some (c, rest) =>
          parseCmdsCommaN k sawNs sawEnd (c :: acc) rest
        | none => none
      | "structure" :: _ =>
        match parseWalkStruct k ts with
        | some (c, rest) =>
          parseCmdsCommaN k sawNs sawEnd (c :: acc) rest
        | none => none
      | "abbrev" :: _ =>
        match parseWalkAbbrev k ts with
        | some (c, rest) =>
          parseCmdsCommaN k sawNs sawEnd (c :: acc) rest
        | none => none
      | "instance" :: _ =>
        match parseWalkInstance k ts with
        | some (c, rest) =>
          parseCmdsCommaN k sawNs sawEnd (c :: acc) rest
        | none => none
      | "syntax" :: _ =>
        match parseWalkSyntax k ts with
        | some (c, rest) =>
          parseCmdsCommaN k sawNs sawEnd (c :: acc) rest
        | none => none
      | "macro_rules" :: _ =>
        match parseWalkMacroRules ts with
        | some (c, rest) =>
          parseCmdsCommaN k sawNs sawEnd (c :: acc) rest
        | none => none
      | "class" :: _ =>
        match parseWalkClass k ts with
        | some (c, rest) =>
          parseCmdsCommaN k sawNs sawEnd (c :: acc) rest
        | none => none
      | "open" :: _ =>
        match parseWalkOpen k ts with
        | some (c, rest) =>
          parseCmdsCommaN k sawNs sawEnd (c :: acc) rest
        | none => none
      | "axiom" :: _ =>
        match parseWalkAxiom k ts with
        | some (c, rest) =>
          parseCmdsCommaN k sawNs sawEnd (c :: acc) rest
        | none => none
      | "example" :: _ =>
        match parseWalkExample k ts with
        | some (c, rest) =>
          parseCmdsCommaN k sawNs sawEnd (c :: acc) rest
        | none => none
      | "mutual" :: _ =>
        match parseWalkMutual k ts with
        | some (c, rest) =>
          parseCmdsCommaN k sawNs sawEnd (c :: acc) rest
        | none => none
      | "universe" :: _ =>
        match parseWalkUniverse ts with
        | some (c, rest) =>
          parseCmdsCommaN k sawNs sawEnd (c :: acc) rest
        | none => none
      | "universes" :: _ =>
        match parseWalkUniverse ts with
        | some (c, rest) =>
          parseCmdsCommaN k sawNs sawEnd (c :: acc) rest
        | none => none
      | "def" :: _ =>
        match parseDefN k ts with
        | some (c, rest) =>
          parseCmdsCommaN k sawNs sawEnd (c :: acc) rest
        | none =>
          match parseDefComma k ts with
          | some (c, rest) =>
            parseCmdsCommaN k sawNs sawEnd (c :: acc) rest
          | none =>
            match parseWalkDefAssign k ts with
            | some (c, rest) =>
              parseCmdsCommaN k sawNs sawEnd (c :: acc) rest
            | none => none
      | "theorem" :: _ =>
        match parseRflTheorem k ts with
        | some (c, rest) =>
          parseCmdsCommaN k sawNs sawEnd (c :: acc) rest
        | none =>
          match parseWalkTheoremAssign k ts with
          | some (c, rest) =>
            parseCmdsCommaN k sawNs sawEnd (c :: acc) rest
          | none => none
      | _ =>
        parseCmdsCommaN k sawNs sawEnd acc (skipOneCmd ts)

/-- True when a Cmd.def_ or Cmd.defBind names `nm`. -/
def moduleHasDef (m : HostTerm.Module) (nm : String) : Bool :=
  m.commands.any fun c =>
    match c with
    | Cmd.def_ x _ _ => x.raw == nm
    | Cmd.defBind x _ _ _ => x.raw == nm
    | _ => false

/-- Map tokenize-hostile punct to space so full Mult.lean tokenizes.
    `&` and `+` do not appear in addGrade. Phrase-scan is not this path. -/
def softenWalkTok (c : Char) : Char :=
  if c == '&' || c == '+' then ' ' else c

/-- Full on-disk Mult.lean, including comma-pattern addGrade.
    Skip-fold does not drop addGrade: source with `def addGrade` and no
    addGrade command is none. Phrase-scan is not this path.
    finishModule none is a front reject (walkHostTerm some), not a pass. -/
def parseMultCommaText (src : String) : Option HostTerm.Module :=
  match stripGo src.toList SMode.code [] with
  | none => none
  | some kept =>
    match tokGo (kept.map softenWalkTok) TMode.norm [] with
    | none => none
    | some ts =>
      if hasNsMarker ts || hasIndMarker ts then
        match parseCmdsCommaN parseFuel false false [] ts with
        | none => none
        | some cmds =>
          match finishModule cmds with
          | none => none
          | some m =>
            if (src.splitOn "def addGrade").length > 1 && !moduleHasDef m "addGrade" then
              none
            else
              some m
      else
        none

/-- Mill leftover line. kernelFailAt names the first failing command. -/
def kernelRejectLine (m : HostTerm.Module) : String :=
  match SystemsLean.HostKernel.kernelFailAt m with
  | some lab => "kernel reject: slakeChecker false at " ++ lab
  | none => "kernel reject: slakeChecker false"

/-- HostTerm module through slakeChecker. none is pass.
    Full source: readModule first. If that front misses comma-pattern
    match arms, parseMultCommaText lowers those arms to nested
    Term.match_ and slakeChecker still runs. addGrade is checked. -/
def walkHostTerm (src : String) : Option String :=
  match SystemsLean.SlakeCheckSource.readModule src with
  | some m =>
    if SystemsLean.HostKernel.slakeChecker m then none
    else some (kernelRejectLine m)
  | none =>
    match parseMultCommaText src with
    | none => some "front reject: no HostTerm module"
    | some m =>
      if SystemsLean.HostKernel.slakeChecker m then none
      else some (kernelRejectLine m)

/-- rejectLayer, then a HostTerm module that slakeChecker accepts.
    A rejectLayer none without a parsed HostTerm module is not a pass.
    kept reject still walks readModule then slakeChecker: kernelFailAt
    none already accepted that HostTerm module; afterKept is the
    CompilePath four-form filter, not the package walk.
    front reject walks the same full on-disk source through walkHostTerm.
    Do not split on def addGrade. none is pass. some is the fail line.
    Does not call Lean.Elab.processCommands.
    A missing object file is not a rejection. -/
def slakeCheckWalkLayer (src : String) : Option String :=
  match SystemsLean.SlakeCheckSource.rejectLayer src with
  | none => walkHostTerm src
  | some "kept reject" => walkHostTerm src
  | some "front reject" => walkHostTerm src
  | some layer => some layer

/-- One on-disk module through checkSource.
    rejectLayer none => true. Does not require a HostTerm module.
    Resolves the .lean path from the package collect.
    Does not call Lean.Elab.processCommands.
    Does not read or stat an object file.
    A missing object file is not a rejection.
    A false result is a rejectLayer miss, not package ownership. -/
def runSlakeCheckOnDiskIO (n : String) : IO UInt32 := do
  IO.println s!"slake-check on-disk {n}"
  IO.println "path is SlakeCheckSource.checkSource (rejectLayer none => true)"
  IO.println "does not call Lean.Elab.processCommands"
  IO.println "a missing object file is not a rejection"
  IO.println "this invocation does not by itself claim the source was accepted"
  IO.println "HostFront.parseSource is a line-oriented Mult-first dialect, not full Lean 4"
  IO.println "a real SystemsLean/*.lean file may reject; that is a front or kernel result, not package ownership"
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
    let read <-
      try
        let text <- IO.FS.readFile srcPath
        pure (some text)
      catch e =>
        printMiss s!"{n} unreadable source {e.toString}"
        pure none
    match read with
    | none => return 1
    | some text =>
      match SystemsLean.SlakeCheckSource.rejectLayer text with
      | none =>
        IO.println s!"slake-check checker returned true for {n}"
        IO.println "slakeOwnsPackageTypecheck false"
        flushOut
        return 0
      | some layer =>
        IO.eprintln s!"slake-check checker returned false for {n}"
        IO.eprintln layer
        IO.eprintln "that is not package ownership"
        IO.eprintln "slakeOwnsPackageTypecheck false"
        flushOut
        return 1

/-- One on-disk module under --walk-root, through checkSource.
    rejectLayer none => true. Does not require a HostTerm module.
    Does not call Lean.Elab.processCommands. -/
def runSlakeCheckAtRoot (n : String) (root : System.FilePath) : IO UInt32 := do
  IO.println s!"slake-check on-disk {n}"
  IO.println "path is SlakeCheckSource.checkSource (rejectLayer none => true)"
  IO.println "does not call Lean.Elab.processCommands"
  IO.println "a missing object file is not a rejection"
  IO.println "this invocation does not by itself claim the source was accepted"
  IO.println "HostFront.parseSource is a line-oriented Mult-first dialect, not full Lean 4"
  IO.println "a real SystemsLean/*.lean file may reject; that is a front or kernel result, not package ownership"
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
    let read <-
      try
        let text <- IO.FS.readFile srcPath
        pure (some text)
      catch e =>
        printMiss s!"{n} unreadable source {e.toString}"
        pure none
    match read with
    | none => return 1
    | some text =>
      match SystemsLean.SlakeCheckSource.rejectLayer text with
      | none =>
        IO.println s!"slake-check checker returned true for {n}"
        IO.println "slakeOwnsPackageTypecheck false"
        flushOut
        return 0
      | some layer =>
        IO.eprintln s!"slake-check checker returned false for {n}"
        IO.eprintln layer
        IO.eprintln "that is not package ownership"
        IO.eprintln "slakeOwnsPackageTypecheck false"
        flushOut
        return 1

/-- Slake's checker path. Not the Lean elaborator.
    A module name checks that one on-disk file through checkSource
    (rejectLayer none => true).
    No name checks the fixture.
    Neither claims package ownership. slakeOwnsPackageTypecheck stays false. -/
def runSlakeCheckIO (args : List String) : IO UInt32 := do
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

/-- Package walk through rejectLayer then HostKernel.slakeChecker.
    A rejectLayer none without a HostTerm module is not a pass.
    Does not call Lean.Elab.processCommands.
    Does not spawn. Does not write oleans.
    Does not read or stat an object file.
    A missing object file is not a rejection.
    --only NAME walks those names plus in-walk deps.
    slakeOwnsPackageTypecheck stays false even when fail is 0.
    Default parent walk uses this same walk.
    Leftover --compile-one is gone. -/
def runSlakeCheckWalkIO (args : List String) : IO UInt32 := do
  IO.println "slake-check-walk: rejectLayer then HostKernel.slakeChecker"
  IO.println "does not call Lean.Elab.processCommands"
  IO.println "a missing object file is not a rejection"
  IO.println "this walk does not write oleans"
  IO.println "this walk does not spawn"
  IO.println "this walk does not own the package"
  IO.println "slakeOwnsPackageTypecheck false"
  IO.println "FullHost false"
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
    printWalkCounts plan
    let mut passN : Nat := 0
    let mut failN : Nat := 0
    let mut skipN : Nat := 0
    let mut failed : List String := []
    for n in plan.order do
      let srcPath :=
        match plan.packed.find? (fun p => p.fst == n) with
        | some p => p.snd
        | none => plan.srcRoot / "missing.lean"
      if !(<- srcPath.pathExists) then
        failN := failN + 1
        failed := failed ++ [n]
        IO.eprintln s!"slake-check-walk miss {n} missing source"
      else
        let read <-
          try
            let text <- IO.FS.readFile srcPath
            pure (some text)
          catch e =>
            IO.eprintln s!"slake-check-walk miss {n} unreadable {e.toString}"
            pure none
        match read with
        | none =>
          failN := failN + 1
          failed := failed ++ [n]
        | some text =>
          match slakeCheckWalkLayer text with
          | none =>
            passN := passN + 1
            IO.println s!"slake-check-walk pass {n}"
          | some layer =>
            failN := failN + 1
            failed := failed ++ [n]
            IO.eprintln s!"slake-check-walk fail {n}"
            IO.eprintln layer
    IO.println s!"names={plan.order.length}"
    IO.println s!"pass={passN}"
    IO.println s!"fail={failN}"
    IO.println s!"skip={skipN}"
    IO.println "slakeOwnsPackageTypecheck false"
    IO.println "FullHost false"
    IO.println "leftover --compile-one is gone"
    flushOut
    if failN == 0 && passN == plan.order.length && skipN != plan.order.length then
      IO.println "slake-check-walk GREEN: rejectLayer then slakeChecker"
      IO.println "that is not package ownership"
      flushOut
      return 0
    else
      printMiss s!"slake-check-walk fail={failN} of names={plan.order.length}"
      for n in failed do
        IO.eprintln s!"fail {n}"
      flushOut
      return 1

/-- Parent: package-wide check through rejectLayer then readModule then
    HostKernel.slakeChecker. Does not spawn. Does not call
    Lean.Elab.processCommands. Leftover --compile-one is gone. -/
def runParentWalkIO (args : List String) : IO UInt32 := do
  IO.println "slake-typecheck-src-systems: default parent walk"
  IO.println "default walk is rejectLayer then readModule then HostKernel.slakeChecker"
  IO.println "does not call Lean.Elab.processCommands"
  IO.println "does not spawn spawnCompileOneChild"
  IO.println "this walk does not write oleans"
  IO.println "this walk does not own the package"
  IO.println "slakeOwnsPackageTypecheck false"
  IO.println "FullHost false"
  IO.println "leftover --compile-one is gone"
  flushOut
  runSlakeCheckWalkIO args

/-- Leftover --compile-one token. This driver does not elaborate it.
    It does not call Lean.Elab.IO.processCommands. -/
def runLeftoverCompileOneRejectIO : IO UInt32 := do
  printMiss "leftover --compile-one is gone; this driver does not elaborate it"
  IO.eprintln "does not call Lean.Elab.processCommands"
  return 1

unsafe def runPackageTypecheckIO (args : List String) : IO UInt32 := do
  let listCheck <- wantListCheck args
  if listCheck then
    return (<- runListCheckIO)
  if leftoverCompileOne args then
    return (<- runLeftoverCompileOneRejectIO)
  if wantSlakeCheckWalk args then
    return (<- runSlakeCheckWalkIO args)
  if wantSlakeCheck args then
    return (<- runSlakeCheckIO args)
  runParentWalkIO args

@[implemented_by runPackageTypecheckIO]
opaque runPackageTypecheckIOSafe (args : List String) : IO UInt32

end SystemsLean.PackageTypecheck

/-- Native ELF entry. Default parent walk is slakeChecker.
    slakeOwnsPackageTypecheck false. -/
def main (args : List String) : IO UInt32 :=
  SystemsLean.PackageTypecheck.runPackageTypecheckIOSafe args
"#

end SystemsLean.HostFrontLivePackageTypecheck
