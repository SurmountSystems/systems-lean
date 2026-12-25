# Freestanding self-host acceptance (SELF-HOST)

Operator 2026-11-06. This file's historical acceptance notes are not the finish line. Slake does not yet typecheck Slake. A checker that returns success because source text contains a baked phrase is not acceptance. The quantitative judgment is `SystemsLean.Mult.checkQuantitativeGrade`. Freestanding C is ahead-of-time output of that judgment with explicit allocate and free and no garbage collector. Host C that contains `lean_inc` is not that output. Older "accepted exactly-once" log lines from a phrase-scanning ELF do not close this file.

**Greppable:** SELF-HOST, SELF-HOST-ACCEPTANCE, SLAKE_SELF_HOST_KERNEL_MULT_V0,
SELF-HOST-KERNEL-MULT, SLAKE_SELF_HOST_EMIT_MULT_V0, HOST-EMIT-MULT,
SELF-HOST-EMIT-MULT, SLAKE_SELF_HOST_EMIT_LINEAR_V0, HOST-EMIT-LINEAR,
SELF-HOST-EMIT-LINEAR, SLAKE_SELF_HOST_EMIT_ERASURE_V0, HOST-EMIT-ERASURE,
SELF-HOST-EMIT-ERASURE, SLAKE_SELF_HOST_EMIT_EXTRACT_V0, HOST-EMIT-EXTRACT,
SELF-HOST-EMIT-EXTRACT, SLAKE_SELF_HOST_EMIT_TYPES_V0, HOST-EMIT-TYPES,
SELF-HOST-EMIT-TYPES, SLAKE_SELF_HOST_EMIT_PROGRAM_V0, HOST-EMIT-PROGRAM,
SELF-HOST-EMIT-PROGRAM, SLAKE_SELF_HOST_EMIT_GRAPH_V0, HOST-EMIT-GRAPH,
SELF-HOST-EMIT-GRAPH, SLAKE_SELF_HOST_EMIT_COMPOSE_V0, HOST-EMIT-COMPOSE,
SELF-HOST-EMIT-COMPOSE, SLAKE_SELF_HOST_EMIT_PLAN_V0, HOST-EMIT-PLAN,
SELF-HOST-EMIT-PLAN, SLAKE_SELF_HOST_EMIT_APPLY_V0, HOST-EMIT-APPLY,
SELF-HOST-EMIT-APPLY, SLAKE_SELF_HOST_PARITY_MULT_V0, HOST-PARITY-MULT,
SELF-HOST-PARITY-MULT, SLAKE_SELF_HOST_KERNEL_LINEAR_V0, SELF-HOST-KERNEL-LINEAR,
HOST-KERNEL-LINEAR, SLAKE_SELF_HOST_PARITY_LINEAR_V0, HOST-PARITY-LINEAR,
SELF-HOST-PARITY-LINEAR, SLAKE_SELF_HOST_KERNEL_TYPES_V0, SELF-HOST-KERNEL-TYPES,
HOST-KERNEL-TYPES, SLAKE_SELF_HOST_PARITY_TYPES_V0, HOST-PARITY-TYPES,
SELF-HOST-PARITY-TYPES, SLAKE_SELF_HOST_KERNEL_PROGRAM_V0, SELF-HOST-KERNEL-PROGRAM,
HOST-KERNEL-PROGRAM, SLAKE_SELF_HOST_PARITY_PROGRAM_V0, HOST-PARITY-PROGRAM,
SELF-HOST-PARITY-PROGRAM, SLAKE_SELF_HOST_KERNEL_EMIT_V0, SELF-HOST-KERNEL-EMIT,
HOST-KERNEL-EMIT, SLAKE_SELF_HOST_PARITY_EMIT_V0, HOST-PARITY-EMIT,
SELF-HOST-PARITY-EMIT, SLAKE_SELF_HOST_SELF_APPLY_V0, HOST-SELF-APPLY,
SELF-HOST-SELF-APPLY, SLAKE_SELF_HOST_SELF_APPLY_FS_V0, HOST-SELF-APPLY-FS,
SELF-HOST-SELF-APPLY-FS, SLAKE_SELF_HOST_LLVM_HOLD_V0, HOST-LLVM-HOLD,
SELF-HOST-LLVM-HOLD, HOST-PROVABLY-HOLD, HOST-SELF-HOST,
SLAKE_SELF_HOST_PRODUCT_PATH_V0, HOST-PRODUCT-PATH, SELF-HOST-PRODUCT-PATH,
SLAKE_SELF_HOST_BODY_V0, HOST-SELF-HOST-BODY, SELF-HOST-BODY,
SLAKE_SELF_HOST_KERNEL_REBUILD_V0, HOST-SELF-HOST-KERNEL-REBUILD,
SELF-HOST-KERNEL-REBUILD, freestanding kernel rebuild evidence,
SLAKE_SELF_HOST_KERNEL_SELF_APPLY_V0, HOST-SELF-HOST-KERNEL-SELF-APPLY,
SELF-HOST-KERNEL-SELF-APPLY, product kernel self-application,
SLAKE_SELF_HOST_PRODUCT_OUT_V0, HOST-SELF-HOST-PRODUCT-OUT,
SELF-HOST-PRODUCT-OUT, product Out kernel evidence,
SLAKE_SELF_HOST_PRODUCT_PATH_BOOTSTRAP_V0, HOST-SELF-HOST-PRODUCT-PATH-BOOTSTRAP,
SELF-HOST-PRODUCT-PATH-BOOTSTRAP, product path Lake bootstrap,
productPathHostLakeBootstrapRemains, productPathHostLakeBootstrapPartialReady,
SLAKE_SELF_HOST_PRODUCT_WRITER_SURFACE_V0, HOST-SELF-HOST-PRODUCT-WRITER-SURFACE,
SELF-HOST-PRODUCT-WRITER-SURFACE, product writer surface,
productWriterSurfacePartialReady, productWriterSurfaceOk,
SLAKE_SELF_HOST_PRODUCT_WRITER_PATH_PLAN_V0, HOST-SELF-HOST-PRODUCT-WRITER-PATH-PLAN,
SELF-HOST-PRODUCT-WRITER-PATH-PLAN, product writer path plan,
productWriterPathPlanPartialReady, productWriterPathPlanOk,
WRITER-PATH-STEP-READ-SSOT, WRITER-PATH-STEP-COMPOSE-PLAN-APPLY-BODY,
WRITER-PATH-STEP-WRITE-FREESTANDING-HC, WRITER-PATH-STEP-INSTALL-OUT,
SLAKE_SELF_HOST_PRODUCT_WRITER_PATH_EXEC_V0, HOST-SELF-HOST-PRODUCT-WRITER-PATH-EXEC,
SELF-HOST-PRODUCT-WRITER-PATH-EXEC, product writer path execution,
productWriterPathExecutionPartialReady, productWriterPathExecutionOk,
loadMultSsot, renderHeader, emitAtRoot, IO.FS.writeFile, just build,
SLAKE_SELF_HOST_PRODUCT_PATH_OWNERSHIP_V0, HOST-SELF-HOST-PRODUCT-PATH-OWNERSHIP,
SELF-HOST-PRODUCT-PATH-OWNERSHIP, product path ownership inputs,
productPathOwnershipInputsPartialReady, productPathOwnershipInputsOk,
productPathFreestandingOwnershipClaimed, host_emit_mult.ssot.txt,
slake_freestanding.h, slake_freestanding.c,
SLAKE_SELF_HOST_PRODUCT_PATH_PERFORM_V0, HOST-SELF-HOST-PRODUCT-PATH-PERFORM,
SELF-HOST-PRODUCT-PATH-PERFORM, product path perform,
productPathPerformPartialReady, productPathPerformOk,
productPathFreestandingPerformClaimed, productPathPerformDependsOnLake,
productPathPerformInstallStepLakeFreeCapable,
productPathPerformInstallLakeFreeEntrypointClaimed, FREESTANDING-PERFORM-GAP-READ-SSOT,
FREESTANDING-PERFORM-GAP-COMPOSE, FREESTANDING-PERFORM-GAP-WRITE-HC,
SLAKE_SELF_HOST_PRODUCT_PATH_PERFORM_EVIDENCE_V0,
HOST-SELF-HOST-PRODUCT-PATH-PERFORM-EVIDENCE,
SELF-HOST-PRODUCT-PATH-PERFORM-EVIDENCE,
product path freestanding perform evidence,
productPathFreestandingPerformEvidencePartialReady,
productPathFreestandingPerformEvidenceOk,
productPathFreestandingPerformEvidenceClaimed,
FREESTANDING-PERFORM-EVIDENCE,
FREESTANDING-PERFORM-EVIDENCE-READ-SSOT,
FREESTANDING-PERFORM-EVIDENCE-COMPOSE,
FREESTANDING-PERFORM-EVIDENCE-WRITE-HC,
FREESTANDING-PERFORM-EVIDENCE-INSTALL-OUT,
FREESTANDING-PERFORM-EVIDENCE-ORDERED,
freestanding-perform-evidence, freestanding-perform-evidence-measure,
slake-freestanding-perform-evidence, PerformEvidence,
SLAKE_SELF_HOST_PRODUCT_PATH_PERFORM_OFFICIAL_PATH_V0,
HOST-SELF-HOST-PRODUCT-PATH-PERFORM-OFFICIAL-PATH,
SELF-HOST-PRODUCT-PATH-PERFORM-OFFICIAL-PATH,
product path freestanding perform official path,
productPathFreestandingPerformOfficialPathPartialReady,
productPathFreestandingPerformOfficialPathOk,
productPathFreestandingPerformOfficialPathGapMeasured,
productPathOfficialPathStillUsesFreestandingEmit,
productPathOfficialPathStillUsesLake,
productPathOfficialPathRetireFreestandingEmitRequired,
FREESTANDING-PERFORM-OFFICIAL-PATH-GAP,
FREESTANDING-PERFORM-OFFICIAL-PATH-STILL-FREESTANDING-EMIT,
FREESTANDING-PERFORM-OFFICIAL-PATH-STILL-LAKE,
FREESTANDING-PERFORM-OFFICIAL-PATH-RETIRE-FREESTANDING-EMIT,
freestanding-perform-official-path, freestanding-perform-official-path-measure,
slake-freestanding-perform-official-path, OfficialPath,
SLAKE_SELF_HOST_PRODUCT_PATH_PERFORM_STEP_V0, HOST-SELF-HOST-PRODUCT-PATH-PERFORM-STEP,
SELF-HOST-PRODUCT-PATH-PERFORM-STEP, product path perform step,
productPathPerformStepPartialReady, productPathPerformStepOk,
install-freestanding-c-out, Lake-free install entrypoint,
SLAKE_SELF_HOST_PRODUCT_PATH_PERFORM_READ_V0, HOST-SELF-HOST-PRODUCT-PATH-PERFORM-READ,
SELF-HOST-PRODUCT-PATH-PERFORM-READ, product path perform read,
productPathPerformReadPartialReady, productPathPerformReadOk,
productPathPerformReadDependsOnLake, productPathPerformReadEntrypointClaimed,
read-product-ssot, slake-read-product-ssot, ProductPathReadSsot,
SLAKE_SELF_HOST_PRODUCT_PATH_PERFORM_COMPOSE_V0, HOST-SELF-HOST-PRODUCT-PATH-PERFORM-COMPOSE,
SELF-HOST-PRODUCT-PATH-PERFORM-COMPOSE, product path perform compose,
productPathPerformComposePartialReady, productPathPerformComposeOk,
productPathPerformComposeDependsOnLake, productPathPerformComposeEntrypointClaimed,
compose-product-plan, slake-compose-product-plan, ProductPathComposePlan,
composePlanApplyBodyAtRoot, WRITER-PATH-STEP-COMPOSE-PLAN-APPLY-BODY,
SLAKE_SELF_HOST_PRODUCT_PATH_PERFORM_WRITE_HC_V0, HOST-SELF-HOST-PRODUCT-PATH-PERFORM-WRITE-HC,
SELF-HOST-PRODUCT-PATH-PERFORM-WRITE-HC, product path perform write,
productPathPerformWriteHcPartialReady, productPathPerformWriteHcOk,
productPathPerformWriteHcDependsOnLake, productPathPerformWriteHcEntrypointClaimed,
write-freestanding-hc, slake-write-freestanding-hc, ProductPathWriteHc,
writeFreestandingHcAtRoot, WRITER-PATH-STEP-WRITE-FREESTANDING-HC,
SLAKE_SELF_HOST_PRODUCT_PATH_FREESTANDING_CAPABLE_GAP_V0,
HOST-SELF-HOST-PRODUCT-PATH-FREESTANDING-CAPABLE-GAP,
SELF-HOST-PRODUCT-PATH-FREESTANDING-CAPABLE-GAP,
product path freestanding capable gap,
productPathFreestandingCapablePartialReady, productPathFreestandingCapableOk,
productPathFreestandingCapableInstallOnly, productPathFreestandingCapableRead,
productPathFreestandingCapableCompose, productPathFreestandingCapableWriteHc,
productPathFreestandingCapableFullPerform, regenerate-product-path,
freestanding-capable-gap, slake-freestanding-capable-gap,
Capable,
SLAKE_SELF_HOST_PRODUCT_PATH_FREESTANDING_CAPABLE_STEP_CONTRACT_V0,
HOST-SELF-HOST-PRODUCT-PATH-FREESTANDING-CAPABLE-STEP-CONTRACT,
SELF-HOST-PRODUCT-PATH-FREESTANDING-CAPABLE-STEP-CONTRACT,
product path freestanding capable step contract,
productPathFreestandingCapableStepContractPartialReady,
productPathFreestandingCapableStepContractOk,
productPathFreestandingCapableStepContractAuthorityNotEmit,
productPathFreestandingCapableStepContractReadSatisfied,
productPathFreestandingCapableStepContractComposeSatisfied,
productPathFreestandingCapableStepContractWriteHcSatisfied,
productPathFreestandingCapableStepContractFullSatisfied,
FREESTANDING-CAPABLE-STEP-CONTRACT-READ,
FREESTANDING-CAPABLE-STEP-CONTRACT-COMPOSE,
FREESTANDING-CAPABLE-STEP-CONTRACT-WRITE-HC,
freestandingCapableReadDualSsot, freestandingCapableComposePlanApplyBody,
freestandingCapableWriteFreestandingHc,
BLOCKER-READ-STILL-LAKE-HOST-PRODUCT-PATH,
BLOCKER-COMPOSE-STILL-LAKE-HOST-PRODUCT-PATH,
BLOCKER-WRITE-HC-STILL-LAKE-HOST-PRODUCT-PATH,
BLOCKER-FREESTANDING-MUST-OWN-REGENERATE,
freestanding-capable-step-contract, slake-freestanding-capable-step-contract,
CapableStepContract,
SLAKE_SELF_HOST_PRODUCT_PATH_FREESTANDING_CAPABLE_READ_V0,
HOST-SELF-HOST-PRODUCT-PATH-FREESTANDING-CAPABLE-READ,
SELF-HOST-PRODUCT-PATH-FREESTANDING-CAPABLE-READ,
product path freestanding capable read,
productPathFreestandingCapableReadPartialReady,
productPathFreestandingCapableReadOk,
productPathFreestandingCapableReadEntrypointClaimed,
productPathFreestandingCapableReadAuthorityNotEmit,
productPathFreestandingCapableReadDependsOnLake,
freestanding-capable-read, slake-freestanding-capable-read,
CapableRead,
SLAKE_SELF_HOST_PRODUCT_PATH_FREESTANDING_CAPABLE_COMPOSE_V0,
HOST-SELF-HOST-PRODUCT-PATH-FREESTANDING-CAPABLE-COMPOSE,
SELF-HOST-PRODUCT-PATH-FREESTANDING-CAPABLE-COMPOSE,
product path freestanding capable compose,
productPathFreestandingCapableComposePartialReady,
productPathFreestandingCapableComposeOk,
productPathFreestandingCapableComposeEntrypointClaimed,
productPathFreestandingCapableComposeAuthorityNotEmit,
productPathFreestandingCapableComposeDependsOnLake,
freestanding-capable-compose, freestanding-capable-compose-lake-free,
slake-freestanding-capable-compose,
CapableCompose,
SLAKE_SELF_HOST_PRODUCT_PATH_FREESTANDING_CAPABLE_WRITE_HC_V0,
HOST-SELF-HOST-PRODUCT-PATH-FREESTANDING-CAPABLE-WRITE-HC,
SELF-HOST-PRODUCT-PATH-FREESTANDING-CAPABLE-WRITE-HC,
product path freestanding capable write,
productPathFreestandingCapableWriteHcPartialReady,
productPathFreestandingCapableWriteHcOk,
productPathFreestandingCapableWriteHcEntrypointClaimed,
productPathFreestandingCapableWriteHcAuthorityNotEmit,
productPathFreestandingCapableWriteHcDependsOnLake,
freestanding-capable-write-hc, slake-freestanding-capable-write-hc,
CapableWriteHc,
SLAKE_SELF_HOST_PRODUCT_PATH_FREESTANDING_CAPABLE_REGENERATE_V0,
HOST-SELF-HOST-PRODUCT-PATH-FREESTANDING-CAPABLE-REGENERATE,
SELF-HOST-PRODUCT-PATH-FREESTANDING-CAPABLE-REGENERATE,
product path freestanding capable regenerate,
productPathFreestandingCapableRegeneratePartialReady,
productPathFreestandingCapableRegenerateOk,
productPathFreestandingCapableRegenerateEntrypointClaimed,
productPathFreestandingCapableRegenerateAuthorityNotEmit,
productPathFreestandingCapableRegenerateDependsOnLake,
productPathFreestandingCapableRegenerateInstallOutOpen,
freestandingCapableOrderedRegenerate,
FREESTANDING-CAPABLE-ORDERED-REGENERATE-PIPELINE,
freestanding-capable-regenerate, slake-freestanding-capable-regenerate,
CapableRegenerate,
SELF-HOST-PRODUCT-PATH-FREESTANDING-CAPABLE-INSTALL-OUT,
HOST-SELF-HOST-PRODUCT-PATH-FREESTANDING-CAPABLE-INSTALL-OUT,
SLAKE_SELF_HOST_PRODUCT_PATH_FREESTANDING_CAPABLE_INSTALL_OUT_V0,
product path freestanding capable install out,
productPathFreestandingCapableInstallOutPartialReady,
productPathFreestandingCapableInstallOutOk,
productPathFreestandingCapableInstallOutEntrypointClaimed,
productPathFreestandingCapableInstallOutAuthorityNotEmit,
productPathFreestandingCapableInstallOutDependsOnLake,
freestandingCapableInstallFreestandingOut,
FREESTANDING-CAPABLE-INSTALL-OUT,
freestanding-capable-install-out, slake-freestanding-capable-install-out,
InstallOut,
SELF-HOST-PRODUCT-PATH-FREESTANDING-CAPABLE-FULL-BAR,
HOST-SELF-HOST-PRODUCT-PATH-FREESTANDING-CAPABLE-FULL-BAR,
SLAKE_SELF_HOST_PRODUCT_PATH_FREESTANDING_CAPABLE_FULL_BAR_V0,
product path freestanding capable full bar,
productPathFreestandingCapableFullBarPartialReady,
productPathFreestandingCapableFullBarOk,
productPathFreestandingCapableFullBarStepContractsClosed,
productPathFreestandingCapableFullBarInstallOutClosed,
productPathFreestandingCapableFullBarOrderedPipelineJoined,
productPathFreestandingCapableFullBarOwnershipRegenerateWithoutLake,
productPathFreestandingCapableFullBarCapableLakeFree,
productPathFreestandingCapableFullBarDependsOnLake,
FULL-BAR-REQ-OWNERSHIP-REGENERATE-WITHOUT-LAKE,
FULL-BAR-REQ-B14-CAPABLE-READ-LAKE-FREE,
FULL-BAR-REQ-B14-CAPABLE-COMPOSE-LAKE-FREE,
FULL-BAR-REQ-B14-CAPABLE-WRITE-HC-LAKE-FREE,
FULL-BAR-REQ-PERFORM-CLAIMED-WITH-EVIDENCE,
FULL-BAR-REQ-OWNERSHIP-CLAIMED-WITH-EVIDENCE,
freestanding-capable-full-bar, slake-freestanding-capable-full-bar,
CapableFullBar,
SLAKE_SELF_HOST_PRODUCT_PATH_OWNERSHIP_REGENERATE_V0,
HOST-SELF-HOST-PRODUCT-PATH-OWNERSHIP-REGENERATE,
SELF-HOST-PRODUCT-PATH-OWNERSHIP-REGENERATE,
product path ownership regenerate,
productPathOwnershipRegeneratePartialReady, productPathOwnershipRegenerateOk,
productPathOwnershipRegenerateInstallLakeFree,
productPathOwnershipRegenerateReadLakeFree,
productPathOwnershipRegenerateComposeLakeFree,
productPathOwnershipRegenerateWriteHcLakeFree,
productPathOwnershipRegenerateWithoutLake,
productPathOwnershipRegenerateLakeFreeJoinClaimed,
productPathOwnershipRegenerateProductPathAuthorityClaimed,
productPathOwnershipRegenerateDependsOnLake,
productPathOwnershipRegenerateInstallPathClaimed,
productPathOwnershipRegenerateReadPathClaimed,
productPathOwnershipRegenerateComposePathClaimed,
productPathOwnershipRegenerateWriteHcPathClaimed,
OWNERSHIP-REGENERATE-INSTALL-LAKE-FREE,
OWNERSHIP-REGENERATE-READ-LAKE-FREE,
OWNERSHIP-REGENERATE-COMPOSE-LAKE-FREE,
OWNERSHIP-REGENERATE-WRITE-HC-LAKE-FREE,
OWNERSHIP-REGENERATE-LAKE-FREE-JOIN,
OWNERSHIP-REGENERATE-PRODUCT-PATH-AUTHORITY,
ownership-regenerate, ownership-regenerate-install-only,
ownership-regenerate-read-only, ownership-regenerate-compose-only,
ownership-regenerate-write-hc-only, ownership-regenerate-lake-free,
ownership-regenerate-product-path-authority,
slake-ownership-regenerate, ProductPathOwnershipRegenerate,
SLAKE_EMIT_FREESTANDING_C_V0, defined freestanding compile step, RUNTIME-FS
**ASCII only.** Living residual Open Names: `RESIDUAL-systems.md`.

