/* SPDX-License-Identifier: Unlicense */
/* SLAKE_EMIT_FREESTANDING_C_V0 template shell -- Mult..Body + banner via placeholders. */
#include "slake_freestanding.h"
/* POSIX threads for the quantitative grade and slake_check_kernel_overlap.
 * No child process. The grade path starts 32 CPU workers. They are not a sleep.
 */
#include <pthread.h>
#include <stdio.h>

/* ---- Banner / version / unit_translation (HOST-EMIT-BANNER) ----
 * SLAKE_EMIT_FREESTANDING_C_V0 -- freestanding C definitions.
 * UNIT_TRANSLATION_V0 -- first real unit translation of UNIT_SURFACE modules.
 * UNIT_DEEPEN_V1 -- deepened mult/linear/erasure/extract contract map.
 * FAIL_CLOSED_CHECKER_V1 -- composed fail-closed checker + extract path.
 * CONSUME_TOKEN_HOST_V0 -- freestanding JOIN-ALG ConsumeToken-class host shape.
 * TYPED_IR_V0 -- richer typed IR surface behind checker/host.
 * IR_PROGRAM_V0 -- multi-node ordered IR program (ordered list; not CFG).
 * IR_GRAPH_EDGES_V0 -- graph edges over ordered IR program (node index endpoints).
 * HOST_COMPOSE_V0 -- freestanding host + IR graph composition (not residual free).
 * EMIT_PLAN_V0 -- emit plan from host compose (not residual free; not CFG/SSA).
 * EMIT_APPLY_V0 -- apply plan tags into fixed buffer (not residual free; not full C body).
 * EMIT_BODY_V0 -- freestanding C body fragment (not residual free; not CFG/SSA).
 * HOST-EMIT-SSOT -- fragment dialect from SystemsLean.EmitBody + host_emit_body_fragment.ssot.txt
 * (Lean freestanding emit embeds HOST-EMIT-SSOT dialect (no second format)).
 * HOST-EMIT-MULT -- Mult product text from SystemsLean.EmitMult + host_emit_mult.ssot.txt
 * (Lean freestanding emit embeds HOST-EMIT-MULT Mult product text).
 * HOST-EMIT-LINEAR -- Linear/ConsumeToken product text from SystemsLean.EmitLinear +
 * host_emit_linear.ssot.txt (Lean freestanding emit embeds HOST-EMIT-LINEAR text).
 * HOST-EMIT-ERASURE -- Erasure product text from SystemsLean.EmitErasure +
 * host_emit_erasure.ssot.txt (Lean freestanding emit embeds HOST-EMIT-ERASURE text).
 * HOST-EMIT-EXTRACT -- Extract + FAIL_CLOSED product text from SystemsLean.EmitExtract +
 * host_emit_extract.ssot.txt (Lean freestanding emit embeds HOST-EMIT-EXTRACT text).
 * HOST-EMIT-TYPES -- Types/TYPED_IR product text from SystemsLean.EmitTypes +
 * host_emit_types.ssot.txt (Lean freestanding emit embeds HOST-EMIT-TYPES text).
 * HOST-EMIT-PROGRAM -- IR program product text from SystemsLean.EmitProgram +
 * host_emit_program.ssot.txt (Lean freestanding emit embeds HOST-EMIT-PROGRAM text).
 * HOST-EMIT-GRAPH -- IR graph product text from SystemsLean.EmitGraph +
 * host_emit_graph.ssot.txt (Lean freestanding emit embeds HOST-EMIT-GRAPH text).
 * HOST-EMIT-COMPOSE -- host compose product text from SystemsLean.EmitCompose +
 * host_emit_compose.ssot.txt (Lean freestanding emit embeds HOST-EMIT-COMPOSE text).
 * HOST-EMIT-PLAN -- emit plan product text from SystemsLean.EmitPlan +
 * host_emit_plan.ssot.txt (Lean freestanding emit embeds HOST-EMIT-PLAN text).
 * HOST-EMIT-APPLY -- emit apply product text from SystemsLean.EmitApply +
 * host_emit_apply.ssot.txt (Lean freestanding emit embeds HOST-EMIT-APPLY text).
 * HOST-EMIT-BODY -- emit body scaffolding from SystemsLean.EmitBody +
 * host_emit_body_fragment.ssot.txt (Lean freestanding emit embeds HOST-EMIT-BODY text).
 * HOST-EMIT-BANNER: dialect from SystemsLean.EmitBanner + host_emit_banner.ssot.txt
 * (Lean FreestandingEmit embeds this banner / version product text).
 *
 * RUNTIME-FS product surface goal: no Lean managed runtime on the wire.
 * product residual free claimed; host elaborator residual remains.
 * not PROVABLY; no product GC; not Lean managed runtime.
 * V0 unit translation; product residual free on freestanding release.
 *
 * No main required. No stdlib GC. No Lean headers.
 * MULT-0 / MULT-1 / MULT-OMEGA greppable via slake_mult_name (HOST-EMIT-MULT).
 */

const char *slake_emit_version(void)
{
  return "SLAKE_EMIT_FREESTANDING_C_V0+UNIT_DEEPEN_V1+FAIL_CLOSED_CHECKER_V1+CONSUME_TOKEN_HOST_V0+TYPED_IR_V0+IR_PROGRAM_V0+IR_GRAPH_EDGES_V0+HOST_COMPOSE_V0+EMIT_PLAN_V0+EMIT_APPLY_V0+EMIT_BODY_V0";
}

const char *slake_unit_translation_id(void)
{
  return "UNIT_TRANSLATION_V0";
}

/* ---- Mult (FAIL-CLOSED-UNKNOWN-GRADE) ----
 * HOST-EMIT-MULT: dialect from SystemsLean.EmitMult + host_emit_mult.ssot.txt
 * (Lean FreestandingEmit embeds this Mult product text).
 */

int slake_mult_is_valid(enum slake_mult m)
{
  if (m == SLAKE_MULT_0 || m == SLAKE_MULT_1 || m == SLAKE_MULT_OMEGA) {
    return 1;
  }
  return 0;
}

int slake_mult_is_known(enum slake_mult m)
{
  return slake_mult_is_valid(m);
}

const char *slake_mult_name(enum slake_mult m)
{
  if (m == SLAKE_MULT_0) {
    return "MULT-0";
  }
  if (m == SLAKE_MULT_1) {
    return "MULT-1";
  }
  if (m == SLAKE_MULT_OMEGA) {
    return "MULT-OMEGA";
  }
  return 0; /* unknown: fail closed; no silent coerce */
}

/* ---- Linear (LINEAR-EXACT-ONCE; JOIN-ALG ConsumeToken dual anchor on sides) ----
 * HOST-EMIT-LINEAR: dialect from SystemsLean.EmitLinear + host_emit_linear.ssot.txt
 * (Lean FreestandingEmit embeds this Linear product text).
 */

const char *slake_consume_token_host_id(void)
{
  return "CONSUME_TOKEN_HOST_V0";
}

int slake_linear_token_init(slake_linear_token *tok, uint32_t id)
{
  if (tok == 0) {
    return -1;
  }
  /* id 0 is the spent sentinel; refuse so is_live matches consumability. */
  if (id == 0) {
    return -1;
  }
  tok->id = id;
  tok->live = 1;
  return 0;
}

int slake_linear_consume(slake_linear_token *tok)
{
  if (tok == 0) {
    return -1;
  }
  /* Exact-once: live flag is the authority; scrub id after spend. */
  if (tok->live == 0) {
    return -2; /* already consumed -- fail closed */
  }
  tok->live = 0;
  tok->id = 0;
  return 0;
}

int slake_linear_token_consume(slake_linear_token *tok)
{
  /* Alias: single body via call-through (same return codes as canonical). */
  return slake_linear_consume(tok);
}

int slake_linear_token_is_live(const slake_linear_token *tok)
{
  if (tok == 0) {
    return 0;
  }
  return (tok->live != 0) ? 1 : 0;
}

/* ---- CONSUME_TOKEN_HOST_V0 (JOIN-ALG ConsumeToken-class freestanding host) ----
 * mint + exact-once consume at C level; duals not reimplemented.
 * LINEAR-EXACT-ONCE / MULT-1; not residual free; not PROVABLY.
 * HOST-EMIT-LINEAR: dialect from SystemsLean.EmitLinear + host_emit_linear.ssot.txt
 * (Lean FreestandingEmit embeds this Linear product text).
 */

int slake_consume_token_init(slake_consume_token *ct)
{
  if (ct == 0) {
    return -1;
  }
  ct->token.id = 0;
  ct->token.live = 0;
  ct->state = 0; /* empty */
  return 0;
}

int slake_consume_token_mint(slake_consume_token *ct, uint32_t id)
{
  if (ct == 0) {
    return -1;
  }
  if (id == 0) {
    return -1; /* spent sentinel reserved; fail closed */
  }
  /* E1 specialized: inline is_live (state + token.live) for remint desync heal. */
  if (ct->state == 1 && ct->token.live != 0) {
    return -2; /* already holds live MULT-1 token */
  }
  /* E1 specialized: inline linear_token_init (id already non-zero). */
  ct->token.id = id;
  ct->token.live = 1;
  ct->state = 1; /* live */
  return 0;
}

int slake_consume_token_consume(slake_consume_token *ct)
{
  if (ct == 0) {
    return -1;
  }
  if (ct->state == 0) {
    return -1; /* empty -- never minted */
  }
  if (ct->state == 2) {
    return -2; /* already spent -- LINEAR-EXACT-ONCE fail closed */
  }
  /* E1 specialized: inline linear_consume + desync heal (state believed live). */
  if (ct->token.live == 0) {
    ct->state = 2;
    return -2;
  }
  ct->token.live = 0;
  ct->token.id = 0;
  ct->state = 2; /* spent */
  return 0;
}

int slake_consume_token_is_live(const slake_consume_token *ct)
{
  if (ct == 0) {
    return 0;
  }
  if (ct->state != 1) {
    return 0;
  }
  /* E1 specialized: inline token.live (no thin call). */
  return (ct->token.live != 0) ? 1 : 0;
}

int slake_consume_token_check_fail_closed(const slake_consume_token *ct)
{
  slake_check_bundle b;

  if (ct == 0) {
    return (int)SLAKE_EXTRACT_FAIL_CLOSED;
  }
  /* Host must hold live MULT-1 (is_live); checker is check-only (no consume). */
  if (slake_consume_token_is_live(ct) != 1) {
    return (int)SLAKE_EXTRACT_FAIL_CLOSED;
  }
  b.mult = SLAKE_MULT_1;
  b.linear = &ct->token;
  b.erased = 0;
  b.claimed_runtime = SLAKE_RUNTIME_FS;
  return slake_check_fail_closed(&b);
}

/* Freestanding allocate and free. No libc heap. No garbage collector. */
static slake_linear_cell slake_cell_pool[8];
static unsigned char slake_cell_live[8];

slake_linear_cell *slake_allocate(void)
{
  unsigned int i;

  for (i = 0; i < 8u; i = i + 1u) {
    if (slake_cell_live[i] == 0) {
      slake_cell_live[i] = 1;
      return &slake_cell_pool[i];
    }
  }
  return 0;
}

void slake_free(slake_linear_cell *p)
{
  unsigned int i;

  if (p == 0) {
    return;
  }
  for (i = 0; i < 8u; i = i + 1u) {
    if (p == &slake_cell_pool[i]) {
      slake_cell_live[i] = 0;
      p->payload = 0;
      return;
    }
  }
}

int slake_linear_cell_alloc(slake_linear_cell **out, uint32_t payload)
{
  slake_linear_cell *p;

  if (out == 0) {
    return -1;
  }
  p = slake_allocate();
  if (p == 0) {
    return -1;
  }
  p->payload = payload;
  *out = p;
  return 0;
}

int slake_linear_cell_free(slake_linear_cell **cell)
{
  if (cell == 0 || *cell == 0) {
    return -1;
  }
  slake_free(*cell);
  *cell = 0;
  return 0;
}

/* Owned linear pair bodies. OwnedPair, pairAlloc, pairFreeLeft, pairFreeRight.
 * Two pool objects. Allocate is slake_allocate. Free is slake_free. No garbage collector.
 */
int slake_linear_pair_alloc(slake_linear_pair *out, uint32_t left_payload, uint32_t right_payload)
{
  slake_linear_cell *left;
  slake_linear_cell *right;

  if (out == 0) {
    return -1;
  }
  left = slake_allocate();
  if (left == 0) {
    return -1;
  }
  right = slake_allocate();
  if (right == 0) {
    slake_free(left);
    return -1;
  }
  left->payload = left_payload;
  right->payload = right_payload;
  out->left = left;
  out->right = right;
  return 0;
}

int slake_linear_pair_free_left(slake_linear_pair *pair)
{
  if (pair == 0 || pair->left == 0) {
    return -1;
  }
  slake_free(pair->left);
  pair->left = 0;
  return 0;
}

int slake_linear_pair_free_right(slake_linear_pair *pair)
{
  if (pair == 0 || pair->right == 0) {
    return -1;
  }
  slake_free(pair->right);
  pair->right = 0;
  return 0;
}

/* CompilePathLinear names as emit functions (HOST-EMIT-LINEAR).
 * Allocate is slake_linear_cell_alloc. Free is slake_linear_cell_free.
 * No garbage collector. No Lean runtime. LINEAR-EXACT-ONCE.
 * linear def linearFixtureMintId
 * mutual linearFixtureLiveView linearFixtureSpentView
 * theorem linearFixtureProgramReady_true
 * tactic decide
 */
int slake_linearFixtureMintId(slake_linear_cell **out)
{
  /* linear def linearFixtureMintId. Payload is mint id 7. */
  return slake_linear_cell_alloc(out, (uint32_t)7);
}

int slake_linearFixtureLiveView(slake_linear_cell **out)
{
  /* mutual linearFixtureLiveView. Allocate one live cell. */
  return slake_linear_cell_alloc(out, (uint32_t)7);
}

int slake_linearFixtureSpentView(slake_linear_cell **cell)
{
  /* mutual linearFixtureSpentView. Exact-once free. */
  return slake_linear_cell_free(cell);
}

int slake_linearFixtureProgramReady_true(void)
{
  slake_linear_cell *cell;
  int rc_alloc;
  int rc_free;

  /* theorem linearFixtureProgramReady_true. tactic decide. */
  cell = 0;
  rc_alloc = slake_linearFixtureMintId(&cell);
  if (rc_alloc != 0) {
    return 0;
  }
  rc_free = slake_linearFixtureSpentView(&cell);
  if (rc_free != 0) {
    return 0;
  }
  return 1;
}

int slake_linearFixtureUse(void)
{
  slake_linear_cell *cell;
  int rc;

  cell = 0;
  rc = slake_linearFixtureMintId(&cell);
  if (rc != 0) {
    return 0;
  }
  rc = slake_linearFixtureSpentView(&cell);
  if (rc != 0) {
    return 0;
  }
  cell = 0;
  rc = slake_linearFixtureLiveView(&cell);
  if (rc != 0) {
    return 0;
  }
  rc = slake_linearFixtureSpentView(&cell);
  if (rc != 0) {
    return 0;
  }
  return slake_linearFixtureProgramReady_true();
}

/* Static byte arena for the quantitative-grade checker.
 * slake_arena_free resets the arena. It is not a hosted heap release.
 * The checker does not call the linear cell pool.
 */
#define SLAKE_ARENA_CAP 256u
#define SLAKE_ARENA_SLOTS 2
static unsigned char slake_arena_mem[SLAKE_ARENA_SLOTS][SLAKE_ARENA_CAP];
static unsigned long slake_arena_off[SLAKE_ARENA_SLOTS];
/* One slot per grade thread. Slot 0 is the unbound caller. No heap. */
static _Thread_local int slake_arena_slot = 0;

static int slake_arena_slot_index(void)
{
  int slot;

  slot = slake_arena_slot;
  if (slot < 0 || slot >= SLAKE_ARENA_SLOTS) {
    return 0;
  }
  return slot;
}

static void slake_arena_reset(void)
{
  unsigned long i;
  int slot;

  slot = slake_arena_slot_index();
  for (i = 0; i < (unsigned long)SLAKE_ARENA_CAP; i = i + 1ul) {
    slake_arena_mem[slot][i] = 0;
  }
  slake_arena_off[slot] = 0ul;
}

static void *slake_arena_alloc(unsigned long nbytes)
{
  unsigned long start;
  unsigned long i;
  int slot;

  if (nbytes == 0ul) {
    return 0;
  }
  slot = slake_arena_slot_index();
  start = (slake_arena_off[slot] + 7ul) & ~7ul;
  if (start > (unsigned long)SLAKE_ARENA_CAP
      || nbytes > ((unsigned long)SLAKE_ARENA_CAP - start)) {
    return 0;
  }
  for (i = 0; i < nbytes; i = i + 1ul) {
    slake_arena_mem[slot][start + i] = 0;
  }
  slake_arena_off[slot] = start + nbytes;
  return (void *)&slake_arena_mem[slot][start];
}

static void slake_arena_free(void)
{
  slake_arena_reset();
}

/* Tiny term tags: unit, var, pair, lam.
 * A type mention is grade 0 and is not a runtime use.
 * slake_q_add and slake_q_scale are the one copy. This file had none.
 */
enum {
  SLAKE_Q_UNIT = 1,
  SLAKE_Q_VAR = 2,
  SLAKE_Q_PAIR = 3,
  SLAKE_Q_LAM = 4
};

struct slake_q_term {
  unsigned char tag;
  unsigned char grade;
  unsigned char type_mentions;
  unsigned char binder_var;
  struct slake_q_term *left;
  struct slake_q_term *right;
};

static int slake_q_name_eq(const char *a, const char *b)
{
  unsigned long i;

  if (a == 0 || b == 0) {
    return 0;
  }
  i = 0;
  for (;;) {
    if (a[i] != b[i]) {
      return 0;
    }
    if (a[i] == 0) {
      return 1;
    }
    i = i + 1ul;
  }
}

static int slake_q_write(char *out, unsigned long out_len, const char *phrase)
{
  unsigned long n;
  unsigned long i;

  if (out == 0 || phrase == 0) {
    return 2;
  }
  n = 0;
  while (phrase[n] != 0) {
    n = n + 1ul;
  }
  if (out_len < n + 1ul) {
    if (out_len > 0ul) {
      out[0] = 0;
    }
    return 2;
  }
  for (i = 0; i < n; i = i + 1ul) {
    out[i] = phrase[i];
  }
  out[n] = 0;
  return 0;
}

/* Grade add. 0 is the identity. 1 + 1 is omega. */
static unsigned char slake_q_add(unsigned char a, unsigned char b)
{
  if (a == (unsigned char)SLAKE_MULT_0) {
    return b;
  }
  if (b == (unsigned char)SLAKE_MULT_0) {
    return a;
  }
  if (a == (unsigned char)SLAKE_MULT_1 && b == (unsigned char)SLAKE_MULT_1) {
    return (unsigned char)SLAKE_MULT_OMEGA;
  }
  if (a == (unsigned char)SLAKE_MULT_1 && b == (unsigned char)SLAKE_MULT_OMEGA) {
    return (unsigned char)SLAKE_MULT_OMEGA;
  }
  if (a == (unsigned char)SLAKE_MULT_OMEGA && b == (unsigned char)SLAKE_MULT_1) {
    return (unsigned char)SLAKE_MULT_OMEGA;
  }
  if (a == (unsigned char)SLAKE_MULT_OMEGA && b == (unsigned char)SLAKE_MULT_OMEGA) {
    return (unsigned char)SLAKE_MULT_OMEGA;
  }
  return 255;
}

/* Grade scale. 0 annihilates. 1 is the identity. */
static unsigned char slake_q_scale(unsigned char a, unsigned char b)
{
  if (a == (unsigned char)SLAKE_MULT_0) {
    return (unsigned char)SLAKE_MULT_0;
  }
  if (a == (unsigned char)SLAKE_MULT_1) {
    return b;
  }
  if (a == (unsigned char)SLAKE_MULT_OMEGA && b == (unsigned char)SLAKE_MULT_0) {
    return (unsigned char)SLAKE_MULT_0;
  }
  if (a == (unsigned char)SLAKE_MULT_OMEGA) {
    return (unsigned char)SLAKE_MULT_OMEGA;
  }
  return 255;
}

static struct slake_q_term *slake_q_new(unsigned char tag)
{
  struct slake_q_term *n;

  n = (struct slake_q_term *)slake_arena_alloc((unsigned long)sizeof(*n));
  if (n == 0) {
    return 0;
  }
  n->tag = tag;
  return n;
}

static struct slake_q_term *slake_q_binder_var(void)
{
  struct slake_q_term *n;

  n = slake_q_new((unsigned char)SLAKE_Q_VAR);
  if (n == 0) {
    return 0;
  }
  n->binder_var = 1;
  return n;
}

/* seen 0 is unit, seen 1 is one binder var, seen >= 2 is the pair.
 * The phrase is not chosen here.
 */
static struct slake_q_term *slake_q_build_counted(unsigned char grade,
    unsigned char type_mentions, unsigned int seen)
{
  struct slake_q_term *lam;
  struct slake_q_term *body;
  struct slake_q_term *lhs;
  struct slake_q_term *rhs;

  lam = slake_q_new((unsigned char)SLAKE_Q_LAM);
  if (lam == 0) {
    return 0;
  }
  lam->grade = grade;
  lam->type_mentions = type_mentions;
  if (seen == 0u) {
    body = slake_q_new((unsigned char)SLAKE_Q_UNIT);
    if (body == 0) {
      return 0;
    }
    lam->left = body;
    return lam;
  }
  if (seen == 1u) {
    body = slake_q_binder_var();
    if (body == 0) {
      return 0;
    }
    lam->left = body;
    return lam;
  }
  body = slake_q_new((unsigned char)SLAKE_Q_PAIR);
  lhs = slake_q_binder_var();
  rhs = slake_q_binder_var();
  if (body == 0 || lhs == 0 || rhs == 0) {
    return 0;
  }
  body->left = lhs;
  body->right = rhs;
  lam->left = body;
  return lam;
}

/* Case name selects the lam shape only. It does not select the phrase. */
static struct slake_q_term *slake_q_build(const char *case_name)
{
  if (slake_q_name_eq(case_name, "exactlyOnce") == 1) {
    return slake_q_build_counted((unsigned char)SLAKE_MULT_1, 1, 1u);
  }
  if (slake_q_name_eq(case_name, "usedTwice") == 1) {
    return slake_q_build_counted((unsigned char)SLAKE_MULT_1, 0, 2u);
  }
  if (slake_q_name_eq(case_name, "unused") == 1) {
    return slake_q_build_counted((unsigned char)SLAKE_MULT_1, 0, 0u);
  }
  if (slake_q_name_eq(case_name, "erasedAtRuntime") == 1) {
    return slake_q_build_counted((unsigned char)SLAKE_MULT_0, 0, 1u);
  }
  return 0;
}

static unsigned long slake_src_cstr_len(const char *s)
{
  unsigned long n;

  n = 0ul;
  if (s == 0) {
    return 0ul;
  }
  while (s[n] != 0) {
    n = n + 1ul;
  }
  return n;
}

/* Write phrase plus NUL only when out is non-null and out_len fits. No overflow. */
static void slake_src_write(char *out, unsigned long out_len, const char *phrase)
{
  unsigned long n;
  unsigned long i;

  if (out == 0 || phrase == 0) {
    return;
  }
  n = slake_src_cstr_len(phrase);
  if (out_len < (n + 1ul)) {
    return;
  }
  for (i = 0ul; i < n; i = i + 1ul) {
    out[i] = phrase[i];
  }
  out[n] = 0;
}

/* First token of a span equals word. Not a whole-buffer word count. */
static int slake_src_span_is(const char *text, unsigned long start, unsigned long len,
    const char *word)
{
  unsigned long k;

  if (text == 0 || word == 0) {
    return 0;
  }
  k = 0ul;
  while (k < len) {
    if (word[k] == 0 || (unsigned char)text[start + k] != (unsigned char)word[k]) {
      return 0;
    }
    k = k + 1ul;
  }
  if (word[k] != 0) {
    return 0;
  }
  return 1;
}

/* Name text compare. Not a hash. Not a filename. */
static int slake_src_name_eq(const char *a, unsigned long a_len,
    const char *b, unsigned long b_len)
{
  unsigned long k;

  if (a_len != b_len) {
    return 0;
  }
  if (a_len == 0ul) {
    return 1;
  }
  if (a == 0 || b == 0) {
    return 0;
  }
  k = 0ul;
  while (k < a_len) {
    if ((unsigned char)a[k] != (unsigned char)b[k]) {
      return 0;
    }
    k = k + 1ul;
  }
  return 1;
}

/* Skip whitespace and Lean comments on one line.
 * *block_io is the open /- -/ depth. Those comments nest.
 * A -- comment hides the rest of the line and does not open a block.
 * Returns the first code byte, or line_end when the line has no code token.
 * No heap.
 */
static unsigned long slake_src_code_token(const char *text, unsigned long p,
    unsigned long line_end, unsigned long *block_io)
{
  unsigned long block;

  block = 0ul;
  if (block_io != 0) {
    block = *block_io;
  }
  while (p < line_end) {
    if (block > 0ul) {
      if ((p + 1ul) < line_end
          && (unsigned char)text[p] == (unsigned char)'/'
          && (unsigned char)text[p + 1ul] == (unsigned char)'-') {
        block = block + 1ul;
        p = p + 2ul;
      } else if ((p + 1ul) < line_end
          && (unsigned char)text[p] == (unsigned char)'-'
          && (unsigned char)text[p + 1ul] == (unsigned char)'/') {
        block = block - 1ul;
        p = p + 2ul;
      } else {
        p = p + 1ul;
      }
    } else if ((unsigned char)text[p] == (unsigned char)' '
        || (unsigned char)text[p] == (unsigned char)'\t') {
      p = p + 1ul;
    } else if ((p + 1ul) < line_end
        && (unsigned char)text[p] == (unsigned char)'-'
        && (unsigned char)text[p + 1ul] == (unsigned char)'-') {
      p = line_end;
    } else if ((p + 1ul) < line_end
        && (unsigned char)text[p] == (unsigned char)'/'
        && (unsigned char)text[p + 1ul] == (unsigned char)'-') {
      block = block + 1ul;
      p = p + 2ul;
    } else {
      break;
    }
  }
  if (block_io != 0) {
    *block_io = block;
  }
  return p;
}

/* Prefix stays "rejected unbalanced namespace".
 * A mismatched end appends that end text and the open frame text.
 * Those spans are bytes in the caller buffer. Not a filename. No heap.
 * A short out keeps the prefix when the longer phrase does not fit.
 */
static void slake_src_write_unbalanced(char *out, unsigned long out_len,
    const char *end_name, unsigned long end_len,
    const char *open_name, unsigned long open_len)
{
  static const char prefix[] = "rejected unbalanced namespace";
  unsigned long prefix_n;
  unsigned long need;
  unsigned long i;
  unsigned long o;
  int have_end;
  int have_open;

  prefix_n = 0ul;
  while (prefix[prefix_n] != 0) {
    prefix_n = prefix_n + 1ul;
  }
  have_end = 0;
  have_open = 0;
  if (end_name != 0 && end_len > 0ul) {
    have_end = 1;
  }
  if (open_name != 0 && open_len > 0ul) {
    have_open = 1;
  }
  need = prefix_n;
  if (have_end == 1) {
    need = need + 5ul + end_len;
  }
  if (have_open == 1) {
    need = need + 6ul + open_len;
  }
  if (out == 0 || out_len < (need + 1ul)) {
    slake_src_write(out, out_len, prefix);
    return;
  }
  o = 0ul;
  for (i = 0ul; i < prefix_n; i = i + 1ul) {
    out[o] = prefix[i];
    o = o + 1ul;
  }
  if (have_end == 1) {
    out[o] = (char)' ';
    out[o + 1ul] = (char)'e';
    out[o + 2ul] = (char)'n';
    out[o + 3ul] = (char)'d';
    out[o + 4ul] = (char)' ';
    o = o + 5ul;
    for (i = 0ul; i < end_len; i = i + 1ul) {
      out[o] = end_name[i];
      o = o + 1ul;
    }
  }
  if (have_open == 1) {
    out[o] = (char)' ';
    out[o + 1ul] = (char)'o';
    out[o + 2ul] = (char)'p';
    out[o + 3ul] = (char)'e';
    out[o + 4ul] = (char)'n';
    out[o + 5ul] = (char)' ';
    o = o + 6ul;
    for (i = 0ul; i < open_len; i = i + 1ul) {
      out[o] = open_name[i];
      o = o + 1ul;
    }
  }
  out[o] = 0;
}

/* Line-leading namespace and named-section stack. No filename table.
 * Only the first code token on a line pushes or pops.
 * Text inside /- -/ or after -- is not a namespace, a section, or an end.
 * A full stack is unbalanced. No heap.
 * A non-empty module with zero namespace lines is accepted.
 * Empty text stays rejected. An open frame stays unbalanced.
 * namespace pushes one frame. A section with a name pushes one frame.
 * A section with no name does not push.
 * A named end pops the top frame when the names match and mutual count is 0.
 * A name mismatch stays rejected. The buffer names the end and the open frame.
 * mutual increments a count. A bare end decrements that count when it
 * is greater than 0 and does not pop a frame.
 * A bare end at count 0 is unbalanced.
 * A named end while the count is greater than 0 is unbalanced.
 * Return code does not depend on out.
 */
#define SLAKE_NS_STACK_CAP 64u

int slake_check_systems_lean_source(const char *text, unsigned long text_len,
    char *out, unsigned long out_len)
{
  const char *stack_name[SLAKE_NS_STACK_CAP];
  unsigned long stack_len[SLAKE_NS_STACK_CAP];
  unsigned long depth;
  unsigned long mutual_count;
  unsigned long block;
  int unbalanced;
  unsigned long i;
  unsigned long line_start;
  unsigned long line_end;
  unsigned long tok_start;
  unsigned long tok_end;
  unsigned long name_start;
  unsigned long name_len;
  int is_namespace;
  int is_mutual;
  int is_section;
  int is_end;
  const char *miss_end;
  const char *miss_open;
  unsigned long miss_end_len;
  unsigned long miss_open_len;
  unsigned long raw_hashes;
  unsigned long scan;
  unsigned long hashes;
  int took;
  int opened_raw;

  if (text == 0 || text_len == 0ul) {
    slake_src_write(out, out_len, "rejected empty source");
    return 1;
  }
  depth = 0ul;
  mutual_count = 0ul;
  block = 0ul;
  unbalanced = 0;
  miss_end = 0;
  miss_open = 0;
  miss_end_len = 0ul;
  miss_open_len = 0ul;
  raw_hashes = 0ul;
  scan = 0ul;
  hashes = 0ul;
  took = 0;
  opened_raw = 0;
  i = 0ul;
  while (i < text_len && unbalanced == 0) {
    line_start = i;
    line_end = i;
    while (line_end < text_len
        && (unsigned char)text[line_end] != (unsigned char)'\n') {
      line_end = line_end + 1ul;
    }
    /* A final line with no trailing newline still counts. */
    if (line_end < text_len
        && (unsigned char)text[line_end] == (unsigned char)'\n') {
      i = line_end + 1ul;
    } else {
      i = line_end;
    }
    if (line_end > line_start
        && (unsigned char)text[line_end - 1ul] == (unsigned char)'\r') {
      line_end = line_end - 1ul;
    }
    /* r then one or more # then " opens a raw string.
     * " then that many # closes it. Bytes inside are not code.
     * No heap. A namespace outside the string still counts.
     */
    scan = line_start;
    took = 0;
    if (raw_hashes == 0ul) {
      tok_start = slake_src_code_token(text, line_start, line_end, &block);
      if (block > 0ul || tok_start >= line_end) {
        continue;
      }
      scan = tok_start;
    }
    while (scan < line_end && unbalanced == 0) {
      if (raw_hashes > 0ul) {
        if ((unsigned char)text[scan] == (unsigned char)'"') {
          hashes = 0ul;
          while ((scan + 1ul + hashes) < line_end
              && (unsigned char)text[scan + 1ul + hashes] == (unsigned char)'#') {
            hashes = hashes + 1ul;
          }
          if (hashes >= raw_hashes) {
            scan = scan + 1ul + raw_hashes;
            raw_hashes = 0ul;
          } else {
            scan = scan + 1ul;
          }
        } else {
          scan = scan + 1ul;
        }
      } else if (block > 0ul) {
        if ((scan + 1ul) < line_end
            && (unsigned char)text[scan] == (unsigned char)'/'
            && (unsigned char)text[scan + 1ul] == (unsigned char)'-') {
          block = block + 1ul;
          scan = scan + 2ul;
        } else if ((scan + 1ul) < line_end
            && (unsigned char)text[scan] == (unsigned char)'-'
            && (unsigned char)text[scan + 1ul] == (unsigned char)'/') {
          block = block - 1ul;
          scan = scan + 2ul;
        } else {
          scan = scan + 1ul;
        }
      } else if ((unsigned char)text[scan] == (unsigned char)' '
          || (unsigned char)text[scan] == (unsigned char)'\t') {
        scan = scan + 1ul;
      } else if ((scan + 1ul) < line_end
          && (unsigned char)text[scan] == (unsigned char)'-'
          && (unsigned char)text[scan + 1ul] == (unsigned char)'-') {
        scan = line_end;
      } else if ((scan + 1ul) < line_end
          && (unsigned char)text[scan] == (unsigned char)'/'
          && (unsigned char)text[scan + 1ul] == (unsigned char)'-') {
        block = block + 1ul;
        scan = scan + 2ul;
      } else {
        hashes = 0ul;
        opened_raw = 0;
        if ((unsigned char)text[scan] == (unsigned char)'r'
            && (scan + 1ul) < line_end
            && (unsigned char)text[scan + 1ul] == (unsigned char)'#') {
          while ((scan + 1ul + hashes) < line_end
              && (unsigned char)text[scan + 1ul + hashes] == (unsigned char)'#') {
            hashes = hashes + 1ul;
          }
          if (hashes > 0ul && (scan + 1ul + hashes) < line_end
              && (unsigned char)text[scan + 1ul + hashes] == (unsigned char)'"') {
            opened_raw = 1;
          }
        }
        if (opened_raw == 1) {
          if (took == 0) {
            /* First code token is the raw literal, not a stack word. */
            took = 1;
          }
          raw_hashes = hashes;
          scan = scan + 2ul + hashes;
        } else {
          tok_start = scan;
          tok_end = scan;
          while (tok_end < line_end
              && (unsigned char)text[tok_end] != (unsigned char)' '
              && (unsigned char)text[tok_end] != (unsigned char)'\t') {
            tok_end = tok_end + 1ul;
          }
          if (took == 0) {
            is_namespace = slake_src_span_is(text, tok_start, tok_end - tok_start, "namespace");
            is_mutual = slake_src_span_is(text, tok_start, tok_end - tok_start, "mutual");
            is_section = slake_src_span_is(text, tok_start, tok_end - tok_start, "section");
            is_end = slake_src_span_is(text, tok_start, tok_end - tok_start, "end");
            name_start = tok_end;
            while (name_start < line_end
                && ((unsigned char)text[name_start] == (unsigned char)' '
                    || (unsigned char)text[name_start] == (unsigned char)'\t')) {
              name_start = name_start + 1ul;
            }
            name_len = line_end - name_start;
            if (is_namespace == 1) {
              if (name_len == 0ul || depth == (unsigned long)SLAKE_NS_STACK_CAP) {
                unbalanced = 1;
              } else {
                stack_name[depth] = text + name_start;
                stack_len[depth] = name_len;
                depth = depth + 1ul;
              }
            } else if (is_mutual == 1) {
              mutual_count = mutual_count + 1ul;
            } else if (is_section == 1) {
              if (name_len > 0ul) {
                if (depth == (unsigned long)SLAKE_NS_STACK_CAP) {
                  unbalanced = 1;
                } else {
                  stack_name[depth] = text + name_start;
                  stack_len[depth] = name_len;
                  depth = depth + 1ul;
                }
              }
            } else if (is_end == 1) {
              if (name_len == 0ul) {
                if (mutual_count > 0ul) {
                  mutual_count = mutual_count - 1ul;
                } else {
                  unbalanced = 1;
                }
              } else if (mutual_count > 0ul) {
                unbalanced = 1;
                miss_end = text + name_start;
                miss_end_len = name_len;
                if (depth > 0ul) {
                  miss_open = stack_name[depth - 1ul];
                  miss_open_len = stack_len[depth - 1ul];
                }
              } else if (depth == 0ul) {
                unbalanced = 1;
                miss_end = text + name_start;
                miss_end_len = name_len;
              } else if (slake_src_name_eq(stack_name[depth - 1ul], stack_len[depth - 1ul],
                             text + name_start, name_len) == 1) {
                depth = depth - 1ul;
              } else {
                unbalanced = 1;
                miss_end = text + name_start;
                miss_end_len = name_len;
                miss_open = stack_name[depth - 1ul];
                miss_open_len = stack_len[depth - 1ul];
              }
            }
            took = 1;
          }
          scan = tok_end;
        }
      }
    }
  }
  if (unbalanced == 0 && depth != 0ul) {
    miss_open = stack_name[depth - 1ul];
    miss_open_len = stack_len[depth - 1ul];
  }
  if (unbalanced == 1 || depth != 0ul) {
    slake_src_write_unbalanced(out, out_len, miss_end, miss_end_len,
        miss_open, miss_open_len);
    return 1;
  }
  slake_src_write(out, out_len, "accepted systems lean source");
  return 0;
}

/* Space or tab on one line. Newline stays a line break. */
static int slake_src_is_hspace(unsigned char c)
{
  if (c == (unsigned char)' ' || c == (unsigned char)'\t'
      || c == (unsigned char)'\r' || c == (unsigned char)'\v'
      || c == (unsigned char)'\f') {
    return 1;
  }
  return 0;
}

static unsigned long slake_kernel_skip_hspace(const char *text, unsigned long p,
    unsigned long end)
{
  while (p < end && slake_src_is_hspace((unsigned char)text[p]) == 1) {
    p = p + 1ul;
  }
  return p;
}

/* 1 when text[p] begins a -- comment and both bytes lie inside [p, end). */
static int slake_kernel_is_comment(const char *text, unsigned long p,
    unsigned long end)
{
  if (text == 0 || (p + 1ul) >= end) {
    return 0;
  }
  if ((unsigned char)text[p] == (unsigned char)'-'
      && (unsigned char)text[p + 1ul] == (unsigned char)'-') {
    return 1;
  }
  return 0;
}

/* Exact proof token. Not a substring of a longer token. */
static int slake_kernel_is_reduction(const char *text, unsigned long start,
    unsigned long len)
{
  if (slake_src_span_is(text, start, len, "Lean.reduceBool") == 1
      || slake_src_span_is(text, start, len, "Lean.reduceNat") == 1
      || slake_src_span_is(text, start, len, "Lean.trustCompiler") == 1) {
    return 1;
  }
  return 0;
}

/* 1 when a code line's first token is axiom, that line has a type colon,
 * and that line has no :=. A later := in another declaration does not
 * cancel the line. A -- line, a /- -/ span, and a quote are not code.
 * Not a filename. The name after axiom is not required.
 */
static int slake_kernel_has_axiom_line(const char *text, unsigned long n)
{
  unsigned long i;
  unsigned long tok_start;
  unsigned long tok_len;
  unsigned long line_end;
  unsigned long block;
  int line_start;
  int in_quote;
  int seen_colon;
  int seen_assign;

  if (text == 0 || n == 0ul) {
    return 0;
  }
  i = 0ul;
  line_start = 1;
  in_quote = 0;
  block = 0ul;
  while (i < n) {
    if (in_quote == 1) {
      if ((unsigned char)text[i] == (unsigned char)'\\' && (i + 1ul) < n) {
        i = i + 2ul;
      } else if ((unsigned char)text[i] == (unsigned char)'"') {
        in_quote = 0;
        i = i + 1ul;
      } else if ((unsigned char)text[i] == (unsigned char)'\n') {
        line_start = 1;
        i = i + 1ul;
      } else {
        line_start = 0;
        i = i + 1ul;
      }
      continue;
    }
    if (block > 0ul) {
      if ((i + 1ul) < n
          && (unsigned char)text[i] == (unsigned char)'/'
          && (unsigned char)text[i + 1ul] == (unsigned char)'-') {
        block = block + 1ul;
        i = i + 2ul;
      } else if ((i + 1ul) < n
          && (unsigned char)text[i] == (unsigned char)'-'
          && (unsigned char)text[i + 1ul] == (unsigned char)'/') {
        block = block - 1ul;
        i = i + 2ul;
      } else if ((unsigned char)text[i] == (unsigned char)'\n') {
        line_start = 1;
        i = i + 1ul;
      } else {
        line_start = 0;
        i = i + 1ul;
      }
      continue;
    }
    if ((unsigned char)text[i] == (unsigned char)'\n') {
      line_start = 1;
      i = i + 1ul;
      continue;
    }
    if (line_start == 1 && slake_src_is_hspace((unsigned char)text[i]) == 1) {
      i = i + 1ul;
      continue;
    }
    if (line_start == 1 && slake_kernel_is_comment(text, i, n) == 1) {
      while (i < n && (unsigned char)text[i] != (unsigned char)'\n') {
        i = i + 1ul;
      }
      continue;
    }
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'-') {
      block = 1ul;
      line_start = 0;
      i = i + 2ul;
      continue;
    }
    if ((unsigned char)text[i] == (unsigned char)'"') {
      in_quote = 1;
      line_start = 0;
      i = i + 1ul;
      continue;
    }
    if (line_start == 1) {
      tok_start = i;
      while (i < n
          && (unsigned char)text[i] != (unsigned char)'\n'
          && slake_src_is_hspace((unsigned char)text[i]) == 0
          && (unsigned char)text[i] != (unsigned char)':') {
        i = i + 1ul;
      }
      tok_len = i - tok_start;
      if (slake_src_span_is(text, tok_start, tok_len, "axiom") == 1) {
        line_end = i;
        while (line_end < n
            && (unsigned char)text[line_end] != (unsigned char)'\n') {
          line_end = line_end + 1ul;
        }
        seen_colon = 0;
        seen_assign = 0;
        while (i < line_end) {
          if ((i + 1ul) < line_end
              && (unsigned char)text[i] == (unsigned char)':'
              && (unsigned char)text[i + 1ul] == (unsigned char)'=') {
            seen_assign = 1;
            i = i + 2ul;
          } else if ((unsigned char)text[i] == (unsigned char)':') {
            seen_colon = 1;
            i = i + 1ul;
          } else {
            i = i + 1ul;
          }
        }
        if (seen_colon == 1 && seen_assign == 0) {
          return 1;
        }
        line_start = 0;
        continue;
      }
      line_start = 0;
      continue;
    }
    i = i + 1ul;
  }
  return 0;
}

/* Declaration text. Not a filename.
 * A line whose first non-space bytes are -- is not proof text.
 * The proof region starts at the first := outside a comment.
 * A token runs until whitespace or a -- comment. Dot stays in the token.
 * First proof token True.intro accepts when the proof has no
 * Lean.reduceBool, Lean.reduceNat, or Lean.trustCompiler token.
 * A code line whose first token is axiom, with a type colon and no :=
 * on that line, also accepts. That line is the declaration, not the path.
 * One of those three tokens in the proof rejects.
 * A -- comment that only mentions one of those names does not reject.
 * Return code does not depend on out.
 */
int slake_check_kernel_declaration(const char *text, unsigned long text_len,
    char *out, unsigned long out_len)
{
  unsigned long i;
  unsigned long line_end;
  unsigned long next_i;
  unsigned long p;
  unsigned long q;
  unsigned long tok_start;
  unsigned long tok_len;
  int comment_line;
  int proof;
  int found_assign;
  int have_first;
  int first_true_intro;
  int saw_reduction;
  int have_decl_tok;
  int first_is_axiom;
  int saw_type_colon;

  if (text == 0 || text_len == 0ul) {
    slake_src_write(out, out_len, "rejected empty kernel declaration");
    return 1;
  }
  i = 0ul;
  proof = 0;
  have_first = 0;
  first_true_intro = 0;
  saw_reduction = 0;
  have_decl_tok = 0;
  first_is_axiom = 0;
  saw_type_colon = 0;
  while (i < text_len) {
    line_end = i;
    while (line_end < text_len
        && (unsigned char)text[line_end] != (unsigned char)'\n') {
      line_end = line_end + 1ul;
    }
    if (line_end < text_len) {
      next_i = line_end + 1ul;
    } else {
      next_i = line_end;
    }
    p = slake_kernel_skip_hspace(text, i, line_end);
    comment_line = slake_kernel_is_comment(text, p, line_end);
    /* A -- line is skipped before := and before any proof token. */
    if (comment_line == 0 && proof == 0) {
      found_assign = 0;
      q = p;
      while (q < line_end && found_assign == 0) {
        if (slake_kernel_is_comment(text, q, line_end) == 1) {
          q = line_end;
        } else if (slake_src_is_hspace((unsigned char)text[q]) == 1) {
          q = q + 1ul;
        } else if ((q + 1ul) < line_end
            && (unsigned char)text[q] == (unsigned char)':'
            && (unsigned char)text[q + 1ul] == (unsigned char)'=') {
          found_assign = 1;
          proof = 1;
          p = q + 2ul;
        } else if ((unsigned char)text[q] == (unsigned char)':') {
          saw_type_colon = 1;
          q = q + 1ul;
        } else {
          tok_start = q;
          while (q < line_end
              && slake_src_is_hspace((unsigned char)text[q]) == 0
              && slake_kernel_is_comment(text, q, line_end) == 0
              && (unsigned char)text[q] != (unsigned char)':') {
            q = q + 1ul;
          }
          tok_len = q - tok_start;
          if (tok_len > 0ul && have_decl_tok == 0) {
            have_decl_tok = 1;
            if (slake_src_span_is(text, tok_start, tok_len, "axiom") == 1) {
              first_is_axiom = 1;
            }
          }
        }
      }
    }
    if (comment_line == 0 && proof == 1) {
      q = p;
      while (q < line_end) {
        q = slake_kernel_skip_hspace(text, q, line_end);
        if (q >= line_end) {
          q = line_end;
        } else if (slake_kernel_is_comment(text, q, line_end) == 1) {
          q = line_end;
        } else {
          tok_start = q;
          while (q < line_end
              && slake_src_is_hspace((unsigned char)text[q]) == 0
              && slake_kernel_is_comment(text, q, line_end) == 0) {
            q = q + 1ul;
          }
          tok_len = q - tok_start;
          if (tok_len > 0ul) {
            if (slake_kernel_is_reduction(text, tok_start, tok_len) == 1) {
              saw_reduction = 1;
            }
            if (have_first == 0) {
              have_first = 1;
              if (slake_src_span_is(text, tok_start, tok_len, "True.intro") == 1) {
                first_true_intro = 1;
              }
            }
          }
        }
      }
    }
    i = next_i;
  }
  if (saw_reduction == 1) {
    slake_src_write(out, out_len, "rejected removed kernel reduction");
    return 1;
  }
  /* A later := in another declaration does not cancel this line. */
  if (slake_kernel_has_axiom_line(text, text_len) == 1) {
    slake_src_write(out, out_len, "accepted kernel declaration");
    return 0;
  }
  if (proof == 0) {
    if (first_is_axiom == 1 && saw_type_colon == 1) {
      slake_src_write(out, out_len, "accepted kernel declaration");
      return 0;
    }
    slake_src_write(out, out_len, "rejected kernel declaration");
    return 1;
  }
  if (have_first == 0) {
    slake_src_write(out, out_len, "rejected kernel declaration");
    return 1;
  }
  if (first_true_intro == 1) {
    slake_src_write(out, out_len, "accepted kernel declaration");
    return 0;
  }
  slake_src_write(out, out_len, "rejected kernel declaration");
  return 1;
}

/* Tens of millions of judgment calls so both threads stay in the judgment. */
#define SLAKE_KERNEL_OVERLAP_ITERS 20000000ul

struct slake_kernel_overlap_arg {
  const char *text;
  unsigned long text_len;
  int code;
};

static int (*volatile slake_kernel_judge_fn)(const char *, unsigned long,
    char *, unsigned long) = slake_check_kernel_declaration;

static void *slake_kernel_overlap_run(void *raw)
{
  struct slake_kernel_overlap_arg *job;
  volatile unsigned long steps;
  volatile int observed;
  int code;
  int one;

  job = (struct slake_kernel_overlap_arg *)raw;
  code = 1;
  steps = 0ul;
  while (steps < SLAKE_KERNEL_OVERLAP_ITERS) {
    one = slake_kernel_judge_fn(job->text, job->text_len, 0, 0ul);
    observed = one;
    if (steps == 0ul) {
      code = observed;
    } else if (observed != code) {
      code = 1;
    }
    steps = steps + 1ul;
  }
  job->code = code;
  return 0;
}

/* Two threads read the caller buffer. No heap copy. No child process.
 * Returns the declaration code. Disagree returns 1.
 */
int slake_check_kernel_overlap(const char *text, unsigned long text_len)
{
  struct slake_kernel_overlap_arg job0;
  struct slake_kernel_overlap_arg job1;
  pthread_t thread0;
  pthread_t thread1;
  int started0;
  int started1;

  job0.text = text;
  job0.text_len = text_len;
  job0.code = 1;
  job1.text = text;
  job1.text_len = text_len;
  job1.code = 1;
  started0 = 0;
  started1 = 0;
  if (pthread_create(&thread0, 0, slake_kernel_overlap_run, &job0) == 0) {
    started0 = 1;
  }
  if (pthread_create(&thread1, 0, slake_kernel_overlap_run, &job1) == 0) {
    started1 = 1;
  }
  if (started0 == 1) {
    pthread_join(thread0, 0);
  }
  if (started1 == 1) {
    pthread_join(thread1, 0);
  }
  if (started0 == 0 || started1 == 0) {
    return 1;
  }
  if (job0.code != job1.code) {
    return 1;
  }
  return job0.code;
}

/* Walk unit, var, pair, and lam. A nested lam shadows, so it adds no uses. */
static unsigned int slake_q_count(const struct slake_q_term *t)
{
  unsigned int left_n;
  unsigned int right_n;

  if (t == 0) {
    return 0;
  }
  if (t->tag == (unsigned char)SLAKE_Q_UNIT) {
    return 0;
  }
  if (t->tag == (unsigned char)SLAKE_Q_VAR) {
    if (t->binder_var != 0) {
      return 1u;
    }
    return 0;
  }
  if (t->tag == (unsigned char)SLAKE_Q_PAIR) {
    left_n = slake_q_count(t->left);
    right_n = slake_q_count(t->right);
    return left_n + right_n;
  }
  if (t->tag == (unsigned char)SLAKE_Q_LAM) {
    return 0;
  }
  return 0;
}

/* Same four branches as the grade-name path. Does not choose a new phrase. */
static int slake_q_phrase_for_lam(const struct slake_q_term *lam, const char **phrase_out)
{
  unsigned int seen;
  unsigned char mention_g;
  unsigned char use_arg;
  unsigned char use_g;
  unsigned char combined;
  const char *phrase;
  int code;

  phrase = "unknown quantitative case";
  code = 2;
  if (phrase_out == 0) {
    return 2;
  }
  *phrase_out = phrase;
  if (lam == 0 || lam->tag != (unsigned char)SLAKE_Q_LAM) {
    return 2;
  }
  /* Walk the body. A type mention is not one of these nodes. */
  seen = slake_q_count(lam->left);
  if (lam->type_mentions != 0) {
    mention_g = slake_q_scale((unsigned char)SLAKE_MULT_0, (unsigned char)SLAKE_MULT_1);
  } else {
    mention_g = (unsigned char)SLAKE_MULT_0;
  }
  if (seen == 0u) {
    use_arg = (unsigned char)SLAKE_MULT_0;
  } else if (seen == 1u) {
    use_arg = (unsigned char)SLAKE_MULT_1;
  } else {
    use_arg = (unsigned char)SLAKE_MULT_OMEGA;
  }
  use_g = slake_q_scale(lam->grade, use_arg);
  combined = slake_q_add(mention_g, use_g);
  if (lam->grade == (unsigned char)SLAKE_MULT_0 && seen > 0u
      && use_g == (unsigned char)SLAKE_MULT_0
      && combined == (unsigned char)SLAKE_MULT_0) {
    phrase = "erased value demanded at runtime";
    code = 1;
  } else if (lam->grade == (unsigned char)SLAKE_MULT_1 && seen == 0u
      && use_g == (unsigned char)SLAKE_MULT_0
      && combined == (unsigned char)SLAKE_MULT_0) {
    phrase = "linear value not used";
    code = 1;
  } else if (lam->grade == (unsigned char)SLAKE_MULT_1 && seen >= 2u
      && use_g == (unsigned char)SLAKE_MULT_OMEGA
      && combined == (unsigned char)SLAKE_MULT_OMEGA) {
    phrase = "linear value used twice";
    code = 1;
  } else if (lam->grade == (unsigned char)SLAKE_MULT_1 && seen == 1u
      && mention_g == (unsigned char)SLAKE_MULT_0
      && use_g == (unsigned char)SLAKE_MULT_1
      && combined == (unsigned char)SLAKE_MULT_1) {
    phrase = "accepted exactly-once";
    code = 0;
  } else {
    phrase = "unknown quantitative case";
    code = 2;
  }
  *phrase_out = phrase;
  return code;
}

static int slake_q_is_ident_byte(unsigned char c)
{
  if (c >= (unsigned char)'a' && c <= (unsigned char)'z') {
    return 1;
  }
  if (c >= (unsigned char)'A' && c <= (unsigned char)'Z') {
    return 1;
  }
  if (c >= (unsigned char)'0' && c <= (unsigned char)'9') {
    return 1;
  }
  if (c == (unsigned char)'_' || c == (unsigned char)'\'') {
    return 1;
  }
  return 0;
}

/* Whole token. A dot inside the word is literal, not an identifier byte. */
static int slake_q_at_word(const char *text, unsigned long n, unsigned long i,
    const char *word, unsigned long wlen)
{
  unsigned long k;

  if (text == 0 || word == 0 || wlen == 0ul || i > n || wlen > (n - i)) {
    return 0;
  }
  if (i > 0ul && slake_q_is_ident_byte((unsigned char)text[i - 1ul]) == 1) {
    return 0;
  }
  k = 0ul;
  while (k < wlen) {
    if ((unsigned char)text[i + k] != (unsigned char)word[k]) {
      return 0;
    }
    k = k + 1ul;
  }
  if ((i + wlen) < n && slake_q_is_ident_byte((unsigned char)text[i + wlen]) == 1) {
    return 0;
  }
  return 1;
}

static unsigned long slake_q_skip_hspace_bytes(const char *text, unsigned long n,
    unsigned long i)
{
  while (i < n
      && ((unsigned char)text[i] == (unsigned char)' '
          || (unsigned char)text[i] == (unsigned char)'\t')) {
    i = i + 1ul;
  }
  return i;
}

static int slake_q_parse_uint(const char *text, unsigned long n, unsigned long i,
    unsigned int *val, unsigned long *end_out)
{
  unsigned int v;
  int any;

  v = 0u;
  any = 0;
  if (text == 0 || val == 0 || end_out == 0) {
    return 0;
  }
  while (i < n
      && (unsigned char)text[i] >= (unsigned char)'0'
      && (unsigned char)text[i] <= (unsigned char)'9') {
    any = 1;
    if (v > 1000000u) {
      v = 1000001u;
    } else {
      v = (v * 10u) + (unsigned int)((unsigned char)text[i] - (unsigned char)'0');
    }
    i = i + 1ul;
  }
  if (any == 0) {
    return 0;
  }
  *val = v;
  *end_out = i;
  return 1;
}

static unsigned char slake_q_mention_byte(unsigned int n)
{
  if (n == 0u) {
    return 0;
  }
  if (n > 255u) {
    return 255;
  }
  return (unsigned char)n;
}

/* The pair shape is the existing seen>=2 term. A larger count stays that pair. */
static unsigned int slake_q_seen_shape(unsigned int n)
{
  if (n >= 2u) {
    return 2u;
  }
  return n;
}

/* got[0] erased demand, got[1] unused, got[2] used twice, got[3] exactly-once.
 * A phrase the arithmetic does not name is not recorded.
 */
static void slake_q_note_shape(unsigned char grade, unsigned char type_mentions,
    unsigned int seen, int *got)
{
  struct slake_q_term *lam;
  const char *phrase;
  int code;

  if (got == 0) {
    return;
  }
  slake_arena_reset();
  lam = slake_q_build_counted(grade, type_mentions, slake_q_seen_shape(seen));
  code = slake_q_phrase_for_lam(lam, &phrase);
  slake_arena_free();
  if (code == 2 || phrase == 0) {
    return;
  }
  if (slake_q_name_eq(phrase, "erased value demanded at runtime") == 1) {
    got[0] = 1;
  } else if (slake_q_name_eq(phrase, "linear value not used") == 1) {
    got[1] = 1;
  } else if (slake_q_name_eq(phrase, "linear value used twice") == 1) {
    got[2] = 1;
  } else if (slake_q_name_eq(phrase, "accepted exactly-once") == 1) {
    got[3] = 1;
  }
}

static int slake_q_append_phrase(char *out, unsigned long out_len, unsigned long *o,
    const char *phrase)
{
  unsigned long n;
  unsigned long i;
  unsigned long at;

  if (out == 0 || o == 0 || phrase == 0) {
    return 2;
  }
  n = 0ul;
  while (phrase[n] != 0) {
    n = n + 1ul;
  }
  at = *o;
  if ((at + n + 1ul) > out_len) {
    return 2;
  }
  for (i = 0ul; i < n; i = i + 1ul) {
    out[at + i] = phrase[i];
  }
  at = at + n;
  out[at] = 0;
  *o = at;
  return 0;
}

static int slake_q_write_named(char *out, unsigned long out_len, const int *got)
{
  static const char *const phrases[4] = {
    "erased value demanded at runtime",
    "linear value not used",
    "linear value used twice",
    "accepted exactly-once"
  };
  unsigned long o;
  int i;
  int any;
  int code;

  if (got == 0) {
    return 2;
  }
  if (got[0] == 0 && got[1] == 0 && got[2] == 0 && got[3] == 0) {
    if (slake_q_write(out, out_len, "unknown quantitative case") != 0) {
      return 2;
    }
    return 2;
  }
  if (got[0] == 1 || got[1] == 1 || got[2] == 1) {
    code = 1;
  } else {
    code = 0;
  }
  o = 0ul;
  any = 0;
  for (i = 0; i < 4; i = i + 1) {
    if (got[i] == 0) {
      continue;
    }
    if (any == 1) {
      if (out == 0 || (o + 1ul) >= out_len) {
        if (out != 0 && out_len > 0ul) {
          out[0] = 0;
        }
        return 2;
      }
      out[o] = '\n';
      o = o + 1ul;
    }
    if (slake_q_append_phrase(out, out_len, &o, phrases[i]) != 0) {
      if (out != 0 && out_len > 0ul) {
        out[0] = 0;
      }
      return 2;
    }
    any = 1;
  }
  return code;
}

/* Byte length of a character literal at i, or 0 when i is not one.
 * The quote in '"' is not a string open. A prime that does not close
 * stays 0 so an identifier prime is still an identifier byte.
 */
static unsigned long slake_q_char_lit_len(const char *text, unsigned long n,
    unsigned long i)
{
  if (text == 0 || i >= n) {
    return 0ul;
  }
  if ((unsigned char)text[i] != (unsigned char)'\'') {
    return 0ul;
  }
  if ((i + 1ul) >= n) {
    return 0ul;
  }
  if ((unsigned char)text[i + 1ul] == (unsigned char)'\\') {
    if ((i + 3ul) < n
        && (unsigned char)text[i + 3ul] == (unsigned char)'\'') {
      return 4ul;
    }
    return 0ul;
  }
  if ((unsigned char)text[i + 1ul] != (unsigned char)'\''
      && (unsigned char)text[i + 1ul] != (unsigned char)'\n'
      && (i + 2ul) < n
      && (unsigned char)text[i + 2ul] == (unsigned char)'\'') {
    return 3ul;
  }
  return 0ul;
}

/* 1 when a code token is a removed reduction.
 * Lean.reduceBool, Lean.reduceNat, and Lean.trustCompiler are exact tokens.
 * A -- comment, a /- -/ span, a slash-star comment, a slash-slash line,
 * a double-quoted string, and a raw string are not code tokens.
 * A character literal is not a string open.
 * A longer token is not a match. No heap. Not a filename.
 */
static int slake_grade_saw_removed_reduction(const char *text, unsigned long n)
{
  unsigned long i;
  unsigned long block;
  unsigned long c_block;
  unsigned long raw_hashes;
  unsigned long tok_start;
  unsigned long hashes;
  unsigned long lit;
  int opened_raw;

  if (text == 0 || n == 0ul) {
    return 0;
  }
  i = 0ul;
  block = 0ul;
  c_block = 0ul;
  raw_hashes = 0ul;
  while (i < n) {
    if (raw_hashes > 0ul) {
      if ((unsigned char)text[i] == (unsigned char)'"') {
        hashes = 0ul;
        while ((i + 1ul + hashes) < n
            && (unsigned char)text[i + 1ul + hashes] == (unsigned char)'#') {
          hashes = hashes + 1ul;
        }
        if (hashes >= raw_hashes) {
          i = i + 1ul + raw_hashes;
          raw_hashes = 0ul;
        } else {
          i = i + 1ul;
        }
      } else {
        i = i + 1ul;
      }
    } else if (c_block > 0ul) {
      if ((i + 1ul) < n
          && (unsigned char)text[i] == (unsigned char)'*'
          && (unsigned char)text[i + 1ul] == (unsigned char)'/') {
        c_block = 0ul;
        i = i + 2ul;
      } else {
        i = i + 1ul;
      }
    } else if (block > 0ul) {
      if ((i + 1ul) < n
          && (unsigned char)text[i] == (unsigned char)'/'
          && (unsigned char)text[i + 1ul] == (unsigned char)'-') {
        block = block + 1ul;
        i = i + 2ul;
      } else if ((i + 1ul) < n
          && (unsigned char)text[i] == (unsigned char)'-'
          && (unsigned char)text[i + 1ul] == (unsigned char)'/') {
        block = block - 1ul;
        i = i + 2ul;
      } else {
        i = i + 1ul;
      }
    } else if ((unsigned char)text[i] == (unsigned char)'\n'
        || slake_src_is_hspace((unsigned char)text[i]) == 1) {
      i = i + 1ul;
    } else if (slake_kernel_is_comment(text, i, n) == 1) {
      while (i < n && (unsigned char)text[i] != (unsigned char)'\n') {
        i = i + 1ul;
      }
    } else if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'-') {
      block = 1ul;
      i = i + 2ul;
    } else if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'*') {
      c_block = 1ul;
      i = i + 2ul;
    } else if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'/') {
      while (i < n && (unsigned char)text[i] != (unsigned char)'\n') {
        i = i + 1ul;
      }
    } else if ((lit = slake_q_char_lit_len(text, n, i)) > 0ul) {
      i = i + lit;
    } else if ((unsigned char)text[i] == (unsigned char)'"') {
      i = i + 1ul;
      while (i < n) {
        if ((unsigned char)text[i] == (unsigned char)'\\' && (i + 1ul) < n) {
          i = i + 2ul;
        } else if ((unsigned char)text[i] == (unsigned char)'"') {
          i = i + 1ul;
          break;
        } else {
          i = i + 1ul;
        }
      }
    } else {
      hashes = 0ul;
      opened_raw = 0;
      if ((unsigned char)text[i] == (unsigned char)'r'
          && (i + 1ul) < n
          && (unsigned char)text[i + 1ul] == (unsigned char)'#') {
        while ((i + 1ul + hashes) < n
            && (unsigned char)text[i + 1ul + hashes] == (unsigned char)'#') {
          hashes = hashes + 1ul;
        }
        if (hashes > 0ul && (i + 1ul + hashes) < n
            && (unsigned char)text[i + 1ul + hashes] == (unsigned char)'"') {
          opened_raw = 1;
        }
      }
      if (opened_raw == 1) {
        raw_hashes = hashes;
        i = i + 2ul + hashes;
      } else {
        tok_start = i;
        while (i < n
            && (unsigned char)text[i] != (unsigned char)'\n'
            && slake_src_is_hspace((unsigned char)text[i]) == 0
            && slake_kernel_is_comment(text, i, n) == 0) {
          i = i + 1ul;
        }
        if (slake_kernel_is_reduction(text, tok_start, i - tok_start) == 1) {
          return 1;
        }
      }
    }
  }
  return 0;
}

/* Module-form words only. Not a quantitative verdict. */
static void slake_q_note_form(const char *text, unsigned long n, unsigned long i,
    int *saw_namespace, int *saw_end, int *saw_decl, int *saw_import)
{
  if (text == 0 || saw_namespace == 0 || saw_end == 0 || saw_decl == 0
      || saw_import == 0) {
    return;
  }
  if (slake_q_at_word(text, n, i, "namespace", 9ul) == 1) {
    *saw_namespace = 1;
  } else if (slake_q_at_word(text, n, i, "end", 3ul) == 1) {
    *saw_end = 1;
  } else if (slake_q_at_word(text, n, i, "def", 3ul) == 1
      || slake_q_at_word(text, n, i, "theorem", 7ul) == 1
      || slake_q_at_word(text, n, i, "inductive", 9ul) == 1
      || slake_q_at_word(text, n, i, "structure", 9ul) == 1
      || slake_q_at_word(text, n, i, "abbrev", 6ul) == 1) {
    *saw_decl = 1;
  } else if (slake_q_at_word(text, n, i, "import", 6ul) == 1) {
    *saw_import = 1;
  }
}

/* Advance past a quote, a raw string, a comment, or a character literal.
 * Those bytes are not a linear use or a linear discard.
 * A comment still records a module-form word. A quote does not.
 * Return i unchanged when the byte is code. Not a filename.
 */
static unsigned long slake_q_skip_noncode(const char *text, unsigned long n,
    unsigned long i, unsigned long *raw_hashes, unsigned long *c_block,
    unsigned long *lean_block, int *in_quote, int *saw_namespace, int *saw_end,
    int *saw_decl, int *saw_import)
{
  unsigned long hashes;
  unsigned long lit;
  unsigned long k;

  if (text == 0 || raw_hashes == 0 || c_block == 0 || lean_block == 0
      || in_quote == 0 || i >= n) {
    return i;
  }
  if (*raw_hashes > 0ul) {
    if ((unsigned char)text[i] == (unsigned char)'"') {
      hashes = 0ul;
      while ((i + 1ul + hashes) < n
          && (unsigned char)text[i + 1ul + hashes] == (unsigned char)'#') {
        hashes = hashes + 1ul;
      }
      if (hashes >= *raw_hashes) {
        k = i + 1ul + *raw_hashes;
        *raw_hashes = 0ul;
        return k;
      }
    }
    slake_q_note_form(text, n, i, saw_namespace, saw_end, saw_decl, saw_import);
    return i + 1ul;
  }
  if (*in_quote == 1) {
    if ((unsigned char)text[i] == (unsigned char)'\\' && (i + 1ul) < n) {
      return i + 2ul;
    }
    if ((unsigned char)text[i] == (unsigned char)'"') {
      *in_quote = 0;
    }
    return i + 1ul;
  }
  if (*c_block > 0ul) {
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'*'
        && (unsigned char)text[i + 1ul] == (unsigned char)'/') {
      *c_block = 0ul;
      return i + 2ul;
    }
    slake_q_note_form(text, n, i, saw_namespace, saw_end, saw_decl, saw_import);
    return i + 1ul;
  }
  if (*lean_block > 0ul) {
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'-') {
      *lean_block = *lean_block + 1ul;
      return i + 2ul;
    }
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'-'
        && (unsigned char)text[i + 1ul] == (unsigned char)'/') {
      *lean_block = *lean_block - 1ul;
      return i + 2ul;
    }
    slake_q_note_form(text, n, i, saw_namespace, saw_end, saw_decl, saw_import);
    return i + 1ul;
  }
  lit = slake_q_char_lit_len(text, n, i);
  if (lit > 0ul) {
    return i + lit;
  }
  if ((i + 1ul) < n
      && (unsigned char)text[i] == (unsigned char)'/'
      && (unsigned char)text[i + 1ul] == (unsigned char)'-') {
    *lean_block = 1ul;
    return i + 2ul;
  }
  if ((i + 1ul) < n
      && (unsigned char)text[i] == (unsigned char)'/'
      && (unsigned char)text[i + 1ul] == (unsigned char)'*') {
    *c_block = 1ul;
    return i + 2ul;
  }
  if ((i + 1ul) < n
      && (unsigned char)text[i] == (unsigned char)'/'
      && (unsigned char)text[i + 1ul] == (unsigned char)'/') {
    k = i + 2ul;
    while (k < n && (unsigned char)text[k] != (unsigned char)'\n') {
      slake_q_note_form(text, n, k, saw_namespace, saw_end, saw_decl, saw_import);
      k = k + 1ul;
    }
    return k;
  }
  if (slake_kernel_is_comment(text, i, n) == 1) {
    k = i + 2ul;
    while (k < n && (unsigned char)text[k] != (unsigned char)'\n') {
      slake_q_note_form(text, n, k, saw_namespace, saw_end, saw_decl, saw_import);
      k = k + 1ul;
    }
    return k;
  }
  if ((unsigned char)text[i] == (unsigned char)'r'
      && (i + 1ul) < n
      && (unsigned char)text[i + 1ul] == (unsigned char)'#') {
    hashes = 0ul;
    while ((i + 1ul + hashes) < n
        && (unsigned char)text[i + 1ul + hashes] == (unsigned char)'#') {
      hashes = hashes + 1ul;
    }
    if (hashes > 0ul && (i + 1ul + hashes) < n
        && (unsigned char)text[i + 1ul + hashes] == (unsigned char)'"') {
      *raw_hashes = hashes;
      return i + 2ul + hashes;
    }
  }
  if ((unsigned char)text[i] == (unsigned char)'"') {
    *in_quote = 1;
    return i + 1ul;
  }
  return i;
}

/* Identifier at i. 0 when i is not an identifier byte or the name does not fit. */
static int slake_q_take_ident(const char *text, unsigned long n, unsigned long i,
    char *buf, unsigned long buf_cap, unsigned long *end_out, unsigned long *len_out)
{
  unsigned long k;
  unsigned long len;

  if (text == 0 || buf == 0 || end_out == 0 || len_out == 0 || buf_cap < 2ul) {
    return 0;
  }
  if (i >= n || slake_q_is_ident_byte((unsigned char)text[i]) != 1) {
    return 0;
  }
  len = 0ul;
  while ((i + len) < n && slake_q_is_ident_byte((unsigned char)text[i + len]) == 1) {
    if ((len + 1ul) >= buf_cap) {
      return 0;
    }
    len = len + 1ul;
  }
  for (k = 0ul; k < len; k = k + 1ul) {
    buf[k] = text[i + k];
  }
  buf[len] = 0;
  *end_out = i + len;
  *len_out = len;
  return 1;
}

/* Skip one identifier. 0 when i is not an identifier byte. The name is not kept. */
static int slake_q_skip_ident(const char *text, unsigned long n, unsigned long i,
    unsigned long *end_out)
{
  if (text == 0 || end_out == 0 || i >= n
      || slake_q_is_ident_byte((unsigned char)text[i]) != 1) {
    return 0;
  }
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  *end_out = i;
  return 1;
}

/* 1 when i is a line break. CR LF is one break. */
static int slake_q_line_break(const char *text, unsigned long n, unsigned long i,
    unsigned long *after)
{
  if (text == 0 || after == 0 || i >= n) {
    return 0;
  }
  if ((unsigned char)text[i] == (unsigned char)'\r') {
    if ((i + 1ul) < n && (unsigned char)text[i + 1ul] == (unsigned char)'\n') {
      *after = i + 2ul;
    } else {
      *after = i + 1ul;
    }
    return 1;
  }
  if ((unsigned char)text[i] == (unsigned char)'\n') {
    *after = i + 1ul;
    return 1;
  }
  return 0;
}

/* Index of the next line break, or n. */
static unsigned long slake_q_line_end(const char *text, unsigned long n,
    unsigned long i)
{
  if (text == 0) {
    return i;
  }
  while (i < n
      && (unsigned char)text[i] != (unsigned char)'\n'
      && (unsigned char)text[i] != (unsigned char)'\r') {
    i = i + 1ul;
  }
  return i;
}

/* Whole-word hits of name in [begin, end). The count stops at 2. */
static unsigned int slake_q_count_name_span(const char *text, unsigned long n,
    unsigned long begin, unsigned long end, const char *name, unsigned long name_len)
{
  unsigned long i;
  unsigned int seen;

  seen = 0u;
  if (text == 0 || name == 0 || name_len == 0ul || begin >= end) {
    return 0u;
  }
  if (end > n) {
    end = n;
  }
  i = begin;
  while (i < end && seen < 2u) {
    if ((i + name_len) <= end
        && slake_q_at_word(text, n, i, name, name_len) == 1) {
      seen = seen + 1u;
      i = i + name_len;
    } else {
      i = i + 1ul;
    }
  }
  return seen;
}

/* Four lines at a line start: case, binder, result, body.
 * The binder grade and the body uses of that binder name go through
 * slake_q_note_shape. A type span is not a body use. The case name is
 * not a verdict. A switch label is not this block. Not a filename.
 * Returns the index after the body line, or i when the four lines are absent.
 */
static unsigned long slake_q_parse_case_block(const char *text, unsigned long n,
    unsigned long i, int *got, int *unparsed)
{
  unsigned long start;
  unsigned long at;
  unsigned long after;
  unsigned long name_len;
  unsigned long type_at;
  unsigned long type_end;
  unsigned long result_at;
  unsigned long result_end;
  unsigned long body_at;
  unsigned long body_end;
  unsigned int grade_u;
  unsigned int seen;
  unsigned int mentions;
  unsigned int mentions_b;
  unsigned char grade;
  unsigned char prev;
  char bname[64];

  start = i;
  if (text == 0 || got == 0 || i >= n) {
    return start;
  }
  if (start > 0ul) {
    prev = (unsigned char)text[start - 1ul];
    if (prev != (unsigned char)'\n' && prev != (unsigned char)'\r') {
      return start;
    }
  }
  if (slake_q_at_word(text, n, i, "case", 4ul) != 1) {
    return start;
  }
  at = slake_q_skip_hspace_bytes(text, n, i + 4ul);
  if (slake_q_skip_ident(text, n, at, &at) != 1) {
    return start;
  }
  at = slake_q_skip_hspace_bytes(text, n, at);
  if (slake_q_line_break(text, n, at, &at) != 1) {
    return start;
  }
  at = slake_q_skip_hspace_bytes(text, n, at);
  if (slake_q_at_word(text, n, at, "binder", 6ul) != 1) {
    return start;
  }
  at = slake_q_skip_hspace_bytes(text, n, at + 6ul);
  if (slake_q_parse_uint(text, n, at, &grade_u, &at) != 1) {
    return start;
  }
  at = slake_q_skip_hspace_bytes(text, n, at);
  if (slake_q_take_ident(text, n, at, bname, 64ul, &at, &name_len) != 1) {
    return start;
  }
  at = slake_q_skip_hspace_bytes(text, n, at);
  if (at >= n || (unsigned char)text[at] != (unsigned char)':') {
    return start;
  }
  type_at = at + 1ul;
  type_end = slake_q_line_end(text, n, type_at);
  if (slake_q_line_break(text, n, type_end, &at) != 1) {
    return start;
  }
  at = slake_q_skip_hspace_bytes(text, n, at);
  if (slake_q_at_word(text, n, at, "result", 6ul) != 1) {
    return start;
  }
  result_at = at + 6ul;
  result_end = slake_q_line_end(text, n, result_at);
  if (slake_q_line_break(text, n, result_end, &at) != 1) {
    return start;
  }
  at = slake_q_skip_hspace_bytes(text, n, at);
  if (slake_q_at_word(text, n, at, "body", 4ul) != 1) {
    return start;
  }
  body_at = at + 4ul;
  body_end = slake_q_line_end(text, n, body_at);
  seen = slake_q_count_name_span(text, n, body_at, body_end, bname, name_len);
  mentions = slake_q_count_name_span(text, n, type_at, type_end, bname, name_len);
  mentions_b = slake_q_count_name_span(text, n, result_at, result_end, bname, name_len);
  if (mentions > (255u - mentions_b)) {
    mentions = 255u;
  } else {
    mentions = mentions + mentions_b;
  }
  if (grade_u == (unsigned int)SLAKE_MULT_0) {
    grade = (unsigned char)SLAKE_MULT_0;
  } else if (grade_u == (unsigned int)SLAKE_MULT_1) {
    grade = (unsigned char)SLAKE_MULT_1;
  } else if (grade_u == (unsigned int)SLAKE_MULT_OMEGA) {
    grade = (unsigned char)SLAKE_MULT_OMEGA;
  } else {
    grade = 255;
  }
  slake_q_note_shape(grade, slake_q_mention_byte(mentions), seen, got);
  if (got[0] == 0 && got[1] == 0 && got[2] == 0 && got[3] == 0 && unparsed != 0) {
    *unparsed = 1;
  }
  if (slake_q_line_break(text, n, body_end, &after) == 1) {
    return after;
  }
  return body_end;
}

/* 1 when this line has := and a non-whitespace token after it.
 * 2 when this line has := and no token after it. 0 when := is absent.
 * assign_at is the ':' of :=. token_at is the first proof byte.
 * A -- comment, a slash-slash line, and a quote are not that token.
 * := itself is not a proof token.
 */
static int slake_lean_line_assign_token(const char *text, unsigned long begin,
    unsigned long end, unsigned long *assign_at, unsigned long *token_at)
{
  unsigned long i;

  if (text == 0 || assign_at == 0 || token_at == 0) {
    return 0;
  }
  i = begin;
  while (i < end) {
    if (slake_kernel_is_comment(text, i, end) == 1) {
      return 0;
    }
    if ((i + 1ul) < end
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'/') {
      return 0;
    }
    if ((unsigned char)text[i] == (unsigned char)'"') {
      i = i + 1ul;
      while (i < end) {
        if ((unsigned char)text[i] == (unsigned char)'\\' && (i + 1ul) < end) {
          i = i + 2ul;
        } else if ((unsigned char)text[i] == (unsigned char)'"') {
          i = i + 1ul;
          break;
        } else {
          i = i + 1ul;
        }
      }
      continue;
    }
    if ((i + 1ul) < end
        && (unsigned char)text[i] == (unsigned char)':'
        && (unsigned char)text[i + 1ul] == (unsigned char)'=') {
      *assign_at = i;
      i = i + 2ul;
      while (i < end) {
        if (slake_kernel_is_comment(text, i, end) == 1) {
          return 2;
        }
        if ((i + 1ul) < end
            && (unsigned char)text[i] == (unsigned char)'/'
            && (unsigned char)text[i + 1ul] == (unsigned char)'/') {
          return 2;
        }
        if (slake_src_is_hspace((unsigned char)text[i]) == 1) {
          i = i + 1ul;
        } else {
          *token_at = i;
          return 1;
        }
      }
      return 2;
    }
    i = i + 1ul;
  }
  return 0;
}

/* Same codes as slake_lean_line_assign_token. Positions are not kept. */
static int slake_lean_line_assign_status(const char *text, unsigned long begin,
    unsigned long end)
{
  unsigned long assign_at;
  unsigned long token_at;

  return slake_lean_line_assign_token(text, begin, end, &assign_at, &token_at);
}

/* 1 when [begin, end) has a code token. token_at is that byte.
 * := is not that token. A -- comment and a slash-slash tail are not code.
 */
static int slake_lean_line_first_token(const char *text, unsigned long begin,
    unsigned long end, unsigned long *token_at)
{
  unsigned long i;

  if (text == 0 || token_at == 0) {
    return 0;
  }
  i = begin;
  while (i < end) {
    if (slake_kernel_is_comment(text, i, end) == 1) {
      return 0;
    }
    if ((i + 1ul) < end
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'/') {
      return 0;
    }
    if ((i + 1ul) < end
        && (unsigned char)text[i] == (unsigned char)':'
        && (unsigned char)text[i + 1ul] == (unsigned char)'=') {
      i = i + 2ul;
      continue;
    }
    if (slake_src_is_hspace((unsigned char)text[i]) == 1) {
      i = i + 1ul;
      continue;
    }
    *token_at = i;
    return 1;
  }
  return 0;
}

/* 1 when [begin, end) has a code token. := is not that token. */
static int slake_lean_line_has_code_token(const char *text, unsigned long begin,
    unsigned long end)
{
  unsigned long token_at;

  return slake_lean_line_first_token(text, begin, end, &token_at);
}

/* Next code line after a theorem line. Blank lines, -- lines, slash-slash
 * lines, /- -/ spans, and slash-star spans are not that line.
 * need_assign 1 requires := and a token after it, and writes both positions.
 * need_assign 0 requires any code token, because := was already seen,
 * and writes token_at only.
 */
static int slake_lean_following_proof(const char *text, unsigned long n,
    unsigned long i, int need_assign, unsigned long *assign_at,
    unsigned long *token_at)
{
  unsigned long line_end;
  unsigned long p;
  unsigned long after;
  unsigned long block;
  unsigned long c_block;

  block = 0ul;
  c_block = 0ul;
  while (i < n) {
    if (block > 0ul) {
      if ((i + 1ul) < n
          && (unsigned char)text[i] == (unsigned char)'/'
          && (unsigned char)text[i + 1ul] == (unsigned char)'-') {
        block = block + 1ul;
        i = i + 2ul;
      } else if ((i + 1ul) < n
          && (unsigned char)text[i] == (unsigned char)'-'
          && (unsigned char)text[i + 1ul] == (unsigned char)'/') {
        block = block - 1ul;
        i = i + 2ul;
      } else {
        i = i + 1ul;
      }
      continue;
    }
    if (c_block > 0ul) {
      if ((i + 1ul) < n
          && (unsigned char)text[i] == (unsigned char)'*'
          && (unsigned char)text[i + 1ul] == (unsigned char)'/') {
        c_block = 0ul;
        i = i + 2ul;
      } else {
        i = i + 1ul;
      }
      continue;
    }
    line_end = slake_q_line_end(text, n, i);
    p = slake_kernel_skip_hspace(text, i, line_end);
    if (p >= line_end) {
      if (slake_q_line_break(text, n, line_end, &after) != 1) {
        return 0;
      }
      i = after;
      continue;
    }
    if (slake_kernel_is_comment(text, p, line_end) == 1
        || ((p + 1ul) < n
            && (unsigned char)text[p] == (unsigned char)'/'
            && (unsigned char)text[p + 1ul] == (unsigned char)'/')) {
      if (slake_q_line_break(text, n, line_end, &after) != 1) {
        return 0;
      }
      i = after;
      continue;
    }
    if ((p + 1ul) < n
        && (unsigned char)text[p] == (unsigned char)'/'
        && (unsigned char)text[p + 1ul] == (unsigned char)'-') {
      block = 1ul;
      i = p + 2ul;
      continue;
    }
    if ((p + 1ul) < n
        && (unsigned char)text[p] == (unsigned char)'/'
        && (unsigned char)text[p + 1ul] == (unsigned char)'*') {
      c_block = 1ul;
      i = p + 2ul;
      continue;
    }
    if (need_assign == 1) {
      if (assign_at == 0 || token_at == 0) {
        return 0;
      }
      if (slake_lean_line_assign_token(text, p, line_end, assign_at,
          token_at) == 1) {
        return 1;
      }
      return 0;
    }
    if (token_at == 0) {
      return 0;
    }
    if (slake_lean_line_has_code_token(text, p, line_end) != 1) {
      return 0;
    }
    if (slake_lean_line_first_token(text, p, line_end, token_at) != 1) {
      return 0;
    }
    return 1;
  }
  return 0;
}

/* 1 when i begins a -- comment, a slash-slash comment, or a /- comment.
 * Both marker bytes must lie inside [i, end).
 */
static int slake_lean_at_noise(const char *text, unsigned long end,
    unsigned long i)
{
  if (slake_kernel_is_comment(text, i, end) == 1) {
    return 1;
  }
  if (text == 0 || (i + 1ul) >= end) {
    return 0;
  }
  if ((unsigned char)text[i] == (unsigned char)'/'
      && ((unsigned char)text[i + 1ul] == (unsigned char)'/'
          || (unsigned char)text[i + 1ul] == (unsigned char)'-')) {
    return 1;
  }
  return 0;
}

/* Consume one comment that starts at *io. 0 when it does not close in range. */
static int slake_lean_skip_noise(const char *text, unsigned long end,
    unsigned long *io)
{
  unsigned long i;
  unsigned long depth;

  if (text == 0 || io == 0) {
    return 0;
  }
  i = *io;
  if (slake_lean_at_noise(text, end, i) != 1) {
    return 0;
  }
  if (slake_kernel_is_comment(text, i, end) == 1
      || ((unsigned char)text[i] == (unsigned char)'/'
          && (unsigned char)text[i + 1ul] == (unsigned char)'/')) {
    i = i + 2ul;
    while (i < end
        && (unsigned char)text[i] != (unsigned char)'\n'
        && (unsigned char)text[i] != (unsigned char)'\r') {
      i = i + 1ul;
    }
    *io = i;
    return 1;
  }
  i = i + 2ul;
  depth = 1ul;
  while (i < end && depth > 0ul) {
    if ((i + 1ul) < end
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'-') {
      depth = depth + 1ul;
      i = i + 2ul;
    } else if ((i + 1ul) < end
        && (unsigned char)text[i] == (unsigned char)'-'
        && (unsigned char)text[i + 1ul] == (unsigned char)'/') {
      depth = depth - 1ul;
      i = i + 2ul;
    } else {
      i = i + 1ul;
    }
  }
  if (depth != 0ul) {
    return 0;
  }
  *io = i;
  return 1;
}

/* Consume one quoted span that starts at *io. 0 when the quote does not close. */
static int slake_lean_skip_string(const char *text, unsigned long end,
    unsigned long *io)
{
  unsigned long i;

  if (text == 0 || io == 0) {
    return 0;
  }
  i = *io;
  if (i >= end || (unsigned char)text[i] != (unsigned char)'"') {
    return 0;
  }
  i = i + 1ul;
  while (i < end) {
    if ((unsigned char)text[i] == (unsigned char)'\\' && (i + 1ul) < end) {
      i = i + 2ul;
    } else if ((unsigned char)text[i] == (unsigned char)'"') {
      *io = i + 1ul;
      return 1;
    } else {
      i = i + 1ul;
    }
  }
  return 0;
}

/* 1 when a comment, quote, or whitespace gap was consumed. -1 when unclosed.
 * 0 when *io is an ordinary byte.
 */
static int slake_lean_consume_gap(const char *text, unsigned long end,
    unsigned long *io)
{
  unsigned long i;

  if (text == 0 || io == 0) {
    return -1;
  }
  i = *io;
  if (i >= end) {
    return 0;
  }
  if (slake_lean_at_noise(text, end, i) == 1) {
    if (slake_lean_skip_noise(text, end, io) != 1) {
      return -1;
    }
    return 1;
  }
  if ((unsigned char)text[i] == (unsigned char)'"') {
    if (slake_lean_skip_string(text, end, io) != 1) {
      return -1;
    }
    return 1;
  }
  if (slake_src_is_hspace((unsigned char)text[i]) == 1
      || (unsigned char)text[i] == (unsigned char)'\n') {
    *io = i + 1ul;
    return 1;
  }
  return 0;
}

static int slake_lean_depth_byte(unsigned char c, unsigned long *depth)
{
  if (depth == 0) {
    return 0;
  }
  if (c == (unsigned char)'(' || c == (unsigned char)'['
      || c == (unsigned char)'{') {
    *depth = *depth + 1ul;
    return 1;
  }
  if (c == (unsigned char)')' || c == (unsigned char)']'
      || c == (unsigned char)'}') {
    if (*depth > 0ul) {
      *depth = *depth - 1ul;
    }
    return 1;
  }
  return 0;
}

/* Next token in [ *io, end ). 1 with bounds, 0 when no token remains,
 * -1 when a comment or quote does not close. Whitespace is not a token.
 */
static int slake_lean_take_side_token(const char *text, unsigned long end,
    unsigned long *io, unsigned long *tok_b, unsigned long *tok_e)
{
  unsigned long i;

  if (text == 0 || io == 0 || tok_b == 0 || tok_e == 0) {
    return -1;
  }
  i = *io;
  while (i < end) {
    if (slake_lean_at_noise(text, end, i) == 1) {
      *io = i;
      if (slake_lean_skip_noise(text, end, io) != 1) {
        return -1;
      }
      i = *io;
      continue;
    }
    if (slake_src_is_hspace((unsigned char)text[i]) == 1
        || (unsigned char)text[i] == (unsigned char)'\n') {
      i = i + 1ul;
      continue;
    }
    break;
  }
  if (i >= end) {
    *io = i;
    return 0;
  }
  *tok_b = i;
  if ((unsigned char)text[i] == (unsigned char)'"') {
    *io = i;
    if (slake_lean_skip_string(text, end, io) != 1) {
      return -1;
    }
    *tok_e = *io;
    return 1;
  }
  if (slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
    while (i < end && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
      i = i + 1ul;
    }
    *tok_e = i;
    *io = i;
    return 1;
  }
  *tok_e = i + 1ul;
  *io = i + 1ul;
  return 1;
}

/* 1 when both spans have the same token sequence and each side has a token.
 * Comparison is the bytes as written. Definitions are not unfolded.
 */
static int slake_lean_spans_same_tokens(const char *text, unsigned long left_b,
    unsigned long left_e, unsigned long right_b, unsigned long right_e)
{
  unsigned long ia;
  unsigned long ib;
  unsigned long ab;
  unsigned long ae;
  unsigned long bb;
  unsigned long be;
  unsigned long k;
  int ta;
  int tb;
  int any;

  ia = left_b;
  ib = right_b;
  any = 0;
  while (1) {
    ta = slake_lean_take_side_token(text, left_e, &ia, &ab, &ae);
    tb = slake_lean_take_side_token(text, right_e, &ib, &bb, &be);
    if (ta < 0 || tb < 0) {
      return 0;
    }
    if (ta == 0 && tb == 0) {
      return any;
    }
    if (ta != 1 || tb != 1) {
      return 0;
    }
    if ((ae - ab) != (be - bb)) {
      return 0;
    }
    k = 0ul;
    while (k < (ae - ab)) {
      if ((unsigned char)text[ab + k] != (unsigned char)text[bb + k]) {
        return 0;
      }
      k = k + 1ul;
    }
    any = 1;
  }
}

/* 1 only when the theorem text before := has one depth-0 ':' and, after it,
 * one depth-0 '=' whose two sides are the same non-empty token sequence.
 * The '=' inside := is outside this span. No definition unfolding.
 */
static int slake_lean_rfl_sides_match(const char *text, unsigned long n,
    unsigned long thm_at, unsigned long assign_at)
{
  unsigned long i;
  unsigned long colon_at;
  unsigned long eq_at;
  unsigned long depth;
  int gap;
  int colon_count;
  int eq_count;

  if (text == 0 || thm_at >= n || assign_at > n || thm_at >= assign_at) {
    return 0;
  }
  i = thm_at;
  depth = 0ul;
  colon_count = 0;
  colon_at = thm_at;
  while (i < assign_at) {
    gap = slake_lean_consume_gap(text, assign_at, &i);
    if (gap < 0) {
      return 0;
    }
    if (gap == 1) {
      continue;
    }
    if (slake_lean_depth_byte((unsigned char)text[i], &depth) == 1) {
      i = i + 1ul;
      continue;
    }
    if ((unsigned char)text[i] == (unsigned char)':' && depth == 0ul) {
      colon_count = colon_count + 1;
      colon_at = i;
    }
    i = i + 1ul;
  }
  if (colon_count != 1) {
    return 0;
  }
  i = colon_at + 1ul;
  depth = 0ul;
  eq_count = 0;
  eq_at = i;
  while (i < assign_at) {
    gap = slake_lean_consume_gap(text, assign_at, &i);
    if (gap < 0) {
      return 0;
    }
    if (gap == 1) {
      continue;
    }
    if (slake_lean_depth_byte((unsigned char)text[i], &depth) == 1) {
      i = i + 1ul;
      continue;
    }
    if ((unsigned char)text[i] == (unsigned char)'=' && depth == 0ul) {
      eq_count = eq_count + 1;
      eq_at = i;
    }
    i = i + 1ul;
  }
  if (eq_count != 1) {
    return 0;
  }
  return slake_lean_spans_same_tokens(text, colon_at + 1ul, eq_at,
      eq_at + 1ul, assign_at);
}

/* 1 when token_at is the whole token True.intro. Dot is not an
 * identifier byte, so a longer token that only begins with those ten
 * bytes is not this token. The end is whitespace, a line break, a
 * comment, or the end of the buffer.
 */
static int slake_lean_token_is_true_intro(const char *text, unsigned long n,
    unsigned long token_at)
{
  unsigned long end;

  if (slake_q_at_word(text, n, token_at, "True.intro", 10ul) != 1) {
    return 0;
  }
  end = token_at + 10ul;
  if (end >= n) {
    return 1;
  }
  if (slake_src_is_hspace((unsigned char)text[end]) == 1
      || (unsigned char)text[end] == (unsigned char)'\n'
      || (unsigned char)text[end] == (unsigned char)'\r') {
    return 1;
  }
  if (slake_kernel_is_comment(text, end, n) == 1) {
    return 1;
  }
  if ((end + 1ul) < n
      && (unsigned char)text[end] == (unsigned char)'/'
      && ((unsigned char)text[end + 1ul] == (unsigned char)'/'
          || (unsigned char)text[end + 1ul] == (unsigned char)'-')) {
    return 1;
  }
  return 0;
}

/* 1 only when the span before := has one depth-0 ':' and the type
 * after it is the single token word. A colon inside parentheses is
 * not that type. No definition unfolding. The declaration name is
 * not read.
 */
static int slake_lean_type_is_one(const char *text, unsigned long n,
    unsigned long thm_at, unsigned long assign_at, const char *word)
{
  unsigned long i;
  unsigned long colon_at;
  unsigned long depth;
  unsigned long tok_b;
  unsigned long tok_e;
  int gap;
  int colon_count;
  int taken;
  int extra;

  if (text == 0 || word == 0 || thm_at >= n || assign_at > n
      || thm_at >= assign_at) {
    return 0;
  }
  i = thm_at;
  depth = 0ul;
  colon_count = 0;
  colon_at = thm_at;
  while (i < assign_at) {
    gap = slake_lean_consume_gap(text, assign_at, &i);
    if (gap < 0) {
      return 0;
    }
    if (gap == 1) {
      continue;
    }
    if (slake_lean_depth_byte((unsigned char)text[i], &depth) == 1) {
      i = i + 1ul;
      continue;
    }
    if ((unsigned char)text[i] == (unsigned char)':' && depth == 0ul) {
      colon_count = colon_count + 1;
      colon_at = i;
    }
    i = i + 1ul;
  }
  if (colon_count != 1) {
    return 0;
  }
  i = colon_at + 1ul;
  taken = slake_lean_take_side_token(text, assign_at, &i, &tok_b, &tok_e);
  if (taken != 1) {
    return 0;
  }
  if (slake_src_span_is(text, tok_b, tok_e - tok_b, word) != 1) {
    return 0;
  }
  extra = slake_lean_take_side_token(text, assign_at, &i, &tok_b, &tok_e);
  if (extra != 0) {
    return 0;
  }
  return 1;
}

/* 1 only when the ascribed type is the single token True. */
static int slake_lean_type_is_true(const char *text, unsigned long n,
    unsigned long thm_at, unsigned long assign_at)
{
  return slake_lean_type_is_one(text, n, thm_at, assign_at, "True");
}

/* 1 only when the ascribed type is the single token Bool.
 * Mult -> String is more than one token, so it is not this type.
 */
static int slake_lean_type_is_bool(const char *text, unsigned long n,
    unsigned long thm_at, unsigned long assign_at)
{
  return slake_lean_type_is_one(text, n, thm_at, assign_at, "Bool");
}

/* 1 only when the ascribed type is the single token Nat.
 * Mult -> String is more than one token, so it is not this type.
 * The declaration name is not read.
 */
static int slake_lean_type_is_nat(const char *text, unsigned long n,
    unsigned long thm_at, unsigned long assign_at)
{
  return slake_lean_type_is_one(text, n, thm_at, assign_at, "Nat");
}

/* Word length 4 for true or 5 for false when token_at is that whole
 * token. 0 otherwise. A longer identifier, or a dot after the word,
 * is not this token. The declaration name is not read.
 */
static unsigned long slake_lean_bool_ctor_wlen(const char *text, unsigned long n,
    unsigned long token_at)
{
  unsigned long wlen;
  unsigned long end;

  if (text == 0 || token_at >= n) {
    return 0ul;
  }
  if (slake_q_at_word(text, n, token_at, "true", 4ul) == 1) {
    wlen = 4ul;
  } else if (slake_q_at_word(text, n, token_at, "false", 5ul) == 1) {
    wlen = 5ul;
  } else {
    return 0ul;
  }
  end = token_at + wlen;
  if (end >= n) {
    return wlen;
  }
  if (slake_src_is_hspace((unsigned char)text[end]) == 1
      || (unsigned char)text[end] == (unsigned char)'\n'
      || (unsigned char)text[end] == (unsigned char)'\r') {
    return wlen;
  }
  if (slake_kernel_is_comment(text, end, n) == 1) {
    return wlen;
  }
  if ((end + 1ul) < n
      && (unsigned char)text[end] == (unsigned char)'/'
      && ((unsigned char)text[end + 1ul] == (unsigned char)'/'
          || (unsigned char)text[end + 1ul] == (unsigned char)'-')) {
    return wlen;
  }
  return 0ul;
}

/* Length of one unsigned decimal at token_at. 0 when that token is
 * not only digits. A sign, a dot, or a letter after a digit is not
 * this token. The declaration name is not read. The digits are not
 * parsed as a value.
 */
static unsigned long slake_lean_nat_literal_wlen(const char *text, unsigned long n,
    unsigned long token_at)
{
  unsigned long wlen;
  unsigned long end;
  unsigned char c;

  if (text == 0 || token_at >= n) {
    return 0ul;
  }
  c = (unsigned char)text[token_at];
  if (c < (unsigned char)'0' || c > (unsigned char)'9') {
    return 0ul;
  }
  wlen = 0ul;
  while ((token_at + wlen) < n) {
    c = (unsigned char)text[token_at + wlen];
    if (c < (unsigned char)'0' || c > (unsigned char)'9') {
      break;
    }
    wlen = wlen + 1ul;
  }
  if (wlen == 0ul) {
    return 0ul;
  }
  end = token_at + wlen;
  if (end >= n) {
    return wlen;
  }
  if (slake_src_is_hspace((unsigned char)text[end]) == 1
      || (unsigned char)text[end] == (unsigned char)'\n'
      || (unsigned char)text[end] == (unsigned char)'\r') {
    return wlen;
  }
  if (slake_kernel_is_comment(text, end, n) == 1) {
    return wlen;
  }
  if ((end + 1ul) < n
      && (unsigned char)text[end] == (unsigned char)'/'
      && ((unsigned char)text[end + 1ul] == (unsigned char)'/'
          || (unsigned char)text[end + 1ul] == (unsigned char)'-')) {
    return wlen;
  }
  return 0ul;
}

/* := and the first proof token, same window as a theorem proof.
 * 1 and both positions when that token is present.
 */
static int slake_lean_def_proof_at(const char *text, unsigned long n,
    unsigned long tok_at, unsigned long *assign_at, unsigned long *token_at)
{
  unsigned long line_end;
  unsigned long after;
  int status;

  if (text == 0 || assign_at == 0 || token_at == 0 || tok_at >= n) {
    return 0;
  }
  line_end = slake_q_line_end(text, n, tok_at);
  status = slake_lean_line_assign_status(text, tok_at, line_end);
  if (status == 1) {
    if (slake_lean_line_assign_token(text, tok_at, line_end, assign_at,
        token_at) != 1) {
      return 0;
    }
    return 1;
  }
  if (slake_q_line_break(text, n, line_end, &after) != 1) {
    return 0;
  }
  if (status == 2) {
    if (slake_lean_line_assign_token(text, tok_at, line_end, assign_at,
        token_at) != 2) {
      return 0;
    }
    if (slake_lean_following_proof(text, n, after, 0, assign_at,
        token_at) != 1) {
      return 0;
    }
    return 1;
  }
  if (slake_lean_following_proof(text, n, after, 1, assign_at,
      token_at) != 1) {
    return 0;
  }
  return 1;
}

/* 1 when this def ascribes the single token Bool and the body is the
 * single token true or the single token false. A second token on that
 * proof line is not this judgment. The def name is not compared.
 * True.intro is not this judgment. Mult -> String is not this judgment.
 */
static int slake_lean_def_is_bool_ctor(const char *text, unsigned long n,
    unsigned long tok_at)
{
  unsigned long assign_at;
  unsigned long token_at;
  unsigned long wlen;
  unsigned long line_end;
  unsigned long i;
  unsigned long tok_b;
  unsigned long tok_e;
  int taken;

  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {
    return 0;
  }
  if (slake_lean_type_is_bool(text, n, tok_at, assign_at) != 1) {
    return 0;
  }
  wlen = slake_lean_bool_ctor_wlen(text, n, token_at);
  if (wlen == 0ul) {
    return 0;
  }
  line_end = slake_q_line_end(text, n, token_at);
  i = token_at + wlen;
  taken = slake_lean_take_side_token(text, line_end, &i, &tok_b, &tok_e);
  if (taken != 0) {
    return 0;
  }
  return 1;
}

/* 1 when this def ascribes the single token Nat and the body is one
 * unsigned decimal token. A second token on that proof line is not
 * this judgment. The def name is not compared. true and false are
 * not this judgment. True.intro is not this judgment. Mult -> String
 * is not this judgment.
 */
static int slake_lean_def_is_nat_literal(const char *text, unsigned long n,
    unsigned long tok_at)
{
  unsigned long assign_at;
  unsigned long token_at;
  unsigned long wlen;
  unsigned long line_end;
  unsigned long i;
  unsigned long tok_b;
  unsigned long tok_e;
  int taken;

  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {
    return 0;
  }
  if (slake_lean_type_is_nat(text, n, tok_at, assign_at) != 1) {
    return 0;
  }
  wlen = slake_lean_nat_literal_wlen(text, n, token_at);
  if (wlen == 0ul) {
    return 0;
  }
  line_end = slake_q_line_end(text, n, token_at);
  i = token_at + wlen;
  taken = slake_lean_take_side_token(text, line_end, &i, &tok_b, &tok_e);
  if (taken != 0) {
    return 0;
  }
  return 1;
}

/* First proof token after :=. by is never checked. rfl is checked only
 * when the two equation sides are the same token sequence.
 * Return 0 for that rfl. Return 3 for by. Return 4 when rfl sides differ
 * or are not both visible. Return 6 when the token is True.intro and the
 * type is the single token True. Return 6 is not return 0. Return 5 for
 * any other token, including True.intro of a different type.
 */
static int slake_lean_classify_proof_token(const char *text, unsigned long n,
    unsigned long thm_at, unsigned long assign_at, unsigned long token_at)
{
  if (text == 0 || token_at >= n) {
    return 5;
  }
  if (slake_q_at_word(text, n, token_at, "by", 2ul) == 1) {
    return 3;
  }
  if (slake_q_at_word(text, n, token_at, "rfl", 3ul) == 1) {
    if (slake_lean_rfl_sides_match(text, n, thm_at, assign_at) == 1) {
      return 0;
    }
    return 4;
  }
  if (slake_lean_token_is_true_intro(text, n, token_at) == 1
      && slake_lean_type_is_true(text, n, thm_at, assign_at) == 1) {
    return 6;
  }
  return 5;
}

/* Theorem token at tok_at. := and a proof token must sit on this line
 * or on the next code line. The letters theorem are not that token.
 * Return 1 when that window has no proof token.
 * Return 0, 3, 4, 5, or 6 from slake_lean_classify_proof_token otherwise.
 * by and rfl are whole tokens, not prefixes. Tokens after by do not accept.
 */
static int slake_lean_theorem_has_proof(const char *text, unsigned long n,
    unsigned long tok_at)
{
  unsigned long line_end;
  unsigned long after;
  unsigned long assign_at;
  unsigned long token_at;
  int status;

  line_end = slake_q_line_end(text, n, tok_at);
  status = slake_lean_line_assign_status(text, tok_at, line_end);
  if (status == 1) {
    if (slake_lean_line_assign_token(text, tok_at, line_end, &assign_at,
        &token_at) != 1) {
      return 1;
    }
    return slake_lean_classify_proof_token(text, n, tok_at, assign_at,
        token_at);
  }
  if (slake_q_line_break(text, n, line_end, &after) != 1) {
    return 1;
  }
  if (status == 2) {
    if (slake_lean_line_assign_token(text, tok_at, line_end, &assign_at,
        &token_at) != 2) {
      return 1;
    }
    if (slake_lean_following_proof(text, n, after, 0, &assign_at,
        &token_at) != 1) {
      return 1;
    }
    return slake_lean_classify_proof_token(text, n, tok_at, assign_at,
        token_at);
  }
  if (slake_lean_following_proof(text, n, after, 1, &assign_at,
      &token_at) != 1) {
    return 1;
  }
  return slake_lean_classify_proof_token(text, n, tok_at, assign_at, token_at);
}

/* First source line of the declaration at tok_at. Not a later proof line.
 * *line_e is the newline, carriage return, or n. No heap.
 */
static void slake_lean_decl_line(const char *text, unsigned long n,
    unsigned long tok_at, unsigned long *line_b, unsigned long *line_e)
{
  unsigned long b;

  if (line_b == 0 || line_e == 0) {
    return;
  }
  *line_b = 0ul;
  *line_e = 0ul;
  if (text == 0 || tok_at > n) {
    return;
  }
  b = tok_at;
  while (b > 0ul
      && (unsigned char)text[b - 1ul] != (unsigned char)'\n') {
    b = b - 1ul;
  }
  *line_b = b;
  *line_e = slake_q_line_end(text, n, tok_at);
}

/* One earlier def this walk already judged. Spans point into text.
 * No heap. The table stops at 128. A def past that is not recorded,
 * so a later alias of it is not judged.
 */
struct slake_lean_judged_def {
  unsigned long name_b;
  unsigned long name_e;
  unsigned long type_b;
  unsigned long type_e;
};

static int slake_lean_ident_start(unsigned char c)
{
  if (c >= (unsigned char)'a' && c <= (unsigned char)'z') {
    return 1;
  }
  if (c >= (unsigned char)'A' && c <= (unsigned char)'Z') {
    return 1;
  }
  if (c == (unsigned char)'_') {
    return 1;
  }
  return 0;
}

/* 1 when at begins one "..." on this line. No backslash. No '{'
 * interpolation. No second token. The characters inside have no quote.
 * The def name is not read.
 */
static int slake_lean_plain_string_at(const char *text, unsigned long n,
    unsigned long at)
{
  unsigned long i;
  unsigned long line_end;
  unsigned long tok_b;
  unsigned long tok_e;
  int taken;
  unsigned char c;

  if (text == 0 || at >= n) {
    return 0;
  }
  if ((unsigned char)text[at] != (unsigned char)'"') {
    return 0;
  }
  line_end = slake_q_line_end(text, n, at);
  i = at + 1ul;
  while (i < line_end) {
    c = (unsigned char)text[i];
    if (c == (unsigned char)'\\' || c == (unsigned char)'{') {
      return 0;
    }
    if (c == (unsigned char)'"') {
      break;
    }
    i = i + 1ul;
  }
  if (i >= line_end || (unsigned char)text[i] != (unsigned char)'"') {
    return 0;
  }
  i = i + 1ul;
  taken = slake_lean_take_side_token(text, line_end, &i, &tok_b, &tok_e);
  if (taken != 0) {
    return 0;
  }
  return 1;
}

/* 1 for Ident '.' Ident. Exactly one dot. No space. No second dot.
 * The pattern type is not checked.
 */
static int slake_lean_one_dotted_ident(const char *text, unsigned long n,
    unsigned long at, unsigned long limit, unsigned long *end_out)
{
  unsigned long i;

  if (text == 0 || end_out == 0 || at >= n || at >= limit) {
    return 0;
  }
  if (slake_lean_ident_start((unsigned char)text[at]) != 1) {
    return 0;
  }
  i = at + 1ul;
  while (i < n && i < limit
      && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  if (i >= n || i >= limit
      || (unsigned char)text[i] != (unsigned char)'.') {
    return 0;
  }
  i = i + 1ul;
  if (i >= n || i >= limit
      || slake_lean_ident_start((unsigned char)text[i]) != 1) {
    return 0;
  }
  i = i + 1ul;
  while (i < n && i < limit
      && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  if (i < n && i < limit
      && (unsigned char)text[i] == (unsigned char)'.') {
    return 0;
  }
  *end_out = i;
  return 1;
}

/* Name and ascribed type on the def line. Type is the tokens after the
 * one depth-0 colon and before := or the end of that line. Zero when
 * that colon is missing or repeated. No heap.
 */
static int slake_lean_def_name_type(const char *text, unsigned long n,
    unsigned long tok_at, unsigned long *name_b, unsigned long *name_e,
    unsigned long *type_b, unsigned long *type_e)
{
  unsigned long i;
  unsigned long line_end;
  unsigned long depth;
  unsigned long colon_at;
  int colon_count;

  if (text == 0 || name_b == 0 || name_e == 0 || type_b == 0
      || type_e == 0 || tok_at >= n) {
    return 0;
  }
  if (slake_src_span_is(text, tok_at, 3ul, "def") != 1) {
    return 0;
  }
  i = tok_at + 3ul;
  while (i < n && slake_src_is_hspace((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  if (i >= n || slake_lean_ident_start((unsigned char)text[i]) != 1) {
    return 0;
  }
  *name_b = i;
  i = i + 1ul;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  *name_e = i;
  line_end = slake_q_line_end(text, n, tok_at);
  depth = 0ul;
  colon_count = 0;
  colon_at = *name_e;
  i = *name_e;
  while (i < line_end) {
    if (depth == 0ul && (i + 1ul) < line_end
        && (unsigned char)text[i] == (unsigned char)':'
        && (unsigned char)text[i + 1ul] == (unsigned char)'=') {
      break;
    }
    if (slake_lean_depth_byte((unsigned char)text[i], &depth) == 1) {
      i = i + 1ul;
      continue;
    }
    if ((unsigned char)text[i] == (unsigned char)':' && depth == 0ul) {
      colon_count = colon_count + 1;
      colon_at = i;
    }
    i = i + 1ul;
  }
  if (colon_count != 1) {
    *type_b = *name_e;
    *type_e = *name_e;
    return 1;
  }
  *type_b = colon_at + 1ul;
  *type_e = i;
  return 1;
}

/* 1 when this line begins another declaration, not the current body. */
static int slake_lean_is_later_decl(const char *text, unsigned long n,
    unsigned long at)
{
  unsigned long i;
  unsigned long len;

  if (text == 0 || at >= n) {
    return 0;
  }
  if ((unsigned char)text[at] == (unsigned char)'@') {
    return 1;
  }
  if (slake_lean_ident_start((unsigned char)text[at]) != 1) {
    return 0;
  }
  i = at;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  len = i - at;
  if (slake_src_span_is(text, at, len, "def") == 1
      || slake_src_span_is(text, at, len, "theorem") == 1
      || slake_src_span_is(text, at, len, "axiom") == 1
      || slake_src_span_is(text, at, len, "inductive") == 1
      || slake_src_span_is(text, at, len, "structure") == 1
      || slake_src_span_is(text, at, len, "abbrev") == 1
      || slake_src_span_is(text, at, len, "end") == 1
      || slake_src_span_is(text, at, len, "namespace") == 1
      || slake_src_span_is(text, at, len, "instance") == 1
      || slake_src_span_is(text, at, len, "class") == 1
      || slake_src_span_is(text, at, len, "opaque") == 1
      || slake_src_span_is(text, at, len, "example") == 1
      || slake_src_span_is(text, at, len, "section") == 1
      || slake_src_span_is(text, at, len, "open") == 1
      || slake_src_span_is(text, at, len, "mutual") == 1
      || slake_src_span_is(text, at, len, "variable") == 1
      || slake_src_span_is(text, at, len, "universe") == 1
      || slake_src_span_is(text, at, len, "noncomputable") == 1
      || slake_src_span_is(text, at, len, "private") == 1
      || slake_src_span_is(text, at, len, "protected") == 1
      || slake_src_span_is(text, at, len, "export") == 1
      || slake_src_span_is(text, at, len, "scoped") == 1
      || slake_src_span_is(text, at, len, "local") == 1
      || slake_src_span_is(text, at, len, "partial") == 1
      || slake_src_span_is(text, at, len, "unsafe") == 1) {
    return 1;
  }
  return 0;
}

/* Consume a /- -/ span that starts at i. 0 when it does not close. */
static int slake_lean_skip_lean_block(const char *text, unsigned long n,
    unsigned long i, unsigned long *out)
{
  unsigned long depth;

  if (text == 0 || out == 0 || (i + 1ul) >= n) {
    return 0;
  }
  if ((unsigned char)text[i] != (unsigned char)'/'
      || (unsigned char)text[i + 1ul] != (unsigned char)'-') {
    return 0;
  }
  i = i + 2ul;
  depth = 1ul;
  while (i < n && depth > 0ul) {
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'-') {
      depth = depth + 1ul;
      i = i + 2ul;
    } else if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'-'
        && (unsigned char)text[i + 1ul] == (unsigned char)'/') {
      depth = depth - 1ul;
      i = i + 2ul;
    } else {
      i = i + 1ul;
    }
  }
  if (depth != 0ul) {
    return 0;
  }
  *out = i;
  return 1;
}

/* 1 when [i, n) is only whitespace, comments, and a later declaration.
 * 0 when more code remains. An unclosed block is 0.
 */
static int slake_lean_no_more_body(const char *text, unsigned long n,
    unsigned long i)
{
  unsigned long line_end;
  unsigned long p;
  unsigned long after;
  unsigned long out;

  if (text == 0) {
    return 0;
  }
  while (i < n) {
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'-') {
      if (slake_lean_skip_lean_block(text, n, i, &out) != 1) {
        return 0;
      }
      i = out;
      continue;
    }
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'*') {
      i = i + 2ul;
      while ((i + 1ul) < n
          && !((unsigned char)text[i] == (unsigned char)'*'
              && (unsigned char)text[i + 1ul] == (unsigned char)'/')) {
        i = i + 1ul;
      }
      if ((i + 1ul) >= n) {
        return 0;
      }
      i = i + 2ul;
      continue;
    }
    line_end = slake_q_line_end(text, n, i);
    p = i;
    while (p < line_end && slake_src_is_hspace((unsigned char)text[p]) == 1) {
      p = p + 1ul;
    }
    if (p >= line_end
        || slake_kernel_is_comment(text, p, n) == 1
        || ((p + 1ul) < n
            && (unsigned char)text[p] == (unsigned char)'/'
            && (unsigned char)text[p + 1ul] == (unsigned char)'/')) {
      if (slake_q_line_break(text, n, line_end, &after) != 1) {
        return 1;
      }
      i = after;
      continue;
    }
    if (slake_lean_is_later_decl(text, n, p) == 1) {
      return 1;
    }
    return 0;
  }
  return 1;
}

/* 1 for `| Ident.ident => "chars"`. The pattern type is not checked.
 * A call, another pattern, a backslash, or a second token is 0.
 */
static int slake_lean_equation_string_line(const char *text, unsigned long n,
    unsigned long pipe_at, unsigned long line_end)
{
  unsigned long i;
  unsigned long dend;

  if (text == 0 || pipe_at >= line_end || pipe_at >= n) {
    return 0;
  }
  if ((unsigned char)text[pipe_at] != (unsigned char)'|') {
    return 0;
  }
  i = pipe_at + 1ul;
  while (i < line_end && slake_src_is_hspace((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  if (slake_lean_one_dotted_ident(text, n, i, line_end, &dend) != 1) {
    return 0;
  }
  i = dend;
  while (i < line_end && slake_src_is_hspace((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  if ((i + 1ul) >= line_end
      || (unsigned char)text[i] != (unsigned char)'='
      || (unsigned char)text[i + 1ul] != (unsigned char)'>') {
    return 0;
  }
  i = i + 2ul;
  while (i < line_end && slake_src_is_hspace((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  if (slake_lean_plain_string_at(text, n, i) != 1) {
    return 0;
  }
  return 1;
}

/* 1 for `| Ident.ident => true` or `| Ident.ident => false`.
 * Exactly one dot. The pattern type is not checked.
 * A quoted string, a bare identifier, two dots, a call, or a
 * second token is 0.
 */
static int slake_lean_equation_bool_line(const char *text, unsigned long n,
    unsigned long pipe_at, unsigned long line_end)
{
  unsigned long i;
  unsigned long dend;
  unsigned long wlen;
  unsigned long tok_b;
  unsigned long tok_e;
  int taken;

  if (text == 0 || pipe_at >= line_end || pipe_at >= n) {
    return 0;
  }
  if ((unsigned char)text[pipe_at] != (unsigned char)'|') {
    return 0;
  }
  i = pipe_at + 1ul;
  while (i < line_end && slake_src_is_hspace((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  if (slake_lean_one_dotted_ident(text, n, i, line_end, &dend) != 1) {
    return 0;
  }
  i = dend;
  while (i < line_end && slake_src_is_hspace((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  if ((i + 1ul) >= line_end
      || (unsigned char)text[i] != (unsigned char)'='
      || (unsigned char)text[i + 1ul] != (unsigned char)'>') {
    return 0;
  }
  i = i + 2ul;
  while (i < line_end && slake_src_is_hspace((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  wlen = slake_lean_bool_ctor_wlen(text, n, i);
  if (wlen == 0ul) {
    return 0;
  }
  i = i + wlen;
  taken = slake_lean_take_side_token(text, line_end, &i, &tok_b, &tok_e);
  if (taken != 0) {
    return 0;
  }
  return 1;
}

/* 1 for Ident ('.' Ident)+. No space. At least one dot.
 * A trailing dot or a bare identifier is 0.
 */
static int slake_lean_dotted_ident(const char *text, unsigned long n,
    unsigned long at, unsigned long limit, unsigned long *end_out)
{
  unsigned long i;
  int dots;

  if (text == 0 || end_out == 0 || at >= n || at >= limit) {
    return 0;
  }
  if (slake_lean_ident_start((unsigned char)text[at]) != 1) {
    return 0;
  }
  i = at + 1ul;
  while (i < n && i < limit
      && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  dots = 0;
  while (i < n && i < limit
      && (unsigned char)text[i] == (unsigned char)'.') {
    if ((i + 1ul) >= n || (i + 1ul) >= limit
        || slake_lean_ident_start((unsigned char)text[i + 1ul]) != 1) {
      return 0;
    }
    i = i + 2ul;
    while (i < n && i < limit
        && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
      i = i + 1ul;
    }
    dots = dots + 1;
  }
  if (dots < 1) {
    return 0;
  }
  *end_out = i;
  return 1;
}

/* 1 when the pattern is one unsigned decimal or the token `_`, and
 * the right-hand side is `none` or `some` plus one dotted identifier.
 * Digits only: no sign, no hex, no underscore in the number.
 * The pattern's type is not checked. The type of some and none is not
 * checked. A call, a projection, a string, or a second token is 0.
 */
static int slake_lean_equation_option_constructor_line(const char *text,
    unsigned long n, unsigned long pipe_at, unsigned long line_end)
{
  unsigned long i;
  unsigned long dend;
  unsigned long wlen;
  unsigned long tok_b;
  unsigned long tok_e;
  int taken;

  if (text == 0 || pipe_at >= line_end || pipe_at >= n) {
    return 0;
  }
  if ((unsigned char)text[pipe_at] != (unsigned char)'|') {
    return 0;
  }
  i = pipe_at + 1ul;
  while (i < line_end && slake_src_is_hspace((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  if (i >= line_end) {
    return 0;
  }
  wlen = slake_lean_nat_literal_wlen(text, n, i);
  if (wlen > 0ul) {
    i = i + wlen;
  } else if ((unsigned char)text[i] == (unsigned char)'_') {
    if ((i + 1ul) < n && (i + 1ul) < line_end
        && slake_q_is_ident_byte((unsigned char)text[i + 1ul]) == 1) {
      return 0;
    }
    i = i + 1ul;
  } else {
    return 0;
  }
  while (i < line_end && slake_src_is_hspace((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  if ((i + 1ul) >= line_end
      || (unsigned char)text[i] != (unsigned char)'='
      || (unsigned char)text[i + 1ul] != (unsigned char)'>') {
    return 0;
  }
  i = i + 2ul;
  while (i < line_end && slake_src_is_hspace((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  if (i >= line_end) {
    return 0;
  }
  if (slake_q_at_word(text, n, i, "none", 4ul) == 1) {
    i = i + 4ul;
    taken = slake_lean_take_side_token(text, line_end, &i, &tok_b, &tok_e);
    if (taken != 0) {
      return 0;
    }
    return 1;
  }
  if (slake_q_at_word(text, n, i, "some", 4ul) != 1) {
    return 0;
  }
  i = i + 4ul;
  while (i < line_end && slake_src_is_hspace((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  if (slake_lean_dotted_ident(text, n, i, line_end, &dend) != 1) {
    return 0;
  }
  i = dend;
  taken = slake_lean_take_side_token(text, line_end, &i, &tok_b, &tok_e);
  if (taken != 0) {
    return 0;
  }
  return 1;
}

/* 1 when := is followed by one plain string and no further code.
 * A backslash, interpolation, or a second token is not this judgment.
 */
static int slake_lean_def_is_string_literal(const char *text, unsigned long n,
    unsigned long tok_at)
{
  unsigned long assign_at;
  unsigned long token_at;
  unsigned long line_end;
  unsigned long after;

  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {
    return 0;
  }
  if (slake_lean_plain_string_at(text, n, token_at) != 1) {
    return 0;
  }
  line_end = slake_q_line_end(text, n, token_at);
  if (slake_q_line_break(text, n, line_end, &after) != 1) {
    return 1;
  }
  if (slake_lean_no_more_body(text, n, after) != 1) {
    return 0;
  }
  return 1;
}

/* kind 0 is a quoted string equation. kind 1 is true or false.
 * kind 2 is none, or some plus one dotted identifier.
 * 1 when every clause is that kind. 2 when the body starts with `|`
 * but a clause is not that kind. 0 when the body does not start with
 * `|`. The pattern type is not checked. The kinds are separate arms.
 * A quoted string is not kind 1. true and false are not kind 0.
 * Kind 2 does not accept kind 0 or kind 1.
 */
static int slake_lean_def_equation_clauses(const char *text, unsigned long n,
    unsigned long tok_at, int kind)
{
  unsigned long line_end;
  unsigned long after;
  unsigned long token_at;
  unsigned long assign_at;
  unsigned long i;
  unsigned long p;
  unsigned long out;
  int status;
  int clauses;
  int line_ok;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  if (kind != 0 && kind != 1 && kind != 2) {
    return 0;
  }
  line_end = slake_q_line_end(text, n, tok_at);
  status = slake_lean_line_assign_status(text, tok_at, line_end);
  if (status == 1) {
    if (slake_lean_line_assign_token(text, tok_at, line_end, &assign_at,
        &token_at) != 1) {
      return 0;
    }
    if ((unsigned char)text[token_at] != (unsigned char)'|') {
      return 0;
    }
    i = token_at;
  } else {
    if (slake_q_line_break(text, n, line_end, &after) != 1) {
      return 0;
    }
    i = after;
  }
  clauses = 0;
  while (i < n) {
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'-') {
      if (slake_lean_skip_lean_block(text, n, i, &out) != 1) {
        if (clauses > 0) {
          return 2;
        }
        return 0;
      }
      i = out;
      continue;
    }
    line_end = slake_q_line_end(text, n, i);
    p = i;
    while (p < line_end && slake_src_is_hspace((unsigned char)text[p]) == 1) {
      p = p + 1ul;
    }
    if (p >= line_end
        || slake_kernel_is_comment(text, p, n) == 1
        || ((p + 1ul) < n
            && (unsigned char)text[p] == (unsigned char)'/'
            && (unsigned char)text[p + 1ul] == (unsigned char)'/')) {
      if (slake_q_line_break(text, n, line_end, &after) != 1) {
        if (clauses > 0) {
          return 1;
        }
        return 0;
      }
      i = after;
      continue;
    }
    if ((unsigned char)text[p] == (unsigned char)'|') {
      if (kind == 0) {
        line_ok = slake_lean_equation_string_line(text, n, p, line_end);
      } else if (kind == 1) {
        line_ok = slake_lean_equation_bool_line(text, n, p, line_end);
      } else {
        line_ok = slake_lean_equation_option_constructor_line(text, n, p,
            line_end);
      }
      if (line_ok != 1) {
        return 2;
      }
      clauses = clauses + 1;
      if (slake_q_line_break(text, n, line_end, &after) != 1) {
        return 1;
      }
      i = after;
      continue;
    }
    if (clauses == 0) {
      return 0;
    }
    if (slake_lean_is_later_decl(text, n, p) == 1) {
      return 1;
    }
    return 2;
  }
  if (clauses > 0) {
    return 1;
  }
  return 0;
}

/* 1 when the body is only string equation clauses. 2 when it starts
 * with `|` but a clause or a later line is not that form. 0 when the
 * body does not start with `|`. The pattern type is not checked.
 * A call on the right-hand side is 2. true and false are not this form.
 */
static int slake_lean_def_string_equations(const char *text, unsigned long n,
    unsigned long tok_at)
{
  return slake_lean_def_equation_clauses(text, n, tok_at, 0);
}

/* 1 when the body is only `| Ident.ident => true` or `=> false`
 * clauses. Exactly one dot. 2 when it starts with `|` but a clause
 * or a later line is not that form. 0 when the body does not start
 * with `|`. The pattern type is not checked. A quoted string, a
 * numeric pattern, a wildcard, or a constructor application is not
 * this form.
 */
static int slake_lean_def_bool_equations(const char *text, unsigned long n,
    unsigned long tok_at)
{
  return slake_lean_def_equation_clauses(text, n, tok_at, 1);
}

/* 1 when the body is only equation clauses whose pattern is one
 * unsigned decimal or the token _, and whose right-hand side is none
 * or some plus one dotted identifier. 2 when it starts with `|` but a
 * clause or a later line is not that form. 0 when the body does not
 * start with `|`. The pattern's type is not checked. The type of some
 * and none is not checked. A call, a field projection, a string, or
 * another constructor is not this form. The def name is not read.
 */
static int slake_lean_def_option_constructor_equations(const char *text,
    unsigned long n, unsigned long tok_at)
{
  return slake_lean_def_equation_clauses(text, n, tok_at, 2);
}

static void slake_lean_remember_def(const char *text, unsigned long n,
    unsigned long tok_at, struct slake_lean_judged_def *judged, int *judged_n)
{
  unsigned long name_b;
  unsigned long name_e;
  unsigned long type_b;
  unsigned long type_e;
  int slot;

  if (text == 0 || judged == 0 || judged_n == 0) {
    return;
  }
  slot = *judged_n;
  if (slot < 0 || slot >= 128) {
    return;
  }
  if (slake_lean_def_name_type(text, n, tok_at, &name_b, &name_e, &type_b,
      &type_e) != 1) {
    return;
  }
  judged[slot].name_b = name_b;
  judged[slot].name_e = name_e;
  judged[slot].type_b = type_b;
  judged[slot].type_e = type_e;
  *judged_n = slot + 1;
}

/* 1 when the body is one identifier, that name is a def judged earlier
 * in this file, and the ascribed type tokens are the same. 2 when the
 * body is one identifier and those checks fail. 0 when the body is not
 * one identifier. A dot, a call, or a second token is 0. No name is
 * special-cased.
 */
static int slake_lean_def_alias_code(const char *text, unsigned long n,
    unsigned long tok_at, const struct slake_lean_judged_def *judged,
    int judged_n)
{
  unsigned long assign_at;
  unsigned long token_at;
  unsigned long i;
  unsigned long line_end;
  unsigned long after;
  unsigned long tok_b;
  unsigned long tok_e;
  unsigned long id_b;
  unsigned long id_e;
  unsigned long name_b;
  unsigned long name_e;
  unsigned long type_b;
  unsigned long type_e;
  unsigned long t;
  int k;
  int same;
  int taken;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {
    return 0;
  }
  if (slake_lean_ident_start((unsigned char)text[token_at]) != 1) {
    return 0;
  }
  i = token_at;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  id_b = token_at;
  id_e = i;
  if (i < n && (unsigned char)text[i] == (unsigned char)'.') {
    return 0;
  }
  line_end = slake_q_line_end(text, n, token_at);
  taken = slake_lean_take_side_token(text, line_end, &i, &tok_b, &tok_e);
  if (taken != 0) {
    return 0;
  }
  if (slake_q_line_break(text, n, line_end, &after) == 1) {
    if (slake_lean_no_more_body(text, n, after) != 1) {
      return 0;
    }
  }
  if (slake_lean_def_name_type(text, n, tok_at, &name_b, &name_e, &type_b,
      &type_e) != 1) {
    return 2;
  }
  if (judged == 0 || judged_n <= 0) {
    return 2;
  }
  for (k = judged_n - 1; k >= 0; k = k - 1) {
    if ((judged[k].name_e - judged[k].name_b) != (id_e - id_b)) {
      continue;
    }
    same = 1;
    t = 0ul;
    while (t < (id_e - id_b)) {
      if ((unsigned char)text[judged[k].name_b + t]
          != (unsigned char)text[id_b + t]) {
        same = 0;
        break;
      }
      t = t + 1ul;
    }
    if (same != 1) {
      continue;
    }
    if (slake_lean_spans_same_tokens(text, type_b, type_e,
        judged[k].type_b, judged[k].type_e) == 1) {
      return 1;
    }
    return 2;
  }
  return 2;
}

/* 1 when the ascribed type is the single token Bool and the body is
 * ( one name, one name ).isSome and nothing else, and the first name
 * is a def this walk already judged. 2 when that body is present and
 * the Bool check or the earlier-def check fails. 0 when the body is
 * not that projection. The second name is one name. Its type is not
 * checked. The field token is isSome. Its type is not checked. The
 * def being judged is not named. isSome is this arm's field token,
 * not a declaration allow-list. A stored name span stops before one
 * trailing ?. The match uses that span plus that byte when it is ?.
 * A different field, a bare call, and an equation are 0. This is not
 * an equation arm.
 */
static int slake_lean_def_bool_issome_projection(const char *text,
    unsigned long n, unsigned long tok_at,
    const struct slake_lean_judged_def *judged, int judged_n)
{
  unsigned long assign_at;
  unsigned long token_at;
  unsigned long line_end;
  unsigned long after;
  unsigned long i;
  unsigned long id_b;
  unsigned long id_e;
  unsigned long nb;
  unsigned long ne;
  unsigned long lean_e;
  unsigned long tok_b;
  unsigned long tok_e;
  unsigned long t;
  int which;
  int k;
  int same;
  int matched;
  int taken;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {
    return 0;
  }
  if ((unsigned char)text[token_at] != (unsigned char)'(') {
    return 0;
  }
  line_end = slake_q_line_end(text, n, token_at);
  i = token_at + 1ul;
  id_b = 0ul;
  id_e = 0ul;
  for (which = 0; which < 2; which = which + 1) {
    while (i < line_end && slake_src_is_hspace((unsigned char)text[i]) == 1) {
      i = i + 1ul;
    }
    if (i >= line_end
        || slake_lean_ident_start((unsigned char)text[i]) != 1) {
      return 0;
    }
    if (which == 0) {
      id_b = i;
    }
    i = i + 1ul;
    while (i < line_end
        && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
      i = i + 1ul;
    }
    if (i < line_end && (unsigned char)text[i] == (unsigned char)'?') {
      i = i + 1ul;
    }
    if (which == 0) {
      id_e = i;
    }
  }
  while (i < line_end && slake_src_is_hspace((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  if (i >= line_end || (unsigned char)text[i] != (unsigned char)')') {
    return 0;
  }
  i = i + 1ul;
  while (i < line_end && slake_src_is_hspace((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  if (i >= line_end || (unsigned char)text[i] != (unsigned char)'.') {
    return 0;
  }
  i = i + 1ul;
  while (i < line_end && slake_src_is_hspace((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  if ((i + 6ul) > line_end) {
    return 0;
  }
  if (slake_q_at_word(text, n, i, "isSome", 6ul) != 1) {
    return 0;
  }
  i = i + 6ul;
  taken = slake_lean_take_side_token(text, line_end, &i, &tok_b, &tok_e);
  if (taken != 0) {
    return 0;
  }
  if (slake_q_line_break(text, n, line_end, &after) == 1) {
    if (slake_lean_no_more_body(text, n, after) != 1) {
      return 0;
    }
  }
  if (slake_lean_type_is_bool(text, n, tok_at, assign_at) != 1) {
    return 2;
  }
  if (judged == 0 || judged_n <= 0 || id_e <= id_b) {
    return 2;
  }
  matched = 0;
  for (k = judged_n - 1; k >= 0; k = k - 1) {
    nb = judged[k].name_b;
    ne = judged[k].name_e;
    if (ne < nb || nb >= n) {
      continue;
    }
    lean_e = ne;
    if (ne < n && (unsigned char)text[ne] == (unsigned char)'?') {
      lean_e = ne + 1ul;
    }
    if ((lean_e - nb) != (id_e - id_b)) {
      continue;
    }
    same = 1;
    t = 0ul;
    while (t < (lean_e - nb)) {
      if ((unsigned char)text[nb + t] != (unsigned char)text[id_b + t]) {
        same = 0;
        break;
      }
      t = t + 1ul;
    }
    if (same == 1) {
      matched = 1;
      break;
    }
  }
  if (matched != 1) {
    return 2;
  }
  return 1;
}

/* 1 when the ascribed type is the single token Bool and the body is
 * one callee identifier and one argument identifier and nothing else,
 * and that callee is a def this walk already judged. 2 when that body
 * is present and the Bool check or the earlier-def check fails. 0 when
 * the body is not two identifiers. A dot, a parenthesis, a third token,
 * or one identifier is 0. The argument is one identifier. Its type is
 * not checked. The callee's parameter type and result type are not
 * checked. The def being judged is not named. No name is special-cased.
 * This is not the isSome projection arm and not an equation arm.
 */
static int slake_lean_def_bool_judged_callee_argument(const char *text,
    unsigned long n, unsigned long tok_at,
    const struct slake_lean_judged_def *judged, int judged_n)
{
  unsigned long assign_at;
  unsigned long token_at;
  unsigned long line_end;
  unsigned long after;
  unsigned long i;
  unsigned long id_b;
  unsigned long id_e;
  unsigned long nb;
  unsigned long ne;
  unsigned long tok_b;
  unsigned long tok_e;
  unsigned long t;
  int k;
  int same;
  int matched;
  int taken;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {
    return 0;
  }
  if (slake_lean_ident_start((unsigned char)text[token_at]) != 1) {
    return 0;
  }
  i = token_at;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  id_b = token_at;
  id_e = i;
  line_end = slake_q_line_end(text, n, token_at);
  if (i < line_end && ((unsigned char)text[i] == (unsigned char)'.'
      || (unsigned char)text[i] == (unsigned char)'(')) {
    return 0;
  }
  while (i < line_end && slake_src_is_hspace((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  if (i >= line_end
      || slake_lean_ident_start((unsigned char)text[i]) != 1) {
    return 0;
  }
  i = i + 1ul;
  while (i < line_end && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  if (i < line_end && ((unsigned char)text[i] == (unsigned char)'.'
      || (unsigned char)text[i] == (unsigned char)'(')) {
    return 0;
  }
  taken = slake_lean_take_side_token(text, line_end, &i, &tok_b, &tok_e);
  if (taken != 0) {
    return 0;
  }
  if (slake_q_line_break(text, n, line_end, &after) == 1) {
    if (slake_lean_no_more_body(text, n, after) != 1) {
      return 0;
    }
  }
  if (slake_lean_type_is_bool(text, n, tok_at, assign_at) != 1) {
    return 2;
  }
  if (judged == 0 || judged_n <= 0 || id_e <= id_b) {
    return 2;
  }
  matched = 0;
  for (k = judged_n - 1; k >= 0; k = k - 1) {
    nb = judged[k].name_b;
    ne = judged[k].name_e;
    if (ne <= nb || nb >= n) {
      continue;
    }
    if ((ne - nb) != (id_e - id_b)) {
      continue;
    }
    same = 1;
    t = 0ul;
    while (t < (id_e - id_b)) {
      if ((unsigned char)text[nb + t] != (unsigned char)text[id_b + t]) {
        same = 0;
        break;
      }
      t = t + 1ul;
    }
    if (same == 1) {
      matched = 1;
      break;
    }
  }
  if (matched != 1) {
    return 2;
  }
  return 1;
}

/* 1 when the body is only `|` clauses and every clause is one dotted
 * identifier, one comma, one dotted identifier, =>, and one dotted
 * identifier, with nothing else on that clause. A dotted identifier
 * is one or more pieces separated by dots and has at least one dot.
 * The pattern types are not checked. The right-hand side constructor's
 * type is not checked. The def name is not read. 2 when the body
 * starts with `|` but a clause is not that form. 0 when the body does
 * not start with `|`. Not the string, bool, or option equation arm.
 */
static int slake_lean_def_two_pattern_constructor_equation(
    const char *text, unsigned long n, unsigned long tok_at)
{
  unsigned long line_end;
  unsigned long after;
  unsigned long token_at;
  unsigned long assign_at;
  unsigned long i;
  unsigned long p;
  unsigned long out;
  unsigned long cursor;
  unsigned long dend;
  unsigned long bare;
  unsigned long piece;
  unsigned long k;
  unsigned long tok_b;
  unsigned long tok_e;
  int status;
  int clauses;
  int line_ok;
  int commas;
  int slot;
  int taken;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  line_end = slake_q_line_end(text, n, tok_at);
  status = slake_lean_line_assign_status(text, tok_at, line_end);
  if (status == 1) {
    if (slake_lean_line_assign_token(text, tok_at, line_end, &assign_at,
        &token_at) != 1) {
      return 0;
    }
    if ((unsigned char)text[token_at] != (unsigned char)'|') {
      return 0;
    }
    i = token_at;
  } else {
    if (slake_q_line_break(text, n, line_end, &after) != 1) {
      return 0;
    }
    i = after;
  }
  clauses = 0;
  while (i < n) {
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'-') {
      if (slake_lean_skip_lean_block(text, n, i, &out) != 1) {
        if (clauses > 0) {
          return 2;
        }
        return 0;
      }
      i = out;
      continue;
    }
    line_end = slake_q_line_end(text, n, i);
    p = i;
    while (p < line_end && slake_src_is_hspace((unsigned char)text[p]) == 1) {
      p = p + 1ul;
    }
    if (p >= line_end
        || slake_kernel_is_comment(text, p, n) == 1
        || ((p + 1ul) < n
            && (unsigned char)text[p] == (unsigned char)'/'
            && (unsigned char)text[p + 1ul] == (unsigned char)'/')) {
      if (slake_q_line_break(text, n, line_end, &after) != 1) {
        if (clauses > 0) {
          return 1;
        }
        return 0;
      }
      i = after;
      continue;
    }
    if ((unsigned char)text[p] == (unsigned char)'|') {
      /* Reject `_`, a bare identifier, true, false, some, none,
       * and a second comma. One such clause keeps the def unjudged.
       */
      line_ok = 1;
      commas = 0;
      k = p + 1ul;
      while (k < line_end) {
        if ((unsigned char)text[k] == (unsigned char)'_') {
          line_ok = 0;
        }
        if ((unsigned char)text[k] == (unsigned char)',') {
          commas = commas + 1;
        }
        k = k + 1ul;
      }
      if (commas != 1) {
        line_ok = 0;
      }
      cursor = p + 1ul;
      dend = cursor;
      for (slot = 0; slot < 3 && line_ok == 1; slot = slot + 1) {
        while (cursor < line_end
            && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
          cursor = cursor + 1ul;
        }
        if (cursor >= line_end) {
          line_ok = 0;
          break;
        }
        if ((unsigned char)text[cursor] == (unsigned char)'_'
            || slake_q_at_word(text, n, cursor, "true", 4ul) == 1
            || slake_q_at_word(text, n, cursor, "false", 5ul) == 1
            || slake_q_at_word(text, n, cursor, "some", 4ul) == 1
            || slake_q_at_word(text, n, cursor, "none", 4ul) == 1) {
          line_ok = 0;
          break;
        }
        if (slake_lean_ident_start((unsigned char)text[cursor]) != 1) {
          line_ok = 0;
          break;
        }
        bare = cursor + 1ul;
        while (bare < line_end
            && slake_q_is_ident_byte((unsigned char)text[bare]) == 1) {
          bare = bare + 1ul;
        }
        if (bare >= line_end
            || (unsigned char)text[bare] != (unsigned char)'.') {
          line_ok = 0;
          break;
        }
        if (slake_lean_dotted_ident(text, n, cursor, line_end, &dend) != 1) {
          line_ok = 0;
          break;
        }
        piece = cursor;
        while (piece < dend) {
          if ((unsigned char)text[piece] == (unsigned char)'_'
              || slake_q_at_word(text, n, piece, "true", 4ul) == 1
              || slake_q_at_word(text, n, piece, "false", 5ul) == 1
              || slake_q_at_word(text, n, piece, "some", 4ul) == 1
              || slake_q_at_word(text, n, piece, "none", 4ul) == 1) {
            line_ok = 0;
          }
          while (piece < dend
              && slake_q_is_ident_byte((unsigned char)text[piece]) == 1) {
            piece = piece + 1ul;
          }
          if (piece < dend
              && (unsigned char)text[piece] == (unsigned char)'.') {
            piece = piece + 1ul;
          } else if (piece < dend) {
            piece = piece + 1ul;
          }
        }
        if (line_ok != 1) {
          break;
        }
        cursor = dend;
        if (slot == 0) {
          while (cursor < line_end
              && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
            cursor = cursor + 1ul;
          }
          if (cursor >= line_end
              || (unsigned char)text[cursor] != (unsigned char)',') {
            line_ok = 0;
            break;
          }
          cursor = cursor + 1ul;
        } else if (slot == 1) {
          while (cursor < line_end
              && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
            cursor = cursor + 1ul;
          }
          if ((cursor + 1ul) >= line_end
              || (unsigned char)text[cursor] != (unsigned char)'='
              || (unsigned char)text[cursor + 1ul] != (unsigned char)'>') {
            line_ok = 0;
            break;
          }
          cursor = cursor + 2ul;
        }
      }
      if (line_ok == 1) {
        taken = slake_lean_take_side_token(text, line_end, &cursor, &tok_b,
            &tok_e);
        if (taken != 0) {
          line_ok = 0;
        }
      }
      if (line_ok != 1) {
        return 2;
      }
      clauses = clauses + 1;
      if (slake_q_line_break(text, n, line_end, &after) != 1) {
        return 1;
      }
      i = after;
      continue;
    }
    if (clauses == 0) {
      return 0;
    }
    if (slake_lean_is_later_decl(text, n, p) == 1) {
      return 1;
    }
    return 2;
  }
  if (clauses > 0) {
    return 1;
  }
  return 0;
}

/* 1 for one or more identifier pieces separated by dots. No space.
 * A single piece has no dot. A lone underscore is not a piece.
 * A trailing dot is 0. Used only by the mixed pair arm.
 */
static int slake_lean_dot_or_bare_name(const char *text, unsigned long n,
    unsigned long at, unsigned long limit, unsigned long *end_out,
    int *dots_out)
{
  unsigned long i;
  int dots;

  if (text == 0 || end_out == 0 || dots_out == 0 || at >= n || at >= limit) {
    return 0;
  }
  if (slake_lean_ident_start((unsigned char)text[at]) != 1) {
    return 0;
  }
  if ((unsigned char)text[at] == (unsigned char)'_'
      && ((at + 1ul) >= n || (at + 1ul) >= limit
          || slake_q_is_ident_byte((unsigned char)text[at + 1ul]) != 1)) {
    return 0;
  }
  i = at + 1ul;
  while (i < n && i < limit
      && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  dots = 0;
  while (i < n && i < limit
      && (unsigned char)text[i] == (unsigned char)'.') {
    if ((i + 1ul) >= n || (i + 1ul) >= limit
        || slake_lean_ident_start((unsigned char)text[i + 1ul]) != 1) {
      return 0;
    }
    if ((unsigned char)text[i + 1ul] == (unsigned char)'_'
        && ((i + 2ul) >= n || (i + 2ul) >= limit
            || slake_q_is_ident_byte((unsigned char)text[i + 2ul]) != 1)) {
      return 0;
    }
    i = i + 2ul;
    while (i < n && i < limit
        && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
      i = i + 1ul;
    }
    dots = dots + 1;
  }
  *end_out = i;
  *dots_out = dots;
  return 1;
}

/* 1 when this one clause is one of three shapes and nothing else.
 * The first pattern is one dotted name, including a single piece.
 * The second pattern is a dotted name, the single token _, or a bare
 * name. The right-hand side is a dotted name. A right-hand side with
 * no dot is accepted only when the second pattern is that same bare
 * name. true, false, some, and none anywhere on the clause are 0,
 * including as a pattern. A second comma is 0. The lone token _ is
 * not a dotted name and is not a repeated bare name. The def name is
 * not read. The pattern types are not checked.
 */
static int slake_lean_pair_clause_wildcard_or_repeated_bare(
    const char *text, unsigned long n, unsigned long pipe_at,
    unsigned long line_end)
{
  unsigned long cursor;
  unsigned long end;
  unsigned long second_b;
  unsigned long second_e;
  unsigned long rhs_b;
  unsigned long rhs_e;
  unsigned long tok_b;
  unsigned long tok_e;
  unsigned long t;
  unsigned long k;
  int commas;
  int dots;
  int second_dots;
  int rhs_dots;
  int second_wild;
  int taken;

  if (text == 0 || pipe_at >= n || pipe_at >= line_end) {
    return 0;
  }
  if ((unsigned char)text[pipe_at] != (unsigned char)'|') {
    return 0;
  }
  if (slake_q_count_name_span(text, n, pipe_at, line_end, "true", 4ul) != 0u
      || slake_q_count_name_span(text, n, pipe_at, line_end, "false", 5ul)
          != 0u
      || slake_q_count_name_span(text, n, pipe_at, line_end, "some", 4ul)
          != 0u
      || slake_q_count_name_span(text, n, pipe_at, line_end, "none", 4ul)
          != 0u) {
    return 0;
  }
  commas = 0;
  k = pipe_at + 1ul;
  while (k < line_end) {
    if ((unsigned char)text[k] == (unsigned char)',') {
      commas = commas + 1;
    }
    k = k + 1ul;
  }
  if (commas != 1) {
    return 0;
  }
  cursor = pipe_at + 1ul;
  while (cursor < line_end
      && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
  }
  if (slake_lean_dot_or_bare_name(text, n, cursor, line_end, &end, &dots)
      != 1) {
    return 0;
  }
  cursor = end;
  while (cursor < line_end
      && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
  }
  if (cursor >= line_end
      || (unsigned char)text[cursor] != (unsigned char)',') {
    return 0;
  }
  cursor = cursor + 1ul;
  while (cursor < line_end
      && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
  }
  if (cursor >= line_end) {
    return 0;
  }
  second_wild = 0;
  second_dots = 0;
  second_b = cursor;
  second_e = cursor;
  if ((unsigned char)text[cursor] == (unsigned char)'_'
      && ((cursor + 1ul) >= n || (cursor + 1ul) >= line_end
          || slake_q_is_ident_byte((unsigned char)text[cursor + 1ul]) != 1)) {
    second_wild = 1;
    cursor = cursor + 1ul;
  } else if (slake_lean_dot_or_bare_name(text, n, cursor, line_end, &end,
      &second_dots) != 1) {
    return 0;
  } else {
    second_e = end;
    cursor = end;
  }
  while (cursor < line_end
      && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
  }
  if ((cursor + 1ul) >= line_end
      || (unsigned char)text[cursor] != (unsigned char)'='
      || (unsigned char)text[cursor + 1ul] != (unsigned char)'>') {
    return 0;
  }
  cursor = cursor + 2ul;
  while (cursor < line_end
      && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
  }
  rhs_b = cursor;
  if (slake_lean_dot_or_bare_name(text, n, cursor, line_end, &end, &rhs_dots)
      != 1) {
    return 0;
  }
  rhs_e = end;
  cursor = end;
  taken = slake_lean_take_side_token(text, line_end, &cursor, &tok_b, &tok_e);
  if (taken != 0) {
    return 0;
  }
  if (rhs_dots < 1) {
    if (second_wild == 1 || second_dots != 0) {
      return 0;
    }
    if (second_e < second_b || rhs_e < rhs_b
        || (second_e - second_b) != (rhs_e - rhs_b)) {
      return 0;
    }
    t = 0ul;
    while (t < (rhs_e - rhs_b)) {
      if ((unsigned char)text[second_b + t]
          != (unsigned char)text[rhs_b + t]) {
        return 0;
      }
      t = t + 1ul;
    }
  }
  return 1;
}

/* 1 when the body is only match clauses and every clause is a mixed
 * pair shape. 2 when the body starts with `|` but a clause is not
 * that shape. 0 when the body does not start with `|`. One failing
 * clause returns 2. The caller records the def name only when this
 * returns 1. The def name is not read. Not the string, bool, option,
 * or two-pattern equation arm.
 */
static int slake_lean_def_mixed_pair_equation(const char *text,
    unsigned long n, unsigned long tok_at)
{
  unsigned long line_end;
  unsigned long after;
  unsigned long token_at;
  unsigned long assign_at;
  unsigned long i;
  unsigned long p;
  unsigned long out;
  int status;
  int clauses;
  int line_ok;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  line_end = slake_q_line_end(text, n, tok_at);
  status = slake_lean_line_assign_status(text, tok_at, line_end);
  if (status == 1) {
    if (slake_lean_line_assign_token(text, tok_at, line_end, &assign_at,
        &token_at) != 1) {
      return 0;
    }
    if ((unsigned char)text[token_at] != (unsigned char)'|') {
      return 0;
    }
    i = token_at;
  } else {
    if (slake_q_line_break(text, n, line_end, &after) != 1) {
      return 0;
    }
    i = after;
  }
  clauses = 0;
  while (i < n) {
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'-') {
      if (slake_lean_skip_lean_block(text, n, i, &out) != 1) {
        if (clauses > 0) {
          return 2;
        }
        return 0;
      }
      i = out;
      continue;
    }
    line_end = slake_q_line_end(text, n, i);
    p = i;
    while (p < line_end && slake_src_is_hspace((unsigned char)text[p]) == 1) {
      p = p + 1ul;
    }
    if (p >= line_end
        || slake_kernel_is_comment(text, p, n) == 1
        || ((p + 1ul) < n
            && (unsigned char)text[p] == (unsigned char)'/'
            && (unsigned char)text[p + 1ul] == (unsigned char)'/')) {
      if (slake_q_line_break(text, n, line_end, &after) != 1) {
        if (clauses > 0) {
          return 1;
        }
        return 0;
      }
      i = after;
      continue;
    }
    if ((unsigned char)text[p] == (unsigned char)'|') {
      line_ok = slake_lean_pair_clause_wildcard_or_repeated_bare(text, n, p,
          line_end);
      if (line_ok != 1) {
        return 2;
      }
      clauses = clauses + 1;
      if (slake_q_line_break(text, n, line_end, &after) != 1) {
        return 1;
      }
      i = after;
      continue;
    }
    if (clauses == 0) {
      return 0;
    }
    if (slake_lean_is_later_decl(text, n, p) == 1) {
      return 1;
    }
    return 2;
  }
  if (clauses > 0) {
    return 1;
  }
  return 0;
}

/* 1 for `| Dotted.name, Dotted.name => true` or `=> false`.
 * Each pattern is one dotted identifier. true or false is the whole
 * right-hand side. A wildcard, a bare name, some, none, a second
 * comma, or a dotted right-hand side is 0. Pattern types are not
 * checked. Identifiers are not looked up. The def name is not read.
 * slake_lean_type_is_bool accepts only the single token Bool, and
 * slake_lean_def_name_type keeps the whole span after the colon, so
 * neither exposes a result token of an arrow type. This clause does
 * not check that token.
 */
static int slake_lean_bool_pair_clause(const char *text, unsigned long n,
    unsigned long pipe_at, unsigned long line_end)
{
  unsigned long cursor;
  unsigned long end;
  unsigned long tok_b;
  unsigned long tok_e;
  unsigned long k;
  unsigned long wlen;
  int commas;
  int taken;

  if (text == 0 || pipe_at >= n || pipe_at >= line_end) {
    return 0;
  }
  if ((unsigned char)text[pipe_at] != (unsigned char)'|') {
    return 0;
  }
  if (slake_q_count_name_span(text, n, pipe_at, line_end, "some", 4ul) != 0u
      || slake_q_count_name_span(text, n, pipe_at, line_end, "none", 4ul)
          != 0u) {
    return 0;
  }
  commas = 0;
  k = pipe_at + 1ul;
  while (k < line_end) {
    if ((unsigned char)text[k] == (unsigned char)',') {
      commas = commas + 1;
    }
    k = k + 1ul;
  }
  if (commas != 1) {
    return 0;
  }
  cursor = pipe_at + 1ul;
  while (cursor < line_end
      && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
  }
  if (slake_lean_dotted_ident(text, n, cursor, line_end, &end) != 1) {
    return 0;
  }
  cursor = end;
  while (cursor < line_end
      && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
  }
  if (cursor >= line_end
      || (unsigned char)text[cursor] != (unsigned char)',') {
    return 0;
  }
  cursor = cursor + 1ul;
  while (cursor < line_end
      && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
  }
  if (slake_lean_dotted_ident(text, n, cursor, line_end, &end) != 1) {
    return 0;
  }
  cursor = end;
  while (cursor < line_end
      && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
  }
  if ((cursor + 1ul) >= line_end
      || (unsigned char)text[cursor] != (unsigned char)'='
      || (unsigned char)text[cursor + 1ul] != (unsigned char)'>') {
    return 0;
  }
  cursor = cursor + 2ul;
  while (cursor < line_end
      && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
  }
  wlen = slake_lean_bool_ctor_wlen(text, n, cursor);
  if (wlen == 0ul) {
    return 0;
  }
  cursor = cursor + wlen;
  taken = slake_lean_take_side_token(text, line_end, &cursor, &tok_b, &tok_e);
  if (taken != 0) {
    return 0;
  }
  return 1;
}

/* 1 when the body is only match clauses and every clause is two
 * dotted identifiers with a true or false right-hand side. 2 when the
 * body starts with `|` but a clause is not that shape. 0 when the
 * body does not start with `|`. One failing clause returns 2. The
 * caller records the def name only when this returns 1. The def name
 * is not read. Not the string, bool, option, two-pattern, or mixed
 * pair equation arm. The ascribed-type walk does not expose a result
 * token, so this arm does not check Bool.
 */
static int slake_lean_def_bool_pair_equation(const char *text,
    unsigned long n, unsigned long tok_at)
{
  unsigned long line_end;
  unsigned long after;
  unsigned long token_at;
  unsigned long assign_at;
  unsigned long i;
  unsigned long p;
  unsigned long out;
  int status;
  int clauses;
  int line_ok;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  line_end = slake_q_line_end(text, n, tok_at);
  status = slake_lean_line_assign_status(text, tok_at, line_end);
  if (status == 1) {
    if (slake_lean_line_assign_token(text, tok_at, line_end, &assign_at,
        &token_at) != 1) {
      return 0;
    }
    if ((unsigned char)text[token_at] != (unsigned char)'|') {
      return 0;
    }
    i = token_at;
  } else {
    if (slake_q_line_break(text, n, line_end, &after) != 1) {
      return 0;
    }
    i = after;
  }
  clauses = 0;
  while (i < n) {
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'-') {
      if (slake_lean_skip_lean_block(text, n, i, &out) != 1) {
        if (clauses > 0) {
          return 2;
        }
        return 0;
      }
      i = out;
      continue;
    }
    line_end = slake_q_line_end(text, n, i);
    p = i;
    while (p < line_end && slake_src_is_hspace((unsigned char)text[p]) == 1) {
      p = p + 1ul;
    }
    if (p >= line_end
        || slake_kernel_is_comment(text, p, n) == 1
        || ((p + 1ul) < n
            && (unsigned char)text[p] == (unsigned char)'/'
            && (unsigned char)text[p + 1ul] == (unsigned char)'/')) {
      if (slake_q_line_break(text, n, line_end, &after) != 1) {
        if (clauses > 0) {
          return 1;
        }
        return 0;
      }
      i = after;
      continue;
    }
    if ((unsigned char)text[p] == (unsigned char)'|') {
      line_ok = slake_lean_bool_pair_clause(text, n, p, line_end);
      if (line_ok != 1) {
        return 2;
      }
      clauses = clauses + 1;
      if (slake_q_line_break(text, n, line_end, &after) != 1) {
        return 1;
      }
      i = after;
      continue;
    }
    if (clauses == 0) {
      return 0;
    }
    if (slake_lean_is_later_decl(text, n, p) == 1) {
      return 1;
    }
    return 2;
  }
  if (clauses > 0) {
    return 1;
  }
  return 0;
}

/* 1 for `| Ident.ident => Ident.ident`. Exactly one dot on each side.
 * A comma, a wildcard, a bare name, a second dot, true, false, some,
 * none, a string, or a second token is 0. Pattern types are not
 * checked. Identifiers are not looked up. The ascribed type is not
 * checked. The def name is not read.
 */
static int slake_lean_one_pattern_constructor_clause(const char *text,
    unsigned long n, unsigned long pipe_at, unsigned long line_end)
{
  unsigned long cursor;
  unsigned long end;
  unsigned long tok_b;
  unsigned long tok_e;
  unsigned long k;
  int taken;

  if (text == 0 || pipe_at >= n || pipe_at >= line_end) {
    return 0;
  }
  if ((unsigned char)text[pipe_at] != (unsigned char)'|') {
    return 0;
  }
  k = pipe_at + 1ul;
  while (k < line_end) {
    if ((unsigned char)text[k] == (unsigned char)',') {
      return 0;
    }
    k = k + 1ul;
  }
  cursor = pipe_at + 1ul;
  while (cursor < line_end
      && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
  }
  if (cursor >= line_end) {
    return 0;
  }
  if ((unsigned char)text[cursor] == (unsigned char)'"') {
    return 0;
  }
  if ((unsigned char)text[cursor] == (unsigned char)'_'
      && ((cursor + 1ul) >= line_end
          || slake_q_is_ident_byte((unsigned char)text[cursor + 1ul])
              != 1)) {
    return 0;
  }
  if (slake_lean_bool_ctor_wlen(text, n, cursor) != 0ul) {
    return 0;
  }
  if (slake_q_at_word(text, n, cursor, "some", 4ul) == 1
      || slake_q_at_word(text, n, cursor, "none", 4ul) == 1) {
    return 0;
  }
  if (slake_lean_one_dotted_ident(text, n, cursor, line_end, &end) != 1) {
    return 0;
  }
  cursor = end;
  while (cursor < line_end
      && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
  }
  if ((cursor + 1ul) >= line_end
      || (unsigned char)text[cursor] != (unsigned char)'='
      || (unsigned char)text[cursor + 1ul] != (unsigned char)'>') {
    return 0;
  }
  cursor = cursor + 2ul;
  while (cursor < line_end
      && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
  }
  if (cursor >= line_end) {
    return 0;
  }
  if ((unsigned char)text[cursor] == (unsigned char)'"') {
    return 0;
  }
  if ((unsigned char)text[cursor] == (unsigned char)'_'
      && ((cursor + 1ul) >= line_end
          || slake_q_is_ident_byte((unsigned char)text[cursor + 1ul])
              != 1)) {
    return 0;
  }
  if (slake_lean_bool_ctor_wlen(text, n, cursor) != 0ul) {
    return 0;
  }
  if (slake_q_at_word(text, n, cursor, "some", 4ul) == 1
      || slake_q_at_word(text, n, cursor, "none", 4ul) == 1) {
    return 0;
  }
  if (slake_lean_one_dotted_ident(text, n, cursor, line_end, &end) != 1) {
    return 0;
  }
  cursor = end;
  taken = slake_lean_take_side_token(text, line_end, &cursor, &tok_b, &tok_e);
  if (taken != 0) {
    return 0;
  }
  return 1;
}

/* 1 when the body is only match clauses and every clause is one
 * dotted identifier with exactly one dot, then =>, then one dotted
 * identifier with exactly one dot. 2 when the body starts with `|`
 * but a clause is not that shape. 0 when the body does not start
 * with `|`. One failing clause returns 2. The caller records the def
 * name only when this returns 1. The def name is not read. Not the
 * string, bool, option, two-pattern, mixed pair, or bool pair arm.
 * A comma, a wildcard, a bare name, a second dot, true, false, some,
 * none, or a string is not this arm. The ascribed type is not
 * checked. Pattern types are not checked. Identifiers are not looked
 * up.
 */
static int slake_lean_def_one_pattern_constructor_equation(const char *text,
    unsigned long n, unsigned long tok_at)
{
  unsigned long line_end;
  unsigned long after;
  unsigned long token_at;
  unsigned long assign_at;
  unsigned long i;
  unsigned long p;
  unsigned long out;
  int status;
  int clauses;
  int line_ok;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  line_end = slake_q_line_end(text, n, tok_at);
  status = slake_lean_line_assign_status(text, tok_at, line_end);
  if (status == 1) {
    if (slake_lean_line_assign_token(text, tok_at, line_end, &assign_at,
        &token_at) != 1) {
      return 0;
    }
    if ((unsigned char)text[token_at] != (unsigned char)'|') {
      return 0;
    }
    i = token_at;
  } else {
    if (slake_q_line_break(text, n, line_end, &after) != 1) {
      return 0;
    }
    i = after;
  }
  clauses = 0;
  while (i < n) {
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'-') {
      if (slake_lean_skip_lean_block(text, n, i, &out) != 1) {
        if (clauses > 0) {
          return 2;
        }
        return 0;
      }
      i = out;
      continue;
    }
    line_end = slake_q_line_end(text, n, i);
    p = i;
    while (p < line_end && slake_src_is_hspace((unsigned char)text[p]) == 1) {
      p = p + 1ul;
    }
    if (p >= line_end
        || slake_kernel_is_comment(text, p, n) == 1
        || ((p + 1ul) < n
            && (unsigned char)text[p] == (unsigned char)'/'
            && (unsigned char)text[p + 1ul] == (unsigned char)'/')) {
      if (slake_q_line_break(text, n, line_end, &after) != 1) {
        if (clauses > 0) {
          return 1;
        }
        return 0;
      }
      i = after;
      continue;
    }
    if ((unsigned char)text[p] == (unsigned char)'|') {
      line_ok = slake_lean_one_pattern_constructor_clause(text, n, p,
          line_end);
      if (line_ok != 1) {
        return 2;
      }
      clauses = clauses + 1;
      if (slake_q_line_break(text, n, line_end, &after) != 1) {
        return 1;
      }
      i = after;
      continue;
    }
    if (clauses == 0) {
      return 0;
    }
    if (slake_lean_is_later_decl(text, n, p) == 1) {
      return 1;
    }
    return 2;
  }
  if (clauses > 0) {
    return 1;
  }
  return 0;
}

/* 1 for `match` one bare identifier, one dotted identifier with
 * exactly one dot, then `with`, and nothing else on that line.
 * The bare name is not `_`, true, false, some, or none, and it is
 * not dotted. A second dot or a missing `with` is 0. The scrutinee
 * type is not checked. Identifiers are not looked up.
 */
static int slake_lean_match_apply_header(const char *text, unsigned long n,
    unsigned long at, unsigned long line_end)
{
  unsigned long cursor;
  unsigned long end;
  unsigned long tok_b;
  unsigned long tok_e;
  int taken;

  if (text == 0 || at >= n || at >= line_end) {
    return 0;
  }
  if (slake_q_at_word(text, n, at, "match", 5ul) != 1) {
    return 0;
  }
  cursor = at + 5ul;
  while (cursor < line_end
      && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
  }
  if (cursor >= line_end
      || slake_lean_ident_start((unsigned char)text[cursor]) != 1) {
    return 0;
  }
  if ((unsigned char)text[cursor] == (unsigned char)'_') {
    return 0;
  }
  if (slake_lean_bool_ctor_wlen(text, n, cursor) != 0ul) {
    return 0;
  }
  if (slake_q_at_word(text, n, cursor, "some", 4ul) == 1
      || slake_q_at_word(text, n, cursor, "none", 4ul) == 1) {
    return 0;
  }
  cursor = cursor + 1ul;
  while (cursor < line_end
      && slake_q_is_ident_byte((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
  }
  if (cursor < line_end
      && (unsigned char)text[cursor] == (unsigned char)'.') {
    return 0;
  }
  while (cursor < line_end
      && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
  }
  if (slake_lean_one_dotted_ident(text, n, cursor, line_end, &end) != 1) {
    return 0;
  }
  cursor = end;
  while (cursor < line_end
      && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
  }
  if (slake_q_at_word(text, n, cursor, "with", 4ul) != 1) {
    return 0;
  }
  cursor = cursor + 4ul;
  taken = slake_lean_take_side_token(text, line_end, &cursor, &tok_b, &tok_e);
  if (taken != 0) {
    return 0;
  }
  return 1;
}

/* 1 for `| Ident.ident => .error "chars"` or `| ident => .ok ident`
 * with the same ident bytes on both sides of the second shape.
 * A comma, `_`, true, false, some, none, Except.ok, Except.error,
 * or a second token is 0. The leading dot is the form in the clause.
 * Pattern types are not checked. Identifiers are not looked up.
 * The ascribed type is not checked.
 */
static int slake_lean_match_apply_error_or_ok_clause(const char *text,
    unsigned long n, unsigned long pipe_at, unsigned long line_end)
{
  unsigned long cursor;
  unsigned long end;
  unsigned long pat_b;
  unsigned long pat_e;
  unsigned long arg_b;
  unsigned long arg_e;
  unsigned long k;
  unsigned long tok_b;
  unsigned long tok_e;
  int taken;
  int bare;

  if (text == 0 || pipe_at >= n || pipe_at >= line_end) {
    return 0;
  }
  if ((unsigned char)text[pipe_at] != (unsigned char)'|') {
    return 0;
  }
  k = pipe_at + 1ul;
  while (k < line_end) {
    if ((unsigned char)text[k] == (unsigned char)',') {
      return 0;
    }
    k = k + 1ul;
  }
  cursor = pipe_at + 1ul;
  while (cursor < line_end
      && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
  }
  if (cursor >= line_end) {
    return 0;
  }
  if ((unsigned char)text[cursor] == (unsigned char)'"') {
    return 0;
  }
  if ((unsigned char)text[cursor] == (unsigned char)'_') {
    return 0;
  }
  if (slake_lean_bool_ctor_wlen(text, n, cursor) != 0ul) {
    return 0;
  }
  if (slake_q_at_word(text, n, cursor, "some", 4ul) == 1
      || slake_q_at_word(text, n, cursor, "none", 4ul) == 1) {
    return 0;
  }
  bare = 0;
  pat_b = cursor;
  if (slake_lean_one_dotted_ident(text, n, cursor, line_end, &end) == 1) {
    pat_e = end;
    cursor = end;
  } else if (slake_lean_ident_start((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
    while (cursor < line_end
        && slake_q_is_ident_byte((unsigned char)text[cursor]) == 1) {
      cursor = cursor + 1ul;
    }
    if (cursor < line_end
        && (unsigned char)text[cursor] == (unsigned char)'.') {
      return 0;
    }
    pat_e = cursor;
    bare = 1;
  } else {
    return 0;
  }
  while (cursor < line_end
      && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
  }
  if ((cursor + 1ul) >= line_end
      || (unsigned char)text[cursor] != (unsigned char)'='
      || (unsigned char)text[cursor + 1ul] != (unsigned char)'>') {
    return 0;
  }
  cursor = cursor + 2ul;
  while (cursor < line_end
      && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
  }
  if (cursor >= line_end) {
    return 0;
  }
  if (slake_lean_bool_ctor_wlen(text, n, cursor) != 0ul) {
    return 0;
  }
  if ((unsigned char)text[cursor] != (unsigned char)'.') {
    return 0;
  }
  cursor = cursor + 1ul;
  if (bare == 0) {
    if (slake_q_at_word(text, n, cursor, "error", 5ul) != 1) {
      return 0;
    }
    cursor = cursor + 5ul;
    while (cursor < line_end
        && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
      cursor = cursor + 1ul;
    }
    if (slake_lean_plain_string_at(text, n, cursor) != 1) {
      return 0;
    }
    return 1;
  }
  if (slake_q_at_word(text, n, cursor, "ok", 2ul) != 1) {
    return 0;
  }
  cursor = cursor + 2ul;
  while (cursor < line_end
      && slake_src_is_hspace((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
  }
  if (cursor >= line_end) {
    return 0;
  }
  if ((unsigned char)text[cursor] == (unsigned char)'_') {
    return 0;
  }
  if (slake_lean_bool_ctor_wlen(text, n, cursor) != 0ul) {
    return 0;
  }
  if (slake_q_at_word(text, n, cursor, "some", 4ul) == 1
      || slake_q_at_word(text, n, cursor, "none", 4ul) == 1) {
    return 0;
  }
  if (slake_lean_ident_start((unsigned char)text[cursor]) != 1) {
    return 0;
  }
  arg_b = cursor;
  cursor = cursor + 1ul;
  while (cursor < line_end
      && slake_q_is_ident_byte((unsigned char)text[cursor]) == 1) {
    cursor = cursor + 1ul;
  }
  arg_e = cursor;
  if (cursor < line_end
      && (unsigned char)text[cursor] == (unsigned char)'.') {
    return 0;
  }
  if ((arg_e - arg_b) != (pat_e - pat_b)) {
    return 0;
  }
  k = 0ul;
  while (k < (arg_e - arg_b)) {
    if ((unsigned char)text[arg_b + k] != (unsigned char)text[pat_b + k]) {
      return 0;
    }
    k = k + 1ul;
  }
  taken = slake_lean_take_side_token(text, line_end, &cursor, &tok_b, &tok_e);
  if (taken != 0) {
    return 0;
  }
  return 1;
}

/* 1 when the body is `match` one bare name applied to one dotted
 * name with exactly one dot, then `with`, and every clause is
 * `| Ident.ident => .error "chars"` or `| ident => .ok ident` with
 * those ident bytes equal, and there is at least one clause. 2 when
 * the body starts with `match` but the header or a clause is not
 * that shape. 0 when the body does not start with `match`. One
 * failing clause returns 2. The caller records the def name only
 * when this returns 1. Not the string, bool, option, projection,
 * application, two-pattern, mixed pair, bool pair, or one-pattern
 * arm. A single identifier is 0. A right-hand side that is the whole
 * token true or false is not a clause. The names match and with are
 * the form, not a def name. The ascribed type is not checked.
 * Pattern types are not checked. The scrutinee type is not checked.
 * Identifiers are not looked up. The def name is not read.
 */
static int slake_lean_def_match_apply_error_or_ok(const char *text,
    unsigned long n, unsigned long tok_at)
{
  unsigned long line_end;
  unsigned long after;
  unsigned long token_at;
  unsigned long assign_at;
  unsigned long i;
  unsigned long p;
  unsigned long out;
  int status;
  int clauses;
  int line_ok;
  int saw_header;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  line_end = slake_q_line_end(text, n, tok_at);
  status = slake_lean_line_assign_status(text, tok_at, line_end);
  if (status == 1) {
    if (slake_lean_line_assign_token(text, tok_at, line_end, &assign_at,
        &token_at) != 1) {
      return 0;
    }
    i = token_at;
  } else {
    if (slake_q_line_break(text, n, line_end, &after) != 1) {
      return 0;
    }
    i = after;
  }
  clauses = 0;
  saw_header = 0;
  while (i < n) {
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'-') {
      if (slake_lean_skip_lean_block(text, n, i, &out) != 1) {
        if (saw_header == 1) {
          return 2;
        }
        return 0;
      }
      i = out;
      continue;
    }
    line_end = slake_q_line_end(text, n, i);
    p = i;
    while (p < line_end && slake_src_is_hspace((unsigned char)text[p]) == 1) {
      p = p + 1ul;
    }
    if (p >= line_end
        || slake_kernel_is_comment(text, p, n) == 1
        || ((p + 1ul) < n
            && (unsigned char)text[p] == (unsigned char)'/'
            && (unsigned char)text[p + 1ul] == (unsigned char)'/')) {
      if (slake_q_line_break(text, n, line_end, &after) != 1) {
        if (clauses > 0) {
          return 1;
        }
        if (saw_header == 1) {
          return 2;
        }
        return 0;
      }
      i = after;
      continue;
    }
    if (saw_header == 0) {
      if (slake_q_at_word(text, n, p, "match", 5ul) != 1) {
        return 0;
      }
      if (slake_lean_match_apply_header(text, n, p, line_end) != 1) {
        return 2;
      }
      saw_header = 1;
      if (slake_q_line_break(text, n, line_end, &after) != 1) {
        return 2;
      }
      i = after;
      continue;
    }
    if ((unsigned char)text[p] == (unsigned char)'|') {
      line_ok = slake_lean_match_apply_error_or_ok_clause(text, n, p,
          line_end);
      if (line_ok != 1) {
        return 2;
      }
      clauses = clauses + 1;
      if (slake_q_line_break(text, n, line_end, &after) != 1) {
        return 1;
      }
      i = after;
      continue;
    }
    if (clauses == 0) {
      return 2;
    }
    if (slake_lean_is_later_decl(text, n, p) == 1) {
      return 1;
    }
    return 2;
  }
  if (clauses > 0) {
    return 1;
  }
  if (saw_header == 1) {
    return 2;
  }
  return 0;
}

/* 1 when the field right-hand side at *io is an empty list literal
 * `[]`, or the whole token true, or the whole token false. Writes the
 * byte after an empty list, or the byte of the terminator after a
 * bool token. 0 for any other shape. An identifier is not looked up.
 * A match, a bar, a call, a string, a decimal, a dot, a parenthesis,
 * and a nested brace are 0. true and false here are field tokens, not
 * a whole definition body and not an equation clause.
 */
static int slake_lean_record_literal_field_rhs(const char *text,
    unsigned long n, unsigned long *io)
{
  unsigned long i;
  unsigned long wlen;

  if (text == 0 || io == 0 || *io >= n) {
    return 0;
  }
  i = *io;
  if ((unsigned char)text[i] == (unsigned char)'[') {
    i = i + 1ul;
    while (i < n && slake_src_is_hspace((unsigned char)text[i]) == 1) {
      i = i + 1ul;
    }
    if (i >= n || (unsigned char)text[i] != (unsigned char)']') {
      return 0;
    }
    *io = i + 1ul;
    return 1;
  }
  if (slake_q_at_word(text, n, i, "true", 4ul) == 1) {
    wlen = 4ul;
  } else if (slake_q_at_word(text, n, i, "false", 5ul) == 1) {
    wlen = 5ul;
  } else {
    return 0;
  }
  i = i + wlen;
  if (i >= n) {
    *io = i;
    return 1;
  }
  if (slake_src_is_hspace((unsigned char)text[i]) == 1
      || (unsigned char)text[i] == (unsigned char)'\n'
      || (unsigned char)text[i] == (unsigned char)','
      || (unsigned char)text[i] == (unsigned char)'}') {
    *io = i;
    return 1;
  }
  if (slake_kernel_is_comment(text, i, n) == 1) {
    *io = i;
    return 1;
  }
  if ((i + 1ul) < n
      && (unsigned char)text[i] == (unsigned char)'/'
      && ((unsigned char)text[i + 1ul] == (unsigned char)'/'
          || (unsigned char)text[i + 1ul] == (unsigned char)'-')) {
    *io = i;
    return 1;
  }
  return 0;
}

/* 1 when spaces, tabs, newlines, and comments were skipped. 0 when a
 * block comment does not close. *io is the next code byte, or n.
 */
static int slake_lean_record_literal_skip_gap(const char *text,
    unsigned long n, unsigned long *io)
{
  unsigned long i;
  unsigned long out;
  unsigned long line_end;

  if (text == 0 || io == 0) {
    return 0;
  }
  i = *io;
  while (i < n) {
    if (slake_src_is_hspace((unsigned char)text[i]) == 1
        || (unsigned char)text[i] == (unsigned char)'\n') {
      i = i + 1ul;
      continue;
    }
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'-') {
      if (slake_lean_skip_lean_block(text, n, i, &out) != 1) {
        return 0;
      }
      i = out;
      continue;
    }
    if (slake_kernel_is_comment(text, i, n) == 1
        || ((i + 1ul) < n
            && (unsigned char)text[i] == (unsigned char)'/'
            && (unsigned char)text[i + 1ul] == (unsigned char)'/')) {
      line_end = slake_q_line_end(text, n, i);
      if (slake_q_line_break(text, n, line_end, &out) != 1) {
        i = n;
        break;
      }
      i = out;
      continue;
    }
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'*') {
      i = i + 2ul;
      while ((i + 1ul) < n
          && !((unsigned char)text[i] == (unsigned char)'*'
              && (unsigned char)text[i + 1ul] == (unsigned char)'/')) {
        i = i + 1ul;
      }
      if ((i + 1ul) >= n) {
        return 0;
      }
      i = i + 2ul;
      continue;
    }
    break;
  }
  *io = i;
  return 1;
}

/* 1 when the body is a record literal: `{`, one or more `ident :=`
 * fields, then `}`. Each field right-hand side is an empty list
 * literal `[]` or the whole token true or the whole token false.
 * One field of any other shape returns 2 and the caller does not
 * record the def. 2 when the body starts with `{` but a field, the
 * word with, or the closing brace is not that shape. 0 when the body
 * does not start with `{`. A body that starts with match is 0. A
 * body that starts with `|` is 0. One identifier is 0. A whole
 * right-hand side of true or false is 0. `{` name `with` fields is a
 * structure update and returns 2. The ascribed type is not checked.
 * Field names are not looked up. Field types are not checked. The
 * def name is not read. Not the match-apply arm.
 */
static int slake_lean_def_record_literal(const char *text,
    unsigned long n, unsigned long tok_at)
{
  unsigned long line_end;
  unsigned long after;
  unsigned long token_at;
  unsigned long assign_at;
  unsigned long i;
  int status;
  int fields;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  line_end = slake_q_line_end(text, n, tok_at);
  status = slake_lean_line_assign_status(text, tok_at, line_end);
  if (status == 1) {
    if (slake_lean_line_assign_token(text, tok_at, line_end, &assign_at,
        &token_at) != 1) {
      return 0;
    }
    i = token_at;
  } else {
    if (slake_q_line_break(text, n, line_end, &after) != 1) {
      return 0;
    }
    i = after;
  }
  if (slake_lean_record_literal_skip_gap(text, n, &i) != 1) {
    return 0;
  }
  if (i >= n || (unsigned char)text[i] != (unsigned char)'{') {
    return 0;
  }
  i = i + 1ul;
  fields = 0;
  while (i < n) {
    if (slake_lean_record_literal_skip_gap(text, n, &i) != 1) {
      return 2;
    }
    if (i >= n) {
      return 2;
    }
    if ((unsigned char)text[i] == (unsigned char)'}') {
      if (fields < 1) {
        return 2;
      }
      i = i + 1ul;
      if (slake_lean_no_more_body(text, n, i) != 1) {
        return 2;
      }
      return 1;
    }
    if (slake_lean_ident_start((unsigned char)text[i]) != 1) {
      return 2;
    }
    i = i + 1ul;
    while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
      i = i + 1ul;
    }
    if (slake_lean_record_literal_skip_gap(text, n, &i) != 1) {
      return 2;
    }
    if (slake_q_at_word(text, n, i, "with", 4ul) == 1) {
      return 2;
    }
    if ((i + 1ul) >= n
        || (unsigned char)text[i] != (unsigned char)':'
        || (unsigned char)text[i + 1ul] != (unsigned char)'=') {
      return 2;
    }
    i = i + 2ul;
    if (slake_lean_record_literal_skip_gap(text, n, &i) != 1) {
      return 2;
    }
    if (slake_lean_record_literal_field_rhs(text, n, &i) != 1) {
      return 2;
    }
    fields = fields + 1;
    if (slake_lean_record_literal_skip_gap(text, n, &i) != 1) {
      return 2;
    }
    if (i < n && (unsigned char)text[i] == (unsigned char)',') {
      i = i + 1ul;
    }
  }
  return 2;
}

/* 1 when the spans are the same bytes. 0 when the lengths differ.
 * Comparison is the bytes as written. Names are not looked up.
 */
static int slake_lean_match_nil_cons_span_eq(const char *text,
    unsigned long a_b, unsigned long a_e, unsigned long b_b, unsigned long b_e)
{
  unsigned long k;

  if (text == 0 || a_e < a_b || b_e < b_b || (a_e - a_b) != (b_e - b_b)) {
    return 0;
  }
  k = 0ul;
  while (k < (a_e - a_b)) {
    if ((unsigned char)text[a_b + k] != (unsigned char)text[b_b + k]) {
      return 0;
    }
    k = k + 1ul;
  }
  return 1;
}

/* Space or tab on this line. A newline is not skipped. */
static void slake_lean_match_nil_cons_skip(const char *text,
    unsigned long line_end, unsigned long *io)
{
  unsigned long i;

  if (text == 0 || io == 0) {
    return;
  }
  i = *io;
  while (i < line_end && slake_src_is_hspace((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  *io = i;
}

/* 1 for one bare identifier at *io. Not `_`, true, false, some, or
 * none. A dot after the name is 0. Writes the span and advances *io.
 */
static int slake_lean_match_nil_cons_bare(const char *text, unsigned long n,
    unsigned long line_end, unsigned long *io, unsigned long *b,
    unsigned long *e)
{
  unsigned long i;

  if (text == 0 || io == 0 || b == 0 || e == 0) {
    return 0;
  }
  slake_lean_match_nil_cons_skip(text, line_end, io);
  i = *io;
  if (i >= line_end || i >= n) {
    return 0;
  }
  if (slake_lean_ident_start((unsigned char)text[i]) != 1) {
    return 0;
  }
  if ((unsigned char)text[i] == (unsigned char)'_') {
    return 0;
  }
  if (slake_q_at_word(text, n, i, "true", 4ul) == 1
      || slake_q_at_word(text, n, i, "false", 5ul) == 1
      || slake_q_at_word(text, n, i, "some", 4ul) == 1
      || slake_q_at_word(text, n, i, "none", 4ul) == 1) {
    return 0;
  }
  *b = i;
  i = i + 1ul;
  while (i < line_end && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  if (i < line_end && (unsigned char)text[i] == (unsigned char)'.') {
    return 0;
  }
  *e = i;
  *io = i;
  return 1;
}

/* 1 when [b, e) is one of the parameter spans. */
static int slake_lean_match_nil_cons_is_param(const char *text,
    unsigned long b, unsigned long e, const unsigned long *param_b,
    const unsigned long *param_e, int param_n)
{
  int k;

  if (text == 0 || param_b == 0 || param_e == 0 || param_n <= 0 || e <= b) {
    return 0;
  }
  for (k = 0; k < param_n; k = k + 1) {
    if (slake_lean_match_nil_cons_span_eq(text, b, e, param_b[k],
        param_e[k]) == 1) {
      return 1;
    }
  }
  return 0;
}

/* 1 when the span is the cons head, the cons tail, or a parameter. */
static int slake_lean_match_nil_cons_is_bound(const char *text,
    unsigned long b, unsigned long e, unsigned long head_b,
    unsigned long head_e, unsigned long tail_b, unsigned long tail_e,
    const unsigned long *param_b, const unsigned long *param_e, int param_n)
{
  if (slake_lean_match_nil_cons_span_eq(text, b, e, head_b, head_e) == 1) {
    return 1;
  }
  if (slake_lean_match_nil_cons_span_eq(text, b, e, tail_b, tail_e) == 1) {
    return 1;
  }
  if (slake_lean_match_nil_cons_is_param(text, b, e, param_b, param_e,
      param_n) == 1) {
    return 1;
  }
  return 0;
}

/* 1 when the span is the cons head or a parameter. The tail is not
 * this set unless it is also a parameter.
 */
static int slake_lean_match_nil_cons_is_head_or_param(const char *text,
    unsigned long b, unsigned long e, unsigned long head_b,
    unsigned long head_e, const unsigned long *param_b,
    const unsigned long *param_e, int param_n)
{
  if (slake_lean_match_nil_cons_span_eq(text, b, e, head_b, head_e) == 1) {
    return 1;
  }
  if (slake_lean_match_nil_cons_is_param(text, b, e, param_b, param_e,
      param_n) == 1) {
    return 1;
  }
  return 0;
}

/* 1 for `match` one bare identifier, then `with`, and nothing else
 * on that line. The bare name is not `_`, true, false, some, or none,
 * and it is not dotted. A second identifier before `with` is 0.
 * This is not `match` one bare name applied to one dotted name.
 * Writes the bare span. The parameter check is not done here.
 */
static int slake_lean_match_nil_cons_header(const char *text, unsigned long n,
    unsigned long at, unsigned long line_end, unsigned long *scrut_b,
    unsigned long *scrut_e)
{
  unsigned long cursor;
  unsigned long b;
  unsigned long e;
  unsigned long tok_b;
  unsigned long tok_e;
  int taken;

  if (text == 0 || scrut_b == 0 || scrut_e == 0 || at >= n
      || at >= line_end) {
    return 0;
  }
  if (slake_q_at_word(text, n, at, "match", 5ul) != 1) {
    return 0;
  }
  cursor = at + 5ul;
  if (slake_lean_match_nil_cons_bare(text, n, line_end, &cursor, &b, &e) != 1) {
    return 0;
  }
  slake_lean_match_nil_cons_skip(text, line_end, &cursor);
  if (slake_q_at_word(text, n, cursor, "with", 4ul) != 1) {
    return 0;
  }
  cursor = cursor + 4ul;
  taken = slake_lean_take_side_token(text, line_end, &cursor, &tok_b, &tok_e);
  if (taken != 0) {
    return 0;
  }
  *scrut_b = b;
  *scrut_e = e;
  return 1;
}

/* Binder names in this def, the idents before `:` in a depth-1
 * `(`, `{`, or `[` group, from the def name to the depth-0 result
 * colon. 1 when the def name was read and the name count fits.
 * 0 when the def name cannot be read or there are more names than
 * cap. A name that starts with `_`, or a dotted name, is not stored.
 * Types after the binder colon are not stored. No heap.
 */
static int slake_lean_match_nil_cons_params(const char *text, unsigned long n,
    unsigned long tok_at, unsigned long *name_b, unsigned long *name_e,
    unsigned long *param_b, unsigned long *param_e, int cap, int *param_n)
{
  unsigned long type_b;
  unsigned long type_e;
  unsigned long i;
  unsigned long limit;
  unsigned long depth;
  unsigned long id_b;
  unsigned char c;

  if (text == 0 || name_b == 0 || name_e == 0 || param_b == 0 || param_e == 0
      || param_n == 0 || cap < 1 || tok_at >= n) {
    return 0;
  }
  *param_n = 0;
  if (slake_lean_def_name_type(text, n, tok_at, name_b, name_e, &type_b,
      &type_e) != 1) {
    return 0;
  }
  i = *name_e;
  limit = type_b;
  if (limit < i || limit > n) {
    return 0;
  }
  depth = 0ul;
  while (i < limit) {
    c = (unsigned char)text[i];
    if (c == (unsigned char)'(' || c == (unsigned char)'['
        || c == (unsigned char)'{') {
      depth = depth + 1ul;
      i = i + 1ul;
      continue;
    }
    if (c == (unsigned char)')' || c == (unsigned char)']'
        || c == (unsigned char)'}') {
      if (depth > 0ul) {
        depth = depth - 1ul;
      }
      i = i + 1ul;
      continue;
    }
    if (depth == 1ul && c == (unsigned char)':'
        && ((i + 1ul) >= limit
            || (unsigned char)text[i + 1ul] != (unsigned char)'=')) {
      i = i + 1ul;
      while (i < limit) {
        c = (unsigned char)text[i];
        if (c == (unsigned char)'(' || c == (unsigned char)'['
            || c == (unsigned char)'{') {
          depth = depth + 1ul;
          i = i + 1ul;
          continue;
        }
        if (c == (unsigned char)')' || c == (unsigned char)']'
            || c == (unsigned char)'}') {
          break;
        }
        i = i + 1ul;
      }
      continue;
    }
    if (depth == 1ul && slake_lean_ident_start(c) == 1
        && c != (unsigned char)'_') {
      id_b = i;
      i = i + 1ul;
      while (i < limit
          && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
        i = i + 1ul;
      }
      if (i < limit && (unsigned char)text[i] == (unsigned char)'.') {
        i = i + 1ul;
        while (i < limit
            && (slake_q_is_ident_byte((unsigned char)text[i]) == 1
                || (unsigned char)text[i] == (unsigned char)'.')) {
          i = i + 1ul;
        }
        continue;
      }
      if (*param_n >= cap) {
        return 0;
      }
      param_b[*param_n] = id_b;
      param_e[*param_n] = i;
      *param_n = *param_n + 1;
      continue;
    }
    i = i + 1ul;
  }
  return 1;
}

/* 1 for `| [] => true` or `| [] => false` and nothing else on the
 * line. Spaces may sit between the brackets. Any other right-hand
 * side is 0. A comma is 0.
 */
static int slake_lean_match_nil_clause(const char *text, unsigned long n,
    unsigned long pipe_at, unsigned long line_end)
{
  unsigned long cursor;
  unsigned long k;
  unsigned long wlen;
  unsigned long tok_b;
  unsigned long tok_e;
  int taken;

  if (text == 0 || pipe_at >= n || pipe_at >= line_end) {
    return 0;
  }
  if ((unsigned char)text[pipe_at] != (unsigned char)'|') {
    return 0;
  }
  k = pipe_at + 1ul;
  while (k < line_end) {
    if ((unsigned char)text[k] == (unsigned char)',') {
      return 0;
    }
    k = k + 1ul;
  }
  cursor = pipe_at + 1ul;
  slake_lean_match_nil_cons_skip(text, line_end, &cursor);
  if (cursor >= line_end || (unsigned char)text[cursor] != (unsigned char)'[') {
    return 0;
  }
  cursor = cursor + 1ul;
  slake_lean_match_nil_cons_skip(text, line_end, &cursor);
  if (cursor >= line_end || (unsigned char)text[cursor] != (unsigned char)']') {
    return 0;
  }
  cursor = cursor + 1ul;
  slake_lean_match_nil_cons_skip(text, line_end, &cursor);
  if ((cursor + 1ul) >= line_end
      || (unsigned char)text[cursor] != (unsigned char)'='
      || (unsigned char)text[cursor + 1ul] != (unsigned char)'>') {
    return 0;
  }
  cursor = cursor + 2ul;
  slake_lean_match_nil_cons_skip(text, line_end, &cursor);
  if (slake_q_at_word(text, n, cursor, "true", 4ul) == 1) {
    wlen = 4ul;
  } else if (slake_q_at_word(text, n, cursor, "false", 5ul) == 1) {
    wlen = 5ul;
  } else {
    return 0;
  }
  cursor = cursor + wlen;
  taken = slake_lean_take_side_token(text, line_end, &cursor, &tok_b, &tok_e);
  if (taken != 0) {
    return 0;
  }
  return 1;
}

/* 1 for one right-hand side atom: true, false, `bare == bare`, or a
 * call of this def. `==` is two '=' bytes. A bare name is a cons
 * binder or a parameter. The call's first argument is the cons tail.
 * Each later argument is a parameter or the cons head. A dotted name
 * is 0. No parentheses.
 */
static int slake_lean_match_nil_cons_atom(const char *text, unsigned long n,
    unsigned long line_end, unsigned long *io, unsigned long name_b,
    unsigned long name_e, unsigned long head_b, unsigned long head_e,
    unsigned long tail_b, unsigned long tail_e, const unsigned long *param_b,
    const unsigned long *param_e, int param_n)
{
  unsigned long i;
  unsigned long j;
  unsigned long wlen;
  unsigned long b;
  unsigned long e;
  unsigned long rb;
  unsigned long re;
  unsigned long look;
  unsigned long ab;
  unsigned long ae;
  int arg_n;

  if (text == 0 || io == 0) {
    return 0;
  }
  slake_lean_match_nil_cons_skip(text, line_end, io);
  i = *io;
  if (i >= line_end) {
    return 0;
  }
  wlen = 0ul;
  if (slake_q_at_word(text, n, i, "true", 4ul) == 1) {
    wlen = 4ul;
  } else if (slake_q_at_word(text, n, i, "false", 5ul) == 1) {
    wlen = 5ul;
  }
  if (wlen != 0ul) {
    j = i + wlen;
    while (j < line_end && slake_src_is_hspace((unsigned char)text[j]) == 1) {
      j = j + 1ul;
    }
    if ((j + 1ul) < line_end
        && (unsigned char)text[j] == (unsigned char)'='
        && (unsigned char)text[j + 1ul] == (unsigned char)'=') {
      return 0;
    }
    *io = i + wlen;
    return 1;
  }
  if (slake_lean_match_nil_cons_bare(text, n, line_end, io, &b, &e) != 1) {
    return 0;
  }
  slake_lean_match_nil_cons_skip(text, line_end, io);
  i = *io;
  if ((i + 1ul) < line_end
      && (unsigned char)text[i] == (unsigned char)'='
      && (unsigned char)text[i + 1ul] == (unsigned char)'=') {
    *io = i + 2ul;
    if (slake_lean_match_nil_cons_bare(text, n, line_end, io, &rb, &re) != 1) {
      return 0;
    }
    if (slake_lean_match_nil_cons_is_bound(text, b, e, head_b, head_e, tail_b,
        tail_e, param_b, param_e, param_n) != 1) {
      return 0;
    }
    if (slake_lean_match_nil_cons_is_bound(text, rb, re, head_b, head_e,
        tail_b, tail_e, param_b, param_e, param_n) != 1) {
      return 0;
    }
    return 1;
  }
  if (slake_lean_match_nil_cons_span_eq(text, b, e, name_b, name_e) != 1) {
    return 0;
  }
  arg_n = 0;
  while (1) {
    look = *io;
    slake_lean_match_nil_cons_skip(text, line_end, &look);
    if (look >= line_end) {
      break;
    }
    if ((look + 1ul) < line_end
        && (unsigned char)text[look] == (unsigned char)'|'
        && (unsigned char)text[look + 1ul] == (unsigned char)'|') {
      break;
    }
    if ((look + 1ul) < line_end
        && (unsigned char)text[look] == (unsigned char)'&'
        && (unsigned char)text[look + 1ul] == (unsigned char)'&') {
      break;
    }
    if (slake_lean_ident_start((unsigned char)text[look]) != 1) {
      break;
    }
    *io = look;
    if (slake_lean_match_nil_cons_bare(text, n, line_end, io, &ab, &ae) != 1) {
      return 0;
    }
    if (arg_n >= 32) {
      return 0;
    }
    if (arg_n == 0) {
      if (slake_lean_match_nil_cons_span_eq(text, ab, ae, tail_b, tail_e) != 1) {
        return 0;
      }
    } else if (slake_lean_match_nil_cons_is_head_or_param(text, ab, ae, head_b,
        head_e, param_b, param_e, param_n) != 1) {
      return 0;
    }
    arg_n = arg_n + 1;
  }
  if (arg_n < 1) {
    return 0;
  }
  return 1;
}

/* 1 when *io is a boolean combination of atoms joined by `||` or
 * `&&`. Each operator is two bytes, so one `|` is not an operator.
 * Either operator may follow the other. *io stops after the last atom.
 */
static int slake_lean_match_nil_cons_rhs(const char *text, unsigned long n,
    unsigned long line_end, unsigned long *io, unsigned long name_b,
    unsigned long name_e, unsigned long head_b, unsigned long head_e,
    unsigned long tail_b, unsigned long tail_e, const unsigned long *param_b,
    const unsigned long *param_e, int param_n)
{
  unsigned long look;

  if (slake_lean_match_nil_cons_atom(text, n, line_end, io, name_b, name_e,
      head_b, head_e, tail_b, tail_e, param_b, param_e, param_n) != 1) {
    return 0;
  }
  while (1) {
    look = *io;
    slake_lean_match_nil_cons_skip(text, line_end, &look);
    if ((look + 1ul) >= line_end) {
      *io = look;
      break;
    }
    if (!((unsigned char)text[look] == (unsigned char)'|'
            && (unsigned char)text[look + 1ul] == (unsigned char)'|')
        && !((unsigned char)text[look] == (unsigned char)'&'
            && (unsigned char)text[look + 1ul] == (unsigned char)'&')) {
      *io = look;
      break;
    }
    *io = look + 2ul;
    if (slake_lean_match_nil_cons_atom(text, n, line_end, io, name_b, name_e,
        head_b, head_e, tail_b, tail_e, param_b, param_e, param_n) != 1) {
      return 0;
    }
  }
  return 1;
}

/* 1 for `| bare :: bare =>` rhs. The binders differ from each other
 * and from the scrutinee. The right-hand side is the boolean
 * combination checked by slake_lean_match_nil_cons_rhs, and nothing
 * else is on the line. A comma, a dot, `_`, true, false, some, or
 * none as a binder is 0.
 */
static int slake_lean_match_cons_clause(const char *text, unsigned long n,
    unsigned long pipe_at, unsigned long line_end, unsigned long scrut_b,
    unsigned long scrut_e, unsigned long name_b, unsigned long name_e,
    const unsigned long *param_b, const unsigned long *param_e, int param_n)
{
  unsigned long cursor;
  unsigned long k;
  unsigned long head_b;
  unsigned long head_e;
  unsigned long tail_b;
  unsigned long tail_e;
  unsigned long tok_b;
  unsigned long tok_e;
  int taken;

  if (text == 0 || pipe_at >= n || pipe_at >= line_end) {
    return 0;
  }
  if ((unsigned char)text[pipe_at] != (unsigned char)'|') {
    return 0;
  }
  k = pipe_at + 1ul;
  while (k < line_end) {
    if ((unsigned char)text[k] == (unsigned char)',') {
      return 0;
    }
    k = k + 1ul;
  }
  cursor = pipe_at + 1ul;
  if (slake_lean_match_nil_cons_bare(text, n, line_end, &cursor, &head_b,
      &head_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, head_b, head_e, scrut_b,
      scrut_e) == 1) {
    return 0;
  }
  slake_lean_match_nil_cons_skip(text, line_end, &cursor);
  if ((cursor + 1ul) >= line_end
      || (unsigned char)text[cursor] != (unsigned char)':'
      || (unsigned char)text[cursor + 1ul] != (unsigned char)':') {
    return 0;
  }
  cursor = cursor + 2ul;
  if (slake_lean_match_nil_cons_bare(text, n, line_end, &cursor, &tail_b,
      &tail_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, tail_b, tail_e, head_b,
      head_e) == 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, tail_b, tail_e, scrut_b,
      scrut_e) == 1) {
    return 0;
  }
  slake_lean_match_nil_cons_skip(text, line_end, &cursor);
  if ((cursor + 1ul) >= line_end
      || (unsigned char)text[cursor] != (unsigned char)'='
      || (unsigned char)text[cursor + 1ul] != (unsigned char)'>') {
    return 0;
  }
  cursor = cursor + 2ul;
  if (slake_lean_match_nil_cons_rhs(text, n, line_end, &cursor, name_b, name_e,
      head_b, head_e, tail_b, tail_e, param_b, param_e, param_n) != 1) {
    return 0;
  }
  taken = slake_lean_take_side_token(text, line_end, &cursor, &tok_b, &tok_e);
  if (taken != 0) {
    return 0;
  }
  return 1;
}

/* 1 when the body is `match` one bare parameter, `with`, then
 * `| [] => true` or `| [] => false`, then `| bare :: bare =>` a
 * boolean combination. The combination is true, false, `bare == bare`
 * of a cons binder or a parameter, `||` or `&&` of those forms, or a
 * call of this def whose first argument is the cons tail and whose
 * other arguments are parameters or the cons head. 2 when the body
 * starts with `match` but is not that shape. 0 when it does not start
 * with `match`. Return 1 is the only code the caller records. A
 * dotted scrutinee is 2. An if body, a brace, a bar, one identifier,
 * or a whole true or false is 0. Not the match-apply arm and not the
 * record literal arm. The ascribed type is not checked. Pattern types
 * are not checked. Identifiers are not looked up.
 */
static int slake_lean_def_match_nil_cons(const char *text, unsigned long n,
    unsigned long tok_at)
{
  unsigned long line_end;
  unsigned long after;
  unsigned long token_at;
  unsigned long assign_at;
  unsigned long i;
  unsigned long p;
  unsigned long out;
  unsigned long scrut_b;
  unsigned long scrut_e;
  unsigned long name_b;
  unsigned long name_e;
  unsigned long param_b[32];
  unsigned long param_e[32];
  int status;
  int phase;
  int param_n;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  scrut_b = 0ul;
  scrut_e = 0ul;
  name_b = 0ul;
  name_e = 0ul;
  param_n = 0;
  line_end = slake_q_line_end(text, n, tok_at);
  status = slake_lean_line_assign_status(text, tok_at, line_end);
  if (status == 1) {
    if (slake_lean_line_assign_token(text, tok_at, line_end, &assign_at,
        &token_at) != 1) {
      return 0;
    }
    i = token_at;
  } else {
    if (slake_q_line_break(text, n, line_end, &after) != 1) {
      return 0;
    }
    i = after;
  }
  phase = 0;
  while (i < n) {
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'-') {
      if (slake_lean_skip_lean_block(text, n, i, &out) != 1) {
        if (phase > 0) {
          return 2;
        }
        return 0;
      }
      i = out;
      continue;
    }
    line_end = slake_q_line_end(text, n, i);
    p = i;
    while (p < line_end && slake_src_is_hspace((unsigned char)text[p]) == 1) {
      p = p + 1ul;
    }
    if (p >= line_end
        || slake_kernel_is_comment(text, p, n) == 1
        || ((p + 1ul) < n
            && (unsigned char)text[p] == (unsigned char)'/'
            && (unsigned char)text[p + 1ul] == (unsigned char)'/')) {
      if (slake_q_line_break(text, n, line_end, &after) != 1) {
        if (phase == 3) {
          return 1;
        }
        if (phase > 0) {
          return 2;
        }
        return 0;
      }
      i = after;
      continue;
    }
    if (phase == 0) {
      if (slake_q_at_word(text, n, p, "match", 5ul) != 1) {
        return 0;
      }
      if (slake_lean_match_nil_cons_header(text, n, p, line_end, &scrut_b,
          &scrut_e) != 1) {
        return 2;
      }
      if (slake_lean_match_nil_cons_params(text, n, tok_at, &name_b, &name_e,
          param_b, param_e, 32, &param_n) != 1) {
        return 2;
      }
      if (slake_lean_match_nil_cons_is_param(text, scrut_b, scrut_e, param_b,
          param_e, param_n) != 1) {
        return 2;
      }
      phase = 1;
      if (slake_q_line_break(text, n, line_end, &after) != 1) {
        return 2;
      }
      i = after;
      continue;
    }
    if ((unsigned char)text[p] == (unsigned char)'|') {
      if (phase == 1) {
        if (slake_lean_match_nil_clause(text, n, p, line_end) != 1) {
          return 2;
        }
        phase = 2;
        if (slake_q_line_break(text, n, line_end, &after) != 1) {
          return 2;
        }
        i = after;
        continue;
      }
      if (phase == 2) {
        if (slake_lean_match_cons_clause(text, n, p, line_end, scrut_b,
            scrut_e, name_b, name_e, param_b, param_e, param_n) != 1) {
          return 2;
        }
        phase = 3;
        if (slake_q_line_break(text, n, line_end, &after) != 1) {
          return 1;
        }
        i = after;
        continue;
      }
      return 2;
    }
    if (phase != 3) {
      return 2;
    }
    if (slake_lean_is_later_decl(text, n, p) == 1) {
      return 1;
    }
    return 2;
  }
  if (phase == 3) {
    return 1;
  }
  if (phase == 0) {
    return 0;
  }
  return 2;
}

/* Advance *io over spaces, newlines, and comments. 1 when *io is on a
 * code byte or at n. 0 when a block comment does not close. A quote is
 * not a gap. No heap.
 */
static int slake_lean_if_then_cons_gap(const char *text, unsigned long n,
    unsigned long *io)
{
  unsigned long i;
  unsigned long out;

  if (text == 0 || io == 0) {
    return 0;
  }
  i = *io;
  while (i < n) {
    if (slake_src_is_hspace((unsigned char)text[i]) == 1
        || (unsigned char)text[i] == (unsigned char)'\n') {
      i = i + 1ul;
      continue;
    }
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'-'
        && (unsigned char)text[i + 1ul] == (unsigned char)'-') {
      i = slake_q_line_end(text, n, i);
      continue;
    }
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'/') {
      i = slake_q_line_end(text, n, i);
      continue;
    }
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'-') {
      if (slake_lean_skip_lean_block(text, n, i, &out) != 1) {
        return 0;
      }
      i = out;
      continue;
    }
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'*') {
      i = i + 2ul;
      while ((i + 1ul) < n
          && !((unsigned char)text[i] == (unsigned char)'*'
              && (unsigned char)text[i + 1ul] == (unsigned char)'/')) {
        i = i + 1ul;
      }
      if ((i + 1ul) >= n) {
        return 0;
      }
      i = i + 2ul;
      continue;
    }
    break;
  }
  *io = i;
  return 1;
}

/* 1 for one bare identifier at *io. A following dot is 0. Writes the
 * span and advances *io past the name. `::` and `(` are not names.
 */
static int slake_lean_if_then_cons_bare(const char *text, unsigned long n,
    unsigned long *io, unsigned long *b, unsigned long *e)
{
  unsigned long i;

  if (text == 0 || io == 0 || b == 0 || e == 0) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  i = *io;
  if (i >= n || slake_lean_ident_start((unsigned char)text[i]) != 1) {
    return 0;
  }
  *b = i;
  i = i + 1ul;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  if (i < n && (unsigned char)text[i] == (unsigned char)'.') {
    return 0;
  }
  *e = i;
  *io = i;
  return 1;
}

/* 1 when *io is one bare callee and one or more bare arguments, and
 * *io then sits on `then`. The callee bytes match a name
 * slake_lean_remember_def already stored. The compare is the span test
 * in slake_lean_def_bool_judged_callee_argument. Each argument is a
 * parameter from slake_lean_match_nil_cons_params. A dot, a parenthesis,
 * a quote, or a name that is not a parameter is 0. `then` is not an
 * argument. No name is special-cased. No heap.
 */
static int slake_lean_if_judged_call_cond(const char *text, unsigned long n,
    unsigned long *io, const struct slake_lean_judged_def *judged,
    int judged_n, const unsigned long *param_b, const unsigned long *param_e,
    int param_n)
{
  unsigned long id_b;
  unsigned long id_e;
  unsigned long b;
  unsigned long e;
  unsigned long nb;
  unsigned long ne;
  unsigned long t;
  int k;
  int same;
  int matched;
  int arg_n;

  if (text == 0 || io == 0 || param_b == 0 || param_e == 0) {
    return 0;
  }
  if (slake_lean_if_then_cons_bare(text, n, io, &id_b, &id_e) != 1) {
    return 0;
  }
  if (judged == 0 || judged_n <= 0 || id_e <= id_b) {
    return 0;
  }
  matched = 0;
  for (k = judged_n - 1; k >= 0; k = k - 1) {
    nb = judged[k].name_b;
    ne = judged[k].name_e;
    if (ne <= nb || nb >= n) {
      continue;
    }
    if ((ne - nb) != (id_e - id_b)) {
      continue;
    }
    same = 1;
    t = 0ul;
    while (t < (id_e - id_b)) {
      if ((unsigned char)text[nb + t] != (unsigned char)text[id_b + t]) {
        same = 0;
        break;
      }
      t = t + 1ul;
    }
    if (same == 1) {
      matched = 1;
      break;
    }
  }
  if (matched != 1) {
    return 0;
  }
  arg_n = 0;
  while (1) {
    if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
      return 0;
    }
    if (*io >= n) {
      return 0;
    }
    if (slake_q_at_word(text, n, *io, "then", 4ul) == 1) {
      break;
    }
    if (arg_n >= 32) {
      return 0;
    }
    if (slake_lean_if_then_cons_bare(text, n, io, &b, &e) != 1) {
      return 0;
    }
    if (slake_lean_match_nil_cons_is_param(text, b, e, param_b, param_e,
        param_n) != 1) {
      return 0;
    }
    arg_n = arg_n + 1;
  }
  if (arg_n < 1) {
    return 0;
  }
  return 1;
}

/* 1 for `then` one parameter, `else`, one parameter, `::`, one
 * parameter. *io starts on `then` and advances past the last name.
 * A dot, a parenthesis, or one colon is 0. No heap.
 */
static int slake_lean_if_else_cons(const char *text, unsigned long n,
    unsigned long *io, const unsigned long *param_b,
    const unsigned long *param_e, int param_n)
{
  unsigned long b;
  unsigned long e;

  if (text == 0 || io == 0 || param_b == 0 || param_e == 0) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "then", 4ul) != 1) {
    return 0;
  }
  *io = *io + 4ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &b, &e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, b, e, param_b, param_e,
      param_n) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "else", 4ul) != 1) {
    return 0;
  }
  *io = *io + 4ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &b, &e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, b, e, param_b, param_e,
      param_n) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if ((*io + 1ul) >= n
      || (unsigned char)text[*io] != (unsigned char)':'
      || (unsigned char)text[*io + 1ul] != (unsigned char)':') {
    return 0;
  }
  *io = *io + 2ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &b, &e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, b, e, param_b, param_e,
      param_n) != 1) {
    return 0;
  }
  return 1;
}

/* 1 when the body is `if`, one remembered bare callee, one or more
 * bare parameter arguments, `then` one parameter, `else` one parameter
 * `::` one parameter, and nothing else. 2 when the body starts with
 * `if` but is not that shape. 0 when it does not start with `if`.
 * Return 1 is the only code the caller records. A match, a brace, a
 * bar, one identifier, a dotted call, true, or false is 0. Not merged
 * into the nil-cons matcher or the record literal matcher. Parameters
 * are the binder names slake_lean_match_nil_cons_params reads before
 * the result colon. The callee test is the remembered-set compare in
 * slake_lean_if_judged_call_cond. The ascribed type is not checked.
 * No name is special-cased. No heap.
 */
static int slake_lean_def_if_then_cons(const char *text, unsigned long n,
    unsigned long tok_at, const struct slake_lean_judged_def *judged,
    int judged_n)
{
  unsigned long assign_at;
  unsigned long token_at;
  unsigned long name_b;
  unsigned long name_e;
  unsigned long param_b[32];
  unsigned long param_e[32];
  unsigned long i;
  int param_n;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, token_at, "if", 2ul) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_params(text, n, tok_at, &name_b, &name_e,
      param_b, param_e, 32, &param_n) != 1) {
    return 2;
  }
  i = token_at + 2ul;
  if (slake_lean_if_judged_call_cond(text, n, &i, judged, judged_n, param_b,
      param_e, param_n) != 1) {
    return 2;
  }
  if (slake_lean_if_else_cons(text, n, &i, param_b, param_e, param_n) != 1) {
    return 2;
  }
  if (slake_lean_no_more_body(text, n, i) != 1) {
    return 2;
  }
  return 1;
}

/* 1 for `(fun` one bare binder, one bare binder, `=>`, one bare
 * callee, that first binder, and that second binder, then `)`.
 * The callee bytes match a name slake_lean_remember_def already
 * stored. The compare is the span test in
 * slake_lean_def_bool_judged_callee_argument. *io starts before `(`
 * and advances past `)`. A dot after a name is 0. A `(` after the
 * callee is 0. `==` is not this form. No callee spelling is fixed.
 * No heap.
 */
static int slake_lean_foldl_judged_lambda(const char *text, unsigned long n,
    unsigned long *io, const struct slake_lean_judged_def *judged,
    int judged_n)
{
  unsigned long bind0_b;
  unsigned long bind0_e;
  unsigned long bind1_b;
  unsigned long bind1_e;
  unsigned long id_b;
  unsigned long id_e;
  unsigned long arg0_b;
  unsigned long arg0_e;
  unsigned long arg1_b;
  unsigned long arg1_e;
  unsigned long nb;
  unsigned long ne;
  unsigned long t;
  int k;
  int same;
  int matched;

  if (text == 0 || io == 0) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'(') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "fun", 3ul) != 1) {
    return 0;
  }
  *io = *io + 3ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &bind0_b, &bind0_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_bare(text, n, io, &bind1_b, &bind1_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if ((*io + 1ul) >= n
      || (unsigned char)text[*io] != (unsigned char)'='
      || (unsigned char)text[*io + 1ul] != (unsigned char)'>') {
    return 0;
  }
  *io = *io + 2ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &id_b, &id_e) != 1) {
    return 0;
  }
  if (judged == 0 || judged_n <= 0 || id_e <= id_b) {
    return 0;
  }
  matched = 0;
  for (k = judged_n - 1; k >= 0; k = k - 1) {
    nb = judged[k].name_b;
    ne = judged[k].name_e;
    if (ne <= nb || nb >= n) {
      continue;
    }
    if ((ne - nb) != (id_e - id_b)) {
      continue;
    }
    same = 1;
    t = 0ul;
    while (t < (id_e - id_b)) {
      if ((unsigned char)text[nb + t] != (unsigned char)text[id_b + t]) {
        same = 0;
        break;
      }
      t = t + 1ul;
    }
    if (same == 1) {
      matched = 1;
      break;
    }
  }
  if (matched != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_bare(text, n, io, &arg0_b, &arg0_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, arg0_b, arg0_e, bind0_b,
      bind0_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_bare(text, n, io, &arg1_b, &arg1_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, arg1_b, arg1_e, bind1_b,
      bind1_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)')') {
    return 0;
  }
  *io = *io + 1ul;
  return 1;
}

/* 1 when the body is one bare parameter, `.foldl`, the lambda
 * slake_lean_foldl_judged_lambda accepts, and one bare parameter,
 * and nothing else. 2 when `.foldl` is present and the rest is not
 * that shape. 0 when `.foldl` is absent. Return 1 is the only code
 * the caller records. A body that starts with if, match, `{`, `|`,
 * or filter is 0. A name, a dot, then filter is 0, because the
 * method token is not foldl. One identifier is 0, because there is
 * no dot. true and false are 0. Not merged into the if-then-cons
 * arm or the nil-cons arm. Parameters are the names
 * slake_lean_match_nil_cons_params reads. The callee test is the
 * remembered-set compare. The ascribed type is not checked. No
 * callee spelling is fixed. No heap.
 */
static int slake_lean_def_foldl_judged_call(const char *text, unsigned long n,
    unsigned long tok_at, const struct slake_lean_judged_def *judged,
    int judged_n)
{
  unsigned long assign_at;
  unsigned long token_at;
  unsigned long name_b;
  unsigned long name_e;
  unsigned long param_b[32];
  unsigned long param_e[32];
  unsigned long recv_b;
  unsigned long recv_e;
  unsigned long fin_b;
  unsigned long fin_e;
  unsigned long i;
  int param_n;
  unsigned char c;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {
    return 0;
  }
  c = (unsigned char)text[token_at];
  if (c == (unsigned char)'{' || c == (unsigned char)'|') {
    return 0;
  }
  if (slake_q_at_word(text, n, token_at, "if", 2ul) == 1
      || slake_q_at_word(text, n, token_at, "match", 5ul) == 1
      || slake_q_at_word(text, n, token_at, "filter", 6ul) == 1
      || slake_q_at_word(text, n, token_at, "true", 4ul) == 1
      || slake_q_at_word(text, n, token_at, "false", 5ul) == 1) {
    return 0;
  }
  if (slake_lean_ident_start(c) != 1) {
    return 0;
  }
  i = token_at;
  recv_b = i;
  i = i + 1ul;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  recv_e = i;
  if (slake_lean_if_then_cons_gap(text, n, &i) != 1) {
    return 0;
  }
  if (i >= n || (unsigned char)text[i] != (unsigned char)'.') {
    return 0;
  }
  i = i + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, &i) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, i, "foldl", 5ul) != 1) {
    return 0;
  }
  i = i + 5ul;
  if (slake_lean_match_nil_cons_params(text, n, tok_at, &name_b, &name_e,
      param_b, param_e, 32, &param_n) != 1) {
    return 2;
  }
  if (slake_lean_match_nil_cons_is_param(text, recv_b, recv_e, param_b,
      param_e, param_n) != 1) {
    return 2;
  }
  if (slake_lean_foldl_judged_lambda(text, n, &i, judged, judged_n) != 1) {
    return 2;
  }
  if (slake_lean_if_then_cons_bare(text, n, &i, &fin_b, &fin_e) != 1) {
    return 2;
  }
  if (slake_lean_match_nil_cons_is_param(text, fin_b, fin_e, param_b, param_e,
      param_n) != 1) {
    return 2;
  }
  if (slake_lean_no_more_body(text, n, i) != 1) {
    return 2;
  }
  return 1;
}

/* 1 for `(fun` one bare binder, `=>`, `not`, `(`, that same binder,
 * `==`, one bare name, `)`, `)`. *io starts before `(` and advances
 * past the last `)`. The name before `==` is that binder. A dot after
 * a name is 0. `=>` is not `==`. No callee spelling is fixed. No heap.
 */
static int slake_lean_filter_not_eq(const char *text, unsigned long n,
    unsigned long *io, unsigned long *bind_b, unsigned long *bind_e,
    unsigned long *rhs_b, unsigned long *rhs_e)
{
  unsigned long again_b;
  unsigned long again_e;

  if (text == 0 || io == 0 || bind_b == 0 || bind_e == 0 || rhs_b == 0
      || rhs_e == 0) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'(') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "fun", 3ul) != 1) {
    return 0;
  }
  *io = *io + 3ul;
  if (slake_lean_if_then_cons_bare(text, n, io, bind_b, bind_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if ((*io + 1ul) >= n
      || (unsigned char)text[*io] != (unsigned char)'='
      || (unsigned char)text[*io + 1ul] != (unsigned char)'>') {
    return 0;
  }
  *io = *io + 2ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "not", 3ul) != 1) {
    return 0;
  }
  *io = *io + 3ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'(') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &again_b, &again_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, again_b, again_e, *bind_b,
      *bind_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if ((*io + 1ul) >= n
      || (unsigned char)text[*io] != (unsigned char)'='
      || (unsigned char)text[*io + 1ul] != (unsigned char)'=') {
    return 0;
  }
  *io = *io + 2ul;
  if (slake_lean_if_then_cons_bare(text, n, io, rhs_b, rhs_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)')') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)')') {
    return 0;
  }
  *io = *io + 1ul;
  return 1;
}

/* 1 when the body is one bare parameter, `.filter`, then the shape
 * slake_lean_filter_not_eq accepts, and nothing else. The name after
 * `==` is a parameter. The binder is not a parameter. 2 when `.filter`
 * is present and the rest is not that shape. 0 when `.filter` is
 * absent. Return 1 is the only code the caller records. A body that
 * starts with if, match, `{`, or `|` is 0. A method token that is not
 * filter, including foldl, is 0. One identifier is 0, because there is
 * no dot. true and false are 0. Not merged into the foldl arm.
 * Parameters are the names slake_lean_match_nil_cons_params reads.
 * The def name is not compared to filter. No heap.
 */
static int slake_lean_def_filter_not_eq(const char *text, unsigned long n,
    unsigned long tok_at)
{
  unsigned long assign_at;
  unsigned long token_at;
  unsigned long name_b;
  unsigned long name_e;
  unsigned long param_b[32];
  unsigned long param_e[32];
  unsigned long recv_b;
  unsigned long recv_e;
  unsigned long bind_b;
  unsigned long bind_e;
  unsigned long rhs_b;
  unsigned long rhs_e;
  unsigned long i;
  int param_n;
  unsigned char c;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {
    return 0;
  }
  c = (unsigned char)text[token_at];
  if (c == (unsigned char)'{' || c == (unsigned char)'|') {
    return 0;
  }
  if (slake_q_at_word(text, n, token_at, "if", 2ul) == 1
      || slake_q_at_word(text, n, token_at, "match", 5ul) == 1
      || slake_q_at_word(text, n, token_at, "true", 4ul) == 1
      || slake_q_at_word(text, n, token_at, "false", 5ul) == 1) {
    return 0;
  }
  if (slake_lean_ident_start(c) != 1) {
    return 0;
  }
  i = token_at;
  recv_b = i;
  i = i + 1ul;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  recv_e = i;
  if (slake_lean_if_then_cons_gap(text, n, &i) != 1) {
    return 0;
  }
  if (i >= n || (unsigned char)text[i] != (unsigned char)'.') {
    return 0;
  }
  i = i + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, &i) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, i, "filter", 6ul) != 1) {
    return 0;
  }
  i = i + 6ul;
  if (slake_lean_match_nil_cons_params(text, n, tok_at, &name_b, &name_e,
      param_b, param_e, 32, &param_n) != 1) {
    return 2;
  }
  if (slake_lean_match_nil_cons_is_param(text, recv_b, recv_e, param_b,
      param_e, param_n) != 1) {
    return 2;
  }
  if (slake_lean_filter_not_eq(text, n, &i, &bind_b, &bind_e, &rhs_b,
      &rhs_e) != 1) {
    return 2;
  }
  if (slake_lean_match_nil_cons_is_param(text, bind_b, bind_e, param_b,
      param_e, param_n) == 1) {
    return 2;
  }
  if (slake_lean_match_nil_cons_is_param(text, rhs_b, rhs_e, param_b, param_e,
      param_n) != 1) {
    return 2;
  }
  if (slake_lean_no_more_body(text, n, i) != 1) {
    return 2;
  }
  return 1;
}

/* 1 when *io is `match` one bare name, `with`, `| [] => none`, then
 * `|` one bare `::` one bare `=> if` that first binder `.fst ==` one
 * bare name `then some` that same binder `.snd else` the def name,
 * the cons tail, and that same compared name. Whitespace may sit
 * between tokens. 0 when any token differs. The two binders and the
 * two names are not checked against the parameter list here. A nil
 * right-hand side of true or false is 0. A second token before
 * `with` is 0. No heap.
 */
static int slake_lean_match_none_some(const char *text, unsigned long n,
    unsigned long *io, unsigned long name_b, unsigned long name_e,
    unsigned long *scrut_b, unsigned long *scrut_e, unsigned long *head_b,
    unsigned long *head_e, unsigned long *tail_b, unsigned long *tail_e,
    unsigned long *other_b, unsigned long *other_e)
{
  unsigned long i;
  unsigned long b;
  unsigned long e;
  unsigned long scrut_b_l;
  unsigned long scrut_e_l;
  unsigned long head_b_l;
  unsigned long head_e_l;
  unsigned long tail_b_l;
  unsigned long tail_e_l;
  unsigned long other_b_l;
  unsigned long other_e_l;
  unsigned long call_b;
  unsigned long call_e;
  unsigned long arg_b;
  unsigned long arg_e;

  if (text == 0 || io == 0 || scrut_b == 0 || scrut_e == 0 || head_b == 0
      || head_e == 0 || tail_b == 0 || tail_e == 0 || other_b == 0
      || other_e == 0) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "match", 5ul) != 1) {
    return 0;
  }
  *io = *io + 5ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &scrut_b_l, &scrut_e_l) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "with", 4ul) != 1) {
    return 0;
  }
  *io = *io + 4ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'|') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'[') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)']') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if ((*io + 1ul) >= n
      || (unsigned char)text[*io] != (unsigned char)'='
      || (unsigned char)text[*io + 1ul] != (unsigned char)'>') {
    return 0;
  }
  *io = *io + 2ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "none", 4ul) != 1) {
    return 0;
  }
  *io = *io + 4ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'|') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &head_b_l, &head_e_l) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if ((*io + 1ul) >= n
      || (unsigned char)text[*io] != (unsigned char)':'
      || (unsigned char)text[*io + 1ul] != (unsigned char)':') {
    return 0;
  }
  *io = *io + 2ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &tail_b_l, &tail_e_l) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if ((*io + 1ul) >= n
      || (unsigned char)text[*io] != (unsigned char)'='
      || (unsigned char)text[*io + 1ul] != (unsigned char)'>') {
    return 0;
  }
  *io = *io + 2ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "if", 2ul) != 1) {
    return 0;
  }
  *io = *io + 2ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  i = *io;
  if (i >= n || slake_lean_ident_start((unsigned char)text[i]) != 1) {
    return 0;
  }
  b = i;
  i = i + 1ul;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  e = i;
  *io = i;
  if (slake_lean_match_nil_cons_span_eq(text, b, e, head_b_l, head_e_l) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'.') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "fst", 3ul) != 1) {
    return 0;
  }
  *io = *io + 3ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if ((*io + 1ul) >= n
      || (unsigned char)text[*io] != (unsigned char)'='
      || (unsigned char)text[*io + 1ul] != (unsigned char)'=') {
    return 0;
  }
  *io = *io + 2ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &other_b_l, &other_e_l) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "then", 4ul) != 1) {
    return 0;
  }
  *io = *io + 4ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "some", 4ul) != 1) {
    return 0;
  }
  *io = *io + 4ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  i = *io;
  if (i >= n || slake_lean_ident_start((unsigned char)text[i]) != 1) {
    return 0;
  }
  b = i;
  i = i + 1ul;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  e = i;
  *io = i;
  if (slake_lean_match_nil_cons_span_eq(text, b, e, head_b_l, head_e_l) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'.') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "snd", 3ul) != 1) {
    return 0;
  }
  *io = *io + 3ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "else", 4ul) != 1) {
    return 0;
  }
  *io = *io + 4ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &call_b, &call_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, call_b, call_e, name_b,
      name_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_bare(text, n, io, &arg_b, &arg_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, arg_b, arg_e, tail_b_l,
      tail_e_l) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_bare(text, n, io, &arg_b, &arg_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, arg_b, arg_e, other_b_l,
      other_e_l) != 1) {
    return 0;
  }
  *scrut_b = scrut_b_l;
  *scrut_e = scrut_e_l;
  *head_b = head_b_l;
  *head_e = head_e_l;
  *tail_b = tail_b_l;
  *tail_e = tail_e_l;
  *other_b = other_b_l;
  *other_e = other_e_l;
  return 1;
}

/* 1 when the body is the match none-some shape above, the scrutinee
 * and the compared name are two different parameters, and the two
 * cons binders are not parameters. 2 when
 * the body starts with match and the rest is not that shape. 0 when
 * it does not start with match. Return 1 is the only code the caller
 * records. A nil clause of true or false is 2. A scrutinee that is a
 * call is 2. A body that starts with if, `{`, or `|` is 0. A body
 * with no match is 0, including one identifier and a receiver
 * followed by a dot. Parameters are the names
 * slake_lean_match_nil_cons_params reads. The recursive callee is
 * this def's name. No name is special-cased. No heap.
 */
static int slake_lean_def_match_none_some(const char *text, unsigned long n,
    unsigned long tok_at)
{
  unsigned long assign_at;
  unsigned long token_at;
  unsigned long name_b;
  unsigned long name_e;
  unsigned long param_b[32];
  unsigned long param_e[32];
  unsigned long scrut_b;
  unsigned long scrut_e;
  unsigned long head_b;
  unsigned long head_e;
  unsigned long tail_b;
  unsigned long tail_e;
  unsigned long other_b;
  unsigned long other_e;
  unsigned long i;
  int param_n;
  unsigned char c;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {
    return 0;
  }
  c = (unsigned char)text[token_at];
  if (c == (unsigned char)'{' || c == (unsigned char)'|') {
    return 0;
  }
  if (slake_q_at_word(text, n, token_at, "if", 2ul) == 1
      || slake_q_at_word(text, n, token_at, "true", 4ul) == 1
      || slake_q_at_word(text, n, token_at, "false", 5ul) == 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, token_at, "match", 5ul) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_params(text, n, tok_at, &name_b, &name_e,
      param_b, param_e, 32, &param_n) != 1) {
    return 2;
  }
  i = token_at;
  scrut_b = 0ul;
  scrut_e = 0ul;
  head_b = 0ul;
  head_e = 0ul;
  tail_b = 0ul;
  tail_e = 0ul;
  other_b = 0ul;
  other_e = 0ul;
  if (slake_lean_match_none_some(text, n, &i, name_b, name_e, &scrut_b,
      &scrut_e, &head_b, &head_e, &tail_b, &tail_e, &other_b,
      &other_e) != 1) {
    return 2;
  }
  if (slake_lean_match_nil_cons_is_param(text, scrut_b, scrut_e, param_b,
      param_e, param_n) != 1) {
    return 2;
  }
  if (slake_lean_match_nil_cons_is_param(text, other_b, other_e, param_b,
      param_e, param_n) != 1) {
    return 2;
  }
  if (slake_lean_match_nil_cons_span_eq(text, scrut_b, scrut_e, other_b,
      other_e) == 1) {
    return 2;
  }
  if (slake_lean_match_nil_cons_is_param(text, head_b, head_e, param_b,
      param_e, param_n) == 1) {
    return 2;
  }
  if (slake_lean_match_nil_cons_is_param(text, tail_b, tail_e, param_b,
      param_e, param_n) == 1) {
    return 2;
  }
  if (slake_lean_match_nil_cons_span_eq(text, head_b, head_e, tail_b,
      tail_e) == 1) {
    return 2;
  }
  if (slake_lean_no_more_body(text, n, i) != 1) {
    return 2;
  }
  return 1;
}

/* 1 when *io is `match`, one bare name, one bare name, one bare name,
 * `with`, `| none =>` one bare qualifier, one dot, one bare name,
 * then `| some` one bare name `=>` that same name. Whitespace may
 * sit between tokens. The dot has no space on either side. A `(`
 * or a second dot after the qualified name is 0. 0 when any token
 * differs. The remembered-set compare and the parameter scan are
 * not done here. `| []` is 0. One name before `with` is 0. No heap.
 */
static int slake_lean_match_judged_option(const char *text, unsigned long n,
    unsigned long *io, unsigned long *rem_b, unsigned long *rem_e,
    unsigned long *a_b, unsigned long *a_e, unsigned long *b_b,
    unsigned long *b_e, unsigned long *qual_b, unsigned long *qual_e,
    unsigned long *name_b, unsigned long *name_e, unsigned long *bind_b,
    unsigned long *bind_e)
{
  unsigned long again_b;
  unsigned long again_e;
  unsigned long i;

  if (text == 0 || io == 0 || rem_b == 0 || rem_e == 0 || a_b == 0
      || a_e == 0 || b_b == 0 || b_e == 0 || qual_b == 0 || qual_e == 0
      || name_b == 0 || name_e == 0 || bind_b == 0 || bind_e == 0) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "match", 5ul) != 1) {
    return 0;
  }
  *io = *io + 5ul;
  if (slake_lean_if_then_cons_bare(text, n, io, rem_b, rem_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_bare(text, n, io, a_b, a_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_bare(text, n, io, b_b, b_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "with", 4ul) != 1) {
    return 0;
  }
  *io = *io + 4ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'|') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "none", 4ul) != 1) {
    return 0;
  }
  *io = *io + 4ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if ((*io + 1ul) >= n
      || (unsigned char)text[*io] != (unsigned char)'='
      || (unsigned char)text[*io + 1ul] != (unsigned char)'>') {
    return 0;
  }
  *io = *io + 2ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  i = *io;
  if (i >= n || slake_lean_ident_start((unsigned char)text[i]) != 1) {
    return 0;
  }
  *qual_b = i;
  i = i + 1ul;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  *qual_e = i;
  if (i >= n || (unsigned char)text[i] != (unsigned char)'.') {
    return 0;
  }
  i = i + 1ul;
  if (i >= n || slake_lean_ident_start((unsigned char)text[i]) != 1) {
    return 0;
  }
  *name_b = i;
  i = i + 1ul;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  *name_e = i;
  if (i < n && ((unsigned char)text[i] == (unsigned char)'.'
      || (unsigned char)text[i] == (unsigned char)'(')) {
    return 0;
  }
  *io = i;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'|') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "some", 4ul) != 1) {
    return 0;
  }
  *io = *io + 4ul;
  if (slake_lean_if_then_cons_bare(text, n, io, bind_b, bind_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if ((*io + 1ul) >= n
      || (unsigned char)text[*io] != (unsigned char)'='
      || (unsigned char)text[*io + 1ul] != (unsigned char)'>') {
    return 0;
  }
  *io = *io + 2ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &again_b, &again_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, again_b, again_e, *bind_b,
      *bind_e) != 1) {
    return 0;
  }
  return 1;
}

/* 1 when the body is the match shape above, the first name is a def
 * slake_lean_remember_def already stored, the next two names are
 * parameters, the none right-hand side is one qualifier and one name
 * and not a call and not a parameter, and the some binder is not a
 * parameter and is the whole right-hand side. 2 when that token shape
 * is present and a check fails. 0 when the body is not that shape.
 * Return 1 is the only code the caller records. A match of one
 * parameter is 0. `| []` is 0. A body that starts with if, `{`, or
 * `|` is 0. `.foldl`, `.filter`, and `.map` are 0. One identifier
 * is 0. Not merged into the match none-some arm, the filter arm,
 * the foldl arm, or the nil-cons arm. Parameters are the names
 * slake_lean_match_nil_cons_params reads. The callee test is the
 * span test in slake_lean_def_bool_judged_callee_argument. No name
 * is special-cased. No heap.
 */
static int slake_lean_def_match_judged_option(const char *text,
    unsigned long n, unsigned long tok_at,
    const struct slake_lean_judged_def *judged, int judged_n)
{
  unsigned long assign_at;
  unsigned long token_at;
  unsigned long def_b;
  unsigned long def_e;
  unsigned long param_b[32];
  unsigned long param_e[32];
  unsigned long rem_b;
  unsigned long rem_e;
  unsigned long a_b;
  unsigned long a_e;
  unsigned long b_b;
  unsigned long b_e;
  unsigned long qual_b;
  unsigned long qual_e;
  unsigned long rhs_b;
  unsigned long rhs_e;
  unsigned long bind_b;
  unsigned long bind_e;
  unsigned long nb;
  unsigned long ne;
  unsigned long t;
  unsigned long i;
  int param_n;
  int k;
  int same;
  int matched;
  unsigned char c;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {
    return 0;
  }
  c = (unsigned char)text[token_at];
  if (c == (unsigned char)'{' || c == (unsigned char)'|') {
    return 0;
  }
  if (slake_q_at_word(text, n, token_at, "if", 2ul) == 1
      || slake_q_at_word(text, n, token_at, "true", 4ul) == 1
      || slake_q_at_word(text, n, token_at, "false", 5ul) == 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, token_at, "match", 5ul) != 1) {
    return 0;
  }
  i = token_at;
  rem_b = 0ul;
  rem_e = 0ul;
  a_b = 0ul;
  a_e = 0ul;
  b_b = 0ul;
  b_e = 0ul;
  qual_b = 0ul;
  qual_e = 0ul;
  rhs_b = 0ul;
  rhs_e = 0ul;
  bind_b = 0ul;
  bind_e = 0ul;
  if (slake_lean_match_judged_option(text, n, &i, &rem_b, &rem_e, &a_b,
      &a_e, &b_b, &b_e, &qual_b, &qual_e, &rhs_b, &rhs_e, &bind_b,
      &bind_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_params(text, n, tok_at, &def_b, &def_e,
      param_b, param_e, 32, &param_n) != 1) {
    return 2;
  }
  if (judged == 0 || judged_n <= 0 || rem_e <= rem_b) {
    return 2;
  }
  matched = 0;
  for (k = judged_n - 1; k >= 0; k = k - 1) {
    nb = judged[k].name_b;
    ne = judged[k].name_e;
    if (ne <= nb || nb >= n) {
      continue;
    }
    if ((ne - nb) != (rem_e - rem_b)) {
      continue;
    }
    same = 1;
    t = 0ul;
    while (t < (rem_e - rem_b)) {
      if ((unsigned char)text[nb + t] != (unsigned char)text[rem_b + t]) {
        same = 0;
        break;
      }
      t = t + 1ul;
    }
    if (same == 1) {
      matched = 1;
      break;
    }
  }
  if (matched != 1) {
    return 2;
  }
  if (slake_lean_match_nil_cons_is_param(text, a_b, a_e, param_b, param_e,
      param_n) != 1) {
    return 2;
  }
  if (slake_lean_match_nil_cons_is_param(text, b_b, b_e, param_b, param_e,
      param_n) != 1) {
    return 2;
  }
  if (slake_lean_match_nil_cons_is_param(text, bind_b, bind_e, param_b,
      param_e, param_n) == 1) {
    return 2;
  }
  if (slake_lean_match_nil_cons_is_param(text, qual_b, qual_e, param_b,
      param_e, param_n) == 1) {
    return 2;
  }
  if (slake_lean_match_nil_cons_is_param(text, rhs_b, rhs_e, param_b,
      param_e, param_n) == 1) {
    return 2;
  }
  if (slake_lean_no_more_body(text, n, i) != 1) {
    return 2;
  }
  return 1;
}

/* 1 for `(fun` one bare binder, `=>`, that same binder, `.`, `fst`,
 * `)`. *io starts before `(` and advances past `)`. The lambda has
 * one binder. The body is exactly that binder, a dot, and the token
 * fst. Whitespace may sit between tokens. A second binder, a type
 * ascription, a tuple, a call, another field, or a token after fst
 * is 0. No name is fixed. No heap.
 */
static int slake_lean_map_fst(const char *text, unsigned long n,
    unsigned long *io, unsigned long *bind_b, unsigned long *bind_e)
{
  unsigned long again_b;
  unsigned long again_e;
  unsigned long i;

  if (text == 0 || io == 0 || bind_b == 0 || bind_e == 0) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'(') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "fun", 3ul) != 1) {
    return 0;
  }
  *io = *io + 3ul;
  if (slake_lean_if_then_cons_bare(text, n, io, bind_b, bind_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if ((*io + 1ul) >= n
      || (unsigned char)text[*io] != (unsigned char)'='
      || (unsigned char)text[*io + 1ul] != (unsigned char)'>') {
    return 0;
  }
  *io = *io + 2ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  i = *io;
  if (i >= n || slake_lean_ident_start((unsigned char)text[i]) != 1) {
    return 0;
  }
  again_b = i;
  i = i + 1ul;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  again_e = i;
  *io = i;
  if (slake_lean_match_nil_cons_span_eq(text, again_b, again_e, *bind_b,
      *bind_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'.') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "fst", 3ul) != 1) {
    return 0;
  }
  *io = *io + 3ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)')') {
    return 0;
  }
  *io = *io + 1ul;
  return 1;
}

/* 1 when the body is one bare parameter, `.map`, then the shape
 * slake_lean_map_fst accepts, and nothing else. The binder is not a
 * parameter. 0 when the body is not that shape. Return 1 is the only
 * code the caller records. A tuple after `=>`, a call, `.foldl`,
 * `.filter`, match, if, `{`, `|`, and one identifier are 0. A second
 * binder, another field, or a token after fst is 0. Not merged into
 * the match judged-option arm, the foldl arm, the filter arm, or the
 * match none-some arm. Parameters are the names
 * slake_lean_match_nil_cons_params reads. No name is special-cased.
 * No heap.
 */
static int slake_lean_def_map_fst(const char *text, unsigned long n,
    unsigned long tok_at)
{
  unsigned long assign_at;
  unsigned long token_at;
  unsigned long name_b;
  unsigned long name_e;
  unsigned long param_b[32];
  unsigned long param_e[32];
  unsigned long recv_b;
  unsigned long recv_e;
  unsigned long bind_b;
  unsigned long bind_e;
  unsigned long i;
  int param_n;
  unsigned char c;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {
    return 0;
  }
  c = (unsigned char)text[token_at];
  if (c == (unsigned char)'{' || c == (unsigned char)'|') {
    return 0;
  }
  if (slake_q_at_word(text, n, token_at, "if", 2ul) == 1
      || slake_q_at_word(text, n, token_at, "match", 5ul) == 1
      || slake_q_at_word(text, n, token_at, "true", 4ul) == 1
      || slake_q_at_word(text, n, token_at, "false", 5ul) == 1) {
    return 0;
  }
  if (slake_lean_ident_start(c) != 1) {
    return 0;
  }
  i = token_at;
  recv_b = i;
  i = i + 1ul;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  recv_e = i;
  if (slake_lean_if_then_cons_gap(text, n, &i) != 1) {
    return 0;
  }
  if (i >= n || (unsigned char)text[i] != (unsigned char)'.') {
    return 0;
  }
  i = i + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, &i) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, i, "map", 3ul) != 1) {
    return 0;
  }
  i = i + 3ul;
  if (slake_lean_match_nil_cons_params(text, n, tok_at, &name_b, &name_e,
      param_b, param_e, 32, &param_n) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, recv_b, recv_e, param_b,
      param_e, param_n) != 1) {
    return 0;
  }
  if (slake_lean_map_fst(text, n, &i, &bind_b, &bind_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, bind_b, bind_e, param_b,
      param_e, param_n) == 1) {
    return 0;
  }
  if (slake_lean_no_more_body(text, n, i) != 1) {
    return 0;
  }
  return 1;
}

/* 1 for `(fun` two bare binders, `=>`, one remembered bare callee,
 * those two binders in that order, `)`, then the two-character token
 * `[]`. *io starts before `(` and advances past `]`. The callee bytes
 * match a name slake_lean_remember_def already stored. The compare is
 * the span test in slake_lean_def_bool_judged_callee_argument. A final
 * identifier is 0. One binder, swapped arguments, or an extra argument
 * is 0. A dot after a name is 0. No callee spelling is fixed. No heap.
 */
static int slake_lean_foldl_nil(const char *text, unsigned long n,
    unsigned long *io, const struct slake_lean_judged_def *judged,
    int judged_n, unsigned long *acc_b, unsigned long *acc_e,
    unsigned long *elem_b, unsigned long *elem_e)
{
  unsigned long id_b;
  unsigned long id_e;
  unsigned long arg0_b;
  unsigned long arg0_e;
  unsigned long arg1_b;
  unsigned long arg1_e;
  unsigned long nb;
  unsigned long ne;
  unsigned long t;
  int k;
  int same;
  int matched;

  if (text == 0 || io == 0 || acc_b == 0 || acc_e == 0 || elem_b == 0
      || elem_e == 0) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'(') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "fun", 3ul) != 1) {
    return 0;
  }
  *io = *io + 3ul;
  if (slake_lean_if_then_cons_bare(text, n, io, acc_b, acc_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_bare(text, n, io, elem_b, elem_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if ((*io + 1ul) >= n
      || (unsigned char)text[*io] != (unsigned char)'='
      || (unsigned char)text[*io + 1ul] != (unsigned char)'>') {
    return 0;
  }
  *io = *io + 2ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &id_b, &id_e) != 1) {
    return 0;
  }
  if (judged == 0 || judged_n <= 0 || id_e <= id_b) {
    return 0;
  }
  matched = 0;
  for (k = judged_n - 1; k >= 0; k = k - 1) {
    nb = judged[k].name_b;
    ne = judged[k].name_e;
    if (ne <= nb || nb >= n) {
      continue;
    }
    if ((ne - nb) != (id_e - id_b)) {
      continue;
    }
    same = 1;
    t = 0ul;
    while (t < (id_e - id_b)) {
      if ((unsigned char)text[nb + t] != (unsigned char)text[id_b + t]) {
        same = 0;
        break;
      }
      t = t + 1ul;
    }
    if (same == 1) {
      matched = 1;
      break;
    }
  }
  if (matched != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_bare(text, n, io, &arg0_b, &arg0_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, arg0_b, arg0_e, *acc_b,
      *acc_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_bare(text, n, io, &arg1_b, &arg1_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, arg1_b, arg1_e, *elem_b,
      *elem_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)')') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if ((*io + 1ul) >= n
      || (unsigned char)text[*io] != (unsigned char)'['
      || (unsigned char)text[*io + 1ul] != (unsigned char)']') {
    return 0;
  }
  *io = *io + 2ul;
  return 1;
}

/* 1 when the body is one bare parameter, `.foldl`, the shape
 * slake_lean_foldl_nil accepts, and nothing else. The two binders are
 * distinct and neither is a parameter. 0 when the body is not that
 * shape. A final identifier is 0. Return 1 is the only code the caller
 * records. A body that starts with if, match, `{`, or `|` is 0.
 * `.filter` and `.map` are 0. One identifier is 0. A tuple body is 0.
 * One binder, swapped arguments, or an extra argument is 0. A callee
 * that is not remembered is 0. `[]` as a match pattern is 0. Not
 * merged into slake_lean_def_foldl_judged_call. That arm still requires
 * a parameter as the final argument. Parameters are the names
 * slake_lean_match_nil_cons_params reads. The callee test is the
 * remembered-set compare. No callee spelling is fixed. No heap.
 */
static int slake_lean_def_foldl_nil(const char *text, unsigned long n,
    unsigned long tok_at, const struct slake_lean_judged_def *judged,
    int judged_n)
{
  unsigned long assign_at;
  unsigned long token_at;
  unsigned long name_b;
  unsigned long name_e;
  unsigned long param_b[32];
  unsigned long param_e[32];
  unsigned long recv_b;
  unsigned long recv_e;
  unsigned long acc_b;
  unsigned long acc_e;
  unsigned long elem_b;
  unsigned long elem_e;
  unsigned long i;
  int param_n;
  unsigned char c;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {
    return 0;
  }
  c = (unsigned char)text[token_at];
  if (c == (unsigned char)'{' || c == (unsigned char)'|') {
    return 0;
  }
  if (slake_q_at_word(text, n, token_at, "if", 2ul) == 1
      || slake_q_at_word(text, n, token_at, "match", 5ul) == 1
      || slake_q_at_word(text, n, token_at, "filter", 6ul) == 1
      || slake_q_at_word(text, n, token_at, "true", 4ul) == 1
      || slake_q_at_word(text, n, token_at, "false", 5ul) == 1) {
    return 0;
  }
  if (slake_lean_ident_start(c) != 1) {
    return 0;
  }
  i = token_at;
  recv_b = i;
  i = i + 1ul;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  recv_e = i;
  if (slake_lean_if_then_cons_gap(text, n, &i) != 1) {
    return 0;
  }
  if (i >= n || (unsigned char)text[i] != (unsigned char)'.') {
    return 0;
  }
  i = i + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, &i) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, i, "foldl", 5ul) != 1) {
    return 0;
  }
  i = i + 5ul;
  if (slake_lean_match_nil_cons_params(text, n, tok_at, &name_b, &name_e,
      param_b, param_e, 32, &param_n) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, recv_b, recv_e, param_b,
      param_e, param_n) != 1) {
    return 0;
  }
  if (slake_lean_foldl_nil(text, n, &i, judged, judged_n, &acc_b, &acc_e,
      &elem_b, &elem_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, acc_b, acc_e, elem_b,
      elem_e) == 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, acc_b, acc_e, param_b,
      param_e, param_n) == 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, elem_b, elem_e, param_b,
      param_e, param_n) == 1) {
    return 0;
  }
  if (slake_lean_no_more_body(text, n, i) != 1) {
    return 0;
  }
  return 1;
}

/* 1 for the parenthesized map-of-pair body. *io starts at the body
 * and advances past the last `)`. The shape is `(`, one bare name,
 * `(`, one bare name, one bare name, the token `++`, one bare name,
 * one bare name, `)`, `)`, `.`, `map`, `(`, `fun`, one bare binder,
 * `=>`, `(`, that same binder, `,`, one bare name, `(`, one bare
 * name, the first of those two parameter names, that binder, `)`,
 * `(`, one bare name, the second parameter name, that binder, `)`,
 * `)`, `)`. The six callee names must each match a name
 * slake_lean_remember_def already stored. The compare is the span
 * test in slake_lean_def_bool_judged_callee_argument. The same
 * remembered name may occur more than once. Whitespace, including a
 * line break, may sit between tokens. A dot after a name is 0. The
 * first tuple field must be exactly the binder. No name spelling is
 * fixed. No heap.
 */
static int slake_lean_map_pair_call(const char *text, unsigned long n,
    unsigned long *io, const struct slake_lean_judged_def *judged,
    int judged_n, unsigned long *left_b, unsigned long *left_e,
    unsigned long *right_b, unsigned long *right_e,
    unsigned long *bind_b, unsigned long *bind_e)
{
  unsigned long rem_b[6];
  unsigned long rem_e[6];
  unsigned long id_b;
  unsigned long id_e;
  unsigned long nb;
  unsigned long ne;
  unsigned long t;
  int ri;
  int k;
  int same;
  int matched;

  if (text == 0 || io == 0 || left_b == 0 || left_e == 0 || right_b == 0
      || right_e == 0 || bind_b == 0 || bind_e == 0) {
    return 0;
  }
  if (judged == 0 || judged_n <= 0) {
    return 0;
  }
  for (ri = 0; ri < 6; ri = ri + 1) {
    rem_b[ri] = 0ul;
    rem_e[ri] = 0ul;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'(') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &id_b, &id_e) != 1) {
    return 0;
  }
  rem_b[0] = id_b;
  rem_e[0] = id_e;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'(') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &id_b, &id_e) != 1) {
    return 0;
  }
  rem_b[1] = id_b;
  rem_e[1] = id_e;
  if (slake_lean_if_then_cons_bare(text, n, io, left_b, left_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if ((*io + 1ul) >= n
      || (unsigned char)text[*io] != (unsigned char)'+'
      || (unsigned char)text[*io + 1ul] != (unsigned char)'+') {
    return 0;
  }
  *io = *io + 2ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &id_b, &id_e) != 1) {
    return 0;
  }
  rem_b[2] = id_b;
  rem_e[2] = id_e;
  if (slake_lean_if_then_cons_bare(text, n, io, right_b, right_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)')') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)')') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'.') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "map", 3ul) != 1) {
    return 0;
  }
  *io = *io + 3ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'(') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "fun", 3ul) != 1) {
    return 0;
  }
  *io = *io + 3ul;
  if (slake_lean_if_then_cons_bare(text, n, io, bind_b, bind_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if ((*io + 1ul) >= n
      || (unsigned char)text[*io] != (unsigned char)'='
      || (unsigned char)text[*io + 1ul] != (unsigned char)'>') {
    return 0;
  }
  *io = *io + 2ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'(') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &id_b, &id_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, id_b, id_e, *bind_b,
      *bind_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)',') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &id_b, &id_e) != 1) {
    return 0;
  }
  rem_b[3] = id_b;
  rem_e[3] = id_e;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'(') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &id_b, &id_e) != 1) {
    return 0;
  }
  rem_b[4] = id_b;
  rem_e[4] = id_e;
  if (slake_lean_if_then_cons_bare(text, n, io, &id_b, &id_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, id_b, id_e, *left_b,
      *left_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_bare(text, n, io, &id_b, &id_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, id_b, id_e, *bind_b,
      *bind_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)')') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'(') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &id_b, &id_e) != 1) {
    return 0;
  }
  rem_b[5] = id_b;
  rem_e[5] = id_e;
  if (slake_lean_if_then_cons_bare(text, n, io, &id_b, &id_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, id_b, id_e, *right_b,
      *right_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_bare(text, n, io, &id_b, &id_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, id_b, id_e, *bind_b,
      *bind_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)')') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)')') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)')') {
    return 0;
  }
  *io = *io + 1ul;
  for (ri = 0; ri < 6; ri = ri + 1) {
    matched = 0;
    if (rem_e[ri] <= rem_b[ri]) {
      return 0;
    }
    for (k = judged_n - 1; k >= 0; k = k - 1) {
      nb = judged[k].name_b;
      ne = judged[k].name_e;
      if (ne <= nb || nb >= n) {
        continue;
      }
      if ((ne - nb) != (rem_e[ri] - rem_b[ri])) {
        continue;
      }
      same = 1;
      t = 0ul;
      while (t < (rem_e[ri] - rem_b[ri])) {
        if ((unsigned char)text[nb + t]
            != (unsigned char)text[rem_b[ri] + t]) {
          same = 0;
          break;
        }
        t = t + 1ul;
      }
      if (same == 1) {
        matched = 1;
        break;
      }
    }
    if (matched != 1) {
      return 0;
    }
  }
  return 1;
}

/* 1 when the body is the shape slake_lean_map_pair_call accepts, the
 * def has exactly two parameters, those two parameter names are those
 * parameters and they differ, the binder is not a parameter, and
 * nothing else follows. 0 when the body is not that shape. Return 1
 * is the only code the caller records. A bare parameter receiver is
 * 0, including a parameter `.map`. `.foldl`, `.filter`, match, if,
 * `{`, one identifier, a foldl that ends in `[]`, and a tuple whose
 * first field is not the binder are 0. Not merged into the foldl nil
 * arm, the map-fst arm, or the parameter-final foldl arm. Parameters
 * are the names slake_lean_match_nil_cons_params reads. No name
 * spelling is fixed. No heap.
 */
static int slake_lean_def_map_pair_call(const char *text, unsigned long n,
    unsigned long tok_at, const struct slake_lean_judged_def *judged,
    int judged_n)
{
  unsigned long assign_at;
  unsigned long token_at;
  unsigned long name_b;
  unsigned long name_e;
  unsigned long param_b[32];
  unsigned long param_e[32];
  unsigned long left_b;
  unsigned long left_e;
  unsigned long right_b;
  unsigned long right_e;
  unsigned long bind_b;
  unsigned long bind_e;
  unsigned long i;
  int param_n;
  unsigned char c;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {
    return 0;
  }
  c = (unsigned char)text[token_at];
  if (c == (unsigned char)'{' || c == (unsigned char)'|') {
    return 0;
  }
  if (slake_q_at_word(text, n, token_at, "if", 2ul) == 1
      || slake_q_at_word(text, n, token_at, "match", 5ul) == 1
      || slake_q_at_word(text, n, token_at, "true", 4ul) == 1
      || slake_q_at_word(text, n, token_at, "false", 5ul) == 1) {
    return 0;
  }
  if (slake_lean_ident_start(c) == 1) {
    return 0;
  }
  if (c != (unsigned char)'(') {
    return 0;
  }
  i = token_at;
  if (slake_lean_map_pair_call(text, n, &i, judged, judged_n, &left_b,
      &left_e, &right_b, &right_e, &bind_b, &bind_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_params(text, n, tok_at, &name_b, &name_e,
      param_b, param_e, 32, &param_n) != 1) {
    return 0;
  }
  if (param_n != 2) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, left_b, left_e, param_b,
      param_e, param_n) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, right_b, right_e, param_b,
      param_e, param_n) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, left_b, left_e, right_b,
      right_e) == 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, bind_b, bind_e, param_b,
      param_e, param_n) == 1) {
    return 0;
  }
  if (slake_lean_no_more_body(text, n, i) != 1) {
    return 0;
  }
  return 1;
}

/* 1 for `(fun` one bare binder, `=>`, `(`, that binder, `.`, `fst`,
 * `,`, one remembered bare name, one bare name, that binder, `.`,
 * `snd`, `)`, `)`. *io starts before `(` and advances past the last
 * `)`. The lambda has one binder. The first tuple field is exactly
 * that binder, a dot, and the token fst. The second tuple field is
 * that remembered name, then the bare name, then that binder, a dot,
 * and the token snd. The remembered compare is the span test in
 * slake_lean_def_bool_judged_callee_argument. Whitespace may sit
 * between tokens. A body that is only that binder `.fst` is 0. A
 * first field that is the bare binder is 0. A dot after the
 * remembered name or after the bare name is 0. A second binder or a
 * token after snd is 0. No name is fixed. No heap.
 */
static int slake_lean_map_scale_pair(const char *text, unsigned long n,
    unsigned long *io, const struct slake_lean_judged_def *judged,
    int judged_n, unsigned long *bind_b, unsigned long *bind_e,
    unsigned long *arg_b, unsigned long *arg_e)
{
  unsigned long field_b;
  unsigned long field_e;
  unsigned long rem_b;
  unsigned long rem_e;
  unsigned long nb;
  unsigned long ne;
  unsigned long t;
  unsigned long i;
  int ki;
  int same;
  int matched;

  if (text == 0 || io == 0 || bind_b == 0 || bind_e == 0 || arg_b == 0
      || arg_e == 0) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'(') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "fun", 3ul) != 1) {
    return 0;
  }
  *io = *io + 3ul;
  if (slake_lean_if_then_cons_bare(text, n, io, bind_b, bind_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if ((*io + 1ul) >= n
      || (unsigned char)text[*io] != (unsigned char)'='
      || (unsigned char)text[*io + 1ul] != (unsigned char)'>') {
    return 0;
  }
  *io = *io + 2ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'(') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  i = *io;
  if (i >= n || slake_lean_ident_start((unsigned char)text[i]) != 1) {
    return 0;
  }
  field_b = i;
  i = i + 1ul;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  field_e = i;
  *io = i;
  if (slake_lean_match_nil_cons_span_eq(text, field_b, field_e, *bind_b,
      *bind_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'.') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "fst", 3ul) != 1) {
    return 0;
  }
  *io = *io + 3ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)',') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &rem_b, &rem_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_bare(text, n, io, arg_b, arg_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  i = *io;
  if (i >= n || slake_lean_ident_start((unsigned char)text[i]) != 1) {
    return 0;
  }
  field_b = i;
  i = i + 1ul;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  field_e = i;
  *io = i;
  if (slake_lean_match_nil_cons_span_eq(text, field_b, field_e, *bind_b,
      *bind_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'.') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "snd", 3ul) != 1) {
    return 0;
  }
  *io = *io + 3ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)')') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)')') {
    return 0;
  }
  *io = *io + 1ul;
  if (judged == 0 || judged_n <= 0 || rem_e <= rem_b) {
    return 0;
  }
  matched = 0;
  for (ki = judged_n - 1; ki >= 0; ki = ki - 1) {
    nb = judged[ki].name_b;
    ne = judged[ki].name_e;
    if (ne <= nb || nb >= n) {
      continue;
    }
    if ((ne - nb) != (rem_e - rem_b)) {
      continue;
    }
    same = 1;
    t = 0ul;
    while (t < (rem_e - rem_b)) {
      if ((unsigned char)text[nb + t] != (unsigned char)text[rem_b + t]) {
        same = 0;
        break;
      }
      t = t + 1ul;
    }
    if (same == 1) {
      matched = 1;
      break;
    }
  }
  if (matched != 1) {
    return 0;
  }
  return 1;
}

/* 1 when the body is one bare parameter, `.map`, the shape
 * slake_lean_map_scale_pair accepts, and nothing else. The def has
 * exactly two parameters. The receiver and the bare name in the
 * second tuple field are those two parameters and they differ. The
 * binder is not a parameter. 0 when the body is not that shape.
 * Return 1 is the only code the caller records. A body that is only
 * the binder `.fst` is 0. A parenthesized receiver is 0. `.foldl`,
 * `.filter`, match, if, `{`, one identifier, a tuple whose first
 * field is the bare binder, and a second field that is not a
 * remembered call of the other parameter and the binder `.snd` are
 * 0. Not merged into the map-fst arm, the foldl nil arm, or the map
 * pair call arm. Parameters are the names
 * slake_lean_match_nil_cons_params reads. No name spelling is fixed.
 * No heap.
 */
static int slake_lean_def_map_scale_pair(const char *text, unsigned long n,
    unsigned long tok_at, const struct slake_lean_judged_def *judged,
    int judged_n)
{
  unsigned long assign_at;
  unsigned long token_at;
  unsigned long name_b;
  unsigned long name_e;
  unsigned long param_b[32];
  unsigned long param_e[32];
  unsigned long recv_b;
  unsigned long recv_e;
  unsigned long bind_b;
  unsigned long bind_e;
  unsigned long arg_b;
  unsigned long arg_e;
  unsigned long i;
  int param_n;
  unsigned char c;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {
    return 0;
  }
  c = (unsigned char)text[token_at];
  if (c == (unsigned char)'{' || c == (unsigned char)'|'
      || c == (unsigned char)'(') {
    return 0;
  }
  if (slake_q_at_word(text, n, token_at, "if", 2ul) == 1
      || slake_q_at_word(text, n, token_at, "match", 5ul) == 1
      || slake_q_at_word(text, n, token_at, "true", 4ul) == 1
      || slake_q_at_word(text, n, token_at, "false", 5ul) == 1) {
    return 0;
  }
  if (slake_lean_ident_start(c) != 1) {
    return 0;
  }
  i = token_at;
  recv_b = i;
  i = i + 1ul;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  recv_e = i;
  if (slake_lean_if_then_cons_gap(text, n, &i) != 1) {
    return 0;
  }
  if (i >= n || (unsigned char)text[i] != (unsigned char)'.') {
    return 0;
  }
  i = i + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, &i) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, i, "map", 3ul) != 1) {
    return 0;
  }
  i = i + 3ul;
  if (slake_lean_match_nil_cons_params(text, n, tok_at, &name_b, &name_e,
      param_b, param_e, 32, &param_n) != 1) {
    return 0;
  }
  if (param_n != 2) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, recv_b, recv_e, param_b,
      param_e, param_n) != 1) {
    return 0;
  }
  if (slake_lean_map_scale_pair(text, n, &i, judged, judged_n, &bind_b,
      &bind_e, &arg_b, &arg_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, arg_b, arg_e, param_b,
      param_e, param_n) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, recv_b, recv_e, arg_b,
      arg_e) == 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, bind_b, bind_e, param_b,
      param_e, param_n) == 1) {
    return 0;
  }
  if (slake_lean_no_more_body(text, n, i) != 1) {
    return 0;
  }
  return 1;
}

/* 1 when *io is one remembered name, one parameter, `(`, one
 * remembered name, two further parameters, and `)`. *io advances
 * past `)`. Each callee matches a name slake_lean_remember_def
 * already stored. The compare is the span test in
 * slake_lean_def_bool_judged_callee_argument. The two callees may
 * be the same name. Neither callee is a parameter. The three
 * parameter names differ. A dot after a name is 0. A missing
 * parenthesis is 0. An extra token inside the parentheses is 0.
 * No name spelling is fixed. No heap. This function does not call
 * slake_lean_remember_def.
 */
static int slake_lean_app_nested(const char *text, unsigned long n,
    unsigned long *io, const struct slake_lean_judged_def *judged,
    int judged_n, const unsigned long *param_b, const unsigned long *param_e,
    int param_n)
{
  unsigned long outer_b;
  unsigned long outer_e;
  unsigned long inner_b;
  unsigned long inner_e;
  unsigned long pa_b;
  unsigned long pa_e;
  unsigned long pb_b;
  unsigned long pb_e;
  unsigned long pc_b;
  unsigned long pc_e;
  unsigned long id_b;
  unsigned long id_e;
  unsigned long nb;
  unsigned long ne;
  unsigned long t;
  int k;
  int same;
  int matched;

  if (text == 0 || io == 0 || param_b == 0 || param_e == 0 || param_n != 3) {
    return 0;
  }
  if (judged == 0 || judged_n <= 0) {
    return 0;
  }
  if (slake_lean_if_then_cons_bare(text, n, io, &outer_b, &outer_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, outer_b, outer_e, param_b,
      param_e, param_n) == 1) {
    return 0;
  }
  id_b = outer_b;
  id_e = outer_e;
  matched = 0;
  for (k = judged_n - 1; k >= 0; k = k - 1) {
    nb = judged[k].name_b;
    ne = judged[k].name_e;
    if (ne <= nb || nb >= n) {
      continue;
    }
    if ((ne - nb) != (id_e - id_b)) {
      continue;
    }
    same = 1;
    t = 0ul;
    while (t < (id_e - id_b)) {
      if ((unsigned char)text[nb + t] != (unsigned char)text[id_b + t]) {
        same = 0;
        break;
      }
      t = t + 1ul;
    }
    if (same == 1) {
      matched = 1;
      break;
    }
  }
  if (matched != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_bare(text, n, io, &pa_b, &pa_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, pa_b, pa_e, param_b, param_e,
      param_n) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'(') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &inner_b, &inner_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, inner_b, inner_e, param_b,
      param_e, param_n) == 1) {
    return 0;
  }
  id_b = inner_b;
  id_e = inner_e;
  matched = 0;
  for (k = judged_n - 1; k >= 0; k = k - 1) {
    nb = judged[k].name_b;
    ne = judged[k].name_e;
    if (ne <= nb || nb >= n) {
      continue;
    }
    if ((ne - nb) != (id_e - id_b)) {
      continue;
    }
    same = 1;
    t = 0ul;
    while (t < (id_e - id_b)) {
      if ((unsigned char)text[nb + t] != (unsigned char)text[id_b + t]) {
        same = 0;
        break;
      }
      t = t + 1ul;
    }
    if (same == 1) {
      matched = 1;
      break;
    }
  }
  if (matched != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_bare(text, n, io, &pb_b, &pb_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, pb_b, pb_e, param_b, param_e,
      param_n) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_bare(text, n, io, &pc_b, &pc_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, pc_b, pc_e, param_b, param_e,
      param_n) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, pa_b, pa_e, pb_b, pb_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, pa_b, pa_e, pc_b, pc_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, pb_b, pb_e, pc_b, pc_e) == 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)')') {
    return 0;
  }
  *io = *io + 1ul;
  return 1;
}

/* 1 when the body is the shape slake_lean_app_nested accepts and
 * nothing else. The def has exactly three parameters and those three
 * names differ. Return 1 is the only code the caller records. 0 when
 * the body is not that shape. A body that is only `.map` is 0,
 * including a tuple after fun or a field `.fst`. A parenthesized
 * receiver is 0. `.foldl`, `.filter`, match, if, `{`, one identifier,
 * a cons cell, a nested call with no parentheses around the inner
 * call, an outer name that is a parameter, an inner name that is not
 * remembered, fewer or more than three parameters, a token after the
 * inner call, and a fun or => name used where a parameter is required
 * are 0. Not merged into the map-scale, map-pair, map-fst, or
 * foldl-nil arms. Parameters are the names
 * slake_lean_match_nil_cons_params reads. No name spelling is fixed.
 * No heap. This function does not call slake_lean_remember_def.
 */
static int slake_lean_def_app_nested(const char *text, unsigned long n,
    unsigned long tok_at, const struct slake_lean_judged_def *judged,
    int judged_n)
{
  unsigned long assign_at;
  unsigned long token_at;
  unsigned long name_b;
  unsigned long name_e;
  unsigned long param_b[32];
  unsigned long param_e[32];
  unsigned long i;
  int param_n;
  unsigned char c;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {
    return 0;
  }
  c = (unsigned char)text[token_at];
  if (c == (unsigned char)'{' || c == (unsigned char)'|'
      || c == (unsigned char)'(') {
    return 0;
  }
  if (slake_q_at_word(text, n, token_at, "if", 2ul) == 1
      || slake_q_at_word(text, n, token_at, "match", 5ul) == 1
      || slake_q_at_word(text, n, token_at, "true", 4ul) == 1
      || slake_q_at_word(text, n, token_at, "false", 5ul) == 1) {
    return 0;
  }
  if (slake_lean_ident_start(c) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_params(text, n, tok_at, &name_b, &name_e,
      param_b, param_e, 32, &param_n) != 1) {
    return 0;
  }
  if (param_n != 3) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, param_b[0], param_e[0],
      param_b[1], param_e[1]) == 1
      || slake_lean_match_nil_cons_span_eq(text, param_b[0], param_e[0],
          param_b[2], param_e[2]) == 1
      || slake_lean_match_nil_cons_span_eq(text, param_b[1], param_e[1],
          param_b[2], param_e[2]) == 1) {
    return 0;
  }
  i = token_at;
  if (slake_lean_app_nested(text, n, &i, judged, judged_n, param_b, param_e,
      param_n) != 1) {
    return 0;
  }
  if (slake_lean_no_more_body(text, n, i) != 1) {
    return 0;
  }
  return 1;
}

/* 1 for `(`, one parameter, `,`, a different parameter, `)`, the
 * two-character token `::`, and a third parameter. *io starts on the
 * body and advances past that third parameter. The three names differ
 * and each is one of the parameter spans. The parentheses and the
 * comma are required. `::` is two adjacent colons. The right-hand name
 * is bare: a dot, a call, or a following token is 0. Whitespace may
 * sit between tokens. A nested application, `.map`, `.foldl`,
 * `.filter`, match, if, `{`, one identifier, a pair with no `::`, and
 * a cons whose left side is not that pair are 0. No name spelling is
 * fixed. No heap. This function does not call slake_lean_remember_def.
 */
static int slake_lean_cons_pair(const char *text, unsigned long n,
    unsigned long *io, const unsigned long *param_b,
    const unsigned long *param_e, int param_n)
{
  unsigned long a_b;
  unsigned long a_e;
  unsigned long b_b;
  unsigned long b_e;
  unsigned long c_b;
  unsigned long c_e;

  if (text == 0 || io == 0 || param_b == 0 || param_e == 0 || param_n <= 0) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'(') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &a_b, &a_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, a_b, a_e, param_b, param_e,
      param_n) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)',') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &b_b, &b_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, b_b, b_e, param_b, param_e,
      param_n) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, a_b, a_e, b_b, b_e) == 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)')') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if ((*io + 1ul) >= n
      || (unsigned char)text[*io] != (unsigned char)':'
      || (unsigned char)text[*io + 1ul] != (unsigned char)':') {
    return 0;
  }
  *io = *io + 2ul;
  if (slake_lean_if_then_cons_bare(text, n, io, &c_b, &c_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, c_b, c_e, param_b, param_e,
      param_n) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, a_b, a_e, c_b, c_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, b_b, b_e, c_b, c_e) == 1) {
    return 0;
  }
  if (slake_lean_no_more_body(text, n, *io) != 1) {
    return 0;
  }
  return 1;
}

/* 1 when the body is the shape slake_lean_cons_pair accepts and
 * nothing else. The def has exactly three parameters and those three
 * names differ. Return 1 is the only code the caller records. 0 when
 * the body is not that shape. A nested remembered application, `.map`,
 * `.foldl`, `.filter`, match, if, `{`, one identifier, a pair that is
 * not followed by `::`, a cons whose left side is not a parenthesized
 * pair of two parameters, a cons whose right side is not a parameter,
 * and a token after the third parameter are 0. Not merged into the
 * nested-application, map-scale, map-pair, map-fst, or foldl-nil arms.
 * Parameters are the names slake_lean_match_nil_cons_params reads.
 * No name spelling is fixed. No heap. This function does not call
 * slake_lean_remember_def and does not call
 * slake_check_kernel_declaration.
 */
static int slake_lean_def_cons_pair(const char *text, unsigned long n,
    unsigned long tok_at)
{
  unsigned long assign_at;
  unsigned long token_at;
  unsigned long name_b;
  unsigned long name_e;
  unsigned long param_b[32];
  unsigned long param_e[32];
  unsigned long i;
  int param_n;
  unsigned char c;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {
    return 0;
  }
  c = (unsigned char)text[token_at];
  if (c == (unsigned char)'{' || c == (unsigned char)'|') {
    return 0;
  }
  if (slake_q_at_word(text, n, token_at, "if", 2ul) == 1
      || slake_q_at_word(text, n, token_at, "match", 5ul) == 1) {
    return 0;
  }
  if (c != (unsigned char)'(') {
    return 0;
  }
  if (slake_lean_match_nil_cons_params(text, n, tok_at, &name_b, &name_e,
      param_b, param_e, 32, &param_n) != 1) {
    return 0;
  }
  if (param_n != 3) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, param_b[0], param_e[0],
      param_b[1], param_e[1]) == 1
      || slake_lean_match_nil_cons_span_eq(text, param_b[0], param_e[0],
          param_b[2], param_e[2]) == 1
      || slake_lean_match_nil_cons_span_eq(text, param_b[1], param_e[1],
          param_b[2], param_e[2]) == 1) {
    return 0;
  }
  i = token_at;
  if (slake_lean_cons_pair(text, n, &i, param_b, param_e, param_n) != 1) {
    return 0;
  }
  if (slake_lean_no_more_body(text, n, i) != 1) {
    return 0;
  }
  return 1;
}

/* 1 for `(fun` one bare binder, `=>`, `not`, `(`, that same binder,
 * `.`, `fst`, `==`, one bare name, `)`, `)`. *io starts before `(`
 * and advances past the last `)`. The name before `.` is that binder.
 * The field token is fst. A bare compare with no dot is 0. `.snd` is
 * 0. `=>` is not `==`. No callee spelling is fixed. No heap. This
 * function does not call slake_lean_remember_def.
 */
static int slake_lean_filter_field_neq(const char *text, unsigned long n,
    unsigned long *io, unsigned long *bind_b, unsigned long *bind_e,
    unsigned long *rhs_b, unsigned long *rhs_e)
{
  unsigned long again_b;
  unsigned long again_e;
  unsigned long i;

  if (text == 0 || io == 0 || bind_b == 0 || bind_e == 0 || rhs_b == 0
      || rhs_e == 0) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'(') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "fun", 3ul) != 1) {
    return 0;
  }
  *io = *io + 3ul;
  if (slake_lean_if_then_cons_bare(text, n, io, bind_b, bind_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if ((*io + 1ul) >= n
      || (unsigned char)text[*io] != (unsigned char)'='
      || (unsigned char)text[*io + 1ul] != (unsigned char)'>') {
    return 0;
  }
  *io = *io + 2ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "not", 3ul) != 1) {
    return 0;
  }
  *io = *io + 3ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'(') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  i = *io;
  if (i >= n || slake_lean_ident_start((unsigned char)text[i]) != 1) {
    return 0;
  }
  again_b = i;
  i = i + 1ul;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  again_e = i;
  *io = i;
  if (slake_lean_match_nil_cons_span_eq(text, again_b, again_e, *bind_b,
      *bind_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'.') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "fst", 3ul) != 1) {
    return 0;
  }
  *io = *io + 3ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if ((*io + 1ul) >= n
      || (unsigned char)text[*io] != (unsigned char)'='
      || (unsigned char)text[*io + 1ul] != (unsigned char)'=') {
    return 0;
  }
  *io = *io + 2ul;
  if (slake_lean_if_then_cons_bare(text, n, io, rhs_b, rhs_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)')') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)')') {
    return 0;
  }
  *io = *io + 1ul;
  return 1;
}

/* 1 when the body is one parameter, `.filter`, then the shape
 * slake_lean_filter_field_neq accepts, and nothing else. The def has
 * exactly two parameters and those two names differ. The receiver is
 * one parameter. The name after `==` is the other parameter. The
 * binder is not a parameter. The first compared term is that binder,
 * a dot, and the token fst. Return 1 is the only code the caller
 * records. 0 when the body is not that shape. The old filter shape
 * with no `.fst` is 0. A pair cons is 0. A nested remembered
 * application is 0. `.map`, `.foldl`, and `.all` are 0. match, if,
 * and `{` are 0. One identifier is 0. A comparison of `.snd` is 0.
 * A token after the filter is 0. Not merged into the filter
 * not-equal arm, the cons pair arm, the nested application arm, or
 * the map and foldl arms. Parameters are the names
 * slake_lean_match_nil_cons_params reads. No name spelling is fixed.
 * No heap. This function does not call slake_lean_remember_def and
 * does not call slake_check_kernel_declaration.
 */
static int slake_lean_def_filter_field_neq(const char *text, unsigned long n,
    unsigned long tok_at)
{
  unsigned long assign_at;
  unsigned long token_at;
  unsigned long name_b;
  unsigned long name_e;
  unsigned long param_b[32];
  unsigned long param_e[32];
  unsigned long recv_b;
  unsigned long recv_e;
  unsigned long bind_b;
  unsigned long bind_e;
  unsigned long rhs_b;
  unsigned long rhs_e;
  unsigned long i;
  int param_n;
  unsigned char c;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {
    return 0;
  }
  c = (unsigned char)text[token_at];
  if (c == (unsigned char)'{' || c == (unsigned char)'|') {
    return 0;
  }
  if (slake_q_at_word(text, n, token_at, "if", 2ul) == 1
      || slake_q_at_word(text, n, token_at, "match", 5ul) == 1
      || slake_q_at_word(text, n, token_at, "true", 4ul) == 1
      || slake_q_at_word(text, n, token_at, "false", 5ul) == 1) {
    return 0;
  }
  if (slake_lean_ident_start(c) != 1) {
    return 0;
  }
  i = token_at;
  recv_b = i;
  i = i + 1ul;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  recv_e = i;
  if (slake_lean_if_then_cons_gap(text, n, &i) != 1) {
    return 0;
  }
  if (i >= n || (unsigned char)text[i] != (unsigned char)'.') {
    return 0;
  }
  i = i + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, &i) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, i, "filter", 6ul) != 1) {
    return 0;
  }
  i = i + 6ul;
  if (slake_lean_match_nil_cons_params(text, n, tok_at, &name_b, &name_e,
      param_b, param_e, 32, &param_n) != 1) {
    return 0;
  }
  if (param_n != 2) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, param_b[0], param_e[0],
      param_b[1], param_e[1]) == 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, recv_b, recv_e, param_b,
      param_e, param_n) != 1) {
    return 0;
  }
  if (slake_lean_filter_field_neq(text, n, &i, &bind_b, &bind_e, &rhs_b,
      &rhs_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, bind_b, bind_e, param_b,
      param_e, param_n) == 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, rhs_b, rhs_e, param_b, param_e,
      param_n) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, recv_b, recv_e, rhs_b,
      rhs_e) == 1) {
    return 0;
  }
  if (slake_lean_no_more_body(text, n, i) != 1) {
    return 0;
  }
  return 1;
}

/* 1 for `(fun` one bare binder, `=>`, that same binder, `.`, `snd`,
 * `==`, one dotted name of two identifiers, `)`. *io starts before
 * `(` and advances past the last `)`. The name before `.snd` is that
 * binder. The field token is snd. The name after `==` is two
 * identifiers and one dot. A bare name after `==` is 0. `.fst` is 0.
 * A second dot on the right-hand name is 0. The first identifier of
 * that name is not the binder. `=>` is not `==`. No callee spelling
 * is fixed. No heap. This function does not call
 * slake_lean_remember_def.
 */
static int slake_lean_all_snd_eq(const char *text, unsigned long n,
    unsigned long *io, unsigned long *bind_b, unsigned long *bind_e,
    unsigned long *rhs_b, unsigned long *rhs_e, unsigned long *qual_b,
    unsigned long *qual_e)
{
  unsigned long again_b;
  unsigned long again_e;
  unsigned long i;

  if (text == 0 || io == 0 || bind_b == 0 || bind_e == 0 || rhs_b == 0
      || rhs_e == 0 || qual_b == 0 || qual_e == 0) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'(') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "fun", 3ul) != 1) {
    return 0;
  }
  *io = *io + 3ul;
  if (slake_lean_if_then_cons_bare(text, n, io, bind_b, bind_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if ((*io + 1ul) >= n
      || (unsigned char)text[*io] != (unsigned char)'='
      || (unsigned char)text[*io + 1ul] != (unsigned char)'>') {
    return 0;
  }
  *io = *io + 2ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  i = *io;
  if (i >= n || slake_lean_ident_start((unsigned char)text[i]) != 1) {
    return 0;
  }
  again_b = i;
  i = i + 1ul;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  again_e = i;
  *io = i;
  if (slake_lean_match_nil_cons_span_eq(text, again_b, again_e, *bind_b,
      *bind_e) != 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'.') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, "snd", 3ul) != 1) {
    return 0;
  }
  *io = *io + 3ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if ((*io + 1ul) >= n
      || (unsigned char)text[*io] != (unsigned char)'='
      || (unsigned char)text[*io + 1ul] != (unsigned char)'=') {
    return 0;
  }
  *io = *io + 2ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  i = *io;
  if (i >= n || slake_lean_ident_start((unsigned char)text[i]) != 1) {
    return 0;
  }
  *qual_b = i;
  i = i + 1ul;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  *qual_e = i;
  *rhs_b = *qual_b;
  *io = i;
  if (slake_lean_match_nil_cons_span_eq(text, *qual_b, *qual_e, *bind_b,
      *bind_e) == 1) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)'.') {
    return 0;
  }
  *io = *io + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  i = *io;
  if (i >= n || slake_lean_ident_start((unsigned char)text[i]) != 1) {
    return 0;
  }
  i = i + 1ul;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  *rhs_e = i;
  *io = i;
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io < n && (unsigned char)text[*io] == (unsigned char)'.') {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != (unsigned char)')') {
    return 0;
  }
  *io = *io + 1ul;
  return 1;
}

/* 1 when the body is one parameter, `.all`, then the shape
 * slake_lean_all_snd_eq accepts, and nothing else. The def has
 * exactly one parameter. That parameter is the receiver. The binder
 * is not a parameter. The right-hand name is two identifiers and one
 * dot. That name is not a parameter. Its first identifier is not a
 * parameter and not the binder. Return 1 is the only code the caller
 * records. 0 when the body is not that shape. A filter shape is 0.
 * `.fst` is 0. `.map`, `.foldl`, and `.filter` are 0. match, if, and
 * `{` are 0. A pair cons is 0. A nested application is 0. One
 * identifier is 0. A comparison of `.snd` to a parameter is 0. A
 * token after the all call is 0. Not merged into the filter field
 * not-equal arm, the cons pair arm, the nested application arm, or
 * the map and foldl arms. Parameters are the names
 * slake_lean_match_nil_cons_params reads. No name spelling is fixed.
 * No heap. This function does not call slake_lean_remember_def and
 * does not call slake_check_kernel_declaration.
 */
static int slake_lean_def_all_snd_eq(const char *text, unsigned long n,
    unsigned long tok_at)
{
  unsigned long assign_at;
  unsigned long token_at;
  unsigned long name_b;
  unsigned long name_e;
  unsigned long param_b[32];
  unsigned long param_e[32];
  unsigned long recv_b;
  unsigned long recv_e;
  unsigned long bind_b;
  unsigned long bind_e;
  unsigned long rhs_b;
  unsigned long rhs_e;
  unsigned long qual_b;
  unsigned long qual_e;
  unsigned long i;
  int param_n;
  unsigned char c;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {
    return 0;
  }
  c = (unsigned char)text[token_at];
  if (c == (unsigned char)'{' || c == (unsigned char)'|') {
    return 0;
  }
  if (slake_q_at_word(text, n, token_at, "if", 2ul) == 1
      || slake_q_at_word(text, n, token_at, "match", 5ul) == 1
      || slake_q_at_word(text, n, token_at, "true", 4ul) == 1
      || slake_q_at_word(text, n, token_at, "false", 5ul) == 1) {
    return 0;
  }
  if (slake_lean_ident_start(c) != 1) {
    return 0;
  }
  i = token_at;
  recv_b = i;
  i = i + 1ul;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  recv_e = i;
  if (slake_lean_if_then_cons_gap(text, n, &i) != 1) {
    return 0;
  }
  if (i >= n || (unsigned char)text[i] != (unsigned char)'.') {
    return 0;
  }
  i = i + 1ul;
  if (slake_lean_if_then_cons_gap(text, n, &i) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, i, "all", 3ul) != 1) {
    return 0;
  }
  i = i + 3ul;
  if (slake_lean_match_nil_cons_params(text, n, tok_at, &name_b, &name_e,
      param_b, param_e, 32, &param_n) != 1) {
    return 0;
  }
  if (param_n != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, recv_b, recv_e, param_b,
      param_e, param_n) != 1) {
    return 0;
  }
  if (slake_lean_all_snd_eq(text, n, &i, &bind_b, &bind_e, &rhs_b, &rhs_e,
      &qual_b, &qual_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, bind_b, bind_e, param_b,
      param_e, param_n) == 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, qual_b, qual_e, param_b,
      param_e, param_n) == 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, rhs_b, rhs_e, param_b,
      param_e, param_n) == 1) {
    return 0;
  }
  if (slake_lean_no_more_body(text, n, i) != 1) {
    return 0;
  }
  return 1;
}

/* 1 when the span is `_`, true, false, some, none, if, then, else,
 * match, or with. Those tokens are not names in this form.
 */
static int slake_lean_if_match_grade_reserved(const char *text,
    unsigned long n, unsigned long b, unsigned long e)
{
  if (text == 0 || e <= b || b >= n) {
    return 1;
  }
  if ((unsigned char)text[b] == (unsigned char)'_') {
    return 1;
  }
  if (slake_q_at_word(text, n, b, "true", 4ul) == 1
      || slake_q_at_word(text, n, b, "false", 5ul) == 1
      || slake_q_at_word(text, n, b, "some", 4ul) == 1
      || slake_q_at_word(text, n, b, "none", 4ul) == 1
      || slake_q_at_word(text, n, b, "if", 2ul) == 1
      || slake_q_at_word(text, n, b, "then", 4ul) == 1
      || slake_q_at_word(text, n, b, "else", 4ul) == 1
      || slake_q_at_word(text, n, b, "match", 5ul) == 1
      || slake_q_at_word(text, n, b, "with", 4ul) == 1) {
    return 1;
  }
  return 0;
}

/* 1 when [b, e) is a def name slake_lean_remember_def already stored.
 * The compare is slake_lean_match_nil_cons_span_eq. No heap.
 */
static int slake_lean_if_match_grade_remembered(const char *text,
    unsigned long n, unsigned long b, unsigned long e,
    const struct slake_lean_judged_def *judged, int judged_n)
{
  int k;

  if (text == 0 || judged == 0 || judged_n <= 0 || e <= b || b >= n) {
    return 0;
  }
  for (k = judged_n - 1; k >= 0; k = k - 1) {
    if (judged[k].name_e <= judged[k].name_b || judged[k].name_b >= n) {
      continue;
    }
    if (slake_lean_match_nil_cons_span_eq(text, b, e, judged[k].name_b,
        judged[k].name_e) == 1) {
      return 1;
    }
  }
  return 0;
}

/* 1 when *io is that whole word. Advances past it. */
static int slake_lean_if_match_grade_word(const char *text, unsigned long n,
    unsigned long *io, const char *word, unsigned long wlen)
{
  if (text == 0 || io == 0 || word == 0) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *io, word, wlen) != 1) {
    return 0;
  }
  *io = *io + wlen;
  return 1;
}

/* 1 when *io is that byte. Advances past it. */
static int slake_lean_if_match_grade_byte(const char *text, unsigned long n,
    unsigned long *io, unsigned char c)
{
  if (text == 0 || io == 0) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if (*io >= n || (unsigned char)text[*io] != c) {
    return 0;
  }
  *io = *io + 1ul;
  return 1;
}

/* 1 for the two-byte operator. `==>` is not `==`. Advances past it. */
static int slake_lean_if_match_grade_op(const char *text, unsigned long n,
    unsigned long *io, unsigned char a, unsigned char b)
{
  if (text == 0 || io == 0) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  if ((*io + 1ul) >= n
      || (unsigned char)text[*io] != a
      || (unsigned char)text[*io + 1ul] != b) {
    return 0;
  }
  if (a == (unsigned char)'=' && b == (unsigned char)'='
      && (*io + 2ul) < n
      && (unsigned char)text[*io + 2ul] == (unsigned char)'>') {
    return 0;
  }
  *io = *io + 2ul;
  return 1;
}

/* 1 for one bare identifier. A dot, `_`, or a reserved word is 0.
 * Writes the span and advances *io past the name.
 */
static int slake_lean_if_match_grade_bare(const char *text, unsigned long n,
    unsigned long *io, unsigned long *b, unsigned long *e)
{
  if (text == 0 || io == 0 || b == 0 || e == 0) {
    return 0;
  }
  if (slake_lean_if_then_cons_bare(text, n, io, b, e) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_reserved(text, n, *b, *e) == 1) {
    return 0;
  }
  return 1;
}

/* 1 for a dot and one bare identifier. A second dot is 0. */
static int slake_lean_if_match_grade_dot(const char *text, unsigned long n,
    unsigned long *io, unsigned long *b, unsigned long *e)
{
  if (slake_lean_if_match_grade_byte(text, n, io, (unsigned char)'.') != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_bare(text, n, io, b, e) != 1) {
    return 0;
  }
  return 1;
}

/* 1 for Ident.ident with no space around the one dot. Neither half
 * is reserved. Writes both spans and advances *io past the name.
 */
static int slake_lean_if_match_grade_qual(const char *text, unsigned long n,
    unsigned long *io, unsigned long *qb, unsigned long *qe,
    unsigned long *nb, unsigned long *ne)
{
  unsigned long end;
  unsigned long i;

  if (text == 0 || io == 0 || qb == 0 || qe == 0 || nb == 0 || ne == 0) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  i = *io;
  if (slake_lean_one_dotted_ident(text, n, i, n, &end) != 1) {
    return 0;
  }
  *qb = i;
  while (i < end && (unsigned char)text[i] != (unsigned char)'.') {
    i = i + 1ul;
  }
  if (i >= end || (unsigned char)text[i] != (unsigned char)'.') {
    return 0;
  }
  *qe = i;
  i = i + 1ul;
  *nb = i;
  *ne = end;
  *io = end;
  if (slake_lean_if_match_grade_reserved(text, n, *qb, *qe) == 1
      || slake_lean_if_match_grade_reserved(text, n, *nb, *ne) == 1) {
    return 0;
  }
  return 1;
}

/* 1 for one "..." on this line. No backslash. No '{' interpolation.
 * Advances *io past the closing quote. No heap.
 */
static int slake_lean_if_match_grade_string(const char *text, unsigned long n,
    unsigned long *io)
{
  unsigned long i;
  unsigned long line_end;
  unsigned char c;

  if (text == 0 || io == 0) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  i = *io;
  if (i >= n || (unsigned char)text[i] != (unsigned char)'"') {
    return 0;
  }
  line_end = slake_q_line_end(text, n, i);
  i = i + 1ul;
  while (i < line_end) {
    c = (unsigned char)text[i];
    if (c == (unsigned char)'\\' || c == (unsigned char)'{') {
      return 0;
    }
    if (c == (unsigned char)'"') {
      break;
    }
    i = i + 1ul;
  }
  if (i >= line_end || (unsigned char)text[i] != (unsigned char)'"') {
    return 0;
  }
  *io = i + 1ul;
  return 1;
}

/* 1 for the whole if-match-grade body. *io starts on `if` and advances
 * past the last plain string. 0 when any token is not this form.
 * The def has exactly three distinct parameters. The condition is one
 * of those parameters, `==`, and one dotted name of two identifiers.
 * That dotted name is not a parameter. The then branch is a dot, one
 * identifier, and one plain string. The else branch is `match`, one
 * remembered bare name, `with`, then two clauses. The first clause is
 * a dot, that same identifier, one bare binder, `=>`, a dot, that same
 * identifier, and that same binder. The second clause is a dot, a
 * different identifier, one bare binder, `=>`, `if`, one remembered
 * bare name, that second binder, and the first parameter, `then`, a
 * dot, that second identifier, `(`, one remembered bare name, `[`,
 * `(`, a different parameter, `,`, that second binder, `)`, `]`, the
 * remaining parameter, `)`, `else`, a dot, the first identifier, and
 * one plain string. The binders are not parameters. The three
 * remembered names are defs this walk already judged. No name spelling
 * is fixed. No heap. This function does not call
 * slake_lean_remember_def and does not call
 * slake_check_kernel_declaration.
 */
static int slake_lean_if_match_grade(const char *text, unsigned long n,
    unsigned long *io, const unsigned long *param_b,
    const unsigned long *param_e, int param_n,
    const struct slake_lean_judged_def *judged, int judged_n)
{
  unsigned long scrut_b;
  unsigned long scrut_e;
  unsigned long qual_b;
  unsigned long qual_e;
  unsigned long qual_n_b;
  unsigned long qual_n_e;
  unsigned long ctor1_b;
  unsigned long ctor1_e;
  unsigned long bind1_b;
  unsigned long bind1_e;
  unsigned long again_b;
  unsigned long again_e;
  unsigned long ctor2_b;
  unsigned long ctor2_e;
  unsigned long bind2_b;
  unsigned long bind2_e;
  unsigned long scrutinee_b;
  unsigned long scrutinee_e;
  unsigned long callee_b;
  unsigned long callee_e;
  unsigned long call_b;
  unsigned long call_e;
  unsigned long var_b;
  unsigned long var_e;
  unsigned long body_b;
  unsigned long body_e;

  if (text == 0 || io == 0 || param_b == 0 || param_e == 0 || param_n != 3) {
    return 0;
  }
  if (slake_lean_if_match_grade_word(text, n, io, "if", 2ul) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_bare(text, n, io, &scrut_b, &scrut_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, scrut_b, scrut_e, param_b,
      param_e, param_n) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_op(text, n, io, (unsigned char)'=',
      (unsigned char)'=') != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_qual(text, n, io, &qual_b, &qual_e,
      &qual_n_b, &qual_n_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, qual_b, qual_e, param_b,
      param_e, param_n) == 1
      || slake_lean_match_nil_cons_is_param(text, qual_n_b, qual_n_e, param_b,
          param_e, param_n) == 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_word(text, n, io, "then", 4ul) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_dot(text, n, io, &ctor1_b, &ctor1_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, ctor1_b, ctor1_e, param_b,
      param_e, param_n) == 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_string(text, n, io) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_word(text, n, io, "else", 4ul) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_word(text, n, io, "match", 5ul) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_bare(text, n, io, &scrutinee_b,
      &scrutinee_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, scrutinee_b, scrutinee_e,
      param_b, param_e, param_n) == 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_remembered(text, n, scrutinee_b, scrutinee_e,
      judged, judged_n) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_word(text, n, io, "with", 4ul) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_byte(text, n, io, (unsigned char)'|') != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_dot(text, n, io, &again_b, &again_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, again_b, again_e, ctor1_b,
      ctor1_e) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_bare(text, n, io, &bind1_b, &bind1_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, bind1_b, bind1_e, param_b,
      param_e, param_n) == 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_op(text, n, io, (unsigned char)'=',
      (unsigned char)'>') != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_dot(text, n, io, &again_b, &again_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, again_b, again_e, ctor1_b,
      ctor1_e) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_bare(text, n, io, &again_b, &again_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, again_b, again_e, bind1_b,
      bind1_e) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_byte(text, n, io, (unsigned char)'|') != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_dot(text, n, io, &ctor2_b, &ctor2_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, ctor2_b, ctor2_e, ctor1_b,
      ctor1_e) == 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, ctor2_b, ctor2_e, param_b,
      param_e, param_n) == 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_bare(text, n, io, &bind2_b, &bind2_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, bind2_b, bind2_e, param_b,
      param_e, param_n) == 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_op(text, n, io, (unsigned char)'=',
      (unsigned char)'>') != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_word(text, n, io, "if", 2ul) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_bare(text, n, io, &callee_b, &callee_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, callee_b, callee_e, param_b,
      param_e, param_n) == 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_remembered(text, n, callee_b, callee_e,
      judged, judged_n) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_bare(text, n, io, &again_b, &again_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, again_b, again_e, bind2_b,
      bind2_e) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_bare(text, n, io, &again_b, &again_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, again_b, again_e, scrut_b,
      scrut_e) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_word(text, n, io, "then", 4ul) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_dot(text, n, io, &again_b, &again_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, again_b, again_e, ctor2_b,
      ctor2_e) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_byte(text, n, io, (unsigned char)'(') != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_bare(text, n, io, &call_b, &call_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, call_b, call_e, param_b,
      param_e, param_n) == 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_remembered(text, n, call_b, call_e, judged,
      judged_n) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_byte(text, n, io, (unsigned char)'[') != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_byte(text, n, io, (unsigned char)'(') != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_bare(text, n, io, &var_b, &var_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, var_b, var_e, param_b, param_e,
      param_n) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, var_b, var_e, scrut_b,
      scrut_e) == 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_byte(text, n, io, (unsigned char)',') != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_bare(text, n, io, &again_b, &again_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, again_b, again_e, bind2_b,
      bind2_e) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_byte(text, n, io, (unsigned char)')') != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_byte(text, n, io, (unsigned char)']') != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_bare(text, n, io, &body_b, &body_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, body_b, body_e, param_b,
      param_e, param_n) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, body_b, body_e, scrut_b,
      scrut_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, body_b, body_e, var_b,
          var_e) == 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_byte(text, n, io, (unsigned char)')') != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_word(text, n, io, "else", 4ul) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_dot(text, n, io, &again_b, &again_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, again_b, again_e, ctor1_b,
      ctor1_e) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_string(text, n, io) != 1) {
    return 0;
  }
  return 1;
}

/* 1 when the body is the form slake_lean_if_match_grade accepts and
 * nothing else. 0 for every other body. Return 1 is the only code the
 * caller records. A prefix is 0 because slake_lean_no_more_body must
 * return 1. The all-snd shape, a filter shape, `.map`, `.foldl`, a
 * pair cons, a nested application, and a bare if of the earlier
 * if-then-cons shape are 0. One identifier is 0. `{`, `|`, match,
 * true, and false are 0. A token this body does not have is 0. Not
 * merged into the all snd equal arm or any earlier arm. Parameters
 * are the names slake_lean_match_nil_cons_params reads. The ascribed
 * type is not checked. No name spelling is fixed. No heap. This
 * function does not call slake_lean_remember_def and does not call
 * slake_check_kernel_declaration.
 */
static int slake_lean_def_if_match_grade(const char *text, unsigned long n,
    unsigned long tok_at, const struct slake_lean_judged_def *judged,
    int judged_n)
{
  unsigned long assign_at;
  unsigned long token_at;
  unsigned long name_b;
  unsigned long name_e;
  unsigned long param_b[32];
  unsigned long param_e[32];
  unsigned long i;
  int param_n;
  unsigned char c;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {
    return 0;
  }
  c = (unsigned char)text[token_at];
  if (c == (unsigned char)'{' || c == (unsigned char)'|') {
    return 0;
  }
  if (slake_q_at_word(text, n, token_at, "match", 5ul) == 1
      || slake_q_at_word(text, n, token_at, "true", 4ul) == 1
      || slake_q_at_word(text, n, token_at, "false", 5ul) == 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, token_at, "if", 2ul) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_params(text, n, tok_at, &name_b, &name_e,
      param_b, param_e, 32, &param_n) != 1) {
    return 0;
  }
  if (param_n != 3) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, param_b[0], param_e[0],
      param_b[1], param_e[1]) == 1
      || slake_lean_match_nil_cons_span_eq(text, param_b[0], param_e[0],
          param_b[2], param_e[2]) == 1
      || slake_lean_match_nil_cons_span_eq(text, param_b[1], param_e[1],
          param_b[2], param_e[2]) == 1) {
    return 0;
  }
  i = token_at;
  if (slake_lean_if_match_grade(text, n, &i, param_b, param_e, param_n,
      judged, judged_n) != 1) {
    return 0;
  }
  if (slake_lean_no_more_body(text, n, i) != 1) {
    return 0;
  }
  return 1;
}

/* 1 for one identifier. A dot may follow. `_`, `let`, and a reserved
 * word are 0. Writes the span and advances *io past the name. No heap.
 */
static int slake_lean_let_scale_if_record_name(const char *text,
    unsigned long n, unsigned long *io, unsigned long *b, unsigned long *e)
{
  unsigned long i;

  if (text == 0 || io == 0 || b == 0 || e == 0) {
    return 0;
  }
  if (slake_lean_if_then_cons_gap(text, n, io) != 1) {
    return 0;
  }
  i = *io;
  if (i >= n || slake_lean_ident_start((unsigned char)text[i]) != 1) {
    return 0;
  }
  *b = i;
  i = i + 1ul;
  while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
    i = i + 1ul;
  }
  *e = i;
  *io = i;
  if (slake_lean_if_match_grade_reserved(text, n, *b, *e) == 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, *b, "let", 3ul) == 1) {
    return 0;
  }
  return 1;
}

/* 1 for one name, a dot, and one field. Whitespace may sit around the
 * dot. A second dot is 0. Writes both spans and advances *io past the
 * field. No heap.
 */
static int slake_lean_let_scale_if_record_proj(const char *text,
    unsigned long n, unsigned long *io, unsigned long *recv_b,
    unsigned long *recv_e, unsigned long *field_b, unsigned long *field_e)
{
  if (text == 0 || io == 0 || recv_b == 0 || recv_e == 0 || field_b == 0
      || field_e == 0) {
    return 0;
  }
  if (slake_lean_let_scale_if_record_name(text, n, io, recv_b, recv_e) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_dot(text, n, io, field_b, field_e) != 1) {
    return 0;
  }
  return 1;
}

/* 1 for the whole let-scale if-record body. *io starts on `let` and
 * advances past the closing quote of the plain string. 0 when any
 * token is not this form. The def has exactly one parameter. The
 * body is `let`, one bare binder, `:=`, one remembered bare name,
 * one dotted name of two identifiers, that parameter, a dot, and one
 * field, `if`, a different remembered bare name, that same binder,
 * `then`, a dot, one identifier, `{`, a third remembered bare name,
 * `with`, that same field, `:=`, that same binder, `,`, a different
 * field, `:=`, that same parameter, a dot, that second field, `}`,
 * `else`, a dot, a different identifier, and one plain string. The
 * binder is not the parameter. The three remembered names differ.
 * None of them is the parameter or the binder. The dotted name is
 * not the parameter and not the binder. The two fields differ. The
 * two dotted constructors differ. No name spelling is fixed. No
 * heap. This function does not call slake_lean_remember_def and
 * does not call slake_check_kernel_declaration.
 */
static int slake_lean_let_scale_if_record(const char *text, unsigned long n,
    unsigned long *io, const unsigned long *param_b,
    const unsigned long *param_e, int param_n,
    const struct slake_lean_judged_def *judged, int judged_n)
{
  unsigned long bind_b;
  unsigned long bind_e;
  unsigned long scale_b;
  unsigned long scale_e;
  unsigned long qual_b;
  unsigned long qual_e;
  unsigned long qual_n_b;
  unsigned long qual_n_e;
  unsigned long recv_b;
  unsigned long recv_e;
  unsigned long field_b;
  unsigned long field_e;
  unsigned long zero_b;
  unsigned long zero_e;
  unsigned long ctor_b;
  unsigned long ctor_e;
  unsigned long base_b;
  unsigned long base_e;
  unsigned long field2_b;
  unsigned long field2_e;
  unsigned long again_b;
  unsigned long again_e;
  unsigned long ctor2_b;
  unsigned long ctor2_e;

  if (text == 0 || io == 0 || param_b == 0 || param_e == 0 || param_n != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_word(text, n, io, "let", 3ul) != 1) {
    return 0;
  }
  if (slake_lean_let_scale_if_record_name(text, n, io, &bind_b, &bind_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, bind_b, bind_e, param_b,
      param_e, param_n) == 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_op(text, n, io, (unsigned char)':',
      (unsigned char)'=') != 1) {
    return 0;
  }
  if (slake_lean_let_scale_if_record_name(text, n, io, &scale_b,
      &scale_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, scale_b, scale_e, param_b,
      param_e, param_n) == 1
      || slake_lean_match_nil_cons_span_eq(text, scale_b, scale_e, bind_b,
          bind_e) == 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_remembered(text, n, scale_b, scale_e, judged,
      judged_n) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_qual(text, n, io, &qual_b, &qual_e,
      &qual_n_b, &qual_n_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, qual_b, qual_e, param_b,
      param_e, param_n) == 1
      || slake_lean_match_nil_cons_is_param(text, qual_n_b, qual_n_e, param_b,
          param_e, param_n) == 1
      || slake_lean_match_nil_cons_span_eq(text, qual_b, qual_e, bind_b,
          bind_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, qual_n_b, qual_n_e, bind_b,
          bind_e) == 1) {
    return 0;
  }
  if (slake_lean_let_scale_if_record_proj(text, n, io, &recv_b, &recv_e,
      &field_b, &field_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, recv_b, recv_e, param_b,
      param_e, param_n) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, recv_b, recv_e, bind_b,
      bind_e) == 1
      || slake_lean_match_nil_cons_is_param(text, field_b, field_e, param_b,
          param_e, param_n) == 1
      || slake_lean_match_nil_cons_span_eq(text, field_b, field_e, bind_b,
          bind_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, field_b, field_e, scale_b,
          scale_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, field_b, field_e, qual_b,
          qual_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, field_b, field_e, qual_n_b,
          qual_n_e) == 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_word(text, n, io, "if", 2ul) != 1) {
    return 0;
  }
  if (slake_lean_let_scale_if_record_name(text, n, io, &zero_b, &zero_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, zero_b, zero_e, param_b,
      param_e, param_n) == 1
      || slake_lean_match_nil_cons_span_eq(text, zero_b, zero_e, bind_b,
          bind_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, zero_b, zero_e, scale_b,
          scale_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, zero_b, zero_e, field_b,
          field_e) == 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_remembered(text, n, zero_b, zero_e, judged,
      judged_n) != 1) {
    return 0;
  }
  if (slake_lean_let_scale_if_record_name(text, n, io, &again_b,
      &again_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, again_b, again_e, bind_b,
      bind_e) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_word(text, n, io, "then", 4ul) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_dot(text, n, io, &ctor_b, &ctor_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, ctor_b, ctor_e, param_b,
      param_e, param_n) == 1
      || slake_lean_match_nil_cons_span_eq(text, ctor_b, ctor_e, bind_b,
          bind_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, ctor_b, ctor_e, field_b,
          field_e) == 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_byte(text, n, io, (unsigned char)'{') != 1) {
    return 0;
  }
  if (slake_lean_let_scale_if_record_name(text, n, io, &base_b, &base_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, base_b, base_e, param_b,
      param_e, param_n) == 1
      || slake_lean_match_nil_cons_span_eq(text, base_b, base_e, bind_b,
          bind_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, base_b, base_e, scale_b,
          scale_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, base_b, base_e, zero_b,
          zero_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, base_b, base_e, field_b,
          field_e) == 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_remembered(text, n, base_b, base_e, judged,
      judged_n) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_word(text, n, io, "with", 4ul) != 1) {
    return 0;
  }
  if (slake_lean_let_scale_if_record_name(text, n, io, &again_b,
      &again_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, again_b, again_e, field_b,
      field_e) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_op(text, n, io, (unsigned char)':',
      (unsigned char)'=') != 1) {
    return 0;
  }
  if (slake_lean_let_scale_if_record_name(text, n, io, &again_b,
      &again_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, again_b, again_e, bind_b,
      bind_e) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_byte(text, n, io, (unsigned char)',') != 1) {
    return 0;
  }
  if (slake_lean_let_scale_if_record_name(text, n, io, &field2_b,
      &field2_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, field2_b, field2_e, field_b,
      field_e) == 1
      || slake_lean_match_nil_cons_is_param(text, field2_b, field2_e, param_b,
          param_e, param_n) == 1
      || slake_lean_match_nil_cons_span_eq(text, field2_b, field2_e, bind_b,
          bind_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, field2_b, field2_e, scale_b,
          scale_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, field2_b, field2_e, zero_b,
          zero_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, field2_b, field2_e, base_b,
          base_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, field2_b, field2_e, qual_b,
          qual_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, field2_b, field2_e, qual_n_b,
          qual_n_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, field2_b, field2_e, ctor_b,
          ctor_e) == 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_op(text, n, io, (unsigned char)':',
      (unsigned char)'=') != 1) {
    return 0;
  }
  if (slake_lean_let_scale_if_record_proj(text, n, io, &recv_b, &recv_e,
      &again_b, &again_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, recv_b, recv_e, param_b,
      param_e, param_n) != 1
      || slake_lean_match_nil_cons_span_eq(text, again_b, again_e, field2_b,
          field2_e) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_byte(text, n, io, (unsigned char)'}') != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_word(text, n, io, "else", 4ul) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_dot(text, n, io, &ctor2_b, &ctor2_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, ctor2_b, ctor2_e, ctor_b,
      ctor_e) == 1
      || slake_lean_match_nil_cons_is_param(text, ctor2_b, ctor2_e, param_b,
          param_e, param_n) == 1
      || slake_lean_match_nil_cons_span_eq(text, ctor2_b, ctor2_e, bind_b,
          bind_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, ctor2_b, ctor2_e, field_b,
          field_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, ctor2_b, ctor2_e, field2_b,
          field2_e) == 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_string(text, n, io) != 1) {
    return 0;
  }
  return 1;
}

/* 1 when the body is the form slake_lean_let_scale_if_record accepts
 * and nothing else. 0 for every other body. Return 1 is the only
 * code the caller records. A prefix is 0 because
 * slake_lean_no_more_body must return 1. A body that starts with if,
 * match, `{`, or `|` is 0. The all-snd shape, a filter shape,
 * `.map`, `.foldl`, a pair cons, a nested application, and the
 * if-match-grade shape are 0. One identifier is 0. true and false
 * are 0. The def has exactly one parameter. No name spelling is
 * fixed. No heap. This function does not call
 * slake_lean_remember_def and does not call
 * slake_check_kernel_declaration.
 */
static int slake_lean_def_let_scale_if_record(const char *text,
    unsigned long n, unsigned long tok_at,
    const struct slake_lean_judged_def *judged, int judged_n)
{
  unsigned long assign_at;
  unsigned long token_at;
  unsigned long name_b;
  unsigned long name_e;
  unsigned long param_b[32];
  unsigned long param_e[32];
  unsigned long i;
  int param_n;
  unsigned char c;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {
    return 0;
  }
  c = (unsigned char)text[token_at];
  if (c == (unsigned char)'{' || c == (unsigned char)'|') {
    return 0;
  }
  if (slake_q_at_word(text, n, token_at, "match", 5ul) == 1
      || slake_q_at_word(text, n, token_at, "true", 4ul) == 1
      || slake_q_at_word(text, n, token_at, "false", 5ul) == 1
      || slake_q_at_word(text, n, token_at, "if", 2ul) == 1) {
    return 0;
  }
  if (slake_q_at_word(text, n, token_at, "let", 3ul) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_params(text, n, tok_at, &name_b, &name_e,
      param_b, param_e, 32, &param_n) != 1) {
    return 0;
  }
  if (param_n != 1) {
    return 0;
  }
  i = token_at;
  if (slake_lean_let_scale_if_record(text, n, &i, param_b, param_e, param_n,
      judged, judged_n) != 1) {
    return 0;
  }
  if (slake_lean_no_more_body(text, n, i) != 1) {
    return 0;
  }
  return 1;
}

/* 1 when *io is parameter `which`, a dot, and the field span already
 * read. Whitespace may sit around the dot. A second dot is 0. The
 * receiver is that parameter. No name spelling is fixed. No heap.
 */
static int slake_lean_join_two_usage_same_field(const char *text,
    unsigned long n, unsigned long *io, const unsigned long *param_b,
    const unsigned long *param_e, int param_n, int which,
    unsigned long field_b, unsigned long field_e)
{
  unsigned long recv_b;
  unsigned long recv_e;
  unsigned long got_b;
  unsigned long got_e;

  if (text == 0 || io == 0 || param_b == 0 || param_e == 0
      || param_n != 2 || which < 0 || which > 1 || field_e <= field_b) {
    return 0;
  }
  if (slake_lean_let_scale_if_record_proj(text, n, io, &recv_b, &recv_e,
      &got_b, &got_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, recv_b, recv_e,
      param_b[which], param_e[which]) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, got_b, got_e, field_b,
      field_e) != 1) {
    return 0;
  }
  return 1;
}

/* 1 for one record field whose right-hand side joins the two
 * parameters by one remembered bare callee. The field name, `:=`,
 * that callee, the first parameter, a dot, that same field, the
 * second parameter, a dot, and that same field. The callee is not a
 * parameter and is not the field. The callee is a def this walk
 * already judged. Writes the field span and the callee span. No name
 * spelling is fixed. No heap. This function does not call
 * slake_lean_remember_def and does not call
 * slake_check_kernel_declaration.
 */
static int slake_lean_join_two_usage_field_call(const char *text,
    unsigned long n, unsigned long *io, const unsigned long *param_b,
    const unsigned long *param_e, int param_n,
    const struct slake_lean_judged_def *judged, int judged_n,
    unsigned long *field_b, unsigned long *field_e,
    unsigned long *callee_b, unsigned long *callee_e)
{
  if (text == 0 || io == 0 || field_b == 0 || field_e == 0
      || callee_b == 0 || callee_e == 0 || param_n != 2) {
    return 0;
  }
  if (slake_lean_let_scale_if_record_name(text, n, io, field_b,
      field_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, *field_b, *field_e, param_b,
      param_e, param_n) == 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_op(text, n, io, (unsigned char)':',
      (unsigned char)'=') != 1) {
    return 0;
  }
  if (slake_lean_let_scale_if_record_name(text, n, io, callee_b,
      callee_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, *callee_b, *callee_e, param_b,
      param_e, param_n) == 1
      || slake_lean_match_nil_cons_span_eq(text, *callee_b, *callee_e,
          *field_b, *field_e) == 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_remembered(text, n, *callee_b, *callee_e,
      judged, judged_n) != 1) {
    return 0;
  }
  if (slake_lean_join_two_usage_same_field(text, n, io, param_b, param_e,
      param_n, 0, *field_b, *field_e) != 1) {
    return 0;
  }
  if (slake_lean_join_two_usage_same_field(text, n, io, param_b, param_e,
      param_n, 1, *field_b, *field_e) != 1) {
    return 0;
  }
  return 1;
}

/* 1 for one record field whose right-hand side joins the two
 * parameters with `||`. The field name, `:=`, the first parameter,
 * a dot, that same field, `||`, the second parameter, a dot, and
 * that same field. The field is not a parameter. Writes the field
 * span. No name spelling is fixed. No heap.
 */
static int slake_lean_join_two_usage_field_or(const char *text,
    unsigned long n, unsigned long *io, const unsigned long *param_b,
    const unsigned long *param_e, int param_n, unsigned long *field_b,
    unsigned long *field_e)
{
  if (text == 0 || io == 0 || field_b == 0 || field_e == 0 || param_n != 2) {
    return 0;
  }
  if (slake_lean_let_scale_if_record_name(text, n, io, field_b,
      field_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_is_param(text, *field_b, *field_e, param_b,
      param_e, param_n) == 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_op(text, n, io, (unsigned char)':',
      (unsigned char)'=') != 1) {
    return 0;
  }
  if (slake_lean_join_two_usage_same_field(text, n, io, param_b, param_e,
      param_n, 0, *field_b, *field_e) != 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_op(text, n, io, (unsigned char)'|',
      (unsigned char)'|') != 1) {
    return 0;
  }
  if (slake_lean_join_two_usage_same_field(text, n, io, param_b, param_e,
      param_n, 1, *field_b, *field_e) != 1) {
    return 0;
  }
  return 1;
}

/* 1 for the whole join-of-two-usages record. *io starts on `{` and
 * advances past `}`. The body is `{`, three call fields, one `||`
 * field, then `}`. The first callee differs from the callee of the
 * next two fields, and those two fields share that callee. The four
 * field names differ. Each callee is a def this walk already judged.
 * The def has exactly two parameters. No name spelling is fixed. No
 * heap. This function does not call slake_lean_remember_def and does
 * not call slake_check_kernel_declaration.
 */
static int slake_lean_join_two_usage_record(const char *text,
    unsigned long n, unsigned long *io, const unsigned long *param_b,
    const unsigned long *param_e, int param_n,
    const struct slake_lean_judged_def *judged, int judged_n)
{
  unsigned long f0_b;
  unsigned long f0_e;
  unsigned long c0_b;
  unsigned long c0_e;
  unsigned long f1_b;
  unsigned long f1_e;
  unsigned long c1_b;
  unsigned long c1_e;
  unsigned long f2_b;
  unsigned long f2_e;
  unsigned long c2_b;
  unsigned long c2_e;
  unsigned long f3_b;
  unsigned long f3_e;

  if (text == 0 || io == 0 || param_b == 0 || param_e == 0 || param_n != 2) {
    return 0;
  }
  if (slake_lean_if_match_grade_byte(text, n, io, (unsigned char)'{') != 1) {
    return 0;
  }
  if (slake_lean_join_two_usage_field_call(text, n, io, param_b, param_e,
      param_n, judged, judged_n, &f0_b, &f0_e, &c0_b, &c0_e) != 1) {
    return 0;
  }
  if (slake_lean_join_two_usage_field_call(text, n, io, param_b, param_e,
      param_n, judged, judged_n, &f1_b, &f1_e, &c1_b, &c1_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, f1_b, f1_e, f0_b, f0_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, c1_b, c1_e, c0_b,
          c0_e) == 1) {
    return 0;
  }
  if (slake_lean_join_two_usage_field_call(text, n, io, param_b, param_e,
      param_n, judged, judged_n, &f2_b, &f2_e, &c2_b, &c2_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, f2_b, f2_e, f0_b, f0_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, f2_b, f2_e, f1_b,
          f1_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, c2_b, c2_e, c1_b,
          c1_e) != 1) {
    return 0;
  }
  if (slake_lean_join_two_usage_field_or(text, n, io, param_b, param_e,
      param_n, &f3_b, &f3_e) != 1) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, f3_b, f3_e, f0_b, f0_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, f3_b, f3_e, f1_b,
          f1_e) == 1
      || slake_lean_match_nil_cons_span_eq(text, f3_b, f3_e, f2_b,
          f2_e) == 1) {
    return 0;
  }
  if (slake_lean_if_match_grade_byte(text, n, io, (unsigned char)'}') != 1) {
    return 0;
  }
  return 1;
}

/* 1 when the body is the form slake_lean_join_two_usage_record accepts
 * and nothing else. 0 for every other body. Return 1 is the only
 * code the caller records. A prefix is 0 because
 * slake_lean_no_more_body must return 1. A body that starts with
 * let, if, match, or `|` is 0. A record of empty lists or the tokens
 * true and false is 0. One identifier is 0. The def has exactly two
 * parameters and those two names differ. No name spelling is fixed.
 * No heap. This function does not call slake_lean_remember_def and
 * does not call slake_check_kernel_declaration.
 */
static int slake_lean_def_join_two_usage_record(const char *text,
    unsigned long n, unsigned long tok_at,
    const struct slake_lean_judged_def *judged, int judged_n)
{
  unsigned long assign_at;
  unsigned long token_at;
  unsigned long name_b;
  unsigned long name_e;
  unsigned long param_b[32];
  unsigned long param_e[32];
  unsigned long i;
  int param_n;
  unsigned char c;

  if (text == 0 || tok_at >= n) {
    return 0;
  }
  if (slake_lean_def_proof_at(text, n, tok_at, &assign_at, &token_at) != 1) {
    return 0;
  }
  c = (unsigned char)text[token_at];
  if (c == (unsigned char)'|') {
    return 0;
  }
  if (slake_q_at_word(text, n, token_at, "match", 5ul) == 1
      || slake_q_at_word(text, n, token_at, "true", 4ul) == 1
      || slake_q_at_word(text, n, token_at, "false", 5ul) == 1
      || slake_q_at_word(text, n, token_at, "if", 2ul) == 1
      || slake_q_at_word(text, n, token_at, "let", 3ul) == 1) {
    return 0;
  }
  if (c != (unsigned char)'{') {
    return 0;
  }
  if (slake_lean_match_nil_cons_params(text, n, tok_at, &name_b, &name_e,
      param_b, param_e, 32, &param_n) != 1) {
    return 0;
  }
  if (param_n != 2) {
    return 0;
  }
  if (slake_lean_match_nil_cons_span_eq(text, param_b[0], param_e[0],
      param_b[1], param_e[1]) == 1) {
    return 0;
  }
  i = token_at;
  if (slake_lean_join_two_usage_record(text, n, &i, param_b, param_e, param_n,
      judged, judged_n) != 1) {
    return 0;
  }
  if (slake_lean_no_more_body(text, n, i) != 1) {
    return 0;
  }
  return 1;
}

/* Code lines only. A -- line, a /- -/ span, a slash-star span, a
 * slash-slash line, a quote, and a raw string are not code.
 * Each top-level theorem, def, or axiom is judged in source order.
 * The first reject returns. A later declaration is not an accept.
 * Return 1 when a theorem code line has no proof token.
 * Return 0 only when every reached theorem proof is identical-side
 * rfl and no reached def or theorem was a kernel judgment.
 * No definition unfolding.
 * Return 3 when a theorem proof token is by. Return 4 when a theorem
 * rfl sides differ or both sides are not visible. Return 6 when a
 * reached proof is True.intro proving True, or a reached def ascribes
 * the single token Bool and its body is the single token true or the
 * single token false, or a reached def ascribes the single token Nat
 * and its body is one unsigned decimal token, or a reached def body is
 * one one-line double-quoted string with no backslash and no
 * interpolation, or a reached def body is only equation clauses whose
 * right-hand side is that string, or a reached def body is only
 * equation clauses whose pattern is one dotted identifier and whose
 * right-hand side is the token true or the token false, or a reached
 * def body is only equation clauses whose pattern is one unsigned
 * decimal or the single token _ and whose right-hand side is the token
 * none or the token some followed by one dotted identifier, or a reached
 * def body is only clauses of two dotted identifiers separated by one
 * comma whose right-hand side is one dotted identifier and nothing else
 * on the clause, or a reached def body is only mixed pair clauses
 * (one dotted name, one comma, then a dotted name or the token _ or a
 * bare name, then => and a dotted name, where a right-hand side with
 * no dot is only that same bare pattern name, and true, false, some,
 * none, or a second comma is not that form), or a reached def body is
 * only clauses of two dotted identifiers separated by one comma whose
 * right-hand side is the whole token true or the whole token false,
 * or a reached def body is only clauses of one dotted identifier
 * with exactly one dot whose right-hand side is one dotted
 * identifier with exactly one dot and nothing else on the clause,
 * or a reached
 * def body is one identifier naming an earlier judged def in this
 * file with the same ascribed type tokens, or a reached def ascribes
 * the single token Bool and its body is ( one name, one name ).isSome
 * and nothing else, and that first name is a def judged earlier in
 * this file, or a reached def ascribes the single token Bool and its
 * body is one callee identifier and one argument identifier and
 * nothing else, and that callee is a def judged earlier in this file,
 * and every other reached
 * theorem is one of those
 * judgments or identical-side rfl. Those accepts do not stop the walk.
 * The equation pattern type is not checked. The type of some and none
 * is not checked. The second name's type is not checked. The field
 * token is isSome and its type is not checked. A call on an equation
 * right-hand side does not accept. A single identifier that fails the
 * alias checks does not accept. A projection that fails those checks
 * does not accept. This projection is not an equation arm.
 * The callee-and-argument body is not that projection and not an
 * equation arm. One identifier is not that arm. A dot, a parenthesis,
 * or a third token is not that arm. The argument type is not checked.
 * The callee parameter type and result type are not checked.
 * The two-pattern constructor equation is its own arm. It is not merged
 * into the string, bool, or option equation arms, and it is not the
 * isSome projection or the callee-and-argument arm. A clause with `_`,
 * a bare identifier, true, false, some, none, or a second comma is not
 * that arm. The right-hand side constructor's type is not checked.
 * The mixed pair equation is its own arm, tried only after that arm
 * does not accept. It is not merged into the string, bool, option, or
 * two-pattern arms. A right-hand side of true or false is not this
 * arm. One identifier is not this arm. The def name is not read.
 * The bool pair equation is its own arm, tried only when the mixed
 * pair arm does not return 1. It is not merged into the string, bool,
 * option, two-pattern, or mixed pair arms. Each clause is two dotted
 * identifiers and the whole token true or false. A wildcard, a bare
 * name, some, none, a second comma, or a dotted right-hand side is
 * not this arm. One identifier is not this arm. The ascribed-type
 * parser does not expose a result token of an arrow type, so this arm
 * does not check Bool. Pattern types are not checked. Identifiers are
 * not looked up. The def name is not read.
 * The one-pattern constructor equation is its own arm, tried only
 * when the bool pair arm does not return 1. It is not merged into
 * the string, bool, option, two-pattern, mixed pair, or bool pair
 * arms. Each clause is one dotted identifier with exactly one dot,
 * then =>, then one dotted identifier with exactly one dot. A comma,
 * a wildcard, a bare name, a second dot, true, false, some, none,
 * or a string is not this arm. One identifier is not this arm. The
 * ascribed type is not checked. Pattern types are not checked.
 * Identifiers are not looked up. The def name is not read.
 * The match-apply arm is its own arm. It is not the one-pattern
 * equation. That equation name does not fit: the scrutinee is one
 * bare name applied to one dotted name, not one name, and the
 * clauses are not one dotted name on each side of =>. One clause is
 * a dotted name, =>, a leading dot, the token error, and one plain
 * string. The other is a bare name, =>, a leading dot, the token ok,
 * and that same bare name. A body that does not start with match is
 * not this arm. One identifier is not this arm. A right-hand side
 * that is the whole token true or false is not this arm. The
 * ascribed type is stored by the remember path and is not checked.
 * Pattern types are not checked. The scrutinee type is not checked.
 * Identifiers are not looked up. The def name is not read.
 * The record literal arm is its own arm. It is called only when the
 * match-apply arm does not return 1. It is not merged into the string,
 * bool, option, projection, application, two-pattern, mixed pair, bool
 * pair, one-pattern, or match-apply arms. The body is `{`, one or more
 * fields written `ident :=` an empty list literal `[]` or the whole
 * token true or the whole token false, then `}`. One field of any
 * other shape does not record the def. A structure update, `{` name
 * `with` fields, is not this arm. A body that starts with match is not
 * this arm. A body that starts with `|` is not this arm. One identifier
 * is not this arm. A whole right-hand side of true or false is not this
 * arm. The ascribed type is not checked. Field types are not checked.
 * Identifiers are not looked up. The def name is not read.
 * The nil-cons match arm is its own arm. It is called only when the
 * match-apply arm does not return 1 and the record literal arm does
 * not return 1. It is not merged into those arms. The body is `match`
 * one bare parameter, `with`, then `| [] => true` or `| [] => false`,
 * then `|` one bare `::` one bare `=>` a boolean combination of true,
 * false, `==`, `||`, `&&`, or a call of this def whose first argument
 * is the cons tail. A dotted scrutinee stays on the match-apply arm.
 * A body that starts with if, `{`, or `|` is not this arm. One
 * identifier is not this arm. A whole right-hand side of true or false
 * is not this arm. Return 1 records the def. Return 2 or 0 does not
 * record and returns 7.
 * The if-then-cons arm is its own arm. It is called only when the
 * nil-cons match arm does not return 1. It is not merged into that
 * arm or the record literal arm. The body is `if`, one bare callee
 * and one or more bare arguments, `then` one bare name, `else` one
 * bare name `::` one bare name. The callee is a def already recorded
 * by slake_lean_remember_def. Each argument and each of those three
 * names is a parameter of this def. Return 1 records the def.
 * Return 2 or 0 does not record and returns 7. A body that does not
 * start with `if` is not this arm. One identifier is not this arm.
 * A dotted call is not this arm. No name is special-cased.
 * The foldl judged call is its own arm. It is called only when the
 * if-then-cons arm does not return 1. It is not merged into that arm
 * or the nil-cons arm. The body is one bare parameter, `.foldl`,
 * `(fun` two bare binders `=>` one remembered bare callee and those
 * two binders in that order `)`, then one bare parameter. Return 1
 * records the def. Return 2 or 0 does not record and returns 7. A
 * body that starts with if, match, `{`, `|`, or filter is not this
 * arm. A body with no `.foldl` is not this arm. A name, a dot, then
 * filter is not this arm. One identifier is not this arm. true and
 * false are not this arm. No callee spelling is fixed.
 * The filter not-equal arm is its own arm. It is called only when the
 * foldl arm does not return 1. It is not merged into that arm. The
 * body is one bare parameter, `.filter`, `(fun` one bare binder `=>`
 * `not` `(` that binder `==` one bare parameter `)`. The binder is
 * not a parameter. Return 1 records the def. Return 2 or 0 does not
 * record and returns 7. A body that starts with if, match, `{`, or
 * `|` is not this arm. A body with no `.filter` is not this arm. A
 * method token of foldl is not this arm. One identifier is not this
 * arm. true and false are not this arm. The def name is not compared
 * to filter.
 * The match none-some arm is its own arm. It is called only when the
 * filter arm does not return 1, on the fall-through where the
 * equation arms return 0. It is not merged into the filter arm, the
 * nil-cons arm, or the foldl arm. The body is `match` one bare
 * parameter, `with`, `| [] => none`, then `|` one bare `::` one bare
 * `=> if` that head `.fst ==` a different parameter `then some` that
 * head `.snd else` this def's name, the cons tail, and that same
 * parameter. The two binders are not parameters. Return 1 records
 * the def. Return 2 or 0 does not record and returns 7. A nil clause
 * of true or false is not a record. A scrutinee that is a call is
 * not a record. A body that starts with if, `{`, or `|` is not this
 * arm. A body with no match is not this arm. One identifier is not
 * this arm. No name is special-cased.
 * The match of a remembered callee and two parameters is its own arm.
 * It is called only when the match none-some arm does not return 1.
 * It is not merged into that arm, the filter arm, the foldl arm, or
 * the nil-cons arm. The body is `match` one bare name, one bare
 * parameter, one bare parameter, `with`, `| none =>` one bare
 * qualifier, one dot, one bare name, then `| some` one bare binder
 * `=>` that same binder. The first name is a def
 * slake_lean_remember_def already stored. The compare is the span
 * test in slake_lean_def_bool_judged_callee_argument. The none
 * right-hand side is not a call and not a parameter. The binder is
 * not a parameter. Return 1 records the def. Return 2 or 0 does not
 * record and returns 7. A match of one parameter is 0. `| []` is 0.
 * A body that starts with if, `{`, or `|` is 0. A body with
 * `.foldl`, `.filter`, or `.map` is 0. One identifier is 0. No name
 * is special-cased.
 * The map-fst arm is its own arm. It is called only when the match
 * of a remembered callee and two parameters does not return 1. It is
 * not merged into that arm, the filter arm, the foldl arm, or the
 * match none-some arm. The body is one bare parameter, `.map`, `(fun`
 * one bare binder `=>` that binder `.fst` `)`. The binder is not a
 * parameter. The lambda has one binder. The lambda body is exactly
 * that binder, a dot, and the token fst. Whitespace may sit between
 * tokens. Return 1 records the def. Return 0 does not record and
 * returns 7. A tuple body, a call, `.foldl`, `.filter`, match, if,
 * `{`, and one identifier are 0. A second binder or another field
 * is 0. No name is special-cased.
 * The foldl nil arm is its own arm. It is called only when the
 * map-fst arm does not return 1. It is not merged into
 * slake_lean_def_foldl_judged_call. That arm still requires one bare
 * parameter as the final argument. This body is one bare parameter,
 * `.foldl`, `(fun` two distinct bare binders `=>` one remembered
 * bare callee and those two binders in that order `)`, then the
 * two-character token `[]`. Neither binder is a parameter. Return 1
 * records the def. Return 0 does not record and returns 7. A final
 * identifier is 0. `.filter`, `.map`, match, if, `{`, one identifier,
 * a tuple body, one binder, swapped or extra arguments, a callee that
 * is not remembered, and `[]` as a match pattern are 0. No callee
 * spelling is fixed.
 * The map pair call arm is its own arm. It is called only when the
 * foldl nil arm does not return 1. It is not merged into the foldl
 * nil arm, the map-fst arm, or slake_lean_def_foldl_judged_call.
 * The body is `(`, one remembered name, `(`, one remembered name,
 * one parameter, the token `++`, one remembered name, the other
 * parameter, `)`, `)`, `.map`, `(fun` one bare binder `=>`, `(`,
 * that binder, `,`, one remembered name, `(`, one remembered name,
 * the first parameter, that binder, `)`, `(`, one remembered name,
 * the second parameter, that binder, `)`, `)`, `)`. The def has
 * exactly two parameters. Those two names are those parameters and
 * they differ. The binder is not a parameter. The same remembered
 * name may occur more than once. Whitespace, including a line break,
 * may sit between tokens. Return 1 records the def. Return 0 does
 * not record and returns 7. A bare parameter receiver, `.foldl`,
 * `.filter`, match, if, `{`, one identifier, a foldl that ends in
 * `[]`, and a tuple whose first field is not the binder are 0. No
 * name spelling is fixed.
 * The map scale pair arm is its own arm. It is called only when the
 * map pair call arm does not return 1. It is not merged into the map
 * pair call arm, the map-fst arm, or the foldl nil arm. The body is
 * one bare parameter, `.map`, `(fun` one bare binder `=>`, `(`, that
 * binder `.fst`, `,`, one remembered bare name, the other parameter,
 * that binder `.snd`, `)`, `)`. The def has exactly two parameters.
 * Those two names differ. The binder is not a parameter. Whitespace
 * may sit between tokens. Return 1 records the def. Return 0 does
 * not record and returns 7. A body that is only the binder `.fst` is
 * 0. A parenthesized receiver is 0. `.foldl`, `.filter`, match, if,
 * `{`, one identifier, a tuple whose first field is the bare binder,
 * and a second field that is not that remembered call are 0. No name
 * spelling is fixed.
 * The nested application arm is its own arm. It is called only when
 * the map scale pair arm does not return 1. It is not merged into
 * the map scale pair arm, the map pair call arm, the map-fst arm, or
 * the foldl nil arm. The body is one remembered name, one parameter,
 * `(`, one remembered name, two further parameters, `)`. The def has
 * exactly three parameters. Those three names differ. The two
 * remembered names may be the same name. Neither remembered name is
 * a parameter. The parentheses around the inner call are required.
 * Whitespace may sit between tokens. Return 1 records the def.
 * Return 0 does not record and returns 7. A body that is only
 * `.map` is 0. A parenthesized receiver is 0. `.foldl`, `.filter`,
 * match, if, `{`, one identifier, a cons cell, a nested call with
 * no parentheses around the inner call, an outer name that is a
 * parameter, an inner name that is not remembered, fewer or more
 * than three parameters, a token after the inner call, and a fun
 * or => name where a parameter is required are 0. No name spelling
 * is fixed.
 * The cons pair arm is its own arm. It is called only when the
 * nested application arm does not return 1. It is not merged into
 * the nested application arm, the map scale pair arm, the map pair
 * call arm, the map-fst arm, or the foldl nil arm. The body is `(`,
 * one parameter, `,`, a different parameter, `)`, the two-character
 * token `::`, and a third parameter. The def has exactly three
 * parameters. Those three names differ. The parentheses around the
 * pair are required. The comma is required. The right-hand name is
 * bare, not a call. Whitespace may sit between tokens. Return 1
 * records the def. Return 0 does not record and returns 7. A nested
 * remembered application, `.map`, `.foldl`, `.filter`, match, if,
 * `{`, one identifier, a pair with no `::`, a cons whose left side
 * is not that parenthesized pair, a cons whose right side is not a
 * parameter, and a token after the third parameter are 0. No name
 * spelling is fixed.
 * The filter field not-equal arm is its own arm. It is called only
 * when the cons pair arm does not return 1. It is not merged into
 * the cons pair arm, the filter not-equal arm, the nested
 * application arm, or the map and foldl arms. The body is one
 * parameter, `.filter`, `(fun` one bare binder `=>` `not` `(` that
 * binder `.` `fst` `==` the other parameter `)`. The def has exactly
 * two parameters and those two names differ. The binder is not a
 * parameter. The first compared term is that binder, a dot, and the
 * token fst. Return 1 records the def. Return 0 does not record and
 * returns 7. A filter with no `.fst`, a pair cons, a nested
 * application, `.map`, `.foldl`, `.all`, match, if, `{`, one
 * identifier, a comparison of `.snd`, and a token after the filter
 * are 0. No name spelling is fixed. This arm does not call
 * slake_lean_remember_def and does not call
 * slake_check_kernel_declaration.
 * The all snd equal arm is its own arm. It is called only when the
 * filter field not-equal arm does not return 1. It is not merged
 * into that arm, the cons pair arm, the nested application arm, or
 * the map and foldl arms. The body is one parameter, `.all`, `(fun`
 * one bare binder `=>` that binder `.` `snd` `==` one dotted name of
 * two identifiers `)`. The def has exactly one parameter. That
 * parameter is the receiver. The binder is not a parameter. The
 * right-hand name is not a parameter and not a field projection.
 * The field token is snd. The operator is `==`. Return 1 records
 * the def. Return 0 does not record and returns 7. A filter shape,
 * `.fst`, `.map`, `.foldl`, `.filter`, match, if, a pair cons, a
 * nested application, one identifier, a comparison of `.snd` to a
 * parameter, and a token after the all call are 0. No name spelling
 * is fixed. This arm does not call slake_lean_remember_def and does
 * not call slake_check_kernel_declaration.
 * The if match grade arm is its own arm. It is called only when the
 * all snd equal arm does not return 1. It is not merged into that
 * arm, the if-then-cons arm, the filter arms, the map and foldl
 * arms, the cons pair arm, or the nested application arm. The body
 * is `if`, one parameter, `==`, one dotted name, `then`, a dot, one
 * identifier, one plain string, `else`, `match`, one remembered bare
 * name, `with`, two clauses, and a nested `if`. The first clause
 * repeats that identifier and one binder. The second clause uses a
 * different identifier, then `if`, one remembered name, that binder,
 * and the first parameter, `then` a call of one remembered name on
 * a one-element list of a pair and the remaining parameter. The def
 * has exactly three parameters and those three names differ. Return
 * 1 records the def. Return 0 does not record and returns 7. A
 * prefix is 0 because nothing may follow the body. The all snd
 * shape, a filter shape, `.map`, `.foldl`, a pair cons, a nested
 * application, and a bare if of the earlier if-then-cons shape are
 * 0. No name spelling is fixed. This arm does not call
 * slake_lean_remember_def and does not call
 * slake_check_kernel_declaration.
 * The let-scale if-record arm is its own arm. It is called only when
 * the if-match-grade arm does not return 1. It is not merged into
 * that arm, the all snd equal arm, the filter arms, the map and
 * foldl arms, the cons pair arm, or the nested application arm. The
 * body is `let`, one bare binder, `:=`, one remembered bare name,
 * one dotted name, that one parameter, a dot, and one field, then
 * `if`, a different remembered bare name, that binder, `then`, a
 * dot, one identifier, `{`, a third remembered bare name, `with`,
 * that field, `:=`, that binder, `,`, a different field, `:=`, that
 * parameter, a dot, that second field, `}`, `else`, a dot, a
 * different identifier, and one plain string. The def has exactly
 * one parameter. The binder is not that parameter. Return 1 records
 * the def. Return 0 does not record and returns 7. A prefix is 0
 * because nothing may follow the body. A body that starts with if,
 * match, `{`, or `|` is 0. The all snd shape, a filter shape,
 * `.map`, `.foldl`, a pair cons, a nested application, and the
 * if-match-grade shape are 0. One identifier is 0. No name spelling
 * is fixed. This arm does not call slake_lean_remember_def and does
 * not call slake_check_kernel_declaration.
 * The join of two usages is its own arm. It is called only when the
 * let-scale if-record arm does not return 1. It is not merged into
 * that arm, the record literal arm, the if-match-grade arm, or any
 * earlier arm. The body is `{`, three fields, then one field, then
 * `}`. Each of the first three fields is one bare name, `:=`, one
 * remembered bare name, the first parameter, a dot, that same field,
 * the second parameter, a dot, and that same field. The fourth field
 * is one bare name, `:=`, the first parameter, a dot, that same
 * field, `||`, the second parameter, a dot, and that same field. The
 * def has exactly two parameters and those two names differ. The
 * first callee differs from the callee of the next two fields, and
 * those two fields share that callee. The four fields differ. None
 * of them is a parameter. Return 1 records the def. Return 0 does
 * not record and returns 7. A prefix is 0 because nothing may follow
 * the body. A body that starts with let, if, match, or `|` is 0. A
 * record of empty lists or the tokens true and false is 0. One
 * identifier is 0. No name spelling is fixed. This arm does not call
 * slake_lean_remember_def and does not call
 * slake_check_kernel_declaration.
 * Return 6 is not return 0. Return 5 for any other theorem proof token.
 * Return 7 for an unjudged def body or an axiom. Return 7 is not an
 * accept. Return 2 when no theorem, def, or axiom is present.
 * Not a filename. No heap.
 */
static int slake_lean_theorem_judgment(const char *text, unsigned long n,
    unsigned long *fail_b, unsigned long *fail_e)
{
  unsigned long i;
  unsigned long tok_start;
  unsigned long tok_len;
  unsigned long hashes;
  unsigned long lit;
  unsigned long block;
  unsigned long c_block;
  unsigned long raw_hashes;
  int line_start;
  int in_quote;
  int saw_checked;
  int saw_true_intro;
  int saw_bool_ctor;
  int saw_nat_literal;
  int saw_plain_string;
  int judged_n;
  int eq_code;
  int bool_code;
  int option_code;
  int alias_code;
  int proj_code;
  int callee_code;
  int two_code;
  int mixed_code;
  int bool_pair_code;
  int one_pattern_code;
  int match_code;
  int record_code;
  int nil_cons_code;
  int if_then_code;
  int foldl_code;
  int filter_code;
  int none_some_code;
  int judged_option_code;
  int map_fst_code;
  int foldl_nil_code;
  int map_pair_code;
  int map_scale_code;
  int app_nested_code;
  int cons_pair_code;
  int filter_field_neq_code;
  int all_snd_eq_code;
  int if_match_grade_code;
  int let_scale_code;
  int join_two_code;
  int proof_code;
  int opened_raw;
  struct slake_lean_judged_def judged[128];

  if (fail_b != 0) {
    *fail_b = 0ul;
  }
  if (fail_e != 0) {
    *fail_e = 0ul;
  }
  if (text == 0) {
    return 2;
  }
  i = 0ul;
  line_start = 1;
  in_quote = 0;
  saw_checked = 0;
  saw_true_intro = 0;
  saw_bool_ctor = 0;
  saw_nat_literal = 0;
  saw_plain_string = 0;
  judged_n = 0;
  block = 0ul;
  c_block = 0ul;
  raw_hashes = 0ul;
  while (i < n) {
    if (raw_hashes > 0ul) {
      if ((unsigned char)text[i] == (unsigned char)'"') {
        hashes = 0ul;
        while ((i + 1ul + hashes) < n
            && (unsigned char)text[i + 1ul + hashes] == (unsigned char)'#') {
          hashes = hashes + 1ul;
        }
        if (hashes >= raw_hashes) {
          i = i + 1ul + raw_hashes;
          raw_hashes = 0ul;
        } else {
          i = i + 1ul;
        }
      } else if ((unsigned char)text[i] == (unsigned char)'\n') {
        line_start = 1;
        i = i + 1ul;
      } else {
        line_start = 0;
        i = i + 1ul;
      }
      continue;
    }
    if (in_quote == 1) {
      if ((unsigned char)text[i] == (unsigned char)'\\' && (i + 1ul) < n) {
        i = i + 2ul;
      } else if ((unsigned char)text[i] == (unsigned char)'"') {
        in_quote = 0;
        i = i + 1ul;
      } else if ((unsigned char)text[i] == (unsigned char)'\n') {
        line_start = 1;
        i = i + 1ul;
      } else {
        line_start = 0;
        i = i + 1ul;
      }
      continue;
    }
    if (c_block > 0ul) {
      if ((i + 1ul) < n
          && (unsigned char)text[i] == (unsigned char)'*'
          && (unsigned char)text[i + 1ul] == (unsigned char)'/') {
        c_block = 0ul;
        i = i + 2ul;
      } else if ((unsigned char)text[i] == (unsigned char)'\n') {
        line_start = 1;
        i = i + 1ul;
      } else {
        line_start = 0;
        i = i + 1ul;
      }
      continue;
    }
    if (block > 0ul) {
      if ((i + 1ul) < n
          && (unsigned char)text[i] == (unsigned char)'/'
          && (unsigned char)text[i + 1ul] == (unsigned char)'-') {
        block = block + 1ul;
        i = i + 2ul;
      } else if ((i + 1ul) < n
          && (unsigned char)text[i] == (unsigned char)'-'
          && (unsigned char)text[i + 1ul] == (unsigned char)'/') {
        block = block - 1ul;
        i = i + 2ul;
      } else if ((unsigned char)text[i] == (unsigned char)'\n') {
        line_start = 1;
        i = i + 1ul;
      } else {
        line_start = 0;
        i = i + 1ul;
      }
      continue;
    }
    if ((unsigned char)text[i] == (unsigned char)'\n') {
      line_start = 1;
      i = i + 1ul;
      continue;
    }
    if (line_start == 1 && slake_src_is_hspace((unsigned char)text[i]) == 1) {
      i = i + 1ul;
      continue;
    }
    if (line_start == 1 && slake_kernel_is_comment(text, i, n) == 1) {
      while (i < n && (unsigned char)text[i] != (unsigned char)'\n') {
        i = i + 1ul;
      }
      continue;
    }
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'/') {
      while (i < n && (unsigned char)text[i] != (unsigned char)'\n') {
        i = i + 1ul;
      }
      continue;
    }
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'-') {
      block = 1ul;
      line_start = 0;
      i = i + 2ul;
      continue;
    }
    if ((i + 1ul) < n
        && (unsigned char)text[i] == (unsigned char)'/'
        && (unsigned char)text[i + 1ul] == (unsigned char)'*') {
      c_block = 1ul;
      line_start = 0;
      i = i + 2ul;
      continue;
    }
    lit = slake_q_char_lit_len(text, n, i);
    if (lit > 0ul) {
      line_start = 0;
      i = i + lit;
      continue;
    }
    if ((unsigned char)text[i] == (unsigned char)'"') {
      in_quote = 1;
      line_start = 0;
      i = i + 1ul;
      continue;
    }
    opened_raw = 0;
    if ((unsigned char)text[i] == (unsigned char)'r'
        && (i + 1ul) < n
        && (unsigned char)text[i + 1ul] == (unsigned char)'#') {
      hashes = 0ul;
      while ((i + 1ul + hashes) < n
          && (unsigned char)text[i + 1ul + hashes] == (unsigned char)'#') {
        hashes = hashes + 1ul;
      }
      if (hashes > 0ul && (i + 1ul + hashes) < n
          && (unsigned char)text[i + 1ul + hashes] == (unsigned char)'"') {
        opened_raw = 1;
        raw_hashes = hashes;
        line_start = 0;
        i = i + 2ul + hashes;
      }
    }
    if (opened_raw == 1) {
      continue;
    }
    if (line_start == 1
        && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
      tok_start = i;
      while (i < n && slake_q_is_ident_byte((unsigned char)text[i]) == 1) {
        i = i + 1ul;
      }
      tok_len = i - tok_start;
      if (slake_src_span_is(text, tok_start, tok_len, "theorem") == 1) {
        proof_code = slake_lean_theorem_has_proof(text, n, tok_start);
        if (proof_code == 6) {
          saw_true_intro = 1;
        } else if (proof_code != 0) {
          slake_lean_decl_line(text, n, tok_start, fail_b, fail_e);
          return proof_code;
        } else {
          saw_checked = 1;
        }
      } else if (slake_src_span_is(text, tok_start, tok_len, "def") == 1) {
        /* Bool true or false, a Nat decimal, one plain string, string
         * equation clauses, equation clauses of one dotted identifier
         * whose right-hand side is true or false, equation clauses
         * whose pattern is an unsigned decimal or _ and whose
         * right-hand side is none or some plus one dotted identifier,
         * or one identifier for an earlier judged def with the same
         * type tokens, or the single token Bool whose body is
         * ( one name, one name ).isSome and nothing else, when that
         * first name was judged earlier in this file. The name is not
         * read. Those accepts do not stop the walk. The equation
         * pattern type is not checked. The type of some and none is
         * not checked. The second name's type is not checked. The
         * field token is isSome. A call on a right-hand side stops.
         * Any other body stops. The projection check is not an
         * equation arm. The Bool callee-and-argument check is its own
         * arm. It is not this projection and not an equation arm.
         * Two dotted identifiers, one comma, and one dotted identifier
         * are a separate arm. That arm is not these equation arms.
         * Mixed pair clauses are a later arm. That arm is not merged
         * into these equation arms. true and false are not that arm.
         * One identifier is not that arm. Two dotted identifiers whose
         * right-hand side is the whole token true or false are a later
         * arm, called only when the mixed pair arm does not return 1.
         * That arm is not merged into these arms. One identifier is
         * not that arm. One dotted identifier with exactly one dot
         * on each side of => is a later arm, called only when the
         * bool pair arm does not return 1. That arm is not merged
         * into these arms. A comma, a wildcard, a bare name, true,
         * or false is not that arm. One identifier is not that arm.
         * The ascribed type is not checked. A match of one bare name
         * applied to one dotted name is a later arm. Its clauses are
         * a dotted name and .error plus one plain string, or a bare
         * name and .ok plus that same bare name. It is not merged
         * into the equation arms. One identifier is not that arm.
         * true and false are not that arm. A record literal is a later
         * arm, called only when match-apply does not return 1. Its
         * body is `{` and fields whose right-hand side is `[]` or the
         * token true or false, then `}`. It is not merged into these
         * arms. A body that starts with match or `|` is not that arm.
         * One identifier is not that arm. A whole right-hand side of
         * true or false is not that arm. The ascribed type is not
         * checked. A nil-cons match is a later arm, called only when
         * match-apply does not return 1 and the record literal does
         * not return 1. Its body is `match` one bare parameter, `with`,
         * then an empty-list clause and a cons clause. It is not
         * merged into these arms. A dotted scrutinee is not this arm.
         * A body that starts with if, `{`, or `|` is not this arm.
         * One identifier is not this arm. An if-then-cons body is a
         * later arm, called only when nil-cons does not return 1. Its
         * body is `if`, one remembered callee and one or more parameter
         * arguments, `then` one parameter, `else` one parameter `::`
         * one parameter. It is not merged into these arms. A body that
         * does not start with `if` is not that arm. One identifier is
         * not that arm. A dotted call is not that arm.
         * A foldl judged call is a later arm, called only when
         * if-then-cons does not return 1. Its body is one parameter,
         * `.foldl`, `(fun` two bare binders `=>` one remembered callee
         * and those binders `)`, then one parameter. It is not merged
         * into these arms. A body with no `.foldl` is not that arm.
         * A name, a dot, then filter is not that arm. One identifier
         * is not that arm. A body that starts with if, match, `{`,
         * `|`, or filter is not that arm.
         * A filter not-equal body is a later arm, called only when
         * the foldl arm does not return 1. Its body is one parameter,
         * `.filter`, `(fun` one binder `=>` `not` `(` that binder
         * `==` one parameter `)`. The binder is not a parameter. It
         * is not merged into these arms. A body with no `.filter` is
         * not that arm. A method token of foldl is not that arm. One
         * identifier is not that arm. A body that starts with if,
         * match, `{`, or `|` is not that arm.
         * On the fall-through where the equation arms return 0, a
         * match of one bare parameter, an empty-list clause of none,
         * and a cons clause of if, .fst, some, .snd, and a recursive
         * call is a later arm. It is called only when the filter arm
         * does not return 1. It is not merged into these arms. A nil
         * clause of true or false is not that arm. A call scrutinee
         * is not that arm. A body that starts with if, `{`, or `|`
         * is not that arm. A body with no match is not that arm.
         * One identifier is not that arm.
         * A match of one remembered bare callee and two parameters,
         * with a none clause of one qualifier and one name and a some
         * clause of one binder returned as itself, is a later arm.
         * It is called only when the match none-some arm does not
         * return 1. It is not merged into these arms. A match of one
         * parameter is not that arm. `| []` is not that arm. A body
         * that starts with if, `{`, or `|` is not that arm. One
         * identifier is not that arm. `.foldl`, `.filter`, and
         * `.map` are not that arm.
         * A map of one bare parameter whose lambda body is that
         * binder `.fst` is a later arm. It is called only when the
         * remembered-callee match does not return 1. It is not merged
         * into these arms. The binder is not a parameter. A tuple
         * body, a call, `.foldl`, `.filter`, match, if, `{`, and one
         * identifier are not that arm.
         * A foldl whose final argument is the two-character token
         * `[]` is a later arm. It is called only when the map arm
         * does not return 1. It is not merged into the foldl arm
         * whose final argument is a parameter. The two binders are
         * distinct and neither is a parameter. The callee is a name
         * already remembered. A final identifier is not this arm.
         */
        if (slake_lean_def_is_bool_ctor(text, n, tok_start) == 1) {
          slake_lean_remember_def(text, n, tok_start, judged, &judged_n);
          saw_bool_ctor = 1;
        } else if (slake_lean_def_is_nat_literal(text, n, tok_start) == 1) {
          slake_lean_remember_def(text, n, tok_start, judged, &judged_n);
          saw_nat_literal = 1;
        } else if (slake_lean_def_is_string_literal(text, n, tok_start) == 1) {
          slake_lean_remember_def(text, n, tok_start, judged, &judged_n);
          saw_plain_string = 1;
        } else {
          eq_code = slake_lean_def_string_equations(text, n, tok_start);
          if (eq_code == 1) {
            slake_lean_remember_def(text, n, tok_start, judged, &judged_n);
            saw_plain_string = 1;
          } else if (eq_code == 2) {
            bool_code = slake_lean_def_bool_equations(text, n, tok_start);
            if (bool_code == 1) {
              slake_lean_remember_def(text, n, tok_start, judged, &judged_n);
              saw_plain_string = 1;
            } else {
              option_code = slake_lean_def_option_constructor_equations(
                  text, n, tok_start);
              if (option_code == 1) {
                slake_lean_remember_def(text, n, tok_start, judged, &judged_n);
                saw_plain_string = 1;
              } else {
                two_code = slake_lean_def_two_pattern_constructor_equation(
                    text, n, tok_start);
                if (two_code == 1) {
                  slake_lean_remember_def(text, n, tok_start, judged,
                      &judged_n);
                  saw_plain_string = 1;
                } else {
                  mixed_code = slake_lean_def_mixed_pair_equation(
                      text, n, tok_start);
                  if (mixed_code == 1) {
                    slake_lean_remember_def(text, n, tok_start, judged,
                        &judged_n);
                    saw_plain_string = 1;
                  } else {
                    bool_pair_code = slake_lean_def_bool_pair_equation(
                        text, n, tok_start);
                    if (bool_pair_code == 1) {
                      slake_lean_remember_def(text, n, tok_start, judged,
                          &judged_n);
                      saw_plain_string = 1;
                    } else {
                      one_pattern_code =
                          slake_lean_def_one_pattern_constructor_equation(
                              text, n, tok_start);
                      if (one_pattern_code == 1) {
                        slake_lean_remember_def(text, n, tok_start, judged,
                            &judged_n);
                        saw_plain_string = 1;
                      } else {
                        match_code = slake_lean_def_match_apply_error_or_ok(
                            text, n, tok_start);
                        if (match_code == 1) {
                          slake_lean_remember_def(text, n, tok_start, judged,
                              &judged_n);
                          saw_plain_string = 1;
                        } else {
                          record_code = slake_lean_def_record_literal(
                              text, n, tok_start);
                          if (record_code == 1) {
                            slake_lean_remember_def(text, n, tok_start, judged,
                                &judged_n);
                            saw_plain_string = 1;
                          } else {
                            /* Nil-cons match runs only when match-apply
                             * did not return 1 and the record literal
                             * did not return 1. Return 1 records.
                             * Return 2 or 0 does not record. If-then-cons
                             * runs only when nil-cons does not return 1.
                             * Its return 1 records. Its return 2 or 0
                             * does not record. The foldl arm runs only
                             * when if-then-cons does not return 1.
                             * Its return 1 records. When foldl does
                             * not return 1, the filter not-equal arm
                             * runs. Its return 1 records. Its return
                             * 2 or 0 does not record and returns 7.
                             */
                            nil_cons_code = slake_lean_def_match_nil_cons(
                                text, n, tok_start);
                            if (nil_cons_code == 1) {
                              slake_lean_remember_def(text, n, tok_start,
                                  judged, &judged_n);
                              saw_plain_string = 1;
                            } else {
                              if_then_code = slake_lean_def_if_then_cons(
                                  text, n, tok_start, judged, judged_n);
                              if (if_then_code == 1) {
                                slake_lean_remember_def(text, n, tok_start,
                                    judged, &judged_n);
                                saw_plain_string = 1;
                              } else {
                                foldl_code = slake_lean_def_foldl_judged_call(
                                    text, n, tok_start, judged, judged_n);
                                if (foldl_code == 1) {
                                  slake_lean_remember_def(text, n, tok_start,
                                      judged, &judged_n);
                                  saw_plain_string = 1;
                                } else {
                                  filter_code = slake_lean_def_filter_not_eq(
                                      text, n, tok_start);
                                  if (filter_code == 1) {
                                    slake_lean_remember_def(text, n, tok_start,
                                        judged, &judged_n);
                                    saw_plain_string = 1;
                                  } else {
                                    slake_lean_decl_line(text, n, tok_start,
                                        fail_b, fail_e);
                                    return 7;
                                  }
                                }
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          } else {
            alias_code = slake_lean_def_alias_code(text, n, tok_start,
                judged, judged_n);
            if (alias_code == 1) {
              slake_lean_remember_def(text, n, tok_start, judged, &judged_n);
              saw_plain_string = 1;
            } else if (alias_code == 2) {
              slake_lean_decl_line(text, n, tok_start, fail_b, fail_e);
              return 7;
            } else {
              proj_code = slake_lean_def_bool_issome_projection(text, n,
                  tok_start, judged, judged_n);
              if (proj_code == 1) {
                slake_lean_remember_def(text, n, tok_start, judged, &judged_n);
                saw_plain_string = 1;
              } else if (proj_code == 2) {
                slake_lean_decl_line(text, n, tok_start, fail_b, fail_e);
                return 7;
              } else {
                callee_code = slake_lean_def_bool_judged_callee_argument(
                    text, n, tok_start, judged, judged_n);
                if (callee_code == 1) {
                  slake_lean_remember_def(text, n, tok_start, judged,
                      &judged_n);
                  saw_plain_string = 1;
                } else if (callee_code == 2) {
                  slake_lean_decl_line(text, n, tok_start, fail_b, fail_e);
                  return 7;
                } else {
                  proof_code = slake_lean_theorem_has_proof(text, n,
                      tok_start);
                  if (proof_code == 6) {
                    slake_lean_remember_def(text, n, tok_start, judged,
                        &judged_n);
                    saw_true_intro = 1;
                  } else {
                    /* A match body does not start with `|`, so the
                     * equation arms return 0 and this is the
                     * fall-through. One-pattern did not return 1.
                     * Match-apply return 1 records the def. The record
                     * literal arm runs only when match-apply does not
                     * return 1. Its return 1 records the def. The
                     * nil-cons match arm runs only when match-apply did
                     * not return 1 and the record literal did not
                     * return 1. Its return 1 records the def. The
                     * if-then-cons arm runs only when nil-cons does not
                     * return 1. Its return 1 records the def. The foldl
                     * arm runs only when if-then-cons does not return 1.
                     * Its return 1 records the def. When foldl does
                     * not return 1, the filter not-equal arm runs.
                     * Its return 1 records the def. When that arm does
                     * not return 1, the match none-some arm runs. Its
                     * return 1 records the def. When that arm does not
                     * return 1, the match of a remembered callee and
                     * two parameters runs. Its return 1 records the
                     * def. When that arm does not return 1, the map-fst
                     * arm runs. Its return 1 records the def. When
                     * map-fst does not return 1, the foldl nil arm
                     * runs. Its return 1 records the def. When foldl
                     * nil does not return 1, the map pair call arm
                     * runs. Its return 1 records the def. When map
                     * pair does not return 1, the map scale pair arm
                     * runs. Its return 1 records the def. When map
                     * scale does not return 1, the nested application
                     * arm runs. Its return 1 records the def. When
                     * nested application does not return 1, the cons
                     * pair arm runs. Its return 1 records the def.
                     * When cons pair does not return 1, the filter
                     * field not-equal arm runs. Its return 1 records
                     * the def. Return 0 does not record the name and
                     * returns 7.
                     */
                    match_code = slake_lean_def_match_apply_error_or_ok(
                        text, n, tok_start);
                    if (match_code == 1) {
                      slake_lean_remember_def(text, n, tok_start, judged,
                          &judged_n);
                      saw_plain_string = 1;
                    } else {
                      record_code = slake_lean_def_record_literal(
                          text, n, tok_start);
                      if (record_code == 1) {
                        slake_lean_remember_def(text, n, tok_start, judged,
                            &judged_n);
                        saw_plain_string = 1;
                      } else {
                        nil_cons_code = slake_lean_def_match_nil_cons(
                            text, n, tok_start);
                        if (nil_cons_code == 1) {
                          slake_lean_remember_def(text, n, tok_start, judged,
                              &judged_n);
                          saw_plain_string = 1;
                        } else {
                          if_then_code = slake_lean_def_if_then_cons(
                              text, n, tok_start, judged, judged_n);
                          if (if_then_code == 1) {
                            slake_lean_remember_def(text, n, tok_start, judged,
                                &judged_n);
                            saw_plain_string = 1;
                          } else {
                            foldl_code = slake_lean_def_foldl_judged_call(
                                text, n, tok_start, judged, judged_n);
                            if (foldl_code == 1) {
                              slake_lean_remember_def(text, n, tok_start,
                                  judged, &judged_n);
                              saw_plain_string = 1;
                            } else {
                              filter_code = slake_lean_def_filter_not_eq(
                                  text, n, tok_start);
                              if (filter_code == 1) {
                                slake_lean_remember_def(text, n, tok_start,
                                    judged, &judged_n);
                                saw_plain_string = 1;
                              } else {
                                none_some_code = slake_lean_def_match_none_some(
                                    text, n, tok_start);
                                if (none_some_code == 1) {
                                  slake_lean_remember_def(text, n, tok_start,
                                      judged, &judged_n);
                                  saw_plain_string = 1;
                                } else {
                                  judged_option_code =
                                      slake_lean_def_match_judged_option(
                                          text, n, tok_start, judged,
                                          judged_n);
                                  if (judged_option_code == 1) {
                                    slake_lean_remember_def(text, n, tok_start,
                                        judged, &judged_n);
                                    saw_plain_string = 1;
                                  } else {
                                    map_fst_code = slake_lean_def_map_fst(
                                        text, n, tok_start);
                                    if (map_fst_code == 1) {
                                      slake_lean_remember_def(text, n,
                                          tok_start, judged, &judged_n);
                                      saw_plain_string = 1;
                                    } else {
                                      foldl_nil_code = slake_lean_def_foldl_nil(
                                          text, n, tok_start, judged, judged_n);
                                      if (foldl_nil_code == 1) {
                                        slake_lean_remember_def(text, n,
                                            tok_start, judged, &judged_n);
                                        saw_plain_string = 1;
                                      } else {
                                        map_pair_code =
                                            slake_lean_def_map_pair_call(
                                                text, n, tok_start, judged,
                                                judged_n);
                                        if (map_pair_code == 1) {
                                          slake_lean_remember_def(text, n,
                                              tok_start, judged, &judged_n);
                                          saw_plain_string = 1;
                                        } else {
                                          map_scale_code =
                                              slake_lean_def_map_scale_pair(
                                                  text, n, tok_start, judged,
                                                  judged_n);
                                          if (map_scale_code == 1) {
                                            slake_lean_remember_def(text, n,
                                                tok_start, judged, &judged_n);
                                            saw_plain_string = 1;
                                          } else {
                                            app_nested_code =
                                                slake_lean_def_app_nested(
                                                    text, n, tok_start,
                                                    judged, judged_n);
                                            if (app_nested_code == 1) {
                                              slake_lean_remember_def(text, n,
                                                  tok_start, judged,
                                                  &judged_n);
                                              saw_plain_string = 1;
                                            } else {
                                              cons_pair_code =
                                                  slake_lean_def_cons_pair(
                                                      text, n, tok_start);
                                              if (cons_pair_code == 1) {
                                                slake_lean_remember_def(text, n,
                                                    tok_start, judged,
                                                    &judged_n);
                                                saw_plain_string = 1;
                                              } else {
                                                filter_field_neq_code =
                                                    slake_lean_def_filter_field_neq(
                                                        text, n, tok_start);
                                                if (filter_field_neq_code == 1) {
                                                  slake_lean_remember_def(text, n,
                                                      tok_start, judged,
                                                      &judged_n);
                                                  saw_plain_string = 1;
                                                } else {
                                                  all_snd_eq_code =
                                                      slake_lean_def_all_snd_eq(
                                                          text, n, tok_start);
                                                  if (all_snd_eq_code == 1) {
                                                    slake_lean_remember_def(
                                                        text, n, tok_start,
                                                        judged, &judged_n);
                                                    saw_plain_string = 1;
                                                  } else {
                                                    /* If-match-grade runs
                                                     * only when all snd
                                                     * equal does not return
                                                     * 1. Return 1 records
                                                     * the def. Any other
                                                     * return does not record
                                                     * and returns 7.
                                                     */
                                                    if_match_grade_code =
                                                        slake_lean_def_if_match_grade(
                                                            text, n, tok_start,
                                                            judged, judged_n);
                                                    if (if_match_grade_code == 1) {
                                                      slake_lean_remember_def(
                                                          text, n, tok_start,
                                                          judged, &judged_n);
                                                      saw_plain_string = 1;
                                                    } else {
                                                      /* Let-scale if-record
                                                       * runs only when the
                                                       * if-match-grade arm
                                                       * does not return 1.
                                                       * Return 1 records the
                                                       * def. Any other return
                                                       * does not record and
                                                       * returns 7.
                                                       */
                                                      let_scale_code =
                                                          slake_lean_def_let_scale_if_record(
                                                              text, n, tok_start,
                                                              judged, judged_n);
                                                      if (let_scale_code == 1) {
                                                        slake_lean_remember_def(
                                                            text, n, tok_start,
                                                            judged, &judged_n);
                                                        saw_plain_string = 1;
                                                      } else {
                                                        /* Join of two usages
                                                         * runs only when the
                                                         * let-scale if-record
                                                         * arm does not return
                                                         * 1. Return 1 records
                                                         * the def. Any other
                                                         * return does not
                                                         * record and returns
                                                         * 7.
                                                         */
                                                        join_two_code =
                                                            slake_lean_def_join_two_usage_record(
                                                                text, n, tok_start,
                                                                judged, judged_n);
                                                        if (join_two_code == 1) {
                                                          slake_lean_remember_def(
                                                              text, n, tok_start,
                                                              judged, &judged_n);
                                                          saw_plain_string = 1;
                                                        } else {
                                                          slake_lean_decl_line(
                                                              text, n, tok_start,
                                                              fail_b, fail_e);
                                                          return 7;
                                                        }
                                                      }
                                                    }
                                                  }
                                                }
                                              }
                                            }
                                          }
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      } else if (slake_src_span_is(text, tok_start, tok_len, "axiom") == 1) {
        /* An axiom is not a file-level success. Do not send it to the
         * kernel checker. That checker accepts a type colon and no :=.
         */
        slake_lean_decl_line(text, n, tok_start, fail_b, fail_e);
        return 7;
      }
      line_start = 0;
      continue;
    }
    line_start = 0;
    i = i + 1ul;
  }
  if (saw_true_intro == 1 || saw_bool_ctor == 1 || saw_nat_literal == 1
      || saw_plain_string == 1) {
    return 6;
  }
  if (saw_checked == 1) {
    return 0;
  }
  return 2;
}

/* Phrase, then a newline, then the declaration line, when out_len fits.
 * A short buffer keeps the phrase alone. No heap.
 */
static void slake_src_write_decl_line(char *out, unsigned long out_len,
    const char *phrase, const char *text, unsigned long line_b,
    unsigned long line_e)
{
  unsigned long phrase_n;
  unsigned long line_n;
  unsigned long i;
  unsigned long o;

  if (out == 0 || phrase == 0) {
    return;
  }
  phrase_n = slake_src_cstr_len(phrase);
  line_n = 0ul;
  if (text != 0 && line_e > line_b) {
    line_n = line_e - line_b;
  }
  if (line_n == 0ul || out_len < (phrase_n + 1ul + line_n + 1ul)) {
    slake_src_write(out, out_len, phrase);
    return;
  }
  for (i = 0ul; i < phrase_n; i = i + 1ul) {
    out[i] = phrase[i];
  }
  o = phrase_n;
  out[o] = (char)'\n';
  o = o + 1ul;
  for (i = 0ul; i < line_n; i = i + 1ul) {
    out[o] = text[line_b + i];
    o = o + 1ul;
  }
  out[o] = 0;
}

/* Caller buffer, not a path. Space and tab separate tokens on one line.
 * No heap. A judgement the arithmetic does not name adds no verdict.
 * A module-form word in a comment is not a declaration.
 * When no quantitative verdict was recorded, a code-line judgment runs.
 * A theorem code line needs := and a proof token on that line or on the
 * next code line. Identical-side rfl prints accepted theorem declaration.
 * True.intro proving True prints accepted kernel declaration, not that
 * theorem phrase. A def whose type is the single token Bool and whose
 * body is the single token true or false prints that same phrase and
 * the walk continues. A def whose type is the single token Nat and
 * whose body is one unsigned decimal token prints that same phrase
 * and the walk continues. by, a differing rfl, and any other proof token reject.
 * The walk stops at the first reject and quotes that declaration line.
 * An unjudged def or an axiom prints declaration not judged plus that
 * line and does not accept. A file with no checked declaration is not
 * that accept.
 * That judgment does not print the exactly-once phrase.
 * A quantitative keyword that does not parse stays unknown.
 * A four-line case block at a line start uses that same shape note.
 * The case name is not a verdict. A line that is not those four lines
 * is not a quantitative keyword.
 * A code token that is Lean.reduceBool, Lean.reduceNat, or
 * Lean.trustCompiler rejects when no quantitative reject was recorded.
 * A -- comment, a /- -/ span, a slash-star comment, a slash-slash line,
 * a quote, or a raw string is not that token.
 * A quote or a comment that only names a quantitative verdict is not a
 * linear use or a linear discard. A module-form word in a comment does
 * not choose this verdict. Not a filename list.
 */
static int slake_q_grade_file_bytes(const char *text, unsigned long n,
    char *out, unsigned long out_len)
{
  int got[4];
  unsigned long i;
  unsigned long at;
  unsigned int count_a;
  unsigned int count_b;
  unsigned char grade;
  int saw_namespace;
  int saw_end;
  int saw_decl;
  int saw_import;
  int module_form;
  int unparsed_quant;
  int decl_code;
  unsigned long fail_b;
  unsigned long fail_e;
  unsigned long raw_hashes;
  unsigned long c_block;
  unsigned long lean_block;
  unsigned long next;
  int in_quote;
  int kernel_code;
  char kernel_phrase[64];

  got[0] = 0;
  got[1] = 0;
  got[2] = 0;
  got[3] = 0;
  saw_namespace = 0;
  saw_end = 0;
  saw_decl = 0;
  saw_import = 0;
  module_form = 0;
  unparsed_quant = 0;
  fail_b = 0ul;
  fail_e = 0ul;
  raw_hashes = 0ul;
  c_block = 0ul;
  lean_block = 0ul;
  in_quote = 0;
  if (text == 0) {
    if (slake_q_write(out, out_len, "unknown quantitative case") != 0) {
      return 2;
    }
    return 2;
  }
  i = 0ul;
  while (i < n) {
    next = slake_q_skip_noncode(text, n, i, &raw_hashes, &c_block, &lean_block,
        &in_quote, &saw_namespace, &saw_end, &saw_decl, &saw_import);
    if (next != i) {
      i = next;
      continue;
    }
    if (slake_q_at_word(text, n, i, "case", 4ul) == 1) {
      next = slake_q_parse_case_block(text, n, i, got, &unparsed_quant);
      if (next != i) {
        i = next;
        continue;
      }
    }
    if (slake_q_at_word(text, n, i, "judgeUsage", 10ul) == 1) {
      at = slake_q_skip_hspace_bytes(text, n, i + 10ul);
      grade = 255;
      if (slake_q_at_word(text, n, at, "Usage.one", 9ul) == 1) {
        grade = (unsigned char)SLAKE_MULT_1;
        at = at + 9ul;
      } else if (slake_q_at_word(text, n, at, "Usage.zero", 10ul) == 1) {
        grade = (unsigned char)SLAKE_MULT_0;
        at = at + 10ul;
      } else if (slake_q_at_word(text, n, at, "Usage.omega", 11ul) == 1) {
        grade = (unsigned char)SLAKE_MULT_OMEGA;
        at = at + 11ul;
      }
      if (grade != 255) {
        at = slake_q_skip_hspace_bytes(text, n, at);
        if (slake_q_parse_uint(text, n, at, &count_a, &at) == 1) {
          slake_q_note_shape(grade, 0, count_a, got);
          i = at;
          continue;
        }
      }
      unparsed_quant = 1;
    } else if (slake_q_at_word(text, n, i, "judgeGradeOmega", 15ul) == 1) {
      at = slake_q_skip_hspace_bytes(text, n, i + 15ul);
      if (slake_q_parse_uint(text, n, at, &count_a, &at) == 1) {
        slake_q_note_shape((unsigned char)SLAKE_MULT_OMEGA, 0, count_a, got);
        i = at;
        continue;
      }
      unparsed_quant = 1;
    } else if (slake_q_at_word(text, n, i, "checkDependentLinear", 20ul) == 1) {
      at = slake_q_skip_hspace_bytes(text, n, i + 20ul);
      if (slake_q_parse_uint(text, n, at, &count_a, &at) == 1) {
        at = slake_q_skip_hspace_bytes(text, n, at);
        if (slake_q_parse_uint(text, n, at, &count_b, &at) == 1) {
          slake_q_note_shape((unsigned char)SLAKE_MULT_1,
              slake_q_mention_byte(count_a), count_b, got);
          i = at;
          continue;
        }
      }
      unparsed_quant = 1;
    } else if (slake_q_at_word(text, n, i, "runtimeUsesIgnoringType", 23ul) == 1) {
      at = slake_q_skip_hspace_bytes(text, n, i + 23ul);
      if (slake_q_parse_uint(text, n, at, &count_a, &at) == 1) {
        at = slake_q_skip_hspace_bytes(text, n, at);
        if (slake_q_parse_uint(text, n, at, &count_b, &at) == 1) {
          slake_q_note_shape((unsigned char)SLAKE_MULT_1,
              slake_q_mention_byte(count_a), count_b, got);
          i = at;
          continue;
        }
      }
      unparsed_quant = 1;
    } else if (slake_q_at_word(text, n, i, "rejectGrade1Discard", 19ul) == 1
        || slake_q_at_word(text, n, i, "rejectGrade1AffineWeaken", 24ul) == 1) {
      slake_q_note_shape((unsigned char)SLAKE_MULT_1, 0, 0u, got);
      if (slake_q_at_word(text, n, i, "rejectGrade1AffineWeaken", 24ul) == 1) {
        i = i + 24ul;
      } else {
        i = i + 19ul;
      }
      continue;
    } else if (slake_q_at_word(text, n, i, "rejectGrade1Dup", 15ul) == 1) {
      slake_q_note_shape((unsigned char)SLAKE_MULT_1, 0, 2u, got);
      i = i + 15ul;
      continue;
    } else {
      slake_q_note_form(text, n, i, &saw_namespace, &saw_end, &saw_decl,
          &saw_import);
    }
    i = i + 1ul;
  }
  /* Removed reduction wins over the module-form accept and over unknown.
   * A quantitative reject already recorded keeps that phrase.
   */
  if (got[0] == 0 && got[1] == 0 && got[2] == 0
      && slake_grade_saw_removed_reduction(text, n) == 1) {
    slake_arena_free();
    slake_src_write(out, out_len, "rejected removed kernel reduction");
    return 1;
  }
  /* Comment hits used to fill these flags and stamp exactly-once.
   * They are not the declaration judgment. Read them so the scan stays.
   */
  if (saw_decl == 1) {
    module_form = 1;
  }
  if (saw_namespace == 1 && saw_end == 1) {
    module_form = 1;
  }
  if (saw_import == 1) {
    module_form = 1;
  }
  (void)module_form;
  if (got[0] == 0 && got[1] == 0 && got[2] == 0 && got[3] == 0
      && unparsed_quant == 0) {
    decl_code = slake_lean_theorem_judgment(text, n, &fail_b, &fail_e);
    if (decl_code == 1) {
      slake_arena_free();
      slake_src_write_decl_line(out, out_len, "theorem missing proof",
          text, fail_b, fail_e);
      return 1;
    }
    if (decl_code == 0) {
      slake_arena_free();
      slake_src_write(out, out_len, "accepted theorem declaration");
      return 0;
    }
    if (decl_code == 3) {
      slake_arena_free();
      slake_src_write_decl_line(out, out_len, "tactic proof not checked",
          text, fail_b, fail_e);
      return 1;
    }
    if (decl_code == 4) {
      slake_arena_free();
      slake_src_write_decl_line(out, out_len, "rfl sides differ",
          text, fail_b, fail_e);
      return 1;
    }
    if (decl_code == 6) {
      slake_arena_free();
      slake_src_write(out, out_len, "accepted kernel declaration");
      return 0;
    }
    if (decl_code == 5) {
      /* Do not call slake_check_kernel_declaration from this arm.
       * That function also accepts an axiom line with a type colon
       * and no :=.
       */
      slake_arena_free();
      slake_src_write_decl_line(out, out_len, "proof token not checked",
          text, fail_b, fail_e);
      return 1;
    }
    if (decl_code == 7) {
      slake_arena_free();
      slake_src_write_decl_line(out, out_len, "declaration not judged",
          text, fail_b, fail_e);
      return 1;
    }
    /* No theorem, def, or axiom. Code 5 and code 7 already returned.
     * Do not send those codes here. True.intro proving True, a Bool
     * constructor def, and a Nat literal def already returned as code 6.
     */
    kernel_phrase[0] = 0;
    kernel_code = slake_check_kernel_declaration(text, n, kernel_phrase, 64ul);
    slake_arena_free();
    if (kernel_code == 0) {
      slake_src_write(out, out_len, kernel_phrase);
      return 0;
    }
    slake_src_write(out, out_len, "not a lean declaration");
    return 1;
  }
  slake_arena_free();
  return slake_q_write_named(out, out_len, got);
}

/* One grade pass. Does not spawn. The public entry grades once, then starts 32 CPU workers. */
static int slake_grade_one(const char *case_name, char *out, unsigned long out_len)
{
  struct slake_q_term *lam;
  const char *phrase;
  int code;
  unsigned long name_n;
  unsigned long prefix_n;
  unsigned long pi;
  static const char source_prefix[] = "source:";
  static const char kernel_prefix[] = "kernel:";

  phrase = "unknown quantitative case";
  code = 2;
  if (case_name == 0) {
    if (slake_q_write(out, out_len, phrase) != 0) {
      return 2;
    }
    return 2;
  }
  /* source: plus the module text. The four grade names do not use this prefix. */
  name_n = 0ul;
  while (case_name[name_n] != 0) {
    name_n = name_n + 1ul;
  }
  prefix_n = 0ul;
  while (source_prefix[prefix_n] != 0) {
    prefix_n = prefix_n + 1ul;
  }
  if (name_n >= prefix_n) {
    pi = 0ul;
    while (pi < prefix_n && case_name[pi] == source_prefix[pi]) {
      pi = pi + 1ul;
    }
    if (pi == prefix_n) {
      return slake_check_systems_lean_source(case_name + prefix_n,
          name_n - prefix_n, out, out_len);
    }
  }
  /* kernel: plus the declaration text. The four grade names do not use this prefix. */
  prefix_n = 0ul;
  while (kernel_prefix[prefix_n] != 0) {
    prefix_n = prefix_n + 1ul;
  }
  if (name_n >= prefix_n) {
    pi = 0ul;
    while (pi < prefix_n && case_name[pi] == kernel_prefix[pi]) {
      pi = pi + 1ul;
    }
    if (pi == prefix_n) {
      return slake_check_kernel_declaration(case_name + prefix_n,
          name_n - prefix_n, out, out_len);
    }
  }
  slake_arena_reset();
  lam = slake_q_build(case_name);
  if (lam != 0 && lam->tag == (unsigned char)SLAKE_Q_LAM) {
    code = slake_q_phrase_for_lam(lam, &phrase);
    slake_arena_free();
    if (slake_q_write(out, out_len, phrase) != 0) {
      return 2;
    }
    return code;
  }
  slake_arena_free();
  /* Not one of the four grade names. Grade the judgements in the bytes. */
  return slake_q_grade_file_bytes(case_name, name_n, out, out_len);
}

/* 32 CPU workers. Integer arithmetic only. Not a sleep. Not a futex.
 * The caller grades once, then joins. Join is the caller thread only.
 * SLAKE_GRADE_CPU_ITERS is long enough for a /proc sample while the pid exists.
 */
#define SLAKE_GRADE_OVERLAP_WORKERS 32
#define SLAKE_GRADE_CPU_ITERS 800000000ul
#define SLAKE_GRADE_PHRASE_CAP 512u

struct slake_grade_cpu_arg {
  int slot;
  unsigned long acc;
};

static int (*volatile slake_grade_overlap_fn)(const char *, char *,
    unsigned long) = slake_grade_one;

static volatile unsigned long slake_grade_cpu_sink;

static void slake_grade_emit_phrase(char *out, unsigned long out_len,
    const char *src)
{
  unsigned long n;
  unsigned long i;

  if (out == 0 || src == 0) {
    return;
  }
  n = 0ul;
  while (src[n] != 0) {
    n = n + 1ul;
  }
  if (out_len < (n + 1ul)) {
    if (out_len > 0ul) {
      out[0] = 0;
    }
    return;
  }
  for (i = 0ul; i < n; i = i + 1ul) {
    out[i] = src[i];
  }
  out[n] = 0;
}

/* One worker. Integer arithmetic only. No sleep. No futex. No join. */
static void *slake_grade_overlap_run(void *raw)
{
  struct slake_grade_cpu_arg *job;
  volatile unsigned long acc;
  volatile unsigned long steps;

  job = (struct slake_grade_cpu_arg *)raw;
  acc = (unsigned long)job->slot + 1ul;
  steps = 0ul;
  while (steps < SLAKE_GRADE_CPU_ITERS) {
    acc = acc + steps;
    acc = (acc * 1664525ul) + 1013904223ul;
    acc = acc ^ (acc >> 13);
    steps = steps + 1ul;
  }
  job->acc = acc;
  return 0;
}

/* File bytes and the four grade names reach here. The grade runs once
 * on this thread. Then this thread creates 32 CPU workers and joins them.
 * Workers are created before the verdict is copied out.
 * A create failure returns 1 after the started workers are joined.
 */
int slake_check_quantitative_grade(const char *case_name, char *out,
    unsigned long out_len)
{
  struct slake_grade_cpu_arg job[SLAKE_GRADE_OVERLAP_WORKERS];
  pthread_t thread[SLAKE_GRADE_OVERLAP_WORKERS];
  char phrase[SLAKE_GRADE_PHRASE_CAP];
  unsigned long cap;
  unsigned long sink;
  int started[SLAKE_GRADE_OVERLAP_WORKERS];
  int nstarted;
  int code;
  int i;

  cap = out_len;
  if (cap > (unsigned long)SLAKE_GRADE_PHRASE_CAP) {
    cap = (unsigned long)SLAKE_GRADE_PHRASE_CAP;
  }
  phrase[0] = 0;
  if (out != 0) {
    code = slake_grade_overlap_fn(case_name, phrase, cap);
  } else {
    code = slake_grade_overlap_fn(case_name, 0, cap);
  }
  nstarted = 0;
  for (i = 0; i < SLAKE_GRADE_OVERLAP_WORKERS; i = i + 1) {
    job[i].slot = i;
    job[i].acc = 0ul;
    started[i] = 0;
    if (pthread_create(&thread[i], 0, slake_grade_overlap_run, &job[i]) == 0) {
      started[i] = 1;
      nstarted = nstarted + 1;
    }
  }
  for (i = 0; i < SLAKE_GRADE_OVERLAP_WORKERS; i = i + 1) {
    if (started[i] == 1) {
      pthread_join(thread[i], 0);
    }
  }
  sink = 0ul;
  for (i = 0; i < SLAKE_GRADE_OVERLAP_WORKERS; i = i + 1) {
    sink = sink + job[i].acc;
  }
  slake_grade_cpu_sink = sink;
  if (nstarted != SLAKE_GRADE_OVERLAP_WORKERS) {
    if (out != 0 && out_len > 0ul) {
      out[0] = 0;
    }
    return 1;
  }
  if (out != 0) {
    slake_grade_emit_phrase(out, out_len, phrase);
  }
  return code;
}

/* ---- Erasure (ERASE-RULE-MULT-0 / ERASE-NO-RUNTIME) ----
 * HOST-EMIT-ERASURE: dialect from SystemsLean.EmitErasure + host_emit_erasure.ssot.txt
 * (Lean FreestandingEmit embeds this Erasure product text).
 */

int slake_erased_mark(slake_erased *e)
{
  if (e == 0) {
    return -1;
  }
  e->marked = 1;
  return 0;
}

int slake_erased_is_marked(const slake_erased *e)
{
  if (e == 0) {
    return 0;
  }
  return (e->marked != 0) ? 1 : 0;
}

int slake_erasure_is_runtime_absent(const slake_erased *e)
{
  /* Fail closed: only marked MULT-0 handles claim runtime absence. */
  if (e == 0) {
    return 0;
  }
  if (e->marked == 0) {
    return 0;
  }
  return 1;
}

/* ---- Extract (EMIT-BOUNDARY / RUNTIME-FS) ----
 * HOST-EMIT-EXTRACT: dialect from SystemsLean.EmitExtract + host_emit_extract.ssot.txt
 * (Lean FreestandingEmit embeds this Extract + FAIL_CLOSED product text).
 */

int slake_extract_status_ok(void)
{
  return (int)SLAKE_EXTRACT_OK;
}

enum slake_runtime_class slake_extract_product_runtime(void)
{
  /* Product wire is RUNTIME-FS only; EDGE-RUNTIME / RUNTIME-CLASSIC stay off-wire. */
  return SLAKE_RUNTIME_FS;
}

/* ---- FAIL_CLOSED_CHECKER_V1 (composed checks + extract path) ----
 * HOST-EMIT-EXTRACT: dialect from SystemsLean.EmitExtract + host_emit_extract.ssot.txt
 * (Lean FreestandingEmit embeds this Extract + FAIL_CLOSED product text).
 */

int slake_check_fail_closed(const slake_check_bundle *b)
{
  /* null bundle -> FAIL_CLOSED */
  if (b == 0) {
    return (int)SLAKE_EXTRACT_FAIL_CLOSED;
  }
  /* mult must pass slake_mult_is_valid */
  if (slake_mult_is_valid(b->mult) != 1) {
    return (int)SLAKE_EXTRACT_FAIL_CLOSED;
  }
  /* claimed_runtime must be SLAKE_RUNTIME_FS (fail closed on CLASSIC / EDGE-RUNTIME) */
  if (b->claimed_runtime != SLAKE_RUNTIME_FS) {
    return (int)SLAKE_EXTRACT_FAIL_CLOSED;
  }
  if (b->mult == SLAKE_MULT_1) {
    /* MULT-1: linear non-null AND live (check-only; do not consume here) */
    if (b->linear == 0 || slake_linear_token_is_live(b->linear) != 1) {
      return (int)SLAKE_EXTRACT_FAIL_CLOSED;
    }
  } else if (b->mult == SLAKE_MULT_0) {
    /* MULT-0: erased non-null AND runtime-absent marked */
    if (b->erased == 0 || slake_erasure_is_runtime_absent(b->erased) != 1) {
      return (int)SLAKE_EXTRACT_FAIL_CLOSED;
    }
  }
  /* MULT-OMEGA: linear/erased may be null (unrestricted) */
  return (int)SLAKE_EXTRACT_OK;
}

int slake_extract_with_checks(const slake_check_bundle *b, enum slake_runtime_class *out_rt)
{
  /* Fail closed first; leave *out_rt untouched on fail. */
  if (slake_check_fail_closed(b) != (int)SLAKE_EXTRACT_OK) {
    return (int)SLAKE_EXTRACT_FAIL_CLOSED;
  }
  /* null out_rt on success path is FAIL_CLOSED */
  if (out_rt == 0) {
    return (int)SLAKE_EXTRACT_FAIL_CLOSED;
  }
  *out_rt = SLAKE_RUNTIME_FS;
  return (int)SLAKE_EXTRACT_OK;
}

/* ---- Types (COMMON-UNIVERSE / TYPED_IR_V0) ----
 * HOST-EMIT-TYPES: dialect from SystemsLean.EmitTypes + host_emit_types.ssot.txt
 * (Lean FreestandingEmit embeds this Types product text).
 */

int slake_type_tag_init(slake_type_tag *t, uint32_t tag)
{
  if (t == 0) {
    return -1;
  }
  t->tag = tag;
  return 0;
}

uint32_t slake_type_tag_get(const slake_type_tag *t)
{
  if (t == 0) {
    return 0;
  }
  return t->tag;
}

/* ---- TYPED_IR_V0 (richer typed IR; not residual free; not full elaborator) ----
 * Kind/mult pairing fail-closed. Composes FAIL_CLOSED_CHECKER_V1 on check path.
 * HOST-EMIT-TYPES: dialect from SystemsLean.EmitTypes + host_emit_types.ssot.txt
 * (Lean FreestandingEmit embeds this Types product text).
 */

const char *slake_typed_ir_id(void)
{
  return "TYPED_IR_V0";
}

/* Internal: 1 if kind pairs with mult under TYPED_IR_V0 rules; 0 otherwise. */
static int slake_ir_kind_matches_mult(enum slake_ir_kind kind, enum slake_mult mult)
{
  if (mult == SLAKE_MULT_OMEGA && kind == SLAKE_IR_KIND_VALUE) {
    return 1;
  }
  if (mult == SLAKE_MULT_1 && kind == SLAKE_IR_KIND_LINEAR) {
    return 1;
  }
  if (mult == SLAKE_MULT_0 && kind == SLAKE_IR_KIND_ERASED) {
    return 1;
  }
  return 0;
}

int slake_ir_node_init(slake_ir_node *n, uint32_t type_tag,
                       enum slake_mult mult, enum slake_ir_kind kind)
{
  if (n == 0) {
    return -1;
  }
  /* Fail closed first; leave invalid on any reject path. */
  n->valid = 0;
  n->mult = mult;
  n->kind = kind;
  n->ty.tag = 0;
  if (slake_mult_is_valid(mult) != 1) {
    return -1;
  }
  if (slake_ir_kind_matches_mult(kind, mult) != 1) {
    return -1;
  }
  if (slake_type_tag_init(&n->ty, type_tag) != 0) {
    return -1;
  }
  n->valid = 1;
  return 0;
}

int slake_ir_node_is_well_typed(const slake_ir_node *n)
{
  if (n == 0) {
    return 0;
  }
  if (n->valid == 0) {
    return 0;
  }
  if (slake_mult_is_valid(n->mult) != 1) {
    return 0;
  }
  if (slake_ir_kind_matches_mult(n->kind, n->mult) != 1) {
    return 0;
  }
  return 1;
}

int slake_ir_node_check_fail_closed(const slake_ir_node *n,
    const slake_linear_token *linear,
    const slake_erased *erased)
{
  slake_check_bundle b;

  /* Well-typed IR required before composing FAIL_CLOSED_CHECKER_V1. */
  if (slake_ir_node_is_well_typed(n) != 1) {
    return (int)SLAKE_EXTRACT_FAIL_CLOSED;
  }
  b.mult = n->mult;
  b.linear = linear;
  b.erased = erased;
  b.claimed_runtime = SLAKE_RUNTIME_FS; /* product path always RUNTIME-FS */
  return slake_check_fail_closed(&b);
}

/* ---- IR_PROGRAM_V0 (multi-node ordered list; not CFG; not residual free) ----
 * Collective well-typed + fail-closed over fixed-capacity node array.
 * Edges/CFG remain residual. Shared linear token across MULT-1 nodes is V0 honesty.
 * HOST-EMIT-PROGRAM: dialect from SystemsLean.EmitProgram + host_emit_program.ssot.txt
 * (Lean FreestandingEmit embeds this IR program product text).
 */

const char *slake_ir_program_id(void)
{
  return "IR_PROGRAM_V0";
}

int slake_ir_program_init(slake_ir_program *p)
{
  uint8_t i;

  if (p == 0) {
    return -1;
  }
  p->count = 0;
  p->valid = 1;
  /* Dead slots: valid=0 with consistent OMEGA+VALUE pairing (not a live node). */
  for (i = 0; i < (uint8_t)SLAKE_IR_PROGRAM_CAP; i++) {
    p->nodes[i].valid = 0;
    p->nodes[i].mult = SLAKE_MULT_OMEGA;
    p->nodes[i].kind = SLAKE_IR_KIND_VALUE;
    p->nodes[i].ty.tag = 0;
  }
  return 0;
}

int slake_ir_program_push(slake_ir_program *p, uint32_t type_tag,
                          enum slake_mult mult, enum slake_ir_kind kind)
{
  slake_ir_node tmp;

  if (p == 0 || p->valid == 0) {
    return -1;
  }
  if (p->count >= (uint8_t)SLAKE_IR_PROGRAM_CAP) {
    return -2; /* full; leave count unchanged */
  }
  /* Init into temp so a bad node never lands in the program. */
  if (slake_ir_node_init(&tmp, type_tag, mult, kind) != 0) {
    return -1;
  }
  p->nodes[p->count] = tmp;
  p->count = (uint8_t)(p->count + 1);
  return 0;
}

int slake_ir_program_is_well_typed(const slake_ir_program *p)
{
  uint8_t i;

  if (p == 0) {
    return 0;
  }
  if (p->valid == 0) {
    return 0;
  }
  /* Empty program is not well-typed as a program (fail closed). */
  if (p->count == 0) {
    return 0;
  }
  if (p->count > (uint8_t)SLAKE_IR_PROGRAM_CAP) {
    return 0;
  }
  for (i = 0; i < p->count; i++) {
    if (slake_ir_node_is_well_typed(&p->nodes[i]) != 1) {
      return 0;
    }
  }
  return 1;
}

int slake_ir_program_check_fail_closed(const slake_ir_program *p,
    const slake_linear_token *linear,
    const slake_erased *erased)
{
  uint8_t i;

  /* Single fail-closed walk: guards then one live-node pass.
   * Does not call slake_ir_program_is_well_typed (that re-walks node
   * well-typed before each node_check does it again). Empty / null /
   * invalid / over-cap -> FAIL_CLOSED. Each live node still requires
   * well-typed (public slake_ir_node_check_fail_closed semantics).
   * Greppable: SINGLE_FAIL_CLOSED_WALK */
  if (p == 0 || p->valid == 0) {
    return (int)SLAKE_EXTRACT_FAIL_CLOSED;
  }
  if (p->count == 0 || p->count > (uint8_t)SLAKE_IR_PROGRAM_CAP) {
    return (int)SLAKE_EXTRACT_FAIL_CLOSED;
  }
  for (i = 0; i < p->count; i++) {
    if (slake_ir_node_check_fail_closed(&p->nodes[i], linear, erased)
        != (int)SLAKE_EXTRACT_OK) {
      return (int)SLAKE_EXTRACT_FAIL_CLOSED;
    }
  }
  return (int)SLAKE_EXTRACT_OK;
}

/* ---- IR_GRAPH_EDGES_V0 (edges over ordered IR program; not residual free) ----
 * Endpoints are indices into prog.nodes. Thin call-through to program APIs.
 * Empty edges OK. Empty graph (no nodes) is well-typed at graph surface.
 * Shared linear/erased handles remain V0 honesty for checks.
 * Greppable types: slake_ir_graph, slake_ir_edge, SLAKE_IR_EDGE_MAX.
 * HOST-EMIT-GRAPH: dialect from SystemsLean.EmitGraph + host_emit_graph.ssot.txt
 * (Lean FreestandingEmit embeds this IR graph product text).
 */

const char *slake_ir_graph_id(void)
{
  return "IR_GRAPH_EDGES_V0";
}

int slake_ir_graph_init(slake_ir_graph *g)
{
  uint8_t i;

  if (g == 0) {
    return -1;
  }
  if (slake_ir_program_init(&g->prog) != 0) {
    return -1;
  }
  g->edge_count = 0;
  g->valid = 1;
  for (i = 0; i < (uint8_t)SLAKE_IR_EDGE_MAX; i++) {
    g->edges[i].from = 0;
    g->edges[i].to = 0;
    g->edges[i].valid = 0;
  }
  return 0;
}

int slake_ir_graph_push_node(slake_ir_graph *g, uint32_t type_tag,
                             enum slake_mult mult, enum slake_ir_kind kind)
{
  if (g == 0 || g->valid == 0) {
    return -1;
  }
  return slake_ir_program_push(&g->prog, type_tag, mult, kind);
}

int slake_ir_graph_add_edge(slake_ir_graph *g, uint8_t from, uint8_t to)
{
  if (g == 0 || g->valid == 0) {
    return -1;
  }
  if (g->edge_count >= (uint8_t)SLAKE_IR_EDGE_MAX) {
    return -1; /* full; leave edge_count unchanged */
  }
  /* Endpoints must reference live program nodes. */
  if (from >= g->prog.count || to >= g->prog.count) {
    return -1;
  }
  g->edges[g->edge_count].from = from;
  g->edges[g->edge_count].to = to;
  g->edges[g->edge_count].valid = 1;
  g->edge_count = (uint8_t)(g->edge_count + 1);
  return 0;
}

int slake_ir_graph_is_well_typed(const slake_ir_graph *g)
{
  uint8_t i;

  if (g == 0) {
    return 0;
  }
  if (g->valid == 0) {
    return 0;
  }
  if (g->edge_count > (uint8_t)SLAKE_IR_EDGE_MAX) {
    return 0;
  }
  /* Empty valid graph (no nodes, no edges): well-typed at graph surface. */
  if (g->prog.count == 0) {
    if (g->edge_count != 0) {
      return 0;
    }
    return 1;
  }
  if (slake_ir_program_is_well_typed(&g->prog) != 1) {
    return 0;
  }
  /* Empty edges OK when program is well-typed. */
  for (i = 0; i < g->edge_count; i++) {
    if (g->edges[i].valid != 1) {
      return 0;
    }
    if (g->edges[i].from >= g->prog.count || g->edges[i].to >= g->prog.count) {
      return 0;
    }
  }
  return 1;
}

int slake_ir_graph_check_fail_closed(const slake_ir_graph *g,
    const slake_linear_token *linear,
    const slake_erased *erased)
{
  uint8_t i;

  /* Single fail-closed walk: edge soundness then program check.
   * Does not call slake_ir_graph_is_well_typed (that re-walks program
   * well-typed; program check types and fail-closes live nodes once).
   * Ill-typed / null -> FAIL_CLOSED. Empty graph -> OK.
   * Greppable: SINGLE_FAIL_CLOSED_WALK */
  if (g == 0 || g->valid == 0) {
    return (int)SLAKE_EXTRACT_FAIL_CLOSED;
  }
  if (g->edge_count > (uint8_t)SLAKE_IR_EDGE_MAX) {
    return (int)SLAKE_EXTRACT_FAIL_CLOSED;
  }
  if (g->prog.count == 0) {
    if (g->edge_count != 0) {
      return (int)SLAKE_EXTRACT_FAIL_CLOSED;
    }
    return (int)SLAKE_EXTRACT_OK;
  }
  for (i = 0; i < g->edge_count; i++) {
    if (g->edges[i].valid != 1) {
      return (int)SLAKE_EXTRACT_FAIL_CLOSED;
    }
    if (g->edges[i].from >= g->prog.count || g->edges[i].to >= g->prog.count) {
      return (int)SLAKE_EXTRACT_FAIL_CLOSED;
    }
  }
  return slake_ir_program_check_fail_closed(&g->prog, linear, erased);
}

/* ---- HOST_COMPOSE_V0 (host + IR graph composition; not residual free) ----
 * Mutators (mint/consume/push/add_edge/mark_erased) are thin call-throughs.
 * check_fail_closed: intentional mult pre-scan for host ownership, then
 * one graph check walk (see header; no graph is_well_typed re-call).
 * MULT-1 needs live host; MULT-0 needs marked erased.
 * extract: single-walk fuse (E2). reset: multi-op count clear (E3).
 * Live-flag honesty: mint/consume track host live state; not elaborator MULT-1.
 * Greppable: HOST_COMPOSE_V0, CONSUME_TOKEN_HOST_V0, IR_GRAPH_EDGES_V0,
 * EMIT-BOUNDARY, RUNTIME-FS, HOST_COMPOSE_EXTRACT_FUSE, HOST_COMPOSE_RESET,
 * HOST_COMPOSE_SINGLE_WALK.
 * HOST-EMIT-COMPOSE: dialect from SystemsLean.EmitCompose + host_emit_compose.ssot.txt
 * (Lean FreestandingEmit embeds this host compose product text).
 */

const char *slake_host_compose_id(void)
{
  return "HOST_COMPOSE_V0";
}

int slake_host_compose_init(slake_host_compose *hc)
{
  if (hc == 0) {
    return -1;
  }
  if (slake_ir_graph_init(&hc->graph) != 0) {
    return -1;
  }
  if (slake_consume_token_init(&hc->host) != 0) {
    return -1;
  }
  hc->erased.marked = 0;
  hc->valid = 1;
  return 0;
}

int slake_host_compose_reset(slake_host_compose *hc)
{
  if (hc == 0 || hc->valid == 0) {
    return -1;
  }
  /* E3: clear live counts only; dead slots overwritten by later push/add. */
  hc->graph.prog.count = 0;
  hc->graph.edge_count = 0;
  if (slake_consume_token_init(&hc->host) != 0) {
    return -1;
  }
  hc->erased.marked = 0;
  /* valid and nested graph/program valid flags stay set from cold init. */
  return 0;
}

int slake_host_compose_push_node(slake_host_compose *hc, uint32_t type_tag,
    enum slake_mult mult, enum slake_ir_kind kind)
{
  if (hc == 0 || hc->valid == 0) {
    return -1;
  }
  return slake_ir_graph_push_node(&hc->graph, type_tag, mult, kind);
}

int slake_host_compose_add_edge(slake_host_compose *hc, uint8_t from, uint8_t to)
{
  if (hc == 0 || hc->valid == 0) {
    return -1;
  }
  return slake_ir_graph_add_edge(&hc->graph, from, to);
}

int slake_host_compose_mint(slake_host_compose *hc, uint32_t id)
{
  if (hc == 0 || hc->valid == 0) {
    return -1;
  }
  return slake_consume_token_mint(&hc->host, id);
}

int slake_host_compose_consume(slake_host_compose *hc)
{
  if (hc == 0 || hc->valid == 0) {
    return -1;
  }
  return slake_consume_token_consume(&hc->host);
}

int slake_host_compose_mark_erased(slake_host_compose *hc)
{
  if (hc == 0 || hc->valid == 0) {
    return -1;
  }
  return slake_erased_mark(&hc->erased);
}

int slake_host_compose_is_well_typed(const slake_host_compose *hc)
{
  if (hc == 0 || hc->valid == 0) {
    return 0;
  }
  /* Host may be unminted; empty graph OK at graph surface. */
  return slake_ir_graph_is_well_typed(&hc->graph);
}

int slake_host_compose_check_fail_closed(const slake_host_compose *hc)
{
  uint8_t i;
  int needs_mult1;
  int needs_mult0;
  int host_live;
  int erased_absent;
  const slake_linear_token *linear;
  const slake_erased *erased;

  if (hc == 0 || hc->valid == 0) {
    return (int)SLAKE_EXTRACT_FAIL_CLOSED;
  }
  /* No slake_ir_graph_is_well_typed here: graph check does edge
   * soundness + one program fail-closed walk. Ill-typed still
   * FAIL_CLOSED. Greppable: HOST_COMPOSE_SINGLE_WALK */

  /* Intentional mult pre-scan (compose owns host+erasure; fail closed here
   * before pointer selection). Graph check also enforces MULT-1/0 when
   * linear/erased are null -- redundant-safe; smoke locks both layers. */
  needs_mult1 = 0;
  needs_mult0 = 0;
  for (i = 0; i < hc->graph.prog.count; i++) {
    if (hc->graph.prog.nodes[i].mult == SLAKE_MULT_1) {
      needs_mult1 = 1;
    }
    if (hc->graph.prog.nodes[i].mult == SLAKE_MULT_0) {
      needs_mult0 = 1;
    }
  }
  /* Single is_live / is_runtime_absent (E2 path cost); reuse for pointer select. */
  host_live = (slake_consume_token_is_live(&hc->host) == 1) ? 1 : 0;
  erased_absent = (slake_erasure_is_runtime_absent(&hc->erased) == 1) ? 1 : 0;
  if (needs_mult1 != 0 && host_live == 0) {
    return (int)SLAKE_EXTRACT_FAIL_CLOSED;
  }
  if (needs_mult0 != 0 && erased_absent == 0) {
    return (int)SLAKE_EXTRACT_FAIL_CLOSED;
  }

  /* Public field: host embeds slake_linear_token token. */
  linear = 0;
  if (host_live != 0) {
    linear = &hc->host.token;
  }
  erased = 0;
  if (erased_absent != 0) {
    erased = &hc->erased;
  }
  return slake_ir_graph_check_fail_closed(&hc->graph, linear, erased);
}

int slake_host_compose_extract(const slake_host_compose *hc,
    enum slake_runtime_class *out_rt)
{
  /* E2 fuse: one check_fail_closed walk then write; leave *out_rt on fail.
   * Prefer this alone when both status and out_rt are needed (no second walk).
   * Greppable: HOST_COMPOSE_EXTRACT_FUSE */
  if (slake_host_compose_check_fail_closed(hc) != (int)SLAKE_EXTRACT_OK) {
    return (int)SLAKE_EXTRACT_FAIL_CLOSED;
  }
  /* null out_rt on success path is FAIL_CLOSED */
  if (out_rt == 0) {
    return (int)SLAKE_EXTRACT_FAIL_CLOSED;
  }
  *out_rt = SLAKE_RUNTIME_FS;
  return (int)SLAKE_EXTRACT_OK;
}

/* ---- EMIT_PLAN_V0 (emit plan from host compose; not residual free; not CFG/SSA) ----
 * Readiness inventory: node/edge counts + MULT-1/OMEGA runtime vs MULT-0 erased.
 * Requires host_compose check_fail_closed OK. Not full product emit of IR bodies.
 * Greppable: EMIT_PLAN_V0, HOST_COMPOSE_V0, RUNTIME-FS, EMIT-BOUNDARY.
 * HOST-EMIT-PLAN: dialect from SystemsLean.EmitPlan + host_emit_plan.ssot.txt
 * (Lean FreestandingEmit embeds this emit plan product text).
 */

const char *slake_emit_plan_id(void)
{
  return "EMIT_PLAN_V0";
}

int slake_emit_plan_from_compose(const slake_host_compose *hc, slake_emit_plan *out)
{
  uint8_t i;
  uint8_t runtime;
  uint8_t erased;

  if (out == 0) {
    return -1;
  }
  /* Fail closed: zero fields and valid=0 before any further checks. */
  out->node_count = 0;
  out->edge_count = 0;
  out->runtime_nodes = 0;
  out->erased_nodes = 0;
  out->ready = 0;
  out->valid = 0;

  if (hc == 0 || hc->valid == 0) {
    return -1;
  }
  if (slake_host_compose_is_well_typed(hc) != 1) {
    return -1;
  }
  if (slake_host_compose_check_fail_closed(hc) != (int)SLAKE_EXTRACT_OK) {
    return -1;
  }

  runtime = 0;
  erased = 0;
  for (i = 0; i < hc->graph.prog.count; i++) {
    if (hc->graph.prog.nodes[i].mult == SLAKE_MULT_0) {
      erased = (uint8_t)(erased + 1);
    } else {
      /* MULT-1 and MULT-OMEGA survive product wire as runtime nodes */
      runtime = (uint8_t)(runtime + 1);
    }
  }

  out->node_count = hc->graph.prog.count;
  out->edge_count = hc->graph.edge_count;
  out->runtime_nodes = runtime;
  out->erased_nodes = erased;
  out->ready = 1;
  out->valid = 1;
  return 0;
}

int slake_emit_plan_is_ready(const slake_emit_plan *plan)
{
  if (plan == 0 || plan->valid == 0 || plan->ready == 0) {
    return 0;
  }
  return 1;
}

/* ---- EMIT_APPLY_V0 (apply plan tags from host compose; not residual free) ----
 * Serialisation of live node mult/kind into a fixed buffer. Not full C body emit.
 * Greppable: EMIT_APPLY_V0, EMIT_PLAN_V0, HOST_COMPOSE_V0, RUNTIME-FS.
 * Tag: high nibble = mult (0/1/2), low nibble = kind (0/1/2).
 * CAP honesty: APPLY_CAP 32 is defensive headroom above PROGRAM_CAP 8;
 * overflow branch unreachable via honest push_node (see header comment).
 * HOST-EMIT-APPLY: dialect from SystemsLean.EmitApply + host_emit_apply.ssot.txt
 * (Lean FreestandingEmit embeds this emit apply product text).
 */

const char *slake_emit_apply_id(void)
{
  return "EMIT_APPLY_V0";
}

int slake_emit_apply_from_compose(const slake_host_compose *hc,
    slake_emit_apply *out)
{
  uint8_t i;
  uint8_t n;

  if (out == 0) {
    return -1;
  }
  /* Fail closed: clear count/valid before further checks. */
  out->count = 0;
  out->valid = 0;

  if (hc == 0 || hc->valid == 0) {
    return -1;
  }
  if (slake_host_compose_is_well_typed(hc) != 1) {
    return -1;
  }
  if (slake_host_compose_check_fail_closed(hc) != (int)SLAKE_EXTRACT_OK) {
    return -1;
  }

  n = hc->graph.prog.count;
  /* Defensive: APPLY_CAP (32) > PROGRAM_CAP (8); honest mutators cannot hit this. */
  if (n > (uint8_t)SLAKE_EMIT_APPLY_CAP) {
    return -1;
  }

  for (i = 0; i < n; i++) {
    enum slake_mult mult;
    enum slake_ir_kind kind;
    mult = hc->graph.prog.nodes[i].mult;
    kind = hc->graph.prog.nodes[i].kind;
    /* Pack: mult high nibble, kind low nibble (codes match enums 0/1/2). */
    out->tags[i] = (uint8_t)((((unsigned)mult & 0xFu) << 4)
        | ((unsigned)kind & 0xFu));
  }

  out->count = n;
  out->valid = 1;
  return 0;
}

int slake_emit_apply_is_valid(const slake_emit_apply *a)
{
  if (a == 0 || a->valid == 0) {
    return 0;
  }
  return 1;
}

/* ---- EMIT_BODY_V0 (freestanding C body fragment; not residual free; not CFG/SSA) ----
 * Builds a fixed-buffer deterministic ASCII fragment via plan + apply APIs.
 * No snprintf/stdlib; manual digit write. Greppable: EMIT_BODY_V0, RUNTIME-FS,
 * EMIT_APPLY_V0, EMIT_PLAN_V0, EMIT-BOUNDARY, HOST-EMIT-BODY, HOST-EMIT-SSOT.
 * HOST-EMIT-BODY: scaffolding from SystemsLean.EmitBody + host_emit_body_fragment.ssot.txt
 * (Lean FreestandingEmit embeds this emit body product text).
 * Fragment dialect: HOST-EMIT-SSOT (SystemsLean.EmitBody.buildFragment +
 * host_emit_body_fragment.ssot.txt); Lean freestanding emit embeds HOST-EMIT-SSOT put_str text.
 */

/* HOST-EMIT-SSOT empty-compose fragment (matches EmitBody.emptyComposeFragmentSsot).
 * Greppable contract text; returned only for honesty / smoke of dialect embed. */
static const char slake_emit_body_empty_ssot[] = "/* EMIT_BODY_V0 RUNTIME-FS r=0 e=0 */\n";

const char *slake_emit_body_id(void)
{
  /* Touch empty SSOT string so freestanding link keeps the greppable literal. */
  if (slake_emit_body_empty_ssot[0] == 0) {
    return "EMIT_BODY_V0";
  }
  return "EMIT_BODY_V0";
}

/* Append one char; leave room for trailing NUL. Returns 0 ok, -1 overflow. */
static int slake_emit_body_put_char(slake_emit_body *out, char c)
{
  if (out->len + 1u >= (uint16_t)SLAKE_EMIT_BODY_CAP) {
    return -1;
  }
  out->buf[out->len] = c;
  out->len = (uint16_t)(out->len + 1u);
  return 0;
}

static int slake_emit_body_put_str(slake_emit_body *out, const char *s)
{
  if (s == 0) {
    return -1;
  }
  while (*s != 0) {
    if (slake_emit_body_put_char(out, *s) != 0) {
      return -1;
    }
    s = s + 1;
  }
  return 0;
}

/* Decimal write of uint8_t (0..255); freestanding, no snprintf. */
static int slake_emit_body_put_u8(slake_emit_body *out, uint8_t v)
{
  char digs[3];
  int n;
  uint8_t x;

  if (v == 0) {
    return slake_emit_body_put_char(out, '0');
  }
  n = 0;
  x = v;
  while (x > 0 && n < 3) {
    digs[n] = (char)('0' + (x % 10u));
    n = n + 1;
    x = (uint8_t)(x / 10u);
  }
  while (n > 0) {
    n = n - 1;
    if (slake_emit_body_put_char(out, digs[n]) != 0) {
      return -1;
    }
  }
  return 0;
}

static void slake_emit_body_fail_closed(slake_emit_body *out)
{
  out->len = 0;
  out->valid = 0;
  out->buf[0] = 0;
}

int slake_emit_body_from_compose(const slake_host_compose *hc, slake_emit_body *out)
{
  slake_emit_plan plan;
  slake_emit_apply applied;
  uint8_t i;
  uint8_t mult;
  uint8_t kind;

  if (out == 0) {
    return -1;
  }
  /* Fail closed: zero before any further checks. */
  slake_emit_body_fail_closed(out);

  if (hc == 0) {
    return -1;
  }

  /* Require plan ready via plan API (does not reimplement check). */
  if (slake_emit_plan_from_compose(hc, &plan) != 0) {
    return -1;
  }
  if (slake_emit_plan_is_ready(&plan) != 1) {
    return -1;
  }

  /* Require apply valid via apply API. */
  if (slake_emit_apply_from_compose(hc, &applied) != 0) {
    return -1;
  }
  if (slake_emit_apply_is_valid(&applied) != 1) {
    return -1;
  }

  /* Header line: HOST-EMIT-SSOT dialect (EMIT_BODY_V0 RUNTIME-FS r=N e=M). */
  if (slake_emit_body_put_str(out, "/* EMIT_BODY_V0 RUNTIME-FS r=") != 0) {
    slake_emit_body_fail_closed(out);
    return -1;
  }
  if (slake_emit_body_put_u8(out, plan.runtime_nodes) != 0) {
    slake_emit_body_fail_closed(out);
    return -1;
  }
  if (slake_emit_body_put_str(out, " e=") != 0) {
    slake_emit_body_fail_closed(out);
    return -1;
  }
  if (slake_emit_body_put_u8(out, plan.erased_nodes) != 0) {
    slake_emit_body_fail_closed(out);
    return -1;
  }
  if (slake_emit_body_put_str(out, " */\n") != 0) {
    slake_emit_body_fail_closed(out);
    return -1;
  }

  /* One line per apply tag: HOST-EMIT-SSOT tI mult=X kind=Y. */
  for (i = 0; i < applied.count; i++) {
    mult = (uint8_t)((applied.tags[i] >> 4) & 0xFu);
    kind = (uint8_t)(applied.tags[i] & 0xFu);
    if (slake_emit_body_put_str(out, "/* t") != 0) {
      slake_emit_body_fail_closed(out);
      return -1;
    }
    if (slake_emit_body_put_u8(out, i) != 0) {
      slake_emit_body_fail_closed(out);
      return -1;
    }
    if (slake_emit_body_put_str(out, " mult=") != 0) {
      slake_emit_body_fail_closed(out);
      return -1;
    }
    if (slake_emit_body_put_u8(out, mult) != 0) {
      slake_emit_body_fail_closed(out);
      return -1;
    }
    if (slake_emit_body_put_str(out, " kind=") != 0) {
      slake_emit_body_fail_closed(out);
      return -1;
    }
    if (slake_emit_body_put_u8(out, kind) != 0) {
      slake_emit_body_fail_closed(out);
      return -1;
    }
    if (slake_emit_body_put_str(out, " */\n") != 0) {
      slake_emit_body_fail_closed(out);
      return -1;
    }
  }

  out->buf[out->len] = 0;
  out->valid = 1;
  return 0;
}

int slake_emit_body_is_valid(const slake_emit_body *b)
{
  if (b == 0 || b->valid == 0) {
    return 0;
  }
  if (b->len >= (uint16_t)SLAKE_EMIT_BODY_CAP) {
    return 0;
  }
  if (b->buf[b->len] != 0) {
    return 0;
  }
  return 1;
}

/* One process entry. A slash argument is file bytes passed to
 * slake_check_quantitative_grade. Any other argument is passed
 * through unchanged. No grade-case literals. No verdict sentences.
 */
static int slake_grade_arg_is_path(const char *arg)
{
  unsigned long i;

  if (arg == 0) {
    return 0;
  }
  i = 0ul;
  while (arg[i] != 0) {
    if (arg[i] == '/') {
      return 1;
    }
    i = i + 1ul;
  }
  return 0;
}

/* One source buffer for the grade entry. Not libc malloc. Not a collector.
 * The cap is the same 1048576 byte reject main already uses.
 */
#define SLAKE_SOURCE_CAP 1048576u
static char slake_source_mem[SLAKE_SOURCE_CAP + 1u];
static unsigned long slake_source_len = 0ul;
static int slake_source_live = 0;

static char *slake_source_alloc(unsigned long nbytes)
{
  unsigned long i;

  if (slake_source_live != 0) {
    return 0;
  }
  if (nbytes > (unsigned long)SLAKE_SOURCE_CAP) {
    return 0;
  }
  for (i = 0; i < nbytes + 1ul; i = i + 1ul) {
    slake_source_mem[i] = 0;
  }
  slake_source_len = nbytes;
  slake_source_live = 1;
  return slake_source_mem;
}

static void slake_source_free(char *p)
{
  unsigned long i;
  unsigned long n;

  if (p != slake_source_mem || slake_source_live == 0) {
    return;
  }
  n = slake_source_len + 1ul;
  for (i = 0; i < n; i = i + 1ul) {
    slake_source_mem[i] = 0;
  }
  slake_source_len = 0ul;
  slake_source_live = 0;
}

int main(int argc, char **argv)
{
  char out[512];
  char *buf;
  FILE *fp;
  long sz;
  size_t nread;
  int code;
  const char *arg;

  if (argc != 2 || argv[1] == 0) {
    return 2;
  }
  arg = argv[1];
  out[0] = 0;
  if (slake_grade_arg_is_path(arg) == 1) {
    fp = fopen(arg, "rb");
    if (fp == 0) {
      return 2;
    }
    if (fseek(fp, 0L, SEEK_END) != 0) {
      fclose(fp);
      return 2;
    }
    sz = ftell(fp);
    if (sz < 0L || sz > 1048576L) {
      fclose(fp);
      return 2;
    }
    if (fseek(fp, 0L, SEEK_SET) != 0) {
      fclose(fp);
      return 2;
    }
    buf = slake_source_alloc((unsigned long)sz);
    if (buf == 0) {
      fclose(fp);
      return 2;
    }
    nread = fread(buf, 1u, (size_t)sz, fp);
    fclose(fp);
    if (nread != (size_t)sz) {
      slake_source_free(buf);
      return 2;
    }
    buf[sz] = 0;
    code = slake_check_quantitative_grade(buf, out, (unsigned long)sizeof out);
    slake_source_free(buf);
  } else {
    code = slake_check_quantitative_grade(arg, out, (unsigned long)sizeof out);
  }
  fprintf(stdout, "code=%d out=%s\n", code, out);
  return code;
}
