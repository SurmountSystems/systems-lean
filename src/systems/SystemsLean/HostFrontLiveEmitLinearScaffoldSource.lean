/-
  SYSTEMS_LEAN_HOST partial -- dual-pin live EmitLinearScaffold.lean bytes.
  Side: classic Lean elaborator under src/systems/ (not freestanding C).
  Short role: HostFrontLiveEmitLinearScaffoldSource. Not occupancy name 50. Not mill 70.
  This wrap is EmitLinearScaffold.lean. It is not EmitLinear.lean.
  Greppable: SYSTEMS_LEAN_HOST, liveEmitLinearScaffoldSource,
  HOST-FRONT-LIVE-EMIT-LINEAR-SCAFFOLD, liveRel, UNIT_SURFACE host surface.
  Module: SystemsLean.HostFrontLiveEmitLinearScaffoldSource
  Not FullHost. Not freestanding residual free. Not PROVABLY.
  Not full product module emit. FullBackend stays false in the wrap.
  Module must stay ASCII.
-/

namespace SystemsLean.HostFrontLiveEmitLinearScaffold

/-- Dual-pinned live EmitLinearScaffold.lean bytes (must match on-disk file).
    Greppable: liveEmitLinearScaffoldSource, HOST-FRONT-LIVE-EMIT-LINEAR-SCAFFOLD. -/
def liveEmitLinearScaffoldSource : String := r#"/-
  SYSTEMS_LEAN_HOST partial -- freestanding Linear product C scaffolding.
  Side: classic Lean elaborator under src/systems/ (not freestanding C runtime).
  Owns HOST-EMIT-LINEAR product-text fragments (linearHeaderFragment /
  linearBodyFragment), stage/map ids, ownership honesty, and emitLinearReady
  used by SystemsLean.EmitLinear. Same namespace SystemsLean.EmitLinear so
  call sites stay unqualified. Long-file peel from EmitLinear.lean.

  Spec (readable):
  - stageId / hostEmitLinearId / selfHostEmitLinearId: greppable stage map.
  - linearHeaderFragment / linearBodyFragment: freestanding C scaffolding SSoT
    text (LINEAR_C_HEADER / LINEAR_C_BODY map; FreestandingEmit embeds durable
    SSOT file).
  - emitLinearReady: surface + header/body piece honesty (cheap; not residual free).

  Intentional non-claims:
  - Scaffolding ownership only -- NOT freestanding residual free.
  - NOT PROVABLY. NOT proof complete. NOT full product module emit.
  - Durable file host_emit_linear.ssot.txt remains HOST-EMIT-LINEAR dialect
    authority for freestanding embed; Lean fragments are dual map PARTIAL.

  Greppable: SYSTEMS_LEAN_HOST, SLAKE_SELF_HOST_EMIT_LINEAR_V0, HOST-EMIT-LINEAR,
  SELF-HOST-EMIT-LINEAR, linearHeaderFragment, linearBodyFragment, emitLinearReady,
  emitLinearOk, ownershipHonestyOk, headerHonestyOk, bodyHonestyOk, emitLinearSurfaceOk,
  EMIT-LINEAR-SMOKE, HOST-EMIT-LINEAR-SMOKE, EmitLinearScaffold,
  LINEAR-EXACT-ONCE, CONSUME_TOKEN_HOST_V0, JOIN-ALG, slake_linear_consume,
  slake_consume_token_consume, NON-SSOT, RUNTIME-FS,
  linearFixtureMintId, linearFixtureLiveView, linearFixtureSpentView,
  linearFixtureProgramReady_true, slake_linearFixtureMintId,
  slake_linear_pair_alloc, slake_linear_pair_free_left,
  slake_linear_pair_free_right, OwnedPair, pairAlloc, pairFreeLeft,
  pairFreeRight, UNIT_SURFACE host surface.
  Module: SystemsLean.EmitLinearScaffold
  Red/green: just systems-host; lake build SystemsLean.EmitLinear.
  Module must stay ASCII.
  Not freestanding residual free. Not PROVABLY. Not freestanding emit residual free.
  Stage honesty: not residual free; not PROVABLY; no product GC.
-/

namespace SystemsLean.EmitLinear

/-! ### Host-owned freestanding Linear product C (HOST-EMIT-LINEAR)
    Greppable: HOST-EMIT-LINEAR, SELF-HOST-EMIT-LINEAR, SLAKE_SELF_HOST_EMIT_LINEAR_V0,
    linearHeaderFragment, linearBodyFragment, emitLinearReady.
    maxHeartbeats raised: linear bodies need room for decide honesty. -/

/-- Greppable primary stage id for host-owned Linear product emit. -/
def stageId : String := "SLAKE_SELF_HOST_EMIT_LINEAR_V0"

/-- Greppable short map id (HOST-EMIT-LINEAR). -/
def hostEmitLinearId : String := "HOST-EMIT-LINEAR"

/-- Greppable short map id (SELF-HOST-EMIT-LINEAR). -/
def selfHostEmitLinearId : String := "SELF-HOST-EMIT-LINEAR"

/-- Read-only acceptance prose path cite (not a filesystem read). -/
def acceptancePath : String := "src/systems/self-host.md"

/-- Read-only this-module path cite (not a filesystem read). -/
def hostModulePath : String := "src/systems/SystemsLean/EmitLinear.lean"

/-- Durable Linear SSOT artifact path cite (not a filesystem read). -/
def ssotArtifactPath : String := "src/systems/emit/host_emit_linear.ssot.txt"

/-- Ownership comment shared by header and body fragments (HOST-EMIT-LINEAR). -/
def linearOwnershipComment : String :=
  " * HOST-EMIT-LINEAR: dialect from SystemsLean.EmitLinear + host_emit_linear.ssot.txt\n"
    ++ " * (Lean FreestandingEmit embeds this Linear product text).\n"