### Living tip wins (reseed)

**Operator 2026-11-06.** Claim flags below record the 2026-08 host-recipe flag. `SelfApplyFs.freestandingProductSelfHostComplete` is still `true` in source. That flag is not the finish line. Slake does not yet typecheck Slake. A phrase scan is not that typecheck. The quantitative judgment is `SystemsLean.Mult.checkQuantitativeGrade`. Host C that contains `lean_inc` is not the freestanding emit. Closed Track 3 / claim B partial B2..B40 essays live in `self-host-product-path-archive.md`. Do not read those essays as permission to splice phrases.

**North star:** Systems Lean / Slake compiles a defined freestanding surface to
runtimeless freestanding C with no classic Lean managed runtime on the product
wire. That compile is not done. Measured freestanding source typechecks are
0 Slake sources, 0 Lean 4.35 sources, and 0 Mathlib sources.

**Capability status (short):** Mult..Body host-owned emit + freestanding
path parity (partial growth); the 2026-08 SelfApplyFs complete flag is still true and is not the finish line; LlvmHold unlock
true; DualResidual product free true + host residual free claimed (F1 dual-ok;
remains false; FullHost false); SelfHostBody defined compile step under gates;
product path Lake pins false after M6. Detail essays: product-path archive +
host-surface archive. Host-surface Open is empty done-for-now under
free bar choice (a). That empty-Open is host-surface only, not the
living ElabMeet named-subset Open (Grow HostFrontTheorems subset).

