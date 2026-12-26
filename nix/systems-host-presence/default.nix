# SPDX-License-Identifier: Unlicense
# Pure Nix systems host presence: skeleton files, unit-surface tokens,
# SYSTEMS_LEAN_HOST Lean modules (Mult..SelfHostBody), and tree-wide banned-jargon
# walk under src/systems. Fail-closed on missing paths, honesty tokens, or
# forbidden jargon. No bash, no ripgrep, no Python.
#
#   import ./systems-host-presence { inherit lib; root = novelSourceOrRepo; }
#   -> { ok, violations, summary }
#
# Specs data: ./specs.nix. Flake: checks.systems-host-presence.
# Live gate (does not require git-tracked flake store): just systems-host
# Workspace check.sh deleted; process glue is just systems-lake / systems-cc-probe.
# HOST-WITHOUT-LAKE-THIN-V0: just/host-without-lake.just is process glue;
# token mill stays dest Lean hostSpecs. Line cap fails if just mill returns.
# BENCH-RUNTIME-THIN-V0: just/bench-runtime-report.just is process glue;
# living report mill stays dest markdown + this check. Line cap fails if just mill returns.
# BENCH-RUNTIME-ARMS-THIN-V0: just/bench-runtime.just is process glue;
# arm mill stays dest markdown + this check. Line cap fails if just mill returns.
# SUBSET-EMIT-THIN-V0: just/subset-emit.just is process glue;
# token mill stays dest Lean hostSpecs + dest emit C. Line cap fails if just mill returns.
# BENCH-RUNTIME-TWINS-THIN-V0: just/bench-runtime-twins.just is process glue;
# dest mill stays dest Lean + dest C + dest markdown + this check. Line cap fails if just mill returns.
{ lib, root }:
let
  specs = import ./specs.nix;
  inherit (specs)
    requiredFiles
    hostLeans
    unitSurfaceSpecs
    hostSpecs
    jargonWalkRoot
    jargonWalkSkipDirs
    jargonWalkExtensions
    jargonForbidden
    ;

  exists = rel: builtins.pathExists (root + "/${rel}");
  readRel =
    rel:
    if exists rel then
      builtins.readFile (root + "/${rel}")
    else
      null;

  # Do not use lib.hasInfix (regex match): stack-overflows on large files in CI.
  # See nix/string-contains.nix (NixOS/nix#2147 / libstdc++ long-string RE).
  has = import ../string-contains.nix;

  # Every token in `all` must appear; each list in `anyGroups` needs at least one.
  checkContent =
    rel: content:
    {
      all ? [ ],
      anyGroups ? [ ],
    }:
    (lib.concatMap (
      t: if has t content then [ ] else [ "${rel}: missing token ${t}" ]
    ) all)
    ++ (lib.concatMap (
      group:
      if lib.any (t: has t content) group then
        [ ]
      else
        [ "${rel}: missing any of [${lib.concatStringsSep " | " group}]" ]
    ) anyGroups);

  hostWithoutLakeJustRel = "just/host-without-lake.just";
  benchRuntimeReportJustRel = "just/bench-runtime-report.just";
  benchRuntimeJustRel = "just/bench-runtime.just";
  subsetEmitJustRel = "just/subset-emit.just";
  benchRuntimeTwinsJustRel = "just/bench-runtime-twins.just";
  extraRequiredFiles = [
    hostWithoutLakeJustRel
    benchRuntimeReportJustRel
    benchRuntimeJustRel
    subsetEmitJustRel
    benchRuntimeTwinsJustRel
  ];
  allRequiredFiles = requiredFiles ++ extraRequiredFiles;

  hostWithoutLakeJustSpec = {
    rel = hostWithoutLakeJustRel;
    all = [
      "HOST-WITHOUT-LAKE-THIN-V0"
      "host-graph:"
      "host-graph-without-lake:"
      "host-package-write:"
      "host-package-write-without-lake:"
      "host-package-roots:"
      "host-package-roots-without-lake:"
      "host-import-graph:"
      "host-import-graph-without-lake:"
      "host-module-check:"
      "host-module-check-without-lake:"
      "slake-host-graph"
      "slake-host-package-write"
      "slake-host-package-roots"
      "slake-host-import-graph"
      "slake-host-module-check"
      "checks.systems-host-presence"
      "just systems-host"
      "occupancy 49"
      "mill 69"
      "do not remill"
      "host-foundation-tools-clean-bootstrap"
    ];
  };

  benchRuntimeReportJustSpec = {
    rel = benchRuntimeReportJustRel;
    all = [
      "BENCH-RUNTIME-THIN-V0"
      "bench-runtime:"
      "bench-runtime-snapshot:"
      "How much faster"
      "BENCH-RUNTIME"
      "checks.systems-host-presence"
      "just systems-host"
      "occupancy 49"
      "mill 69"
      "do not remill"
      "doc/BENCH-RUNTIME-latest.md"
      "bench-runtime-freestanding"
      "bench-runtime-gcshape"
      "bench-runtime-stack-twin"
      "bench-runtime-freestanding-compose"
      "bench-runtime-gcshape-compose"
      "bench-runtime-fail-closed-shape"
      "bench-runtime-boehm"
      "bench-runtime-lean"
    ];
  };

  benchRuntimeJustSpec = {
    rel = benchRuntimeJustRel;
    all = [
      "BENCH-RUNTIME-ARMS-THIN-V0"
      "bench-runtime-freestanding:"
      "bench-runtime-gcshape:"
      "bench-runtime-freestanding-compose:"
      "bench-runtime-gcshape-compose:"
      "bench-runtime-boehm:"
      "bench-runtime-lean:"
      "bench-runtime-flag-matrix:"
      "bench-runtime-freestanding-compose-micro:"
      "bench-runtime-regress:"
      "bench-runtime-perf-mint:"
      "bench-runtime-perf-compose:"
      "checks.systems-host-presence"
      "just systems-host"
      "occupancy 49"
      "mill 69"
      "do not remill"
      "-O2 -ffreestanding -nostdlib"
      "BENCH_RUNTIME_CFLAGS"
      "skip_no_cc"
      "skip_no_boehm"
      "skip_no_lake"
    ];
  };

  subsetEmitJustSpec = {
    rel = subsetEmitJustRel;
    all = [
      "SUBSET-EMIT-THIN-V0"
      "first-surface:"
      "mult-subset-emit:"
      "linear-subset-emit:"
      "types-subset-emit:"
      "types-subset-rebuild:"
      "program-subset-emit:"
      "extract-subset-emit:"
      "erasure-subset-emit:"
      "graph-subset-emit:"
      "compose-subset-emit:"
      "compose-subset-rebuild:"
      "slake-first-surface"
      "slake-mult-subset-emit"
      "slake-linear-subset-emit"
      "slake-types-subset-emit"
      "slake-types-subset-rebuild"
      "slake-program-subset-emit"
      "slake-extract-subset-emit"
      "slake-erasure-subset-emit"
      "slake-graph-subset-emit"
      "slake-compose-subset-emit"
      "slake-compose-subset-rebuild"
      "checks.systems-host-presence"
      "just systems-host"
      "occupancy 49"
      "mill 69"
      "do not remill"
      "host-develop-tools-clean-bootstrap"
      "first-surface-without-lake"
    ];
  };

  benchRuntimeTwinsJustSpec = {
    rel = benchRuntimeTwinsJustRel;
    all = [
      "BENCH-RUNTIME-TWINS-THIN-V0"
      "bench-runtime-twin-contract:"
      "bench-runtime-stack-twin:"
      "bench-runtime-stack-twin-generated:"
      "bench-runtime-stack-twin-hand:"
      "bench-runtime-fail-closed-shape:"
      "bench-runtime-fail-closed-shape-generated:"
      "bench-runtime-fail-closed-shape-hand:"
      "bench-runtime-flag-matrix-honesty:"
      "bench-runtime-compose-isolate-contract:"
      "bench-runtime-freestanding-compose-reset:"
      "bench-runtime-compose-isolate:"
      "checks.systems-host-presence"
      "just systems-host"
      "occupancy 49"
      "mill 69"
      "do not remill"
      "-O2 -ffreestanding -nostdlib"
      "BENCH_RUNTIME_CFLAGS"
      "BENCH_RUNTIME_COMPOSE_RESET=1"
      "skip_no_cc"
      "skip_no_lake"
      "not_product_wire"
      "R-stack-twin"
      "fail_closed_shape"
      "isolate_ns_per_op_well_typed"
      "RuntimeBenchStackTwin"
      "RuntimeBenchFailClosedShape"
      "bench-runtime-gcshape-compose"
    ];
  };

  fileViolations = lib.concatMap (
    rel: if exists rel then [ ] else [ "missing file: ${rel}" ]
  ) allRequiredFiles;

  contentViolations = lib.concatMap (
    spec:
    let
      content = readRel spec.rel;
    in
    if content == null then
      [ ]
    else
      checkContent spec.rel content {
        all = spec.all or [ ];
        anyGroups = spec.anyGroups or [ ];
      }
  ) (unitSurfaceSpecs ++ hostSpecs ++ [
    hostWithoutLakeJustSpec
    benchRuntimeReportJustSpec
    benchRuntimeJustSpec
    subsetEmitJustSpec
    benchRuntimeTwinsJustSpec
  ]);

  # Tree-wide banned jargon under src/systems (md/slake/lean/c/h).
  # Case-folded substring, fail-closed (stricter than word-boundary): can
  # false-positive on dipole/polemic/spines -- tighten only if a real hit appears.
  # Covers host Lean (no separate host-only pass). Skip Lake/VCS/cache dirs.
  # Former shell mill in check.sh; residual shell no longer greps jargon.
  hasJargonExt =
    name: lib.any (ext: lib.hasSuffix ext name) jargonWalkExtensions;

  walkJargon =
    rel:
    let
      abs = root + "/${rel}";
    in
    if !(builtins.pathExists abs) then
      [ ]
    else
      let
        entries = builtins.readDir abs;
      in
      lib.concatMap (
        name:
        let
          ty = entries.${name};
          child = "${rel}/${name}";
        in
        if ty == "directory" then
          if lib.elem name jargonWalkSkipDirs then
            [ ]
          else
            walkJargon child
        else if ty == "regular" && hasJargonExt name then
          [ child ]
        else
          [ ]
      ) (builtins.attrNames entries);

  jargonPaths = walkJargon jargonWalkRoot;

  jargonViolations = lib.concatMap (
    rel:
    let
      content = readRel rel;
      lower = if content == null then "" else lib.toLower content;
    in
    if content == null then
      [ "jargon walk: unreadable ${rel}" ]
    else
      lib.concatMap (
        word:
        if has word lower then
          [ "${rel}: forbidden jargon '${word}'" ]
        else
          [ ]
      ) jargonForbidden
  ) jargonPaths;

  hostWithoutLakeJust = readRel hostWithoutLakeJustRel;
  hostWithoutLakeJustLines =
    if hostWithoutLakeJust == null then
      0
    else
      builtins.length (lib.splitString "\n" hostWithoutLakeJust);
  hostWithoutLakeJustMax = 320;
  hostWithoutLakeJustLineViolations =
    if hostWithoutLakeJust == null then
      [ ]
    else if hostWithoutLakeJustLines > hostWithoutLakeJustMax then
      [
        "${hostWithoutLakeJustRel}: ${toString hostWithoutLakeJustLines} lines > ${toString hostWithoutLakeJustMax} (token mill belongs in dest Lean hostSpecs; flake check systems-host-presence)"
      ]
    else
      [ ];

  benchRuntimeReportJust = readRel benchRuntimeReportJustRel;
  benchRuntimeReportJustLines =
    if benchRuntimeReportJust == null then
      0
    else
      builtins.length (lib.splitString "\n" benchRuntimeReportJust);
  benchRuntimeReportJustMax = 320;
  benchRuntimeReportJustLineViolations =
    if benchRuntimeReportJust == null then
      [ ]
    else if benchRuntimeReportJustLines > benchRuntimeReportJustMax then
      [
        "${benchRuntimeReportJustRel}: ${toString benchRuntimeReportJustLines} lines > ${toString benchRuntimeReportJustMax} (living report mill belongs in dest markdown + flake check systems-host-presence)"
      ]
    else
      [ ];

  benchRuntimeJust = readRel benchRuntimeJustRel;
  benchRuntimeJustLines =
    if benchRuntimeJust == null then
      0
    else
      builtins.length (lib.splitString "\n" benchRuntimeJust);
  benchRuntimeJustMax = 320;
  benchRuntimeJustLineViolations =
    if benchRuntimeJust == null then
      [ ]
    else if benchRuntimeJustLines > benchRuntimeJustMax then
      [
        "${benchRuntimeJustRel}: ${toString benchRuntimeJustLines} lines > ${toString benchRuntimeJustMax} (arm mill belongs in dest markdown + flake check systems-host-presence)"
      ]
    else
      [ ];

  subsetEmitJust = readRel subsetEmitJustRel;
  subsetEmitJustLines =
    if subsetEmitJust == null then
      0
    else
      builtins.length (lib.splitString "\n" subsetEmitJust);
  subsetEmitJustMax = 320;
  subsetEmitJustLineViolations =
    if subsetEmitJust == null then
      [ ]
    else if subsetEmitJustLines > subsetEmitJustMax then
      [
        "${subsetEmitJustRel}: ${toString subsetEmitJustLines} lines > ${toString subsetEmitJustMax} (token mill belongs in dest Lean hostSpecs + dest emit C; flake check systems-host-presence)"
      ]
    else
      [ ];

  benchRuntimeTwinsJust = readRel benchRuntimeTwinsJustRel;
  benchRuntimeTwinsJustLines =
    if benchRuntimeTwinsJust == null then
      0
    else
      builtins.length (lib.splitString "\n" benchRuntimeTwinsJust);
  benchRuntimeTwinsJustMax = 320;
  benchRuntimeTwinsJustLineViolations =
    if benchRuntimeTwinsJust == null then
      [ ]
    else if benchRuntimeTwinsJustLines > benchRuntimeTwinsJustMax then
      [
        "${benchRuntimeTwinsJustRel}: ${toString benchRuntimeTwinsJustLines} lines > ${toString benchRuntimeTwinsJustMax} (dest mill belongs in dest Lean + dest C + dest markdown + flake check systems-host-presence)"
      ]
    else
      [ ];

  violations =
    fileViolations
    ++ contentViolations
    ++ jargonViolations
    ++ hostWithoutLakeJustLineViolations
    ++ benchRuntimeReportJustLineViolations
    ++ benchRuntimeJustLineViolations
    ++ subsetEmitJustLineViolations
    ++ benchRuntimeTwinsJustLineViolations;
  ok = violations == [ ];
  maxShow = 40;
  shown = lib.take maxShow violations;
  more =
    let
      n = builtins.length violations;
    in
    if n > maxShow then "\n... and ${toString (n - maxShow)} more" else "";
  summary =
    if ok then
      "systems-host-presence OK (${toString (builtins.length allRequiredFiles)} required paths; unit-surface + SYSTEMS_LEAN_HOST Mult..SelfHostBody tokens; tree-wide jargon ban files=${toString (builtins.length jargonPaths)}; host-without-lake just module thin (HOST-WITHOUT-LAKE-THIN-V0; ${toString hostWithoutLakeJustLines} lines); bench-runtime-report just module thin (BENCH-RUNTIME-THIN-V0; ${toString benchRuntimeReportJustLines} lines); bench-runtime just module thin (BENCH-RUNTIME-ARMS-THIN-V0; ${toString benchRuntimeJustLines} lines); subset-emit just module thin (SUBSET-EMIT-THIN-V0; ${toString subsetEmitJustLines} lines); bench-runtime-twins just module thin (BENCH-RUNTIME-TWINS-THIN-V0; ${toString benchRuntimeTwinsJustLines} lines))"
    else
      "systems-host-presence FAILED:\n" + lib.concatStringsSep "\n" shown + more;
in
{
  inherit
    ok
    violations
    summary
    requiredFiles
    hostLeans
    jargonPaths
    ;
}
