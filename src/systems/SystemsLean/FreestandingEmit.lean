/-
  SLAKE_EMIT_FREESTANDING_C_V0 -- Lean-owned freestanding product C emit writer.
  Side: classic Lean elaborator under src/systems/ (not freestanding C runtime).
  emitAtRoot writes src/systems/emit/slake_freestanding.{h,c} from SSOT +
  Lean fragments (Body + Banner + Mult..Apply). emitFromLean reads closed
  Nat/Bool/String defs from --from-lean, reads HostKernel.lean + HostTerm.lean
  as source only (no Lean import; mill extras stay), and writes residual-free
  dest C with HostTerm IR plus HostKernel EnvState / stepFn / Step. BOTH
  product dests (src/systems/emit/slake_freestanding.{h,c} and
  out/freestanding-c/) get the same bytes. emitFromLean does not copy dest C
  and does not copy a builder stamp. HostKernel.lean is not edited here.

  SSOT load helpers + Dual SSOT require helpers live in
  SystemsLean.FreestandingEmitLoad (same namespace). Mult..Apply unit SSOT
  loaders live in SystemsLean.FreestandingEmitLoadScaffold (same namespace).
  This module owns renderHeader / renderSource / validateProduct / emitAtRoot /
  emitFromLean / main.

  Spec (readable):
  - DUAL-SSOT-EQUALITY: after load, each SSOT HEADER/BODY block must equal the
    matching Lean *HeaderFragment / *BodyFragment (Banner + Mult..Out/Body).
    Fail closed on drift (emit-time equality gate; pure Nix proves gate live).
  - Fail-closed load via FreestandingEmitLoad (Body + Banner) and
    FreestandingEmitLoadScaffold (Mult..Apply).
  - Templates embed Banner + Mult..Apply + Body via whole-line placeholders;
    body put_str dialect via SSOT keys after scaffolding embed.
  - emitFromLean reads Lean closed Nat/Bool/String defs and writes C, including
    HostTerm IR and HostKernel operational Step (HostKernel.lean:821). That
    path is not a dest stamp and does not copy slake_freestanding.c as input.
  - Stage honesty: product residual free claimed; not PROVABLY; no product GC.

  Intentional non-claims:
  - Not PROVABLY. Not full Slake self-host. HostKernel.lean is not edited here.
  - Templates are thin shells; Mult..Body scaffolding remain SSOT-owned.

  Greppable: SYSTEMS_LEAN_HOST, SLAKE_EMIT_FREESTANDING_C_V0, HOST-EMIT-SSOT,
  HOST-EMIT-BODY, HOST-EMIT-BANNER, HOST-EMIT-MULT, HOST-EMIT-LINEAR,
  HOST-EMIT-ERASURE, HOST-EMIT-EXTRACT, HOST-EMIT-TYPES, HOST-EMIT-PROGRAM,
  HOST-EMIT-GRAPH, HOST-EMIT-COMPOSE, HOST-EMIT-PLAN, HOST-EMIT-APPLY, NON-SSOT,
  DUAL-SSOT-EQUALITY, dualSsotBlockEqual, requireDualSsotEqual, dualSsotEqualityLive,
  BODY_C_HEADER, BODY_C_BODY, BANNER_C_HEADER, BANNER_C_BODY,
  UNIT_TRANSLATION_V0, UNIT_DEEPEN_V1, RUNTIME-FS, product residual free,
  UNIT_SURFACE host surface, FreestandingEmitLoad, FreestandingEmitLoadScaffold,
  SLAKE_FROM_LEAN_C_V0, emitFromLean, --from-lean, residualForbidden,
  writeSameBytesToBothDests, out/freestanding-c, HostTerm, HostKernel, Step,
  slake_HostKernel_Step, slake_HostKernel_stepFn, EnvState.
  Module: SystemsLean.FreestandingEmit
  Lake exe: slake-emit-freestanding-c
  Red/green: just build; just systems-emit-wire; cc probe via check.sh
  Module must stay ASCII.
  Not freestanding residual free. Not PROVABLY. Not freestanding emit residual free.
-/

import SystemsLean.FreestandingEmitLoad
import SystemsLean.FreestandingEmitLoadScaffold
import SystemsLean.EmitBanner
import SystemsLean.EmitMult
import SystemsLean.EmitLinear
import SystemsLean.EmitErasure
import SystemsLean.EmitExtract
import SystemsLean.EmitExtractScaffold
import SystemsLean.EmitTypes
import SystemsLean.EmitTypesScaffold
import SystemsLean.EmitProgram
import SystemsLean.EmitProgramScaffold
import SystemsLean.EmitGraph
import SystemsLean.EmitGraphScaffold
import SystemsLean.EmitCompose
import SystemsLean.EmitComposeScaffold
import SystemsLean.EmitPlan
import SystemsLean.EmitPlanScaffold
import SystemsLean.EmitApply
import SystemsLean.EmitApplyScaffold
import SystemsLean.EmitBody
import SystemsLean.EmitBodyScaffold

namespace SystemsLean.FreestandingEmit

def renderHeader (template : String) (banner : BannerSsot) (mult : MultSsot)
    (linear : LinearSsot) (erasure : ErasureSsot) (extract : ExtractSsot)
    (types : TypesSsot) (program : ProgramSsot) (graph : GraphSsot)
    (compose : ComposeSsot) (plan : PlanSsot) (apply : ApplySsot)
    (body : BodySsot) : IO String := do
  let withBanner <- match embedPlaceholderLine template "__HOST_EMIT_BANNER_HEADER__" banner.headerBlock with
    | none =>
      red "header template missing __HOST_EMIT_BANNER_HEADER__"
      throw (IO.userError "missing banner header placeholder")
    | some s => pure s
  let withMult <- match embedPlaceholderLine withBanner "__HOST_EMIT_MULT_HEADER__" mult.headerBlock with
    | none =>
      red "header template missing __HOST_EMIT_MULT_HEADER__"
      throw (IO.userError "missing mult header placeholder")
    | some s => pure s
  let withLinear <- match embedPlaceholderLine withMult "__HOST_EMIT_LINEAR_HEADER__" linear.headerBlock with
    | none =>
      red "header template missing __HOST_EMIT_LINEAR_HEADER__"
      throw (IO.userError "missing linear header placeholder")
    | some s => pure s
  let withErasure <- match embedPlaceholderLine withLinear "__HOST_EMIT_ERASURE_HEADER__" erasure.headerBlock with
    | none =>
      red "header template missing __HOST_EMIT_ERASURE_HEADER__"
      throw (IO.userError "missing erasure header placeholder")
    | some s => pure s
  let withExtract <- match embedPlaceholderLine withErasure "__HOST_EMIT_EXTRACT_HEADER__" extract.headerBlock with
    | none =>
      red "header template missing __HOST_EMIT_EXTRACT_HEADER__"
      throw (IO.userError "missing extract header placeholder")
    | some s => pure s
  let withTypes <- match embedPlaceholderLine withExtract "__HOST_EMIT_TYPES_HEADER__" types.headerBlock with
    | none =>
      red "header template missing __HOST_EMIT_TYPES_HEADER__"
      throw (IO.userError "missing types header placeholder")
    | some s => pure s
  let withProgram <- match embedPlaceholderLine withTypes "__HOST_EMIT_PROGRAM_HEADER__" program.headerBlock with
    | none =>
      red "header template missing __HOST_EMIT_PROGRAM_HEADER__"
      throw (IO.userError "missing program header placeholder")
    | some s => pure s
  let withGraph <- match embedPlaceholderLine withProgram "__HOST_EMIT_GRAPH_HEADER__" graph.headerBlock with
    | none =>
      red "header template missing __HOST_EMIT_GRAPH_HEADER__"
      throw (IO.userError "missing graph header placeholder")
    | some s => pure s
  let withCompose <- match embedPlaceholderLine withGraph "__HOST_EMIT_COMPOSE_HEADER__" compose.headerBlock with
    | none =>
      red "header template missing __HOST_EMIT_COMPOSE_HEADER__"
      throw (IO.userError "missing compose header placeholder")
    | some s => pure s
  let withPlan <- match embedPlaceholderLine withCompose "__HOST_EMIT_PLAN_HEADER__" plan.headerBlock with
    | none =>
      red "header template missing __HOST_EMIT_PLAN_HEADER__"
      throw (IO.userError "missing plan header placeholder")
    | some s => pure s
  let withApply <- match embedPlaceholderLine withPlan "__HOST_EMIT_APPLY_HEADER__" apply.headerBlock with
    | none =>
      red "header template missing __HOST_EMIT_APPLY_HEADER__"
      throw (IO.userError "missing apply header placeholder")
    | some s => pure s
  match embedPlaceholderLine withApply "__HOST_EMIT_BODY_HEADER__" body.headerBlock with
  | none =>
    red "header template missing __HOST_EMIT_BODY_HEADER__"
    throw (IO.userError "missing body header placeholder")
  | some s =>
    if containsStr s "__HOST_EMIT_BANNER_" then
      red "Banner SSOT placeholders remain after header embed"
      throw (IO.userError "placeholder remain header banner")
    if containsStr s "__HOST_EMIT_MULT_" then
      red "Mult SSOT placeholders remain after header embed"
      throw (IO.userError "placeholder remain header mult")
    if containsStr s "__HOST_EMIT_LINEAR_" then
      red "Linear SSOT placeholders remain after header embed"
      throw (IO.userError "placeholder remain header linear")
    if containsStr s "__HOST_EMIT_ERASURE_" then
      red "Erasure SSOT placeholders remain after header embed"
      throw (IO.userError "placeholder remain header erasure")
    if containsStr s "__HOST_EMIT_EXTRACT_" then
      red "Extract SSOT placeholders remain after header embed"
      throw (IO.userError "placeholder remain header extract")
    if containsStr s "__HOST_EMIT_TYPES_" then
      red "Types SSOT placeholders remain after header embed"
      throw (IO.userError "placeholder remain header types")
    if containsStr s "__HOST_EMIT_PROGRAM_" then
      red "Program SSOT placeholders remain after header embed"
      throw (IO.userError "placeholder remain header program")
    if containsStr s "__HOST_EMIT_GRAPH_" then
      red "Graph SSOT placeholders remain after header embed"
      throw (IO.userError "placeholder remain header graph")
    if containsStr s "__HOST_EMIT_COMPOSE_" then
      red "Compose SSOT placeholders remain after header embed"
      throw (IO.userError "placeholder remain header compose")
    if containsStr s "__HOST_EMIT_PLAN_" then
      red "Plan SSOT placeholders remain after header embed"
      throw (IO.userError "placeholder remain header plan")
    if containsStr s "__HOST_EMIT_APPLY_" then
      red "Apply SSOT placeholders remain after header embed"
      throw (IO.userError "placeholder remain header apply")
    if containsStr s "__HOST_EMIT_BODY_" then
      red "Body SSOT placeholders remain after header embed"
      throw (IO.userError "placeholder remain header body")
    pure s