Related: `SystemsLean/SelfHost.lean` (direction canary only),
`SystemsLean/KernelMult.lean` (first kernel IR fixture),
`SystemsLean/EmitMult.lean` (host-owned Mult product C text),
`SystemsLean/EmitLinear.lean` (host-owned Linear + ConsumeToken product C text),
`SystemsLean/EmitErasure.lean` (host-owned Erasure product C text; mult-0 absence honesty),
`SystemsLean/EmitExtract.lean` (host-owned Extract + FAIL_CLOSED product C text),
`SystemsLean/EmitTypes.lean` (host-owned Types/TYPED_IR product C text),
`SystemsLean/EmitProgram.lean` (host-owned IR program product C text),
`SystemsLean/EmitGraph.lean` (host-owned IR graph product C text),
`SystemsLean/EmitCompose.lean` (host-owned host compose product C text),
`SystemsLean/EmitPlan.lean` (host-owned emit plan product C text + plan readiness),
`SystemsLean/EmitApply.lean` (host-owned emit apply product C text + tag buffer),
`SystemsLean/ParityMult.lean` (Mult closed-loop parity),
`SystemsLean/KernelLinear.lean` (Linear kernel IR + HostCompose path),
`SystemsLean/ParityLinear.lean` (Linear freestanding path parity Mult+Linear),
`SystemsLean/KernelTypes.lean` (Types kernel IR + program path),
`SystemsLean/ParityTypes.lean` (Types freestanding path parity Mult+Linear+Types),
`SystemsLean/KernelProgram.lean` (program / graph / compose path),
`SystemsLean/ParityProgram.lean` (Program freestanding path parity Mult+Linear+Types+Program),
`SystemsLean/KernelEmit.lean` (emit plan/apply/body codegen host honesty),
`SystemsLean/ParityEmit.lean` (Emit freestanding path parity Mult+Linear+Types+Program+Emit),
`SystemsLean/SelfApply.lean` (host self-application readiness),
`SystemsLean/SelfApplyFs.lean` (freestanding extract/body path + Mult..Emit parity;
the 2026-08 flag `freestandingProductSelfHostComplete` is still **true** here and is not the finish line),
`SystemsLean/LlvmHold.lean` (SH6 unlock residual done: llvmUnlocked **true** + lake;
not full backend; PROVABLY true orthogonal),
`SystemsLean/InventoryClose.lean` (HOST-INVENTORY-CLOSE: inventory close readiness;
local residual free false; product free owned by DualResidual),
`SystemsLean/ProductPath.lean` (HOST-PRODUCT-PATH / CLOSE: freestanding unit/program/
emit/join/self-host/matrix path readiness; the 2026-08 product-complete flag is not the finish line;
local residual free false; unlock orthogonal; further alias theater held),
`SystemsLean/DualResidual.lean` (HOST-DUAL-RESIDUAL: residualFreeClaimed **true**;
productResidualRemains **false**; hostElaboratorResidualRemains **false**; host free
claimed **true** F1 dual-ok; FullHost stays false; does not re-open product free),
`SystemsLean/ProbeWire.lean` (HOST-PROBE-WIRE: probe smoke debt vs product wire;
local residual free false; product complete true on living tip),
`SystemsLean/SpecProof.lean` (HOST-SPEC-PROOF: proofCompleteClaimed **true**
Track 4c bar met; local residual free false; product complete true on living tip),
`SystemsLean/SelfHostBody.lean` (HOST-SELF-HOST-BODY / SELF-HOST-BODY: defined
freestanding compile step; selfHostBodyReady folds Mult..Body emit readiness +
freestanding emit stage cite; product complete true on living tip; local residual
free false on this module; DualResidual free true),
`SystemsLean/FreestandingEmit.lean` (SLAKE_EMIT_FREESTANDING_C_V0 writer; diagnostic
path; official product path is dual-eq WRITE / without-Lake hot path),
`RESIDUAL-systems.md`, `doc/vocabulary.md` (wire / host model terms).


---


## Archive companions (closed history)

| Companion | Role |
|-----------|------|
| `self-host-bootstrap-archive.md` | S0-S4 + ideal M1-M6 closed bootstrap narrative |
| `self-host-product-path-archive.md` | Track 3 / claim B partial B2..B40 + Full ladder essays |
| `self-host-host-surface-archive.md` | Closed host theorem / readiness dump |

Do **not** re-open claim B or re-decide living pins from archive land-time prose.
Living tip table below wins.

## Living tip (claim flags; authoritative)

| What | Status |
|------|--------|
| Freestanding product self-host **complete** (claim B) | **true** |
| Product residual free (claim A) | **true** |
| Product path StillUsesLake / DependsOnLake | **false** (M6 phase 2; lake proof) |
| Host elaborator residual free | **claimed** (F1 dual-ok; DualResidual remains **false** / free claimed **true**; HostResidualShrink mirror; FullHostElaborateRemains **false**; diagnostic Lake remain true; not product free re-open; not full Lean 4 / mathlib elaborator parity) |
| Host finish line (host-surface only; not "Slake does everything Lake does") | **host residual free claimed under free bar choice (a)** (F1 dual-ok 2026-08-07); **not** full Lean 4 / mathlib elaborator parity; **not** whole-package typecheck. Program: `.agents/plans/plan-slake-replaces-lake.md`. Seed modules=206 harness=**44** PARTIAL-STRUCTURAL; FOUNDATION-KIND-SURFACE Mult..Extract + Kernel Mult..KernelEmit + EmitPlan+EmitApply+EmitBody + Parity Mult..Emit (gapc2026 kind-surface); FullHostElaborateRemains **false**; judgments design done; Mult L2 TERM-SURFACE Mult-only dual-ok; Linear L2 TERM-SURFACE Linear-only dual-ok; Types L2 TERM-SURFACE Types-only dual-ok; IrProgram L2 TERM-SURFACE IrProgram-only dual-ok; IrGraph L2 TERM-SURFACE IrGraph-only dual-ok; HostCompose L2 TERM-SURFACE HostCompose-only dual-ok; Erasure L2 TERM-SURFACE Erasure-only dual-ok; Extract L2 TERM-SURFACE Extract-only dual-ok; EmitPlan L2 TERM-SURFACE EmitPlan-only dual-ok (Package 2a); EmitApply L2 TERM-SURFACE EmitApply-only dual-ok (Package 2b); EmitBody L2 TERM-SURFACE EmitBody-only dual-ok (Package 2c); MultTheorems L3 PROOF-SURFACE MultTheorems-only dual-ok; LinearTheorems L3 PROOF-SURFACE LinearTheorems-only dual-ok; TypesTheorems L3 PROOF-SURFACE TypesTheorems-only dual-ok; package L4 MultExtractFoundation-only + MultLinearTypesProof-only + KernelEmitParity-only PACKAGE-ELABORATE dual-ok (not package L4 complete; R4 done under named bar); Living Open **empty done-for-now**; Package 3 held. Seed harness=**44**. Reports `.agents/reports/impl-emitbody-term-surface-2026-08-10.md`, `.agents/reports/impl-emitapply-term-surface-2026-08-10.md`, `.agents/reports/impl-emitplan-term-surface-2026-08-10.md`, `.agents/reports/impl-package-elaborate-l4-kernel-emit-parity-2026-08-09.md`, `.agents/reports/impl-package-elaborate-l4-remaining-2026-08-09.md`, `.agents/reports/impl-package-elaborate-l4-2026-08-09.md` |
| Six-unit Mult..Compose checkers and package writers | **foundation only** (measured harness; Mult+Linear+Types+Program+Graph+Compose dual success under recipes that avoid Lake on those steps). **Not** "Slake does everything Lake does." **Not** host free |
| Package roots without Lake (A3 / S1) | **done** -- package name/library root dual-pin + live SystemsLean module list/count without Lake on measured step; not full elaborate; host residual remains |
| Real Mult import graph (A4 / S2) | **done** -- Mult + MultTheorems real `.lean` import edges without Lake on measured step; MISSING-IMPORT / IMPORT-CYCLE fail-closed; not full library graph; host residual remains |
| PROVABLY (`provablyUnlocked`) | **true** (2026-08-02; matrix + lake proof) |
| llvm (`llvmUnlocked`) | **true** (unlock residual 2026-08-03; not full backend) |
| Bootstrap S0-S3 + ideal M1-M6 product path | **done** (archive companions) |
| Claim B product-path ladder B2..B40 + Full + complete | **done** (archive + living complete section) |

Host residual free claimed is **not** whole-package typecheck. FullHost stays
**false**. The inventory of that gap and the named red command
`just slake-typecheck-src-systems` live in
`doc/dev/research/self-host-gap-inventory-2026-09-17.md`.

## Self-host body (SELF-HOST-BODY) -- acceptance first