/-- Linear section open comment (header). -/
def linearHeaderOpen : String :=
  "/* ---- Linear (Linear.slake / LINEAR-EXACT-ONCE) ----\n"
    ++ " * JOIN-ALG ConsumeToken is the dual anchor on language sides (not reimplemented).\n"
    ++ " * live==1 means not yet consumed; consume fails closed if already spent.\n"
    ++ linearOwnershipComment
    ++ " */\n"

/-- Linear token typedef + decls (product wire names). -/
def linearTokenApiDecls : String :=
  "typedef struct slake_linear_token {\n"
    ++ "  uint32_t id;\n"
    ++ "  uint8_t live; /* 1 = live / exact-once remaining; 0 = consumed */\n"
    ++ "} slake_linear_token;\n"
    ++ "\n"
    ++ "/* Init fails closed on null or id==0 (id 0 is the spent sentinel after consume). */\n"
    ++ "int slake_linear_token_init(slake_linear_token *tok, uint32_t id);\n"
    ++ "/* Exact-once consume: 0 on success; -1 null; -2 already consumed (fail closed).\n"
    ++ " * Canonical UNIT_DEEPEN_V1 map name: slake_linear_consume (alias linearConsume).\n"
    ++ " * live==0 means spent; id scrubbed to 0 on success. Init rejects id==0.\n"
    ++ " */\n"
    ++ "int slake_linear_consume(slake_linear_token *tok);\n"
    ++ "/* Alias: thin call-through to slake_linear_consume (same return codes). */\n"
    ++ "int slake_linear_token_consume(slake_linear_token *tok);\n"
    ++ "/* 1 if tok non-null and live (consumable); 0 otherwise. */\n"
    ++ "int slake_linear_token_is_live(const slake_linear_token *tok);\n"

/-- ConsumeToken host section open (header). -/
def consumeTokenHeaderOpen : String :=
  "/* ---- CONSUME_TOKEN_HOST_V0 (JOIN-ALG ConsumeToken-class freestanding host) ----\n"
    ++ " * Models dual algorithm shape at C level: mint MULT-1 token, exact-once consume.\n"
    ++ " * Duals stay read-only under src/idris2 and src/lean4 (not reimplemented here).\n"
    ++ " * LINEAR-EXACT-ONCE / MULT-1; not residual free; not PROVABLY; no product GC.\n"
    ++ linearOwnershipComment
    ++ " *\n"
    ++ " * Host state:\n"
    ++ " *   0 = empty (not minted)\n"
    ++ " *   1 = live MULT-1 token held\n"
    ++ " *   2 = spent (second consume fails closed)\n"
    ++ " *\n"
    ++ " * Contract: use only host APIs (init/mint/consume/is_live/check). Direct\n"
    ++ " * mutation of the embedded token (e.g. slake_linear_consume(&ct->token)) is\n"
    ++ " * out of contract. Host consume heals state if token already spent while\n"
    ++ " * state believed live; mint keys off is_live so remint recovers desync.\n"
    ++ " */\n"

/-- Header prototype for greppable host stage id (not the body implementation). -/
def consumeTokenHostIdDecl : String :=
  "/* Greppable host stage id: CONSUME_TOKEN_HOST_V0 */\n"
    ++ "const char *slake_consume_token_host_id(void);\n"

/-- ConsumeToken typedef + decls (product wire names). -/
def consumeTokenApiDecls : String :=
  "typedef struct slake_consume_token {\n"
    ++ "  slake_linear_token token; /* MULT-1 linear resource */\n"
    ++ "  uint8_t state;            /* 0 empty; 1 live; 2 spent */\n"
    ++ "} slake_consume_token;\n"
    ++ "\n"
    ++ consumeTokenHostIdDecl
    ++ "\n"
    ++ "/* Zero host state (empty). 0 ok; -1 null. */\n"
    ++ "int slake_consume_token_init(slake_consume_token *ct);\n"
    ++ "\n"
    ++ "/* Mint MULT-1 token (JOIN-ALG mkToken shape). Specialized hot path (E1):\n"
    ++ " * no thin call to is_live / linear_token_init; same fail-closed codes.\n"
    ++ " * 0 ok; -1 null or id==0; -2 already holds a live token (fail closed).\n"
    ++ " * Live check inlined: state==1 and token.live. Remint after spent/empty/heal.\n"
    ++ " * Greppable: HOST-EMIT-LINEAR-MINT-INLINE\n"
    ++ " */\n"
    ++ "int slake_consume_token_mint(slake_consume_token *ct, uint32_t id);\n"
    ++ "\n"
    ++ "/* Exact-once consume (JOIN-ALG consume shape). Specialized hot path (E1):\n"
    ++ " * no thin call to linear_consume; same fail-closed codes + desync heal.\n"
    ++ " * 0 success; -1 null or empty; -2 already spent (LINEAR-EXACT-ONCE fail closed).\n"
    ++ " * Greppable: HOST-EMIT-LINEAR-CONSUME-INLINE\n"
    ++ " */\n"
    ++ "int slake_consume_token_consume(slake_consume_token *ct);\n"
    ++ "\n"
    ++ "/* 1 if host holds a live MULT-1 token (state live and token.live); 0 otherwise.\n"
    ++ " * Specialized (E1): no thin call to slake_linear_token_is_live.\n"
    ++ " */\n"
    ++ "int slake_consume_token_is_live(const slake_consume_token *ct);\n"
    ++ "\n"
    ++ "/* FAIL_CLOSED_CHECKER_V1 integration: MULT-1 + live token + RUNTIME_FS.\n"
    ++ " * Check-only (does not consume). SLAKE_EXTRACT_OK (0) or FAIL_CLOSED (1).\n"
    ++ " * Greppable: MULT-1, LINEAR-EXACT-ONCE, JOIN-ALG, ConsumeToken\n"
    ++ " */\n"
    ++ "int slake_consume_token_check_fail_closed(const slake_consume_token *ct);\n"

