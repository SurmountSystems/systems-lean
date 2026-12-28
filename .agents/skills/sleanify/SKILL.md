---
name: sleanify
description: >-
  Use when characterizing Lean, Systems Lean, or Slake artifacts with a neural
  path plus a fail-closed Cons, SafeC, and UbClass symbolic check. Trigger on
  sleanify, reproduce by rules, the sleanify observation list (layout, aliasing,
  whether behavior is undefined, side channel surface), a SafeC or Slake rewrite
  of a real C, C++, Rust crate, ELF, system call slice, or beastdb leaf, or when
  Holy Lean, SafeC, and Lean Machine must stay distinct. Do NOT treat this skill
  as a shipped product. Do NOT mash Holy Lean, SafeC, and Lean Machine into one
  module. Do NOT claim occupancy 50 or systemsLeanReadyForUse.
license: Unlicense
---

# sleanify (north-star contract, not shipped)

Load this skill for the sleanify operator loop. This file is the contract later
agents load. It is not a shipped product. Phase 0 done is not this north star.
Do not say Slake already typechecks Slake. Do not say freestanding product
self-host is complete.

## What sleanify is

sleanify has no specification number. It is the operator loop that ingests a
real implementation, writes rules, runs Cons, reconciles deltas, and aims at a
`SafeC` or Slake rewrite. Cite
`/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md` Clause 6.4 items 28,
52, 84, and 90. Do not paste a second encoding of that spec.

The loop has two sides. They are not one mashed module.

1. **Neural characterization.** A neural path proposes a characterization of a
   real artifact. It does not prove consistency. It does not pass Cons, SafeC,
   or UbClass.
2. **Symbolic check.** Cons, SafeC, and UbClass are the fail-closed checks.
   A missing result is fail, not pass.

## Spec citations (path plus clause numbers only)

Read the named items. Quote a short phrase if needed. Do not rewrite the spec
as a new numbered encoding.

| Item | Why this skill cites it |
|------|-------------------------|
| Clause 6.4 item 28 | No specification number. Not a shipped skill pack. Operator loop: ingest, write rules, run Cons, reconcile deltas, emit a SafeC or Slake rewrite. North star is not a phase 0 done condition. Lean Machine is 0013, not a SafeC module. |
| Clause 6.4 item 52 | Observation list: layout, aliasing, whether behavior is undefined, side channel surface. That list is not a shipped skill pack. |
| Clause 6.4 item 84 | A proof sticker is not success. Neural path proposes a characterization. Symbolic path is Cons, SafeC, and UbClass. Destination is a project-discovered agent skill, not shipped. North star is not a phase 0 done condition. |
| Clause 6.4 item 90 | Holy Lean, SafeC, and Lean Machine MUST NOT be mashed into one module. `/sleanify` is not a shipped skill. |

Related names that stay distinct: Cons is Clause 3.33. UbClass is Clause 3.53.
SafeC is the family of Safe judgments in specification 0002. Holy Lean and Lean
Machine live in `/home/hunter/Projects/surmount/specs/0013_Lean_Machine.md`.
Do not mash those three into one module or one skill section that pretends they
are the same artifact.

## Three named checks (keep distinct)

| Check | Role | Not the same as |
|-------|------|-----------------|
| **Cons** | Conservative / consistency layer. A clash of constructors that cannot both hold is False. When Cons is wired, a clash fails the build. Cons is not completeness. | Not SafeC. Not UbClass. Not Holy Lean. Not Lean Machine. |
| **SafeC** | Family of Safe judgments (`SafeMem`, `SafeThr`, `SafeLayout`, `SafeKernel`, `SafeCompCert`, and the rest specification 0002 names). Facebook SafeC wrappers are not 0002 SafeC. grok-oss is not SafeC. | Not Cons. Not UbClass. Not Holy Lean. Not Lean Machine. |
| **UbClass** | Named class of language behavior the source leaves undefined, leaves to the implementation, or gets silently wrong. Maps stay correspondence until an isomorphism gate holds. Listing classes is not that theorem. | Not Cons. Not SafeC. Not Holy Lean. Not Lean Machine. |

A rewrite that ignores `SafeCt`, UbClass, `UniqueBlock`, and loans is not the
rewrite this skill is for. Cons together with UbClass does not imply constant
time. Not constant time is not a `SafeCt` on switch.

## Held-false (must stay false)

Name these as false in every sleanify status. Do not flip them.

| Name | Required value |
|------|----------------|
| occupancy | **49**. Do not claim 50. |
| `systemsLeanReadyForUse` | **false** |
| sleanify shipped | **false**. This skill is the contract and north star. It is not a shipped product. |
| sleanify works | **false**. Requiring Cons, SafeC, and UbClass on a named artifact is not the sleanify operator loop. Do not flip. |
| `slakeOwnsPackageTypecheck` | **false**. Do not flip. |
| FullHost | **false**. Do not flip. |
| mill 70 | **false**. Mills 55 through 69 stay built. Do not mill 70. |

HostKernel.lean stays closed at 779 lines. `SystemsLean.Cons.skillSurface.shipped`
and `SystemsLean.UbClass.skillSurface.shipped` stay false.
`SystemsLean.Cons.skillSurface.works` and
`SystemsLean.UbClass.skillSurface.works` stay false.
`SystemsLean.SafeC.sleanifyShipped` and `SystemsLean.SafeC.sleanifyWorks`
stay false. `SafeC.destCVerificationHolds` true does not flip them.

## Named real artifact

