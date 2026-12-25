# Systems Lean -- thin task runner only (https://github.com/casey/just)
# Three languages only for novel work: Idris 2, Lean 4 (Slake/Systems Lean), pure Nix.
# just orchestrates (redirects, loops, thin lake/exe). Does not host product or tooling algorithms.
# Process glue: thin just recipes (elaborators / cc / llvm writers) + optional script/git-hooks/pre-commit.
# Novel workspace check.sh deleted; static mills are pure Nix under nix/.
# HARD: never grow long bash token/grep mills here or in just/*.just.
# Presence/pin gates -> nix/<module>/. just may only: short nix eval; thin lake/exe; sleep/print.
# Modular layout: root imports just/*.just (same namespace via import). Every just module < 1000 lines.
# Plan: .agents/plans/plan-paydown-shell-c-surfaces.md
# Map: just/README.md

set shell := ["bash", "-euo", "pipefail", "-c"]
set positional-arguments

# Private vars first (gates + progress pure Nix expressions), then role recipes.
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
import 'just/slake-typecheck-closed.just'
import 'just/slake-typecheck-closed-more.just'
import 'just/slake-typecheck-closed-later.just'
import 'just/slake-typecheck-closed-parity.just'
import 'just/slake-typecheck-closed-kernel.just'
import 'just/slake-typecheck-closed-compilepath.just'
import 'just/slake-typecheck-closed-hostkernel.just'
import 'just/slake-typecheck-closed-joinmaptheorems.just'
import 'just/slake-typecheck-closed-linearusefaildecide.just'
import 'just/slake-typecheck-closed-linearusefailkeep.just'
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
import 'just/slake-typecheck-closed-llvmprogramtext.just'

# List recipes (default when you run bare `just`).
default:
    @just --list

# Optional git hook entry (script/git-hooks/pre-commit execs this).
# Same full suite as just check -- not a second policy mill.
pre-commit: check

# Full suite: product wire first (just build), then pure gates + flake + process glue
# (elaborators, systems-cc-probe, product CompCert matrix via ccomp).
# Live pure gates (systems-host, systems-emit-wire, systems-llvm-ir, idris-side,
# lean-side, systems-mill-extras-fit, systems-mill-inventory, systems-mill-packed-extras, systems-mill-file-path, systems-mill-recipe-count, hygiene) use impure eval of the worktree and do not require new
# nix/ files to be git-tracked. The flake check only sees tracked files -- after
# adding under nix/ (or related flake copy paths), the human must stage those
# paths before flake/continuous integration (CI) match. Agents never git add /
# stage / commit to silence flake WARN (human-in-the-loop (HITL) stage; see
# AGENTS.md Nix tooling). On flake failure, elaborator/cc/ccomp recipes still run;
# suite exits non-zero.
# SYSTEMS_PRODUCT_WIRE_FRESH=1: systems-cc-probe and freestanding-under-ccomp skip
# a second just build (wire already from check dependency).
check: build hygiene systems-host systems-emit-wire systems-llvm-ir idris-side lean-side systems-mill-extras-fit systems-mill-inventory systems-mill-packed-extras systems-mill-file-path systems-mill-recipe-count
    #!/usr/bin/env bash
    set -euo pipefail
    export SYSTEMS_PRODUCT_WIRE_FRESH=1
    set +e
    # surmount-2 is the CI runner (check-local, no remote builders).
    # Any other host, including this laptop, uses check-remote for the flake step.
    host=$(hostname -s 2>/dev/null || hostname 2>/dev/null || echo unknown)
    host=${host%%.*}
    if [[ "$host" == "surmount-2" ]]; then
      just check-local
      flake_rc=$?
    else
      just check-remote
      flake_rc=$?
    fi
    set -e
    if [[ "$flake_rc" -ne 0 ]]; then
      echo "WARN: flake check failed (rc=$flake_rc)." >&2
      echo "Live pure gates already ran (just systems-host, just systems-emit-wire," >&2
      echo "just systems-llvm-ir, just idris-side, just lean-side, just systems-mill-extras-fit, just systems-mill-inventory, just systems-mill-packed-extras, just systems-mill-file-path, just systems-mill-recipe-count, just hygiene)." >&2
      echo "If the flake error is missing/untracked paths: that is human-in-the-loop (HITL)" >&2
      echo "stage -- not agent work. Agents never git add, stage, or commit to silence this WARN." >&2
      echo "Human: stage the untracked paths named in the flake error (or git status under" >&2
      echo "nix/ and related flake copy paths), then re-run. No fixed path list here (rots)." >&2
      echo "Policy: AGENTS.md (Nix tooling / HITL stage + Git hands-off)." >&2
    fi
    just idris-elaborate
    just lean-elaborate
    just systems-lake
    just systems-cc-probe
    just product-compcert-matrix
    if [[ "$flake_rc" -ne 0 ]]; then
      echo "check incomplete: flake rc=$flake_rc (live pure gates + elaborator recipes ran)" >&2
      exit "$flake_rc"
    fi
    echo "check OK"

# One store URL and one file-lock path so check-remote and slake-bootstrap cannot drift.
remote_nix_store := "ssh-ng://surmount-2?remote-program=/etc/surmount/niced-nix-daemon-stdio"
remote_nix_lock := "/mnt/hdd/projects/iso/var/remote-nix.lock"

# File lock on surmount-2 for the whole COMMAND. Released when COMMAND exits, including failure.
# Callers also mkdir before invoking this recipe. This recipe mkdirs again before the lock opens.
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

# Bootstrap: upstream Lean builds one Slake executable (nix package slake-bootstrap).
# Not Slake compiling Slake. Does not run the package walk.
# Same store and file lock as check-remote. Not a local nix build.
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
    just _remote-nix-locked nix build --max-jobs 1 --option cores 32 --no-link --print-build-logs --eval-store auto --store "$store" "path:${root}#slake-bootstrap"

# Same flake checks, local builders only (no remote builder).
# CI runner that is not this laptop. Horizon uses check-remote instead.
# git+file leaves untracked build/, ref/, .lake/, and olean/ilean out of the input. No rev pin.
check-local:
    #!/usr/bin/env bash
    set -euo pipefail
    root='{{justfile_directory()}}'
    nix flake check "git+file://${root}" --print-build-logs --builders ''

# Red/green loops use one module (lake build SystemsLean.<Module>) or one check attr.
# The full check-remote recipe is only the Wave 1 gate and the final gate.
# No argument: one nix eval lists checks.x86_64-linux, then one nix build of every name.
# git+file leaves untracked build/, ref/, .lake/, olean/ilean, and out/bootstrap-walk/ out. No rev pin.
# The file lock covers only that nix build, not the name listing.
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
    # Names only. File lock is not held for this listing.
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

# One checks.x86_64-linux attribute. Same git+file ref, flags, and file lock as check-remote.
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
