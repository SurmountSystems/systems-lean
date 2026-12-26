# Systems Lean -- thin task runner. Flake owns packages/apps/checks.
# just build is nix run .#product-wire-write. Wave 1 is just check-remote.
# Leftover mill/bench/llvm/host just/*.just modules are stubs
# (just check-remote-one <attr>). Mill 69 bodies stay in
# first-host-tool.just and later-host-tools.just.
# dual-side.just stays typecheck plus elaborate.
# just check is flake checks only. Do not fold typecheck into it.

set shell := ["bash", "-euo", "pipefail", "-c"]
set positional-arguments

import 'just/gates.just'
import 'just/progress.just'
import 'just/product-wire.just'
import 'just/freestanding-capable.just'
import 'just/ownership.just'
import 'just/freestanding-perform-1.just'
import 'just/freestanding-perform-2.just'
import 'just/freestanding-perform-3.just'
import 'just/freestanding-complete.just'
import 'just/llvm.just'
import 'just/llvm-ssa.just'
import 'just/llvm-link-smoke.just'
import 'just/slake-produced-elf.just'
import 'just/slake-host-tool-elf.just'
import 'just/subset-emit.just'
import 'just/subset-join.just'
import 'just/host.just'
import 'just/host-without-lake.just'
import 'just/host-tool-expand.just'
import 'just/compcert.just'
import 'just/subset-rebuild.just'
import 'just/freestanding-mult.just'
import 'just/dual-side.just'
import 'just/bench.just'
import 'just/bench-runtime.just'
import 'just/bench-runtime-twins.just'
import 'just/bench-runtime-report.just'
import 'just/bench-llvm.just'
import 'just/first-host-tool.just'
import 'just/later-host-tools.just'

remote_nix_store := "ssh-ng://surmount-2?remote-program=/etc/surmount/niced-nix-daemon-stdio"
remote_nix_lock := "/mnt/hdd/projects/iso/var/remote-nix.lock"

default:
    @just --list

# Official product wire: Lean 4.37.1 writer. Not .lake/build/bin. Not a stamp.
build:
    nix run .#product-wire-write -- "{{justfile_directory()}}"

pre-commit: check

check:
    #!/usr/bin/env bash
    set -euo pipefail
    host=$(hostname -s 2>/dev/null || hostname 2>/dev/null || echo unknown)
    host=${host%%.*}
    if [[ "$host" == "surmount-2" ]]; then
      just check-local
    else
      just check-remote
    fi

_remote-nix-locked +command:
    #!/usr/bin/env bash
    set -euo pipefail
    if [[ "$#" -lt 1 ]]; then
      echo "remote nix file lock: missing command" >&2
      exit 1
    fi
    ssh surmount-2 'mkdir -p /mnt/hdd/projects/iso/var' < /dev/null
    # file lock: flock(1) holds the lock until COMMAND exits, including failure
    lock='{{remote_nix_lock}}'
    coproc LOCKSSH {
      ssh -o BatchMode=yes surmount-2 "flock -x ${lock} bash -c \"awk 'BEGIN{print \\\"READY\\\"; fflush()}'; exec cat\""
    }
    lock_pid=$LOCKSSH_PID
    release_remote_nix_lock() {
      local rc=$?
      if [[ -n "${LOCKSSH[1]:-}" ]]; then
        exec {LOCKSSH[1]}>&- 2>/dev/null || true
      fi
      if [[ -n "${lock_pid:-}" ]]; then
        wait "$lock_pid" 2>/dev/null || true
        lock_pid=
      fi
      exit "$rc"
    }
    trap release_remote_nix_lock EXIT
    if ! IFS= read -r ready <&"${LOCKSSH[0]}"; then
      echo "remote nix file lock: no handshake from surmount-2" >&2
      exit 1
    fi
    if [[ "$ready" != "READY" ]]; then
      echo "remote nix file lock: bad handshake (${ready})" >&2
      exit 1
    fi
    "$@"

slake-bootstrap:
    #!/usr/bin/env bash
    set -euo pipefail
    ssh surmount-2 'mkdir -p /mnt/hdd/projects/iso/var' < /dev/null
    store='ssh-ng://surmount-2?remote-program=/etc/surmount/niced-nix-daemon-stdio'
    if [[ "$store" != '{{remote_nix_store}}' ]]; then
      echo "slake-bootstrap: store URL drifted from remote_nix_store" >&2
      exit 1
    fi
    root='{{justfile_directory()}}'
    just _remote-nix-locked nix build --max-jobs auto --option cores 32 --no-link --print-build-logs --eval-store auto --store "$store" "git+file://${root}#slake-bootstrap"

check-local:
    #!/usr/bin/env bash
    set -euo pipefail
    root='{{justfile_directory()}}'
    nix flake check "git+file://${root}" --print-build-logs --builders ''

# Wave 1: git+file, one nix build of every checks.x86_64-linux.*. Lock covers the build, not the listing.
check-remote:
    #!/usr/bin/env bash
    set -euo pipefail
    ssh surmount-2 'mkdir -p /mnt/hdd/projects/iso/var' < /dev/null
    store='ssh-ng://surmount-2?remote-program=/etc/surmount/niced-nix-daemon-stdio'
    if [[ "$store" != '{{remote_nix_store}}' ]]; then
      echo "check-remote: store URL drifted from remote_nix_store" >&2
      exit 1
    fi
    root='{{justfile_directory()}}'
    ref="git+file://${root}"
    names_text="$(nice -n 19 nix eval --raw --eval-store auto --store "$store" \
      --apply 'cs: builtins.concatStringsSep "\n" (builtins.attrNames cs)' \
      "${ref}#checks.x86_64-linux")"
    installables=()
    mapfile -t names <<< "$names_text"
    for name in "${names[@]}"; do
      [[ -z "$name" ]] && continue
      installables+=("${ref}#checks.x86_64-linux.${name}")
    done
    if [[ "${#installables[@]}" -eq 0 ]]; then
      echo "check-remote: no checks.x86_64-linux names" >&2
      exit 1
    fi
    nice -n 19 just _remote-nix-locked nix build --max-jobs auto --option cores 32 --no-link --print-build-logs --eval-store auto --store "$store" "${installables[@]}"
    echo "all checks passed"

check-remote-one name:
    #!/usr/bin/env bash
    set -euo pipefail
    ssh surmount-2 'mkdir -p /mnt/hdd/projects/iso/var' < /dev/null
    store='ssh-ng://surmount-2?remote-program=/etc/surmount/niced-nix-daemon-stdio'
    if [[ "$store" != '{{remote_nix_store}}' ]]; then
      echo "check-remote-one: store URL drifted from remote_nix_store" >&2
      exit 1
    fi
    root='{{justfile_directory()}}'
    ref="git+file://${root}"
    name='{{name}}'
    if [[ -z "$name" || "$name" == *"/"* || "$name" == *"#"* || "$name" == *" "* ]]; then
      echo "check-remote-one: missing or unsafe name (${name})" >&2
      exit 1
    fi
    nice -n 19 just _remote-nix-locked nix build --max-jobs auto --option cores 32 --no-link --print-build-logs --eval-store auto --store "$store" "${ref}#checks.x86_64-linux.${name}"