The living dest emit this skill names is
`src/systems/emit/slake_freestanding.c`. That path is
`SystemsLean.SafeC.freestandingEmitPath`. `SystemsLean.Cons.namedRealArtifactPath`
and `SystemsLean.UbClass.namedRealArtifactPath` are that SafeC definition, not
a duplicated local string. Cons imports `SystemsLean.SafeC` and
`SystemsLean.UbClass`. UbClass imports `SystemsLean.SafeC`. UbClass does not
import Cons. Reverse import is a cycle. Targeted `lake build SystemsLean.Cons`
fails if `Cons.lean`, `SafeC.lean`, or `UbClass.lean` is absent. That is how
missing Cons is fail-closed. Targeted `lake build SystemsLean.UbClass` fails
if `SafeC.lean` is absent. Missing Cons is not fail-closed by UbClass
importing Cons. `UbClass.consOnNamedArtifact` is the Cons-independent hook:
the named dest emit equals `SafeC.freestandingEmitPath`. It does not compare
local Cons-path strings. Cons instantiates that hook against Cons definitions.
Those imports are not a mash of Holy Lean, SafeC, and Lean Machine. A toy
substitute is not this artifact.

Cons (Clause 3.33), SafeC, and UbClass (Clause 3.53) are all required on
that artifact. `namedRealArtifact` records the three `CheckResult` fields.
Missing Cons, missing SafeC, or missing UbClass on that record is fail.
`namedArtifactWireIsSleanify` stays false. A pass on that triple is not
sleanify shipped and is not sleanify works.

Also prove the artifact file exists before treating the wire as present:

```
test -f src/systems/emit/slake_freestanding.c
```

If that path is missing, the named-artifact wire is **fail**.

## Fail-closed

A missing Cons result, a missing SafeC result, or a missing UbClass result is
**fail**, not pass. Do not invent a green check from silence.

These are not the emit and not a pass:

- a comment
- a `sorry`
- a stamp
- a phrase scan
- host C that contains `lean_inc`

A proof sticker is not success. A markdown note is not evidence unless a named
Lean run passed. Quote the command and the stdout, or say not sampled.

## Dest C analysis and verification loop (not shipped)

This skill names an end-to-end dest C loop against
`src/systems/emit/slake_freestanding.c`. Dest C is read-only. Do not rewrite
dest C. Naming this loop is not sleanify shipped and is not sleanify works.
A later lake quote on surmount-2 is still required. This skill wave does not
run lake. `shipped` and `works` stay false until Lean plus this skill plus
that lake quote are all present.

Do not mash Holy Lean, SafeC, and Lean Machine. Dest C verification lives on
`SystemsLean.SafeC` so LLVM and Phase0 can import it. SafeC does not import
Cons or UbClass (`safeCImportsCons` false, `safeCImportsUbClass` false).
`llvmAndPhase0MayImportSafeC` is true because those imports stay false.
LLVM and Phase0 are not required to import SafeC this turn.

Cite `/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md` Clause 6.4
items 28, 52, 84, 90 and Clauses 3.33, 3.53. Do not paste a second encoding.

### Steps

1. Prove dest C and the Lean surface files exist. Quote `test -f` and the
   exit. If any path is missing, the loop is fail.

```
test -f src/systems/emit/slake_freestanding.c
test -f src/systems/SystemsLean/Cons.lean
test -f src/systems/SystemsLean/UbClass.lean
test -f src/systems/SystemsLean/SafeC.lean
test -f src/systems/SystemsLean/SafeCJudgment.lean
```

2. Read dest C. Do not edit dest C. Sample the bump names:
   `slake_from_lean_alloc`, `slake_from_lean_free`,
   `slake_from_lean_pair_alloc`, `slake_from_lean_pair_free_left`,
   `slake_from_lean_pair_free_right`, `slake_from_lean_residualFreeClaimed`
   (returns 1), `slake_from_lean_productSelfHostCompleteClaimed` (returns 1),
   and `slake_from_lean_arena[4096]`. Bump free nulls the handle. Failed
   alloc returns 0. Dest C has no `lean_inc`. Dest C grep UniqueBlock had no
   hits. Those bump names are not `SafeC.freestandingAllocName`
   (`slake_linear_cell_alloc`) and not `SafeC.freestandingFreeName`
   (`slake_linear_cell_free`). Item 84 delta.

3. Record sampled facts on the Cons, UbClass, SafeC, and SafeCJudgment Lean
   surface. Zero `sorry` on those four files. A `sorry` is fail. A comment
   is not a record.

4. Own dest C verification on SafeC. `SafeC.destCVerificationHolds` is the
   verification Bool. Theorem `dest_c_verification_holds` is `rfl`. Theorems
   `dest_c_verification_is_not_sleanify_works` and
   `dest_c_verification_is_not_sleanify_shipped` keep `sleanifyWorks` and
   `sleanifyShipped` false. `destCAnalysisRewritesDestC` stays false.
   Cons aliases `destCVerificationHolds` from SafeC.
   `Cons.safeCOnNamedArtifact` and `UbClass.safeCOnNamedArtifact` both key
   `destCVerificationHolds`. That is not a SafeC proof of dest C.

5. Keep UNIT_SURFACE on Cons.lean and UbClass.lean. Leftover 53 requires
   dedicated header lines for exact `Not freestanding emit`,
   `not freestanding C`, and `RUNTIME-FS`. Those files are host Lean. They
   are not the emit. SafeC.lean and SafeCJudgment.lean stay SKELETON. Do not
   convert those dest modules to UNIT_SURFACE on a skill wave.

