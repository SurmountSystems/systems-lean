# AGENTS.md -- Systems Lean

Keep this file under 1000 tokens. Do not append a novel. Do not dual-pin every correction here.

- Project name is Systems Lean. Slake is the compiler. Slake emits runtimeless freestanding C with explicit allocate and free. No product garbage collector.
- Novel work is Idris 2 (`src/idris2/`), Lean 4 (`src/lean4/`, `src/systems/`), and pure Nix (`nix/`). No Python. Do not grow shell or hand-written product C. `ref/` and `skills/` are read-only. Work only in this repository.
- Code and proofs rank above unproven status tools. An unproven status note, a comment, or sorry is not an implementation of a specification line.
- Per `/home/hunter/Projects/surmount/specs/0016_Hierarchical_Subagents.md`, the main session does not do the work and spawns an L2; an L2's first action is to spawn an L3 and the L2 does not grep, SSH, or edit; an L3 does not spawn.
- Operator instructions are the work; do not skip an Operator instruction because a file is over a size cap; cut other text and do the instruction.
- Model grok-4.7 at xhigh. Never Grok 4.6.
- Adastria, Bellerophon, Callisto, Diaphenes, Edmonton, Francisco, and Gutierrez are not workers.
- Do not name a Lean file after a session or a seat. Name the form. Do not invent Ident-suffix module names.
- Do not paste the specification encoding into a nested prompt. Cite `/home/hunter/Projects/surmount/specs/0002_Systems_Lean.lean` by that path plus a clause number. Do not write a second encoding of that spec.
- No Lean, Lake, Nix, or other builds, evals, or CPU-heavy runs on this laptop (horizon): nix build, nix eval, nix flake check, nixos-rebuild, cargo build, cargo test, cargo check, make, lake, lean. Remote builders and CI only. With no remote path, stop and tell the Operator. Put that ban at the top of every nested brief.
- One remote Lean or Nix job on surmount-2 (`just check-remote` via store URL `ssh-ng://surmount-2?remote-program=/etc/surmount/niced-nix-daemon-stdio`; local CI only via `just check-local`), tree `/mnt/hdd/projects/iso`. File lock path `/mnt/hdd/projects/iso/var/remote-nix.lock`. Nice 19. Use up to 32 of the 80 cores on that one job. One running thread is not the pass. MemoryMax stays 192 GiB. The launch ceiling stays 192000000000. Do not raise the ceiling. Do not mill. L1 does not SSH.
- Do not flip slakeOwnsPackageTypecheck, FullHost, or occupancy 49. Mills 55 through 69 stay built. Do not edit HostKernel.lean. HostKernel.lean stays closed at 779 lines.
- Do not write or recreate `WATCHER.md`. Agents never git add, commit, push, reset, or sudo. If Nix refuses an untracked path, the agent stops and names the path. Horizon git is the source of truth. A file only under `/mnt/hdd/projects/iso` is not the source of record. Copy it back here. Execution stays on surmount-2. A reverse copy must not use `--ignore-existing`, `--delete`, or replace `.git`. Read-only git is allowed. Novel work is Unlicense.
- The finish line stays open. Do not say Slake already typechecks Slake or that freestanding product self-host is already complete. The emit is freestanding, garbage-collector-free, ahead-of-time C from Lean 4.37.1. Hand-written C, a stamp, a phrase scan, a Nix build of a hand edit, and host C that contains `lean_inc` are not that emit. Lake produces Slake before Mathlib. Do not skip to Mathlib.
- Name the check that would falsify the claim. Quote the command and the stdout, or say not sampled. Never assume. A markdown note is not evidence unless it is a Lean run that passed. Do not scan every file. Do not invent work. Tooling stays separate from validation. A meter does not run the checker. A checker run does not edit the meter.
- The scheduler command is in `doc/lean4-skill-use.md`. Bare `lean` over ssh is wrong. `lake env lean` with exit 0 and no olean is not acceptance. A citation needs the tool name, that command, a real path under `/mnt/hdd/projects/iso`, sha256, exit code, and log lines. A `/tmp` citation fails.
