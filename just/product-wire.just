# Modular just: just/product-wire.just -- role recipes (import into root justfile).
# Dual-pin honesty (modular just; greppable for pure Nix + residual dual-pins):
# product residual free -- claim A measure via systems-emit-wire / freestanding-self-host-complete.
# Diagnostic Lake FreestandingEmit path (not hot path / not official writer):
# lake build slake-emit-freestanding-c
# lake exe slake-emit-freestanding-c
# SystemsLean.FreestandingEmit
# Product freestanding wire: regenerate emit + out/freestanding-c.
# M4 Name C (official without-Lake hot path): prefer Name B Lean-native freestanding
# writer (product-wire-freestanding-write; P1 no host-cc C print from Lean) only when
# that writer's compiled linearHeaderFragment is not behind living source
# (slake_linear_cell_alloc and ELF mtime not older than dual-eq SSOT/Lean). Else
# Name A lake-free regenerate (freestanding-capable-regenerate-without-lake). A
# stale CapableRegenerate ELF must not win dual-eq.
# B38 dual-eq WRITE authority remains (Capable* / freestandingCapableWriteFreestandingHc
# substrate; freestanding-capable-regenerate Lake path stays diagnostic).
# NOT FreestandingEmit / slake-emit-freestanding-c as official writer.
# Fail closed if neither Name B path nor Name A prebuilt is available.
# Product StillUsesLake / DependsOnLake stay true until S4 / M6.
# SLAKE_COMPILE_PATH_V0: retired shell stamp (deleted). Static compile-path /
# unit walk: just systems-emit-wire + just systems-host (HOST-COMPILE-PATH /
# SLAKE_COMPILE_PATH_V1 in SystemsLean/CompilePath.lean). Not product C.
# No separate out-freestanding-c recipe (retired; former stamp-only build deleted).
# Release dir stays out/freestanding-c/. Not residual free; not PROVABLY.
# Greppable: product-wire-freestanding-write, freestanding-capable-regenerate-without-lake,
# freestanding-capable-regenerate, PRODUCT-WIRE-WITHOUT-LAKE, M4 Name C.
# Official product wire is just build in the root justfile:
# nix run .#product-wire-write -- <repo-root> (Lean writer, not .lake/build/bin).
# Historical install tokens stay greppable: cp -f, out/freestanding-c, slake_freestanding,
# SLAKE_EMIT_FREESTANDING_C_V0, lake build slake-emit-freestanding-c,
# lake exe slake-emit-freestanding-c.

# Regression: Name B currentness must not treat a source-stale ELF as current.
# Temp ELF only. Does not touch src/systems/.lake/build/bin. Does not run just build.
# Uses the same prebuilt_writer_is_current as just build / product-wire-freestanding-write.
prebuilt-writer-freshness:
    #!/usr/bin/env bash
    set -euo pipefail
    root='{{justfile_directory()}}'
    snippet="$root/just/prebuilt-writer-fresh.sh"
    if [[ ! -f "$snippet" ]]; then
      echo "error: missing shared currentness snippet: $snippet" >&2
      exit 1
    fi
    # shellcheck source=just/prebuilt-writer-fresh.sh
    source "$snippet"
    tmp=$(mktemp -d)
    trap 'rm -rf "$tmp"' EXIT
    echo "== just prebuilt-writer-freshness (temp ELF; same prebuilt_writer_is_current) =="
    echo "  snippet: $snippet"
    echo "  tmp: $tmp"
    old_with="$tmp/old-with-slake_linear_cell_alloc"
    new_with="$tmp/new-with-slake_linear_cell_alloc"
    new_without="$tmp/new-without-slake_linear_cell_alloc"
    printf '%s\n' '#!/bin/true' 'slake_linear_cell_alloc' > "$old_with"
    printf '%s\n' '#!/bin/true' 'slake_linear_cell_alloc' > "$new_with"
    printf '%s\n' '#!/bin/true' 'no_linear_cell_token' > "$new_without"
    chmod +x "$old_with" "$new_with" "$new_without"
    touch -d '2020-01-01 00:00:00 UTC' "$old_with"
    touch -d 'now' "$new_with" "$new_without"
    missing_root="$tmp/missing-source-root"
    mkdir -p "$missing_root"
    if prebuilt_writer_is_current "$old_with" "$root"; then
      echo "error: ELF older than living dual-eq sources with slake_linear_cell_alloc treated as current" >&2
      echo "  elf: $old_with" >&2
      echo "  grep-only currentness is not enough; source mtime must fail closed" >&2
      exit 1
    fi
    echo "  older-with-string: not current"
    if ! prebuilt_writer_is_current "$new_with" "$root"; then
      echo "error: newer-than-source ELF with slake_linear_cell_alloc was not current" >&2
      echo "  elf: $new_with" >&2
      exit 1
    fi
    echo "  newer-with-string: current"
    if prebuilt_writer_is_current "$new_without" "$root"; then
      echo "error: newer ELF without slake_linear_cell_alloc treated as current" >&2
      echo "  elf: $new_without" >&2
      exit 1
    fi
    echo "  newer-without-string: not current"
    if prebuilt_writer_is_current "$new_with" "$missing_root"; then
      echo "error: missing living dual-eq source treated as current (must fail closed)" >&2
      echo "  root: $missing_root" >&2
      echo "  elf: $new_with" >&2
      exit 1
    fi
    echo "  missing-source: not current (fail closed)"
    echo "prebuilt-writer-freshness: GREEN"