6. LLVM and Phase0 may import `SystemsLean.SafeC`. They must not be forced
   to import Cons or UbClass. Owning dest C verification on SafeC.lean is
   so LLVM and Phase0 can import it. `llvmAndPhase0MayImportSafeC` true is
   not a claim that a lake of LLVM or Phase0 imported SafeC this turn.

7. Quote a later lake of `SystemsLean.SafeC` (and Cons, UbClass) on
   surmount-2. This skill does not run that lake. Until that quote exists,
   `shipped` and `works` stay false.

### Dest C bump names this skill names (read-only)

| Dest C symbol | SafeC decl | Not |
|---------------|------------|-----|
| `slake_from_lean_alloc` | `destCBumpAllocName` | Not `freestandingAllocName` (`slake_linear_cell_alloc`). Not UniqueBlock alloc. |
| `slake_from_lean_free` | `destCBumpFreeName` | Not `freestandingFreeName` (`slake_linear_cell_free`). Nulls the handle. Not UniqueBlock free. |
| `slake_from_lean_pair_alloc` | `destCBumpPairAllocName` | Not `freestandingPairAllocName`. |
| `slake_from_lean_pair_free_left` | `destCBumpPairFreeLeftName` | Not `freestandingPairFreeLeftName`. |
| `slake_from_lean_pair_free_right` | `destCBumpPairFreeRightName` | Not `freestandingPairFreeRightName`. |
| `slake_from_lean_residualFreeClaimed` | `destCResidualFreeClaimedName` | Returns 1. Not SafeMem. Not UniqueBlock. Not residual-free-measure.nix. |
| `slake_from_lean_productSelfHostCompleteClaimed` | `destCProductSelfHostCompleteClaimedName` | Returns 1. Not `systemsLeanReadyForUse`. |

### What this loop is not

- not a dest C rewrite (`destCAnalysisRewritesDestC` false)
- not UniqueBlock free
- not SafeMem
- not `systemsLeanReadyForUse`
- not sleanify shipped
- not sleanify works
- not a mash of Holy Lean, SafeC, and Lean Machine
- not a lake pass quoted this skill wave
- not a `sorry`

## How an agent uses this skill

### Neural characterization

**Input.** A real artifact: C, C++, a Rust crate, an ELF, a system call slice,
or a beastdb leaf. Do not characterize a toy substitute as if it were that
artifact.

**Observe (item 52 list).** Layout. Aliasing. Whether behavior is undefined.
Side channel surface. That list is not a shipped skill pack.

**Output.** A proposed characterization and proposed rules. Record the artifact
path, what was observed, and what was not observed. This output is a proposal.
It is not Cons. It is not SafeC. It is not UbClass. It is not a shipped rewrite.

**Do not claim.** sleanify shipped. Phase 0 done. occupancy 50.
`systemsLeanReadyForUse`. Slake already typechecks Slake. Freestanding product
self-host complete. Cons plus UbClass implies constant time. Holy Lean, SafeC,
and Lean Machine are one module. An isomorphism before the identity condition
holds.

### Fail if a named module file is missing

Before any symbolic record, prove the three files exist. Quote `test -f` and
the exit. If any path is missing, the symbolic check is **fail**. Do not invent
pass from silence.

```
test -f src/systems/SystemsLean/Cons.lean
test -f src/systems/SystemsLean/SafeC.lean
test -f src/systems/SystemsLean/UbClass.lean
test -f src/systems/SystemsLean/SafeCJudgment.lean
test -f src/systems/emit/slake_freestanding.c
```

Those paths are relative to the Systems Lean tree root
`/home/hunter/Projects/ai/iso`. Cons imports `SystemsLean.SafeC` and
`SystemsLean.UbClass`. UbClass imports `SystemsLean.SafeC`. UbClass does
not import Cons. Reverse import is a cycle. `namedRealArtifactPath` in
both modules is `SafeC.freestandingEmitPath`. Cons does not own SafeC.
UbClass does not own SafeC. UbClass does not own Cons. SafeC does not
import Cons or UbClass. A file read with no
`import SystemsLean.SafeC` in Cons.lean or UbClass.lean is fail. A file
read of `import SystemsLean.Cons` in UbClass.lean is fail (cycle). A file
read of `import SystemsLean.Cons` or `import SystemsLean.UbClass` in
SafeC.lean is fail. Lake of
`SystemsLean.Cons` must fail if `Cons.lean`, `SafeC.lean`, or `UbClass.lean`
is absent. Lake of `SystemsLean.UbClass` must fail if `SafeC.lean` is
absent. Missing Cons is fail via the Cons lake target, not via UbClass
importing Cons. That lake is not sleanify shipped and is not sleanify
works. This skill wave does not run lake.

### Product surface the skill names (host Lean, not shipped)

sleanify is not shipped. These decls are the host surface an agent names when
this skill is loaded. Naming them is not an end-to-end loop on a real artifact.
Do not mash Holy Lean, SafeC, and Lean Machine into one module.

#### Cons (`src/systems/SystemsLean/Cons.lean`, namespace `SystemsLean.Cons`)

Cons is Clause 3.33 of
`/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md`. A clash of
constructors that cannot both hold is False. Cons is not completeness. This
module is not SafeC and not UbClass (`consIsSafeC`, `consIsUbClass`). It
imports `SystemsLean.SafeC` and `SystemsLean.UbClass` so targeted lake fails
if those files are absent. Missing Cons is fail via this lake target, not
via UbClass importing Cons. Instantiates `UbClass.consOnNamedArtifact`
against `consOnNamedArtifact` on the named dest emit. Import is not mash.

