/* SPDX-License-Identifier: Unlicense */
/* SLAKE_FROM_LEAN_C_V0 -- Lean 4.37.1 producer output. */
/* UNIT_SURFACE. RUNTIME-FS. no product garbage collector. */
/* not Lean managed runtime. not residual free claimed. not PROVABLY. */
/* Spec 0002 Clause 4.2 items 2, 4, 5. Not a template stamp. */
/* source: /mnt/hdd/projects/iso/src/systems/SystemsLean/KernelMult.lean */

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

struct slake_from_lean_pair {
  unsigned char *left;
  unsigned char *right;
};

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

unsigned slake_from_lean_tagErased(void)
{
  return 0u;
}

unsigned slake_from_lean_tagLinear(void)
{
  return 1u;
}

unsigned slake_from_lean_tagValue(void)
{
  return 2u;
}

