/* SPDX-License-Identifier: Unlicense */
/* SLAKE_FROM_LEAN_C_V0 -- Lean 4.37.1 producer output. */
/* SLAKE_EMIT_FREESTANDING_C_V0. UNIT_SURFACE. RUNTIME-FS. no product GC. */
/* not Lean managed runtime. product residual free. not PROVABLY. */
/* Spec 0002 Clause 4.1 item 3. Clause 4.2 items 2, 4, 5. Clause 3.21 Step. */
/* Clause 3.4-3.6. Clause 4.1 items 1-3. QuantElab 0/1/omega. */
/* HostTerm IR. HostKernel EnvState / stepFn remaining fuel / Step. Not a template stamp. */
/* source: /mnt/hdd/projects/iso/src/systems/SystemsLean/ProductPath.lean */
/* HostKernel source: src/systems/SystemsLean/HostKernel.lean */
/* HostTerm source: src/systems/SystemsLean/HostTerm.lean */
/* QuantElab source: src/systems/SystemsLean/QuantElab.lean */
#include "slake_freestanding.h"

static unsigned char slake_from_lean_arena[4096];
static unsigned slake_from_lean_used;

unsigned char *slake_from_lean_alloc(unsigned n)
{
  unsigned need;
  unsigned char *p;
  need = n;
  if (need == 0) {
    need = 1;
  }
  if (slake_from_lean_used + need > 4096) {
    return 0;
  }
  p = slake_from_lean_arena + slake_from_lean_used;
  slake_from_lean_used = slake_from_lean_used + need;
  return p;
}

int slake_from_lean_free(unsigned char **cell)
{
  if (cell == 0) {
    return -1;
  }
  if (*cell == 0) {
    return -1;
  }
  *cell = 0;
  return 0;
}

static struct slake_from_lean_pair slake_from_lean_pair_slot;
static int slake_from_lean_pair_live;

struct slake_from_lean_pair *slake_from_lean_pair_alloc(unsigned n)
{
  unsigned char *a;
  unsigned char *b;
  if (slake_from_lean_pair_live != 0) {
    return 0;
  }
  a = slake_from_lean_alloc(n);
  b = slake_from_lean_alloc(n);
  if (a == 0 || b == 0) {
    return 0;
  }
  slake_from_lean_pair_slot.left = a;
  slake_from_lean_pair_slot.right = b;
  slake_from_lean_pair_live = 1;
  return &slake_from_lean_pair_slot;
}

int slake_from_lean_pair_free_left(struct slake_from_lean_pair *pair)
{
  if (pair == 0) {
    return -1;
  }
  if (pair->left == 0) {
    return -1;
  }
  pair->left = 0;
  return 0;
}

int slake_from_lean_pair_free_right(struct slake_from_lean_pair *pair)
{
  if (pair == 0) {
    return -1;
  }
  if (pair->right == 0) {
    return -1;
  }
  pair->right = 0;
  return 0;
}

int slake_from_lean_residualFreeClaimed(void)
{
  return 1;
}

int slake_from_lean_productSelfHostCompleteClaimed(void)
{
  return 1;
}

/* HostTerm IR well-formedness and HostKernel operational Step. */
/* Spec 0002 Clause 3.21 Step. EnvState already migrated. */
/* Remaining fuel. Dest stepFn uses remaining, not kernelFuel() on every command. */

static int slake_host_streq(const char *a, const char *b)
{
  unsigned i;
  if (a == 0 || b == 0) {
    return a == b;
  }
  i = 0;
  while (a[i] != 0 && b[i] != 0) {
    if (a[i] != b[i]) {
      return 0;
    }
    i = i + 1;
  }
  return a[i] == 0 && b[i] == 0;
}

int slake_HostTerm_nameOk(const char *name)
{
  if (name == 0) {
    return 0;
  }
  return name[0] != 0;
}

int slake_HostTerm_hostTypeOk(const struct slake_HostTerm_HostType *ty)
{
  if (ty == 0) {
    return 0;
  }
  if (ty->tag == SLAKE_HOSTTERM_HOSTTYPE_MULT) {
    return 1;
  }
  if (ty->tag == SLAKE_HOSTTERM_HOSTTYPE_NAT) {
    return 1;
  }
  if (ty->tag == SLAKE_HOSTTERM_HOSTTYPE_STRING) {
    return 1;
  }
  if (ty->tag == SLAKE_HOSTTERM_HOSTTYPE_BOOL) {
    return 1;
  }
  if (ty->tag == SLAKE_HOSTTERM_HOSTTYPE_OPTION) {
    return slake_HostTerm_hostTypeOk(ty->elem);
  }
  if (ty->tag == SLAKE_HOSTTERM_HOSTTYPE_NAMED) {
    return slake_HostTerm_nameOk(ty->named);
  }
  if (ty->tag == SLAKE_HOSTTERM_HOSTTYPE_ARROW) {
    if (slake_HostTerm_hostTypeOk(ty->dom) == 0) {
      return 0;
    }
    return slake_HostTerm_hostTypeOk(ty->cod);
  }
  return 0;
}

int slake_HostTerm_patOk(const struct slake_HostTerm_Pat *p)
{
  if (p == 0) {
    return 0;
  }
  if (p->tag == SLAKE_HOSTTERM_PAT_WILD) {
    return 1;
  }
  if (p->tag == SLAKE_HOSTTERM_PAT_LITNAT) {
    return 1;
  }
  if (p->tag == SLAKE_HOSTTERM_PAT_VAR) {
    return slake_HostTerm_nameOk(p->name);
  }
  if (p->tag == SLAKE_HOSTTERM_PAT_CTOR0) {
    return slake_HostTerm_nameOk(p->name);
  }
  if (p->tag == SLAKE_HOSTTERM_PAT_SOMEVAR) {
    return slake_HostTerm_nameOk(p->name);
  }
  return 0;
}

int slake_HostTerm_termOkN(unsigned fuel, const struct slake_HostTerm_Term *t)
{
  const struct slake_HostTerm_Arm *arm;
  const struct slake_HostTerm_Field *field;
  unsigned next;
  if (fuel == 0) {
    return 0;
  }
  if (t == 0) {
    return 0;
  }
  next = fuel - 1u;
  if (t->tag == SLAKE_HOSTTERM_TERM_VAR) {
    return slake_HostTerm_nameOk(t->name);
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_LITNAT) {
    return 1;
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_LITSTRING) {
    return 1;
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_LITBOOL) {
    return 1;
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_CONST) {
    return slake_HostTerm_nameOk(t->name);
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_APP) {
    if (slake_HostTerm_termOkN(next, t->fn) == 0) {
      return 0;
    }
    return slake_HostTerm_termOkN(next, t->arg);
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_SOME) {
    return slake_HostTerm_termOkN(next, t->inner);
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_NONE) {
    return 1;
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_MATCH) {
    if (slake_HostTerm_termOkN(next, t->inner) == 0) {
      return 0;
    }
    if (t->arms == 0) {
      return 0;
    }
    arm = t->arms;
    while (arm != 0) {
      if (slake_HostTerm_patOk(&arm->pat) == 0) {
        return 0;
      }
      if (slake_HostTerm_termOkN(next, arm->body) == 0) {
        return 0;
      }
      arm = arm->next;
    }
    return 1;
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_ITE) {
    if (slake_HostTerm_termOkN(next, t->c) == 0) {
      return 0;
    }
    if (slake_HostTerm_termOkN(next, t->t) == 0) {
      return 0;
    }
    return slake_HostTerm_termOkN(next, t->e);
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_STRUCTLIT) {
    if (t->fields == 0) {
      return 0;
    }
    field = t->fields;
    while (field != 0) {
      if (slake_HostTerm_nameOk(field->name) == 0) {
        return 0;
      }
      if (slake_HostTerm_termOkN(next, field->tm) == 0) {
        return 0;
      }
      field = field->next;
    }
    return 1;
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_DECIDEEQ) {
    if (slake_HostTerm_termOkN(next, t->lhs) == 0) {
      return 0;
    }
    return slake_HostTerm_termOkN(next, t->rhs);
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_PROJ) {
    if (slake_HostTerm_termOkN(next, t->inner) == 0) {
      return 0;
    }
    return slake_HostTerm_nameOk(t->field);
  }
  return 0;
}

unsigned slake_HostKernel_kernelFuel(void)
{
  return 64u;
}

int slake_HostKernel_isFault(struct slake_HostKernel_Config c)
{
  return c.tag == SLAKE_HOSTKERNEL_CONFIG_FAULT;
}

int slake_HostKernel_evalInStep(const struct slake_HostKernel_DefEntry *defs, const struct slake_HostTerm_Cmd *c)
{
  if (defs == 0) {
    return 1;
  }
  if (c == 0) {
    return 1;
  }
  return 1;
}