def renderSource (template : String) (body : BodySsot) (banner : BannerSsot)
    (mult : MultSsot) (linear : LinearSsot) (erasure : ErasureSsot)
    (extract : ExtractSsot) (types : TypesSsot) (program : ProgramSsot)
    (graph : GraphSsot) (compose : ComposeSsot) (plan : PlanSsot)
    (apply : ApplySsot) : IO String := do
  let withBanner <- match embedPlaceholderLine template "__HOST_EMIT_BANNER_BODY__" banner.bodyBlock with
    | none =>
      red "source template missing __HOST_EMIT_BANNER_BODY__"
      throw (IO.userError "missing banner body placeholder")
    | some s => pure s
  let withMult <- match embedPlaceholderLine withBanner "__HOST_EMIT_MULT_BODY__" mult.bodyBlock with
    | none =>
      red "source template missing __HOST_EMIT_MULT_BODY__"
      throw (IO.userError "missing mult body placeholder")
    | some s => pure s
  let withLinear <- match embedPlaceholderLine withMult "__HOST_EMIT_LINEAR_BODY__" linear.bodyBlock with
    | none =>
      red "source template missing __HOST_EMIT_LINEAR_BODY__"
      throw (IO.userError "missing linear body placeholder")
    | some s => pure s
  let withErasure <- match embedPlaceholderLine withLinear "__HOST_EMIT_ERASURE_BODY__" erasure.bodyBlock with
    | none =>
      red "source template missing __HOST_EMIT_ERASURE_BODY__"
      throw (IO.userError "missing erasure body placeholder")
    | some s => pure s
  let withExtract <- match embedPlaceholderLine withErasure "__HOST_EMIT_EXTRACT_BODY__" extract.bodyBlock with
    | none =>
      red "source template missing __HOST_EMIT_EXTRACT_BODY__"
      throw (IO.userError "missing extract body placeholder")
    | some s => pure s
  let withTypes <- match embedPlaceholderLine withExtract "__HOST_EMIT_TYPES_BODY__" types.bodyBlock with
    | none =>
      red "source template missing __HOST_EMIT_TYPES_BODY__"
      throw (IO.userError "missing types body placeholder")
    | some s => pure s
  let withProgram <- match embedPlaceholderLine withTypes "__HOST_EMIT_PROGRAM_BODY__" program.bodyBlock with
    | none =>
      red "source template missing __HOST_EMIT_PROGRAM_BODY__"
      throw (IO.userError "missing program body placeholder")
    | some s => pure s
  let withGraph <- match embedPlaceholderLine withProgram "__HOST_EMIT_GRAPH_BODY__" graph.bodyBlock with
    | none =>
      red "source template missing __HOST_EMIT_GRAPH_BODY__"
      throw (IO.userError "missing graph body placeholder")
    | some s => pure s
  let withCompose <- match embedPlaceholderLine withGraph "__HOST_EMIT_COMPOSE_BODY__" compose.bodyBlock with
    | none =>
      red "source template missing __HOST_EMIT_COMPOSE_BODY__"
      throw (IO.userError "missing compose body placeholder")
    | some s => pure s
  let withPlan <- match embedPlaceholderLine withCompose "__HOST_EMIT_PLAN_BODY__" plan.bodyBlock with
    | none =>
      red "source template missing __HOST_EMIT_PLAN_BODY__"
      throw (IO.userError "missing plan body placeholder")
    | some s => pure s
  let withApply <- match embedPlaceholderLine withPlan "__HOST_EMIT_APPLY_BODY__" apply.bodyBlock with
    | none =>
      red "source template missing __HOST_EMIT_APPLY_BODY__"
      throw (IO.userError "missing apply body placeholder")
    | some s => pure s
  let withBody <- match embedPlaceholderLine withApply "__HOST_EMIT_BODY_BODY__" body.bodyBlock with
    | none =>
      red "source template missing __HOST_EMIT_BODY_BODY__"
      throw (IO.userError "missing body body placeholder")
    | some s => pure s
  let s := replaceAll withBody "__SSOT_EMPTY_FRAGMENT__" body.emptyFragment
  let s := replaceAll s "__SSOT_HEADER_OPEN__" body.headerOpen
  let s := replaceAll s "__SSOT_HEADER_E__" body.headerE
  let s := replaceAll s "__SSOT_HEADER_CLOSE__" body.headerClose
  let s := replaceAll s "__SSOT_TAG_OPEN__" body.tagOpen
  let s := replaceAll s "__SSOT_TAG_MULT__" body.tagMult
  let s := replaceAll s "__SSOT_TAG_KIND__" body.tagKind
  let s := replaceAll s "__SSOT_TAG_CLOSE__" body.tagClose
  if containsStr s "__HOST_EMIT_BANNER_" then
    red "Banner SSOT placeholders remain after source embed"
    throw (IO.userError "placeholder remain source banner")
  if containsStr s "__HOST_EMIT_MULT_" then
    red "Mult SSOT placeholders remain after source embed"
    throw (IO.userError "placeholder remain source mult")
  if containsStr s "__HOST_EMIT_LINEAR_" then
    red "Linear SSOT placeholders remain after source embed"
    throw (IO.userError "placeholder remain source linear")
  if containsStr s "__HOST_EMIT_ERASURE_" then
    red "Erasure SSOT placeholders remain after source embed"
    throw (IO.userError "placeholder remain source erasure")
  if containsStr s "__HOST_EMIT_EXTRACT_" then
    red "Extract SSOT placeholders remain after source embed"
    throw (IO.userError "placeholder remain source extract")
  if containsStr s "__HOST_EMIT_TYPES_" then
    red "Types SSOT placeholders remain after source embed"
    throw (IO.userError "placeholder remain source types")
  if containsStr s "__HOST_EMIT_PROGRAM_" then
    red "Program SSOT placeholders remain after source embed"
    throw (IO.userError "placeholder remain source program")
  if containsStr s "__HOST_EMIT_GRAPH_" then
    red "Graph SSOT placeholders remain after source embed"
    throw (IO.userError "placeholder remain source graph")
  if containsStr s "__HOST_EMIT_COMPOSE_" then
    red "Compose SSOT placeholders remain after source embed"
    throw (IO.userError "placeholder remain source compose")
  if containsStr s "__HOST_EMIT_PLAN_" then
    red "Plan SSOT placeholders remain after source embed"
    throw (IO.userError "placeholder remain source plan")
  if containsStr s "__HOST_EMIT_APPLY_" then
    red "Apply SSOT placeholders remain after source embed"
    throw (IO.userError "placeholder remain source apply")
  if containsStr s "__HOST_EMIT_BODY_" then
    red "Body SSOT placeholders remain after source embed"
    throw (IO.userError "placeholder remain source body")
  if containsStr s "__SSOT_" then
    red "body SSOT placeholders remain after source embed"
    throw (IO.userError "ssot placeholder remain")
  pure s

/-- Post-write honesty greps (contract-stable; pure Nix also checks product wire). -/
def validateProduct (path : System.FilePath) (content : String) (isSource : Bool)
    (body : BodySsot) : IO Unit := do
  for tok in ([
      "SLAKE_EMIT_FREESTANDING_C_V0", "UNIT_TRANSLATION_V0", "UNIT_DEEPEN_V1",
      "HOST-EMIT-SSOT", "HOST-EMIT-BODY", "HOST-EMIT-BANNER", "HOST-EMIT-MULT",
      "HOST-EMIT-LINEAR", "HOST-EMIT-ERASURE", "HOST-EMIT-EXTRACT",
      "HOST-EMIT-TYPES", "HOST-EMIT-PROGRAM", "HOST-EMIT-GRAPH", "HOST-EMIT-COMPOSE",
      "HOST-EMIT-PLAN", "HOST-EMIT-APPLY",
      "RUNTIME-FS", "product residual free",
      "MULT-0", "MULT-1", "MULT-OMEGA", "slake_mult_is_valid",
      "EMIT_BODY_V0", "EMIT_PLAN_V0", "EMIT_APPLY_V0", "JOIN-ALG", "ConsumeToken",
      "LINEAR-EXACT-ONCE", "FAIL_CLOSED_CHECKER_V1", "CONSUME_TOKEN_HOST_V0",
      "ERASE-RULE-MULT-0", "slake_erased_mark", "slake_erasure_is_runtime_absent",
      "TYPED_IR_V0", "slake_type_tag", "slake_ir_node", "COMMON-UNIVERSE",
      "IR_PROGRAM_V0", "IR_GRAPH_EDGES_V0", "HOST_COMPOSE_V0",
      "SLAKE_IR_PROGRAM_CAP", "SLAKE_IR_EDGE_MAX", "SLAKE_EMIT_APPLY_CAP",
      "SLAKE_EMIT_BODY_CAP", "slake_emit_version", "slake_unit_translation_id"
    ] : List String) do
    requireToken content tok s!"{path}"
  if containsStr content "SLAKE_IR_EDGE_CAP" then
    red s!"{path} still cites SLAKE_IR_EDGE_CAP (use MAX)"
    throw (IO.userError "banned EDGE_CAP")
  if containsStr content "SLAKE_IR_PROGRAM_MAX" then
    red s!"{path} still cites SLAKE_IR_PROGRAM_MAX (use CAP)"
    throw (IO.userError "banned PROGRAM_MAX")
  if isSource then
    unless containsStr content body.headerOpen do
      red s!"{path} missing SSOT HEADER_OPEN dialect string"
      throw (IO.userError "missing HEADER_OPEN embed")
    unless containsStr content body.emptyFragment do
      red s!"{path} missing EMPTY_FRAGMENT reference from HOST-EMIT-SSOT"
      throw (IO.userError "missing EMPTY_FRAGMENT embed")

/-- Rendered product header/source plus Body SSOT (no dest write). -/
structure ProductSurface where
  header : String
  source : String
  body : BodySsot