/-- Owned linear cell decls. One pool object. slake_allocate then slake_free once. -/
def linearCellApiDecls : String :=
  "/* Owned linear cell: one pool object. Consume frees it once.\n"
    ++ " * Allocate is slake_allocate. Free is slake_free. No garbage collector.\n"
    ++ " * No reference count. No Lean runtime. A second free of the\n"
    ++ " * same owner slot fails closed (the slot is null).\n"
    ++ " */\n"
    ++ "typedef struct slake_linear_cell {\n"
    ++ "  uint32_t payload;\n"
    ++ "} slake_linear_cell;\n"
    ++ "\n"
    ++ "/* Freestanding cell pool. No libc heap. No garbage collector. */\n"
    ++ "slake_linear_cell *slake_allocate(void);\n"
    ++ "void slake_free(slake_linear_cell *p);\n"
    ++ "\n"
    ++ "/* 0 ok and *out holds the cell. -1 if out is null or slake_allocate fails. */\n"
    ++ "int slake_linear_cell_alloc(slake_linear_cell **out, uint32_t payload);\n"
    ++ "/* 0 frees once and sets *cell to null. -1 if cell or *cell is null. */\n"
    ++ "int slake_linear_cell_free(slake_linear_cell **cell);\n"

/-- Owned linear pair decls. Two pool objects. Each slake_allocate, each slake_free once. -/
def linearPairApiDecls : String :=
  "/* Owned linear pair: two pool objects (OwnedPair).\n"
    ++ " * pairAlloc is slake_linear_pair_alloc.\n"
    ++ " * pairFreeLeft is slake_linear_pair_free_left.\n"
    ++ " * pairFreeRight is slake_linear_pair_free_right.\n"
    ++ " * Allocate is slake_allocate. Free is slake_free. No garbage collector.\n"
    ++ " * A second free of either cell fails closed (that slot is null).\n"
    ++ " * Freeing the left cell does not free the right cell.\n"
    ++ " */\n"
    ++ "typedef struct slake_linear_pair {\n"
    ++ "  slake_linear_cell *left;\n"
    ++ "  slake_linear_cell *right;\n"
    ++ "} slake_linear_pair;\n"
    ++ "\n"
    ++ "/* 0 ok and both cells are allocated. -1 if out is null or slake_allocate fails.\n"
    ++ " * If the right slake_allocate fails, the left cell is freed.\n"
    ++ " */\n"
    ++ "int slake_linear_pair_alloc(slake_linear_pair *out, uint32_t left_payload, uint32_t right_payload);\n"
    ++ "/* 0 frees the left cell once and sets left to null. Right is unchanged.\n"
    ++ " * -1 if pair is null or left is already null (second free).\n"
    ++ " */\n"
    ++ "int slake_linear_pair_free_left(slake_linear_pair *pair);\n"
    ++ "/* 0 frees the right cell once and sets right to null. Left is unchanged.\n"
    ++ " * -1 if pair is null or right is already null (second free).\n"
    ++ " */\n"
    ++ "int slake_linear_pair_free_right(slake_linear_pair *pair);\n"

/-- CompilePathLinear names as emit function decls. Allocate and free. -/
def linearFixtureApiDecls : String :=
  "/* CompilePathLinear names as emit functions (HOST-EMIT-LINEAR).\n"
    ++ " * Allocate is slake_linear_cell_alloc. Free is slake_linear_cell_free.\n"
    ++ " * No garbage collector. No Lean runtime. LINEAR-EXACT-ONCE.\n"
    ++ " * linear def linearFixtureMintId\n"
    ++ " * mutual linearFixtureLiveView linearFixtureSpentView\n"
    ++ " * theorem linearFixtureProgramReady_true\n"
    ++ " * tactic decide\n"
    ++ " */\n"
    ++ "/* linearFixtureMintId: allocate one cell with payload 7 (mint id).\n"
    ++ " * 0 ok and *out holds the cell. -1 if out is null or alloc fails.\n"
    ++ " */\n"
    ++ "int slake_linearFixtureMintId(slake_linear_cell **out);\n"
    ++ "/* linearFixtureLiveView: allocate one live cell (mutual live view).\n"
    ++ " * 0 ok and *out holds the cell. -1 if out is null or alloc fails.\n"
    ++ " */\n"
    ++ "int slake_linearFixtureLiveView(slake_linear_cell **out);\n"
    ++ "/* linearFixtureSpentView: exact-once free (mutual spent view).\n"
    ++ " * 0 frees once and sets *cell to null. -1 if cell or *cell is null.\n"
    ++ " */\n"
    ++ "int slake_linearFixtureSpentView(slake_linear_cell **cell);\n"
    ++ "/* linearFixtureProgramReady_true: allocate then free. tactic decide.\n"
    ++ " * 1 on success (alloc 0 and free 0). 0 otherwise. No leftover heap.\n"
    ++ " */\n"
    ++ "int slake_linearFixtureProgramReady_true(void);\n"
    ++ "/* linearFixtureUse: call the four named fixture functions.\n"
    ++ " * 1 if all four return success. 0 otherwise. No leftover heap.\n"
    ++ " */\n"
    ++ "int slake_linearFixtureUse(void);\n"
    ++ "/* Quantitative grade. Walks one lam term from the static arena.\n"
    ++ " * 0 accepted exactly-once. 1 named failure. 2 unknown case.\n"
    ++ " */\n"
    ++ "int slake_check_quantitative_grade(const char *case_name, char *out, unsigned long out_len);\n"