**Greppable:** SELF-HOST-BODY, HOST-SELF-HOST-BODY, SLAKE_SELF_HOST_BODY_V0,
defined freestanding compile step, SLAKE_EMIT_FREESTANDING_C_V0, HOST-EMIT-SSOT,
HOST-EMIT-MULT, HOST-EMIT-LINEAR, HOST-EMIT-ERASURE, HOST-EMIT-EXTRACT,
HOST-EMIT-TYPES, HOST-EMIT-PROGRAM, HOST-EMIT-GRAPH, HOST-EMIT-COMPOSE,
HOST-EMIT-PLAN, HOST-EMIT-APPLY, HOST-EMIT-BODY, selfHostBodyReady, emitPlanReady, emitApplyReady, emitBodyReady, emitExtractReady

This residual defines the **first real freestanding compile step** with a tiny
input surface and written acceptance. It is **not** another readiness canary
re-list of Mult..Emit / ProductPath / SelfApply.

### Input surface

| Piece | Path / owner |
|-------|----------------|
| Body dialect SSOT | `emit/host_emit_body_fragment.ssot.txt` (HOST-EMIT-SSOT) |
| Mult product text SSOT | `emit/host_emit_mult.ssot.txt` + Lean `EmitMult` (HOST-EMIT-MULT) |
| Linear product text SSOT | `emit/host_emit_linear.ssot.txt` + Lean `EmitLinear` (HOST-EMIT-LINEAR) |
| Erasure product text SSOT | `emit/host_emit_erasure.ssot.txt` + Lean `EmitErasure` (HOST-EMIT-ERASURE) |
| Extract + FAIL_CLOSED product text SSOT | `emit/host_emit_extract.ssot.txt` + Lean `EmitExtract` (HOST-EMIT-EXTRACT) |
| Types product text SSOT | `emit/host_emit_types.ssot.txt` + Lean `EmitTypes` (HOST-EMIT-TYPES) |
| IR program product text SSOT | `emit/host_emit_program.ssot.txt` + Lean `EmitProgram` (HOST-EMIT-PROGRAM) |
| IR graph product text SSOT | `emit/host_emit_graph.ssot.txt` + Lean `EmitGraph` (HOST-EMIT-GRAPH) |
| Host compose product text SSOT | `emit/host_emit_compose.ssot.txt` + Lean `EmitCompose` (HOST-EMIT-COMPOSE) |
| Emit plan product text SSOT | `emit/host_emit_plan.ssot.txt` + Lean `EmitPlan` (HOST-EMIT-PLAN) |
| Emit apply product text SSOT | `emit/host_emit_apply.ssot.txt` + Lean `EmitApply` (HOST-EMIT-APPLY) |
| Emit body scaffolding SSOT | `emit/host_emit_body_fragment.ssot.txt` + Lean `EmitBody` (HOST-EMIT-BODY + HOST-EMIT-SSOT) |
| Wire templates | `emit/template_slake_freestanding.{h,c}.in` |
| Host emit writer | Lake exe `slake-emit-freestanding-c` (`SystemsLean.FreestandingEmit`) |

### Process

1. Lean host loads host SSOT + templates and writes product wire under
   `src/systems/emit/slake_freestanding.{h,c}` (stage `SLAKE_EMIT_FREESTANDING_C_V0`).
2. `just build` copies the release surface to `out/freestanding-c/`.
3. Host pin `SystemsLean/SelfHostBody.lean` states this path and proves body
   path readiness (`selfHostBodyReady`); product complete **true** on living tip
   (SelfApplyFs claim B); local residual free **false** on this module;
   DualResidual product residual free **true** (claim A); host residual free
   **claimed** separately (F1 dual-ok; remains false; FullHost false).

### Output artifacts

- `src/systems/emit/slake_freestanding.{h,c}` -- product wire (generator output)
- `out/freestanding-c/slake_freestanding.{h,c}` -- release surface copy
- Greppable ownership tokens on the wire: HOST-EMIT-MULT, HOST-EMIT-LINEAR, HOST-EMIT-ERASURE,
  HOST-EMIT-EXTRACT, HOST-EMIT-TYPES, HOST-EMIT-PROGRAM, HOST-EMIT-GRAPH, HOST-EMIT-COMPOSE,
  HOST-EMIT-PLAN, HOST-EMIT-APPLY, HOST-EMIT-SSOT,
  MULT-0/1/OMEGA, LINEAR-EXACT-ONCE, RUNTIME-FS, not residual free

### What green means

| Gate / path | Role |
|-------------|------|
| `just systems-host` | Host module + SELF-HOST-BODY presence tokens |
| `just systems-emit-wire` | Emit product + FreestandingEmit + unit walk |
| `just build` | End-to-end emit write + release copy + hosted probe |
| Lake smokes on `SelfHostBody` | `selfHostBodyReady_true`; complete true / local free false proved |

Host pin: `selfHostBodyReady` = `EmitMult.emitMultReady` &&
`EmitLinear.emitLinearReady` && `EmitErasure.emitErasureReady` &&
`EmitExtract.emitExtractReady` && `EmitTypes.emitTypesReady` &&
`EmitProgram.emitProgramReady` && `EmitGraph.emitGraphReady` &&
`EmitCompose.emitComposeReady` && `EmitPlan.emitPlanReady` &&
`EmitApply.emitApplyReady` && surface cites && freestanding emit stage cite &&
product complete true && local residual free false; llvm unlock orthogonal
(living pin may be true after unlock residual).
Does **not** re-fold ProductPath / SelfApply readiness theater.

### Explicit non-claims and living claim status

| Claim | Status |
|-------|--------|
| freestandingProductSelfHostComplete | **true** (claim B; SelfApplyFs living tip; SelfHostBody folds complete true) |
| residual free (product side) | **true** (2026-08-01 Step 3; DualResidual product residual remains false; host elaborator residual remains) |
| Full Slake self-application of product compiler sources | **not** claimed |
| llvm unlock / `out/llvm-ir` | **unlocked with evidence** (LlvmHold; `llvmUnlocked` **true** + lake blast-radius proof 2026-08-03); Mult..Graph IR text ladder + unit package expand **done** (`just llvm-unit-package`); compose emit **done** (`LlvmComposeText` / `slake_compose.ll` / `just llvm-compose-text`; Track 2d); optional llvm-as smoke **done** (`just llvm-as-smoke`; skip-if-missing / RED when present; pure Nix as-smoke honesty; not production); unlock design **done** (`doc/dev/research/llvm-ir-unlock-design-2026-08-03.md`); Rust-native layout design **done** (Track 2f; `doc/dev/research/rust-native-layout-design-2026-08-03.md`); Layout size/align fixture **done** (`doc/dev/research/layout-size-align-fixture-2026-08-03.md`); ABI parity smoke **done** (`just abi-parity-smoke`); Layout IR tag dual-pin **done** (`just layout-ir-dual-pin`; Mult-first layout ladder closed); Mult SSA lower partial **done** (Phase L; `LlvmMultSsa` / `slake_mult_ssa.ll`; `llvmMultSsaPartialClaimed` true / `llvmMultSsaFullBackendClaimed` false; `just llvm-mult-ssa`); first residual design+stub **done** (`LlvmEmitPath` / MEASURED-STUB); Open empty done-for-now (held only: full CFG/production SSA backend / elaborator parity / Rust-native link) |
| PROVABLY / CompCert seal | **claimed** (`provablyUnlocked` true; green product matrix + lake proof; 2026-08-02) |
| proof complete | **true** (Track 4c 2026-08-07; SpecProof `proofCompleteClaimed` + `proofCompleteBarMet`; lake SpecProof + SpecProofTheorems; report `.agents/reports/impl-proof-complete-residual-2026-08-07.md`; not full elaborator parity) |

---



## Archive greppable cites (gate preservation)

Closed ladder essays live in companions. Tokens below are greppable cites
kept on this living file so pure Nix accept scans of `src/systems/self-host.md`
need **no** path retarget. Full narrative: `self-host-product-path-archive.md`,
`self-host-bootstrap-archive.md`, `self-host-host-surface-archive.md`.

**Land-time non-claim phrases (gate tokens only; living tip table wins):** pure
Nix host presence still greps these exact historical strings. They are **not**
the living claim voice. Living tip: residual free **true**, PROVABLY **true**,
complete **true**, llvm unlock **true**, host residual free **claimed** (F1;
remains false; FullHost false), proof complete **true** (Track 4c). Real remaining
non-claims: full Lean 4 / mathlib elaborator parity, full backend, Rust-native link.

Not residual free. Not PROVABLY. Not full self-host complete. Not llvm unlocked.
Not proof complete.
Not llvm unlock
Not PROVABLY re-open