/-- Load SSOT, Dual-SSOT-EQUALITY, render header/source. Does not write dests. -/
def renderProductSurface (root : System.FilePath) : IO ProductSurface := do
  let emitDir := root / "src" / "systems" / "emit"
  let bodyPath := emitDir / "host_emit_body_fragment.ssot.txt"
  let bannerPath := emitDir / "host_emit_banner.ssot.txt"
  let multPath := emitDir / "host_emit_mult.ssot.txt"
  let linearPath := emitDir / "host_emit_linear.ssot.txt"
  let erasurePath := emitDir / "host_emit_erasure.ssot.txt"
  let extractPath := emitDir / "host_emit_extract.ssot.txt"
  let typesPath := emitDir / "host_emit_types.ssot.txt"
  let programPath := emitDir / "host_emit_program.ssot.txt"
  let graphPath := emitDir / "host_emit_graph.ssot.txt"
  let composePath := emitDir / "host_emit_compose.ssot.txt"
  let planPath := emitDir / "host_emit_plan.ssot.txt"
  let applyPath := emitDir / "host_emit_apply.ssot.txt"
  let tmplH := emitDir / "template_slake_freestanding.h.in"
  let tmplC := emitDir / "template_slake_freestanding.c.in"

  let body <- loadBodySsot bodyPath
  let banner <- loadBannerSsot bannerPath
  let mult <- loadMultSsot multPath
  let linear <- loadLinearSsot linearPath
  let erasure <- loadErasureSsot erasurePath
  let extract <- loadExtractSsot extractPath
  let types <- loadTypesSsot typesPath
  let program <- loadProgramSsot programPath
  let graph <- loadGraphSsot graphPath
  let compose <- loadComposeSsot composePath
  let plan <- loadPlanSsot planPath
  let apply <- loadApplySsot applyPath
  -- DUAL-SSOT-EQUALITY: durable host_emit_*.ssot.txt HEADER/BODY == Lean fragments.
  -- Fail closed on drift (Banner + Mult..Out/Body). Embed still uses SSOT files only.
  unless dualSsotEqualityLive do
    red s!"{dualSsotEqualityGateId}: dualSsotEqualityLive pin false"
    throw (IO.userError s!"{dualSsotEqualityGateId}: live pin")
  requireDualSsotEqual "Banner HEADER" banner.headerBlock
    SystemsLean.EmitBanner.bannerHeaderFragment
  requireDualSsotEqual "Banner BODY" banner.bodyBlock
    SystemsLean.EmitBanner.bannerBodyFragment
  requireDualSsotEqual "Mult HEADER" mult.headerBlock
    SystemsLean.EmitMult.multHeaderFragment
  requireDualSsotEqual "Mult BODY" mult.bodyBlock
    SystemsLean.EmitMult.multBodyFragment
  requireDualSsotEqual "Linear HEADER" linear.headerBlock
    SystemsLean.EmitLinear.linearHeaderFragment
  requireDualSsotEqual "Linear BODY" linear.bodyBlock
    SystemsLean.EmitLinear.linearBodyFragment
  requireDualSsotEqual "Erasure HEADER" erasure.headerBlock
    SystemsLean.EmitErasure.erasureHeaderFragment
  requireDualSsotEqual "Erasure BODY" erasure.bodyBlock
    SystemsLean.EmitErasure.erasureBodyFragment
  requireDualSsotEqual "Extract HEADER" extract.headerBlock
    SystemsLean.EmitExtract.extractHeaderFragment
  requireDualSsotEqual "Extract BODY" extract.bodyBlock
    SystemsLean.EmitExtract.extractBodyFragment
  requireDualSsotEqual "Types HEADER" types.headerBlock
    SystemsLean.EmitTypes.typesHeaderFragment
  requireDualSsotEqual "Types BODY" types.bodyBlock
    SystemsLean.EmitTypes.typesBodyFragment
  requireDualSsotEqual "Program HEADER" program.headerBlock
    SystemsLean.EmitProgram.programHeaderFragment
  requireDualSsotEqual "Program BODY" program.bodyBlock
    SystemsLean.EmitProgram.programBodyFragment
  requireDualSsotEqual "Graph HEADER" graph.headerBlock
    SystemsLean.EmitGraph.graphHeaderFragment
  requireDualSsotEqual "Graph BODY" graph.bodyBlock
    SystemsLean.EmitGraph.graphBodyFragment
  requireDualSsotEqual "Compose HEADER" compose.headerBlock
    SystemsLean.EmitCompose.composeHeaderFragment
  requireDualSsotEqual "Compose BODY" compose.bodyBlock
    SystemsLean.EmitCompose.composeBodyFragment
  requireDualSsotEqual "Plan HEADER" plan.headerBlock
    SystemsLean.EmitPlan.planHeaderFragment
  requireDualSsotEqual "Plan BODY" plan.bodyBlock
    SystemsLean.EmitPlan.planBodyFragment
  requireDualSsotEqual "Apply HEADER" apply.headerBlock
    SystemsLean.EmitApply.applyHeaderFragment
  requireDualSsotEqual "Apply BODY" apply.bodyBlock
    SystemsLean.EmitApply.applyBodyFragment
  requireDualSsotEqual "Body HEADER" body.headerBlock
    SystemsLean.EmitBody.bodyHeaderFragment
  requireDualSsotEqual "Body BODY" body.bodyBlock
    SystemsLean.EmitBody.bodyBodyFragment
  IO.println s!"  {dualSsotEqualityGateId}: Banner + Mult..Out HEADER/BODY match Lean fragments"
  requireFile tmplH "header template"
  requireFile tmplC "source template"
  let th <- IO.FS.readFile tmplH
  let tc <- IO.FS.readFile tmplC
  let header <- renderHeader th banner mult linear erasure extract types program graph compose plan apply body
  let source <- renderSource tc body banner mult linear erasure extract types program graph compose plan apply
  pure { header := header, source := source, body := body }

/-- Emit freestanding product C under emitDir (relative to repo root). -/
def emitAtRoot (root : System.FilePath) : IO Unit := do
  let emitDir := root / "src" / "systems" / "emit"
  let outH := emitDir / "slake_freestanding.h"
  let outC := emitDir / "slake_freestanding.c"
  IO.println s!"== {stageId}: freestanding emit path V0 (Lean FreestandingEmit) =="
  IO.println "  product residual free claimed; host elaborator residual remains"
  IO.println "  not PROVABLY; no product GC; not Lean managed runtime"
  IO.println "  never writes out/freestanding-c/ (release surface is separate)"
  let surf <- renderProductSurface root
  IO.FS.createDirAll emitDir
  IO.FS.writeFile outH surf.header
  IO.FS.writeFile outC surf.source
  let headerWritten <- IO.FS.readFile outH
  let sourceWritten <- IO.FS.readFile outC
  validateProduct outH headerWritten false surf.body
  validateProduct outC sourceWritten true surf.body
  IO.println s!"GREEN {stageId}: wrote freestanding emit surface under {emitDir}/"
  IO.println s!"  wrote: {outH}"
  IO.println s!"  wrote: {outC}"
  IO.println "  product residual free claimed; not PROVABLY; no product GC; not Lean managed runtime"
  IO.println "  release copy via just build (not this stage)"

/-- Drop lake/exe separators so root path is first real arg. -/
def filterArgs : List String -> List String
  | [] => []
  | "--" :: rest => filterArgs rest
  | a :: rest => a :: filterArgs rest

/-- True when `line` is the definition of `int name(`, not a prototype. -/
def isShippedCDefLine (line name : String) : Bool :=
  line.startsWith ("int " ++ name ++ "(") && !line.endsWith ";"

/-- Lines of one shipped C definition, from the signature through column-0 `}`.
    Prototypes end in `;` and are skipped. Does not allocate. -/
def shippedCDefLines (frag name : String) : Option (List String) :=
  let rec go (grab : Bool) (acc : List String) : List String -> Option (List String)
    | [] => none
    | line :: rest =>
      if !grab && isShippedCDefLine line name then
        go true [line] rest
      else if grab && line == "}" then
        some ((line :: acc).reverse)
      else if grab then
        go true (line :: acc) rest
      else
        go false acc rest
  go false [] (frag.splitOn "\n")

/-- Token after `return ` and before `;` or a space. Empty is none. -/
def tokenAfterReturn (line : String) : Option String :=
  match line.splitOn "return " with
  | _ :: after :: _ =>
    match after.splitOn ";" with
    | tok :: _ =>
      match tok.splitOn " " with
      | t :: _ => if t == "" then none else some t
      | [] => none
    | [] => none
  | _ => none

/-- Integer at `tok`, optional leading minus. `String.drop` is copied. -/
def intFromToken (tok : String) : Option Int :=
  if tok == "" then
    none
  else if tok.startsWith "-" then
    match String.toNat? (String.drop tok 1).copy with
    | some n => some (-(Int.ofNat n))
    | none => none
  else
    match String.toNat? tok with
    | some n => some (Int.ofNat n)
    | none => none

/-- First return after a null-slot guard. The guard line itself counts. -/
def returnAfterGuard (lines : List String) (guard : String) : Option Int :=
  let rec go (seen : Bool) : List String -> Option Int
    | [] => none
    | line :: rest =>
      let onLine :=
        match tokenAfterReturn line with
        | some tok => intFromToken tok
        | none => none
      if seen then
        match onLine with
        | some n => some n
        | none => go true rest
      else if containsStr line guard then
        match onLine with
        | some n => some n
        | none => go true rest
      else
        go false rest
  go false lines

/-- True when any line contains `needle`. -/
def linesHave (lines : List String) (needle : String) : Bool :=
  match lines with
  | [] => false
  | line :: rest => containsStr line needle || linesHave rest needle

/-- Return code of the shipped free. `guard` is the null slot (`*cell == 0`
    or `pair->left == 0` or `pair->right == 0`). The code is the fragment's
    own `return`, not a new allocator and not English prose. Pair free
    names are `..._free_left(` so they do not contain the substring
    `free(`. Require the null-slot guard instead of a libc `free(` call. -/
def shippedFreeReturn (frag name guard : String) : Option Int :=
  match shippedCDefLines frag name with
  | none => none
  | some lines =>
    if linesHave lines guard then returnAfterGuard lines guard else none

def optIntText (v : Option Int) : String :=
  match v with
  | none => "none"
  | some n => toString n

/-- Lean-reads-Lean-writes-C producer. Not a template stamp. -/
def fromLeanStageId : String := "SLAKE_FROM_LEAN_C_V0"

/-- ASCII ident: letters, digits, underscore. Non-empty. -/
def isLeanIdent (s : String) : Bool :=
  let rec go : List Char -> Bool
    | [] => true
    | c :: rest => (c.isAlphanum || c == '_') && go rest
  !s.isEmpty && go s.toList

structure ClosedNatDef where
  name : String
  value : Nat

structure ClosedBoolDef where
  name : String
  value : Bool

structure ClosedStrDef where
  name : String
  value : String

structure ClosedLeanDefs where
  nats : List ClosedNatDef
  bools : List ClosedBoolDef
  strs : List ClosedStrDef