/-- linearHeaderFragment -- freestanding Linear header text (HOST-EMIT-LINEAR SSoT).
    slake_linear_token + consume_token decls + one owned cell + owned pair + fixture names. -/
def linearHeaderFragment : String :=
  linearHeaderOpen
    ++ linearTokenApiDecls
    ++ "\n"
    ++ consumeTokenHeaderOpen
    ++ consumeTokenApiDecls
    ++ "\n"
    ++ linearCellApiDecls
    ++ linearPairApiDecls
    ++ linearFixtureApiDecls

/-- host_id body (CONSUME_TOKEN_HOST_V0 greppable string). -/
def consumeTokenHostIdBody : String :=
  "const char *slake_consume_token_host_id(void)\n"
    ++ "{\n"
    ++ "  return \"CONSUME_TOKEN_HOST_V0\";\n"
    ++ "}\n"

/-- linear_token bodies (exact-once consume). -/
def linearTokenBodies : String :=
  "int slake_linear_token_init(slake_linear_token *tok, uint32_t id)\n"
    ++ "{\n"
    ++ "  if (tok == 0) {\n"
    ++ "    return -1;\n"
    ++ "  }\n"
    ++ "  /* id 0 is the spent sentinel; refuse so is_live matches consumability. */\n"
    ++ "  if (id == 0) {\n"
    ++ "    return -1;\n"
    ++ "  }\n"
    ++ "  tok->id = id;\n"
    ++ "  tok->live = 1;\n"
    ++ "  return 0;\n"
    ++ "}\n"
    ++ "\n"
    ++ "int slake_linear_consume(slake_linear_token *tok)\n"
    ++ "{\n"
    ++ "  if (tok == 0) {\n"
    ++ "    return -1;\n"
    ++ "  }\n"
    ++ "  /* Exact-once: live flag is the authority; scrub id after spend. */\n"
    ++ "  if (tok->live == 0) {\n"
    ++ "    return -2; /* already consumed -- fail closed */\n"
    ++ "  }\n"
    ++ "  tok->live = 0;\n"
    ++ "  tok->id = 0;\n"
    ++ "  return 0;\n"
    ++ "}\n"
    ++ "\n"
    ++ "int slake_linear_token_consume(slake_linear_token *tok)\n"
    ++ "{\n"
    ++ "  /* Alias: single body via call-through (same return codes as canonical). */\n"
    ++ "  return slake_linear_consume(tok);\n"
    ++ "}\n"
    ++ "\n"
    ++ "int slake_linear_token_is_live(const slake_linear_token *tok)\n"
    ++ "{\n"
    ++ "  if (tok == 0) {\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  return (tok->live != 0) ? 1 : 0;\n"
    ++ "}\n"

/-- consume_token bodies (JOIN-ALG freestanding host). -/
def consumeTokenBodies : String :=
  "int slake_consume_token_init(slake_consume_token *ct)\n"
    ++ "{\n"
    ++ "  if (ct == 0) {\n"
    ++ "    return -1;\n"
    ++ "  }\n"
    ++ "  ct->token.id = 0;\n"
    ++ "  ct->token.live = 0;\n"
    ++ "  ct->state = 0; /* empty */\n"
    ++ "  return 0;\n"
    ++ "}\n"
    ++ "\n"
    ++ "int slake_consume_token_mint(slake_consume_token *ct, uint32_t id)\n"
    ++ "{\n"
    ++ "  if (ct == 0) {\n"
    ++ "    return -1;\n"
    ++ "  }\n"
    ++ "  if (id == 0) {\n"
    ++ "    return -1; /* spent sentinel reserved; fail closed */\n"
    ++ "  }\n"
    ++ "  /* E1 specialized: inline is_live (state + token.live) for remint desync heal. */\n"
    ++ "  if (ct->state == 1 && ct->token.live != 0) {\n"
    ++ "    return -2; /* already holds live MULT-1 token */\n"
    ++ "  }\n"
    ++ "  /* E1 specialized: inline linear_token_init (id already non-zero). */\n"
    ++ "  ct->token.id = id;\n"
    ++ "  ct->token.live = 1;\n"
    ++ "  ct->state = 1; /* live */\n"
    ++ "  return 0;\n"
    ++ "}\n"
    ++ "\n"
    ++ "int slake_consume_token_consume(slake_consume_token *ct)\n"
    ++ "{\n"
    ++ "  if (ct == 0) {\n"
    ++ "    return -1;\n"
    ++ "  }\n"
    ++ "  if (ct->state == 0) {\n"
    ++ "    return -1; /* empty -- never minted */\n"
    ++ "  }\n"
    ++ "  if (ct->state == 2) {\n"
    ++ "    return -2; /* already spent -- LINEAR-EXACT-ONCE fail closed */\n"
    ++ "  }\n"
    ++ "  /* E1 specialized: inline linear_consume + desync heal (state believed live). */\n"
    ++ "  if (ct->token.live == 0) {\n"
    ++ "    ct->state = 2;\n"
    ++ "    return -2;\n"
    ++ "  }\n"
    ++ "  ct->token.live = 0;\n"
    ++ "  ct->token.id = 0;\n"
    ++ "  ct->state = 2; /* spent */\n"
    ++ "  return 0;\n"
    ++ "}\n"
    ++ "\n"
    ++ "int slake_consume_token_is_live(const slake_consume_token *ct)\n"
    ++ "{\n"
    ++ "  if (ct == 0) {\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  if (ct->state != 1) {\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  /* E1 specialized: inline token.live (no thin call). */\n"
    ++ "  return (ct->token.live != 0) ? 1 : 0;\n"
    ++ "}\n"
    ++ "\n"
    ++ "int slake_consume_token_check_fail_closed(const slake_consume_token *ct)\n"
    ++ "{\n"
    ++ "  slake_check_bundle b;\n"
    ++ "\n"
    ++ "  if (ct == 0) {\n"
    ++ "    return (int)SLAKE_EXTRACT_FAIL_CLOSED;\n"
    ++ "  }\n"
    ++ "  /* Host must hold live MULT-1 (is_live); checker is check-only (no consume). */\n"
    ++ "  if (slake_consume_token_is_live(ct) != 1) {\n"
    ++ "    return (int)SLAKE_EXTRACT_FAIL_CLOSED;\n"
    ++ "  }\n"
    ++ "  b.mult = SLAKE_MULT_1;\n"
    ++ "  b.linear = &ct->token;\n"
    ++ "  b.erased = 0;\n"
    ++ "  b.claimed_runtime = SLAKE_RUNTIME_FS;\n"
    ++ "  return slake_check_fail_closed(&b);\n"
    ++ "}\n"