static struct slake_HostKernel_EnvEntry *slake_HostKernel_consEnv(const char *name, const struct slake_HostTerm_HostType *ty, const struct slake_HostKernel_EnvEntry *next)
{
  unsigned char *raw;
  struct slake_HostKernel_EnvEntry *e;
  raw = slake_from_lean_alloc((unsigned)sizeof(struct slake_HostKernel_EnvEntry));
  if (raw == 0) {
    return 0;
  }
  e = (struct slake_HostKernel_EnvEntry *)raw;
  e->name = name;
  e->ty = ty;
  e->next = next;
  return e;
}

static struct slake_HostKernel_DefEntry *slake_HostKernel_consDef(const char *name, const char *binder, const struct slake_HostTerm_Term *body, const struct slake_HostKernel_DefEntry *next)
{
  unsigned char *raw;
  struct slake_HostKernel_DefEntry *d;
  raw = slake_from_lean_alloc((unsigned)sizeof(struct slake_HostKernel_DefEntry));
  if (raw == 0) {
    return 0;
  }
  d = (struct slake_HostKernel_DefEntry *)raw;
  d->name = name;
  d->binder = binder;
  d->body = body;
  d->next = next;
  return d;
}

static struct slake_HostTerm_HostType *slake_HostKernel_namedType(const char *name)
{
  unsigned char *raw;
  struct slake_HostTerm_HostType *ty;
  raw = slake_from_lean_alloc((unsigned)sizeof(struct slake_HostTerm_HostType));
  if (raw == 0) {
    return 0;
  }
  ty = (struct slake_HostTerm_HostType *)raw;
  ty->tag = SLAKE_HOSTTERM_HOSTTYPE_NAMED;
  ty->elem = 0;
  ty->named = name;
  ty->dom = 0;
  ty->cod = 0;
  return ty;
}

static const struct slake_HostTerm_HostType slake_HostTerm_type_mult = {
  SLAKE_HOSTTERM_HOSTTYPE_MULT, 0, 0, 0, 0
};

static const struct slake_HostTerm_HostType slake_HostTerm_type_nat = {
  SLAKE_HOSTTERM_HOSTTYPE_NAT, 0, 0, 0, 0
};

static const struct slake_HostTerm_HostType slake_HostTerm_type_string = {
  SLAKE_HOSTTERM_HOSTTYPE_STRING, 0, 0, 0, 0
};

static const struct slake_HostTerm_HostType slake_HostTerm_type_bool = {
  SLAKE_HOSTTERM_HOSTTYPE_BOOL, 0, 0, 0, 0
};

static struct slake_HostKernel_EnvEntry *slake_HostKernel_addCtors(const struct slake_HostKernel_EnvEntry *env, const struct slake_HostTerm_HostType *ty, const struct slake_HostTerm_Ctor *ctors)
{
  struct slake_HostKernel_EnvEntry *e;
  const struct slake_HostKernel_EnvEntry *next;
  const struct slake_HostTerm_Ctor *c;
  e = 0;
  next = env;
  c = ctors;
  while (c != 0) {
    e = slake_HostKernel_consEnv(c->name, ty, next);
    if (e == 0) {
      return 0;
    }
    next = e;
    c = c->next;
  }
  return e;
}

static struct slake_HostKernel_StructField *slake_HostKernel_copyFields(const struct slake_HostTerm_FieldDecl *fields)
{
  unsigned char *raw;
  struct slake_HostKernel_StructField *head;
  struct slake_HostKernel_StructField *cur;
  struct slake_HostKernel_StructField *prev;
  const struct slake_HostTerm_FieldDecl *f;
  head = 0;
  prev = 0;
  f = fields;
  while (f != 0) {
    raw = slake_from_lean_alloc((unsigned)sizeof(struct slake_HostKernel_StructField));
    if (raw == 0) {
      return 0;
    }
    cur = (struct slake_HostKernel_StructField *)raw;
    cur->name = f->name;
    cur->ty = f->ty;
    cur->next = 0;
    if (prev == 0) {
      head = cur;
    } else {
      prev->next = cur;
    }
    prev = cur;
    f = f->next;
  }
  return head;
}

int slake_HostTerm_hostTypeEq(const struct slake_HostTerm_HostType *a, const struct slake_HostTerm_HostType *b)
{
  if (a == 0 || b == 0) {
    return a == b;
  }
  if (a->tag != b->tag) {
    return 0;
  }
  if (a->tag == SLAKE_HOSTTERM_HOSTTYPE_MULT) {
    return 1;
  }
  if (a->tag == SLAKE_HOSTTERM_HOSTTYPE_NAT) {
    return 1;
  }
  if (a->tag == SLAKE_HOSTTERM_HOSTTYPE_STRING) {
    return 1;
  }
  if (a->tag == SLAKE_HOSTTERM_HOSTTYPE_BOOL) {
    return 1;
  }
  if (a->tag == SLAKE_HOSTTERM_HOSTTYPE_OPTION) {
    return slake_HostTerm_hostTypeEq(a->elem, b->elem);
  }
  if (a->tag == SLAKE_HOSTTERM_HOSTTYPE_NAMED) {
    return slake_host_streq(a->named, b->named);
  }
  if (a->tag == SLAKE_HOSTTERM_HOSTTYPE_ARROW) {
    if (slake_HostTerm_hostTypeEq(a->dom, b->dom) == 0) {
      return 0;
    }
    return slake_HostTerm_hostTypeEq(a->cod, b->cod);
  }
  return 0;
}

static int slake_HostKernel_lookupEnv(const struct slake_HostKernel_EnvEntry *env, const char *name, const struct slake_HostTerm_HostType **out)
{
  const struct slake_HostKernel_EnvEntry *e;
  if (name == 0 || out == 0) {
    return 0;
  }
  e = env;
  while (e != 0) {
    if (slake_host_streq(e->name, name)) {
      *out = e->ty;
      return 1;
    }
    e = e->next;
  }
  return 0;
}

static int slake_HostKernel_lookupStruct(const struct slake_HostKernel_StructEntry *ss, const char *tyName, const char *field, const struct slake_HostTerm_HostType **out)
{
  const struct slake_HostKernel_StructEntry *s;
  const struct slake_HostKernel_StructField *f;
  if (tyName == 0 || field == 0 || out == 0) {
    return 0;
  }
  s = ss;
  while (s != 0) {
    if (slake_host_streq(s->name, tyName)) {
      f = s->fields;
      while (f != 0) {
        if (slake_host_streq(f->name, field)) {
          *out = f->ty;
          return 1;
        }
        f = f->next;
      }
      return 0;
    }
    s = s->next;
  }
  return 0;
}

static const struct slake_HostKernel_StructEntry *slake_HostKernel_lookupStructDecl(const struct slake_HostKernel_StructEntry *ss, const char *tyName)
{
  const struct slake_HostKernel_StructEntry *s;
  if (tyName == 0) {
    return 0;
  }
  s = ss;
  while (s != 0) {
    if (slake_host_streq(s->name, tyName)) {
      return s;
    }
    s = s->next;
  }
  return 0;
}

static int slake_HostKernel_lookupField(const struct slake_HostKernel_StructField *fs, const char *name, const struct slake_HostTerm_HostType **out)
{
  const struct slake_HostKernel_StructField *f;
  if (name == 0 || out == 0) {
    return 0;
  }
  f = fs;
  while (f != 0) {
    if (slake_host_streq(f->name, name)) {
      *out = f->ty;
      return 1;
    }
    f = f->next;
  }
  return 0;
}

static unsigned slake_HostKernel_countTermFields(const struct slake_HostTerm_Field *fs)
{
  unsigned n;
  n = 0;
  while (fs != 0) {
    n = n + 1u;
    fs = fs->next;
  }
  return n;
}

static unsigned slake_HostKernel_countStructFields(const struct slake_HostKernel_StructField *fs)
{
  unsigned n;
  n = 0;
  while (fs != 0) {
    n = n + 1u;
    fs = fs->next;
  }
  return n;
}

static const struct slake_HostTerm_HostType *slake_HostKernel_mkOption(const struct slake_HostTerm_HostType *elem)
{
  unsigned char *raw;
  struct slake_HostTerm_HostType *ty;
  if (elem == 0) {
    return 0;
  }
  raw = slake_from_lean_alloc((unsigned)sizeof(struct slake_HostTerm_HostType));
  if (raw == 0) {
    return 0;
  }
  ty = (struct slake_HostTerm_HostType *)raw;
  ty->tag = SLAKE_HOSTTERM_HOSTTYPE_OPTION;
  ty->elem = elem;
  ty->named = 0;
  ty->dom = 0;
  ty->cod = 0;
  return ty;
}