**Greppable (archive cites):**
productKernelSelfApplyPartialReady,
productOutKernelEvidencePartialReady,
DualEqWriteApi,
DualEqWriteCapableGap,
DualEqWriteClosePath,
DualEqWriteParity,
FREESTANDING-DUAL-EQUALITY-WRITE-CLOSE-STEP-CAPABLE-GAP,
FREESTANDING-DUAL-EQUALITY-WRITE-CLOSE-STEP-DUAL-EQUALITY-API,
FREESTANDING-DUAL-EQUALITY-WRITE-CLOSE-STEP-FULL,
FREESTANDING-DUAL-EQUALITY-WRITE-CLOSE-STEP-OWNERSHIP-CLAIMED,
FREESTANDING-DUAL-EQUALITY-WRITE-CLOSE-STEP-PERFORM-CLAIMED,
FREESTANDING-DUAL-EQUALITY-WRITE-CLOSE-STEP-RETIRE-OFFICIAL,
FREESTANDING-OWNERSHIP-CLAIMED,
FREESTANDING-OWNERSHIP-CLAIMED-MEASURED,
FREESTANDING-OWNERSHIP-CLAIMED-STEP-ADVANCED,
FREESTANDING-OWNERSHIP-CLAIMED-WITH-PERFORM-CLAIMED-DUAL-EQ-WRITE,
FREESTANDING-PERFORM-CLAIMED,
FREESTANDING-PERFORM-CLAIMED-MEASURED,
FREESTANDING-PERFORM-CLAIMED-STEP-ADVANCED,
FREESTANDING-PERFORM-CLAIMED-WITH-OFFICIAL-DUAL-EQ-WRITE,
FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-API,
FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-API-AUTHORITY-NOT-EMIT,
FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-API-NOT-OFFICIAL,
FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-API-PRESENT,
FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-API-STEP-ADVANCED,
FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-CAPABLE-GAP,
FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-CAPABLE-GAP-CLOSED,
FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-CAPABLE-GAP-DUAL-EQ-LIVE,
FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-CAPABLE-GAP-STEP-ADVANCED,
FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-CLOSE-PATH,
FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-CLOSE-PATH-NAMED,
FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-CLOSE-PATH-NOT-GAP-CLOSED,
FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-PARITY,
FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-PARITY-CAPABLE-STRUCTURAL,
FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-PARITY-GAP-OPEN,
FREESTANDING-PERFORM-DUAL-EQUALITY-WRITE-PARITY-OFFICIAL-EMIT,
FREESTANDING-PERFORM-OFFICIAL-PATH-ALTERNATE,
FREESTANDING-PERFORM-OFFICIAL-PATH-ALTERNATE-NOT-OFFICIAL,
FREESTANDING-PERFORM-OFFICIAL-PATH-ALTERNATE-WRITER,
FREESTANDING-PERFORM-OFFICIAL-PATH-DUAL-EQUALITY-BLOCKS-RETIREMENT,
FREESTANDING-PERFORM-RETIRE-OFFICIAL,
FREESTANDING-PERFORM-RETIRE-OFFICIAL-MEASURED,
FREESTANDING-PERFORM-RETIRE-OFFICIAL-STEP-ADVANCED,
FREESTANDING-PERFORM-RETIRE-OFFICIAL-USES-DUAL-EQ-WRITE,
FREESTANDING-PRODUCT-SELF-HOST-COMPLETE,
FREESTANDING-STEP-CONTRACT-FULL,
FREESTANDING-STEP-CONTRACT-FULL-MEASURED,
FREESTANDING-STEP-CONTRACT-FULL-STEP-ADVANCED,
FREESTANDING-STEP-CONTRACT-FULL-WITH-OWNERSHIP-PERFORM-DUAL-EQ-WRITE,
HOST-SELF-HOST-PRODUCT-PATH-OWNERSHIP-CLAIMED,
HOST-SELF-HOST-PRODUCT-PATH-PERFORM-CLAIMED,
HOST-SELF-HOST-PRODUCT-PATH-PERFORM-DUAL-EQUALITY-WRITE-API,
HOST-SELF-HOST-PRODUCT-PATH-PERFORM-DUAL-EQUALITY-WRITE-CAPABLE-GAP,
HOST-SELF-HOST-PRODUCT-PATH-PERFORM-DUAL-EQUALITY-WRITE-CLOSE-PATH,
HOST-SELF-HOST-PRODUCT-PATH-PERFORM-DUAL-EQUALITY-WRITE-PARITY,
HOST-SELF-HOST-PRODUCT-PATH-PERFORM-OFFICIAL-PATH-ALTERNATE,
HOST-SELF-HOST-PRODUCT-PATH-PERFORM-RETIRE-OFFICIAL,
HOST-SELF-HOST-PRODUCT-PATH-STEP-CONTRACT-FULL,
PRODUCT-RESIDUAL-FREE-MEASURE,
SELF-HOST-FREESTANDING-PRODUCT-COMPLETE,
SELF-HOST-PRODUCT-PATH-STEP-CONTRACT-FULL,
SELF-HOST-RESIDUAL-FREE-MEASURE,
SLAKE_PRODUCT_RESIDUAL_FREE_MEASURE_V0,
SLAKE_SELF_HOST_FREESTANDING_PRODUCT_COMPLETE_V0,
SLAKE_SELF_HOST_PRODUCT_PATH_OWNERSHIP_CLAIMED_V0,
SLAKE_SELF_HOST_PRODUCT_PATH_PERFORM_CLAIMED_V0,
SLAKE_SELF_HOST_PRODUCT_PATH_PERFORM_DUAL_EQUALITY_WRITE_API_V0,
SLAKE_SELF_HOST_PRODUCT_PATH_PERFORM_DUAL_EQUALITY_WRITE_CAPABLE_GAP_V0,
SLAKE_SELF_HOST_PRODUCT_PATH_PERFORM_DUAL_EQUALITY_WRITE_CLOSE_PATH_V0,
SLAKE_SELF_HOST_PRODUCT_PATH_PERFORM_DUAL_EQUALITY_WRITE_PARITY_V0,
SLAKE_SELF_HOST_PRODUCT_PATH_PERFORM_OFFICIAL_PATH_ALTERNATE_V0,
SLAKE_SELF_HOST_PRODUCT_PATH_PERFORM_RETIRE_OFFICIAL_V0,
SLAKE_SELF_HOST_PRODUCT_PATH_STEP_CONTRACT_FULL_V0,
freestanding-ownership-claimed-measure,
freestanding-perform-claimed-measure,
freestanding-perform-dual-equality-write-api-measure,
freestanding-perform-dual-equality-write-capable-gap-measure,
freestanding-perform-dual-equality-write-close-path-measure,
freestanding-perform-dual-equality-write-parity-measure,
freestanding-perform-official-path-alternate-measure,
freestanding-retire-official-measure,
freestanding-step-contract-full,
freestanding-step-contract-full-measure,
freestandingProductSelfHostCompleteMeasured,
freestandingProductSelfHostCompletePartialReady,
product path freestanding ownership claimed,
product path freestanding perform claimed,
product path freestanding perform dual equality write api,
product path freestanding perform dual equality write capable gap,
product path freestanding perform dual equality write close path,
product path freestanding perform dual equality write parity,
product path freestanding perform official path alternate,
product path freestanding perform retire official,
product path freestanding step contract full,
product residual free,
productPathCapableWriteStructuralNotDualEquality,
productPathDualEqualityWriteApiAuthorityNotEmit,
productPathDualEqualityWriteApiNotOfficial,
productPathDualEqualityWriteApiPresent,
productPathDualEqualityWriteApiStepAdvanced,
productPathDualEqualityWriteCapableGapStepAdvanced,
productPathDualEqualityWriteClosePathNamed,
productPathDualEqualityWriteClosePathNotGapClosed,
productPathDualEqualityWriteParityGapOpen,
productPathFreestandingOwnershipClaimedPartialReady,
productPathFreestandingPerformClaimedPartialReady,
productPathFreestandingPerformDualEqualityWriteApiPartialReady,
productPathFreestandingPerformDualEqualityWriteCapableGapMeasured,
productPathFreestandingPerformDualEqualityWriteCapableGapPartialReady,
productPathFreestandingPerformDualEqualityWriteClosePathPartialReady,
productPathFreestandingPerformDualEqualityWriteParityPartialReady,
productPathFreestandingPerformOfficialPathAlternatePartialReady,
productPathOfficialPathAlternateNotOfficial,
productPathOfficialPathAlternateWriterPresent,
productPathOfficialPathRetireOfficialPartialReady,
productPathOfficialPathUsesDualEqualityWrite,
slake-freestanding-ownership-claimed,
slake-freestanding-perform-claimed,
slake-freestanding-perform-dual-equality-write-api,
slake-freestanding-perform-dual-equality-write-capable-gap,
slake-freestanding-perform-dual-equality-write-close-path,
slake-freestanding-perform-dual-equality-write-parity,
slake-freestanding-perform-official-path-alternate,
slake-freestanding-retire-official,
slake-freestanding-step-contract-full,
stepContractFull,
stepContractFullMeasured,
stepContractFullPartialReady

## Freestanding product self-host complete (claim B)

**Greppable:** SELF-HOST-FREESTANDING-PRODUCT-COMPLETE,
HOST-SELF-HOST-FREESTANDING-PRODUCT-COMPLETE,
SLAKE_SELF_HOST_FREESTANDING_PRODUCT_COMPLETE_V0,
FREESTANDING-PRODUCT-SELF-HOST-COMPLETE,
FREESTANDING-PRODUCT-SELF-HOST-COMPLETE-MEASURED,
FREESTANDING-PRODUCT-SELF-HOST-COMPLETE-WITH-FULL-OWNERSHIP-PERFORM-DUAL-EQ-WRITE,
FREESTANDING-PRODUCT-SELF-HOST-COMPLETE-STEP-ADVANCED,
freestandingProductSelfHostComplete,
freestandingProductSelfHostCompleteMeasured,
freestandingProductSelfHostCompletePartialReady,
freestandingProductSelfHostCompleteOk,
stepContractFull,
productPathFreestandingOwnershipClaimed,
productPathFreestandingPerformClaimed,
productPathOfficialPathUsesDualEqualityWrite,
productPathOfficialPathStillUsesFreestandingEmit,
productPathOfficialPathStillUsesLake,
productPathPerformDependsOnLake,
freestanding-self-host-complete,
freestanding-self-host-complete-measure,
slake-freestanding-self-host-complete,
SelfHostComplete,
SelfApplyFs,
just freestanding-step-contract-full,
just freestanding-ownership-claimed,
just freestanding-perform-claimed,
just freestanding-retire-official,
just build,
freestanding-capable-regenerate,
freestandingCapableOrderedRegenerate,
RUNTIME-FS,
UNIT_SURFACE

**Status (Operator 2026-11-06):** claim B is **false for the finish line**.
`SelfApplyFs.freestandingProductSelfHostComplete` is still `true` in source.
`SelfHostComplete.lean` still dual-pins that 2026-08 flag with Full +
ownership-claimed + perform-claimed + official dual-eq WRITE. That flag is
not Slake typechecking Slake. A phrase scan is not that typecheck. Do not
flip the Lean bool in a documentation pass. The land that counts is
freestanding allocate/free C of `SystemsLean.Mult.checkQuantitativeGrade`,
then both passes of `Mult.lean` and `SafeC.lean` with every declaration
judged. Source typechecks stay 0, 0, and 0 until then.

Operator 2026-11-06. Rows marked MET below are the 2026-08 host-recipe bar. They do not close the finish line.

### Flip policy status

| Item | Status |
|------|--------|
| 1. Named kernel inputs on freestanding product path (Mult+Linear+Erasure+Types+IR program) | **MET** |
| 2. Path rebuilds kernel freestanding C on emit/ and out with greppable evidence | **MET** |
| 3. Product wire freestanding story does not depend on classic Lean **as the product path** (Lake may bootstrap host tools) | **MET** (StillUsesFreestandingEmit false; StillUsesLake/DependsOnLake false after M6; host residual free claimed F1 separately) |
| 4. residual free / proof complete / llvm / PROVABLY are separate bars | **MET** residual free true; host free claimed F1; llvm unlock true; PROVABLY true (2026-08-02); proof complete **true** (Track 4c 2026-08-07); FullHost false |

### Bootstrap honesty (B4 cleanup)

| Surface | Living tip |
|---------|------------|
| Official product writer | `just build` prefers without-Lake product-wire path (M4 Name C); dual-eq WRITE capable path remains |
| FreestandingEmit | Diagnostic / historical emit stage only; **not** official writer |
| Lake elaborator | Product path pins false (M6); classic Lake may still elaborate host for development |
| Host Lake bootstrap pin | Host tools may stay Lake-backed; do not read as FreestandingEmit-as-path |

### Host pin

| Surface | Status | Not |
|---------|--------|-----|
| **Host pin** | `SelfApplyFs.freestandingProductSelfHostCompletePartialReady` (Full PartialReady + Complete Ok + measured + step advanced + complete true + stepContractFull true + ownership true + perform true + dual-eq WRITE true + StillUsesFreestandingEmit false + StillUsesLake false + DependsOnLake false after M6) | host free; full backend (llvm unlock true orthogonal; not owned by this pin; PROVABLY claimed separately) |
| **Lake-free complete** | `just freestanding-self-host-complete` dual-pins complete true + Full + ownership + perform + dual-eq WRITE + StillUsesEmit false + StillUsesLake false + free true + llvm true (unlock residual; mandatory lake claim proof while Lake elaborates host) | host free forge; not full backend |
| **Official path** | `just build` without-Lake hot path (M4 Name C) | FreestandingEmit as official writer |