/-- Owned linear cell bodies. slake_allocate then slake_free. No garbage collector. -/
def linearCellBodies : String :=
  "/* Freestanding allocate and free. No libc heap. No garbage collector. */\n"
    ++ "static slake_linear_cell slake_cell_pool[8];\n"
    ++ "static unsigned char slake_cell_live[8];\n"
    ++ "\n"
    ++ "slake_linear_cell *slake_allocate(void)\n"
    ++ "{\n"
    ++ "  unsigned int i;\n"
    ++ "\n"
    ++ "  for (i = 0; i < 8u; i = i + 1u) {\n"
    ++ "    if (slake_cell_live[i] == 0) {\n"
    ++ "      slake_cell_live[i] = 1;\n"
    ++ "      return &slake_cell_pool[i];\n"
    ++ "    }\n"
    ++ "  }\n"
    ++ "  return 0;\n"
    ++ "}\n"
    ++ "\n"
    ++ "void slake_free(slake_linear_cell *p)\n"
    ++ "{\n"
    ++ "  unsigned int i;\n"
    ++ "\n"
    ++ "  if (p == 0) {\n"
    ++ "    return;\n"
    ++ "  }\n"
    ++ "  for (i = 0; i < 8u; i = i + 1u) {\n"
    ++ "    if (p == &slake_cell_pool[i]) {\n"
    ++ "      slake_cell_live[i] = 0;\n"
    ++ "      p->payload = 0;\n"
    ++ "      return;\n"
    ++ "    }\n"
    ++ "  }\n"
    ++ "}\n"
    ++ "\n"
    ++ "int slake_linear_cell_alloc(slake_linear_cell **out, uint32_t payload)\n"
    ++ "{\n"
    ++ "  slake_linear_cell *p;\n"
    ++ "\n"
    ++ "  if (out == 0) {\n"
    ++ "    return -1;\n"
    ++ "  }\n"
    ++ "  p = slake_allocate();\n"
    ++ "  if (p == 0) {\n"
    ++ "    return -1;\n"
    ++ "  }\n"
    ++ "  p->payload = payload;\n"
    ++ "  *out = p;\n"
    ++ "  return 0;\n"
    ++ "}\n"
    ++ "\n"
    ++ "int slake_linear_cell_free(slake_linear_cell **cell)\n"
    ++ "{\n"
    ++ "  if (cell == 0 || *cell == 0) {\n"
    ++ "    return -1;\n"
    ++ "  }\n"
    ++ "  slake_free(*cell);\n"
    ++ "  *cell = 0;\n"
    ++ "  return 0;\n"
    ++ "}\n"
    ++ "\n"

/-- Owned linear pair bodies. Two pool objects. Each slake_free is slake_free. No garbage collector. -/
def linearPairBodies : String :=
  "/* Owned linear pair bodies. OwnedPair, pairAlloc, pairFreeLeft, pairFreeRight.\n"
    ++ " * Two pool objects. Allocate is slake_allocate. Free is slake_free. No garbage collector.\n"
    ++ " */\n"
    ++ "int slake_linear_pair_alloc(slake_linear_pair *out, uint32_t left_payload, uint32_t right_payload)\n"
    ++ "{\n"
    ++ "  slake_linear_cell *left;\n"
    ++ "  slake_linear_cell *right;\n"
    ++ "\n"
    ++ "  if (out == 0) {\n"
    ++ "    return -1;\n"
    ++ "  }\n"
    ++ "  left = slake_allocate();\n"
    ++ "  if (left == 0) {\n"
    ++ "    return -1;\n"
    ++ "  }\n"
    ++ "  right = slake_allocate();\n"
    ++ "  if (right == 0) {\n"
    ++ "    slake_free(left);\n"
    ++ "    return -1;\n"
    ++ "  }\n"
    ++ "  left->payload = left_payload;\n"
    ++ "  right->payload = right_payload;\n"
    ++ "  out->left = left;\n"
    ++ "  out->right = right;\n"
    ++ "  return 0;\n"
    ++ "}\n"
    ++ "\n"
    ++ "int slake_linear_pair_free_left(slake_linear_pair *pair)\n"
    ++ "{\n"
    ++ "  if (pair == 0 || pair->left == 0) {\n"
    ++ "    return -1;\n"
    ++ "  }\n"
    ++ "  slake_free(pair->left);\n"
    ++ "  pair->left = 0;\n"
    ++ "  return 0;\n"
    ++ "}\n"
    ++ "\n"
    ++ "int slake_linear_pair_free_right(slake_linear_pair *pair)\n"
    ++ "{\n"
    ++ "  if (pair == 0 || pair->right == 0) {\n"
    ++ "    return -1;\n"
    ++ "  }\n"
    ++ "  slake_free(pair->right);\n"
    ++ "  pair->right = 0;\n"
    ++ "  return 0;\n"
    ++ "}\n"
    ++ "\n"