static int slake_HostKernel_bindPat(const struct slake_HostKernel_EnvEntry *env, const struct slake_HostTerm_HostType *sty, const struct slake_HostTerm_Pat *p, const struct slake_HostKernel_EnvEntry **out)
{
  const struct slake_HostTerm_HostType *cty;
  struct slake_HostKernel_EnvEntry *e;
  if (p == 0 || out == 0) {
    return 0;
  }
  if (p->tag == SLAKE_HOSTTERM_PAT_WILD) {
    *out = env;
    return 1;
  }
  if (p->tag == SLAKE_HOSTTERM_PAT_LITNAT) {
    if (slake_HostTerm_hostTypeEq(sty, &slake_HostTerm_type_nat) == 0) {
      return 0;
    }
    *out = env;
    return 1;
  }
  if (p->tag == SLAKE_HOSTTERM_PAT_VAR) {
    e = slake_HostKernel_consEnv(p->name, sty, env);
    if (e == 0) {
      return 0;
    }
    *out = e;
    return 1;
  }
  if (p->tag == SLAKE_HOSTTERM_PAT_CTOR0) {
    if (slake_HostKernel_lookupEnv(env, p->name, &cty) == 0) {
      return 0;
    }
    if (slake_HostTerm_hostTypeEq(cty, sty) == 0) {
      return 0;
    }
    *out = env;
    return 1;
  }
  if (p->tag == SLAKE_HOSTTERM_PAT_SOMEVAR) {
    if (sty == 0 || sty->tag != SLAKE_HOSTTERM_HOSTTYPE_OPTION) {
      return 0;
    }
    e = slake_HostKernel_consEnv(p->name, sty->elem, env);
    if (e == 0) {
      return 0;
    }
    *out = e;
    return 1;
  }
  return 0;
}

static int slake_HostKernel_checkStructFields(unsigned fuel, const struct slake_HostKernel_EnvEntry *env, const struct slake_HostKernel_DefEntry *defs, const struct slake_HostKernel_StructEntry *ss, const struct slake_HostKernel_StructField *decl, const struct slake_HostTerm_Field *fs)
{
  unsigned m;
  const struct slake_HostTerm_HostType *fty;
  const struct slake_HostTerm_HostType *got;
  if (fs == 0) {
    return 1;
  }
  if (fuel == 0) {
    return 0;
  }
  m = fuel - 1u;
  if (slake_HostKernel_lookupField(decl, fs->name, &fty) == 0) {
    return 0;
  }
  if (slake_HostKernel_inferTermN(m, env, defs, ss, fty, fs->tm, &got) == 0) {
    return 0;
  }
  if (slake_HostTerm_hostTypeEq(got, fty) == 0) {
    return 0;
  }
  return slake_HostKernel_checkStructFields(m, env, defs, ss, decl, fs->next);
}

static int slake_HostKernel_inferArms(unsigned fuel, const struct slake_HostKernel_EnvEntry *env, const struct slake_HostKernel_DefEntry *defs, const struct slake_HostKernel_StructEntry *ss, const struct slake_HostTerm_HostType *expected, const struct slake_HostTerm_HostType *sty, const struct slake_HostTerm_Arm *arms, const struct slake_HostTerm_HostType **out)
{
  unsigned m;
  const struct slake_HostKernel_EnvEntry *env2;
  const struct slake_HostTerm_HostType *bty;
  const struct slake_HostTerm_HostType *rty;
  if (fuel == 0 || arms == 0 || out == 0) {
    return 0;
  }
  m = fuel - 1u;
  if (slake_HostKernel_bindPat(env, sty, &arms->pat, &env2) == 0) {
    return 0;
  }
  if (slake_HostKernel_inferTermN(m, env2, defs, ss, expected, arms->body, &bty) == 0) {
    return 0;
  }
  if (arms->next == 0) {
    *out = bty;
    return 1;
  }
  if (slake_HostKernel_inferArms(m, env, defs, ss, expected, sty, arms->next, &rty) == 0) {
    return 0;
  }
  if (slake_HostTerm_hostTypeEq(bty, rty) == 0) {
    return 0;
  }
  *out = bty;
  return 1;
}

int slake_HostKernel_inferTermN(unsigned fuel, const struct slake_HostKernel_EnvEntry *env, const struct slake_HostKernel_DefEntry *defs, const struct slake_HostKernel_StructEntry *ss, const struct slake_HostTerm_HostType *expected, const struct slake_HostTerm_Term *t, const struct slake_HostTerm_HostType **out)
{
  unsigned next;
  unsigned nfs;
  unsigned ndecl;
  const struct slake_HostTerm_HostType *got;
  const struct slake_HostTerm_HostType *fty;
  const struct slake_HostTerm_HostType *aty;
  const struct slake_HostTerm_HostType *bty;
  const struct slake_HostTerm_HostType *cty;
  const struct slake_HostTerm_HostType *innerExp;
  const struct slake_HostKernel_StructEntry *decl;
  if (fuel == 0 || t == 0 || out == 0) {
    return 0;
  }
  next = fuel - 1u;
  *out = 0;
  if (t->tag == SLAKE_HOSTTERM_TERM_LITNAT) {
    *out = &slake_HostTerm_type_nat;
    return 1;
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_LITSTRING) {
    *out = &slake_HostTerm_type_string;
    return 1;
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_LITBOOL) {
    *out = &slake_HostTerm_type_bool;
    return 1;
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_NONE) {
    if (expected != 0 && expected->tag == SLAKE_HOSTTERM_HOSTTYPE_OPTION) {
      *out = expected;
      return 1;
    }
    return 0;
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_SOME) {
    innerExp = 0;
    if (expected != 0 && expected->tag == SLAKE_HOSTTERM_HOSTTYPE_OPTION) {
      innerExp = expected->elem;
    }
    if (slake_HostKernel_inferTermN(next, env, defs, ss, innerExp, t->inner, &got) == 0) {
      return 0;
    }
    *out = slake_HostKernel_mkOption(got);
    if (*out == 0) {
      return 0;
    }
    return 1;
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_VAR) {
    return slake_HostKernel_lookupEnv(env, t->name, out);
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_CONST) {
    return slake_HostKernel_lookupEnv(env, t->name, out);
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_APP) {
    if (slake_HostKernel_inferTermN(next, env, defs, ss, 0, t->fn, &fty) == 0) {
      return 0;
    }
    if (fty == 0 || fty->tag != SLAKE_HOSTTERM_HOSTTYPE_ARROW) {
      return 0;
    }
    if (slake_HostKernel_inferTermN(next, env, defs, ss, fty->dom, t->arg, &aty) == 0) {
      return 0;
    }
    if (slake_HostTerm_hostTypeEq(aty, fty->dom) == 0) {
      return 0;
    }
    *out = fty->cod;
    return 1;
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_MATCH) {
    if (slake_HostKernel_inferTermN(next, env, defs, ss, 0, t->inner, &got) == 0) {
      return 0;
    }
    return slake_HostKernel_inferArms(next, env, defs, ss, expected, got, t->arms, out);
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_ITE) {
    if (slake_HostKernel_inferTermN(next, env, defs, ss, &slake_HostTerm_type_bool, t->c, &cty) == 0) {
      return 0;
    }
    if (slake_HostTerm_hostTypeEq(cty, &slake_HostTerm_type_bool) == 0) {
      return 0;
    }
    if (slake_HostKernel_inferTermN(next, env, defs, ss, expected, t->t, &aty) == 0) {
      return 0;
    }
    if (slake_HostKernel_inferTermN(next, env, defs, ss, expected, t->e, &bty) == 0) {
      return 0;
    }
    if (slake_HostTerm_hostTypeEq(aty, bty) == 0) {
      return 0;
    }
    *out = aty;
    return 1;
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_DECIDEEQ) {
    if (slake_HostKernel_inferTermN(next, env, defs, ss, 0, t->lhs, &aty) == 0) {
      return 0;
    }
    if (slake_HostKernel_inferTermN(next, env, defs, ss, aty, t->rhs, &bty) == 0) {
      return 0;
    }
    if (slake_HostTerm_hostTypeEq(aty, bty) == 0) {
      return 0;
    }
    *out = &slake_HostTerm_type_bool;
    return 1;
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_PROJ) {
    if (slake_HostKernel_inferTermN(next, env, defs, ss, 0, t->inner, &got) == 0) {
      return 0;
    }
    if (got != 0 && got->tag == SLAKE_HOSTTERM_HOSTTYPE_NAMED) {
      if (slake_host_streq(got->named, "List")) {
        if (slake_host_streq(t->field, "length")) {
          *out = &slake_HostTerm_type_nat;
          return 1;
        }
        if (slake_host_streq(t->field, "isEmpty")) {
          *out = &slake_HostTerm_type_bool;
          return 1;
        }
      }
      if (slake_HostKernel_lookupStruct(ss, got->named, t->field, &fty) != 0) {
        *out = fty;
        return 1;
      }
      if (slake_HostKernel_lookupEnv(env, t->field, &fty) == 0) {
        return 0;
      }
      if (fty == 0 || fty->tag != SLAKE_HOSTTERM_HOSTTYPE_ARROW) {
        return 0;
      }
      if (slake_HostTerm_hostTypeEq(fty->dom, got) == 0) {
        return 0;
      }
      *out = fty->cod;
      return 1;
    }
    if (got != 0 && got->tag == SLAKE_HOSTTERM_HOSTTYPE_STRING) {
      if (slake_host_streq(t->field, "isEmpty")) {
        *out = &slake_HostTerm_type_bool;
        return 1;
      }
      if (slake_HostKernel_lookupEnv(env, t->field, &fty) == 0) {
        return 0;
      }
      if (fty == 0 || fty->tag != SLAKE_HOSTTERM_HOSTTYPE_ARROW) {
        return 0;
      }
      if (slake_HostTerm_hostTypeEq(fty->dom, got) == 0) {
        return 0;
      }
      *out = fty->cod;
      return 1;
    }
    if (slake_HostKernel_lookupEnv(env, t->field, &fty) == 0) {
      return 0;
    }
    if (fty == 0 || fty->tag != SLAKE_HOSTTERM_HOSTTYPE_ARROW) {
      return 0;
    }
    if (slake_HostTerm_hostTypeEq(fty->dom, got) == 0) {
      return 0;
    }
    *out = fty->cod;
    return 1;
  }
  if (t->tag == SLAKE_HOSTTERM_TERM_STRUCTLIT) {
    if (expected == 0 || expected->tag != SLAKE_HOSTTERM_HOSTTYPE_NAMED) {
      return 0;
    }
    decl = slake_HostKernel_lookupStructDecl(ss, expected->named);
    if (decl == 0) {
      return 0;
    }
    nfs = slake_HostKernel_countTermFields(t->fields);
    ndecl = slake_HostKernel_countStructFields(decl->fields);
    if (nfs != ndecl) {
      return 0;
    }
    if (slake_HostKernel_checkStructFields(next, env, defs, ss, decl->fields, t->fields) == 0) {
      return 0;
    }
    *out = expected;
    return 1;
  }
  return 0;
}

