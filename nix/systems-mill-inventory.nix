# SPDX-License-Identifier: Unlicense
# Pure Nix mill inventory fence: lakefile lean_exe count plus dest Lean mill
# modules. Mill 69 bodies live as flake packages (inventory names). Presence
# only. Does not mill. Does not grep just recipe comments. Living fence is
# 69 of 69. Occupancy stays 49. FullHost stays false. Does not claim
# Lake-gone. Does not fold into systems-host-presence.
#
#   import ./systems-mill-inventory.nix { inherit lib; root = novelSourceOrRepo; }
#   -> { ok, violations, summary, expectedLeanExe, leanExeCount, millSlots }
{ lib, root }:
let
  lakeRel = "src/systems/lakefile.lean";
  inventoryRel = "src/systems/host-tools-inventory.md";
  extras67Rel = "src/systems/mill-extras-host-module-check.txt";
  expectedLeanExe = 69;
  leanExeMarker = "lean_exe \"";
  typecheckDriverMarker = "lean_exe \"slake-package-typecheck\"";

  exists = rel: builtins.pathExists (root + "/${rel}");
  readRel =
    rel:
    if exists rel then
      builtins.readFile (root + "/${rel}")
    else
      null;
  has = import ./string-contains.nix;

  missingFile = rel: if exists rel then [ ] else [ "missing file: ${rel}" ];

  tokenMiss =
    rel: content: tokens:
    if content == null then
      [ ]
    else
      lib.concatMap (
        t: if has t content then [ ] else [ "${rel}: missing token ${t}" ]
      ) tokens;

  lakeContent = readRel lakeRel;
  inventoryContent = readRel inventoryRel;
  extras67Content = readRel extras67Rel;

  extras67Names =
    if extras67Content == null then
      [ ]
    else
      lib.filter (line: line != "" && !(lib.hasPrefix "#" line)) (
        lib.splitString "\n" extras67Content
      );

  mk =
    {
      name,
      body,
      extras ? [ ],
      extrasFile ? null,
    }:
    {
      inherit
        name
        body
        extras
        extrasFile
        ;
      mainRel = "src/systems/SystemsLean/${body}Main.lean";
      bodyRel = "src/systems/SystemsLean/${body}.lean";
      compiledMods = extras ++ [ body ];
    };

  unitChain = [
    "Mult"
    "Types"
    "Erasure"
    "Extract"
    "IrProgram"
    "IrGraph"
    "HostCompose"
  ];
  emitBannerChain = unitChain ++ [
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
  ];
  llvmHoldChain = [
    "Mult"
    "Types"
    "Erasure"
    "Extract"
    "IrProgram"
    "IrGraph"
    "HostCompose"
    "CompilePath"
    "EmitMultScaffold"
    "EmitMult"
    "KernelMult"
    "ParityMult"
    "KernelLinear"
    "KernelTypes"
    "KernelProgram"
    "EmitPlanScaffold"
    "EmitPlan"
    "EmitApplyScaffold"
    "EmitApply"
    "EmitBodyScaffold"
    "EmitBody"
    "KernelEmit"
    "SelfApply"
    "LlvmHold"
    "LlvmEmitPath"
  ];
  mill66Extras = emitBannerChain ++ [
    "FreestandingEmitLoad"
    "FreestandingEmitLoadScaffold"
    "FreestandingEmit"
  ];
  mill68Extras = [
    "Mult"
    "Types"
    "Erasure"
    "Extract"
    "IrProgram"
    "IrGraph"
    "HostCompose"
    "EmitMultScaffold"
    "EmitMult"
    "CompilePath"
    "CompilePathMult"
    "FirstSurface"
    "MultSubsetEmit"
    "MultSubsetRebuild"
    "MultFsWriteTool"
    "MultFsDeepen"
  ];

  millSlots = [
    (mk {
      name = "slake-runtime-bench-fail-closed-shape";
      body = "RuntimeBenchFailClosedShape";
    })
    (mk {
      name = "slake-runtime-bench-stack-twin";
      body = "RuntimeBenchStackTwin";
    })
    (mk {
      name = "slake-read-product-ssot";
      body = "ProductPathReadSsot";
    })
    (mk {
      name = "slake-freestanding-capable-full-bar";
      body = "CapableFullBar";
    })
    (mk {
      name = "slake-freestanding-capable-gap";
      body = "Capable";
    })
    (mk {
      name = "slake-freestanding-capable-step-contract";
      body = "CapableStepContract";
    })
    (mk {
      name = "slake-freestanding-capable-read";
      body = "CapableRead";
    })
    (mk {
      name = "slake-freestanding-capable-compose";
      body = "CapableCompose";
    })
    (mk {
      name = "slake-freestanding-capable-install-out";
      body = "InstallOut";
    })
    (mk {
      name = "slake-ownership-regenerate";
      body = "ProductPathOwnershipRegenerate";
    })
    (mk {
      name = "slake-freestanding-perform-evidence";
      body = "PerformEvidence";
    })
    (mk {
      name = "slake-freestanding-perform-official-path";
      body = "OfficialPath";
    })
    (mk {
      name = "slake-freestanding-perform-official-path-alternate";
      body = "OfficialPathAlternate";
    })
    (mk {
      name = "slake-freestanding-perform-dual-equality-write-parity";
      body = "DualEqWriteParity";
    })
    (mk {
      name = "slake-freestanding-perform-dual-equality-write-close-path";
      body = "DualEqWriteClosePath";
    })
    (mk {
      name = "slake-freestanding-perform-dual-equality-write-capable-gap";
      body = "DualEqWriteCapableGap";
    })
    (mk {
      name = "slake-freestanding-retire-official";
      body = "OfficialRetire";
    })
    (mk {
      name = "slake-freestanding-perform-claimed";
      body = "PerformClaimed";
    })
    (mk {
      name = "slake-freestanding-ownership-claimed";
      body = "OwnershipClaimed";
    })
    (mk {
      name = "slake-freestanding-step-contract-full";
      body = "StepContractFull";
    })
    (mk {
      name = "slake-compose-product-plan";
      body = "ProductPathComposePlan";
    })
    (mk {
      name = "slake-host-package-roots";
      body = "HostPackageRoots";
    })
    (mk {
      name = "slake-mult-fs-write-tool";
      body = "MultFsWriteTool";
      extras = [
        "Mult"
        "Types"
        "Erasure"
        "Extract"
        "IrProgram"
        "IrGraph"
        "HostCompose"
        "EmitMultScaffold"
        "EmitMult"
        "CompilePath"
        "CompilePathMult"
        "FirstSurface"
        "MultSubsetEmit"
      ];
    })
    (mk {
      name = "slake-first-surface";
      body = "FirstSurface";
      extras = [
        "Mult"
        "Types"
        "Erasure"
        "Extract"
        "IrProgram"
        "IrGraph"
        "HostCompose"
        "EmitMultScaffold"
        "EmitMult"
        "CompilePath"
        "CompilePathMult"
      ];
    })
    (mk {
      name = "slake-program-subset-rebuild";
      body = "ProgramSubsetRebuild";
      extras = [
        "Mult"
        "Types"
        "Erasure"
        "Extract"
        "IrProgram"
        "IrGraph"
        "HostCompose"
        "CompilePath"
        "EmitProgramScaffold"
        "EmitProgram"
        "CompilePathProgram"
        "ProgramSubsetEmit"
      ];
    })
    (mk {
      name = "slake-extract-subset-rebuild";
      body = "ExtractSubsetRebuild";
      extras = [
        "Mult"
        "Types"
        "Erasure"
        "Extract"
        "IrProgram"
        "IrGraph"
        "HostCompose"
        "CompilePath"
        "EmitMultScaffold"
        "EmitMult"
        "CompilePathMult"
        "EmitProgramScaffold"
        "EmitProgram"
        "CompilePathProgram"
        "EmitExtractScaffold"
        "EmitExtract"
        "CompilePathExtract"
        "ExtractSubsetEmit"
      ];
    })
    (mk {
      name = "slake-erasure-subset-rebuild";
      body = "ErasureSubsetRebuild";
      extras = [
        "Mult"
        "Types"
        "Erasure"
        "Extract"
        "IrProgram"
        "IrGraph"
        "HostCompose"
        "CompilePath"
        "EmitErasureScaffold"
        "EmitErasure"
        "CompilePathErasure"
        "ErasureSubsetEmit"
      ];
    })
    (mk {
      name = "slake-graph-subset-rebuild";
      body = "GraphSubsetRebuild";
      extras = [
        "Mult"
        "Types"
        "Erasure"
        "Extract"
        "IrProgram"
        "IrGraph"
        "HostCompose"
        "CompilePath"
        "EmitGraphScaffold"
        "EmitGraph"
        "CompilePathGraph"
        "GraphSubsetEmit"
      ];
    })
    (mk {
      name = "slake-compose-subset-rebuild";
      body = "ComposeSubsetRebuild";
      extras = [
        "Mult"
        "Types"
        "Erasure"
        "Extract"
        "IrProgram"
        "IrGraph"
        "HostCompose"
        "CompilePath"
        "EmitComposeScaffold"
        "EmitCompose"
        "CompilePathCompose"
        "ComposeSubsetEmit"
      ];
    })
    (mk {
      name = "slake-linear-subset-rebuild";
      body = "LinearSubsetRebuild";
      extras = [
        "Mult"
        "Types"
        "Erasure"
        "Extract"
        "IrProgram"
        "IrGraph"
        "HostCompose"
        "CompilePath"
        "EmitLinearScaffold"
        "EmitLinear"
        "CompilePathLinear"
        "LinearSubsetEmit"
      ];
    })
    (mk {
      name = "slake-types-subset-rebuild";
      body = "TypesSubsetRebuild";
      extras = [
        "Mult"
        "Types"
        "Erasure"
        "Extract"
        "IrProgram"
        "IrGraph"
        "HostCompose"
        "CompilePath"
        "EmitTypesScaffold"
        "EmitTypes"
        "CompilePathTypes"
        "TypesSubsetEmit"
      ];
    })
    (mk {
      name = "slake-mult-subset-rebuild";
      body = "MultSubsetRebuild";
      extras = [
        "Mult"
        "Types"
        "Erasure"
        "Extract"
        "IrProgram"
        "IrGraph"
        "HostCompose"
        "EmitMultScaffold"
        "EmitMult"
        "CompilePath"
        "CompilePathMult"
        "FirstSurface"
        "MultSubsetEmit"
      ];
    })
    (mk {
      name = "slake-host-fragment-check";
      body = "HostCheck";
      extras = [
        "Mult"
        "HostTerm"
        "HostFrontGoldens"
        "HostFront"
      ];
    })
    (mk {
      name = "slake-host-graph";
      body = "HostGraph";
      extras = [
        "Mult"
        "HostTerm"
        "HostFrontGoldens"
        "HostFront"
      ];
    })
    (mk {
      name = "slake-host-front";
      body = "HostFront";
      extras = [
        "Mult"
        "HostTerm"
        "HostFrontGoldens"
      ];
    })
    (mk {
      name = "slake-compose-subset-emit";
      body = "ComposeSubsetEmit";
      extras = [
        "Mult"
        "Types"
        "Erasure"
        "Extract"
        "IrProgram"
        "IrGraph"
        "HostCompose"
        "CompilePath"
        "EmitComposeScaffold"
        "EmitCompose"
        "CompilePathCompose"
      ];
    })
    (mk {
      name = "slake-graph-subset-emit";
      body = "GraphSubsetEmit";
      extras = [
        "Mult"
        "Types"
        "Erasure"
        "Extract"
        "IrProgram"
        "IrGraph"
        "HostCompose"
        "CompilePath"
        "EmitGraphScaffold"
        "EmitGraph"
        "CompilePathGraph"
      ];
    })
    (mk {
      name = "slake-mult-subset-emit";
      body = "MultSubsetEmit";
      extras = [
        "Mult"
        "Types"
        "Erasure"
        "Extract"
        "IrProgram"
        "IrGraph"
        "HostCompose"
        "EmitMultScaffold"
        "EmitMult"
        "CompilePath"
        "CompilePathMult"
        "FirstSurface"
      ];
    })
    (mk {
      name = "slake-erasure-subset-emit";
      body = "ErasureSubsetEmit";
      extras = [
        "Mult"
        "Types"
        "Erasure"
        "Extract"
        "IrProgram"
        "IrGraph"
        "HostCompose"
        "CompilePath"
        "EmitErasureScaffold"
        "EmitErasure"
        "CompilePathErasure"
      ];
    })
    (mk {
      name = "slake-extract-subset-emit";
      body = "ExtractSubsetEmit";
      extras = [
        "Mult"
        "Types"
        "Erasure"
        "Extract"
        "IrProgram"
        "IrGraph"
        "HostCompose"
        "CompilePath"
        "EmitMultScaffold"
        "EmitMult"
        "CompilePathMult"
        "EmitProgramScaffold"
        "EmitProgram"
        "CompilePathProgram"
        "EmitExtractScaffold"
        "EmitExtract"
        "CompilePathExtract"
      ];
    })
    (mk {
      name = "slake-types-subset-emit";
      body = "TypesSubsetEmit";
      extras = [
        "Mult"
        "Types"
        "Erasure"
        "Extract"
        "IrProgram"
        "IrGraph"
        "HostCompose"
        "CompilePath"
        "EmitTypesScaffold"
        "EmitTypes"
        "CompilePathTypes"
      ];
    })
    (mk {
      name = "slake-program-subset-emit";
      body = "ProgramSubsetEmit";
      extras = [
        "Mult"
        "Types"
        "Erasure"
        "Extract"
        "IrProgram"
        "IrGraph"
        "HostCompose"
        "CompilePath"
        "EmitProgramScaffold"
        "EmitProgram"
        "CompilePathProgram"
      ];
    })
    (mk {
      name = "slake-linear-subset-emit";
      body = "LinearSubsetEmit";
      extras = [
        "Mult"
        "Types"
        "Erasure"
        "Extract"
        "IrProgram"
        "IrGraph"
        "HostCompose"
        "CompilePath"
        "EmitLinearScaffold"
        "EmitLinear"
        "CompilePathLinear"
      ];
    })
    (mk {
      name = "slake-product-wire-fs-write-tool";
      body = "ProductWireWriteTool";
      extras = emitBannerChain ++ [
        "CapableWriteHcLoad"
        "CapableWriteHc"
        "InstallOut"
      ];
    })
    (mk {
      name = "slake-runtime-bench-lean";
      body = "RuntimeBenchLean";
      extras = unitChain ++ [
        "ErasureTheorems"
        "ExtractTheorems"
        "IrGraphTheorems"
        "HostComposeTheorems"
        "Linear"
        "LinearTheorems"
        "HostCost"
        "HostCostTheorems"
      ];
    })
    (mk {
      name = "slake-front-mult-package";
      body = "FrontMultPackage";
      extras = [
        "Mult"
        "Types"
        "Erasure"
        "Extract"
        "IrProgram"
        "IrGraph"
        "HostCompose"
        "CompilePath"
        "EmitMultScaffold"
        "EmitMult"
        "CompilePathMult"
        "FirstSurface"
        "SubsetFront"
        "MultSubsetEmit"
        "MultSubsetRebuild"
      ];
    })
    (mk {
      name = "slake-llvm-mult-text";
      body = "LlvmMultText";
      extras = llvmHoldChain;
    })
    (mk {
      name = "slake-freestanding-capable-regenerate";
      body = "CapableRegenerate";
      extras = emitBannerChain ++ [
        "CapableWriteHcLoad"
        "CapableWriteHc"
        "CapableRead"
        "CapableCompose"
        "InstallOut"
      ];
    })
    (mk {
      name = "slake-llvm-linear-text";
      body = "LlvmLinearText";
      extras = llvmHoldChain ++ [
        "Linear"
        "LlvmMultText"
      ];
    })
    (mk {
      name = "slake-subset-front";
      body = "SubsetFront";
      extras = unitChain ++ [ "CompilePath" ];
    })
    (mk {
      name = "slake-llvm-mult-ssa";
      body = "LlvmMultSsa";
      extras = llvmHoldChain ++ [ "LlvmMultText" ];
    })
    (mk {
      name = "slake-llvm-types-text";
      body = "LlvmTypesText";
      extras = llvmHoldChain ++ [
        "Linear"
        "LlvmMultText"
        "LlvmLinearText"
      ];
    })
    (mk {
      name = "slake-llvm-program-text";
      body = "LlvmProgramText";
      extras = llvmHoldChain ++ [
        "Linear"
        "LlvmMultText"
        "LlvmLinearText"
        "LlvmTypesText"
      ];
    })
    (mk {
      name = "slake-llvm-graph-text";
      body = "LlvmGraphText";
      extras = llvmHoldChain ++ [
        "Linear"
        "LlvmMultText"
        "LlvmLinearText"
        "LlvmTypesText"
        "LlvmProgramText"
      ];
    })
    (mk {
      name = "slake-llvm-linear-ssa";
      body = "LlvmLinearSsa";
      extras = llvmHoldChain ++ [
        "Linear"
        "LlvmMultText"
        "LlvmLinearText"
        "LlvmMultSsa"
      ];
    })
    (mk {
      name = "slake-llvm-compose-ssa";
      body = "LlvmComposeSsa";
      extras = llvmHoldChain ++ [
        "Linear"
        "LlvmMultText"
        "LlvmLinearText"
        "LlvmTypesText"
        "LlvmProgramText"
        "LlvmGraphText"
        "LlvmMultSsa"
        "LlvmLinearSsa"
        "LlvmTypesSsa"
        "LlvmProgramSsa"
        "LlvmGraphSsa"
        "LlvmComposeText"
      ];
    })
    (mk {
      name = "slake-host-package-write";
      body = "HostPackageWrite";
      extras = [
        "Mult"
        "Types"
        "Erasure"
        "Extract"
        "IrProgram"
        "IrGraph"
        "HostCompose"
        "CompilePath"
        "HostTerm"
        "HostFrontGoldens"
        "HostFront"
        "HostGraph"
        "EmitMultScaffold"
        "EmitMult"
        "CompilePathMult"
        "FirstSurface"
        "MultSubsetEmit"
        "EmitLinearScaffold"
        "EmitLinear"
        "CompilePathLinear"
        "LinearSubsetEmit"
        "EmitTypesScaffold"
        "EmitTypes"
        "CompilePathTypes"
        "TypesSubsetEmit"
        "EmitProgramScaffold"
        "EmitProgram"
        "CompilePathProgram"
        "ProgramSubsetEmit"
        "EmitGraphScaffold"
        "EmitGraph"
        "CompilePathGraph"
        "GraphSubsetEmit"
        "EmitComposeScaffold"
        "EmitCompose"
        "CompilePathCompose"
        "ComposeSubsetEmit"
      ];
    })
    (mk {
      name = "slake-llvm-types-ssa";
      body = "LlvmTypesSsa";
      extras = llvmHoldChain ++ [
        "Linear"
        "LlvmMultText"
        "LlvmLinearText"
        "LlvmTypesText"
        "LlvmMultSsa"
        "LlvmLinearSsa"
      ];
    })
    (mk {
      name = "slake-host-import-graph";
      body = "HostImportGraph";
      extras = [
        "HostImportGraphSeeds"
        "HostImportGraphModel"
        "HostImportGraphMods"
        "HostImportGraphModsLater"
        "HostImportGraphLoadOkLater"
        "HostImportGraphLoadOk"
        "HostImportGraphTheorems"
        "HostImportGraphWalkLater"
        "HostImportGraphWalk"
        "HostImportGraphDriver"
      ];
    })
    (mk {
      name = "slake-llvm-compose-text";
      body = "LlvmComposeText";
      extras = llvmHoldChain ++ [
        "Linear"
        "LlvmMultText"
        "LlvmLinearText"
        "LlvmTypesText"
        "LlvmProgramText"
        "LlvmGraphText"
      ];
    })
    (mk {
      name = "slake-llvm-program-ssa";
      body = "LlvmProgramSsa";
      extras = llvmHoldChain ++ [
        "Linear"
        "LlvmMultText"
        "LlvmLinearText"
        "LlvmTypesText"
        "LlvmProgramText"
        "LlvmMultSsa"
        "LlvmLinearSsa"
        "LlvmTypesSsa"
      ];
    })
    (mk {
      name = "slake-llvm-graph-ssa";
      body = "LlvmGraphSsa";
      extras = llvmHoldChain ++ [
        "Linear"
        "LlvmMultText"
        "LlvmLinearText"
        "LlvmTypesText"
        "LlvmProgramText"
        "LlvmGraphText"
        "LlvmMultSsa"
        "LlvmLinearSsa"
        "LlvmTypesSsa"
        "LlvmProgramSsa"
      ];
    })
    (mk {
      name = "slake-freestanding-capable-write-hc";
      body = "CapableWriteHc";
      extras = emitBannerChain ++ [ "CapableWriteHcLoad" ];
    })
    (mk {
      name = "slake-emit-freestanding-c";
      body = "FreestandingEmit";
      extras = emitBannerChain ++ [
        "QuantElab"
        "FreestandingEmitLoad"
        "FreestandingEmitLoadScaffold"
      ];
    })
    (mk {
      name = "slake-freestanding-perform-dual-equality-write-api";
      body = "DualEqWriteApi";
      extras = emitBannerChain ++ [ "DualEqWriteLoad" ];
    })
    (mk {
      name = "slake-write-freestanding-hc";
      body = "ProductPathWriteHc";
      extras = mill66Extras;
    })
    (
      let
        slot = mk {
          name = "slake-host-module-check";
          body = "HostModuleCheck";
          extras = extras67Names;
          extrasFile = extras67Rel;
        };
      in
      slot
        // {
          compiledMods = extras67Names ++ [ "HostModuleCheck" ];
        }
    )
    (mk {
      name = "slake-mult-fs-write";
      body = "MultFsWrite";
      extras = mill68Extras;
    })
    (mk {
      name = "slake-freestanding-self-host-complete";
      body = "SelfHostComplete";
    })
  ];

  millSlotCount = builtins.length millSlots;
  millNames = map (s: s.name) millSlots;
  uniqueMillNames = lib.unique millNames;
  mill66 = lib.findFirst (s: s.name == "slake-write-freestanding-hc") null millSlots;
  mill68 = lib.findFirst (s: s.name == "slake-mult-fs-write") null millSlots;
  mill69 = lib.findFirst (s: s.name == "slake-freestanding-self-host-complete") null millSlots;
  mill67 = lib.findFirst (s: s.name == "slake-host-module-check") null millSlots;
  mill66ExtrasCount = if mill66 == null then 0 else builtins.length mill66.extras;
  mill68ExtrasCount = if mill68 == null then 0 else builtins.length mill68.extras;
  mill69ExtrasCount = if mill69 == null then 0 else builtins.length mill69.extras;

  typecheckDriverCount =
    if lakeContent == null then
      0
    else if has typecheckDriverMarker lakeContent then
      1
    else
      0;
  leanExeCount =
    if lakeContent == null then
      0
    else
      (builtins.length (lib.splitString leanExeMarker lakeContent) - 1)
      - typecheckDriverCount;

  countViolations =
    if lakeContent == null then
      [ ]
    else if leanExeCount == expectedLeanExe then
      [ ]
    else
      [
        "${lakeRel}: lean_exe quoted rows ${toString leanExeCount} != fence ${toString expectedLeanExe}"
      ];

  slotCountViolations =
    if millSlotCount == expectedLeanExe then
      [ ]
    else
      [
        "millSlots ${toString millSlotCount} != fence ${toString expectedLeanExe}"
      ];

  uniqueViolations =
    if builtins.length uniqueMillNames == millSlotCount then
      [ ]
    else
      [ "duplicate mill slot names" ];

  lakeNameViolations =
    if lakeContent == null then
      [ ]
    else
      lib.concatMap (
        name:
        if has "lean_exe \"${name}\"" lakeContent then
          [ ]
        else
          [ "${lakeRel}: missing lean_exe ${name}" ]
      ) millNames;

  destLeanViolations = lib.concatMap (
    slot:
    (if exists slot.bodyRel then [ ] else [ "missing mill body ${slot.bodyRel}" ])
    ++ (if exists slot.mainRel then [ ] else [ "missing mill main ${slot.mainRel}" ])
  ) millSlots;

  extrasCountViolations =
    (
      if mill66ExtrasCount == 34 then
        [ ]
      else
        [ "mill 66 extras ${toString mill66ExtrasCount} != 34" ]
    )
    ++ (
      if mill68ExtrasCount == 16 then
        [ ]
      else
        [ "mill 68 extras ${toString mill68ExtrasCount} != 16" ]
    )
    ++ (
      if mill69ExtrasCount == 0 then
        [ ]
      else
        [ "mill 69 extras ${toString mill69ExtrasCount} != 0" ]
    )
    ++ (
      if mill67 != null && mill67.extrasFile == extras67Rel then
        [ ]
      else
        [ "mill 67 extras file must be ${extras67Rel}" ]
    );

  lakeTokens = [
    "slake-freestanding-self-host-complete"
    "slake-host-module-check"
    "slake-mult-fs-write"
    "SelfHostCompleteMain"
  ];

  inventoryTokens = [
    "69 of 69"
    "slake-freestanding-self-host-complete"
    "Do not mill mill 69"
    "SelfHostComplete"
  ];

  violations =
    missingFile lakeRel
    ++ missingFile inventoryRel
    ++ missingFile extras67Rel
    ++ countViolations
    ++ slotCountViolations
    ++ uniqueViolations
    ++ lakeNameViolations
    ++ destLeanViolations
    ++ extrasCountViolations
    ++ tokenMiss lakeRel lakeContent lakeTokens
    ++ tokenMiss inventoryRel inventoryContent inventoryTokens;

  ok = violations == [ ];
  summary =
    if ok then
      "systems-mill-inventory OK (lean_exe=${toString leanExeCount} of ${toString expectedLeanExe}; millSlots=${toString millSlotCount}; dest Lean mains present; mill 69 flake packages; not remill; occupancy 49)"
    else
      "systems-mill-inventory FAILED:\n" + lib.concatStringsSep "\n" violations;
in
{
  inherit
    ok
    violations
    summary
    expectedLeanExe
    leanExeCount
    millSlots
    millSlotCount
    millNames
    mill66ExtrasCount
    mill68ExtrasCount
    mill69ExtrasCount
    extras67Rel
    extras67Names
    lakeRel
    inventoryRel
    ;
}