UNIT_SURFACE emit-wire honesty on this file: leftover 53 requires dedicated
header lines for the exact substring `Not freestanding emit` (preferred)
and `not freestanding C` with lowercase n. `Not freestanding C` with
capital N does not match `unitSurfaceNotEmitAny` in
`nix/systems-emit-wire/unit-walk.nix`. After that substring is present,
`unitSurfaceRequiredAny` still requires one IR contract id from that list.
This module uses `RUNTIME-FS` on its own header line. Module and
namespace names stay. Do not add Cons.lean to an allowlist. Do not weaken
`nix/systems-emit-wire/residual-free-measure.nix`. A phrase in this skill
is not that header.

| Decl | What it is | What it is not |
|------|------------|----------------|
| `skillSurface` | Skill-facing record: module name `SystemsLean.Cons`, skill path `.agents/skills/sleanify/SKILL.md`, `shipped` false, `works` false, `missingAnyOfThreeIsFail` true, `namedArtifactPath` `src/systems/emit/slake_freestanding.c` | Not a shipped compiler. Not SafeC. Not UbClass. |
| `CheckResult` | `pass`, `fail`, or `missing` | `missing` is not pass (`isPass` maps it to false) |
| `Triple` | Three fields: `cons`, `safeC`, `ubClass`, each a `CheckResult` | Not one mashed check |
| `isPassTriple` | True only when all three fields are `pass` | Missing Cons, missing SafeC, or missing UbClass fails the triple |
| `unwired` | All three fields `missing` | Silence is not pass |
| `namedRealArtifact` / `sleanifyTriple` | Cons, SafeC, and UbClass required on `SafeC.freestandingEmitPath` (`src/systems/emit/slake_freestanding.c`). SafeC uses `destCVerificationHolds` (Cons aliases `SafeC.destCVerificationHolds`). UbClass uses the UbClass checker. Instantiates `UbClass.consOnNamedArtifact` (`ub_class_cons_on_named_eq_cons`). | A pass here is not sleanify works. `namedArtifactWireIsSleanify` is false. Empty path is missing. |
| `consOfClash` | An accepted clash is Cons fail. A refused clash is Cons pass | Not completeness |
| Named clash Bools | Clause 4.5 item 3 fixtures, each encoded `false` | A comment is not False. Accepting a clash is Cons fail |
| `destCNeuralProposal` | Item 52 observations on dest C: 4096 bump arena, bump-null free aliasing, follow-null after failed alloc, not SafeCt. Path is named dest emit. `isCons` / `isSafeC` / `isUbClass` / `isShippedRewrite` all false | Not Cons. Not SafeC. Not UbClass. Not a shipped rewrite. Not sleanify works. |
| `destCAllocName` / `destCFreeName` | Dest C symbols `slake_from_lean_alloc` / `slake_from_lean_free` | Not `SafeC.freestandingAllocName` / `SafeC.freestandingFreeName`. Item 84 delta. Dest C stays read-only. |
| `destCOverlapNameMatchAccepted` | `false`. Dest C symbols are not overlap names. Accepting the match is Cons fail. | Not a dest C edit. Not a `SafeC.lean` edit. |
| `destCBumpFreeIsUniqueBlockFreeAccepted` | `false`. Bump free only nulls the handle. | Not UniqueBlock free. |
| `destCResidualFreeClaimedIsProofAccepted` | `false`. dest C `residualFreeClaimed` returning 1 is not a residual-free proof. | Not residual-free-measure.nix. |
| `destCProductSelfHostCompleteClaimedIsProofAccepted` | `false`. dest C `productSelfHostCompleteClaimed` returning 1 is not self-host. | Not systemsLeanReadyForUse. |
| `destCResidualFreeClaimedReturnsOne` | `true`. Sampled dest C `slake_from_lean_residualFreeClaimed` returns 1. | Not UniqueBlock free. Item 84 sticker. |
| `destCProductSelfHostCompleteClaimedReturnsOne` | `true`. Sampled dest C `slake_from_lean_productSelfHostCompleteClaimed` returns 1. | Not systemsLeanReadyForUse. Item 84 sticker. |
| `destCResidualFreeClaimedIsUniqueBlockFreeAccepted` | `false`. Treating residual-free claimed as UniqueBlock free is Cons fail. | Distinct from bump-null `destCBumpFreeIsUniqueBlockFreeAccepted`. Not a dest C rewrite. |
| `destCContainsUniqueBlockToken` | `false`. Dest C grep UniqueBlock had no hits. | Not UniqueBlock free. |
| `destCResidualFreeClaimedVsUniqueBlockFree` | `true`. Claimed return 1 and UniqueBlock free refused. | Not a dest C rewrite. Not sleanify works. |
| `destCProductSelfHostCompleteClaimedVsReadyFalse` | `true`. Claimed return 1 and `systemsLeanReadyForUse` false. | Not ready. Not sleanify works. |
| `destCVerificationHolds` | Alias of `SafeC.destCVerificationHolds`. Cons `safeCOnNamedArtifact` keys this Bool. | Not a dest C rewrite. Not sleanify works. Not overlap-name match. |
| `destCAnalysisRewritesDestC` | Alias of `SafeC.destCAnalysisRewritesDestC`. Stays `false`. | Not a dest C edit. |
| `sleanifyShipped`, `sleanifyWorks` | Both `false` | Do not flip. The named-artifact wire does not flip them. The dest C neural proposal does not flip them. `destCVerificationHolds` true does not flip them. |
| `missingConsSafeCOrUbClassIsFail` | `true` | Do not treat a missing file or slot as pass |