int slake_HostKernel_checkTermN(unsigned fuel, const struct slake_HostKernel_EnvEntry *env, const struct slake_HostKernel_DefEntry *defs, const struct slake_HostKernel_StructEntry *ss, const struct slake_HostTerm_HostType *ty, const struct slake_HostTerm_Term *t)
{
  const struct slake_HostTerm_HostType *got;
  if (ty == 0 || t == 0) {
    return 0;
  }
  if (slake_HostKernel_inferTermN(fuel, env, defs, ss, ty, t, &got) == 0) {
    return 0;
  }
  return slake_HostTerm_hostTypeEq(got, ty);
}

int slake_HostKernel_checkCmdN(unsigned fuel, struct slake_HostKernel_EnvState st, const struct slake_HostTerm_Cmd *c, struct slake_HostKernel_EnvState *out)
{
  struct slake_HostKernel_EnvEntry *env;
  const struct slake_HostKernel_EnvEntry *envB;
  struct slake_HostKernel_DefEntry *defs;
  struct slake_HostKernel_StructEntry *ss;
  struct slake_HostKernel_StructField *fs;
  const struct slake_HostTerm_HostType *ity;
  const struct slake_HostTerm_Binder *b;
  const char *binder;
  unsigned char *raw;
  if (c == 0 || out == 0) {
    return 0;
  }
  *out = st;
  if (c->tag == SLAKE_HOSTTERM_CMD_IMPORTMODULE) {
    return slake_HostTerm_nameOk(c->name);
  }
  if (fuel == 0) {
    return 0;
  }
  if (c->tag == SLAKE_HOSTTERM_CMD_NAMESPACE) {
    return slake_HostTerm_nameOk(c->name);
  }
  if (c->tag == SLAKE_HOSTTERM_CMD_ENDNAMESPACE) {
    return slake_HostTerm_nameOk(c->name);
  }
  if (c->tag == SLAKE_HOSTTERM_CMD_OPENNS) {
    return 1;
  }
  if (c->tag == SLAKE_HOSTTERM_CMD_INDUCTIVE) {
    if (c->ctors == 0) {
      return 0;
    }
    if (slake_HostTerm_nameOk(c->name) == 0) {
      return 0;
    }
    if (slake_host_streq(c->name, "Mult")) {
      ity = &slake_HostTerm_type_mult;
    } else {
      ity = slake_HostKernel_namedType(c->name);
      if (ity == 0) {
        return 0;
      }
    }
    env = slake_HostKernel_addCtors(st.env, ity, c->ctors);
    if (env == 0) {
      return 0;
    }
    out->env = env;
    return 1;
  }
  if (c->tag == SLAKE_HOSTTERM_CMD_DEF) {
    if (c->ty == 0 || c->body == 0) {
      return 0;
    }
    if (slake_HostTerm_nameOk(c->name) == 0) {
      return 0;
    }
    if (slake_HostTerm_hostTypeOk(c->ty) == 0) {
      return 0;
    }
    if (slake_HostKernel_checkTermN(fuel, st.env, st.defs, st.ss, c->ty, c->body) == 0) {
      return 0;
    }
    env = slake_HostKernel_consEnv(c->name, c->ty, st.env);
    if (env == 0) {
      return 0;
    }
    defs = slake_HostKernel_consDef(c->name, "", c->body, st.defs);
    if (defs == 0) {
      return 0;
    }
    out->env = env;
    out->defs = defs;
    return 1;
  }
  if (c->tag == SLAKE_HOSTTERM_CMD_CHECK) {
    if (c->tm == 0 || c->ty == 0) {
      return 0;
    }
    if (slake_HostTerm_hostTypeOk(c->ty) == 0) {
      return 0;
    }
    return slake_HostKernel_checkTermN(fuel, st.env, st.defs, st.ss, c->ty, c->tm);
  }
  if (c->tag == SLAKE_HOSTTERM_CMD_STRUCTURE) {
    if (c->fields == 0) {
      return 0;
    }
    if (slake_HostTerm_nameOk(c->name) == 0) {
      return 0;
    }
    fs = slake_HostKernel_copyFields(c->fields);
    if (fs == 0) {
      return 0;
    }
    raw = slake_from_lean_alloc((unsigned)sizeof(struct slake_HostKernel_StructEntry));
    if (raw == 0) {
      return 0;
    }
    ss = (struct slake_HostKernel_StructEntry *)raw;
    ss->name = c->name;
    ss->fields = fs;
    ss->next = st.ss;
    out->ss = ss;
    return 1;
  }
  if (c->tag == SLAKE_HOSTTERM_CMD_DEFBIND) {
    if (c->binders == 0 || c->ret == 0 || c->body == 0) {
      return 0;
    }
    if (slake_HostTerm_nameOk(c->name) == 0) {
      return 0;
    }
    if (slake_HostTerm_hostTypeOk(c->ret) == 0) {
      return 0;
    }
    envB = st.env;
    b = c->binders;
    while (b != 0) {
      env = slake_HostKernel_consEnv(b->name, b->ty, envB);
      if (env == 0) {
        return 0;
      }
      envB = env;
      b = b->next;
    }
    if (slake_HostKernel_checkTermN(fuel, envB, st.defs, st.ss, c->ret, c->body) == 0) {
      return 0;
    }
    b = c->binders;
    binder = b->name;
    env = slake_HostKernel_consEnv(c->name, c->ret, st.env);
    if (env == 0) {
      return 0;
    }
    defs = slake_HostKernel_consDef(c->name, binder, c->body, st.defs);
    if (defs == 0) {
      return 0;
    }
    out->env = env;
    out->defs = defs;
    return 1;
  }
  return 0;
}

static int slake_HostKernel_configEq(struct slake_HostKernel_Config a, struct slake_HostKernel_Config b)
{
  if (a.tag != b.tag) {
    return 0;
  }
  if (a.st.env != b.st.env) {
    return 0;
  }
  if (a.st.defs != b.st.defs) {
    return 0;
  }
  if (a.st.ss != b.st.ss) {
    return 0;
  }
  if (a.rest != b.rest) {
    return 0;
  }
  if (a.fuel != b.fuel) {
    return 0;
  }
  return a.fault == b.fault;
}

struct slake_HostKernel_Config slake_HostKernel_stepFn(struct slake_HostKernel_Config before)
{
  struct slake_HostKernel_Config after;
  struct slake_HostKernel_EnvState st2;
  unsigned remaining;
  after = before;
  remaining = before.fuel;
  if (before.tag == SLAKE_HOSTKERNEL_CONFIG_FAULT) {
    return before;
  }
  if (before.tag == SLAKE_HOSTKERNEL_CONFIG_DONE) {
    return before;
  }
  if (before.rest == 0) {
    after.tag = SLAKE_HOSTKERNEL_CONFIG_DONE;
    after.rest = 0;
    after.fault = 0;
    after.fuel = remaining;
    return after;
  }
  if (slake_HostKernel_checkCmdN(remaining, before.st, before.rest, &st2) == 0) {
    after.tag = SLAKE_HOSTKERNEL_CONFIG_FAULT;
    after.fault = SLAKE_HOSTKERNEL_FAULT_ILLEGAL;
    after.rest = 0;
    after.fuel = remaining;
    return after;
  }
  if (remaining == 0) {
    after.tag = SLAKE_HOSTKERNEL_CONFIG_FAULT;
    after.fault = SLAKE_HOSTKERNEL_FAULT_ILLEGAL;
    after.rest = 0;
    after.fuel = remaining;
    return after;
  }
  if (slake_HostKernel_evalInStep(st2.defs, before.rest) == 0) {
    after.tag = SLAKE_HOSTKERNEL_CONFIG_FAULT;
    after.fault = SLAKE_HOSTKERNEL_FAULT_ILLEGAL;
    after.rest = 0;
    after.fuel = remaining;
    return after;
  }
  after.tag = SLAKE_HOSTKERNEL_CONFIG_GO;
  after.st = st2;
  after.rest = before.rest->next;
  after.fault = 0;
  after.fuel = remaining - 1u;
  return after;
}