/-- Split `def NAME : TY := RHS` on one line. NAME must be an ASCII ident. -/
def parseDefRhs (line ty : String) : Option (Prod String String) :=
  let pref := "def "
  if !line.startsWith pref then
    none
  else
    let rest := (String.drop line pref.length).copy
    let mid := " : " ++ ty ++ " := "
    match rest.splitOn mid with
    | [name, rhs] => if isLeanIdent name then some (name, rhs) else none
    | _ => none

/-- `"lit"` with no inner quotes. -/
def parseStringLit (rhs : String) : Option String :=
  let t := rhs.trimAscii.copy
  match t.splitOn "\"" with
  | [before, inner, after] =>
    if before == "" && after == "" then some inner else none
  | _ => none

/-- Closed Nat / Bool / String defs at column 0. Continuation defs are skipped. -/
def collectClosedDefs (src : String) : ClosedLeanDefs :=
  let rec go (acc : ClosedLeanDefs) : List String -> ClosedLeanDefs
    | [] => acc
    | line :: rest =>
      let acc :=
        match parseDefRhs line "Nat" with
        | some (name, rhs) =>
          match String.toNat? rhs.trimAscii.copy with
          | some n =>
            { acc with nats := acc.nats ++ [{ name := name, value := n }] }
          | none => acc
        | none =>
          match parseDefRhs line "Bool" with
          | some (name, rhs) =>
            let t := rhs.trimAscii.copy
            if t == "true" then
              { acc with bools := acc.bools ++ [{ name := name, value := true }] }
            else if t == "false" then
              { acc with bools := acc.bools ++ [{ name := name, value := false }] }
            else acc
          | none =>
            match parseDefRhs line "String" with
            | some (name, rhs) =>
              match parseStringLit rhs with
              | some v =>
                { acc with strs := acc.strs ++ [{ name := name, value := v }] }
              | none => acc
            | none => acc
      go acc rest
  go { nats := [], bools := [], strs := [] } (src.splitOn "\n")

def lookupStr (xs : List ClosedStrDef) (k : String) : Option String :=
  match xs with
  | [] => none
  | x :: rest => if x.name == k then some x.value else lookupStr rest k

def lookupNat (xs : List ClosedNatDef) (k : String) : Option Nat :=
  match xs with
  | [] => none
  | x :: rest => if x.name == k then some x.value else lookupNat rest k

/-- Repo-relative HostKernel.lean. Read as source only. Not a Lean import. -/
def hostKernelLeanRel : String := "src/systems/SystemsLean/HostKernel.lean"

/-- Repo-relative HostTerm.lean. Read as source only. Not a Lean import. -/
def hostTermLeanRel : String := "src/systems/SystemsLean/HostTerm.lean"

def hostKernelLeanPath (root : System.FilePath) : System.FilePath :=
  root / "src" / "systems" / "SystemsLean" / "HostKernel.lean"

def hostTermLeanPath (root : System.FilePath) : System.FilePath :=
  root / "src" / "systems" / "SystemsLean" / "HostTerm.lean"

/-- Fail closed unless HostKernel.lean still has operational Step / EnvState. -/
def requireHostKernelAotSource (kernelSrc termSrc : String) : IO Unit := do
  unless containsStr kernelSrc "def Step (before after : Config) : Prop :=" do
    red "HostKernel.lean missing operational Step"
    throw (IO.userError s!"{fromLeanStageId}: missing Step")
  unless containsStr kernelSrc "def stepFn : Config -> Config" do
    red "HostKernel.lean missing stepFn"
    throw (IO.userError s!"{fromLeanStageId}: missing stepFn")
  unless containsStr kernelSrc "structure EnvState where" do
    red "HostKernel.lean missing EnvState"
    throw (IO.userError s!"{fromLeanStageId}: missing EnvState")
  unless containsStr kernelSrc "inductive Config where" do
    red "HostKernel.lean missing Config"
    throw (IO.userError s!"{fromLeanStageId}: missing Config")
  unless containsStr termSrc "inductive Term where" do
    red "HostTerm.lean missing Term"
    throw (IO.userError s!"{fromLeanStageId}: missing HostTerm.Term")
  unless containsStr termSrc "inductive Cmd where" do
    red "HostTerm.lean missing Cmd"
    throw (IO.userError s!"{fromLeanStageId}: missing HostTerm.Cmd")

/-- Fail closed unless dest C has HostTerm / HostKernel / Step symbols. -/
def requireHostKernelAotDest (src : String) : IO Unit := do
  unless containsStr src "HostTerm" do
    red "dest C missing HostTerm"
    throw (IO.userError s!"{fromLeanStageId}: dest HostTerm")
  unless containsStr src "HostKernel" do
    red "dest C missing HostKernel"
    throw (IO.userError s!"{fromLeanStageId}: dest HostKernel")
  unless containsStr src "slake_HostKernel_Step" do
    red "dest C missing slake_HostKernel_Step"
    throw (IO.userError s!"{fromLeanStageId}: dest Step")
  unless containsStr src "slake_HostKernel_stepFn" do
    red "dest C missing slake_HostKernel_stepFn"
    throw (IO.userError s!"{fromLeanStageId}: dest stepFn")
  unless containsStr src "slake_HostKernel_EnvState" do
    red "dest C missing slake_HostKernel_EnvState"
    throw (IO.userError s!"{fromLeanStageId}: dest EnvState")

/-- HostTerm / HostKernel types in the producer header. No hosted libc. -/
def renderHostKernelHeader : String :=
  "/* HostTerm IR and HostKernel EnvState / Config / Step. */\n" ++
    "/* Spec 0002 Clause 3.21 Step. EnvState already migrated. */\n" ++
    "enum slake_HostTerm_HostType_tag {\n" ++
    "  SLAKE_HOSTTERM_HOSTTYPE_MULT = 0,\n" ++
    "  SLAKE_HOSTTERM_HOSTTYPE_NAT = 1,\n" ++
    "  SLAKE_HOSTTERM_HOSTTYPE_STRING = 2,\n" ++
    "  SLAKE_HOSTTERM_HOSTTYPE_BOOL = 3,\n" ++
    "  SLAKE_HOSTTERM_HOSTTYPE_OPTION = 4,\n" ++
    "  SLAKE_HOSTTERM_HOSTTYPE_NAMED = 5,\n" ++
    "  SLAKE_HOSTTERM_HOSTTYPE_ARROW = 6\n" ++
    "};\n\n" ++
    "struct slake_HostTerm_HostType {\n" ++
    "  int tag;\n" ++
    "  const struct slake_HostTerm_HostType *elem;\n" ++
    "  const char *named;\n" ++
    "  const struct slake_HostTerm_HostType *dom;\n" ++
    "  const struct slake_HostTerm_HostType *cod;\n" ++
    "};\n\n" ++
    "enum slake_HostTerm_Pat_tag {\n" ++
    "  SLAKE_HOSTTERM_PAT_WILD = 0,\n" ++
    "  SLAKE_HOSTTERM_PAT_LITNAT = 1,\n" ++
    "  SLAKE_HOSTTERM_PAT_VAR = 2,\n" ++
    "  SLAKE_HOSTTERM_PAT_CTOR0 = 3,\n" ++
    "  SLAKE_HOSTTERM_PAT_SOMEVAR = 4\n" ++
    "};\n\n" ++
    "struct slake_HostTerm_Pat {\n" ++
    "  int tag;\n" ++
    "  unsigned litnat;\n" ++
    "  const char *name;\n" ++
    "};\n\n" ++
    "enum slake_HostTerm_Term_tag {\n" ++
    "  SLAKE_HOSTTERM_TERM_VAR = 0,\n" ++
    "  SLAKE_HOSTTERM_TERM_LITNAT = 1,\n" ++
    "  SLAKE_HOSTTERM_TERM_LITSTRING = 2,\n" ++
    "  SLAKE_HOSTTERM_TERM_LITBOOL = 3,\n" ++
    "  SLAKE_HOSTTERM_TERM_CONST = 4,\n" ++
    "  SLAKE_HOSTTERM_TERM_APP = 5,\n" ++
    "  SLAKE_HOSTTERM_TERM_SOME = 6,\n" ++
    "  SLAKE_HOSTTERM_TERM_NONE = 7,\n" ++
    "  SLAKE_HOSTTERM_TERM_MATCH = 8,\n" ++
    "  SLAKE_HOSTTERM_TERM_ITE = 9,\n" ++
    "  SLAKE_HOSTTERM_TERM_STRUCTLIT = 10,\n" ++
    "  SLAKE_HOSTTERM_TERM_DECIDEEQ = 11,\n" ++
    "  SLAKE_HOSTTERM_TERM_PROJ = 12\n" ++
    "};\n\n" ++
    "struct slake_HostTerm_Arm;\n" ++
    "struct slake_HostTerm_Field;\n\n" ++
    "struct slake_HostTerm_Term {\n" ++
    "  int tag;\n" ++
    "  const char *name;\n" ++
    "  unsigned litnat;\n" ++
    "  int litbool;\n" ++
    "  const char *litstring;\n" ++
    "  const struct slake_HostTerm_Term *fn;\n" ++
    "  const struct slake_HostTerm_Term *arg;\n" ++
    "  const struct slake_HostTerm_Term *inner;\n" ++
    "  const struct slake_HostTerm_Arm *arms;\n" ++
    "  const struct slake_HostTerm_Term *c;\n" ++
    "  const struct slake_HostTerm_Term *t;\n" ++
    "  const struct slake_HostTerm_Term *e;\n" ++
    "  const struct slake_HostTerm_Field *fields;\n" ++
    "  const char *field;\n" ++
    "  const struct slake_HostTerm_Term *lhs;\n" ++
    "  const struct slake_HostTerm_Term *rhs;\n" ++
    "};\n\n" ++
    "struct slake_HostTerm_Arm {\n" ++
    "  struct slake_HostTerm_Pat pat;\n" ++
    "  const struct slake_HostTerm_Term *body;\n" ++
    "  const struct slake_HostTerm_Arm *next;\n" ++
    "};\n\n" ++
    "struct slake_HostTerm_Field {\n" ++
    "  const char *name;\n" ++
    "  const struct slake_HostTerm_Term *tm;\n" ++
    "  const struct slake_HostTerm_Field *next;\n" ++
    "};\n\n" ++
    "struct slake_HostTerm_Ctor {\n" ++
    "  const char *name;\n" ++
    "  const struct slake_HostTerm_Ctor *next;\n" ++
    "};\n\n" ++
    "struct slake_HostTerm_FieldDecl {\n" ++
    "  const char *name;\n" ++
    "  const struct slake_HostTerm_HostType *ty;\n" ++
    "  const struct slake_HostTerm_FieldDecl *next;\n" ++
    "};\n\n" ++
    "struct slake_HostTerm_Binder {\n" ++
    "  const char *name;\n" ++
    "  const struct slake_HostTerm_HostType *ty;\n" ++
    "  const struct slake_HostTerm_Binder *next;\n" ++
    "};\n\n" ++
    "enum slake_HostTerm_Cmd_tag {\n" ++
    "  SLAKE_HOSTTERM_CMD_IMPORTMODULE = 0,\n" ++
    "  SLAKE_HOSTTERM_CMD_NAMESPACE = 1,\n" ++
    "  SLAKE_HOSTTERM_CMD_ENDNAMESPACE = 2,\n" ++
    "  SLAKE_HOSTTERM_CMD_OPENNS = 3,\n" ++
    "  SLAKE_HOSTTERM_CMD_INDUCTIVE = 4,\n" ++
    "  SLAKE_HOSTTERM_CMD_DEF = 5,\n" ++
    "  SLAKE_HOSTTERM_CMD_CHECK = 6,\n" ++
    "  SLAKE_HOSTTERM_CMD_STRUCTURE = 7,\n" ++
    "  SLAKE_HOSTTERM_CMD_DEFBIND = 8\n" ++
    "};\n\n" ++
    "struct slake_HostTerm_Cmd {\n" ++
    "  int tag;\n" ++
    "  const char *name;\n" ++
    "  const struct slake_HostTerm_HostType *ty;\n" ++
    "  const struct slake_HostTerm_Term *body;\n" ++
    "  const struct slake_HostTerm_Term *tm;\n" ++
    "  const struct slake_HostTerm_Ctor *ctors;\n" ++
    "  const struct slake_HostTerm_FieldDecl *fields;\n" ++
    "  const struct slake_HostTerm_Binder *binders;\n" ++
    "  const struct slake_HostTerm_HostType *ret;\n" ++
    "  const struct slake_HostTerm_Cmd *next;\n" ++
    "};\n\n" ++
    "struct slake_HostKernel_EnvEntry {\n" ++
    "  const char *name;\n" ++
    "  const struct slake_HostTerm_HostType *ty;\n" ++
    "  const struct slake_HostKernel_EnvEntry *next;\n" ++
    "};\n\n" ++
    "struct slake_HostKernel_DefEntry {\n" ++
    "  const char *name;\n" ++
    "  const char *binder;\n" ++
    "  const struct slake_HostTerm_Term *body;\n" ++
    "  const struct slake_HostKernel_DefEntry *next;\n" ++
    "};\n\n" ++
    "struct slake_HostKernel_StructField {\n" ++
    "  const char *name;\n" ++
    "  const struct slake_HostTerm_HostType *ty;\n" ++
    "  const struct slake_HostKernel_StructField *next;\n" ++
    "};\n\n" ++
    "struct slake_HostKernel_StructEntry {\n" ++
    "  const char *name;\n" ++
    "  const struct slake_HostKernel_StructField *fields;\n" ++
    "  const struct slake_HostKernel_StructEntry *next;\n" ++
    "};\n\n" ++
    "struct slake_HostKernel_EnvState {\n" ++
    "  const struct slake_HostKernel_EnvEntry *env;\n" ++
    "  const struct slake_HostKernel_DefEntry *defs;\n" ++
    "  const struct slake_HostKernel_StructEntry *ss;\n" ++
    "};\n\n" ++
    "enum slake_HostKernel_Config_tag {\n" ++
    "  SLAKE_HOSTKERNEL_CONFIG_GO = 0,\n" ++
    "  SLAKE_HOSTKERNEL_CONFIG_DONE = 1,\n" ++
    "  SLAKE_HOSTKERNEL_CONFIG_FAULT = 2\n" ++
    "};\n\n" ++
    "enum slake_HostKernel_Fault {\n" ++
    "  SLAKE_HOSTKERNEL_FAULT_ILLEGAL = 0\n" ++
    "};\n\n" ++
    "struct slake_HostKernel_Config {\n" ++
    "  int tag;\n" ++
    "  struct slake_HostKernel_EnvState st;\n" ++
    "  const struct slake_HostTerm_Cmd *rest;\n" ++
    "  int fault;\n" ++
    "};\n\n" ++
    "unsigned slake_HostKernel_kernelFuel(void);\n" ++
    "int slake_HostTerm_nameOk(const char *name);\n" ++
    "int slake_HostTerm_hostTypeOk(const struct slake_HostTerm_HostType *ty);\n" ++
    "int slake_HostTerm_patOk(const struct slake_HostTerm_Pat *p);\n" ++
    "int slake_HostTerm_termOkN(unsigned fuel, const struct slake_HostTerm_Term *t);\n" ++
    "int slake_HostKernel_evalInStep(" ++
      "const struct slake_HostKernel_DefEntry *defs, " ++
      "const struct slake_HostTerm_Cmd *c);\n" ++
    "int slake_HostKernel_checkCmdN(unsigned fuel, " ++
      "struct slake_HostKernel_EnvState st, " ++
      "const struct slake_HostTerm_Cmd *c, " ++
      "struct slake_HostKernel_EnvState *out);\n" ++
    "struct slake_HostKernel_Config slake_HostKernel_stepFn(" ++
      "struct slake_HostKernel_Config before);\n" ++
    "int slake_HostKernel_Step(struct slake_HostKernel_Config before, " ++
      "struct slake_HostKernel_Config after);\n" ++
    "int slake_HostKernel_isFault(struct slake_HostKernel_Config c);\n"

