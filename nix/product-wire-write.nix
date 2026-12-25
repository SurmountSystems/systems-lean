# Product-wire writer: mill 44 closed import chain compiled with Lean
# 4.37.1. Official run is `nix run .#product-wire-write -- <repo-root>`.
# Does not stamp templates. Does not treat a local .lake/build/bin ELF
# as the product. Flake.nix inlines the same args so git+file sees them.
{
  lib,
  pkgs,
  system,
}:
import ./slake-bootstrap.nix {
  inherit lib pkgs system;
  pname = "product-wire-write";
  wrapBin = true;
  driver = ../src/systems/SystemsLean/ProductWireWriteToolMain.lean;
  compiledMods = [
    "Mult"
    "Types"
    "Erasure"
    "Extract"
    "IrProgram"
    "IrGraph"
    "HostCompose"
    "EmitBannerScaffold"
    "EmitBanner"
    "EmitMultScaffold"
    "EmitMult"
    "EmitLinearScaffold"
    "EmitLinear"
    "EmitErasureScaffold"
    "EmitErasure"
    "EmitExtractScaffold"
    "EmitExtract"
    "EmitTypesScaffold"
    "EmitTypes"
    "EmitProgramScaffold"
    "EmitProgram"
    "EmitGraphScaffold"
    "EmitGraph"
    "EmitComposeScaffold"
    "EmitCompose"
    "EmitPlanScaffold"
    "EmitPlan"
    "EmitApplyScaffold"
    "EmitApply"
    "EmitBodyScaffold"
    "EmitBody"
    "CapableWriteHcLoad"
    "CapableWriteHc"
    "InstallOut"
    "ProductWireWriteTool"
  ];
}