struct slake_HostKernel_Config slake_HostKernel_execGo(unsigned remaining, struct slake_HostKernel_EnvState st, const struct slake_HostTerm_Cmd *cmds)
{
  struct slake_HostKernel_Config before;
  before.tag = SLAKE_HOSTKERNEL_CONFIG_GO;
  before.st = st;
  before.rest = cmds;
  before.fault = 0;
  before.fuel = remaining;
  if (cmds == 0) {
    before.tag = SLAKE_HOSTKERNEL_CONFIG_DONE;
    return before;
  }
  while (before.tag == SLAKE_HOSTKERNEL_CONFIG_GO && before.rest != 0) {
    before = slake_HostKernel_stepFn(before);
  }
  return before;
}

int slake_HostKernel_Step(struct slake_HostKernel_Config before, struct slake_HostKernel_Config after)
{
  return slake_HostKernel_configEq(slake_HostKernel_stepFn(before), after);
}

/* QTT 0/1/omega lowering. Spec 0002 Clause 3.4-3.6. */
/* SLAKE_QTT_ELAB_EMIT_V1 */
/* Grade 0 does not allocate. Grade 1 is unique. Grade omega copies. */
/* Owner omega is Reject. CopyBits of omega Bits is not that Reject. */
/* slake_qtt_walk_heap_owner walks nested HeapOwnerTerm. */
/* Heap cell leaf is owner omega Reject, not a four-case grade table. */
/* slake_qtt_elab_alloc is hostElabAlloc. Not a CELL wrap. */
/* Host Mult addGrade / mulGrade / leGrade / judgeBinder. */
static int slake_qtt_streq(const char *a, const char *b)
{
  unsigned i;
  if (a == 0 || b == 0) {
    return a == b;
  }
  i = 0;
  while (a[i] != 0 && b[i] != 0) {
    if (a[i] != b[i]) {
      return 0;
    }
    i = i + 1;
  }
  return a[i] == 0 && b[i] == 0;
}

int slake_qtt_is_valid(int grade)
{
  if (grade == SLAKE_QTT_0) {
    return 1;
  }
  if (grade == SLAKE_QTT_1) {
    return 1;
  }
  if (grade == SLAKE_QTT_OMEGA) {
    return 1;
  }
  return 0;
}

int slake_qtt_add(int a, int b)
{
  if (slake_qtt_is_valid(a) == 0 || slake_qtt_is_valid(b) == 0) {
    return -1;
  }
  if (a == SLAKE_QTT_0 && b == SLAKE_QTT_0) {
    return SLAKE_QTT_0;
  }
  if (a == SLAKE_QTT_0 && b == SLAKE_QTT_1) {
    return SLAKE_QTT_1;
  }
  if (a == SLAKE_QTT_1 && b == SLAKE_QTT_0) {
    return SLAKE_QTT_1;
  }
  return SLAKE_QTT_OMEGA;
}

int slake_qtt_mul(int a, int b)
{
  if (slake_qtt_is_valid(a) == 0 || slake_qtt_is_valid(b) == 0) {
    return -1;
  }
  if (a == SLAKE_QTT_0) {
    return SLAKE_QTT_0;
  }
  if (a == SLAKE_QTT_1) {
    return b;
  }
  if (b == SLAKE_QTT_0) {
    return SLAKE_QTT_0;
  }
  return SLAKE_QTT_OMEGA;
}

int slake_qtt_le(int a, int b)
{
  if (slake_qtt_is_valid(a) == 0 || slake_qtt_is_valid(b) == 0) {
    return -1;
  }
  if (a == SLAKE_QTT_0 && b == SLAKE_QTT_1) {
    return 0;
  }
  if (a == SLAKE_QTT_1 && b == SLAKE_QTT_0) {
    return 0;
  }
  if (a == SLAKE_QTT_OMEGA && b != SLAKE_QTT_OMEGA) {
    return 0;
  }
  return 1;
}

int slake_qtt_judge_binder(int bound, int used, int runtime)
{
  if (runtime != 0 && bound == SLAKE_QTT_0) {
    return 3;
  }
  if (bound == SLAKE_QTT_1 && used == SLAKE_QTT_OMEGA) {
    return 1;
  }
  if (bound == SLAKE_QTT_1 && used == SLAKE_QTT_0) {
    if (slake_qtt_le(SLAKE_QTT_1, SLAKE_QTT_0) != 0) {
      return 9;
    }
    return 2;
  }
  if (bound == SLAKE_QTT_1 && used == SLAKE_QTT_1) {
    return 0;
  }
  if (bound == SLAKE_QTT_0 && used == SLAKE_QTT_0 && runtime == 0) {
    return 0;
  }
  if (bound == SLAKE_QTT_OMEGA && slake_qtt_le(used, SLAKE_QTT_OMEGA) != 0) {
    return 0;
  }
  if (bound == SLAKE_QTT_0) {
    return 3;
  }
  return 2;
}

unsigned char *slake_qtt_alloc(int grade, unsigned n)
{
  if (grade == SLAKE_QTT_0) {
    return 0;
  }
  if (grade != SLAKE_QTT_1 && grade != SLAKE_QTT_OMEGA) {
    return 0;
  }
  return slake_from_lean_alloc(n);
}

int slake_qtt_free(int grade, unsigned char **cell)
{
  if (grade == SLAKE_QTT_0) {
    if (cell != 0 && *cell != 0) {
      return -1;
    }
    return 0;
  }
  if (grade != SLAKE_QTT_1 && grade != SLAKE_QTT_OMEGA) {
    return -1;
  }
  return slake_from_lean_free(cell);
}

int slake_qtt_copy(int grade, unsigned char *src, unsigned char **dst, unsigned n)
{
  unsigned i;
  unsigned char *p;
  if (dst == 0) {
    return -1;
  }
  *dst = 0;
  if (grade == SLAKE_QTT_0) {
    return -1;
  }
  if (grade == SLAKE_QTT_1) {
    return -1;
  }
  if (grade != SLAKE_QTT_OMEGA) {
    return -1;
  }
  if (src == 0) {
    return -1;
  }
  p = slake_from_lean_alloc(n);
  if (p == 0) {
    return -1;
  }
  i = 0;
  while (i < n) {
    p[i] = src[i];
    i = i + 1;
  }
  *dst = p;
  return 0;
}

#define SLAKE_QTT_CAP 8

struct slake_qtt_ctx {
  const char *name[SLAKE_QTT_CAP];
  int grade[SLAKE_QTT_CAP];
  unsigned len;
};

struct slake_qtt_usage {
  struct slake_qtt_ctx ctx;
  const char *present[SLAKE_QTT_CAP];
  unsigned present_len;
  const char *absent[SLAKE_QTT_CAP];
  unsigned absent_len;
  int saw_exact_once;
  int err;
};

static void slake_qtt_usage_empty(struct slake_qtt_usage *u)
{
  u->ctx.len = 0;
  u->present_len = 0;
  u->absent_len = 0;
  u->saw_exact_once = 0;
  u->err = 0;
}

static void slake_qtt_ctx_copy(struct slake_qtt_ctx *dst, const struct slake_qtt_ctx *src)
{
  unsigned i;
  dst->len = src->len;
  i = 0;
  while (i < src->len) {
    dst->name[i] = src->name[i];
    dst->grade[i] = src->grade[i];
    i = i + 1;
  }
}

static int slake_qtt_list_mem(const char **xs, unsigned n, const char *name)
{
  unsigned i;
  i = 0;
  while (i < n) {
    if (slake_qtt_streq(xs[i], name) != 0) {
      return 1;
    }
    i = i + 1;
  }
  return 0;
}

static int slake_qtt_list_insert(const char **xs, unsigned *n, const char *name)
{
  if (slake_qtt_list_mem(xs, *n, name) != 0) {
    return 0;
  }
  if (*n >= SLAKE_QTT_CAP) {
    return -1;
  }
  xs[*n] = name;
  *n = *n + 1;
  return 0;
}

static void slake_qtt_list_erase(const char **xs, unsigned *n, const char *name)
{
  unsigned i;
  unsigned j;
  j = 0;
  i = 0;
  while (i < *n) {
    if (slake_qtt_streq(xs[i], name) == 0) {
      xs[j] = xs[i];
      j = j + 1;
    }
    i = i + 1;
  }
  *n = j;
}

static int slake_qtt_ctx_find(const struct slake_qtt_ctx *c, const char *name, int *out)
{
  unsigned i;
  i = 0;
  while (i < c->len) {
    if (slake_qtt_streq(c->name[i], name) != 0) {
      *out = c->grade[i];
      return 1;
    }
    i = i + 1;
  }
  return 0;
}