# Partial B11 / SELF-HOST-PRODUCT-PATH-PERFORM-READ: decomposed dual SSOT READ only.
# Lake host exe SystemsLean.ProductPathReadSsot (IO.FS.readFile Mult..Out SSOT).
# Does NOT run FreestandingEmit / renderHeader / renderSource / emitAtRoot / write .h/.c.
# Still classic Lean Lake for this host step (productPathPerformReadDependsOnLake true).
# Not freestanding perform claimed; FREESTANDING-PERFORM-GAP-READ-SSOT not closed.
# Greppable: read-product-ssot, slake-read-product-ssot, productPathPerformReadPartialReady,
# SELF-HOST-PRODUCT-PATH-PERFORM-READ, SLAKE_SELF_HOST_PRODUCT_PATH_PERFORM_READ_V0
read-product-ssot:
    #!/usr/bin/env bash
    set -euo pipefail
    root=$(pwd)
    systems_dir="src/systems"
    echo "== read-product-ssot (decomposed READ dual SSOT; no FreestandingEmit write) =="
    echo "  stage: SLAKE_SELF_HOST_PRODUCT_PATH_PERFORM_READ_V0"
    echo "  not freestanding perform claimed; not residual free; not PROVABLY"
    if [[ ! -f "$systems_dir/lakefile.lean" || ! -f "$systems_dir/SystemsLean/ProductPathReadSsot.lean" ]]; then
      echo "error: ProductPathReadSsot missing under $systems_dir" >&2
      exit 1
    fi
    if ! command -v lake >/dev/null 2>&1; then
      echo "error: lake not on PATH; read-product-ssot requires host Lean pin" >&2
      echo "  install elan pin from $systems_dir/lean-toolchain then retry." >&2
      exit 1
    fi
    (
      cd "$systems_dir"
      lake build slake-read-product-ssot
      lake exe slake-read-product-ssot -- "$root"
    )
    echo "read-product-ssot: GREEN (dual SSOT read only; compose/write still Lake FreestandingEmit)"

