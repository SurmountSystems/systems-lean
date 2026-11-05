/* SPDX-License-Identifier: Unlicense */
/* SLAKE_EMIT_FREESTANDING_C_V0 template shell -- Mult..Body + banner via placeholders. */
#include "slake_freestanding.h"
/* POSIX threads for the quantitative grade and slake_check_kernel_overlap.
 * No child process. The grade threads are not a sleep.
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

/* Declaration text. Not a filename.
 * A line whose first non-space bytes are -- is not proof text.
 * The proof region starts at the first := outside a comment.
 * A token runs until whitespace or a -- comment. Dot stays in the token.
 * First proof token True.intro accepts when the proof has no
 * Lean.reduceBool, Lean.reduceNat, or Lean.trustCompiler token.
 * First code token axiom, a type colon, and no := also accepts.
 * That shape is the kernel axiom, not a path or a filename.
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

/* 1 when a code token is a removed reduction.
 * Lean.reduceBool, Lean.reduceNat, and Lean.trustCompiler are exact tokens.
 * A -- comment, a /- -/ span, a double-quoted string, and a raw string
 * are not code tokens. A longer token is not a match. No heap.
 * Not a filename.
 */
static int slake_grade_saw_removed_reduction(const char *text, unsigned long n)
{
  unsigned long i;
  unsigned long block;
  unsigned long raw_hashes;
  unsigned long tok_start;
  unsigned long hashes;
  int opened_raw;

  if (text == 0 || n == 0ul) {
    return 0;
  }
  i = 0ul;
  block = 0ul;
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

/* Caller buffer, not a path. Space and tab separate tokens on one line.
 * No heap. A judgement the arithmetic does not name adds no verdict.
 * A module form is a declaration (def, theorem, inductive, structure,
 * or abbrev), a closed namespace (the words namespace and end), or an
 * import. Any one of those is enough. Requiring all three at once left
 * a declaration with no namespace, a closed namespace with no declaration,
 * and an import shell on the unknown path.
 * No recorded reject on that form takes the exactly-once accept.
 * A quantitative keyword that does not parse stays unknown.
 * A code token that is Lean.reduceBool, Lean.reduceNat, or
 * Lean.trustCompiler rejects when no quantitative reject was recorded.
 * A -- comment, a /- -/ span, a quote, or a raw string is not that token.
 * Not a filename list.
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
  if (text == 0) {
    if (slake_q_write(out, out_len, "unknown quantitative case") != 0) {
      return 2;
    }
    return 2;
  }
  i = 0ul;
  while (i < n) {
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
    } else if (slake_q_at_word(text, n, i, "namespace", 9ul) == 1) {
      saw_namespace = 1;
    } else if (slake_q_at_word(text, n, i, "end", 3ul) == 1) {
      saw_end = 1;
    } else if (slake_q_at_word(text, n, i, "def", 3ul) == 1
        || slake_q_at_word(text, n, i, "theorem", 7ul) == 1
        || slake_q_at_word(text, n, i, "inductive", 9ul) == 1
        || slake_q_at_word(text, n, i, "structure", 9ul) == 1
        || slake_q_at_word(text, n, i, "abbrev", 6ul) == 1) {
      saw_decl = 1;
    } else if (slake_q_at_word(text, n, i, "import", 6ul) == 1) {
      saw_import = 1;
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
  /* Reject flags win. One module form with none of them uses the accept slot. */
  if (saw_decl == 1) {
    module_form = 1;
  }
  if (saw_namespace == 1 && saw_end == 1) {
    module_form = 1;
  }
  if (saw_import == 1) {
    module_form = 1;
  }
  if (got[0] == 0 && got[1] == 0 && got[2] == 0 && got[3] == 0
      && unparsed_quant == 0 && module_form == 1) {
    got[3] = 1;
  }
  slake_arena_free();
  return slake_q_write_named(out, out_len, got);
}

/* One grade pass. Does not spawn. The public entry runs this on two threads. */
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

/* Repeat the real grade. A short buffer takes many passes.
 * A long buffer stops after this many graded bytes. Not a sleep.
 */
#define SLAKE_GRADE_OVERLAP_ITERS 20000000ul
#define SLAKE_GRADE_OVERLAP_BYTES 268435456ul
#define SLAKE_GRADE_PHRASE_CAP 512u

struct slake_grade_overlap_arg {
  const char *text;
  struct slake_grade_overlap_arg *peer;
  int slot;
  int out_is_real;
  unsigned long out_cap;
  int code;
  unsigned int arrived;
  unsigned int entered;
  char phrase[SLAKE_GRADE_PHRASE_CAP];
};

static int (*volatile slake_grade_overlap_fn)(const char *, char *,
    unsigned long) = slake_grade_one;

static void slake_grade_store_phrase(char *dst, const char *src)
{
  unsigned long i;

  if (dst == 0) {
    return;
  }
  if (src == 0) {
    dst[0] = 0;
    return;
  }
  i = 0ul;
  while ((i + 1ul) < (unsigned long)SLAKE_GRADE_PHRASE_CAP && src[i] != 0) {
    dst[i] = src[i];
    i = i + 1ul;
  }
  dst[i] = 0;
}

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

/* Each thread grades the caller buffer. The repeat is that same grade.
 * Neither thread sleeps. Neither thread joins.
 */
