# SPDX-License-Identifier: Unlicense
# Self-host emit grade. Pure Nix record of one freestanding checker run
# on the named compiler emit file. This file does not run nix eval,
# nix build, lean, lake, or the checker.
#
# This claim is not the kernel-source grade in kernel-source-grade.nix.
# Extending that file would mix a different claim, so this sibling is
# the record.
#
# The expression throws unless every required quote is non-empty and the
# second run prints the same verdict as the first. Empty fields fail closed.
#
# Held false stays false. This file does not set slakeOwnsPackageTypecheck,
# FullHost, or occupancy. Occupancy stays 49. HostKernel.lean stays closed
# at 779 lines. This file does not read those sources.
let
  checkerPath = "/home/nixbuilder/iso/build/qtt-grade-check-20261105-one7/qtt-grade-check";
  sha256Line = "14ba5f5e5525d1cf6cc5f1ff7595ed311297eddf6848c6a833aa348773847674  /home/nixbuilder/iso/build/qtt-grade-check-20261105-one7/qtt-grade-check";
  byteCount = "46240";
  niceCommand = "nice -n 19 /home/nixbuilder/iso/build/qtt-grade-check-20261105-one7/qtt-grade-check /home/nixbuilder/iso/src/systems/emit/slake_freestanding.c";
  exitCode = "0";
  verdictLine = "code=0 out=accepted exactly-once";
  secondExitCode = "0";
  secondVerdictLine = "code=0 out=accepted exactly-once";

  # 2026-11-05 Systems Lean pair. Throws when any quoted string from that
  # run is absent. Not evaluated here.
  storePath = "/nix/store/4bfysnfphwfi7yy4rx1plkr51c2q0s92-lean4-4.35.0";
  quoteSha256 = "14ba5f5e5525d1cf6cc5f1ff7595ed311297eddf6848c6a833aa348773847674";
  quoteBytes = "46240";
  moduleSimdTargetFeatures = "SimdTargetFeatures";
  moduleSlakeCheckLogCompare = "SlakeCheckLogCompare";
  systemsAcceptVerdict = "code=0 out=accepted exactly-once";
  simdVerdict = "code=0 out=accepted exactly-once";
  simdVerdictSecond = "code=0 out=accepted exactly-once";
  logCompareVerdict = "code=0 out=accepted exactly-once";
  logCompareVerdictSecond = "code=0 out=accepted exactly-once";
  schedulerCommand = "cd /home/nixbuilder/iso && LEAN_NUM_THREADS=32 /run/current-system/sw/bin/nice -n 19 /nix/store/4bfysnfphwfi7yy4rx1plkr51c2q0s92-lean4-4.35.0/bin/lake --dir /home/nixbuilder/iso/src/systems exe slake-check-pool -- --module SimdTargetFeatures --module SlakeCheckLogCompare";

  nonEmpty = s: s != "";
  has = needle: hay:
    needle != "" && builtins.replaceStrings [ needle ] [ "" ] hay != hay;

  violations =
    (if !nonEmpty checkerPath then [ "checker path missing" ] else [ ])
    ++ (if !nonEmpty sha256Line then [ "sha256 line missing" ] else [ ])
    ++ (if nonEmpty checkerPath && nonEmpty sha256Line && !has checkerPath sha256Line then
      [ "sha256 line does not name the checker path" ]
    else
      [ ])
    ++ (if !nonEmpty byteCount then [ "byte count missing" ] else [ ])
    ++ (if !nonEmpty niceCommand then [ "nice -n 19 command missing" ] else [ ])
    ++ (if nonEmpty niceCommand && !has "nice -n 19" niceCommand then
      [ "command is not nice -n 19" ]
    else
      [ ])
    ++ (if nonEmpty niceCommand && nonEmpty checkerPath && !has checkerPath niceCommand then
      [ "nice command does not name the checker path" ]
    else
      [ ])
    ++ (if !nonEmpty exitCode then [ "exit code missing" ] else [ ])
    ++ (if !nonEmpty verdictLine then [ "verdict line missing" ] else [ ])
    ++ (if !nonEmpty secondExitCode then [ "second run exit code missing" ] else [ ])
    ++ (if !nonEmpty secondVerdictLine then [ "second run verdict missing" ] else [ ])
    ++ (if nonEmpty verdictLine && nonEmpty secondVerdictLine && verdictLine != secondVerdictLine then
      [ "second run verdict differs" ]
    else
      [ ])
    ++ (if !nonEmpty storePath then [ "store path missing" ] else [ ])
    ++ (if !nonEmpty quoteSha256 then [ "sha256 quote missing" ] else [ ])
    ++ (if !nonEmpty quoteBytes then [ "byte count quote missing" ] else [ ])
    ++ (if !nonEmpty moduleSimdTargetFeatures then [ "SimdTargetFeatures missing" ] else [ ])
    ++ (if !nonEmpty moduleSlakeCheckLogCompare then [ "SlakeCheckLogCompare missing" ] else [ ])
    ++ (if !nonEmpty systemsAcceptVerdict then [ "accept verdict missing" ] else [ ])
    ++ (if !nonEmpty schedulerCommand then [ "scheduler command missing" ] else [ ])
    ++ (if nonEmpty quoteSha256 && nonEmpty sha256Line && !has quoteSha256 sha256Line then
      [ "sha256 quote absent from sha256 line" ]
    else
      [ ])
    ++ (if nonEmpty quoteBytes && quoteBytes != byteCount then
      [ "byte count quote absent" ]
    else
      [ ])
    ++ (if checkerPath != "/home/nixbuilder/iso/build/qtt-grade-check-20261105-one7/qtt-grade-check" then
      [ "one7 path absent" ]
    else
      [ ])
    ++ (if nonEmpty storePath && nonEmpty schedulerCommand && !has storePath schedulerCommand then
      [ "store path absent from scheduler command" ]
    else
      [ ])
    ++ (if nonEmpty moduleSimdTargetFeatures && nonEmpty schedulerCommand && !has moduleSimdTargetFeatures schedulerCommand then
      [ "SimdTargetFeatures absent from scheduler command" ]
    else
      [ ])
    ++ (if nonEmpty moduleSlakeCheckLogCompare && nonEmpty schedulerCommand && !has moduleSlakeCheckLogCompare schedulerCommand then
      [ "SlakeCheckLogCompare absent from scheduler command" ]
    else
      [ ])
    ++ (if nonEmpty systemsAcceptVerdict && systemsAcceptVerdict != simdVerdict then
      [ "SimdTargetFeatures accept verdict absent" ]
    else
      [ ])
    ++ (if nonEmpty systemsAcceptVerdict && systemsAcceptVerdict != simdVerdictSecond then
      [ "SimdTargetFeatures second accept verdict absent" ]
    else
      [ ])
    ++ (if nonEmpty systemsAcceptVerdict && systemsAcceptVerdict != logCompareVerdict then
      [ "SlakeCheckLogCompare accept verdict absent" ]
    else
      [ ])
    ++ (if nonEmpty systemsAcceptVerdict && systemsAcceptVerdict != logCompareVerdictSecond then
      [ "SlakeCheckLogCompare second accept verdict absent" ]
    else
      [ ])
    ++ (if nonEmpty simdVerdict && simdVerdict != simdVerdictSecond then
      [ "SimdTargetFeatures runs differ" ]
    else
      [ ])
    ++ (if nonEmpty logCompareVerdict && logCompareVerdict != logCompareVerdictSecond then
      [ "SlakeCheckLogCompare runs differ" ]
    else
      [ ]);

  summary = builtins.concatStringsSep "; " violations;
in
if violations != [ ] then
  throw ("self-host emit grade fail closed: " + summary)
else {
  ok = true;
  inherit
    checkerPath
    sha256Line
    byteCount
    niceCommand
    exitCode
    verdictLine
    secondExitCode
    secondVerdictLine
    storePath
    quoteSha256
    quoteBytes
    moduleSimdTargetFeatures
    moduleSlakeCheckLogCompare
    systemsAcceptVerdict
    simdVerdict
    simdVerdictSecond
    logCompareVerdict
    logCompareVerdictSecond
    schedulerCommand;
}
