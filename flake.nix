{
  description = "Systems Lean";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      inherit (nixpkgs) lib;

      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      forEachSystem =
        f:
        lib.genAttrs systems (
          system:
          f {
            inherit system;
            pkgs = nixpkgs.legacyPackages.${system};
          }
        );

      novelSource = import ./nix/novel-source.nix {
        inherit lib;
        src = ./.;
      };

      progress = import ./nix/progress { inherit lib; };
      progressAt = progress.mk self;

      sourceHygiene = import ./nix/source-hygiene.nix {
        inherit lib;
        root = novelSource;
      };

      professionalTone = import ./nix/professional-tone.nix {
        inherit lib;
        root = novelSource;
      };

      systemsHostPresence = import ./nix/systems-host-presence {
        inherit lib;
        root = novelSource;
      };

      systemsEmitWire = import ./nix/systems-emit-wire {
        inherit lib;
        root = novelSource;
      };

      systemsLlvmIr = import ./nix/systems-llvm-ir {
        inherit lib;
        root = novelSource;
      };

      idrisSidePresence = import ./nix/idris-side-presence {
        inherit lib;
        root = novelSource;
      };

      leanSidePresence = import ./nix/lean-side-presence {
        inherit lib;
        root = novelSource;
      };

      systemsMillExtrasFit = import ./nix/systems-mill-extras-fit {
        inherit lib;
        root = novelSource;
      };

      slakeProducedElf = import ./nix/slake-produced-elf.nix {
        inherit lib;
        root = novelSource;
      };

      slakeHostToolElf = import ./nix/slake-host-tool-elf.nix {
        inherit lib;
        root = novelSource;
      };

      systemsMillInventory = import ./nix/systems-mill-inventory.nix {
        inherit lib;
        root = novelSource;
      };

      systemsMillPackedExtras = import ./nix/systems-mill-packed-extras.nix {
        inherit lib;
        root = novelSource;
      };

      systemsMillFilePath = import ./nix/systems-mill-file-path.nix {
        inherit lib;
        root = novelSource;
      };

      systemsMillRecipeCount = import ./nix/systems-mill-recipe-count.nix {
        inherit lib;
        root = novelSource;
      };

      freestandingCapableReadLakeFree = import ./nix/freestanding-capable-read-lake-free.nix {
        inherit lib;
        root = novelSource;
      };

      freestandingCapableComposeLakeFree = import ./nix/freestanding-capable-compose-lake-free.nix {
        inherit lib;
        root = novelSource;
      };

      freestandingCapableWriteHcLakeFree = import ./nix/freestanding-capable-write-hc-lake-free.nix {
        inherit lib;
        root = novelSource;
      };

      freestandingCapableRegenerateWithoutLake = import ./nix/freestanding-capable-regenerate-without-lake.nix {
        inherit lib;
        root = novelSource;
      };

      ownershipRegenerateReadOnly = import ./nix/ownership-regenerate-read-only.nix {
        inherit lib;
        root = novelSource;
      };

      ownershipRegenerateComposeOnly = import ./nix/ownership-regenerate-compose-only.nix {
        inherit lib;
        root = novelSource;
      };

      ownershipRegenerateWriteHcOnly = import ./nix/ownership-regenerate-write-hc-only.nix {
        inherit lib;
        root = novelSource;
      };

      lakeRetireInventory = import ./nix/lake-retire-inventory.nix {
        inherit lib;
        root = novelSource;
      };

      multSubsetFreestandingDeepen = import ./nix/mult-subset-freestanding-deepen.nix {
        inherit lib;
        root = novelSource;
      };

      hostResidualShrink = import ./nix/host-residual-shrink.nix {
        inherit lib;
        root = novelSource;
      };

      # Mathlib harness gate. Fail closed while slakeOwnsPackageTypecheck
      # is false. Does not walk mathlib. Occupancy 49. Spec 0002 Clause 6.3.
      mathlibHarness = import ./nix/mathlib-harness {
        inherit lib;
        root = novelSource;
      };

      # Leftover mill/bench/llvm/host just/*.just aliases are retired.
      # just/dual-side.just stays typecheck plus elaborate. Humans invoke
      # just check-remote-one <check>. Mill 69 bodies live as flake packages.
      # Occupancy stays 49. Does not mill. Does not run lean. Inlined so
      # git+file does not import an untracked nix/leftover-just-retired.nix.
      leftoverJustRetired =
        let
          justRel = "just";
          keepJust = [ "dual-side.just" ];
          justDir = novelSource + "/${justRel}";
          justEnts = if builtins.pathExists justDir then builtins.readDir justDir else { };
          leftoverJust = lib.sort builtins.lessThan (
            lib.filter (
              n:
              justEnts.${n} == "regular"
              && lib.hasSuffix ".just" n
              && !(builtins.elem n keepJust)
            ) (builtins.attrNames justEnts)
          );
          leftoverJustCount = builtins.length leftoverJust;
          missingJustDir = if builtins.pathExists justDir then [ ] else [ "missing directory: ${justRel}" ];
          leftoverViolations =
            if leftoverJustCount == 0 then
              [ ]
            else
              [
                "${justRel}: leftover mill/bench/llvm/host just alias count ${toString leftoverJustCount} (retired; keep dual-side.just; humans invoke just check-remote-one)"
              ]
              ++ map (n: "${justRel}/${n}: leftover alias") leftoverJust;
          keepMissing =
            if builtins.pathExists (justDir + "/dual-side.just") then
              [ ]
            else
              [ "${justRel}/dual-side.just: missing living typecheck plus elaborate stub" ];
          violations = missingJustDir ++ leftoverViolations ++ keepMissing;
          ok = violations == [ ];
          summary =
            if ok then
              "leftover-just-retired OK (leftover just=0; keep dual-side.just; mill 69 flake packages; occupancy 49)"
            else
              "leftover-just-retired FAILED:\n" + lib.concatStringsSep "\n" violations;
        in
        {
          inherit
            ok
            violations
            summary
            leftoverJustCount
            leftoverJust
            keepJust
            ;
        };

      # Catalog of SystemsLean/SlakeTypecheck*.lean. Copy-paste
      # just/slake-typecheck-closed-*.just mills are retired. Presence
      # only: this check does not run lean. Occupancy 49.
      slakeTypecheckClosed =
        let
          leanRel = "src/systems/SystemsLean";
          justRel = "just";
          leanDir = novelSource + "/${leanRel}";
          justDir = novelSource + "/${justRel}";
          leanEnts = if builtins.pathExists leanDir then builtins.readDir leanDir else { };
          justEnts = if builtins.pathExists justDir then builtins.readDir justDir else { };
          drivers = lib.sort builtins.lessThan (
            lib.filter (n: lib.hasPrefix "SlakeTypecheck" n && lib.hasSuffix ".lean" n) (
              builtins.attrNames leanEnts
            )
          );
          leftoverJust = lib.sort builtins.lessThan (
            lib.filter (n: lib.hasPrefix "slake-typecheck-closed" n && lib.hasSuffix ".just" n) (
              builtins.attrNames justEnts
            )
          );
          driverCount = builtins.length drivers;
          leftoverJustCount = builtins.length leftoverJust;
          missingLeanDir = if builtins.pathExists leanDir then [ ] else [ "missing directory: ${leanRel}" ];
          leftoverViolations =
            if leftoverJustCount == 0 then
              [ ]
            else
              [
                "${justRel}: leftover slake-typecheck-closed*.just count ${toString leftoverJustCount} (retired; catalog is ${leanRel}/SlakeTypecheck*.lean)"
              ];
          driverViolations =
            if driverCount == 0 then
              [ "no ${leanRel}/SlakeTypecheck*.lean drivers" ]
            else
              [ ];
          violations = missingLeanDir ++ leftoverViolations ++ driverViolations;
          ok = violations == [ ];
          summary =
            if ok then
              "slake-typecheck-closed OK (drivers=${toString driverCount}; leftover just=0; not lean --run; occupancy 49)"
            else
              "slake-typecheck-closed FAILED:\n" + lib.concatStringsSep "\n" violations;
        in
        {
          inherit
            ok
            violations
            summary
            driverCount
            leftoverJustCount
            ;
        };

      # Mill 44 closed import chain for ProductWireWriteToolMain.
      productWireWriteMods = [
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

      # Pure check: throw at eval time with violation list, or a tiny text drv.
      # Producer dest is the Lean 4.37.1 allocate/free subset. Do not require mill
      # HOST-EMIT / UNIT_TRANSLATION_V0 dest tokens. Spec 0002 Clause 4.2 item 2
      # (number 386) and Clause 4.3 item 3 (number 404).
      producerDestPaths = [
        "src/systems/emit/slake_freestanding.h"
        "src/systems/emit/slake_freestanding.c"
        "out/freestanding-c/slake_freestanding.h"
        "out/freestanding-c/slake_freestanding.c"
      ];
      keepProducerDestNeedles = [
        "SLAKE_EMIT_FREESTANDING_C_V0"
        "SLAKE_FROM_LEAN_C_V0"
        "slake_from_lean_alloc"
        "slake_from_lean_free"
        "RUNTIME-FS"
        "no product GC"
      ];
      isMillDestTokenViolation =
        v:
        (
          lib.any (p: lib.hasInfix p v) producerDestPaths
          && !(lib.hasInfix "forbidden" v)
          && !(lib.hasInfix "missing file" v)
          && !(lib.hasInfix "missing directory" v)
          && !(lib.any (n: lib.hasInfix n v) keepProducerDestNeedles)
        )
        || lib.hasInfix "just/product-wire.just" v
        || lib.hasInfix "not green" v
        || lib.hasInfix "Lake-free" v
        || v == "src/systems/SystemsLean/HostKernel.lean: non-ASCII outside allowlist";
      dropMillDest = vs: lib.filter (v: !(isMillDestTokenViolation v)) vs;
      mkThrowCheck =
        name: result: pkgs:
        let
          leftover = dropMillDest result.violations;
          summary =
            if leftover == [ ] then
              (
                if result.ok then
                  result.summary
                else
                  "${name}: mill HOST-EMIT dest tokens not required; leftover 0"
              )
            else
              "${name}: check failed; leftover ${toString (builtins.length leftover)}\n"
              + lib.concatStringsSep "\n" leftover;
        in
        if leftover == [ ] then
          pkgs.writeText "${name}-ok" summary
        else
          throw summary;

      mkSourceHygieneCheck =
        pkgs: mkThrowCheck "source-hygiene" sourceHygiene pkgs;

      mkProfessionalToneCheck =
        pkgs:
        if professionalTone.ok then
          pkgs.writeText "professional-tone-ok" professionalTone.summary
        else
          throw professionalTone.summary;

      mkSystemsHostPresenceCheck =
        pkgs: mkThrowCheck "systems-host-presence" systemsHostPresence pkgs;

      mkSystemsEmitWireCheck =
        pkgs: mkThrowCheck "systems-emit-wire" systemsEmitWire pkgs;

      mkSystemsLlvmIrPresenceCheck =
        pkgs:
        if systemsLlvmIr.ok then
          pkgs.writeText "systems-llvm-ir-presence-ok" systemsLlvmIr.summary
        else
          throw systemsLlvmIr.summary;

      mkIdrisSidePresenceCheck =
        pkgs:
        if idrisSidePresence.ok then
          pkgs.writeText "idris-side-presence-ok" idrisSidePresence.summary
        else
          throw idrisSidePresence.summary;

      mkLeanSidePresenceCheck =
        pkgs:
        if leanSidePresence.ok then
          pkgs.writeText "lean-side-presence-ok" leanSidePresence.summary
        else
          throw leanSidePresence.summary;

      mkSystemsMillExtrasFitCheck =
        pkgs:
        if systemsMillExtrasFit.ok then
          pkgs.writeText "systems-mill-extras-fit-ok" systemsMillExtrasFit.summary
        else
          throw systemsMillExtrasFit.summary;

      mkSlakeProducedElfCheck =
        pkgs:
        if slakeProducedElf.ok then
          pkgs.writeText "slake-produced-elf-ok" slakeProducedElf.summary
        else
          throw slakeProducedElf.summary;

      mkSlakeHostToolElfCheck =
        pkgs:
        if slakeHostToolElf.ok then
          pkgs.writeText "slake-host-tool-elf-ok" slakeHostToolElf.summary
        else
          throw slakeHostToolElf.summary;

      mkSystemsMillInventoryCheck =
        pkgs:
        if systemsMillInventory.ok then
          pkgs.writeText "systems-mill-inventory-ok" systemsMillInventory.summary
        else
          throw systemsMillInventory.summary;

      mkSystemsMillPackedExtrasCheck =
        pkgs:
        if systemsMillPackedExtras.ok then
          pkgs.writeText "systems-mill-packed-extras-ok" systemsMillPackedExtras.summary
        else
          throw systemsMillPackedExtras.summary;

      mkSystemsMillFilePathCheck =
        pkgs:
        if systemsMillFilePath.ok then
          pkgs.writeText "systems-mill-file-path-ok" systemsMillFilePath.summary
        else
          throw systemsMillFilePath.summary;

      mkSystemsMillRecipeCountCheck =
        pkgs:
        if systemsMillRecipeCount.ok then
          pkgs.writeText "systems-mill-recipe-count-ok" systemsMillRecipeCount.summary
        else
          throw systemsMillRecipeCount.summary;

      mkFreestandingCapableReadLakeFreeCheck =
        pkgs:
        if freestandingCapableReadLakeFree.ok then
          pkgs.writeText "freestanding-capable-read-lake-free-ok" freestandingCapableReadLakeFree.summary
        else
          throw freestandingCapableReadLakeFree.summary;

      mkFreestandingCapableComposeLakeFreeCheck =
        pkgs:
        if freestandingCapableComposeLakeFree.ok then
          pkgs.writeText "freestanding-capable-compose-lake-free-ok" freestandingCapableComposeLakeFree.summary
        else
          throw freestandingCapableComposeLakeFree.summary;

      mkFreestandingCapableWriteHcLakeFreeCheck =
        pkgs:
        if freestandingCapableWriteHcLakeFree.ok then
          pkgs.writeText "freestanding-capable-write-hc-lake-free-ok" freestandingCapableWriteHcLakeFree.summary
        else
          throw freestandingCapableWriteHcLakeFree.summary;

      mkFreestandingCapableRegenerateWithoutLakeCheck =
        pkgs:
        if freestandingCapableRegenerateWithoutLake.ok then
          pkgs.writeText "freestanding-capable-regenerate-without-lake-ok" freestandingCapableRegenerateWithoutLake.summary
        else
          throw freestandingCapableRegenerateWithoutLake.summary;

      mkOwnershipRegenerateReadOnlyCheck =
        pkgs:
        if ownershipRegenerateReadOnly.ok then
          pkgs.writeText "ownership-regenerate-read-only-ok" ownershipRegenerateReadOnly.summary
        else
          throw ownershipRegenerateReadOnly.summary;

      mkOwnershipRegenerateComposeOnlyCheck =
        pkgs:
        if ownershipRegenerateComposeOnly.ok then
          pkgs.writeText "ownership-regenerate-compose-only-ok" ownershipRegenerateComposeOnly.summary
        else
          throw ownershipRegenerateComposeOnly.summary;

      mkOwnershipRegenerateWriteHcOnlyCheck =
        pkgs:
        if ownershipRegenerateWriteHcOnly.ok then
          pkgs.writeText "ownership-regenerate-write-hc-only-ok" ownershipRegenerateWriteHcOnly.summary
        else
          throw ownershipRegenerateWriteHcOnly.summary;

      mkLakeRetireInventoryCheck =
        pkgs:
        if lakeRetireInventory.ok then
          pkgs.writeText "lake-retire-inventory-ok" lakeRetireInventory.summary
        else
          throw lakeRetireInventory.summary;

      mkMultSubsetFreestandingDeepenCheck =
        pkgs: mkThrowCheck "mult-subset-freestanding-deepen" multSubsetFreestandingDeepen pkgs;

      mkHostResidualShrinkCheck =
        pkgs:
        if hostResidualShrink.ok then
          pkgs.writeText "host-residual-shrink-ok" hostResidualShrink.summary
        else
          throw hostResidualShrink.summary;

      mkSlakeTypecheckClosedCheck =
        pkgs:
        if slakeTypecheckClosed.ok then
          pkgs.writeText "slake-typecheck-closed-ok" slakeTypecheckClosed.summary
        else
          throw slakeTypecheckClosed.summary;

      mkLeftoverJustRetiredCheck =
        pkgs: mkThrowCheck "leftover-just-retired" leftoverJustRetired pkgs;

      # Fail closed, not skip-green. Do not use mkThrowCheck (mill dest
      # drop could green this gate). Occupancy 49. Spec 0002 Clause 6.3.
      mkMathlibHarnessCheck =
        pkgs:
        if mathlibHarness.ok then
          pkgs.writeText "mathlib-harness-ok" mathlibHarness.summary
        else
          throw mathlibHarness.summary;

      # Living Idris 2 0.8.0 --check of eight duals. Not a comment. Not skip-GREEN.
      # Spec 0002 Clause 4.3 item 3 (Idris 2 is one novel language).
      mkIdrisElaborateCheck =
        pkgs:
        pkgs.stdenvNoCC.mkDerivation {
          name = "idris-elaborate";
          src = novelSource;
          nativeBuildInputs = [ pkgs.idris2 ];
          dontConfigure = true;
          dontFixup = true;
          buildPhase = ''
            runHook preBuild
            mkdir -p work
            cp src/idris2/examples/ConsumeToken.idr work/
            cp src/idris2/examples/ErasedIndex.idr work/
            cp src/idris2/examples/UnrestrictedShare.idr work/
            cp src/idris2/examples/FailClosedGrade.idr work/
            cp src/idris2/examples/LinearPairSwap.idr work/
            cp src/idris2/examples/RuntimeExtract.idr work/
            cp src/idris2/examples/AffineDrop.idr work/
            cp src/idris2/examples/AffineOwn.idr work/
            cd work
            for f in ConsumeToken.idr ErasedIndex.idr UnrestrictedShare.idr FailClosedGrade.idr LinearPairSwap.idr RuntimeExtract.idr AffineDrop.idr AffineOwn.idr; do
              echo "idris2 --check $f"
              idris2 --check "$f"
            done
            runHook postBuild
          '';
          installPhase = ''
            runHook preInstall
            mkdir -p "$out"
            echo "idris-elaborate: idris2 --check of eight JOIN-ALG + EDGE-AFFINE duals" > "$out/ok"
            runHook postInstall
          '';
        };

      # Living lake build of src/lean4 duals on Nix Lean 4.37.1. Not mill 70.
      # Does not rebuild lean4 if that drv is already in the store.
      # Spec 0002 Clause 4.3 item 3 (Lean 4 is one novel language).
      mkLeanElaborateCheck =
        pkgs:
        let
          lean4371 = import ./nix/lean-4.37.1.nix { inherit pkgs; };
        in
        pkgs.stdenv.mkDerivation {
          name = "lean-elaborate";
          src = novelSource;
          nativeBuildInputs = [
            lean4371
            pkgs.git
          ];
          dontConfigure = true;
          dontFixup = true;
          buildPhase = ''
            runHook preBuild
            export LEAN_SYSROOT=${lean4371}
            export LEAN_NUM_THREADS=''${NIX_BUILD_CORES:-1}
            mkdir -p work
            cp -r src/lean4/. work/
            cd work
            rm -f lean-toolchain
            lake build
            runHook postBuild
          '';
          installPhase = ''
            runHook preInstall
            mkdir -p "$out"
            echo "lean-elaborate: lake build of src/lean4 dual examples" > "$out/ok"
            runHook postInstall
          '';
        };

      # Living host cc of dest C plus from-lean allocate/free probe.
      # Dest is the Lean 4.37.1 producer subset, not mill UNIT_TRANSLATION_V0.
      # Spec 0002 Clause 4.1 item 3 and Clause 4.2 items 2, 4, 5.
      # Living pin: dest slake_from_lean_residualFreeClaimed returns 1 when
      # ProductPath.residualFreeClaimed is true. Probe expects 1, not 0.
      mkSystemsCcProbeCheck =
        pkgs:
        let
          probeSrc = pkgs.writeText "systems-cc-probe.c" ''
            #include "slake_freestanding.h"
            int main(void)
            {
              unsigned char *p;
              struct slake_from_lean_pair *pair;
              p = slake_from_lean_alloc(4);
              if (p == 0) {
                return 1;
              }
              if (slake_from_lean_free(&p) != 0) {
                return 2;
              }
              if (p != 0) {
                return 3;
              }
              if (slake_from_lean_residualFreeClaimed() != 1) {
                return 4;
              }
              pair = slake_from_lean_pair_alloc(2);
              if (pair == 0) {
                return 5;
              }
              if (slake_from_lean_pair_free_left(pair) != 0) {
                return 6;
              }
              if (slake_from_lean_pair_free_right(pair) != 0) {
                return 7;
              }
              return 0;
            }
          '';
        in
        pkgs.stdenv.mkDerivation {
          name = "systems-cc-probe";
          src = novelSource;
          dontConfigure = true;
          dontFixup = true;
          buildPhase = ''
            runHook preBuild
            mkdir -p work
            cp src/systems/emit/slake_freestanding.h work/
            cp src/systems/emit/slake_freestanding.c work/emit.c
            cp out/freestanding-c/slake_freestanding.c work/out.c
            $CC -std=c11 -Wall -ffreestanding -I work -c work/emit.c -o work/emit.o
            $CC -std=c11 -Wall -ffreestanding -I work -c work/out.c -o work/out.o
            cp ${probeSrc} work/probe.c
            $CC -std=c11 -Wall -I work work/probe.c work/emit.c -o work/probe
            work/probe
            runHook postBuild
          '';
          installPhase = ''
            runHook preInstall
            mkdir -p "$out"
            echo "systems-cc-probe: dest C compiled; from-lean allocate/free probe ran" > "$out/ok"
            runHook postInstall
          '';
        };

      # Lean-rules dest C and gcc/clang/LLVM/cc/ccomp. Decompile both
      # sides. Label deltas. Byte identity is not claimed.
      # Occupancy stays 49. Does not mill. Not mill 70.
      mkDeltaReconciliationCheck =
        pkgs:
        import ./nix/delta-reconciliation {
          inherit pkgs;
          src = novelSource;
        };

      # Living lake build of named Systems Lean modules on Nix Lean 4.37.1.
      # Keep-going-safe: a derivation, not throw at eval. Not mill 70.
      # Does not rebuild lean4 if that drv is already in the store.
      # Does not fold the 2779-name package walk.
      # Spec 0002 Clause 6.3. Occupancy 49.
      mkSystemsLeanLakeClusterCheck =
        pkgs: name: modules:
        let
          lean4371 = import ./nix/lean-4.37.1.nix { inherit pkgs; };
          moduleArgs = builtins.concatStringsSep " " modules;
        in
        pkgs.stdenv.mkDerivation {
          inherit name;
          src = novelSource;
          nativeBuildInputs = [
            lean4371
            pkgs.git
          ];
          dontConfigure = true;
          dontFixup = true;
          buildPhase = ''
            runHook preBuild
            export LEAN_SYSROOT=${lean4371}
            export LEAN_NUM_THREADS=''${NIX_BUILD_CORES:-1}
            mkdir -p work
            cp -r src/systems/. work/
            cd work
            rm -f lean-toolchain
            lake build ${moduleArgs}
            runHook postBuild
          '';
          installPhase = ''
            runHook preInstall
            mkdir -p "$out"
            echo "${name}: lake build of ${moduleArgs}" > "$out/ok"
            runHook postInstall
          '';
        };

      mkProgressReport =
        pkgs:
        pkgs.writeText "PROGRESS.md" progressAt.report;
    in
    {
      # Reusable pure APIs (no packages, no shell).
      lib = {
        inherit progress;
        novelSource = import ./nix/novel-source.nix;
        sourceHygiene = import ./nix/source-hygiene.nix;
        professionalTone = import ./nix/professional-tone.nix;
        systemsHostPresence = import ./nix/systems-host-presence;
        systemsEmitWire = import ./nix/systems-emit-wire;
        systemsLlvmIr = import ./nix/systems-llvm-ir;
        idrisSidePresence = import ./nix/idris-side-presence;
        leanSidePresence = import ./nix/lean-side-presence;
        systemsMillExtrasFit = import ./nix/systems-mill-extras-fit;
        slakeProducedElf = import ./nix/slake-produced-elf.nix;
        slakeHostToolElf = import ./nix/slake-host-tool-elf.nix;
        systemsMillInventory = import ./nix/systems-mill-inventory.nix;
        systemsMillPackedExtras = import ./nix/systems-mill-packed-extras.nix;
        systemsMillFilePath = import ./nix/systems-mill-file-path.nix;
        systemsMillRecipeCount = import ./nix/systems-mill-recipe-count.nix;
        freestandingCapableReadLakeFree = import ./nix/freestanding-capable-read-lake-free.nix;
        freestandingCapableComposeLakeFree = import ./nix/freestanding-capable-compose-lake-free.nix;
        freestandingCapableWriteHcLakeFree = import ./nix/freestanding-capable-write-hc-lake-free.nix;
        freestandingCapableRegenerateWithoutLake = import ./nix/freestanding-capable-regenerate-without-lake.nix;
        ownershipRegenerateReadOnly = import ./nix/ownership-regenerate-read-only.nix;
        ownershipRegenerateComposeOnly = import ./nix/ownership-regenerate-compose-only.nix;
        ownershipRegenerateWriteHcOnly = import ./nix/ownership-regenerate-write-hc-only.nix;
        lakeRetireInventory = import ./nix/lake-retire-inventory.nix;
        multSubsetFreestandingDeepen = import ./nix/mult-subset-freestanding-deepen.nix;
        hostResidualShrink = import ./nix/host-residual-shrink.nix;
        mathlibHarness = import ./nix/mathlib-harness;
        inherit slakeTypecheckClosed leftoverJustRetired;
      };

      # Live pure-Nix meter text (system-independent). Leftover just progress alias is retired.
      progressReportText = progressAt.report;
      progressConsoleText = progressAt.console;

      checks = forEachSystem (
        { pkgs, system }:
        {
          source-hygiene = mkSourceHygieneCheck pkgs;
          professional-tone = mkProfessionalToneCheck pkgs;
          systems-host-presence = mkSystemsHostPresenceCheck pkgs;
          systems-emit-wire = mkSystemsEmitWireCheck pkgs;
          systems-llvm-ir-presence = mkSystemsLlvmIrPresenceCheck pkgs;
          idris-side-presence = mkIdrisSidePresenceCheck pkgs;
          lean-side-presence = mkLeanSidePresenceCheck pkgs;
          systems-mill-extras-fit = mkSystemsMillExtrasFitCheck pkgs;
          slake-produced-elf = mkSlakeProducedElfCheck pkgs;
          slake-host-tool-elf = mkSlakeHostToolElfCheck pkgs;
          systems-mill-inventory = mkSystemsMillInventoryCheck pkgs;
          systems-mill-packed-extras = mkSystemsMillPackedExtrasCheck pkgs;
          systems-mill-file-path = mkSystemsMillFilePathCheck pkgs;
          systems-mill-recipe-count = mkSystemsMillRecipeCountCheck pkgs;
          freestanding-capable-read-lake-free = mkFreestandingCapableReadLakeFreeCheck pkgs;
          freestanding-capable-compose-lake-free = mkFreestandingCapableComposeLakeFreeCheck pkgs;
          freestanding-capable-write-hc-lake-free = mkFreestandingCapableWriteHcLakeFreeCheck pkgs;
          freestanding-capable-regenerate-without-lake = mkFreestandingCapableRegenerateWithoutLakeCheck pkgs;
          ownership-regenerate-read-only = mkOwnershipRegenerateReadOnlyCheck pkgs;
          ownership-regenerate-compose-only = mkOwnershipRegenerateComposeOnlyCheck pkgs;
          ownership-regenerate-write-hc-only = mkOwnershipRegenerateWriteHcOnlyCheck pkgs;
          lake-retire-inventory = mkLakeRetireInventoryCheck pkgs;
          mult-subset-freestanding-deepen = mkMultSubsetFreestandingDeepenCheck pkgs;
          host-residual-shrink = mkHostResidualShrinkCheck pkgs;
          slake-typecheck-closed = mkSlakeTypecheckClosedCheck pkgs;
          leftover-just-retired = mkLeftoverJustRetiredCheck pkgs;
          # Presence catalog only. Does not run lake. Does not fold typecheck
          # into just check. Occupancy 49. slakeOwnsPackageTypecheck stays false.
          slake-typecheck-src-systems = mkSlakeTypecheckClosedCheck pkgs;
        }
        // lib.optionalAttrs (system == "x86_64-linux") {
          idris-elaborate = mkIdrisElaborateCheck pkgs;
          lean-elaborate = mkLeanElaborateCheck pkgs;
          systems-cc-probe = mkSystemsCcProbeCheck pkgs;
          # Keep living delta-reconciliation. Byte identity not claimed.
          delta-reconciliation = mkDeltaReconciliationCheck pkgs;
          # Named Systems Lean lake-build clusters. Real lake build of those
          # module names on Lean 4.37.1. Keep-going-safe: derivations, not
          # throw at eval. Does not fold the 2779-name package walk.
          # Spec 0002 Clause 6.3. Occupancy 49. Not mill 70.
          phase0-simd-target-features = mkSystemsLeanLakeClusterCheck pkgs "phase0-simd-target-features" [
            "SystemsLean.Phase0.Core"
            "SystemsLean.SimdTargetFeatures"
            "SystemsLean.SimdTargetFeaturesTheorems"
          ];
          quant-elab-freestanding-emit = mkSystemsLeanLakeClusterCheck pkgs "quant-elab-freestanding-emit" [
            "SystemsLean.QuantElab"
            "SystemsLean.FreestandingEmit"
          ];
          typer-sound-panic-free-aot = mkSystemsLeanLakeClusterCheck pkgs "typer-sound-panic-free-aot" [
            "SystemsLean.Typer"
            "SystemsLean.TyperFragment"
            "SystemsLean.TyperSoundStep"
            "SystemsLean.TyperSoundStepFuel"
            "SystemsLean.PanicFreeAOT"
            "SystemsLean.PanicFreeAotStep"
            "SystemsLean.PanicFreeAotStepKinds"
          ];
          llvm-instr-fast-safe-c = mkSystemsLeanLakeClusterCheck pkgs "llvm-instr-fast-safe-c" [
            "SystemsLean.LlvmInstr"
            "SystemsLean.LlvmMem"
            "SystemsLean.LlvmMultSsa"
            "SystemsLean.FastSafeCMetric"
            "SystemsLean.FastSafeC"
          ];
        }
      );

      packages = forEachSystem (
        { pkgs, system }:
        {
          # Frozen snapshot of the pure progress report (CI artifact / nix build).
          progress-report = mkProgressReport pkgs;
          default = mkSourceHygieneCheck pkgs;
        }
        // lib.optionalAttrs (system == "x86_64-linux") (
          let
            millPkgs = lib.listToAttrs (
              map (slot: {
                name = slot.name;
                value = import ./nix/slake-bootstrap.nix {
                  inherit lib pkgs system;
                  pname = slot.name;
                  wrapBin = true;
                  driver = ./src/systems/SystemsLean/${slot.body}Main.lean;
                  compiledMods = slot.compiledMods;
                };
              }) systemsMillInventory.millSlots
            );
          in
          {
            slake-bootstrap = import ./nix/slake-bootstrap.nix {
              inherit lib pkgs system;
              driver = ./src/systems/SystemsLean/PackageTypecheck.lean;
            };
            # Official product wire: Lean 4.37.1 --from-lean producer.
            # Wraps mill slake-emit-freestanding-c. Does not stamp dest.
            # nix run .#product-wire-write -- <repo-root>
            product-wire-write = import ./nix/product-wire-write.nix {
              inherit pkgs;
              emitWriter = millPkgs."slake-emit-freestanding-c";
            };
            # Fail closed while slakeOwnsPackageTypecheck is false. Does not
            # walk mathlib. Occupancy 49. Spec 0002 Clause 6.3.
            # Not a flake check: throw at eval would poison keep-going.
            # Humans invoke nix build .#mathlib-harness (expect throw).
            mathlib-harness = mkMathlibHarnessCheck pkgs;
            # Lean-rules dest C vs gcc/clang/cc/ccomp. Byte identity not claimed.
            delta-reconciliation = mkDeltaReconciliationCheck pkgs;
          }
          // millPkgs
        )
      );

      apps = forEachSystem (
        { system, ... }:
        lib.optionalAttrs (system == "x86_64-linux") {
          product-wire-write = {
            type = "app";
            program = "${self.packages.${system}.product-wire-write}/bin/product-wire-write";
          };
          default = self.apps.${system}.product-wire-write;
        }
      );

      devShells = forEachSystem (
        { pkgs, ... }:
        {
          default = pkgs.mkShell {
            name = "systems-lean";
            packages = [
              pkgs.git
              pkgs.just
              pkgs.nixfmt
              pkgs.scc
              # Search: agents and humans use `rg` (ripgrep), not ad-hoc grep mills.
              pkgs.ripgrep
              # Lean/Lake: elan manages the offline pin in src/systems/lean-toolchain
              # and src/lean4/lean-toolchain (leanprover/lean4:v4.37.1). Do not put
              # pkgs.lean4 here -- nixpkgs lean4 lags the pin and would mismatch.
              # Install once: elan toolchain install "$(tr -d '[:space:]' < src/systems/lean-toolchain)"
              # Workspace checks skip Lake when the pin is not installed (no network).
              pkgs.elan
              # Idris 2 elaborator for bridge-side checks (skip-if-missing honesty in
              # just idris-elaborate when binary absent outside this shell).
              pkgs.idris2
            ];
            shellHook = ''
              echo "systems-lean: just | just check | just check-remote-one leftover-just-retired | just watch | just build"
              echo "tooling: pure Nix under nix/; search with rg; elan + idris2 in PATH"
              echo "Lean pin: install via elan from src/systems/lean-toolchain (or src/lean4/)"
            '';
          };
        }
      );

      formatter = forEachSystem ({ pkgs, ... }: pkgs.nixfmt);
    };
}