/-- CompilePathLinear names as emit function bodies. Allocate and free. -/
def linearFixtureBodies : String :=
  "/* CompilePathLinear names as emit functions (HOST-EMIT-LINEAR).\n"
    ++ " * Allocate is slake_linear_cell_alloc. Free is slake_linear_cell_free.\n"
    ++ " * No garbage collector. No Lean runtime. LINEAR-EXACT-ONCE.\n"
    ++ " * linear def linearFixtureMintId\n"
    ++ " * mutual linearFixtureLiveView linearFixtureSpentView\n"
    ++ " * theorem linearFixtureProgramReady_true\n"
    ++ " * tactic decide\n"
    ++ " */\n"
    ++ "int slake_linearFixtureMintId(slake_linear_cell **out)\n"
    ++ "{\n"
    ++ "  /* linear def linearFixtureMintId. Payload is mint id 7. */\n"
    ++ "  return slake_linear_cell_alloc(out, (uint32_t)7);\n"
    ++ "}\n"
    ++ "\n"
    ++ "int slake_linearFixtureLiveView(slake_linear_cell **out)\n"
    ++ "{\n"
    ++ "  /* mutual linearFixtureLiveView. Allocate one live cell. */\n"
    ++ "  return slake_linear_cell_alloc(out, (uint32_t)7);\n"
    ++ "}\n"
    ++ "\n"
    ++ "int slake_linearFixtureSpentView(slake_linear_cell **cell)\n"
    ++ "{\n"
    ++ "  /* mutual linearFixtureSpentView. Exact-once free. */\n"
    ++ "  return slake_linear_cell_free(cell);\n"
    ++ "}\n"
    ++ "\n"
    ++ "int slake_linearFixtureProgramReady_true(void)\n"
    ++ "{\n"
    ++ "  slake_linear_cell *cell;\n"
    ++ "  int rc_alloc;\n"
    ++ "  int rc_free;\n"
    ++ "\n"
    ++ "  /* theorem linearFixtureProgramReady_true. tactic decide. */\n"
    ++ "  cell = 0;\n"
    ++ "  rc_alloc = slake_linearFixtureMintId(&cell);\n"
    ++ "  if (rc_alloc != 0) {\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  rc_free = slake_linearFixtureSpentView(&cell);\n"
    ++ "  if (rc_free != 0) {\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  return 1;\n"
    ++ "}\n"
    ++ "\n"
    ++ "int slake_linearFixtureUse(void)\n"
    ++ "{\n"
    ++ "  slake_linear_cell *cell;\n"
    ++ "  int rc;\n"
    ++ "\n"
    ++ "  cell = 0;\n"
    ++ "  rc = slake_linearFixtureMintId(&cell);\n"
    ++ "  if (rc != 0) {\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  rc = slake_linearFixtureSpentView(&cell);\n"
    ++ "  if (rc != 0) {\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  cell = 0;\n"
    ++ "  rc = slake_linearFixtureLiveView(&cell);\n"
    ++ "  if (rc != 0) {\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  rc = slake_linearFixtureSpentView(&cell);\n"
    ++ "  if (rc != 0) {\n"
    ++ "    return 0;\n"
    ++ "  }\n"
    ++ "  return slake_linearFixtureProgramReady_true();\n"
    ++ "}\n"
    ++ "\n"
    ++ "int slake_check_quantitative_grade(const char *case_name, char *out, unsigned long out_len)\n"
    ++ "{\n"
    ++ "  struct slake_q_term *lam;\n"
    ++ "  unsigned int seen;\n"
    ++ "  unsigned char mention_g;\n"
    ++ "  unsigned char use_arg;\n"
    ++ "  unsigned char use_g;\n"
    ++ "  unsigned char combined;\n"
    ++ "  const char *phrase;\n"
    ++ "  int code;\n"
    ++ "\n"
    ++ "  phrase = \"unknown quantitative case\";\n"
    ++ "  code = 2;\n"
    ++ "  if (case_name == 0) {\n"
    ++ "    if (slake_q_write(out, out_len, phrase) != 0) {\n"
    ++ "      return 2;\n"
    ++ "    }\n"
    ++ "    return 2;\n"
    ++ "  }\n"
    ++ "  slake_arena_reset();\n"
    ++ "  lam = slake_q_build(case_name);\n"
    ++ "  if (lam == 0 || lam->tag != (unsigned char)SLAKE_Q_LAM) {\n"
    ++ "    slake_arena_free();\n"
    ++ "    if (slake_q_write(out, out_len, phrase) != 0) {\n"
    ++ "      return 2;\n"
    ++ "    }\n"
    ++ "    return 2;\n"
    ++ "  }\n"
    ++ "  /* Walk the body. A type mention is not one of these nodes. */\n"
    ++ "  seen = slake_q_count(lam->left);\n"
    ++ "  if (lam->type_mentions != 0) {\n"
    ++ "    mention_g = slake_q_scale((unsigned char)SLAKE_MULT_0, (unsigned char)SLAKE_MULT_1);\n"
    ++ "  } else {\n"
    ++ "    mention_g = (unsigned char)SLAKE_MULT_0;\n"
    ++ "  }\n"
    ++ "  if (seen == 0u) {\n"
    ++ "    use_arg = (unsigned char)SLAKE_MULT_0;\n"
    ++ "  } else if (seen == 1u) {\n"
    ++ "    use_arg = (unsigned char)SLAKE_MULT_1;\n"
    ++ "  } else {\n"
    ++ "    use_arg = (unsigned char)SLAKE_MULT_OMEGA;\n"
    ++ "  }\n"
    ++ "  use_g = slake_q_scale(lam->grade, use_arg);\n"
    ++ "  combined = slake_q_add(mention_g, use_g);\n"
    ++ "  if (lam->grade == (unsigned char)SLAKE_MULT_0 && seen > 0u\n"
    ++ "      && use_g == (unsigned char)SLAKE_MULT_0\n"
    ++ "      && combined == (unsigned char)SLAKE_MULT_0) {\n"
    ++ "    phrase = \"erased value demanded at runtime\";\n"
    ++ "    code = 1;\n"
    ++ "  } else if (lam->grade == (unsigned char)SLAKE_MULT_1 && seen == 0u\n"
    ++ "      && use_g == (unsigned char)SLAKE_MULT_0\n"
    ++ "      && combined == (unsigned char)SLAKE_MULT_0) {\n"
    ++ "    phrase = \"linear value not used\";\n"
    ++ "    code = 1;\n"
    ++ "  } else if (lam->grade == (unsigned char)SLAKE_MULT_1 && seen >= 2u\n"
    ++ "      && use_g == (unsigned char)SLAKE_MULT_OMEGA\n"
    ++ "      && combined == (unsigned char)SLAKE_MULT_OMEGA) {\n"
    ++ "    phrase = \"linear value used twice\";\n"
    ++ "    code = 1;\n"
    ++ "  } else if (lam->grade == (unsigned char)SLAKE_MULT_1 && seen == 1u\n"
    ++ "      && mention_g == (unsigned char)SLAKE_MULT_0\n"
    ++ "      && use_g == (unsigned char)SLAKE_MULT_1\n"
    ++ "      && combined == (unsigned char)SLAKE_MULT_1) {\n"
    ++ "    phrase = \"accepted exactly-once\";\n"
    ++ "    code = 0;\n"
    ++ "  } else {\n"
    ++ "    phrase = \"unknown quantitative case\";\n"
    ++ "    code = 2;\n"
    ++ "  }\n"
    ++ "  slake_arena_free();\n"
    ++ "  if (slake_q_write(out, out_len, phrase) != 0) {\n"
    ++ "    return 2;\n"
    ++ "  }\n"
    ++ "  return code;\n"
    ++ "}\n"

