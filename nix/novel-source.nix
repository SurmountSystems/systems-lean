# SPDX-License-Identifier: Unlicense
# Filter flake source to novel work only (no ref/, skills submodules, git, cache, result).
{ lib, src }:
lib.cleanSourceWith {
  name = "systems-lean-novel";
  inherit src;
  filter =
    path: _type:
    let
      rel = lib.removePrefix (toString src + "/") (toString path);
      base = baseNameOf path;
    in
    !(lib.hasPrefix "ref/" rel)
    && !(lib.hasPrefix "skills/" rel)
    && !(lib.hasPrefix ".git/" rel)
    && !(lib.hasInfix "/.git/" rel)
    && !(lib.hasPrefix ".cache/" rel)
    && !(lib.hasInfix "/.cache/" rel)
    && !(lib.hasPrefix ".lake/" rel)
    && !(lib.hasInfix "/.lake/" rel)
    && !(lib.hasPrefix "src/systems/bin/" rel)
    && !(lib.hasInfix "/src/systems/bin/" rel)
    # Host ELF dest; hygiene walks text only (Nix readFile cannot load binaries).
    && !(lib.hasPrefix "out/slake-produced-elf/" rel)
    && !(lib.hasInfix "/out/slake-produced-elf/" rel)
    && !(lib.hasPrefix "out/slake-host-tool-elf/" rel)
    && !(lib.hasInfix "/out/slake-host-tool-elf/" rel)
    # Idris 2 elaborator writes examples/build/*.ttc next to duals (not product).
    && !(lib.hasPrefix "src/idris2/examples/build/" rel)
    && !(lib.hasInfix "/src/idris2/examples/build/" rel)
    # Top-level build/ is compiler output, not a flake input.
    && !(lib.hasPrefix "build/" rel)
    && rel != "build"
    # Bootstrap walk output. Tracked out/freestanding-c and out/llvm-ir stay.
    && !(lib.hasPrefix "out/bootstrap-walk/" rel)
    && !(lib.hasInfix "/out/bootstrap-walk/" rel)
    && rel != "out/bootstrap-walk"
    && !(lib.hasSuffix ".ttc" rel)
    # Lean .olean and .ilean are binary (Nix readFile cannot load them).
    && !(lib.hasSuffix ".olean" rel)
    && !(lib.hasSuffix ".ilean" rel)
    # Agent/builder scratch logs (not product source).
    && !(lib.hasSuffix ".log" rel)
    && !(lib.hasPrefix "result" base)
    && !(lib.hasSuffix ".pyc" rel)
    && !(lib.hasInfix "__pycache__" rel);
}