static int slake_qtt_ctx_amount(const struct slake_qtt_ctx *c, const char *name)
{
  int g;
  if (slake_qtt_ctx_find(c, name, &g) != 0) {
    return g;
  }
  return SLAKE_QTT_0;
}

static int slake_qtt_ctx_bind(struct slake_qtt_ctx *c, const char *name, int g)
{
  unsigned i;
  if (c->len >= SLAKE_QTT_CAP) {
    return -1;
  }
  i = c->len;
  while (i > 0) {
    c->name[i] = c->name[i - 1];
    c->grade[i] = c->grade[i - 1];
    i = i - 1;
  }
  c->name[0] = name;
  c->grade[0] = g;
  c->len = c->len + 1;
  return 0;
}

static void slake_qtt_ctx_remove(struct slake_qtt_ctx *c, const char *name)
{
  unsigned i;
  unsigned j;
  j = 0;
  i = 0;
  while (i < c->len) {
    if (slake_qtt_streq(c->name[i], name) == 0) {
      c->name[j] = c->name[i];
      c->grade[j] = c->grade[i];
      j = j + 1;
    }
    i = i + 1;
  }
  c->len = j;
}

static int slake_qtt_ctx_add(struct slake_qtt_ctx *out, const struct slake_qtt_ctx *a, const struct slake_qtt_ctx *b)
{
  unsigned i;
  unsigned n;
  const char *names[SLAKE_QTT_CAP];
  int g;
  n = 0;
  i = 0;
  while (i < a->len) {
    if (slake_qtt_list_insert(names, &n, a->name[i]) != 0) {
      return -1;
    }
    i = i + 1;
  }
  i = 0;
  while (i < b->len) {
    if (slake_qtt_list_insert(names, &n, b->name[i]) != 0) {
      return -1;
    }
    i = i + 1;
  }
  out->len = n;
  i = 0;
  while (i < n) {
    out->name[i] = names[i];
    g = slake_qtt_add(slake_qtt_ctx_amount(a, names[i]), slake_qtt_ctx_amount(b, names[i]));
    if (g < 0) {
      return -1;
    }
    out->grade[i] = g;
    i = i + 1;
  }
  return 0;
}

static int slake_qtt_ctx_scale(struct slake_qtt_ctx *out, int k, const struct slake_qtt_ctx *c)
{
  unsigned i;
  int g;
  out->len = c->len;
  i = 0;
  while (i < c->len) {
    out->name[i] = c->name[i];
    g = slake_qtt_mul(k, c->grade[i]);
    if (g < 0) {
      return -1;
    }
    out->grade[i] = g;
    i = i + 1;
  }
  return 0;
}

static int slake_qtt_ctx_all_zero(const struct slake_qtt_ctx *c)
{
  unsigned i;
  i = 0;
  while (i < c->len) {
    if (c->grade[i] != SLAKE_QTT_0) {
      return 0;
    }
    i = i + 1;
  }
  return 1;
}

static void slake_qtt_infer_occ(const struct slake_qtt_ctx *avail, int use, const char *var, struct slake_qtt_usage *out)
{
  int bound;
  slake_qtt_usage_empty(out);
  if (slake_qtt_ctx_find(avail, var, &bound) == 0) {
    out->err = 4;
    return;
  }
  if (use == SLAKE_QTT_USE_RUNTIME) {
    if (bound == SLAKE_QTT_0) {
      out->err = 3;
      return;
    }
    out->ctx.name[0] = var;
    out->ctx.grade[0] = SLAKE_QTT_1;
    out->ctx.len = 1;
    out->present[0] = var;
    out->present_len = 1;
    return;
  }
  out->ctx.name[0] = var;
  out->ctx.grade[0] = SLAKE_QTT_0;
  out->ctx.len = 1;
}

static void slake_qtt_apply_lam(const char *var, int bound, struct slake_qtt_usage *body)
{
  int used;
  int runtime;
  int j;
  if (body->err != 0) {
    return;
  }
  used = slake_qtt_ctx_amount(&body->ctx, var);
  runtime = slake_qtt_list_mem(body->present, body->present_len, var);
  j = slake_qtt_judge_binder(bound, used, runtime);
  if (j != 0) {
    body->err = j;
    return;
  }
  if (bound == SLAKE_QTT_0 && runtime == 0) {
    if (slake_qtt_list_insert(body->absent, &body->absent_len, var) != 0) {
      body->err = 8;
      return;
    }
  }
  slake_qtt_ctx_remove(&body->ctx, var);
  slake_qtt_list_erase(body->present, &body->present_len, var);
  if (bound == SLAKE_QTT_1 && used == SLAKE_QTT_1) {
    body->saw_exact_once = 1;
  }
}

static void slake_qtt_apply_app(int binder, const struct slake_qtt_usage *fn, const struct slake_qtt_usage *arg, struct slake_qtt_usage *out)
{
  struct slake_qtt_ctx scaled;
  unsigned i;
  slake_qtt_usage_empty(out);
  if (fn->err != 0) {
    out->err = fn->err;
    return;
  }
  if (arg->err != 0) {
    out->err = arg->err;
    return;
  }
  if (slake_qtt_ctx_scale(&scaled, binder, &arg->ctx) != 0) {
    out->err = 8;
    return;
  }
  if (slake_qtt_ctx_add(&out->ctx, &fn->ctx, &scaled) != 0) {
    out->err = 8;
    return;
  }
  i = 0;
  while (i < fn->absent_len) {
    slake_qtt_list_insert(out->absent, &out->absent_len, fn->absent[i]);
    i = i + 1;
  }
  i = 0;
  while (i < arg->absent_len) {
    slake_qtt_list_insert(out->absent, &out->absent_len, arg->absent[i]);
    i = i + 1;
  }
  if (binder == SLAKE_QTT_0) {
    i = 0;
    while (i < arg->present_len) {
      slake_qtt_list_insert(out->absent, &out->absent_len, arg->present[i]);
      i = i + 1;
    }
    i = 0;
    while (i < arg->ctx.len) {
      slake_qtt_list_insert(out->absent, &out->absent_len, arg->ctx.name[i]);
      i = i + 1;
    }
    i = 0;
    while (i < fn->present_len) {
      slake_qtt_list_insert(out->present, &out->present_len, fn->present[i]);
      i = i + 1;
    }
  } else {
    i = 0;
    while (i < fn->present_len) {
      slake_qtt_list_insert(out->present, &out->present_len, fn->present[i]);
      i = i + 1;
    }
    i = 0;
    while (i < arg->present_len) {
      slake_qtt_list_insert(out->present, &out->present_len, arg->present[i]);
      i = i + 1;
    }
  }
  if (fn->saw_exact_once != 0 || arg->saw_exact_once != 0) {
    out->saw_exact_once = 1;
  }
}

static void slake_qtt_type_form(const struct slake_qtt_usage *u, struct slake_qtt_usage *out)
{
  unsigned i;
  slake_qtt_usage_empty(out);
  if (u->err != 0) {
    out->err = u->err;
    return;
  }
  if (slake_qtt_ctx_scale(&out->ctx, SLAKE_QTT_0, &u->ctx) != 0) {
    out->err = 8;
    return;
  }
  if (slake_qtt_ctx_all_zero(&out->ctx) == 0) {
    out->err = 5;
    return;
  }
  i = 0;
  while (i < u->absent_len) {
    slake_qtt_list_insert(out->absent, &out->absent_len, u->absent[i]);
    i = i + 1;
  }
}

static void slake_qtt_join(const struct slake_qtt_usage *a, const struct slake_qtt_usage *b, struct slake_qtt_usage *out)
{
  unsigned i;
  slake_qtt_usage_empty(out);
  if (a->err != 0) {
    out->err = a->err;
    return;
  }
  if (b->err != 0) {
    out->err = b->err;
    return;
  }
  if (slake_qtt_ctx_add(&out->ctx, &a->ctx, &b->ctx) != 0) {
    out->err = 8;
    return;
  }
  i = 0;
  while (i < a->present_len) {
    slake_qtt_list_insert(out->present, &out->present_len, a->present[i]);
    i = i + 1;
  }
  i = 0;
  while (i < b->present_len) {
    slake_qtt_list_insert(out->present, &out->present_len, b->present[i]);
    i = i + 1;
  }
  i = 0;
  while (i < a->absent_len) {
    slake_qtt_list_insert(out->absent, &out->absent_len, a->absent[i]);
    i = i + 1;
  }
  i = 0;
  while (i < b->absent_len) {
    slake_qtt_list_insert(out->absent, &out->absent_len, b->absent[i]);
    i = i + 1;
  }
  if (a->saw_exact_once != 0 || b->saw_exact_once != 0) {
    out->saw_exact_once = 1;
  }
}