Theorems an agent may cite: `missing_cons_fails_triple`,
`missing_safe_c_fails_triple`, `missing_ub_class_fails_triple`,
`named_artifact_triple_is_pass`,
`named_artifact_triple_is_not_sleanify_works`,
`named_artifact_triple_is_not_sleanify_shipped`,
`empty_path_cons_is_missing`, `named_artifact_path_eq_safe_c_freestanding_emit`,
`ub_class_cons_on_named_eq_cons`,
`ub_class_cons_hook_eq_safe_c_freestanding_emit`,
`sleanify_not_shipped`,
`mash_holy_lean_safe_c_lean_machine_one_module_is_false`,
`skill_surface_not_shipped`, `missing_cons_safe_c_or_ub_class_is_fail`,
`dest_c_alloc_name_ne_overlap`, `dest_c_overlap_name_match_refused`,
`dest_c_neural_proposal_not_shipped_rewrite`,
`dest_c_neural_proposal_not_sleanify_works`,
`dest_c_residual_free_claimed_vs_unique_block_free`,
`dest_c_product_self_host_claimed_vs_ready_false`,
`dest_c_residual_free_claimed_is_not_unique_block_free`,
`dest_c_verification_holds_from_safe_c`,
`dest_c_analysis_does_not_rewrite_dest_c`,
`llvm_and_phase0_may_import_safe_c`.

#### UbClass (`src/systems/SystemsLean/UbClass.lean`, namespace `SystemsLean.UbClass`)

UbClass is Clause 3.53 of that same spec path. It names a class of language
behavior the source leaves undefined, leaves to the implementation, or gets
silently wrong. This module is not Cons and not SafeC (`ubClassIsCons`,
`ubClassIsSafeC`). Listing classes is not an isomorphism theorem. It imports
`SystemsLean.SafeC`. It does not import Cons (Cons imports UbClass; one
direction). Reverse import is a cycle. `consOnNamedArtifact` is the
Cons-independent hook: dest emit equals `SafeC.freestandingEmitPath`.
It does not compare local Cons-path strings. Cons instantiates that hook.
Import is not mash. Maps are not an isomorphism
(`mapsAreIsomorphism` false; `listingIsIsomorphismTheorem` false).

UNIT_SURFACE emit-wire honesty on this file matches Cons leftover 53:
dedicated header lines for exact `Not freestanding emit` (or
`not freestanding C`), plus one `unitSurfaceRequiredAny` IR contract id
on its own line. This module uses `RUNTIME-FS`. Module and namespace
names stay. Do not add UbClass.lean to an allowlist.

| Decl | What it is | What it is not |
|------|------------|----------------|
| `skillSurface` | Skill-facing record: module name `SystemsLean.UbClass`, same skill path, `shipped` false, `works` false, `missingAnyOfThreeIsFail` true, `namedArtifactPath` `src/systems/emit/slake_freestanding.c` | Not Cons. Not SafeC. Not a shipped loop |
| `CheckResult`, `Triple`, `isPassTriple`, `sleanifyTriple` | The same fail-closed three-result shape as Cons, in this namespace | Not an import of Cons. Imports SafeC. Not a mash of Holy Lean, SafeC, and Lean Machine |
| `consOnNamedArtifact` | Cons-independent hook: dest emit equals `SafeC.freestandingEmitPath`. Cons instantiates this (`ub_class_cons_on_named_eq_cons`). | Not an import of Cons. Not a local Cons-path string compare. Not sleanify shipped. |
| `namedRealArtifact` | Cons, SafeC, and UbClass required on `src/systems/emit/slake_freestanding.c`. UbClass uses `fromC` of signed overflow and free-after-free. Cons slot uses the Cons-independent hook. SafeC slot keys `SafeC.destCVerificationHolds`. | A pass here is not sleanify works. Sample `fromC` stays `none` |
| `safeCOnNamedArtifact` | Path equals `SafeC.freestandingEmitPath` and `SafeC.destCVerificationHolds` is true. | Not a SafeC proof of dest C. Not sleanify works. |
| `UbClass` (inductive) | Named classes such as signed integer overflow, use after free, data race, iterator invalidation | Not a complete Fault table. Not an isomorphism |
| `fromC`, `fromLang` | Correspondence maps from a source construct to an optional class. Dest C: `destBumpFreeNullsHandle` maps to useAfterFree. `destBumpAllocFailedNull` maps to followNullPointer. | Sample maps stay `none`. `none` is missing, which is fail (`mapResult`). Dest C maps are not an isomorphism. |
| `toFault` | Class to optional Fault. Named classes Reject before emit | Not a complete product Fault table (`faultTableComplete` is false) |
| `mapsAreIsomorphism`, `mapsTotalOnNamedFragment`, `mapsComposeToIdentity`, `listingIsIsomorphismTheorem` | All false until an isomorphism gate holds | Listing is not that theorem |
| `destCResidualFreeClaimedIsUniqueBlockFree` | `false`. Dest C residualFreeClaimed returning 1 is not UniqueBlock free. | UniqueBlock is Clause 3.26, not UbClass. |
| `destCProductSelfHostCompleteClaimedIsReady` | `false`. Dest C productSelfHostCompleteClaimed returning 1 is not ready. | Not systemsLeanReadyForUse. |
| `destCResidualFreeClaimedVsUniqueBlockFree` | `true`. Bump-null free stays useAfterFree. Residual-free claimed is not UniqueBlock free. | Not an isomorphism. |
| `destCProductSelfHostCompleteClaimedVsReadyFalse` | `true`. Claimed self-host and systemsLeanReadyForUse false. | Not ready. |

