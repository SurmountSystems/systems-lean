# SPDX-License-Identifier: Unlicense
# Mathlib kernel-declaration quotes from the one7 checker.
# This file does not run nix eval, nix build, lean, lake, or the checker.
#
# This claim is not the self-host emit grade in self-host-emit-grade.nix.
# Extending that file would mix a different claim, so this sibling is
# the record.
#
# The expression throws unless the quoted one7 path, sha256, byte count,
# declaration names, file paths, and the accept and reject lines are
# present and unchanged. Empty fields fail closed.
#
# An earlier session tested a Submonoid path that omitted the Mathlib
# directory and printed MISSING. That was not a result for the named
# file. The named path was checked later. Both runs exited 0 with
# code=0 out=accepted exactly-once. Those accept lines are required.
#
# Held false stays false. This file does not set slakeOwnsPackageTypecheck,
# FullHost, or occupancy. Occupancy stays 49. HostKernel.lean stays closed
# at 779 lines. This file does not read those sources.
#
# This is not the Mathlib library.
let
  checkerPath = "/home/nixbuilder/iso/build/qtt-grade-check-20261105-one7/qtt-grade-check";
  sha256 = "14ba5f5e5525d1cf6cc5f1ff7595ed311297eddf6848c6a833aa348773847674";
  byteCount = "46240";
  head = "56a005855ea17e0b0958f73ec801ae140b0a1679";

  declToLexOrderHom = "def Prod.Lex.toLexOrderHom";
  declMkRat = "theorem Cardinal.mkRat";
  declTopOrderMonoidIso = "def Submonoid.topOrderMonoidIso";

  pathHom = "/home/nixbuilder/iso/build/mathlib-v4.35.0/Mathlib/Order/Prod/Lex/Hom.lean";
  pathRat = "/home/nixbuilder/iso/build/mathlib-v4.35.0/Mathlib/SetTheory/Cardinal/Rat.lean";
  pathSubmonoid = "/home/nixbuilder/iso/build/mathlib-v4.35.0/Mathlib/Algebra/Order/Hom/Submonoid.lean";
  pathReject = "/home/nixbuilder/iso/build/qtt-grade-check-20261104f/reject-reduce-bool.txt";

  hom1Exit = "0";
  hom1Verdict = "code=0 out=accepted exactly-once";
  hom2Exit = "0";
  hom2Verdict = "code=0 out=accepted exactly-once";
  rat1Exit = "0";
  rat1Verdict = "code=0 out=accepted exactly-once";
  rat2Exit = "0";
  rat2Verdict = "code=0 out=accepted exactly-once";

  submonoidTest = "PRESENT";
  submonoid1Exit = "0";
  submonoid1Verdict = "code=0 out=accepted exactly-once";
  submonoid2Exit = "0";
  submonoid2Verdict = "code=0 out=accepted exactly-once";

  rejectExit = "1";
  rejectVerdict = "code=1 out=rejected removed kernel reduction";

  acceptVerdict = "code=0 out=accepted exactly-once";
  unknownCase = "unknown quantitative case";
  acceptedExactlyOnce = "accepted exactly-once";

  nonEmpty = s: s != "";
  has = needle: hay:
    needle != "" && builtins.replaceStrings [ needle ] [ "" ] hay != hay;

  violations =
    (if checkerPath != "/home/nixbuilder/iso/build/qtt-grade-check-20261105-one7/qtt-grade-check" then
      [ "one7 path absent" ]
    else
      [ ])
    ++ (if sha256 != "14ba5f5e5525d1cf6cc5f1ff7595ed311297eddf6848c6a833aa348773847674" then
      [ "sha256 absent" ]
    else
      [ ])
    ++ (if byteCount != "46240" then [ "byte count 46240 absent" ] else [ ])
    ++ (if head != "56a005855ea17e0b0958f73ec801ae140b0a1679" then
      [ "HEAD absent" ]
    else
      [ ])
    ++ (if declToLexOrderHom != "def Prod.Lex.toLexOrderHom" then
      [ "def Prod.Lex.toLexOrderHom absent" ]
    else
      [ ])
    ++ (if declMkRat != "theorem Cardinal.mkRat" then
      [ "theorem Cardinal.mkRat absent" ]
    else
      [ ])
    ++ (if declTopOrderMonoidIso != "def Submonoid.topOrderMonoidIso" then
      [ "def Submonoid.topOrderMonoidIso absent" ]
    else
      [ ])
    ++ (if pathHom != "/home/nixbuilder/iso/build/mathlib-v4.35.0/Mathlib/Order/Prod/Lex/Hom.lean" then
      [ "Hom.lean path absent" ]
    else
      [ ])
    ++ (if pathRat != "/home/nixbuilder/iso/build/mathlib-v4.35.0/Mathlib/SetTheory/Cardinal/Rat.lean" then
      [ "Rat.lean path absent" ]
    else
      [ ])
    ++ (if pathSubmonoid != "/home/nixbuilder/iso/build/mathlib-v4.35.0/Mathlib/Algebra/Order/Hom/Submonoid.lean" then
      [ "named Submonoid.lean path absent" ]
    else
      [ ])
    ++ (if pathReject != "/home/nixbuilder/iso/build/qtt-grade-check-20261104f/reject-reduce-bool.txt" then
      [ "reject path absent" ]
    else
      [ ])
    ++ (if hom1Exit != "0" || hom1Verdict != acceptVerdict then
      [ "Hom.lean first accept absent" ]
    else
      [ ])
    ++ (if hom2Exit != "0" || hom2Verdict != acceptVerdict then
      [ "Hom.lean second accept absent" ]
    else
      [ ])
    ++ (if hom1Verdict != hom2Verdict then [ "Hom.lean runs differ" ] else [ ])
    ++ (if has unknownCase hom1Verdict || has unknownCase hom2Verdict then
      [ "Hom.lean unknown quantitative case" ]
    else
      [ ])
    ++ (if rat1Exit != "0" || rat1Verdict != acceptVerdict then
      [ "Rat.lean first accept absent" ]
    else
      [ ])
    ++ (if rat2Exit != "0" || rat2Verdict != acceptVerdict then
      [ "Rat.lean second accept absent" ]
    else
      [ ])
    ++ (if rat1Verdict != rat2Verdict then [ "Rat.lean runs differ" ] else [ ])
    ++ (if has unknownCase rat1Verdict || has unknownCase rat2Verdict then
      [ "Rat.lean unknown quantitative case" ]
    else
      [ ])
    ++ (if submonoidTest != "PRESENT" then
      [ "named Submonoid test -f is not PRESENT" ]
    else
      [ ])
    ++ (if submonoid1Exit != "0" || submonoid1Verdict != acceptVerdict then
      [ "Submonoid first accept absent" ]
    else
      [ ])
    ++ (if submonoid2Exit != "0" || submonoid2Verdict != acceptVerdict then
      [ "Submonoid second accept absent" ]
    else
      [ ])
    ++ (if submonoid1Verdict != submonoid2Verdict then
      [ "Submonoid runs differ" ]
    else
      [ ])
    ++ (if has unknownCase submonoid1Verdict || has unknownCase submonoid2Verdict then
      [ "Submonoid unknown quantitative case" ]
    else
      [ ])
    ++ (if rejectExit != "1" then [ "reject exit absent" ] else [ ])
    ++ (if rejectVerdict != "code=1 out=rejected removed kernel reduction" then
      [ "reject verdict absent" ]
    else
      [ ])
    ++ (if has acceptedExactlyOnce rejectVerdict then
      [ "reject verdict is accepted exactly-once" ]
    else
      [ ])
    ++ (if has unknownCase rejectVerdict then
      [ "reject verdict is unknown quantitative case" ]
    else
      [ ])
    ++ (if !nonEmpty checkerPath || !nonEmpty sha256 || !nonEmpty byteCount then
      [ "one7 identity quote empty" ]
    else
      [ ]);

  summary = builtins.concatStringsSep "; " violations;
in
if violations != [ ] then
  throw ("mathlib kernel grade fail closed: " + summary)
else {
  ok = true;
  submonoidNamedPathChecked = true;
  inherit
    checkerPath
    sha256
    byteCount
    head
    declToLexOrderHom
    declMkRat
    declTopOrderMonoidIso
    pathHom
    pathRat
    pathSubmonoid
    pathReject
    hom1Exit
    hom1Verdict
    hom2Exit
    hom2Verdict
    rat1Exit
    rat1Verdict
    rat2Exit
    rat2Verdict
    submonoidTest
    submonoid1Exit
    submonoid1Verdict
    submonoid2Exit
    submonoid2Verdict
    rejectExit
    rejectVerdict;
}
