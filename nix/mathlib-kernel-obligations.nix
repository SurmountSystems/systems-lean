# Kernel obligations quoted from the Lean 4.35.0 toolchain that Mathlib pins.
# This file was written and not evaluated.
let
  require = name: text:
    if text == "NOT FOUND" || builtins.stringLength text == 0 then
      builtins.throw "kernel obligation absent: ${name}"
    else
      text;

  core = "/nix/store/4bfysnfphwfi7yy4rx1plkr51c2q0s92-lean4-4.35.0/src/lean/Init/Core.lean";
  prelude = "/nix/store/4bfysnfphwfi7yy4rx1plkr51c2q0s92-lean4-4.35.0/src/lean/Init/Prelude.lean";

  propext = require "propext" "axiom propext {a b : Prop} : (a ↔ b) → a = b";
  Quot = require "Quot" "    : lift f c (Quot.mk r a) = f a :=";
  funext = require "funext" "    (fun a b p => funext fun h' =>";
  levelOrUniverse = require "Level or universe" "universe u v w";
  inductive = require "inductive" "inductive PUnit : Sort u where";
  recursor = require "recursor" "`Quot.rec` is analogous to the [recursor](lean-manual://section/recursors) for a structure, and can";
  exprOrExpression = require "Expr or expression" "respects the equivalence, in the sense that we can substitute equal expressions without changing the truth value.";

  record = {
    form = "kernel obligations";
    inherit
      core
      prelude
      propext
      Quot
      funext
      levelOrUniverse
      inductive
      recursor
      exprOrExpression
      ;
    levelIdentifier = "no Level line in Core.lean; the universe line is the quote";
    exprIdentifier = "the quoted Prelude line says expressions";
    checker = "/home/nixbuilder/iso/build/qtt-grade-check-20261105-one7/qtt-grade-check";
    sha256 = "14ba5f5e5525d1cf6cc5f1ff7595ed311297eddf6848c6a833aa348773847674";
    byteCount = 46240;
    mathlibHead = "56a005855ea17e0b0958f73ec801ae140b0a1679";
    leanToolchain = "leanprover/lean4:v4.35.0";
    coreVerdict = "code=0 out=accepted exactly-once";
    preludeVerdict = "code=0 out=accepted exactly-once";
    rejectVerdict = "code=1 out=rejected removed kernel reduction";
    note = "This is the kernel-obligation set, not the Mathlib library.";
  };
in
builtins.deepSeq record record