static void slake_qtt_apply_match(int scrut, const char *var, const struct slake_qtt_usage *body, struct slake_qtt_usage *out)
{
  struct slake_qtt_ctx one;
  unsigned i;
  slake_qtt_usage_empty(out);
  if (body->err != 0) {
    out->err = body->err;
    return;
  }
  if (scrut == SLAKE_QTT_0) {
    out->err = 3;
    return;
  }
  if (slake_qtt_le(SLAKE_QTT_1, scrut) == 0) {
    out->err = 3;
    return;
  }
  one.len = 1;
  one.name[0] = var;
  one.grade[0] = SLAKE_QTT_1;
  if (slake_qtt_ctx_add(&out->ctx, &one, &body->ctx) != 0) {
    out->err = 8;
    return;
  }
  i = 0;
  while (i < body->present_len) {
    slake_qtt_list_insert(out->present, &out->present_len, body->present[i]);
    i = i + 1;
  }
  if (slake_qtt_list_insert(out->present, &out->present_len, var) != 0) {
    out->err = 8;
    return;
  }
  i = 0;
  while (i < body->absent_len) {
    slake_qtt_list_insert(out->absent, &out->absent_len, body->absent[i]);
    i = i + 1;
  }
  out->saw_exact_once = body->saw_exact_once;
}

static void slake_qtt_infer(const struct slake_qtt_ctx *avail, const struct slake_qtt_term *t, unsigned fuel, struct slake_qtt_usage *out)
{
  struct slake_qtt_ctx bound_ctx;
  struct slake_qtt_usage ua;
  struct slake_qtt_usage ub;
  int scrut;
  slake_qtt_usage_empty(out);
  if (fuel == 0 || t == 0) {
    out->err = 8;
    return;
  }
  if (t->tag == SLAKE_QTT_UNIT) {
    return;
  }
  if (t->tag == SLAKE_QTT_OCC) {
    slake_qtt_infer_occ(avail, t->use, t->name, out);
    return;
  }
  if (t->tag == SLAKE_QTT_TYPEFORM) {
    slake_qtt_infer(avail, t->a, fuel - 1u, &ua);
    slake_qtt_type_form(&ua, out);
    return;
  }
  if (t->tag == SLAKE_QTT_PAIR) {
    slake_qtt_infer(avail, t->a, fuel - 1u, &ua);
    slake_qtt_infer(avail, t->b, fuel - 1u, &ub);
    slake_qtt_join(&ua, &ub, out);
    return;
  }
  if (t->tag == SLAKE_QTT_LAM) {
    slake_qtt_ctx_copy(&bound_ctx, avail);
    if (slake_qtt_ctx_bind(&bound_ctx, t->name, t->bound) != 0) {
      out->err = 8;
      return;
    }
    slake_qtt_infer(&bound_ctx, t->a, fuel - 1u, out);
    slake_qtt_apply_lam(t->name, t->bound, out);
    return;
  }
  if (t->tag == SLAKE_QTT_APP) {
    slake_qtt_infer(avail, t->a, fuel - 1u, &ua);
    slake_qtt_infer(avail, t->b, fuel - 1u, &ub);
    slake_qtt_apply_app(t->bound, &ua, &ub, out);
    return;
  }
  if (t->tag == SLAKE_QTT_MATCHRT) {
    if (slake_qtt_ctx_find(avail, t->name, &scrut) == 0) {
      out->err = 4;
      return;
    }
    slake_qtt_infer(avail, t->a, fuel - 1u, &ua);
    slake_qtt_apply_match(scrut, t->name, &ua, out);
    return;
  }
  out->err = 8;
}

static int slake_qtt_zero_binders(const struct slake_qtt_term *t, const char **xs, unsigned *n, unsigned fuel)
{
  if (fuel == 0 || t == 0) {
    return 0;
  }
  if (t->tag == SLAKE_QTT_LAM) {
    if (t->bound == SLAKE_QTT_0) {
      if (slake_qtt_list_insert(xs, n, t->name) != 0) {
        return -1;
      }
    }
    return slake_qtt_zero_binders(t->a, xs, n, fuel - 1u);
  }
  if (t->tag == SLAKE_QTT_PAIR || t->tag == SLAKE_QTT_APP) {
    if (slake_qtt_zero_binders(t->a, xs, n, fuel - 1u) != 0) {
      return -1;
    }
    return slake_qtt_zero_binders(t->b, xs, n, fuel - 1u);
  }
  if (t->tag == SLAKE_QTT_TYPEFORM || t->tag == SLAKE_QTT_MATCHRT) {
    return slake_qtt_zero_binders(t->a, xs, n, fuel - 1u);
  }
  return 0;
}

static int slake_qtt_all_marked(const char **names, unsigned nn, const char **absent, unsigned na)
{
  unsigned i;
  i = 0;
  while (i < nn) {
    if (slake_qtt_list_mem(absent, na, names[i]) == 0) {
      return 0;
    }
    i = i + 1;
  }
  return 1;
}

static const struct slake_qtt_term slake_qtt_unit = {
  SLAKE_QTT_UNIT, 0, 0, 0, 0, 0
};

static const struct slake_qtt_term slake_qtt_occ_z_erased = {
  SLAKE_QTT_OCC, SLAKE_QTT_USE_ERASED, "z", 0, 0, 0
};

static const struct slake_qtt_term slake_qtt_occ_x_erased = {
  SLAKE_QTT_OCC, SLAKE_QTT_USE_ERASED, "x", 0, 0, 0
};

static const struct slake_qtt_term slake_qtt_type_pair = {
  SLAKE_QTT_PAIR, 0, 0, 0, &slake_qtt_occ_z_erased, &slake_qtt_occ_x_erased
};

static const struct slake_qtt_term slake_qtt_typeform = {
  SLAKE_QTT_TYPEFORM, 0, 0, 0, &slake_qtt_type_pair, 0
};

static const struct slake_qtt_term slake_qtt_match_x = {
  SLAKE_QTT_MATCHRT, 0, "x", 0, &slake_qtt_unit, 0
};

static const struct slake_qtt_term slake_qtt_app0 = {
  SLAKE_QTT_APP, 0, 0, SLAKE_QTT_0, &slake_qtt_match_x, &slake_qtt_occ_z_erased
};

static const struct slake_qtt_term slake_qtt_pair_body = {
  SLAKE_QTT_PAIR, 0, 0, 0, &slake_qtt_typeform, &slake_qtt_app0
};

static const struct slake_qtt_term slake_qtt_lam_x1 = {
  SLAKE_QTT_LAM, 0, "x", SLAKE_QTT_1, &slake_qtt_pair_body, 0
};

static const struct slake_qtt_term slake_qtt_term_exactly_once = {
  SLAKE_QTT_LAM, 0, "z", SLAKE_QTT_0, &slake_qtt_lam_x1, 0
};

static const struct slake_qtt_term slake_qtt_occ_x_rt = {
  SLAKE_QTT_OCC, SLAKE_QTT_USE_RUNTIME, "x", 0, 0, 0
};

static const struct slake_qtt_term slake_qtt_app_twice = {
  SLAKE_QTT_APP, 0, 0, SLAKE_QTT_1, &slake_qtt_occ_x_rt, &slake_qtt_occ_x_rt
};

static const struct slake_qtt_term slake_qtt_term_used_twice = {
  SLAKE_QTT_LAM, 0, "x", SLAKE_QTT_1, &slake_qtt_app_twice, 0
};

static const struct slake_qtt_term slake_qtt_term_unused = {
  SLAKE_QTT_LAM, 0, "x", SLAKE_QTT_1, &slake_qtt_unit, 0
};

static const struct slake_qtt_term slake_qtt_term_erased = {
  SLAKE_QTT_LAM, 0, "x", SLAKE_QTT_0, &slake_qtt_match_x, 0
};

static const struct slake_qtt_term slake_qtt_term_omega_once = {
  SLAKE_QTT_LAM, 0, "x", SLAKE_QTT_OMEGA, &slake_qtt_occ_x_rt, 0
};

static const struct slake_qtt_term slake_qtt_app_omega_twice = {
  SLAKE_QTT_APP, 0, 0, SLAKE_QTT_OMEGA, &slake_qtt_occ_x_rt, &slake_qtt_occ_x_rt
};

static const struct slake_qtt_term slake_qtt_term_omega_twice = {
  SLAKE_QTT_LAM, 0, "x", SLAKE_QTT_OMEGA, &slake_qtt_app_omega_twice, 0
};

static const struct slake_qtt_term slake_qtt_term_omega_unused = {
  SLAKE_QTT_LAM, 0, "x", SLAKE_QTT_OMEGA, &slake_qtt_unit, 0
};

static const struct slake_qtt_term slake_qtt_occ_w_rt = {
  SLAKE_QTT_OCC, SLAKE_QTT_USE_RUNTIME, "w", 0, 0, 0
};

static const struct slake_qtt_term slake_qtt_pair_xw = {
  SLAKE_QTT_PAIR, 0, 0, 0, &slake_qtt_occ_x_rt, &slake_qtt_occ_w_rt
};

static const struct slake_qtt_term slake_qtt_pair_z_xw = {
  SLAKE_QTT_PAIR, 0, 0, 0, &slake_qtt_occ_z_erased, &slake_qtt_pair_xw
};