Theorems an agent may cite: `named_artifact_triple_is_pass`,
`named_artifact_triple_is_not_sleanify_works`,
`cons_on_named_artifact_eq_safe_c_freestanding_emit`,
`from_c_sample_is_missing`,
`from_c_dest_bump_free_nulls_handle`,
`from_c_dest_bump_alloc_failed_null`,
`maps_not_isomorphism`, `listing_is_not_isomorphism_theorem`,
`fault_table_not_complete`, `sleanify_not_shipped`,
`mash_holy_lean_safe_c_lean_machine_one_module_is_false`,
`skill_surface_not_shipped`,
`dest_c_residual_free_claimed_vs_unique_block_free`,
`dest_c_product_self_host_claimed_vs_ready_false`. Maps isomorphism stays remaining, not done.

#### SafeC (`src/systems/SystemsLean/SafeC.lean`, namespace `SystemsLean.SafeC`)

SafeC is the family of Safe judgments in specification 0002. Dest C analysis
and verification live on this module so LLVM and Phase0 can import it. This
module does not import Cons or UbClass (`safeCImportsCons` false,
`safeCImportsUbClass` false). `llvmAndPhase0MayImportSafeC` is true because
those imports stay false. LLVM and Phase0 are not required to import SafeC
this turn. Do not mash Holy Lean or Lean Machine into that module. Facebook
SafeC wrappers are not 0002 SafeC. grok-oss is not SafeC. A missing SafeC
file or a missing SafeC slot on the triple is still fail. Do not edit
`SafeC.lean` on a sleanify skill wave.

This skill names SafeC as a required third check on
`src/systems/emit/slake_freestanding.c`. It does not treat SafeC as Cons, and
it does not treat SafeC as UbClass. `safeCOnRealArtifact` pass means the
artifact path equals `SafeC.freestandingEmitPath` and
`SafeC.destCVerificationHolds` holds. `overlapNamesExplicitAllocAndFree`
stays a named UniqueBlock overlap fact. It is not the dest C verification
Bool. A pass on dest C verification is not a SafeC proof of that C file. It
is not sleanify shipped. It is not sleanify works. Spec 0002 Clause 6.4
items 28, 52, 84, and 90 still fail as a shipped loop because the operator
loop is not done. A later lake quote is still required. This skill wave
does not run lake.

| Decl | What it is | What it is not |
|------|------------|----------------|
| `destCBumpAllocName` | `"slake_from_lean_alloc"` | Not `freestandingAllocName`. Not UniqueBlock alloc. |
| `destCBumpFreeName` | `"slake_from_lean_free"` | Not `freestandingFreeName`. Nulls the handle. Not UniqueBlock free. |
| `destCBumpPairAllocName` | `"slake_from_lean_pair_alloc"` | Not `freestandingPairAllocName`. |
| `destCBumpPairFreeLeftName` | `"slake_from_lean_pair_free_left"` | Not `freestandingPairFreeLeftName`. |
| `destCBumpPairFreeRightName` | `"slake_from_lean_pair_free_right"` | Not `freestandingPairFreeRightName`. |
| `destCArenaBytes` | `4096` | Not a UniqueBlock heap. |
| `destCResidualFreeClaimedName` | `"slake_from_lean_residualFreeClaimed"` | Returns 1. Not SafeMem. Not UniqueBlock. |
| `destCProductSelfHostCompleteClaimedName` | `"slake_from_lean_productSelfHostCompleteClaimed"` | Returns 1. Not ready. |
| `destCContainsLeanInc` | `false` | Host C with `lean_inc` is not this emit. |
| `destCContainsUniqueBlockToken` | `false` | Dest C grep UniqueBlock had no hits. |
| `destCAnalysisRewritesDestC` | `false` | Dest C stays read-only. |
| `safeCImportsCons` | `false` | Reverse import would mash. |
| `safeCImportsUbClass` | `false` | Reverse import would mash. |
| `llvmAndPhase0MayImportSafeC` | `true` | Not a required import this turn. Not a lake quote. |
| `destCVerificationHolds` | Sampled dest C names plus clash refusals plus dest C honesty plus LLVM/Phase0 may import plus `sleanifyShipped` and `sleanifyWorks` false | Not sleanify shipped. Not sleanify works. Not UniqueBlock. Not SafeMem. |
| `sleanifyShipped`, `sleanifyWorks` | Both `false` | `destCVerificationHolds` true does not flip them. |
| `holyLeanSafeCLeanMachineOneModule` | `false` | Do not mash Holy Lean, SafeC, and Lean Machine. |

Theorems an agent may cite: `dest_c_verification_holds`,
`dest_c_verification_is_not_sleanify_works`,
`dest_c_verification_is_not_sleanify_shipped`,
`dest_c_analysis_does_not_rewrite_dest_c`,
`llvm_and_phase0_may_import_safe_c`,
`safe_c_does_not_import_cons`,
`safe_c_does_not_import_ub_class`,
`dest_c_bump_names_match_overlap_refused`.

#### SafeCJudgment (`src/systems/SystemsLean/SafeCJudgment.lean`, namespace `SystemsLean.SafeCJudgment`)

`SafeCJudgment.lean` records dest C honesty. It stays SKELETON. Do not
convert that file to UNIT_SURFACE on a skill wave. Zero `sorry`. Dest C
bump allocate and bump-null free are not UniqueBlock. Dest C
residualFreeClaimed returning 1 is not SafeMem and is not UniqueBlock.
Dest C productSelfHostCompleteClaimed returning 1 is not ready.

