# SPDX-License-Identifier: Unlicense
# Compile one caller-supplied freestanding checker. No Lean dependency.
# srcC is the side-directory emit. srcH is the matching header.
# This derivation does not read the remote tree emit.
{
  stdenv,
  srcC,
  srcH,
}:
stdenv.mkDerivation {
  pname = "qtt-grade-check";
  version = "20261105";
  src = srcC;
  dontUnpack = true;
  dontConfigure = true;
  buildPhase = ''
    runHook preBuild
    cp "$src" slake_freestanding.c
    cp "${srcH}" slake_freestanding.h
    "$CC" -std=c11 -Wall -Wextra -O2 -pthread -o qtt-grade-check slake_freestanding.c
    runHook postBuild
  '';
  installPhase = ''
    runHook preInstall
    mkdir -p "$out/bin"
    cp qtt-grade-check "$out/bin/qtt-grade-check"
    runHook postInstall
  '';
}