# Partial B12 / SELF-HOST-PRODUCT-PATH-PERFORM-COMPOSE: decomposed plan/apply/body COMPOSE.
# Lake host exe SystemsLean.ProductPathComposePlan (ordered in-memory compose marker).
# Does NOT run FreestandingEmit / renderHeader / renderSource / emitAtRoot / write .h/.c.
# Still classic Lean Lake for this host step (productPathPerformComposeDependsOnLake true).
# Not freestanding perform claimed; FREESTANDING-PERFORM-GAP-COMPOSE not closed.
# Greppable: compose-product-plan, slake-compose-product-plan, productPathPerformComposePartialReady,
# SELF-HOST-PRODUCT-PATH-PERFORM-COMPOSE, SLAKE_SELF_HOST_PRODUCT_PATH_PERFORM_COMPOSE_V0
compose-product-plan:
    #!/usr/bin/env bash
    set -euo pipefail
    root=$(pwd)
    systems_dir="src/systems"
    echo "== compose-product-plan (decomposed COMPOSE plan/apply/body; no FreestandingEmit write) =="
    echo "  stage: SLAKE_SELF_HOST_PRODUCT_PATH_PERFORM_COMPOSE_V0"
    echo "  not freestanding perform claimed; not residual free; not PROVABLY"
    if [[ ! -f "$systems_dir/lakefile.lean" || ! -f "$systems_dir/SystemsLean/ProductPathComposePlan.lean" ]]; then
      echo "error: ProductPathComposePlan missing under $systems_dir" >&2
      exit 1
    fi
    if ! command -v lake >/dev/null 2>&1; then
      echo "error: lake not on PATH; compose-product-plan requires host Lean pin" >&2
      echo "  install elan pin from $systems_dir/lean-toolchain then retry." >&2
      exit 1
    fi
    (
      cd "$systems_dir"
      lake build slake-compose-product-plan
      lake exe slake-compose-product-plan -- "$root"
    )
    echo "compose-product-plan: GREEN (plan/apply/body compose only; write still Lake FreestandingEmit)"

# Partial B13 / SELF-HOST-PRODUCT-PATH-PERFORM-WRITE-HC: decomposed WRITE freestanding .h/.c.
# Lake host exe SystemsLean.ProductPathWriteHc -> FreestandingEmit.emitAtRoot under emit/.
# Writes emit slake_freestanding.{h,c} only; does NOT install Out (B10 / just build).
# Still classic Lean Lake for this host step (productPathPerformWriteHcDependsOnLake true).
# Not freestanding perform claimed; FREESTANDING-PERFORM-GAP-WRITE-HC not closed.
# Greppable: write-freestanding-hc, slake-write-freestanding-hc, productPathPerformWriteHcPartialReady,
# SELF-HOST-PRODUCT-PATH-PERFORM-WRITE-HC, SLAKE_SELF_HOST_PRODUCT_PATH_PERFORM_WRITE_HC_V0
write-freestanding-hc:
    #!/usr/bin/env bash
    set -euo pipefail
    root=$(pwd)
    systems_dir="src/systems"
    echo "== write-freestanding-hc (decomposed WRITE-HC freestanding .h/.c; Lake FreestandingEmit) =="
    echo "  stage: SLAKE_SELF_HOST_PRODUCT_PATH_PERFORM_WRITE_HC_V0"
    echo "  not freestanding perform claimed; not residual free; not PROVABLY"
    if [[ ! -f "$systems_dir/lakefile.lean" || ! -f "$systems_dir/SystemsLean/ProductPathWriteHc.lean" ]]; then
      echo "error: missing SystemsLean ProductPathWriteHc / lakefile under $systems_dir" >&2
      exit 1
    fi
    if ! command -v lake >/dev/null 2>&1; then
      echo "error: lake not on PATH; write-freestanding-hc requires host Lean pin" >&2
      echo "  install elan pin from $systems_dir/lean-toolchain then retry." >&2
      exit 1
    fi
    (
      cd "$systems_dir"
      lake build slake-write-freestanding-hc
      lake exe slake-write-freestanding-hc -- "$root"
    )
    echo "write-freestanding-hc: GREEN (emit .h/.c write only; install Out still B10; perform claimed false)"

regenerate-product-path:
    #!/usr/bin/env bash
    set -euo pipefail
    echo "== regenerate-product-path (B14 ordered host pipeline join; not freestanding-capable close) =="
    echo "  stage: SLAKE_SELF_HOST_PRODUCT_PATH_FREESTANDING_CAPABLE_GAP_V0"
    echo "  order: read-product-ssot -> compose-product-plan -> write-freestanding-hc -> install-freestanding-c-out"
    just read-product-ssot
    just compose-product-plan
    just write-freestanding-hc
    just install-freestanding-c-out
    echo "regenerate-product-path: GREEN (host ordered join only; freestanding-capable full perform stays false)"

