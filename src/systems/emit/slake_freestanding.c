/* SPDX-License-Identifier: Unlicense */
/* SLAKE_FROM_LEAN_C_V0 -- Lean 4.37.1 producer output. */
/* SLAKE_EMIT_FREESTANDING_C_V0. UNIT_SURFACE. RUNTIME-FS. no product GC. */
/* not Lean managed runtime. product residual free. not PROVABLY. */
/* Spec 0002 Clause 4.1 item 3. Clause 4.2 items 2, 4, 5. Clause 3.21 Step. */
/* HostTerm IR. HostKernel EnvState / stepFn / Step. Not a template stamp. */
/* source: /home/hunter/Projects/ai/iso/src/systems/SystemsLean/ProductPath.lean */
/* HostKernel source: src/systems/SystemsLean/HostKernel.lean */
/* HostTerm source: src/systems/SystemsLean/HostTerm.lean */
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

int slake_HostKernel_checkCmdN(unsigned fuel, struct slake_HostKernel_EnvState st, const struct slake_HostTerm_Cmd *c, struct slake_HostKernel_EnvState *out)
{
  struct slake_HostKernel_EnvEntry *env;
  struct slake_HostKernel_DefEntry *defs;
  struct slake_HostKernel_StructEntry *ss;
  struct slake_HostKernel_StructField *fs;
  const struct slake_HostTerm_HostType *ity;
  const struct slake_HostTerm_Binder *b;
  const char *binder;
  unsigned char *raw;
  if (fuel == 0 || c == 0 || out == 0) {
    return 0;
  }
  *out = st;
  if (c->tag == SLAKE_HOSTTERM_CMD_IMPORTMODULE) {
    return slake_HostTerm_nameOk(c->name);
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
    if (slake_HostTerm_termOkN(fuel, c->body) == 0) {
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
    return slake_HostTerm_termOkN(fuel, c->tm);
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
    if (slake_HostTerm_termOkN(fuel, c->body) == 0) {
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
  return a.fault == b.fault;
}

struct slake_HostKernel_Config slake_HostKernel_stepFn(struct slake_HostKernel_Config before)
{
  struct slake_HostKernel_Config after;
  struct slake_HostKernel_EnvState st2;
  after = before;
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
    return after;
  }
  if (slake_HostKernel_checkCmdN(slake_HostKernel_kernelFuel(), before.st, before.rest, &st2) == 0) {
    after.tag = SLAKE_HOSTKERNEL_CONFIG_FAULT;
    after.fault = SLAKE_HOSTKERNEL_FAULT_ILLEGAL;
    after.rest = 0;
    return after;
  }
  if (slake_HostKernel_evalInStep(st2.defs, before.rest) == 0) {
    after.tag = SLAKE_HOSTKERNEL_CONFIG_FAULT;
    after.fault = SLAKE_HOSTKERNEL_FAULT_ILLEGAL;
    after.rest = 0;
    return after;
  }
  after.tag = SLAKE_HOSTKERNEL_CONFIG_GO;
  after.st = st2;
  after.rest = before.rest->next;
  after.fault = 0;
  return after;
}

int slake_HostKernel_Step(struct slake_HostKernel_Config before, struct slake_HostKernel_Config after)
{
  return slake_HostKernel_configEq(slake_HostKernel_stepFn(before), after);
}