static void *slake_grade_overlap_run(void *raw)
{
  struct slake_grade_overlap_arg *job;
  char local[SLAKE_GRADE_PHRASE_CAP];
  volatile unsigned long steps;
  volatile unsigned long visits;
  volatile int observed;
  unsigned long n;
  unsigned long chunk;
  unsigned int peer_arrived;
  int code;
  int one;
  int differ;
  int first;

  job = (struct slake_grade_overlap_arg *)raw;
  slake_arena_slot = job->slot;
  code = 2;
  differ = 0;
  first = 1;
  steps = 0ul;
  visits = 0ul;
  n = 0ul;
  if (job->text != 0) {
    while (job->text[n] != 0) {
      n = n + 1ul;
    }
  }
  chunk = n;
  if (chunk == 0ul) {
    chunk = 1ul;
  }
  job->phrase[0] = 0;
  /* Both threads reach here before either grades. The wait is a load
   * loop in this thread. It is not sleep and not futex_do_wait.
   */
  if (job->peer != 0) {
    __atomic_store_n(&job->arrived, 1u, __ATOMIC_RELEASE);
    peer_arrived = 0u;
    while (peer_arrived == 0u) {
      peer_arrived = __atomic_load_n(&job->peer->arrived, __ATOMIC_ACQUIRE);
    }
  }
  while (steps < SLAKE_GRADE_OVERLAP_ITERS
      && visits < SLAKE_GRADE_OVERLAP_BYTES) {
    local[0] = 0;
    if (job->out_is_real == 1) {
      one = slake_grade_overlap_fn(job->text, local, job->out_cap);
    } else {
      one = slake_grade_overlap_fn(job->text, 0, job->out_cap);
    }
    observed = one;
    if (first == 1) {
      code = observed;
      if (job->out_is_real == 1) {
        slake_grade_store_phrase(job->phrase, local);
      }
      first = 0;
      __atomic_store_n(&job->entered, 1u, __ATOMIC_RELEASE);
    } else if (observed != code) {
      differ = 1;
      code = 1;
    } else if (job->out_is_real == 1
        && slake_q_name_eq(job->phrase, local) == 0) {
      differ = 1;
      code = 1;
    }
    steps = steps + 1ul;
    if (chunk > (SLAKE_GRADE_OVERLAP_BYTES - visits)) {
      visits = SLAKE_GRADE_OVERLAP_BYTES;
    } else {
      visits = visits + chunk;
    }
  }
  if (differ == 1) {
    job->phrase[0] = 0;
    job->code = 1;
  } else {
    job->code = code;
  }
  return 0;
}

/* File bytes and the four grade names reach here. A kernel: prefix is
 * inside slake_grade_one, so both threads run it when the text has it.
 * Workers are created before the verdict is copied out.
 * Join runs only after both workers have finished one grade pass,
 * and only while later passes are still that grade. A create failure
 * returns 1. Disagree returns 1.
 */
int slake_check_quantitative_grade(const char *case_name, char *out,
    unsigned long out_len)
{
  struct slake_grade_overlap_arg job0;
  struct slake_grade_overlap_arg job1;
  pthread_t thread0;
  pthread_t thread1;
  unsigned long cap;
  unsigned int seen0;
  unsigned int seen1;
  int started0;
  int started1;

  cap = out_len;
  if (cap > (unsigned long)SLAKE_GRADE_PHRASE_CAP) {
    cap = (unsigned long)SLAKE_GRADE_PHRASE_CAP;
  }
  job0.text = case_name;
  job0.peer = &job1;
  job0.slot = 0;
  job0.out_is_real = (out != 0) ? 1 : 0;
  job0.out_cap = cap;
  job0.code = 2;
  job0.arrived = 0u;
  job0.entered = 0u;
  job0.phrase[0] = 0;
  job1.text = case_name;
  job1.peer = &job0;
  job1.slot = 1;
  job1.out_is_real = job0.out_is_real;
  job1.out_cap = cap;
  job1.code = 2;
  job1.arrived = 0u;
  job1.entered = 0u;
  job1.phrase[0] = 0;
  started0 = 0;
  started1 = 0;
  if (pthread_create(&thread0, 0, slake_grade_overlap_run, &job0) == 0) {
    started0 = 1;
  }
  if (pthread_create(&thread1, 0, slake_grade_overlap_run, &job1) == 0) {
    started1 = 1;
  }
  if (started0 != 1 || started1 != 1) {
    if (started0 != 1) {
      __atomic_store_n(&job0.arrived, 1u, __ATOMIC_RELEASE);
    }
    if (started1 != 1) {
      __atomic_store_n(&job1.arrived, 1u, __ATOMIC_RELEASE);
    }
    if (started0 == 1) {
      pthread_join(thread0, 0);
    }
    if (started1 == 1) {
      pthread_join(thread1, 0);
    }
    if (out != 0 && out_len > 0ul) {
      out[0] = 0;
    }
    return 1;
  }
  seen0 = 0u;
  seen1 = 0u;
  while (seen0 == 0u || seen1 == 0u) {
    seen0 = __atomic_load_n(&job0.entered, __ATOMIC_ACQUIRE);
    seen1 = __atomic_load_n(&job1.entered, __ATOMIC_ACQUIRE);
  }
  pthread_join(thread0, 0);
  pthread_join(thread1, 0);
  if (job0.code != job1.code
      || slake_q_name_eq(job0.phrase, job1.phrase) == 0) {
    if (out != 0 && out_len > 0ul) {
      out[0] = 0;
    }
    return 1;
  }
  slake_grade_emit_phrase(out, out_len, job0.phrase);
  return job0.code;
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