/-- Body section open for Linear + ConsumeToken. -/
def linearBodyOpen : String :=
  "/* ---- Linear (LINEAR-EXACT-ONCE; JOIN-ALG ConsumeToken dual anchor on sides) ----\n"
    ++ linearOwnershipComment
    ++ " */\n"

/-- ConsumeToken body section open. -/
def consumeTokenBodyOpen : String :=
  "/* ---- CONSUME_TOKEN_HOST_V0 (JOIN-ALG ConsumeToken-class freestanding host) ----\n"
    ++ " * mint + exact-once consume at C level; duals not reimplemented.\n"
    ++ " * LINEAR-EXACT-ONCE / MULT-1; not residual free; not PROVABLY.\n"
    ++ linearOwnershipComment
    ++ " */\n"

/-- linearBodyFragment -- freestanding Linear body text (HOST-EMIT-LINEAR SSoT).
    host_id + linear_token_* + consume_token_* + one owned cell + owned pair + fixture names. -/
def linearBodyFragment : String :=
  linearBodyOpen
    ++ "\n"
    ++ consumeTokenHostIdBody
    ++ "\n"
    ++ linearTokenBodies
    ++ "\n"
    ++ consumeTokenBodyOpen
    ++ "\n"
    ++ consumeTokenBodies
    ++ "\n"
    ++ linearCellBodies
    ++ linearPairBodies
    ++ linearFixtureBodies

/-- Ownership comment carries HOST-EMIT-LINEAR + FreestandingEmit embed honesty. -/
def ownershipHonestyOk : Bool :=
  (linearOwnershipComment
    == " * HOST-EMIT-LINEAR: dialect from SystemsLean.EmitLinear + host_emit_linear.ssot.txt\n"
      ++ " * (Lean FreestandingEmit embeds this Linear product text).\n")

/-- Header piece honesty: linear token decls + host_id prototype + ownership.
    Header text only (no body). Full consumeTokenApiDecls is not re-checked with
    String.beq here (decide maxRecDepth); host_id decl canary covers the greppable
    header surface Mult-scale. -/
def headerHonestyOk : Bool :=
  ownershipHonestyOk
    && (linearTokenApiDecls
      == "typedef struct slake_linear_token {\n"
        ++ "  uint32_t id;\n"
        ++ "  uint8_t live; /* 1 = live / exact-once remaining; 0 = consumed */\n"
        ++ "} slake_linear_token;\n"
        ++ "\n"
        ++ "/* Init fails closed on null or id==0 (id 0 is the spent sentinel after consume). */\n"
        ++ "int slake_linear_token_init(slake_linear_token *tok, uint32_t id);\n"
        ++ "/* Exact-once consume: 0 on success; -1 null; -2 already consumed (fail closed).\n"
        ++ " * Canonical UNIT_DEEPEN_V1 map name: slake_linear_consume (alias linearConsume).\n"
        ++ " * live==0 means spent; id scrubbed to 0 on success. Init rejects id==0.\n"
        ++ " */\n"
        ++ "int slake_linear_consume(slake_linear_token *tok);\n"
        ++ "/* Alias: thin call-through to slake_linear_consume (same return codes). */\n"
        ++ "int slake_linear_token_consume(slake_linear_token *tok);\n"
        ++ "/* 1 if tok non-null and live (consumable); 0 otherwise. */\n"
        ++ "int slake_linear_token_is_live(const slake_linear_token *tok);\n")
    && (consumeTokenHostIdDecl
      == "/* Greppable host stage id: CONSUME_TOKEN_HOST_V0 */\n"
        ++ "const char *slake_consume_token_host_id(void);\n")