# Lake-free install-only entrypoint (partial B10 / SELF-HOST-PRODUCT-PATH-PERFORM-STEP).
# Shared install half for full path (just build may call install-only after emit).
# Copies emit slake_freestanding.{h,c} into out/freestanding-c when already present.
# Does NOT run lake build / lake exe / FreestandingEmit. Fail closed if emit missing.
# Full regenerate still requires just build (Lake). Install-only is not
# freestanding perform claimed (read/compose/write still Lake). Thin process glue only.
# Greppable: install-freestanding-c-out, productPathPerformInstallLakeFreeEntrypointClaimed,
# SELF-HOST-PRODUCT-PATH-PERFORM-STEP, SLAKE_SELF_HOST_PRODUCT_PATH_PERFORM_STEP_V0
install-freestanding-c-out:
    #!/usr/bin/env bash
    set -euo pipefail
    dest=out/freestanding-c
    emit_dir="src/systems/emit"
    mkdir -p "$dest"
    echo "== install freestanding-c out (Lake-free) -> $dest =="
    echo "  Lake-free install-only: cp emit wire when present; no lake build/exe"
    echo "  not freestanding perform claimed; not residual free; not PROVABLY"
    if [[ ! -f "$dest/README.md" ]]; then
      echo "error: missing $dest/README.md" >&2
      exit 1
    fi
    if [[ ! -f "$emit_dir/slake_freestanding.h" || ! -f "$emit_dir/slake_freestanding.c" ]]; then
      echo "error: emit wire missing under $emit_dir (need slake_freestanding.h and .c)" >&2
      echo "  run just build first (Lake emit), then retry install-only." >&2
      exit 1
    fi
    mapfile -t artifacts < <(find "$emit_dir" -type f \( -name 'slake_freestanding.c' -o -name 'slake_freestanding.h' \) 2>/dev/null | sort || true)
    if [[ ${#artifacts[@]} -eq 0 ]]; then
      echo "error: no slake_freestanding.c/.h under $emit_dir to copy into $dest" >&2
      exit 1
    fi
    for stale in "$dest"/*.c "$dest"/*.h; do
      if [[ -f "$stale" ]]; then
        rm -f "$stale"
        echo "  remove stale: $stale"
      fi
    done
    copied=0
    for src in "${artifacts[@]}"; do
      base=$(basename "$src")
      cp -f "$src" "$dest/$base"
      echo "  copy: $src -> $dest/$base"
      copied=$((copied + 1))
    done
    echo "install-freestanding-c-out: copied ${copied} product file(s) into $dest"
    echo "  Lake-free install entrypoint only; read/compose/write still Lake (B9 gap)"
    echo "  stage: SLAKE_SELF_HOST_PRODUCT_PATH_PERFORM_STEP_V0 (not freestanding perform claimed)"

# Package out/freestanding-c for consumers (tarball). Does not publish git.
# Prefer git subtree for long-lived consumer trees (see out/freestanding-c/README.md).
# Regenerates product wire first. Not residual free; not PROVABLY.
export-freestanding-c: build
    #!/usr/bin/env bash
    set -euo pipefail
    dest=out/freestanding-c
    mkdir -p .cache
    stamp=$(date -u +%Y%m%dT%H%M%SZ)
    archive=".cache/systems-lean-freestanding-c-${stamp}.tar.gz"
    if [[ ! -f "$dest/README.md" || ! -f "$dest/slake_freestanding.c" || ! -f "$dest/slake_freestanding.h" ]]; then
      echo "error: incomplete release surface under $dest" >&2
      exit 1
    fi
    tar -czf "$archive" -C out freestanding-c
    echo "export-freestanding-c: wrote $archive"
    echo "  consumer tree is product wire only (no ref/*, no host elaborator required)"
    echo "  not residual free; not PROVABLY"
    echo "  subtree publish: see out/freestanding-c/README.md"
