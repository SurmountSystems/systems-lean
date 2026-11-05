# SPDX-License-Identifier: Unlicense
# Kernel source grade. Pure Nix record of one shipped checker and the
# kernel source path that was tested. This file does not run nix eval,
# nix build, lean, lake, or the checker.
#
# The expression below is the validation tool. It throws unless a real
# run has quoted every required field. Empty run fields are a failure.
# They are not a pass.
#
# Held false stays false. This file does not set slakeOwnsPackageTypecheck,
# FullHost, or occupancy. Occupancy stays 49. HostKernel.lean stays closed
# at 779 lines. This file does not read those sources.
#
# Measured on surmount-1 before this file was written:
#   src/lean/kernel exists and ls -A printed no names.
#   None of the four candidate paths was a regular file.
#   The checker was not started. No kernel file sha256, nice command,
#   exit code, verdict line, or live /proc sample was quoted from a run.
let
  checkerPath = "/home/nixbuilder/iso/build/qtt-grade-check-20261105-one6/qtt-grade-check";
  expectedCheckerSha256 = "41cc6c0eef9f02e62784480ff97e3457d8542820c33090a1172b14052bd3c8b0";
  expectedCheckerBytes = "42024";
  kernelSourcePath = "/nix/store/4bfysnfphwfi7yy4rx1plkr51c2q0s92-lean4-4.35.0/src/lean/kernel";
  storePath = "/nix/store/4bfysnfphwfi7yy4rx1plkr51c2q0s92-lean4-4.35.0";
  absentCandidates = [
    "/nix/store/4bfysnfphwfi7yy4rx1plkr51c2q0s92-lean4-4.35.0/src/kernel/kernel.cpp"
    "/nix/store/4bfysnfphwfi7yy4rx1plkr51c2q0s92-lean4-4.35.0/src/kernel/type_checker.cpp"
    "/nix/store/4bfysnfphwfi7yy4rx1plkr51c2q0s92-lean4-4.35.0/src/include/lean/kernel/type_checker.h"
    "/nix/store/4bfysnfphwfi7yy4rx1plkr51c2q0s92-lean4-4.35.0/src/kernel"
  ];

  # Quotes from the real checker run. Empty means that quote was not produced.
  # Do not fill these with a substitute file.
  checkerSha256Line = "41cc6c0eef9f02e62784480ff97e3457d8542820c33090a1172b14052bd3c8b0  /home/nixbuilder/iso/build/qtt-grade-check-20261105-one6/qtt-grade-check";
  kernelFilePath = "";
  kernelFileSha256Line = "";
  niceCommand = "";
  exitCode = "";
  verdictLine = "";
  procSample = "";

  nonEmpty = s: s != "";
  has = needle: hay: needle != "" && builtins.replaceStrings [ needle ] [ "" ] hay != hay;

  quotedSha = expectedCheckerSha256 + "  " + checkerPath;

  violations =
    (if checkerPath == "" then [ "checker path missing" ] else [ ])
    ++ (if expectedCheckerSha256 == "" then [ "expected checker sha256 missing" ] else [ ])
    ++ (if kernelSourcePath == "" then [ "kernel source path missing" ] else [ ])
    ++ (if checkerSha256Line != quotedSha then [ "checker sha256 line is not the expected hash and path" ] else [ ])
    ++ (if !has checkerPath checkerSha256Line then [ "checker sha256 line does not name the checker path" ] else [ ])
    ++ (if !has expectedCheckerSha256 checkerSha256Line then [ "checker sha256 line does not quote the expected sha256" ] else [ ])
    ++ (if !nonEmpty kernelFilePath then [ "kernel file path missing" ] else [ ])
    ++ (if !nonEmpty kernelFileSha256Line then [ "kernel file sha256 line missing" ] else [ ])
    ++ (if nonEmpty kernelFilePath && !has kernelFilePath kernelFileSha256Line then [ "kernel file sha256 line does not name the kernel file" ] else [ ])
    ++ (if !nonEmpty niceCommand then [ "nice -n 19 command missing" ] else [ ])
    ++ (if nonEmpty niceCommand && !has "nice -n 19" niceCommand then [ "command is not nice -n 19" ] else [ ])
    ++ (if nonEmpty niceCommand && !has checkerPath niceCommand then [ "nice command does not name the checker path" ] else [ ])
    ++ (if nonEmpty niceCommand && nonEmpty kernelFilePath && !has kernelFilePath niceCommand then [ "nice command does not name the kernel file" ] else [ ])
    ++ (if !nonEmpty exitCode then [ "exit code missing" ] else [ ])
    ++ (if !nonEmpty verdictLine then [ "verdict line missing" ] else [ ])
    ++ (if !nonEmpty procSample then [ "live /proc sample missing" ] else [ ])
    ++ (if nonEmpty procSample && !has "qtt-grade-check" procSample then [ "proc sample is not the qtt-grade-check pid" ] else [ ])
    ++ (if nonEmpty procSample && !has "WCHAN " procSample then [ "proc sample does not quote wchan" ] else [ ])
    ++ (if nonEmpty procSample && !has "STATE " procSample then [ "proc sample does not quote tid state" ] else [ ]);

  summary = builtins.concatStringsSep "; " violations;
in
if violations != [ ] then
  throw ("kernel-source-grade fail closed: " + summary)
else {
  ok = true;
  inherit
    checkerPath
    expectedCheckerSha256
    expectedCheckerBytes
    storePath
    kernelSourcePath
    absentCandidates
    checkerSha256Line
    kernelFilePath
    kernelFileSha256Line
    niceCommand
    exitCode
    verdictLine
    procSample;
}
