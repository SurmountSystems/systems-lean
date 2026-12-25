# SPDX-License-Identifier: Unlicense
# Emit vs optional release byte identity for systems-emit-wire.
# Cold eval only; hostPin family scanners stay in default.nix.
# Missing out/ is still OK (optional release).
# WIP emit that still contains forbidden managed tokens (pthread/stdio on the
# 36f5b10 history emit) may differ from residual-free out without a
# SELF-HOST-KERNEL-SELF-APPLY throw. Do not copy that emit onto out.
# When both sides exist and both are residual-free (no forbidden tokens),
# they must still be byte-identical.
# Does not flip freestandingProductSelfHostComplete; not residual free.
# Does not weaken residual-free-measure.nix.
# No bash, no ripgrep, no Python.
{
  readRel,
  emitH,
  emitC,
  releaseH,
  releaseC,
}:
let
  # Do not use lib.hasInfix (regex): stack-overflows on large emit C.
  has = import ../string-contains.nix;
  forbiddenManagedResidual =
    (import ./residual-free-measure.nix).forbiddenManagedResidual;
  hasForbidden =
    content:
    content != null
    && builtins.any (t: has t content) forbiddenManagedResidual;
  pairViolation =
    emitRel: releaseRel: emitWip: releaseWip:
    let
      emitText = readRel emitRel;
      releaseText = readRel releaseRel;
    in
    if emitText != null && releaseText != null
      && emitText != releaseText
      && !emitWip
      && !releaseWip
    then
      [
        "SELF-HOST-KERNEL-SELF-APPLY: emit/out mismatch ${emitRel} != ${releaseRel}"
      ]
    else
      [ ];
  eh = readRel emitH;
  er = readRel releaseH;
  ec = readRel emitC;
  erc = readRel releaseC;
  emitWip = hasForbidden eh || hasForbidden ec;
  releaseWip = hasForbidden er || hasForbidden erc;
in
{
  emitReleaseMatchViolations =
    (pairViolation emitH releaseH emitWip releaseWip)
    ++ (pairViolation emitC releaseC emitWip releaseWip);
}