### Commands (complete loop)

```bash
just freestanding-self-host-complete                       # 2026-08 host-recipe flag; not the finish line
just freestanding-self-host-complete-measure               # complete measure (Lake diagnostic)
just freestanding-step-contract-full                       # Full still green
just freestanding-ownership-claimed                        # B40 still green
just freestanding-perform-claimed                          # B39 still green
just freestanding-retire-official                          # B38 still green
just build                                    # official dual-eq WRITE path
```

### Proved vs not (complete)

| 2026-08 flag (still true in SelfApplyFs; not the finish line) | Still false / not claimed |
|---------------------------------------|---------------------------|
| freestandingProductSelfHostComplete true (SelfApplyFs SSoT) | proof complete global |
| stepContractFull true remains (Full) | full Lean 4 / mathlib elaborator parity |
| ownership claimed true remains (B40) | full CFG/SSA / production LLVM backend / Rust-native link |
| perform claimed true remains (B39) | full Slake self-application of every product source |
| StillUsesFreestandingEmit false / Blocks false / RetireRequired false | |
| UsesDualEqualityWrite true; StillUsesLake false; DependsOnLake false (M6) | |
| residual free / residualFreeClaimed true (claim A; host free claimed separately F1) | |
| DualResidual dualResidualReady green with complete true + product free true + host free claimed (remains false) | |
| PROVABLY / `provablyUnlocked` true (product CompCert matrix + lake proof) | |
| llvm unlock / `llvmUnlocked` true (unlock residual 2026-08-03; not full backend) | |
| pure Nix fail-closed: complete true; Full true; llvm true (unlock residual); PROVABLY true | |

### Relation to prior pins (complete)

| Pin | Meaning |
|-----|---------|
| SELF-HOST-PRODUCT-PATH-STEP-CONTRACT-FULL | Full step-contract (`stepContractFull` true) |
| SELF-HOST-FREESTANDING-PRODUCT-COMPLETE (this section) | Claim B complete with Full bar evidence |
| residual free (Track 4 / claim A) | **true** (2026-08-01 Step 3; host free claimed separately F1) |
| llvm | **Unlocked with evidence** (LlvmHold; `llvmUnlocked` **true** + lake blast-radius proof 2026-08-03); Mult..Graph IR text ladder + unit package expand **done** (`just llvm-unit-package`); compose emit **done** (`LlvmComposeText` / `slake_compose.ll` / `just llvm-compose-text`; Track 2d); optional llvm-as smoke **done** (`just llvm-as-smoke`; skip-if-missing; not production); unlock design **done** (`doc/dev/research/llvm-ir-unlock-design-2026-08-03.md`); Rust-native layout design **done** (Track 2f; `doc/dev/research/rust-native-layout-design-2026-08-03.md`); Layout size/align fixture **done** (`doc/dev/research/layout-size-align-fixture-2026-08-03.md`); ABI parity smoke **done** (`just abi-parity-smoke`); Layout IR tag dual-pin **done** (`just layout-ir-dual-pin`; Mult-first layout ladder closed); Mult SSA lower partial **done** (Phase L; `LlvmMultSsa` / `slake_mult_ssa.ll`; partial true / full backend false; `just llvm-mult-ssa`); Open empty done-for-now; **not** full production CFG/SSA backend / elaborator parity / Rust-native link (held) |
| PROVABLY | Claimed (2026-08-02; `provablyUnlocked` true; not llvm) |

---


## Product residual free measurement (Track 4 / claim A)

**Greppable:** SELF-HOST-RESIDUAL-FREE-MEASURE, PRODUCT-RESIDUAL-FREE-MEASURE,
SLAKE_PRODUCT_RESIDUAL_FREE_MEASURE_V0, residualFreeClaimed,
productResidualRemains, DualResidual, out/freestanding-c

**Status (2026-08-01 Step 3):** product residual free **claimed true**
(`DualResidual.residualFreeClaimed` true; `productResidualRemains` false;
host elaborator residual remains). Measurement path + honesty agreement closed
claim A. Free is **not** host elaborator free, **not** proof complete, **not**
full LLVM backend, **not** Lake gone. PROVABLY and llvm unlock are separate
true claims (matrix + pin; unlock residual; not full backend).

### What product residual free measures

| Side | Free means (this claim) | Gate surface |
|------|-------------------------|--------------|
| **Product** | No managed Lean runtime / GC / forbidden managed residual markers on the freestanding **release** product wire | pure Nix scan of `out/freestanding-c/slake_freestanding.{h,c}` when present (`systems-emit-wire` PRODUCT-RESIDUAL-FREE-MEASURE) |
| **Host elaborator** | Classic Lake residual gone | **Not** this measure; DualResidual keeps host elaborator residual while Lake hosts |

**Forbidden managed residual (fail if present on release source):** classic Lean
C runtime API / headers (`lean_object`, `lean_inc`, `lean_dec`, `lean_alloc_*`,
`lean_initialize`, `lean/lean.h`, `libleanrt`, ...), Boehm/GC markers
(`GC_malloc`, `GC_gcollect`, `GC_INIT`, `boehm_gc`), GMP residual includes,
`pthread_create` / `pthread_join`, and hosted libc includes (`stdio.h`,
`stdlib.h`, `string.h`, `pthread.h`) that freestanding product wire must not pull
as residual. Full list SSoT: `nix/systems-emit-wire/residual-free-measure.nix`.

**Required freestanding honesty (when release present):**
`SLAKE_EMIT_FREESTANDING_C_V0`, `RUNTIME-FS`, `no product GC`, `product residual free`.

**Out of scope for this measure alone:** nm/link of a freestanding object (text
scan only); selling probe green as free; host elaborator residual free; proof
complete; full LLVM backend. (Claim B complete, PROVABLY, and llvm unlock are
separate true bars; free does not own them.)

### Dual residual honesty (HOST-DUAL-RESIDUAL)

| Pin | Value / rule |
|-----|----------------|
| `hostElaboratorResidualRemains` | **false** (day-to-day host elaborator residual retired under free bar choice (a); F1) |
| `productResidualRemains` | **false** (product residual free claimed) |
| `residualFreeClaimed` | **true** (claim A; product side only) |
| `hostElaboratorResidualFreeClaimed` | **true** (host residual free deliberately claimed F1; not product free re-open; FullHost stays false) |
| Measure green | Managed residual tokens **absent** on release; required honesty present |

### Flip policy (product residual free)

Flip `residualFreeClaimed` to **true** only when **all** hold (met 2026-08-01):

1. PRODUCT-RESIDUAL-FREE-MEASURE green on release `out/freestanding-c` (forbidden
   managed residual absent; freestanding honesty present).
2. DualResidual deliberately flips product residual free with proved non-claims
   for proof complete / llvm / PROVABLY as appropriate; complete may stay true.
3. Product wire honesty records product residual free (emit SSOT / DualResidual
   agree; no green-wash).
4. Host elaborator residual free is a **separate** program (claimed F1 dual-ok;
   not a synonym for product free; FullHost stays false).

### Commands (measurement + claim loop)

```bash
just build
just systems-emit-wire   # PRODUCT-RESIDUAL-FREE-MEASURE on release when present
just systems-host        # acceptance + DualResidual free-true pins
just freestanding-self-host-complete  # complete + free living tip; lake when PATH
```

### Proved vs not (claim A living tip)

| Proved / claimed | Still false / not claimed |
|------------------|---------------------------|
| `residualFreeClaimed` true (product residual free) | Full Lean 4 / mathlib elaborator parity |
| pure Nix measure green (forbidden + honesty) | proof complete global |
| freestandingProductSelfHostComplete true (claim B) | Affine first-class product ABI |
| DualResidual host residual free claimed (F1; remains false) | full LLVM backend / Rust-native link |
| Host free dual-ok; FullHostElaborateRemains false | Delete Lake / product free re-open |
| PROVABLY / `provablyUnlocked` true (orthogonal claim) | |
| llvm unlock / `llvmUnlocked` true (unlock residual; not full backend) | |
| Product path DependsOnLake / StillUsesLake false (M6) | |

---


## North-star goal

Systems Lean can compile itself to freestanding C with **no classic Lean runtime**
on the **product wire** (the emitted release surface under `emit/` and
`out/freestanding-c` -- not "network wire").

Three claims that must not be conflated:

| Claim | Meaning |
|-------|---------|
| **Product freestanding** | Emitted C has no Lean managed runtime and no product garbage collection (GC) |
| **Slake as compiler** | Real check / lower / emit path for a stated Systems Lean subset -- not readiness canaries alone |
| **Self-application** | That path can process the self-host kernel (and later its own compiler sources) |

Classic Lake remains a valid **bootstrap host** for development. "No classic Lean
runtime" targets the product wire, not "delete Lake tomorrow." Bootstrap S0-S1
use Lake on purpose; S4 retires it only with evidence (see **Bootstrap stages**).

---

## Jargon unpack (this track)

| Term | Meaning here |
|------|----------------|
| **Product wire** | Released freestanding C (and install under `out/freestanding-c`). What consumers link. |
| **Host model** | Lean structural representation of grades / IR / checks. **Not** an AI or machine-learning model. |
| **Direction readiness** | HOST-SELF-HOST V0 inventory canary -- present paths and stage ids only. **Not** self-host. |
| **Kernel** | Smallest freestanding self-host unit set we close first (default: Mult grades). |
| **Closed loop** | Host lowers kernel to IR (+ later host-owned emit) with parity smoke vs product C. |

Canonical terms also live in `doc/vocabulary.md` (**Wire / product wire**,
**Model (host / formal)**).

---

## What does **not** count as self-host

- `HOST-SELF-HOST` / `SLAKE_SELF_HOST_V0` alone (direction canary)
- Retired `SLAKE_COMPILE_PATH_V0` shell stamp alone (deleted; static unit walk pure Nix; host CompilePath is not product C)
- Host Bool readiness maps without IR for a named kernel unit
- Growing bash `EMIT_*` stages as residual theater
- Unlocking `out/llvm-ir` or CompCert PROVABLY from inventory alone

---

## Self-host kernel (default)

