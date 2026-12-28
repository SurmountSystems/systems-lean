/* SPDX-License-Identifier: Unlicense */
/* SLAKE_FROM_LEAN_C_V0 -- Lean 4.37.1 producer header. */
/* SLAKE_EMIT_FREESTANDING_C_V0. UNIT_SURFACE. RUNTIME-FS. no product GC. */
/* not Lean managed runtime. product residual free. not PROVABLY. */
/* Spec 0002 Clause 4.1 item 3. Clause 4.2 items 2, 4, 5. Clause 3.21 Step. */
/* Clause 3.4-3.6. Clause 4.1 items 1-3. QuantElab 0/1/omega. */
/* HostTerm IR. HostKernel EnvState / stepFn remaining fuel / Step. Not a template stamp. */
#ifndef SLAKE_FREESTANDING_H
#define SLAKE_FREESTANDING_H

#ifdef __cplusplus
extern "C" {
#endif

struct slake_from_lean_pair {
  unsigned char *left;
  unsigned char *right;
};

unsigned char *slake_from_lean_alloc(unsigned n);
int slake_from_lean_free(unsigned char **cell);
struct slake_from_lean_pair *slake_from_lean_pair_alloc(unsigned n);
int slake_from_lean_pair_free_left(struct slake_from_lean_pair *pair);
int slake_from_lean_pair_free_right(struct slake_from_lean_pair *pair);
int slake_from_lean_residualFreeClaimed(void);
int slake_from_lean_productSelfHostCompleteClaimed(void);

/* HostTerm IR and HostKernel EnvState / Config / Step. */
/* Spec 0002 Clause 3.21 Step. EnvState already migrated. */
enum slake_HostTerm_HostType_tag {
  SLAKE_HOSTTERM_HOSTTYPE_MULT = 0,
  SLAKE_HOSTTERM_HOSTTYPE_NAT = 1,
  SLAKE_HOSTTERM_HOSTTYPE_STRING = 2,
  SLAKE_HOSTTERM_HOSTTYPE_BOOL = 3,
  SLAKE_HOSTTERM_HOSTTYPE_OPTION = 4,
  SLAKE_HOSTTERM_HOSTTYPE_NAMED = 5,
  SLAKE_HOSTTERM_HOSTTYPE_ARROW = 6
};

struct slake_HostTerm_HostType {
  int tag;
  const struct slake_HostTerm_HostType *elem;
  const char *named;
  const struct slake_HostTerm_HostType *dom;
  const struct slake_HostTerm_HostType *cod;
};

enum slake_HostTerm_Pat_tag {
  SLAKE_HOSTTERM_PAT_WILD = 0,
  SLAKE_HOSTTERM_PAT_LITNAT = 1,
  SLAKE_HOSTTERM_PAT_VAR = 2,
  SLAKE_HOSTTERM_PAT_CTOR0 = 3,
  SLAKE_HOSTTERM_PAT_SOMEVAR = 4
};

struct slake_HostTerm_Pat {
  int tag;
  unsigned litnat;
  const char *name;
};

enum slake_HostTerm_Term_tag {
  SLAKE_HOSTTERM_TERM_VAR = 0,
  SLAKE_HOSTTERM_TERM_LITNAT = 1,
  SLAKE_HOSTTERM_TERM_LITSTRING = 2,
  SLAKE_HOSTTERM_TERM_LITBOOL = 3,
  SLAKE_HOSTTERM_TERM_CONST = 4,
  SLAKE_HOSTTERM_TERM_APP = 5,
  SLAKE_HOSTTERM_TERM_SOME = 6,
  SLAKE_HOSTTERM_TERM_NONE = 7,
  SLAKE_HOSTTERM_TERM_MATCH = 8,
  SLAKE_HOSTTERM_TERM_ITE = 9,
  SLAKE_HOSTTERM_TERM_STRUCTLIT = 10,
  SLAKE_HOSTTERM_TERM_DECIDEEQ = 11,
  SLAKE_HOSTTERM_TERM_PROJ = 12
};

struct slake_HostTerm_Arm;
struct slake_HostTerm_Field;

struct slake_HostTerm_Term {
  int tag;
  const char *name;
  unsigned litnat;
  int litbool;
  const char *litstring;
  const struct slake_HostTerm_Term *fn;
  const struct slake_HostTerm_Term *arg;
  const struct slake_HostTerm_Term *inner;
  const struct slake_HostTerm_Arm *arms;
  const struct slake_HostTerm_Term *c;
  const struct slake_HostTerm_Term *t;
  const struct slake_HostTerm_Term *e;
  const struct slake_HostTerm_Field *fields;
  const char *field;
  const struct slake_HostTerm_Term *lhs;
  const struct slake_HostTerm_Term *rhs;
};

struct slake_HostTerm_Arm {
  struct slake_HostTerm_Pat pat;
  const struct slake_HostTerm_Term *body;
  const struct slake_HostTerm_Arm *next;
};

struct slake_HostTerm_Field {
  const char *name;
  const struct slake_HostTerm_Term *tm;
  const struct slake_HostTerm_Field *next;
};

struct slake_HostTerm_Ctor {
  const char *name;
  const struct slake_HostTerm_Ctor *next;
};

struct slake_HostTerm_FieldDecl {
  const char *name;
  const struct slake_HostTerm_HostType *ty;
  const struct slake_HostTerm_FieldDecl *next;
};

struct slake_HostTerm_Binder {
  const char *name;
  const struct slake_HostTerm_HostType *ty;
  const struct slake_HostTerm_Binder *next;
};

enum slake_HostTerm_Cmd_tag {
  SLAKE_HOSTTERM_CMD_IMPORTMODULE = 0,
  SLAKE_HOSTTERM_CMD_NAMESPACE = 1,
  SLAKE_HOSTTERM_CMD_ENDNAMESPACE = 2,
  SLAKE_HOSTTERM_CMD_OPENNS = 3,
  SLAKE_HOSTTERM_CMD_INDUCTIVE = 4,
  SLAKE_HOSTTERM_CMD_DEF = 5,
  SLAKE_HOSTTERM_CMD_CHECK = 6,
  SLAKE_HOSTTERM_CMD_STRUCTURE = 7,
  SLAKE_HOSTTERM_CMD_DEFBIND = 8
};

struct slake_HostTerm_Cmd {
  int tag;
  const char *name;
  const struct slake_HostTerm_HostType *ty;
  const struct slake_HostTerm_Term *body;
  const struct slake_HostTerm_Term *tm;
  const struct slake_HostTerm_Ctor *ctors;
  const struct slake_HostTerm_FieldDecl *fields;
  const struct slake_HostTerm_Binder *binders;
  const struct slake_HostTerm_HostType *ret;
  const struct slake_HostTerm_Cmd *next;
};

struct slake_HostKernel_EnvEntry {
  const char *name;
  const struct slake_HostTerm_HostType *ty;
  const struct slake_HostKernel_EnvEntry *next;
};

struct slake_HostKernel_DefEntry {
  const char *name;
  const char *binder;
  const struct slake_HostTerm_Term *body;
  const struct slake_HostKernel_DefEntry *next;
};

struct slake_HostKernel_StructField {
  const char *name;
  const struct slake_HostTerm_HostType *ty;
  const struct slake_HostKernel_StructField *next;
};

struct slake_HostKernel_StructEntry {
  const char *name;
  const struct slake_HostKernel_StructField *fields;
  const struct slake_HostKernel_StructEntry *next;
};

struct slake_HostKernel_EnvState {
  const struct slake_HostKernel_EnvEntry *env;
  const struct slake_HostKernel_DefEntry *defs;
  const struct slake_HostKernel_StructEntry *ss;
};

enum slake_HostKernel_Config_tag {
  SLAKE_HOSTKERNEL_CONFIG_GO = 0,
  SLAKE_HOSTKERNEL_CONFIG_DONE = 1,
  SLAKE_HOSTKERNEL_CONFIG_FAULT = 2
};

enum slake_HostKernel_Fault {
  SLAKE_HOSTKERNEL_FAULT_ILLEGAL = 0
};

struct slake_HostKernel_Config {
  int tag;
  struct slake_HostKernel_EnvState st;
  const struct slake_HostTerm_Cmd *rest;
  int fault;
  unsigned fuel;
};

unsigned slake_HostKernel_kernelFuel(void);
int slake_HostTerm_nameOk(const char *name);
int slake_HostTerm_hostTypeOk(const struct slake_HostTerm_HostType *ty);
int slake_HostTerm_patOk(const struct slake_HostTerm_Pat *p);
int slake_HostTerm_termOkN(unsigned fuel, const struct slake_HostTerm_Term *t);
int slake_HostTerm_hostTypeEq(const struct slake_HostTerm_HostType *a, const struct slake_HostTerm_HostType *b);
int slake_HostKernel_inferTermN(unsigned fuel, const struct slake_HostKernel_EnvEntry *env, const struct slake_HostKernel_DefEntry *defs, const struct slake_HostKernel_StructEntry *ss, const struct slake_HostTerm_HostType *expected, const struct slake_HostTerm_Term *t, const struct slake_HostTerm_HostType **out);
int slake_HostKernel_checkTermN(unsigned fuel, const struct slake_HostKernel_EnvEntry *env, const struct slake_HostKernel_DefEntry *defs, const struct slake_HostKernel_StructEntry *ss, const struct slake_HostTerm_HostType *ty, const struct slake_HostTerm_Term *t);
int slake_HostKernel_evalInStep(const struct slake_HostKernel_DefEntry *defs, const struct slake_HostTerm_Cmd *c);
int slake_HostKernel_checkCmdN(unsigned fuel, struct slake_HostKernel_EnvState st, const struct slake_HostTerm_Cmd *c, struct slake_HostKernel_EnvState *out);
struct slake_HostKernel_Config slake_HostKernel_stepFn(struct slake_HostKernel_Config before);
struct slake_HostKernel_Config slake_HostKernel_execGo(unsigned remaining, struct slake_HostKernel_EnvState st, const struct slake_HostTerm_Cmd *cmds);
int slake_HostKernel_Step(struct slake_HostKernel_Config before, struct slake_HostKernel_Config after);
int slake_HostKernel_isFault(struct slake_HostKernel_Config c);

/* QTT 0/1/omega on term values. Spec 0002 Clause 3.4-3.6. */
/* SLAKE_QTT_ELAB_EMIT_V1 */
/* Clause 4.1 items 1-3. Allocate/free lowering, not a comment. */
enum slake_qtt {
  SLAKE_QTT_0 = 0,
  SLAKE_QTT_1 = 1,
  SLAKE_QTT_OMEGA = 2
};

enum slake_qtt_term_tag {
  SLAKE_QTT_UNIT = 0,
  SLAKE_QTT_OCC = 1,
  SLAKE_QTT_TYPEFORM = 2,
  SLAKE_QTT_PAIR = 3,
  SLAKE_QTT_LAM = 4,
  SLAKE_QTT_APP = 5,
  SLAKE_QTT_MATCHRT = 6
};

enum slake_qtt_use {
  SLAKE_QTT_USE_ERASED = 0,
  SLAKE_QTT_USE_RUNTIME = 1
};

enum slake_qtt_kind {
  SLAKE_QTT_KIND_BITS = 0,
  SLAKE_QTT_KIND_OWNER = 1
};

enum slake_qtt_heap_tag {
  SLAKE_QTT_HEAP_CELL = 0,
  SLAKE_QTT_HEAP_PAIR = 1,
  SLAKE_QTT_HEAP_LAM = 2,
  SLAKE_QTT_HEAP_APP = 3
};

struct slake_qtt_term {
  int tag;
  int use;
  const char *name;
  int bound;
  const struct slake_qtt_term *a;
  const struct slake_qtt_term *b;
};

struct slake_qtt_heap_owner {
  int tag;
  int grade;
  int kind;
  const char *name;
  const struct slake_qtt_heap_owner *a;
  const struct slake_qtt_heap_owner *b;
};

int slake_qtt_is_valid(int grade);
int slake_qtt_add(int a, int b);
int slake_qtt_mul(int a, int b);
int slake_qtt_le(int a, int b);
int slake_qtt_judge_binder(int bound, int used, int runtime);
unsigned char *slake_qtt_alloc(int grade, unsigned n);
int slake_qtt_free(int grade, unsigned char **cell);
int slake_qtt_copy(int grade, unsigned char *src, unsigned char **dst, unsigned n);
int slake_qtt_check_grade(const struct slake_qtt_term *t);
int slake_qtt_host_verdict(int case_id);
int slake_qtt_check_case(int case_id);
int slake_qtt_walk_heap_owner(const struct slake_qtt_heap_owner *t);
int slake_qtt_elab_alloc(int grade, int kind);
int slake_qtt_elab_unrestricted(const struct slake_qtt_term *t);
int slake_qtt_elab_value(const struct slake_qtt_term *t);
int slake_qtt_elab_case(int case_id);

#ifdef __cplusplus
}
#endif

#endif