/-- Residual-free HostTerm well-formedness plus HostKernel operational Step.
    checkCmdN is the typer decision on one command. evalInStep is always 1
    (HostKernelReduce.evalInStep_true). Step is after = stepFn(before).
    Cite HostKernel.lean:821. No hosted libc. -/
def renderHostKernelSource (cellAlloc : String) : String :=
  "/* HostTerm IR well-formedness and HostKernel operational Step. */\n" ++
    "/* Spec 0002 Clause 3.21 Step. EnvState already migrated. */\n\n" ++
    "static int slake_host_streq(const char *a, const char *b)\n" ++
    "{\n" ++
    "  unsigned i;\n" ++
    "  if (a == 0 || b == 0) {\n" ++
    "    return a == b;\n" ++
    "  }\n" ++
    "  i = 0;\n" ++
    "  while (a[i] != 0 && b[i] != 0) {\n" ++
    "    if (a[i] != b[i]) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    i = i + 1;\n" ++
    "  }\n" ++
    "  return a[i] == 0 && b[i] == 0;\n" ++
    "}\n\n" ++
    "int slake_HostTerm_nameOk(const char *name)\n" ++
    "{\n" ++
    "  if (name == 0) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  return name[0] != 0;\n" ++
    "}\n\n" ++
    "int slake_HostTerm_hostTypeOk(const struct slake_HostTerm_HostType *ty)\n" ++
    "{\n" ++
    "  if (ty == 0) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  if (ty->tag == SLAKE_HOSTTERM_HOSTTYPE_MULT) {\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  if (ty->tag == SLAKE_HOSTTERM_HOSTTYPE_NAT) {\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  if (ty->tag == SLAKE_HOSTTERM_HOSTTYPE_STRING) {\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  if (ty->tag == SLAKE_HOSTTERM_HOSTTYPE_BOOL) {\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  if (ty->tag == SLAKE_HOSTTERM_HOSTTYPE_OPTION) {\n" ++
    "    return slake_HostTerm_hostTypeOk(ty->elem);\n" ++
    "  }\n" ++
    "  if (ty->tag == SLAKE_HOSTTERM_HOSTTYPE_NAMED) {\n" ++
    "    return slake_HostTerm_nameOk(ty->named);\n" ++
    "  }\n" ++
    "  if (ty->tag == SLAKE_HOSTTERM_HOSTTYPE_ARROW) {\n" ++
    "    if (slake_HostTerm_hostTypeOk(ty->dom) == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    return slake_HostTerm_hostTypeOk(ty->cod);\n" ++
    "  }\n" ++
    "  return 0;\n" ++
    "}\n\n" ++
    "int slake_HostTerm_patOk(const struct slake_HostTerm_Pat *p)\n" ++
    "{\n" ++
    "  if (p == 0) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  if (p->tag == SLAKE_HOSTTERM_PAT_WILD) {\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  if (p->tag == SLAKE_HOSTTERM_PAT_LITNAT) {\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  if (p->tag == SLAKE_HOSTTERM_PAT_VAR) {\n" ++
    "    return slake_HostTerm_nameOk(p->name);\n" ++
    "  }\n" ++
    "  if (p->tag == SLAKE_HOSTTERM_PAT_CTOR0) {\n" ++
    "    return slake_HostTerm_nameOk(p->name);\n" ++
    "  }\n" ++
    "  if (p->tag == SLAKE_HOSTTERM_PAT_SOMEVAR) {\n" ++
    "    return slake_HostTerm_nameOk(p->name);\n" ++
    "  }\n" ++
    "  return 0;\n" ++
    "}\n\n" ++
    "int slake_HostTerm_termOkN(unsigned fuel, const struct slake_HostTerm_Term *t)\n" ++
    "{\n" ++
    "  const struct slake_HostTerm_Arm *arm;\n" ++
    "  const struct slake_HostTerm_Field *field;\n" ++
    "  unsigned next;\n" ++
    "  if (fuel == 0) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  if (t == 0) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  next = fuel - 1u;\n" ++
    "  if (t->tag == SLAKE_HOSTTERM_TERM_VAR) {\n" ++
    "    return slake_HostTerm_nameOk(t->name);\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_HOSTTERM_TERM_LITNAT) {\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_HOSTTERM_TERM_LITSTRING) {\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_HOSTTERM_TERM_LITBOOL) {\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_HOSTTERM_TERM_CONST) {\n" ++
    "    return slake_HostTerm_nameOk(t->name);\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_HOSTTERM_TERM_APP) {\n" ++
    "    if (slake_HostTerm_termOkN(next, t->fn) == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    return slake_HostTerm_termOkN(next, t->arg);\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_HOSTTERM_TERM_SOME) {\n" ++
    "    return slake_HostTerm_termOkN(next, t->inner);\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_HOSTTERM_TERM_NONE) {\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_HOSTTERM_TERM_MATCH) {\n" ++
    "    if (slake_HostTerm_termOkN(next, t->inner) == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    if (t->arms == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    arm = t->arms;\n" ++
    "    while (arm != 0) {\n" ++
    "      if (slake_HostTerm_patOk(&arm->pat) == 0) {\n" ++
    "        return 0;\n" ++
    "      }\n" ++
    "      if (slake_HostTerm_termOkN(next, arm->body) == 0) {\n" ++
    "        return 0;\n" ++
    "      }\n" ++
    "      arm = arm->next;\n" ++
    "    }\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_HOSTTERM_TERM_ITE) {\n" ++
    "    if (slake_HostTerm_termOkN(next, t->c) == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    if (slake_HostTerm_termOkN(next, t->t) == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    return slake_HostTerm_termOkN(next, t->e);\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_HOSTTERM_TERM_STRUCTLIT) {\n" ++
    "    if (t->fields == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    field = t->fields;\n" ++
    "    while (field != 0) {\n" ++
    "      if (slake_HostTerm_nameOk(field->name) == 0) {\n" ++
    "        return 0;\n" ++
    "      }\n" ++
    "      if (slake_HostTerm_termOkN(next, field->tm) == 0) {\n" ++
    "        return 0;\n" ++
    "      }\n" ++
    "      field = field->next;\n" ++
    "    }\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_HOSTTERM_TERM_DECIDEEQ) {\n" ++
    "    if (slake_HostTerm_termOkN(next, t->lhs) == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    return slake_HostTerm_termOkN(next, t->rhs);\n" ++
    "  }\n" ++
    "  if (t->tag == SLAKE_HOSTTERM_TERM_PROJ) {\n" ++
    "    if (slake_HostTerm_termOkN(next, t->inner) == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    return slake_HostTerm_nameOk(t->field);\n" ++
    "  }\n" ++
    "  return 0;\n" ++
    "}\n\n" ++
    "unsigned slake_HostKernel_kernelFuel(void)\n" ++
    "{\n" ++
    "  return 64u;\n" ++
    "}\n\n" ++
    "int slake_HostKernel_isFault(struct slake_HostKernel_Config c)\n" ++
    "{\n" ++
    "  return c.tag == SLAKE_HOSTKERNEL_CONFIG_FAULT;\n" ++
    "}\n\n" ++
    "int slake_HostKernel_evalInStep(" ++
      "const struct slake_HostKernel_DefEntry *defs, " ++
      "const struct slake_HostTerm_Cmd *c)\n" ++
    "{\n" ++
    "  if (defs == 0) {\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  if (c == 0) {\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  return 1;\n" ++
    "}\n\n" ++
    "static struct slake_HostKernel_EnvEntry *slake_HostKernel_consEnv(" ++
      "const char *name, const struct slake_HostTerm_HostType *ty, " ++
      "const struct slake_HostKernel_EnvEntry *next)\n" ++
    "{\n" ++
    "  unsigned char *raw;\n" ++
    "  struct slake_HostKernel_EnvEntry *e;\n" ++
    "  raw = " ++ cellAlloc ++
      "((unsigned)sizeof(struct slake_HostKernel_EnvEntry));\n" ++
    "  if (raw == 0) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  e = (struct slake_HostKernel_EnvEntry *)raw;\n" ++
    "  e->name = name;\n" ++
    "  e->ty = ty;\n" ++
    "  e->next = next;\n" ++
    "  return e;\n" ++
    "}\n\n" ++
    "static struct slake_HostKernel_DefEntry *slake_HostKernel_consDef(" ++
      "const char *name, const char *binder, " ++
      "const struct slake_HostTerm_Term *body, " ++
      "const struct slake_HostKernel_DefEntry *next)\n" ++
    "{\n" ++
    "  unsigned char *raw;\n" ++
    "  struct slake_HostKernel_DefEntry *d;\n" ++
    "  raw = " ++ cellAlloc ++
      "((unsigned)sizeof(struct slake_HostKernel_DefEntry));\n" ++
    "  if (raw == 0) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  d = (struct slake_HostKernel_DefEntry *)raw;\n" ++
    "  d->name = name;\n" ++
    "  d->binder = binder;\n" ++
    "  d->body = body;\n" ++
    "  d->next = next;\n" ++
    "  return d;\n" ++
    "}\n\n" ++
    "static struct slake_HostTerm_HostType *slake_HostKernel_namedType(" ++
      "const char *name)\n" ++
    "{\n" ++
    "  unsigned char *raw;\n" ++
    "  struct slake_HostTerm_HostType *ty;\n" ++
    "  raw = " ++ cellAlloc ++
      "((unsigned)sizeof(struct slake_HostTerm_HostType));\n" ++
    "  if (raw == 0) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  ty = (struct slake_HostTerm_HostType *)raw;\n" ++
    "  ty->tag = SLAKE_HOSTTERM_HOSTTYPE_NAMED;\n" ++
    "  ty->elem = 0;\n" ++
    "  ty->named = name;\n" ++
    "  ty->dom = 0;\n" ++
    "  ty->cod = 0;\n" ++
    "  return ty;\n" ++
    "}\n\n" ++
    "static const struct slake_HostTerm_HostType slake_HostTerm_type_mult = {\n" ++
    "  SLAKE_HOSTTERM_HOSTTYPE_MULT, 0, 0, 0, 0\n" ++
    "};\n\n" ++
    "static struct slake_HostKernel_EnvEntry *slake_HostKernel_addCtors(" ++
      "const struct slake_HostKernel_EnvEntry *env, " ++
      "const struct slake_HostTerm_HostType *ty, " ++
      "const struct slake_HostTerm_Ctor *ctors)\n" ++
    "{\n" ++
    "  struct slake_HostKernel_EnvEntry *e;\n" ++
    "  const struct slake_HostKernel_EnvEntry *next;\n" ++
    "  const struct slake_HostTerm_Ctor *c;\n" ++
    "  e = 0;\n" ++
    "  next = env;\n" ++
    "  c = ctors;\n" ++
    "  while (c != 0) {\n" ++
    "    e = slake_HostKernel_consEnv(c->name, ty, next);\n" ++
    "    if (e == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    next = e;\n" ++
    "    c = c->next;\n" ++
    "  }\n" ++
    "  return e;\n" ++
    "}\n\n" ++
    "static struct slake_HostKernel_StructField *slake_HostKernel_copyFields(" ++
      "const struct slake_HostTerm_FieldDecl *fields)\n" ++
    "{\n" ++
    "  unsigned char *raw;\n" ++
    "  struct slake_HostKernel_StructField *head;\n" ++
    "  struct slake_HostKernel_StructField *cur;\n" ++
    "  struct slake_HostKernel_StructField *prev;\n" ++
    "  const struct slake_HostTerm_FieldDecl *f;\n" ++
    "  head = 0;\n" ++
    "  prev = 0;\n" ++
    "  f = fields;\n" ++
    "  while (f != 0) {\n" ++
    "    raw = " ++ cellAlloc ++
      "((unsigned)sizeof(struct slake_HostKernel_StructField));\n" ++
    "    if (raw == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    cur = (struct slake_HostKernel_StructField *)raw;\n" ++
    "    cur->name = f->name;\n" ++
    "    cur->ty = f->ty;\n" ++
    "    cur->next = 0;\n" ++
    "    if (prev == 0) {\n" ++
    "      head = cur;\n" ++
    "    } else {\n" ++
    "      prev->next = cur;\n" ++
    "    }\n" ++
    "    prev = cur;\n" ++
    "    f = f->next;\n" ++
    "  }\n" ++
    "  return head;\n" ++
    "}\n\n" ++
    "int slake_HostKernel_checkCmdN(unsigned fuel, " ++
      "struct slake_HostKernel_EnvState st, " ++
      "const struct slake_HostTerm_Cmd *c, " ++
      "struct slake_HostKernel_EnvState *out)\n" ++
    "{\n" ++
    "  struct slake_HostKernel_EnvEntry *env;\n" ++
    "  struct slake_HostKernel_DefEntry *defs;\n" ++
    "  struct slake_HostKernel_StructEntry *ss;\n" ++
    "  struct slake_HostKernel_StructField *fs;\n" ++
    "  const struct slake_HostTerm_HostType *ity;\n" ++
    "  const struct slake_HostTerm_Binder *b;\n" ++
    "  const char *binder;\n" ++
    "  unsigned char *raw;\n" ++
    "  if (fuel == 0 || c == 0 || out == 0) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  *out = st;\n" ++
    "  if (c->tag == SLAKE_HOSTTERM_CMD_IMPORTMODULE) {\n" ++
    "    return slake_HostTerm_nameOk(c->name);\n" ++
    "  }\n" ++
    "  if (c->tag == SLAKE_HOSTTERM_CMD_NAMESPACE) {\n" ++
    "    return slake_HostTerm_nameOk(c->name);\n" ++
    "  }\n" ++
    "  if (c->tag == SLAKE_HOSTTERM_CMD_ENDNAMESPACE) {\n" ++
    "    return slake_HostTerm_nameOk(c->name);\n" ++
    "  }\n" ++
    "  if (c->tag == SLAKE_HOSTTERM_CMD_OPENNS) {\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  if (c->tag == SLAKE_HOSTTERM_CMD_INDUCTIVE) {\n" ++
    "    if (c->ctors == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    if (slake_HostTerm_nameOk(c->name) == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    if (slake_host_streq(c->name, \"Mult\")) {\n" ++
    "      ity = &slake_HostTerm_type_mult;\n" ++
    "    } else {\n" ++
    "      ity = slake_HostKernel_namedType(c->name);\n" ++
    "      if (ity == 0) {\n" ++
    "        return 0;\n" ++
    "      }\n" ++
    "    }\n" ++
    "    env = slake_HostKernel_addCtors(st.env, ity, c->ctors);\n" ++
    "    if (env == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    out->env = env;\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  if (c->tag == SLAKE_HOSTTERM_CMD_DEF) {\n" ++
    "    if (c->ty == 0 || c->body == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    if (slake_HostTerm_nameOk(c->name) == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    if (slake_HostTerm_hostTypeOk(c->ty) == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    if (slake_HostTerm_termOkN(fuel, c->body) == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    env = slake_HostKernel_consEnv(c->name, c->ty, st.env);\n" ++
    "    if (env == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    defs = slake_HostKernel_consDef(c->name, \"\", c->body, st.defs);\n" ++
    "    if (defs == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    out->env = env;\n" ++
    "    out->defs = defs;\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  if (c->tag == SLAKE_HOSTTERM_CMD_CHECK) {\n" ++
    "    if (c->tm == 0 || c->ty == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    if (slake_HostTerm_hostTypeOk(c->ty) == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    return slake_HostTerm_termOkN(fuel, c->tm);\n" ++
    "  }\n" ++
    "  if (c->tag == SLAKE_HOSTTERM_CMD_STRUCTURE) {\n" ++
    "    if (c->fields == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    if (slake_HostTerm_nameOk(c->name) == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    fs = slake_HostKernel_copyFields(c->fields);\n" ++
    "    if (fs == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    raw = " ++ cellAlloc ++
      "((unsigned)sizeof(struct slake_HostKernel_StructEntry));\n" ++
    "    if (raw == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    ss = (struct slake_HostKernel_StructEntry *)raw;\n" ++
    "    ss->name = c->name;\n" ++
    "    ss->fields = fs;\n" ++
    "    ss->next = st.ss;\n" ++
    "    out->ss = ss;\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  if (c->tag == SLAKE_HOSTTERM_CMD_DEFBIND) {\n" ++
    "    if (c->binders == 0 || c->ret == 0 || c->body == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    if (slake_HostTerm_nameOk(c->name) == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    if (slake_HostTerm_hostTypeOk(c->ret) == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    if (slake_HostTerm_termOkN(fuel, c->body) == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    b = c->binders;\n" ++
    "    binder = b->name;\n" ++
    "    env = slake_HostKernel_consEnv(c->name, c->ret, st.env);\n" ++
    "    if (env == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    defs = slake_HostKernel_consDef(c->name, binder, c->body, st.defs);\n" ++
    "    if (defs == 0) {\n" ++
    "      return 0;\n" ++
    "    }\n" ++
    "    out->env = env;\n" ++
    "    out->defs = defs;\n" ++
    "    return 1;\n" ++
    "  }\n" ++
    "  return 0;\n" ++
    "}\n\n" ++
    "static int slake_HostKernel_configEq(" ++
      "struct slake_HostKernel_Config a, struct slake_HostKernel_Config b)\n" ++
    "{\n" ++
    "  if (a.tag != b.tag) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  if (a.st.env != b.st.env) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  if (a.st.defs != b.st.defs) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  if (a.st.ss != b.st.ss) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  if (a.rest != b.rest) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  return a.fault == b.fault;\n" ++
    "}\n\n" ++
    "struct slake_HostKernel_Config slake_HostKernel_stepFn(" ++
      "struct slake_HostKernel_Config before)\n" ++
    "{\n" ++
    "  struct slake_HostKernel_Config after;\n" ++
    "  struct slake_HostKernel_EnvState st2;\n" ++
    "  after = before;\n" ++
    "  if (before.tag == SLAKE_HOSTKERNEL_CONFIG_FAULT) {\n" ++
    "    return before;\n" ++
    "  }\n" ++
    "  if (before.tag == SLAKE_HOSTKERNEL_CONFIG_DONE) {\n" ++
    "    return before;\n" ++
    "  }\n" ++
    "  if (before.rest == 0) {\n" ++
    "    after.tag = SLAKE_HOSTKERNEL_CONFIG_DONE;\n" ++
    "    after.rest = 0;\n" ++
    "    after.fault = 0;\n" ++
    "    return after;\n" ++
    "  }\n" ++
    "  if (slake_HostKernel_checkCmdN(slake_HostKernel_kernelFuel(), " ++
      "before.st, before.rest, &st2) == 0) {\n" ++
    "    after.tag = SLAKE_HOSTKERNEL_CONFIG_FAULT;\n" ++
    "    after.fault = SLAKE_HOSTKERNEL_FAULT_ILLEGAL;\n" ++
    "    after.rest = 0;\n" ++
    "    return after;\n" ++
    "  }\n" ++
    "  if (slake_HostKernel_evalInStep(st2.defs, before.rest) == 0) {\n" ++
    "    after.tag = SLAKE_HOSTKERNEL_CONFIG_FAULT;\n" ++
    "    after.fault = SLAKE_HOSTKERNEL_FAULT_ILLEGAL;\n" ++
    "    after.rest = 0;\n" ++
    "    return after;\n" ++
    "  }\n" ++
    "  after.tag = SLAKE_HOSTKERNEL_CONFIG_GO;\n" ++
    "  after.st = st2;\n" ++
    "  after.rest = before.rest->next;\n" ++
    "  after.fault = 0;\n" ++
    "  return after;\n" ++
    "}\n\n" ++
    "int slake_HostKernel_Step(struct slake_HostKernel_Config before, " ++
      "struct slake_HostKernel_Config after)\n" ++
    "{\n" ++
    "  return slake_HostKernel_configEq(slake_HostKernel_stepFn(before), after);\n" ++
    "}\n\n"

