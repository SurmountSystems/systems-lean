# Sourced by just recipes. Not a standalone mill.
# Currentness for Name B prebuilt writers (just build / product-wire-freestanding-write).
# ELF is current only when executable, grep -aF finds slake_linear_cell_alloc, and
# stat -c %Y mtime is not older than every living dual-eq source. Missing source
# fails closed (not current). Call: prebuilt_writer_is_current <elf> <repo-root>
# Exit 0 = current (Name B). Exit 1 = not current (Name A lake-free).

prebuilt_writer_is_current() {
  local elf="${1:?prebuilt_writer_is_current: elf path required}"
  local root="${2:-.}"
  local src elf_mtime src_mtime
  if [[ ! -x "$elf" ]]; then
    return 1
  fi
  if ! grep -aF -q 'slake_linear_cell_alloc' "$elf"; then
    return 1
  fi
  local sources=(
    "$root/src/systems/emit/host_emit_banner.ssot.txt"
    "$root/src/systems/emit/host_emit_mult.ssot.txt"
    "$root/src/systems/emit/host_emit_linear.ssot.txt"
    "$root/src/systems/SystemsLean/EmitLinearScaffold.lean"
    "$root/src/systems/SystemsLean/CapableRegenerate.lean"
    "$root/src/systems/SystemsLean/ProductWireWriteTool.lean"
  )
  if ! elf_mtime=$(stat -c %Y "$elf"); then
    return 1
  fi
  for src in "${sources[@]}"; do
    if [[ ! -f "$src" ]]; then
      return 1
    fi
    if ! src_mtime=$(stat -c %Y "$src"); then
      return 1
    fi
    if (( elf_mtime < src_mtime )); then
      return 1
    fi
  done
  return 0
}
