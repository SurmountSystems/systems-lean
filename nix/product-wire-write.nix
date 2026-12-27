# SPDX-License-Identifier: Unlicense
# Official product-wire writer: Lean 4.37.1 --from-lean producer.
# Official run is `nix run .#product-wire-write -- <repo-root>`.
# Wraps mill slake-emit-freestanding-c with --from-lean ProductPath.lean.
# Writes both dest trees. Does not stamp templates. Does not copy dest C.
# Fail closed on residual-free-measure.nix forbidden tokens and on the
# 37149-byte builder stamp. Spec 0002 Clause 4.1 item 3; Clause 4.2 items 2, 4, 5.
{
  pkgs,
  emitWriter,
}:
let
  fromLeanRel = "src/systems/SystemsLean/ProductPath.lean";
  stampHash = "b05041a47fca69ef2b2f1fd3b8b805cd589e47e3096dcf9b1c96e627a854e645";
  # Same tokens as residual-free-measure.nix forbiddenManagedResidual.
  # Single-quoted -e needles so tokens with " do not break the script.
  residualGrep = ''
    grep -F \
      -e 'lean_object' \
      -e 'lean_inc' \
      -e 'lean_dec(' \
      -e 'lean_alloc_object' \
      -e 'lean_alloc_small' \
      -e 'lean_initialize' \
      -e 'lean_init_task_manager' \
      -e 'lean_runtime' \
      -e 'lean/lean.h' \
      -e '#include <lean' \
      -e '#include "lean' \
      -e 'libleanrt' \
      -e 'libInit_shared' \
      -e 'GC_malloc' \
      -e 'GC_gcollect' \
      -e 'GC_INIT' \
      -e 'GC_init' \
      -e 'boehm_gc' \
      -e 'libgc.so' \
      -e '#include <gmp' \
      -e '#include "gmp' \
      -e 'mpz_init' \
      -e 'mpq_init' \
      -e 'pthread_create' \
      -e 'pthread_join' \
      -e '#include <stdio.h>' \
      -e '#include <stdlib.h>' \
      -e '#include <string.h>' \
      -e '#include <pthread.h>' \
  '';
in
pkgs.writeShellApplication {
  name = "product-wire-write";
  runtimeInputs = [
    pkgs.coreutils
    pkgs.gnugrep
  ];
  text = ''
    if [[ "$#" -lt 1 ]]; then
      echo "product-wire-write: missing repo-root" >&2
      exit 1
    fi
    root=$1
    if [[ ! -d "$root" ]]; then
      echo "product-wire-write: repo-root is not a directory: $root" >&2
      exit 1
    fi
    lean="$root/${fromLeanRel}"
    dest_c="$root/src/systems/emit/slake_freestanding.c"
    dest_h="$root/src/systems/emit/slake_freestanding.h"
    rel_c="$root/out/freestanding-c/slake_freestanding.c"
    rel_h="$root/out/freestanding-c/slake_freestanding.h"
    if [[ ! -f "$lean" ]]; then
      echo "product-wire-write: missing --from-lean source $lean" >&2
      exit 1
    fi
    echo "== product-wire-write: Lean 4.37.1 --from-lean producer (not stamp) =="
    echo "  root: $root"
    echo "  --from-lean: $lean"
    "${emitWriter}/bin/slake-emit-freestanding-c" "$root" --from-lean "$lean"
    for f in "$dest_c" "$dest_h" "$rel_c" "$rel_h"; do
      if [[ ! -f "$f" ]]; then
        echo "product-wire-write: missing dest $f" >&2
        exit 1
      fi
      if ${residualGrep} -q -- "$f"; then
        echo "product-wire-write: residual token in dest" >&2
        ${residualGrep} -n -- "$f" >&2 || true
        exit 1
      fi
    done
    if ! grep -F -q -- 'SLAKE_FROM_LEAN_C_V0' "$dest_c"; then
      echo "product-wire-write: dest C missing SLAKE_FROM_LEAN_C_V0" >&2
      exit 1
    fi
    bytes=$(wc -c < "$dest_c" | tr -d '[:space:]')
    hash=$(sha256sum "$dest_c" | cut -d ' ' -f 1)
    if [[ "$bytes" -eq 37149 ]]; then
      echo "product-wire-write: dest is 37149-byte stamp" >&2
      exit 1
    fi
    if [[ "$hash" == "${stampHash}" ]]; then
      echo "product-wire-write: dest sha256 is stamp b05041a4" >&2
      exit 1
    fi
    echo "GREEN product-wire-write: residual-free --from-lean dest"
    echo "  dest C sha256: $hash"
    echo "  dest C bytes: $bytes"
  '';
}