def renderNatFn (d : ClosedNatDef) : String :=
  "unsigned slake_from_lean_" ++ d.name ++ "(void)\n" ++
    "{\n" ++
    "  return " ++ toString d.value ++ "u;\n" ++
    "}\n\n"

def renderBoolFn (d : ClosedBoolDef) : String :=
  "int slake_from_lean_" ++ d.name ++ "(void)\n" ++
    "{\n" ++
    "  return " ++ (if d.value then "1" else "0") ++ ";\n" ++
    "}\n\n"

def renderNatFns : List ClosedNatDef -> String
  | [] => ""
  | d :: rest => renderNatFn d ++ renderNatFns rest

def renderBoolFns : List ClosedBoolDef -> String
  | [] => ""
  | d :: rest => renderBoolFn d ++ renderBoolFns rest

/-- Bump allocate and matching free. Second free of a null slot returns -1. -/
def renderBumpRuntime (allocName freeName : String) : String :=
  "static unsigned char slake_from_lean_arena[4096];\n" ++
    "static unsigned slake_from_lean_used;\n\n" ++
    "unsigned char *" ++ allocName ++ "(unsigned n)\n" ++
    "{\n" ++
    "  unsigned need;\n" ++
    "  unsigned char *p;\n" ++
    "  need = n;\n" ++
    "  if (need == 0) {\n" ++
    "    need = 1;\n" ++
    "  }\n" ++
    "  if (slake_from_lean_used + need > 4096) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  p = slake_from_lean_arena + slake_from_lean_used;\n" ++
    "  slake_from_lean_used = slake_from_lean_used + need;\n" ++
    "  return p;\n" ++
    "}\n\n" ++
    "int " ++ freeName ++ "(unsigned char **cell)\n" ++
    "{\n" ++
    "  if (cell == 0) {\n" ++
    "    return -1;\n" ++
    "  }\n" ++
    "  if (*cell == 0) {\n" ++
    "    return -1;\n" ++
    "  }\n" ++
    "  *cell = 0;\n" ++
    "  return 0;\n" ++
    "}\n\n"