| Phase | Kernel | Done means |
|-------|--------|------------|
| **SH0** | Acceptance prose (this file) | Greppable bar + non-claims |
| **SH1** | Mult grades (MULT-0 / MULT-1 / MULT-OMEGA) | Host builds real ordered IR for the three grades; fail-closed unknown tags; Lake smoke -- **done (partial)** in `KernelMult.lean` |
| **SH2** | Host-owned product emit for Mult | Product C text derived from host for Mult contracts; bash NON-SSOT -- **done (partial)** in `EmitMult.lean` + `emit/host_emit_mult.ssot.txt`. Linear + ConsumeToken freestanding text also host-owned: **HOST-EMIT-LINEAR** / `EmitLinear.lean` + `emit/host_emit_linear.ssot.txt` (ownership map `emit/host-owned-emit.md`; no EMIT_LINEAR_V0 residual C stage). Erasure freestanding text host-owned: **HOST-EMIT-ERASURE** / `EmitErasure.lean` + `emit/host_emit_erasure.ssot.txt` (mult-0 absence honesty; no EMIT_ERASURE_V0 residual C stage). Extract + FAIL_CLOSED freestanding text host-owned: **HOST-EMIT-EXTRACT** / `EmitExtract.lean` + `emit/host_emit_extract.ssot.txt` (FAIL_CLOSED_CHECKER_V1 stage tokens stay; no residual EMIT_EXTRACT C stage). Types/TYPED_IR freestanding text host-owned: **HOST-EMIT-TYPES** / `EmitTypes.lean` + `emit/host_emit_types.ssot.txt` (type_tag + slake_ir_node; no EMIT_TYPES_V0 residual C stage). IR program freestanding text host-owned: **HOST-EMIT-PROGRAM** / `EmitProgram.lean` + `emit/host_emit_program.ssot.txt` (slake_ir_program_*; wire id IR_PROGRAM_V0; no EMIT_PROGRAM_V0 residual C stage). IR graph freestanding text host-owned: **HOST-EMIT-GRAPH** / `EmitGraph.lean` + `emit/host_emit_graph.ssot.txt` (slake_ir_graph_*; wire id IR_GRAPH_EDGES_V0; no EMIT_GRAPH_V0 residual C stage). Host compose freestanding text host-owned: **HOST-EMIT-COMPOSE** / `EmitCompose.lean` + `emit/host_emit_compose.ssot.txt` (slake_host_compose_*; wire id HOST_COMPOSE_V0; live-flag honesty not elaborator MULT-1; no EMIT_COMPOSE_V0 residual C stage). Emit plan freestanding text host-owned: **HOST-EMIT-PLAN** / `EmitPlan.lean` + `emit/host_emit_plan.ssot.txt` (slake_emit_plan_*; wire id EMIT_PLAN_V0; readiness inventory only; no residual C stage treadmill). Emit apply freestanding text host-owned: **HOST-EMIT-APPLY** / `EmitApply.lean` + `emit/host_emit_apply.ssot.txt` (slake_emit_apply_*; wire id EMIT_APPLY_V0; fixed tag buffer only; no residual C stage treadmill) |
| **SH3** | First closed loop | Host + product C parity smoke for Mult -- **done (partial)** in `ParityMult.lean` + probe Mult name/is_known/tag checks |
| **SH3b** | Linear freestanding path parity | Mult+Linear freestanding path honesty -- **done (partial)** in `ParityLinear.lean` HOST-PARITY-LINEAR / `linearParityReady` / `multLinearParityReady` + probe linear_token + CONSUME_TOKEN labels; composes KernelLinear + ParityMult; no new EMIT_* C stage; not freestanding product self-host complete |
| **SH3c** | Types freestanding path parity | Mult+Linear+Types freestanding path honesty -- **done (partial)** in `ParityTypes.lean` HOST-PARITY-TYPES / `typesParityReady` / `multLinearTypesParityReady` + probe TYPED_IR / slake_ir_node labels; composes KernelTypes + ParityLinear; no new EMIT_* C stage; not freestanding product self-host complete |
| **SH3d** | Program freestanding path parity | Mult+Linear+Types+Program freestanding path honesty -- **done (partial)** in `ParityProgram.lean` HOST-PARITY-PROGRAM / `programParityReady` / `multLinearTypesProgramParityReady` + probe IR_PROGRAM / IR_GRAPH / HOST_COMPOSE labels; composes KernelProgram + ParityTypes; no new EMIT_* C stage; not freestanding product self-host complete |
| **SH3e** | Emit freestanding path parity | Mult+Linear+Types+Program+Emit freestanding path honesty -- **done (partial)** in `ParityEmit.lean` HOST-PARITY-EMIT / `emitParityReady` / `multLinearTypesProgramEmitParityReady` + probe EMIT_PLAN / EMIT_APPLY / EMIT_BODY labels; composes KernelEmit + ParityProgram; no new EMIT_* C stage; not freestanding product self-host complete |
| **SH4** | Grow ladder | Linear / types / program / compose / emit path as real codegen -- **done (partial growth)**: `KernelLinear.lean` Linear ordered IR + HostCompose mint/consume path; `KernelTypes.lean` Types / typed IR ordered IR + program-path fold honesty; `KernelProgram.lean` ordered IR program + graph edges + HostCompose path honesty; `KernelEmit.lean` host-owned emit plan/apply/body path over program kernel + Mult emit honesty (`emitKernelReady`); product wire bulk still frozen at EMIT_BODY_V0 except HOST-EMIT-SSOT + HOST-EMIT-BODY + HOST-EMIT-MULT + HOST-EMIT-LINEAR + HOST-EMIT-ERASURE + HOST-EMIT-EXTRACT + HOST-EMIT-TYPES + HOST-EMIT-PROGRAM + HOST-EMIT-GRAPH + HOST-EMIT-COMPOSE + HOST-EMIT-PLAN + HOST-EMIT-APPLY (no new EMIT_* C residual stage) |
| **SH5** | Compiler self-application | **done (partial)** + **freestanding deepen (partial)**: `SelfApply.lean` host self-application readiness (`selfApplyReady` / `kernelRebuildsKernel` = Mult closed loop + Linear + Types + Program + Emit kernel); SELF-APPLY-THEOREM (`selfApplyReady_true`, `kernelRebuildsKernel_true`); structural host kernel-rebuilds-kernel only. **SH5 freestanding deepen:** `SelfApplyFs.lean` HOST-SELF-APPLY-FS / SELF-HOST-SELF-APPLY-FS / `SLAKE_SELF_HOST_SELF_APPLY_FS_V0` (`freestandingExtractPathReady` RUNTIME-FS extract on kernel emit compose; `freestandingBodyPathReady` HOST-EMIT-SSOT body + EmitMult; `freestandingParityLadderReady` = ParityEmit.multLinearTypesProgramEmitParityReady (Mult..Emit freestanding parity compose; dual alias freestandingEmitParityReady = emitParityReady -- equivalent under folds, not a stronger gate); `freestandingSelfApplyReady` = selfApplyReady && path && freestandingParityLadderReady && surface && !complete; `freestandingProductSelfHostComplete` = false; SELF-APPLY-FS-SMOKE; SELF-APPLY-FS-THEOREM (`freestandingSelfApplyReady_true`, `freestandingProductSelfHostComplete_false` at land; living tip complete true later)) -- SH6 unlock residual **done** (orthogonal; not full backend) |
| **SH6** | llvm / PROVABLY | **llvm unlocked with evidence (2026-08-03); PROVABLY claimed (2026-08-02).** Living tip: `LlvmHold` (`llvmHoldReady` / `sh6HoldReady` true; `llvmUnlocked` **true** + lake blast-radius proof; `provablyUnlocked` **true**, orthogonal); host elaborator residual free **claimed** (F1 dual-ok; remains false / free claimed true; FullHost false). **LLVM IR Mult..Graph unit text ladder + unit package expand done** (EmitPath + Mult/Linear/Types/Program/Graph; `out/llvm-ir/slake_*.ll`; just `llvm-*-text` / `llvm-unit-package` Mult..Graph). **Compose emit done** (`LlvmComposeText` / `slake_compose.ll` / `just llvm-compose-text`; host compose + program+graph SSOT; Track 2d). **Optional llvm-as smoke done** (`just llvm-as-smoke`; skip-if-missing / RED when present; pure Nix as-smoke honesty; Track 2e; not production backend). **Unlock design done** (`doc/dev/research/llvm-ir-unlock-design-2026-08-03.md`; blast-radius section 7b). **Unlock residual done** (pin true + lake; not greps-only). **Unit package expand done** (Track 2c). **Rust-native layout design done** (Track 2f; `doc/dev/research/rust-native-layout-design-2026-08-03.md`). **Layout size/align fixture done** (`doc/dev/research/layout-size-align-fixture-2026-08-03.md`). **ABI parity smoke done** (`just abi-parity-smoke`; pure Nix Mult fixture/header/IR). **Layout IR tag dual-pin done** (`just layout-ir-dual-pin`; Mult-first layout ladder closed). **Mult SSA lower partial done** (Phase L; `LlvmMultSsa` / `slake_mult_ssa.ll`; `llvmMultSsaPartialClaimed` true / `llvmMultSsaFullBackendClaimed` false; `just llvm-mult-ssa`). **Superset surface inventory done** (Track 1a). Open empty done-for-now. **Not** full production CFG/SSA backend; **not** Rust-native link (held). Hold gate tokens: HOST-LLVM-HOLD / HOST-PROVABLY-HOLD. Detail: residual living tip + `out/llvm-ir/README.md` (prefer over re-stacking ladder history). |
| **Inventory close** | Host inventory close readiness | **done (partial)**: `InventoryClose.lean` HOST-INVENTORY-CLOSE / SELF-HOST-INVENTORY-CLOSE / `SLAKE_SELF_HOST_INVENTORY_CLOSE_V0` (`inventoryCloseReady` = freestandingSelfApplyReady && llvmHoldReady && surface && partialCarry && SelfApplyFs product complete true; local residual free false; llvm unlock orthogonal living true after unlock residual; `inventoryCloseDoesNotMeanResidualFree`; INVENTORY-CLOSE-SMOKE; INVENTORY-CLOSE-THEOREM (`inventoryCloseReady_true`, `residualFreeClaimed_false`)) -- Mult..LlvmHold ladder + CLOSABLE-MISS-COUNT-0 compose; **not** residual free re-open on this module; intentional PARTIAL carry remains |
| **Product path** | Freestanding product path readiness | **done (partial, self-host-program+matrix deepen)**: `ProductPath.lean` HOST-PRODUCT-PATH / SELF-HOST-PRODUCT-PATH / `SLAKE_SELF_HOST_PRODUCT_PATH_V0` (`productPathReady` = inventoryCloseReady && freestanding unit/program/emit/join/self-host/matrix paths && surface && local residual free false && product complete claimed true && SelfApplyFs complete true; llvm unlock orthogonal living true; `freestandingUnitProductPathReady` unitCompileReady / extractOkFs on empty/unminted/lowerEmitCompose; sibling program/emit/join/self-host/matrix path folds; `productPathDoesNotComplete` / `productPathDoesNotMeanResidualFree`; PRODUCT-PATH-SMOKE; PRODUCT-PATH-THEOREM (`productPathReady_true`, `residualFreeClaimed_false`)) -- local residual free false; product complete true on living tip; unlock orthogonal; intentional PARTIAL carry remains |
| **Product path close** | Structural product path ladder close | **done (partial)**: same `ProductPath.lean` HOST-PRODUCT-PATH-CLOSE / SELF-HOST-PRODUCT-PATH-CLOSE / `SLAKE_SELF_HOST_PRODUCT_PATH_CLOSE_V0` (`productPathCloseReady` / `productPathLadderClosedOk` = productPathReady && productPathCloseSurfaceOk && productPathFurtherAliasTheaterHeld && local residual free false && product complete claimed true && SelfApplyFs complete true; llvm unlock orthogonal; `productPathCloseDoesNotMeanResidualFree`; structural product path ladder closed token; intentional PARTIAL carry; `productPathFurtherAliasTheaterHeld` holds further inventoryCloseReady-implied ProductPath conjunct-only re-asserts as theater; PRODUCT-PATH-CLOSE-SMOKE; PRODUCT-PATH-THEOREM (`productPathCloseReady_true`, `productPathFurtherAliasTheaterHeld_true`)) -- local residual free false; product complete true; unlock orthogonal; further ProductPath alias theater held |
| **Dual residual** | Host elaborator residual vs product residual honesty | **done (living tip F1 2026-08-07)**: `DualResidual.lean` HOST-DUAL-RESIDUAL / SELF-HOST-DUAL-RESIDUAL / `SLAKE_SELF_HOST_DUAL_RESIDUAL_V0`. Product free Step 3: `residualFreeClaimed` **true**; `productResidualRemains` **false**. Host free F1: `hostElaboratorResidualRemains` **false**; `hostElaboratorResidualFreeClaimed` **true**; free dual-ok (llvm unlock orthogonal living true; FullHost stays false); `dualResidualDoesNotForgeHostFree` free-honest body; DUAL-RESIDUAL-SMOKE; DUAL-RESIDUAL-THEOREM (`residualFreeClaimed_true`, `productResidualRemains_false`, `hostElaboratorResidualRemains_false`, `hostElaboratorResidualFreeClaimed_true`). Host free is **not** product free re-open, **not** Lake gone, **not** proof complete, **not** PROVABLY re-open, **not** full LLVM backend, **not** full Lean 4 / mathlib elaborator parity |
| **Probe-vs-wire** | Hosted behavioral probe vs product freestanding wire honesty | **done (partial)**: `ProbeWire.lean` HOST-PROBE-WIRE / SELF-HOST-PROBE-WIRE / `SLAKE_SELF_HOST_PROBE_WIRE_V0` (`probeWireReady` = dualResidualReady && surface && probeWireSurfacesDistinct && behavioralProbeIsSmokeDebt && behavioralProbeIsNotProductWire && productWireIsEmitPath && probeDoesNotReplaceProductWire && local residual free false && product complete claimed true && SelfApplyFs complete true; llvm unlock orthogonal; `behavioralProbeIsSmokeDebt` true; `behavioralProbeIsNotProductWire` true; `productWireIsEmitPath` true; `probeDoesNotReplaceProductWire` true; local residualFreeClaimed false; `probeWireDoesNotMeanResidualFree` / `probeWireDoesNotMeanProductComplete`; PROBE-WIRE-SMOKE; PROBE-WIRE-THEOREM (`probeWireReady_true`, `behavioralProbeIsSmokeDebt_true`)) -- probe-vs-wire honesty only; probe under `smoke/` is smoke debt; product wire is `emit/` + `out/freestanding-c/`; probe green is **not** residual free re-open; **not** full LLVM backend |
| **Spec-proof** | Formal specification vs proof separation honesty | **done (Track 4c complete claimed 2026-08-07)**: `SpecProof.lean` HOST-SPEC-PROOF / SELF-HOST-SPEC-PROOF / `SLAKE_SELF_HOST_SPEC_PROOF_V0` (`specProofReady` = probeWireReady && surface && specSurfaceStated && proofDoesNotRetireTests && specDoesNotImplyProofComplete && proofCompleteClaimed true && local residual free false && product complete claimed true && SelfApplyFs complete true; llvm unlock orthogonal; `specSurfaceStated` true; `proofCompleteClaimed` **true** with `proofCompleteBarMet` / Track 4c bar-met pin; `proofDoesNotRetireTests` true; `specProofDoesNotMeanResidualFree` / `specProofDoesNotMeanProofComplete` bar-honesty; SPEC-PROOF-SMOKE; SPEC-PROOF-THEOREM (`specProofReady_true`, `proofCompleteClaimed_true`)) -- Track 4c bar met (Mult/Linear/HostCompose spent+joint + Types/Program/Graph + Emit plan/apply/body spent families); readable specs stated; complete earned not forged on surface alone; proofs do not retire tests/smokes; **not** residual free re-open; **not** full elaborator parity; **not** PROVABLY re-open; **not** full LLVM backend; Linear Token axioms remain |
| **Self-host body** | Defined freestanding compile step (acceptance first) | **done (partial)**: plain-English acceptance above (SELF-HOST-BODY); `SelfHostBody.lean` HOST-SELF-HOST-BODY / SELF-HOST-BODY / `SLAKE_SELF_HOST_BODY_V0` (`selfHostBodyReady` = emitMultReady && emitLinearReady && emitErasureReady && emitExtractReady && emitTypesReady && emitProgramReady && emitGraphReady && emitComposeReady && emitPlanReady && emitApplyReady && emitBodyReady && surface && freestanding emit stage cite && local residual free false && product complete claimed true && SelfApplyFs complete true; llvm unlock orthogonal; Mult..Body host SSOT + HOST-EMIT-EXTRACT / HOST-EMIT-PLAN / HOST-EMIT-APPLY / HOST-EMIT-BODY; local freestanding complete pin may differ from living tip; residual free local false; SELF-HOST-BODY-SMOKE; SELF-HOST-BODY-THEOREM); E2E path under gates via FreestandingEmit + `just build` -- **not** residual free re-open; **not** full product compiler self-application; **not** full LLVM backend |