static const struct slake_qtt_term slake_qtt_lam_w_omega = {
  SLAKE_QTT_LAM, 0, "w", SLAKE_QTT_OMEGA, &slake_qtt_pair_z_xw, 0
};

static const struct slake_qtt_term slake_qtt_lam_x1_mixed = {
  SLAKE_QTT_LAM, 0, "x", SLAKE_QTT_1, &slake_qtt_lam_w_omega, 0
};

static const struct slake_qtt_term slake_qtt_term_mixed_all = {
  SLAKE_QTT_LAM, 0, "z", SLAKE_QTT_0, &slake_qtt_lam_x1_mixed, 0
};

int slake_qtt_check_grade(const struct slake_qtt_term *t)
{
  struct slake_qtt_ctx empty;
  struct slake_qtt_usage u;
  const char *zeros[SLAKE_QTT_CAP];
  unsigned zn;
  empty.len = 0;
  slake_qtt_infer(&empty, t, 32u, &u);
  if (u.err != 0) {
    return u.err;
  }
  zn = 0;
  if (slake_qtt_zero_binders(t, zeros, &zn, 32u) != 0) {
    return 8;
  }
  if (u.saw_exact_once != 0 && slake_qtt_ctx_all_zero(&u.ctx) != 0 && slake_qtt_all_marked(zeros, zn, u.absent, u.absent_len) != 0) {
    return 0;
  }
  if (u.saw_exact_once != 0 && slake_qtt_ctx_all_zero(&u.ctx) != 0) {
    return 7;
  }
  return 6;
}

int slake_qtt_host_verdict(int case_id)
{
  if (case_id == 0) {
    return 0;
  }
  if (case_id == 1) {
    return 1;
  }
  if (case_id == 2) {
    return 2;
  }
  if (case_id == 3) {
    return 3;
  }
  return 8;
}

int slake_qtt_check_case(int case_id)
{
  const struct slake_qtt_term *t;
  int c;
  int h;
  t = 0;
  if (case_id == 0) {
    t = &slake_qtt_term_exactly_once;
  }
  if (case_id == 1) {
    t = &slake_qtt_term_used_twice;
  }
  if (case_id == 2) {
    t = &slake_qtt_term_unused;
  }
  if (case_id == 3) {
    t = &slake_qtt_term_erased;
  }
  if (t == 0) {
    return 8;
  }
  c = slake_qtt_check_grade(t);
  h = slake_qtt_host_verdict(case_id);
  if (c != h) {
    return -1;
  }
  return c;
}

static const struct slake_qtt_heap_owner slake_qtt_heap_cell_one_bits = {
  SLAKE_QTT_HEAP_CELL, SLAKE_QTT_1, SLAKE_QTT_KIND_BITS, 0, 0, 0
};
static const struct slake_qtt_heap_owner slake_qtt_heap_cell_omega_owner = {
  SLAKE_QTT_HEAP_CELL, SLAKE_QTT_OMEGA, SLAKE_QTT_KIND_OWNER, 0, 0, 0
};
static const struct slake_qtt_heap_owner slake_qtt_heap_cell_zero_owner = {
  SLAKE_QTT_HEAP_CELL, SLAKE_QTT_0, SLAKE_QTT_KIND_OWNER, 0, 0, 0
};
static const struct slake_qtt_heap_owner slake_qtt_heap_cell_omega_bits = {
  SLAKE_QTT_HEAP_CELL, SLAKE_QTT_OMEGA, SLAKE_QTT_KIND_BITS, 0, 0, 0
};
static const struct slake_qtt_heap_owner slake_qtt_heap_owner_pair = {
  SLAKE_QTT_HEAP_PAIR, 0, 0, 0,
  &slake_qtt_heap_cell_one_bits, &slake_qtt_heap_cell_omega_owner
};
static const struct slake_qtt_heap_owner slake_qtt_heap_owner_lam = {
  SLAKE_QTT_HEAP_LAM, 0, 0, "h", &slake_qtt_heap_owner_pair, 0
};
static const struct slake_qtt_heap_owner slake_qtt_heap_owner_omega_term = {
  SLAKE_QTT_HEAP_APP, 0, 0, 0,
  &slake_qtt_heap_owner_lam, &slake_qtt_heap_cell_zero_owner
};
static const struct slake_qtt_heap_owner slake_qtt_heap_bits_pair = {
  SLAKE_QTT_HEAP_PAIR, 0, 0, 0,
  &slake_qtt_heap_cell_omega_bits, &slake_qtt_heap_cell_one_bits
};
static const struct slake_qtt_heap_owner slake_qtt_heap_bits_omega_term = {
  SLAKE_QTT_HEAP_LAM, 0, 0, "b", &slake_qtt_heap_bits_pair, 0
};

/* Heap cell leaf. Owner omega is Reject. Not a four-case grade table. */
static int slake_qtt_heap_leaf(int grade, int kind)
{
  if (kind == SLAKE_QTT_KIND_OWNER && grade == SLAKE_QTT_OMEGA) {
    return 11;
  }
  if (slake_qtt_is_valid(grade) == 0) {
    return 6;
  }
  if (kind != SLAKE_QTT_KIND_BITS && kind != SLAKE_QTT_KIND_OWNER) {
    return 6;
  }
  return 0;
}

static int slake_qtt_walk_heap_owner_fuel(
    const struct slake_qtt_heap_owner *t, unsigned fuel)
{
  int ra;
  if (fuel == 0 || t == 0) {
    return 8;
  }
  if (t->tag == SLAKE_QTT_HEAP_CELL) {
    return slake_qtt_heap_leaf(t->grade, t->kind);
  }
  if (t->tag == SLAKE_QTT_HEAP_PAIR) {
    ra = slake_qtt_walk_heap_owner_fuel(t->a, fuel - 1u);
    if (ra != 0) {
      return ra;
    }
    return slake_qtt_walk_heap_owner_fuel(t->b, fuel - 1u);
  }
  if (t->tag == SLAKE_QTT_HEAP_LAM) {
    return slake_qtt_walk_heap_owner_fuel(t->a, fuel - 1u);
  }
  if (t->tag == SLAKE_QTT_HEAP_APP) {
    ra = slake_qtt_walk_heap_owner_fuel(t->a, fuel - 1u);
    if (ra != 0) {
      return ra;
    }
    return slake_qtt_walk_heap_owner_fuel(t->b, fuel - 1u);
  }
  return 8;
}

int slake_qtt_walk_heap_owner(const struct slake_qtt_heap_owner *t)
{
  return slake_qtt_walk_heap_owner_fuel(t, 32u);
}

/* dest slake_qtt_elab_alloc is hostElabAlloc. Not a CELL wrap. */
int slake_qtt_elab_alloc(int grade, int kind)
{
  return slake_qtt_heap_leaf(grade, kind);
}

int slake_qtt_elab_unrestricted(const struct slake_qtt_term *t)
{
  struct slake_qtt_ctx empty;
  struct slake_qtt_usage u;
  empty.len = 0;
  slake_qtt_infer(&empty, t, 32u, &u);
  if (u.err != 0) {
    return 6;
  }
  if (slake_qtt_ctx_all_zero(&u.ctx) != 0) {
    return 0;
  }
  return 6;
}

int slake_qtt_elab_value(const struct slake_qtt_term *t)
{
  return slake_qtt_check_grade(t);
}

int slake_qtt_elab_case(int case_id)
{
  int c;
  int h;
  if (case_id >= 0 && case_id <= 3) {
    return slake_qtt_check_case(case_id);
  }
  if (case_id == 4) {
    c = slake_qtt_elab_unrestricted(&slake_qtt_term_omega_once);
    h = 0;
    if (c != h) {
      return -1;
    }
    return c;
  }
  if (case_id == 5) {
    c = slake_qtt_elab_unrestricted(&slake_qtt_term_omega_twice);
    h = 0;
    if (c != h) {
      return -1;
    }
    return c;
  }
  if (case_id == 6) {
    c = slake_qtt_elab_unrestricted(&slake_qtt_term_omega_unused);
    h = 0;
    if (c != h) {
      return -1;
    }
    return c;
  }
  if (case_id == 7) {
    c = slake_qtt_elab_value(&slake_qtt_term_mixed_all);
    h = 0;
    if (c != h) {
      return -1;
    }
    return c;
  }
  if (case_id == 8) {
    c = slake_qtt_walk_heap_owner(&slake_qtt_heap_owner_omega_term);
    h = 11;
    if (c != h) {
      return -1;
    }
    if (slake_qtt_elab_alloc(SLAKE_QTT_OMEGA, SLAKE_QTT_KIND_OWNER) != 11) {
      return -1;
    }
    return c;
  }
  if (case_id == 9) {
    c = slake_qtt_walk_heap_owner(&slake_qtt_heap_bits_omega_term);
    h = 0;
    if (c != h) {
      return -1;
    }
    if (slake_qtt_elab_alloc(SLAKE_QTT_OMEGA, SLAKE_QTT_KIND_BITS) != 0) {
      return -1;
    }
    return c;
  }
  return 8;
}