/-- Pair runtime bodies. Struct type lives in the producer header. -/
def renderPairRuntime (allocName cellAlloc freeLeft freeRight : String) : String :=
  "static struct slake_from_lean_pair slake_from_lean_pair_slot;\n" ++
    "static int slake_from_lean_pair_live;\n\n" ++
    "struct slake_from_lean_pair *" ++ allocName ++ "(unsigned n)\n" ++
    "{\n" ++
    "  unsigned char *a;\n" ++
    "  unsigned char *b;\n" ++
    "  if (slake_from_lean_pair_live != 0) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  a = " ++ cellAlloc ++ "(n);\n" ++
    "  b = " ++ cellAlloc ++ "(n);\n" ++
    "  if (a == 0 || b == 0) {\n" ++
    "    return 0;\n" ++
    "  }\n" ++
    "  slake_from_lean_pair_slot.left = a;\n" ++
    "  slake_from_lean_pair_slot.right = b;\n" ++
    "  slake_from_lean_pair_live = 1;\n" ++
    "  return &slake_from_lean_pair_slot;\n" ++
    "}\n\n" ++
    "int " ++ freeLeft ++ "(struct slake_from_lean_pair *pair)\n" ++
    "{\n" ++
    "  if (pair == 0) {\n" ++
    "    return -1;\n" ++
    "  }\n" ++
    "  if (pair->left == 0) {\n" ++
    "    return -1;\n" ++
    "  }\n" ++
    "  pair->left = 0;\n" ++
    "  return 0;\n" ++
    "}\n\n" ++
    "int " ++ freeRight ++ "(struct slake_from_lean_pair *pair)\n" ++
    "{\n" ++
    "  if (pair == 0) {\n" ++
    "    return -1;\n" ++
    "  }\n" ++
    "  if (pair->right == 0) {\n" ++
    "    return -1;\n" ++
    "  }\n" ++
    "  pair->right = 0;\n" ++
    "  return 0;\n" ++
    "}\n\n"

def renderNatProto (d : ClosedNatDef) : String :=
  "unsigned slake_from_lean_" ++ d.name ++ "(void);\n"

def renderBoolProto (d : ClosedBoolDef) : String :=
  "int slake_from_lean_" ++ d.name ++ "(void);\n"

def renderNatProtos : List ClosedNatDef -> String
  | [] => ""
  | d :: rest => renderNatProto d ++ renderNatProtos rest

def renderBoolProtos : List ClosedBoolDef -> String
  | [] => ""
  | d :: rest => renderBoolProto d ++ renderBoolProtos rest

/-- Producer header matching renderFromLean. No hosted libc includes. -/
def renderFromLeanHeader (cellAlloc cellFree pairAlloc pairFreeL pairFreeR : String)
    (defs : ClosedLeanDefs) : String :=
  "/* SPDX-License-Identifier: Unlicense */\n" ++
    "/* SLAKE_FROM_LEAN_C_V0 -- Lean 4.37.1 producer header. */\n" ++
    "/* SLAKE_EMIT_FREESTANDING_C_V0. UNIT_SURFACE. RUNTIME-FS. no product GC. */\n" ++
    "/* not Lean managed runtime. product residual free. not PROVABLY. */\n" ++
    "/* Spec 0002 Clause 4.1 item 3. Clause 4.2 items 2, 4, 5. Clause 3.21 Step. */\n" ++
    "/* HostTerm IR. HostKernel EnvState / stepFn / Step. Not a template stamp. */\n" ++
    "#ifndef SLAKE_FREESTANDING_H\n" ++
    "#define SLAKE_FREESTANDING_H\n\n" ++
    "#ifdef __cplusplus\n" ++
    "extern \"C\" {\n" ++
    "#endif\n\n" ++
    "struct slake_from_lean_pair {\n" ++
    "  unsigned char *left;\n" ++
    "  unsigned char *right;\n" ++
    "};\n\n" ++
    "unsigned char *" ++ cellAlloc ++ "(unsigned n);\n" ++
    "int " ++ cellFree ++ "(unsigned char **cell);\n" ++
    "struct slake_from_lean_pair *" ++ pairAlloc ++ "(unsigned n);\n" ++
    "int " ++ pairFreeL ++ "(struct slake_from_lean_pair *pair);\n" ++
    "int " ++ pairFreeR ++ "(struct slake_from_lean_pair *pair);\n" ++
    renderNatProtos defs.nats ++
    renderBoolProtos defs.bools ++
    "\n" ++
    renderHostKernelHeader ++
    "\n#ifdef __cplusplus\n" ++
    "}\n" ++
    "#endif\n\n" ++
    "#endif\n"