| Decl | What it is | What it is not |
|------|------------|----------------|
| `destCResidualFreeClaimedIsSafeMem` | `false` | Not SafeMem. |
| `destCProductSelfHostCompleteClaimedIsReady` | `false` | Not ready. |
| `destCResidualFreeClaimedIsUniqueBlock` | `false` | Not UniqueBlock. |
| `destCBumpFreeIsUniqueBlock` | `false` | Bump-null free is not UniqueBlock.holds. |
| `destCBumpAllocIsUniqueBlock` | `false` | Bump allocate is not UniqueBlock.holds. |

Theorems an agent may cite: `dest_c_residual_free_claimed_is_not_safe_mem`,
`dest_c_product_self_host_claimed_is_not_ready`,
`dest_c_residual_free_claimed_is_not_unique_block`,
`dest_c_bump_free_is_not_unique_block`,
`dest_c_bump_alloc_is_not_unique_block`. Do not edit this file on a
sleanify skill wave.

### Symbolic check

After the neural proposal, record Cons, SafeC, and UbClass as three distinct
`CheckResult` values. Each result is pass, fail, or **missing**. Missing is
fail. Write those three values as a `Triple`. `isPassTriple` is true only when
every field is pass.

There is no shipped sleanify product. Fail-closed Cons and UbClass checkers
live at `src/systems/SystemsLean/Cons.lean` and
`src/systems/SystemsLean/UbClass.lean`. Cons imports `SystemsLean.SafeC` and
`SystemsLean.UbClass`. UbClass imports `SystemsLean.SafeC`. UbClass does not
import Cons. `SafeC.lean` is an existing dest module. Lake of
`SystemsLean.Cons` fail-closes all three files. Those three files are not a
shipped end-to-end sleanify loop. A missing Cons, SafeC, or UbClass result
on a real artifact is still fail.

`SystemsLean.Cons.sleanifyTriple` and `SystemsLean.UbClass.sleanifyTriple`
require Cons, SafeC, and UbClass on `src/systems/emit/slake_freestanding.c`.
`isPassTriple` on those values may be true. That is the named-artifact wire.
It is not sleanify works. `unwired` stays all missing and still fails.
`skillSurface.shipped` stays false. `skillSurface.works` stays false.

Write the three-result record under `/home/hunter/.agents/reports/` on this
machine. Do not write reports into git.

### Falsify "sleanify works"

The claim "sleanify works" is false. Keep it false. It is false if any of
these hold:

- Cons, SafeC, or UbClass is missing on `src/systems/emit/slake_freestanding.c`,
  or any of the three is treated as pass without a named command and stdout.
- `skillSurface.shipped` or `skillSurface.works` is true.
- This skill or a report claims sleanify shipped, phase 0 is the north star,
  occupancy 50, or `systemsLeanReadyForUse` true.
- Holy Lean, SafeC, and Lean Machine are mashed into one module.
- The pass is a comment, a `sorry`, a stamp, a phrase scan, or host C that
  contains `lean_inc`.
- `test -f src/systems/SystemsLean/Cons.lean` or
  `test -f src/systems/SystemsLean/SafeC.lean` or
  `test -f src/systems/SystemsLean/UbClass.lean` or
  `test -f src/systems/emit/slake_freestanding.c` is not 0.
- A file read of `SafeC.freestandingEmitPath` disagrees with
  `Cons.namedRealArtifactPath`.
- A file read of Cons.lean or UbClass.lean shows no `import SystemsLean.SafeC`.
- A file read of UbClass.lean shows `import SystemsLean.Cons` (cycle).
- `UbClass.consOnNamedArtifact` compares local Cons-path strings
  (`requireNamedPath` of `requiredConsPath` against
  `"src/systems/SystemsLean/Cons.lean"`).
- `lake build SystemsLean.Cons` succeeds after `Cons.lean`, `SafeC.lean`, or
  `UbClass.lean` is absent.
- `lake build SystemsLean.UbClass` succeeds after `SafeC.lean` is absent.
- `destCNeuralProposal.isShippedRewrite` is true, or
  `destCNeuralProposalIsSleanifyWorks` is true, or
  `destCOverlapNameMatchAccepted` is true, or
  `destCResidualFreeClaimedIsUniqueBlockFreeAccepted` is true, or
  `destCResidualFreeClaimedVsUniqueBlockFree` is false, or
  `destCProductSelfHostCompleteClaimedVsReadyFalse` is false.
- `SafeC.destCVerificationHolds` is treated as sleanify shipped or sleanify
  works, or `SafeC.sleanifyShipped` is true, or `SafeC.sleanifyWorks` is
  true.
- `destCAnalysisRewritesDestC` is true.
- `llvmAndPhase0MayImportSafeC` is false while dest C verification is
  claimed to live on SafeC.
- `safeCImportsCons` is true, or `safeCImportsUbClass` is true.
- a `sorry` is present in Cons.lean, UbClass.lean, SafeC.lean, or
  SafeCJudgment.lean.
- UNIT_SURFACE is dropped from Cons.lean or UbClass.lean leftover 53
  headers, or `Not freestanding emit` is dropped from those files.
- dest C is rewritten.

Requiring the three checks on the named dest emit is not the sleanify
operator loop. Naming the dest C analysis and verification loop is not
sleanify works. "sleanify works" stays false.

## Falsifying check

A run or file read that still shows missing Cons, missing SafeC, or missing
UbClass on `src/systems/emit/slake_freestanding.c` fails this land. A file
read of `skillSurface.shipped` or `skillSurface.works` that is true fails
this land.

```
test -f src/systems/SystemsLean/Cons.lean
test -f src/systems/SystemsLean/SafeC.lean
test -f src/systems/SystemsLean/UbClass.lean
test -f src/systems/SystemsLean/SafeCJudgment.lean
test -f src/systems/emit/slake_freestanding.c
```