/-- Body piece honesty: host_id body + linear token bodies + ownership helpers. -/
def bodyHonestyOk : Bool :=
  ownershipHonestyOk
    && (consumeTokenHostIdBody
      == "const char *slake_consume_token_host_id(void)\n"
        ++ "{\n"
        ++ "  return \"CONSUME_TOKEN_HOST_V0\";\n"
        ++ "}\n")
    && (linearTokenBodies
      == "int slake_linear_token_init(slake_linear_token *tok, uint32_t id)\n"
        ++ "{\n"
        ++ "  if (tok == 0) {\n"
        ++ "    return -1;\n"
        ++ "  }\n"
        ++ "  /* id 0 is the spent sentinel; refuse so is_live matches consumability. */\n"
        ++ "  if (id == 0) {\n"
        ++ "    return -1;\n"
        ++ "  }\n"
        ++ "  tok->id = id;\n"
        ++ "  tok->live = 1;\n"
        ++ "  return 0;\n"
        ++ "}\n"
        ++ "\n"
        ++ "int slake_linear_consume(slake_linear_token *tok)\n"
        ++ "{\n"
        ++ "  if (tok == 0) {\n"
        ++ "    return -1;\n"
        ++ "  }\n"
        ++ "  /* Exact-once: live flag is the authority; scrub id after spend. */\n"
        ++ "  if (tok->live == 0) {\n"
        ++ "    return -2; /* already consumed -- fail closed */\n"
        ++ "  }\n"
        ++ "  tok->live = 0;\n"
        ++ "  tok->id = 0;\n"
        ++ "  return 0;\n"
        ++ "}\n"
        ++ "\n"
        ++ "int slake_linear_token_consume(slake_linear_token *tok)\n"
        ++ "{\n"
        ++ "  /* Alias: single body via call-through (same return codes as canonical). */\n"
        ++ "  return slake_linear_consume(tok);\n"
        ++ "}\n"
        ++ "\n"
        ++ "int slake_linear_token_is_live(const slake_linear_token *tok)\n"
        ++ "{\n"
        ++ "  if (tok == 0) {\n"
        ++ "    return 0;\n"
        ++ "  }\n"
        ++ "  return (tok->live != 0) ? 1 : 0;\n"
        ++ "}\n")

/-- Surface canary: stage ids + path cites. -/
def emitLinearSurfaceOk : Bool :=
  (stageId == "SLAKE_SELF_HOST_EMIT_LINEAR_V0")
    && (hostEmitLinearId == "HOST-EMIT-LINEAR")
    && (selfHostEmitLinearId == "SELF-HOST-EMIT-LINEAR")
    && (acceptancePath == "src/systems/self-host.md")
    && (hostModulePath == "src/systems/SystemsLean/EmitLinear.lean")
    && (ssotArtifactPath == "src/systems/emit/host_emit_linear.ssot.txt")

/-- emitLinearReady -- Linear host-owned emit readiness.
    FAIL-CLOSED: surface + header/body piece honesty.
    Greppable: emitLinearReady, HOST-EMIT-LINEAR, SELF-HOST-EMIT-LINEAR. -/
def emitLinearReady : Bool :=
  emitLinearSurfaceOk && headerHonestyOk && bodyHonestyOk

/-- Full inventory ok (alias of emitLinearReady for inventory greps). -/
def emitLinearOk : Bool := emitLinearReady

/-! ### Linear host emit smoke (behavioral; lake build fails if an example does not hold)
    Greppable: EMIT-LINEAR-SMOKE, HOST-EMIT-LINEAR-SMOKE.
    maxRecDepth raised for String.beq unfolds on Linear ownership / API piece equality. -/

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

/-- EMIT-LINEAR-SMOKE / HOST-EMIT-LINEAR-SMOKE: stage / map ids are greppable honesty. -/
example : stageId = "SLAKE_SELF_HOST_EMIT_LINEAR_V0" := by decide
example : hostEmitLinearId = "HOST-EMIT-LINEAR" := by decide
example : selfHostEmitLinearId = "SELF-HOST-EMIT-LINEAR" := by decide
example : acceptancePath = "src/systems/self-host.md" := by decide
example : hostModulePath = "src/systems/SystemsLean/EmitLinear.lean" := by decide
example : ssotArtifactPath = "src/systems/emit/host_emit_linear.ssot.txt" := by decide
example : emitLinearSurfaceOk = true := by decide

/-- HOST-EMIT-LINEAR-SMOKE: ownership + header decls only (no body text). -/
example : ownershipHonestyOk = true := by decide
example : headerHonestyOk = true := by decide
example :
    consumeTokenHostIdDecl
      = "/* Greppable host stage id: CONSUME_TOKEN_HOST_V0 */\n"
        ++ "const char *slake_consume_token_host_id(void);\n" := by
  decide

/-- HOST-EMIT-LINEAR-SMOKE: body piece honesty (host_id body + linear token bodies). -/
example : bodyHonestyOk = true := by decide
example :
    consumeTokenHostIdBody
      = "const char *slake_consume_token_host_id(void)\n"
        ++ "{\n"
        ++ "  return \"CONSUME_TOKEN_HOST_V0\";\n"
        ++ "}\n" := by
  decide

/-- EMIT-LINEAR-SMOKE: full emit readiness. -/
example : emitLinearReady = true := by decide
example : emitLinearOk = true := by decide

end SystemsLean.EmitLinear
"#

end SystemsLean.HostFrontLiveEmitLinearScaffold