def renderFromLean (leanPath : String) (defs : ClosedLeanDefs)
    (cellAlloc cellFree pairAlloc pairFreeL pairFreeR : String) : String :=
  "/* SPDX-License-Identifier: Unlicense */\n" ++
    "/* SLAKE_FROM_LEAN_C_V0 -- Lean 4.37.1 producer output. */\n" ++
    "/* SLAKE_EMIT_FREESTANDING_C_V0. UNIT_SURFACE. RUNTIME-FS. no product GC. */\n" ++
    "/* not Lean managed runtime. product residual free. not PROVABLY. */\n" ++
    "/* Spec 0002 Clause 4.1 item 3. Clause 4.2 items 2, 4, 5. Clause 3.21 Step. */\n" ++
    "/* HostTerm IR. HostKernel EnvState / stepFn / Step. Not a template stamp. */\n" ++
    "/* source: " ++ leanPath ++ " */\n" ++
    "/* HostKernel source: src/systems/SystemsLean/HostKernel.lean */\n" ++
    "/* HostTerm source: src/systems/SystemsLean/HostTerm.lean */\n" ++
    "#include \"slake_freestanding.h\"\n\n" ++
    renderBumpRuntime cellAlloc cellFree ++
    renderPairRuntime pairAlloc cellAlloc pairFreeL pairFreeR ++
    renderNatFns defs.nats ++
    renderBoolFns defs.bools ++
    renderHostKernelSource cellAlloc

/-- Same list as nix/systems-emit-wire/residual-free-measure.nix
    forbiddenManagedResidual. Case-sensitive exact substrings. Bare "GC" is
    not in that list (honesty comments may say "no product GC"). -/
def residualForbidden : List String :=
  ["lean_object", "lean_inc", "lean_dec(", "lean_alloc_object",
    "lean_alloc_small", "lean_initialize", "lean_init_task_manager",
    "lean_runtime", "lean/lean.h", "#include <lean", "#include \"lean",
    "libleanrt", "libInit_shared", "GC_malloc", "GC_gcollect", "GC_INIT",
    "GC_init", "boehm_gc", "libgc.so", "#include <gmp", "#include \"gmp",
    "mpz_init", "mpq_init", "pthread_create", "pthread_join",
    "#include <stdio.h>", "#include <stdlib.h>", "#include <string.h>",
    "#include <pthread.h>"]

def firstForbidden (src : String) : List String -> Option String
  | [] => none
  | n :: rest => if containsStr src n then some n else firstForbidden src rest

/-- Fail closed when producer or dest bytes contain a residual token. -/
def requireResidualFree (label : String) (src : String) : IO Unit := do
  if src.isEmpty then
    red s!"{label} is empty"
    throw (IO.userError s!"{fromLeanStageId}: empty {label}")
  match firstForbidden src residualForbidden with
  | some tok =>
    red s!"{label} contains residual token {tok}"
    throw (IO.userError s!"{fromLeanStageId}: residual {tok}")
  | none => pure ()

def emitDestDir (root : System.FilePath) : System.FilePath :=
  root / "src" / "systems" / "emit"

def releaseDestDir (root : System.FilePath) : System.FilePath :=
  root / "out" / "freestanding-c"

/-- Write the same bytes to emit and release dests. Fail closed on residual
    tokens or dest mismatch. -/
def writeSameBytesToBothDests (root : System.FilePath) (name : String)
    (bytes : String) : IO Unit := do
  requireResidualFree s!"producer {name}" bytes
  let emitDir := emitDestDir root
  let releaseDir := releaseDestDir root
  let a := emitDir / name
  let b := releaseDir / name
  IO.FS.createDirAll emitDir
  IO.FS.createDirAll releaseDir
  IO.FS.writeFile a bytes
  IO.FS.writeFile b bytes
  let wa <- IO.FS.readFile a
  let wb <- IO.FS.readFile b
  unless wa == bytes do
    red s!"{a} bytes differ from producer"
    throw (IO.userError s!"{fromLeanStageId}: {name} emit dest")
  unless wb == bytes do
    red s!"{b} bytes differ from producer"
    throw (IO.userError s!"{fromLeanStageId}: {name} release dest")
  unless wa == wb do
    red s!"{name} dest bytes differ"
    throw (IO.userError s!"{fromLeanStageId}: {name} dest mismatch")
  requireResidualFree s!"written {a}" wa
  requireResidualFree s!"written {b}" wb

def requireCIdent (label : String) (opt : Option String) (fallback : String)
    : IO String := do
  match opt with
  | none => pure fallback
  | some s =>
    unless isLeanIdent s do
      red s!"{label} is not a C ident: {s}"
      throw (IO.userError s!"{fromLeanStageId}: bad ident {label}")
    pure s

/-- Read Lean, generate residual-free C and header, write BOTH product dests.
    Optional extraOut is a third copy of the C bytes only. -/
def emitFromLean (root leanPath : System.FilePath)
    (extraOut : Option System.FilePath) : IO Unit := do
  requireFile leanPath "Lean source for from-lean producer"
  let kernelPath := hostKernelLeanPath root
  let termPath := hostTermLeanPath root
  requireFile kernelPath "HostKernel.lean source for from-lean producer"
  requireFile termPath "HostTerm.lean source for from-lean producer"
  let kernelSrc <- IO.FS.readFile kernelPath
  let termSrc <- IO.FS.readFile termPath
  requireHostKernelAotSource kernelSrc termSrc
  let src <- IO.FS.readFile leanPath
  let defs := collectClosedDefs src
  if defs.nats.isEmpty && defs.bools.isEmpty then
    red s!"no closed Nat/Bool defs in {leanPath}"
    throw (IO.userError s!"{fromLeanStageId}: empty closed subset")
  let cellAlloc <-
    requireCIdent "freestandingAllocName"
      (lookupStr defs.strs "freestandingAllocName") "slake_from_lean_alloc"
  let cellFree <-
    requireCIdent "freestandingFreeName"
      (lookupStr defs.strs "freestandingFreeName") "slake_from_lean_free"
  let pairAlloc <-
    requireCIdent "freestandingPairAllocName"
      (lookupStr defs.strs "freestandingPairAllocName") "slake_from_lean_pair_alloc"
  let pairFreeL <-
    requireCIdent "freestandingPairFreeLeftName"
      (lookupStr defs.strs "freestandingPairFreeLeftName")
      "slake_from_lean_pair_free_left"
  let pairFreeR <-
    requireCIdent "freestandingPairFreeRightName"
      (lookupStr defs.strs "freestandingPairFreeRightName")
      "slake_from_lean_pair_free_right"
  let header :=
    renderFromLeanHeader cellAlloc cellFree pairAlloc pairFreeL pairFreeR defs
  let c :=
    renderFromLean (toString leanPath) defs cellAlloc cellFree pairAlloc
      pairFreeL pairFreeR
  requireHostKernelAotDest header
  requireHostKernelAotDest c
  writeSameBytesToBothDests root "slake_freestanding.h" header
  writeSameBytesToBothDests root "slake_freestanding.c" c
  match extraOut with
  | some p => do
    requireResidualFree s!"producer extra {p}" c
    match p.parent with
    | some dir => IO.FS.createDirAll dir
    | none => pure ()
    IO.FS.writeFile p c
    let extraWritten <- IO.FS.readFile p
    unless extraWritten == c do
      red s!"{p} bytes differ from producer"
      throw (IO.userError s!"{fromLeanStageId}: extra dest")
    requireResidualFree s!"written {p}" extraWritten
  | none => pure ()
  let written <- IO.FS.readFile (emitDestDir root / "slake_freestanding.c")
  let cellRc := shippedFreeReturn written cellFree "*cell == 0"
  let leftRc := shippedFreeReturn written pairFreeL "pair->left == 0"
  let rightRc := shippedFreeReturn written pairFreeR "pair->right == 0"
  unless cellRc == some (-1) && leftRc == some (-1) && rightRc == some (-1) do
    red s!"second free not -1 cell={optIntText cellRc}"
    red s!"  left={optIntText leftRc} right={optIntText rightRc}"
    throw (IO.userError s!"{fromLeanStageId}: second free")
  requireHostKernelAotDest written
  let emitC := emitDestDir root / "slake_freestanding.c"
  let emitH := emitDestDir root / "slake_freestanding.h"
  let relC := releaseDestDir root / "slake_freestanding.c"
  let relH := releaseDestDir root / "slake_freestanding.h"
  IO.println s!"GREEN {fromLeanStageId}: read {leanPath}"
  IO.println s!"  wrote: {emitH}"
  IO.println s!"  wrote: {emitC}"
  IO.println s!"  wrote: {relH}"
  IO.println s!"  wrote: {relC}"
  IO.println s!"  closed nats={defs.nats.length} bools={defs.bools.length}"
  IO.println "  residual scan: residualForbidden (residual-free-measure.nix)"
  IO.println "  product residual free; HostTerm IR; HostKernel Step; not PROVABLY; no product GC"

structure EmitCli where
  root : System.FilePath
  fromLean : Option System.FilePath
  outPath : Option System.FilePath

/-- `--from-lean PATH` and `--out PATH`; first positional is repo root. -/
def parseEmitCli (args : List String) : IO EmitCli := do
  let rec go (root : System.FilePath) (fromLean outPath : Option System.FilePath)
      : List String -> IO EmitCli
    | [] => pure { root := root, fromLean := fromLean, outPath := outPath }
    | "--from-lean" :: [] => do
      red "--from-lean missing PATH"
      throw (IO.userError s!"{fromLeanStageId}: --from-lean")
    | "--out" :: [] => do
      red "--out missing PATH"
      throw (IO.userError s!"{fromLeanStageId}: --out")
    | "--from-lean" :: p :: rest =>
      go root (some (System.FilePath.mk p)) outPath rest
    | "--out" :: p :: rest =>
      go root fromLean (some (System.FilePath.mk p)) rest
    | a :: rest => do
      if a.startsWith "--" then
        red s!"unknown flag {a}"
        throw (IO.userError s!"{fromLeanStageId}: unknown flag {a}")
      else
        go (System.FilePath.mk a) fromLean outPath rest
  go "." none none args

/-- CLI: `--from-lean` writes both product dests; else emitAtRoot stamps emit/. -/
def main (args : List String) : IO UInt32 := do
  try
    let cli <- parseEmitCli (filterArgs args)
    match cli.fromLean with
    | some leanPath =>
      emitFromLean cli.root leanPath cli.outPath
    | none =>
      emitAtRoot cli.root
    pure 0
  catch e =>
    IO.eprintln s!"{e}"
    pure 1

end SystemsLean.FreestandingEmit

-- Lake exe root is FreestandingEmitMain (thin main module). Top-level main lives
-- there so other host modules may import FreestandingEmit and declare their own main.