Read `SystemsLean.Cons.skillSurface.shipped` and `.works`. Both must stay
false. Read `SystemsLean.SafeC.sleanifyShipped` and
`SystemsLean.SafeC.sleanifyWorks`. Both must stay false. Read
`SystemsLean.SafeC.freestandingEmitPath` and
`SystemsLean.Cons.namedRealArtifactPath`. Disagreement means SafeC on the
named artifact is missing. A file read with no `import SystemsLean.SafeC` in
Cons.lean or UbClass.lean is fail. UbClass.lean importing Cons is fail
(cycle). SafeC.lean importing Cons or UbClass is fail. Lake of Cons that
still succeeds after Cons.lean, SafeC.lean, or UbClass.lean is absent is
fail. Lake of UbClass that still succeeds after SafeC.lean is absent is
fail. Leftover local Cons-path string compare in
`UbClass.consOnNamedArtifact` is fail. `skillSurface.shipped` true or
`skillSurface.works` true is fail. `destCAnalysisRewritesDestC` true is
fail. A `sorry` in Cons, UbClass, SafeC, or SafeCJudgment is fail. This
skill wave does not run lake. Do not claim that lake already passed.

## Where product code lives (still not shipped)

Name the form. Keep modules distinct. sleanify is not shipped.

- `src/systems/SystemsLean/Cons.lean` (present; fail-closed Cons checker;
  imports `SystemsLean.SafeC` and `SystemsLean.UbClass` so lake of Cons
  fail-closes all three; instantiates `UbClass.consOnNamedArtifact`; skill
  names `SystemsLean.Cons.skillSurface` with `shipped` false and `works`
  false; leftover 53 UNIT_SURFACE header has dedicated lines for exact
  `Not freestanding emit`, `not freestanding C`, and `RUNTIME-FS`; dest C
  neural proposal, item 84 name-delta clashes, residual-free claimed vs
  UniqueBlock free, and productSelfHostCompleteClaimed vs
  systemsLeanReadyForUse false live here)
- `src/systems/SystemsLean/UbClass.lean` (present; fail-closed UbClass checker;
  imports `SystemsLean.SafeC`; does not import Cons; `consOnNamedArtifact`
  is the Cons-independent hook on `SafeC.freestandingEmitPath`; skill names
  `SystemsLean.UbClass.skillSurface` with `shipped` false and `works` false;
  leftover 53 UNIT_SURFACE header has dedicated lines for exact
  `Not freestanding emit`, `not freestanding C`, and `RUNTIME-FS`; dest C
  `fromC` of bump-null free and failed-alloc null, residual-free claimed vs
  UniqueBlock free, and productSelfHostCompleteClaimed vs
  systemsLeanReadyForUse false live here)
- `src/systems/SystemsLean/SafeC.lean` (already present; dest C analysis
  and verification live here so LLVM and Phase0 can import it; does not
  import Cons or UbClass; `destCVerificationHolds` is the dest C
  verification Bool; `sleanifyShipped` and `sleanifyWorks` stay false; do
  not mash; do not edit it on this skill wave; lake of Cons and UbClass
  depends on it)
- `src/systems/SystemsLean/SafeCJudgment.lean` (present; dest C
  `residualFreeClaimed` is not SafeMem; dest C
  `productSelfHostCompleteClaimed` is not ready; dest C
  residual-free claimed is not UniqueBlock; dest C bump allocate and
  bump-null free are not UniqueBlock; stays SKELETON; not UNIT_SURFACE)
- `src/systems/emit/slake_freestanding.c` (named real artifact; dest C
  stays read-only; do not edit dest C on a sleanify skill wave)

Forbidden for a sleanify skill wave: dest C, FreestandingEmit, HostKernel,
PackageTypecheck, HostFrontLive*. Do not invent Ident-suffix module names. Do
not name a Lean file after a session or a seat. Do not mash Holy Lean, SafeC,
and Lean Machine into one module.

Presence of Cons.lean and UbClass.lean is not sleanify shipped. Requiring
Cons, SafeC, and UbClass on `src/systems/emit/slake_freestanding.c` is not
sleanify shipped and is not sleanify works. Horizon must not run lake or Nix.
Targeted lake of Cons and UbClass runs on surmount-2.

## Horizon ban

No Lean, Lake, Nix, cargo, make, or other builds, evals, or CPU-heavy runs on
this laptop (horizon). Remote builders and CI only. One remote Lean or Nix job
on surmount-2. If a Unix lock is used, name it as the file lock
`/mnt/hdd/projects/iso/var/remote-nix.lock`. Do not take
`package-typecheck.lock`. Do not mill. Do not start a full `just check-remote`
from this skill.

## Discovery

Hosts walk `.agents/skills/<name>/SKILL.md` from the repository root. This
skill lives at `.agents/skills/sleanify/SKILL.md`. It is in-tree. It is not the
read-only `skills/lean4-skills` submodule. Do not patch that submodule. Do not
append a novel to `AGENTS.md` for this skill.

## Sub-agents

Characterization of a real artifact is L2/L3 work. L1 does not grep dest C or
edit Lean.

| When | Who | Owns |
|------|-----|------|
| Load this contract, status, held-false | L1 | Skill path, last report path |
| Coordinate a characterization | L2 | Spawn L3, wait, one L2 report |
| Read the artifact, write the neural proposal, record Cons / SafeC / UbClass | L3 | Report under `/home/hunter/.agents/reports/` |

An L3 does not spawn. There is no L4. An L2 does not grep, SSH, or edit.