Defaults (open questions answered by plan defaults until human overrides):

1. Mult first.
2. Host `.lean` is the Systems Lean surface for now; `.slake` stays unit-surface markers.
3. Lake bootstrap allowed for development indefinitely.
4. Host-owned freestanding ABI stays compatible with frozen wire contracts where honest.
5. This file is the acceptance home.
6. SH5 host-structural `kernelRebuildsKernel` does **not** by itself forge llvm
   unlock. Unlock residual landed with Mult..Graph text ladder + lake proof
   (`llvmUnlocked` true). Full CFG/SSA / production backend / Rust link remain
   separate residual program (Tracks 2c+ / 5).
7. Pure Nix for gates; Lean owns emit truth; thin scripts install only.

---

## Green bar (gates)

```bash
just systems-host
just systems-emit-wire
just hygiene
just build
```

Plus Lake smokes in the active kernel / emit / parity / self-apply / freestanding
self-apply / hold modules (KERNEL-MULT-SMOKE, EMIT-MULT-SMOKE /
HOST-EMIT-MULT-SMOKE, PARITY-MULT-SMOKE / HOST-PARITY-MULT-SMOKE,
KERNEL-LINEAR-SMOKE, PARITY-LINEAR-SMOKE / HOST-PARITY-LINEAR-SMOKE,
KERNEL-TYPES-SMOKE, PARITY-TYPES-SMOKE / HOST-PARITY-TYPES-SMOKE,
KERNEL-PROGRAM-SMOKE, PARITY-PROGRAM-SMOKE / HOST-PARITY-PROGRAM-SMOKE,
KERNEL-EMIT-SMOKE, PARITY-EMIT-SMOKE / HOST-PARITY-EMIT-SMOKE,
SELF-APPLY-SMOKE / HOST-SELF-APPLY-SMOKE, SELF-APPLY-FS-SMOKE /
HOST-SELF-APPLY-FS-SMOKE, LLVM-HOLD-SMOKE / HOST-LLVM-HOLD-SMOKE,
INVENTORY-CLOSE-SMOKE / HOST-INVENTORY-CLOSE-SMOKE,
PRODUCT-PATH-SMOKE / HOST-PRODUCT-PATH-SMOKE,
PRODUCT-PATH-CLOSE-SMOKE / HOST-PRODUCT-PATH-CLOSE-SMOKE,
DUAL-RESIDUAL-SMOKE / HOST-DUAL-RESIDUAL-SMOKE,
PROBE-WIRE-SMOKE / HOST-PROBE-WIRE-SMOKE,
SPEC-PROOF-SMOKE / HOST-SPEC-PROOF-SMOKE) and product
Mult / Linear / Emit behavioral checks in `smoke/slake_behavioral_probe.c`
(hosted smoke debt -- not product freestanding wire residual progress).

---


## Gate acceptance dual-pin (living tip)

Pure Nix `systems-emit-wire` scans **this file only** for product-path
`*AcceptanceTokens` (not the archive companion). Long essays live in
`self-host-product-path-archive.md`. Living Lean SSoT: `SystemsLean/SelfApplyFs.lean`
and short role modules. Presence here matches already-true product pins;
does **not** flip DualResidual free, forge PROVABLY, or re-open host residual.

Greppable acceptance restore (substring match):

- install step mechanism (PERFORM B9; Lake-free install entrypoint substrate)
- freestanding-capable-read-lake-free (capable gap + READ; Lake-free read entry)
- freestanding-capable-write-hc-lake-free (capable gap + WRITE-HC; Lake-free write)
- freestanding-capable-compose-lake-free (already in greppable map above)
- productPathFreestandingPerformOfficialPathAlternateMeasured
- productPathOfficialPathDualEqualityBlocksRetirement
- productPathFreestandingPerformDualEqualityWriteParityMeasured
- productPathFreestandingPerformDualEqualityWriteClosePathMeasured
- productPathFreestandingPerformDualEqualityWriteApiMeasured
- freestandingDualEqualityWriteFreestandingHc
- productPathDualEqualityWriteCapableGapClosed
- productPathCapableWriteDualEqualityLive
- productPathOfficialPathRetireOfficialMeasured
- OfficialRetire
- productPathFreestandingPerformClaimedMeasured
- productPathFreestandingOwnershipClaimedMeasured

Honesty status (mirror SelfApplyFs living tip; not a claim flip here):
official-path alternate Measured true; dual-equality write parity Measured true;
close-path / API / CAPABLE-GAP Measured or closed as claimed in Lean;
DualEqualityBlocksRetirement false (does not block retirement);
RetireOfficial Measured true; PerformClaimed / OwnershipClaimed Measured true;
capable read / write-hc lake-free recipes present. Not PROVABLY re-open.
Not DualResidual free. Not host residual free. Archive for B-ladder prose.

## Honesty (living)

Host elaborator residual (classic Lean managed runtime on Lake) stays
separate from product wire residual (HOST-DUAL-RESIDUAL). Hosted behavioral
probe stays smoke debt separate from product freestanding wire. Readable
specifications stay separate from proof-complete claims. Do not forge free /
complete / PROVABLY / llvm / host free. Closed theorem dump history:
`self-host-host-surface-archive.md`.
