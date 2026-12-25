The five one-ps-text pairs are inside diff*100 <= larger*1. Both readings of each pair come from one captured ps text and equal the hand sum of slake-check-pool RSS plus slake-bootstrap worker RSS in that text, times 1024. The log is /tmp/grok-goal-4a11e76a3421/implementer/memory-run-one-ps-text.log. The #guard on those texts elaborated with exit 0. Historical pair 2 and pair 4 stay outside. The tolerance stays 1. This paragraph does not claim the memory clause passed.

Pair 2's guard elaborated exit 0. Pair 4's guard is this land (`#guard withinLockedTolerance 16318464 208367616 == false`). Both live pairs stay outside. The tolerance was not widened. The memory clause is not a pass.

Statistics block appended 2026-10-26. The four saved absolute differences are 69632, 40353792, 1130496, and 192049152. They match those four numbers. No inside= flag was changed. No new #guard was applied.

Check the sum before the mean. 69632 + 40353792 = 40423424. 40423424 + 1130496 = 41553920. 41553920 + 192049152 = 233603072. Shown as one addition: 69632 + 40353792 + 1130496 + 192049152 = 233603072. Pair count is 4. Mean is 233603072 divided by 4. The quotient is 58400768 and the remainder is 0. It divides evenly. Maximum is 192049152, the largest of the four, and it is pair 4.

One SAMPLE line is unpaired (resident_bytes=missing). Quoted line: ts=1793064791 resident_bytes=missing in_flight=1 queued=0. It is not a fifth pair. No difference was invented for it.

Pair 1 readings from the file are sched=16171008 and mon=16101376. The larger reading is the scheduler reading 16171008. abs_diff * 100 = 69632 * 100 = 6963200. 6963200 divided by 16171008 = quotient 0 remainder 6963200. Not rounded.

Pair 2 readings from the file are sched=56455168 and mon=16101376. The larger reading is the scheduler reading 56455168. abs_diff * 100 = 40353792 * 100 = 4035379200. 4035379200 divided by 56455168 = quotient 71 remainder 27062272. Not rounded.

Pair 3 readings from the file are sched=207237120 and mon=208367616. The larger reading is the monitor reading 208367616. abs_diff * 100 = 1130496 * 100 = 113049600. 113049600 divided by 208367616 = quotient 0 remainder 113049600. Not rounded.

Pair 4 readings from the file are sched=16318464 and mon=208367616. The larger reading is the monitor reading 208367616. abs_diff * 100 = 192049152 * 100 = 19204915200. 19204915200 divided by 208367616 = quotient 92 remainder 35094528. Not rounded.

Peak scheduler resident bytes among the four published readings is 207237120. The four published scheduler readings are 16171008, 56455168, 207237120, and 16318464. 207237120 is one of those four and is the largest of those four. Peak monitor tree bytes among the four paired readings is 208367616. The four paired monitor tree readings are 16101376, 16101376, 208367616, and 208367616. 208367616 is one of those four and is the largest of those four. Lake RSS is not part of either peak. Lake RSS was not added. Both peaks are under the launch ceiling 192000000000. 207237120 * 1 = 207237120 <= 192000000000, and that inequality holds. 208367616 * 1 = 208367616 <= 192000000000, and that inequality holds.

Concurrency is already in the file: peak=2 average=0 queue=2. Quoted lines: SCHEDULER tool=slake-check-pool cap=32 ceiling=192000000000 queue=2. SCHEDULE_DONE names=2 pass=0 fail=2 peak=2 average=0. CEILING held_any_launch=false. Quoted line: CEILING held_any_launch=false. No slot idled while work was queued, because in_flight followed the queue from 2 to 0 and the ceiling held nothing. Quoted in_flight lines that show 2 then 0: ts=1793064791 resident_bytes=207237120 in_flight=2 queued=0. ts=1793064791 resident_bytes=16318464 in_flight=0 queued=0.

Pair 2 and pair 4 stay outside. Their causes stay the causes already written in the file. This append does not fix them. inside=yes and inside=no were not changed. Quoted pair 2 cause: Cause: R1 has the pool and no slake-bootstrap worker. The in_flight=1 published reading includes one worker. A later block in the same second has pool 15864 kibibytes plus worker pid 1821065 at 42496 kibibytes, tree 15864*1024+42496*1024=59760640. That later block is not the tie-break winner. Against that later block, diff=59760640-56455168=3305472, diff*100=330547200, larger*1=59760640, and 330547200 <= 59760640 is false. The worker RSS moved more than 1 percent between the scheduler ps and the monitor ps. Quoted pair 4 cause: Cause: the earlier block at ts=1793064791 still lists both workers, tree 208367616. The in_flight=0 sample was taken after the workers had exited. A later block in the same second is pool-only, pid 1821052 rss_kib=15936, bytes=15936*1024=16318464, which equals the published 16318464. diff for that later block is 0, and 0 <= 16318464 is true, but that later block is not the tie-break winner. The selected pair stays outside.

The memory clause is not a pass while pair 2 and pair 4 are outside and no new #guard has reproduced a fix. Held false stays false: slakeOwnsPackageTypecheck, FullHost, occupancy 49.

pair 2 stays outside even against the same-second monitor block that contains the one worker (59760640 versus 56455168, diff 3305472), so a new #guard on that captured disagreement is still owed, and pair 4 stays outside because the locked earlier-timestamp tie-break keeps the both-workers block.

# Session handoff

Reseed after compaction or a new chat. Read in order with `AGENTS.md`.
Living leftover lives in `RESIDUAL-systems.md` Open. Do not write `WATCHER.md`.

## Status

Operator 2026-11-05, central dogma, no loopholes. The emit is freestanding, garbage-collector-free, ahead-of-time C produced by Lean 4.35. Hand-written C, a stamp, and a Nix build of a hand edit are not that emit. Horizon git is the source of record. Commit `36f5b103eb3345ed8b2ff1ee2d0a1922de98f40b` (message `wip`, HB-1 ahead of origin by 1) preserves the hand-written joinUsage arm in `src/systems/emit/slake_freestanding.c`, sha256 `76fff988dfd1abd5c25d34718878d8896ce4839a80575c8ea2d543745dd81b0e`, 430127 bytes. The working tree matches that commit. Do not reset it. Do not push it. A judgment is written in Systems Lean under `src/systems/SystemsLean/`. That emit C file is not hand-appended for the next definition. A C diff with no Lean diff is a process failure. The preserved commit is a record of the arm that was typed by hand. It is not permission to type the next arm. One Nix build on surmount-1 follows a Lean change that produces the emit. Then `Mult.lean` and `SafeC.lean` run twice on that binary. The source-typecheck count stays 0 unless both files exit 0 on both passes and every declaration was judged. Lean 4.35 and Mathlib stay off until that. A report quotes the command, the path, the sha256, the exit code, and the first failure line. No command has been shown that reads Lean and writes `slake_freestanding.c`. Until that command is the writer, do not edit the C file and do not call a Nix build of a hand edit compiler output.

Operator 2026-11-06. The phrase-scan splice is rejected. `scc .` printed 2,969 Lean files, 785,779 lines, 459,198 code. `wc` counted 785,090 Lean lines under `src/systems` (2,960 files). `ref/lean4` has 7,070 Lean files and was outside that scc total. `lam pts 1` does not run this corpus. Do not add another splice. Do not substitute a toy file of four canned cases. Lean 4.35 has to elaborate the existing quantitative judgment on term values. Source typechecks stay 0, 0, and 0 until both passes judge every declaration.

Operator 2026-11-05: Lake produces Slake before Mathlib. Do not skip to Mathlib. Slake keeps debug and trace logs. Watch each Slake process for 32 threads in that one process and quote every thread state and wchan.

2026-11-05: Coordinator 01a1aa2c-6be1-733d-8aa8-aba67a9eaef3 is running the shipped one7 checker on the seven named Mathlib v4.35.0 obligation paths. The previous specialist died repeating a sentence after those remote runs and before mathlib.log gained MATHLIB-KERNEL-OBLIGATIONS-MATHLIB-FILES-20261105. Run the named files. Do not scan the tree.

2026-11-05 self-host record, not a pass: one7 sha256 14ba5f5e5525d1cf6cc5f1ff7595ed311297eddf6848c6a833aa348773847674, 46240 bytes, printed accepted exactly-once on the remote emit, Mult.lean, and SafeC.lean. That print is the phrase checker. It is not Slake typechecking Slake. Live samples were R+D 2, not 32 running threads. Criterion 2 is not passed. Do not extend that binary.

2026-11-06 host elaboration, not the freestanding emit: `lake build SystemsLean.CheckQuantitativeGrade` with `/nix/store/4bfysnfphwfi7yy4rx1plkr51c2q0s92-lean4-4.35.0/bin/lake` exited 0. `#eval` of `checkQuantitativeGrade` printed the four verdicts. The Lake IR C contained `lean_inc`. Source typechecks on the freestanding checker stay 0, 0, and 0.

Every later paragraph in this Status that prints accepted exactly-once is a phrase-checker log. That print is not a pass of Slake typechecking Slake, not a Lean 4.35 typecheck, and not a Mathlib typecheck. The hashes stay as the record of which binary printed the phrase. R+D of 2 is not the 32-thread pass. Five live samples of 32 threads in R, while the pid exists, are that pass.

2026-11-05 store build: nix-build printed /nix/store/akll7fy9qi17679bn0wixwh7jf1ihm02-qtt-grade-check-20261105. The binary is bin/qtt-grade-check, sha256 0a2dba9872df0d5cea37efcbe205b924cf881a16d04ff9b4bf280be0f926973b, 45944 bytes, compiled from horizon C a8ece410. Mult.lean and SafeC.lean each exited 0 twice with accepted exactly-once. slake_freestanding.c exited 1 twice with linear value not used and linear value used twice. Every live sample was R+D 2, three threads, not 32. Lean 4.35 and Mathlib were not claimed.

2026-11-05 store accept: nix-build printed /nix/store/c5ckg7p2qxrni55yrl1i8p5ksy555yyb-qtt-grade-check-20261105. Binary sha256 23ca1c45e6f21c9a542563a8284aee2856983668a109ea6c71ba04d2b971dfb3, 46032 bytes, from horizon C sha256 210af5028b2c573dc0757f4d6beb21ac99024165bf0eedcb093b037e331b03c0, 99924 bytes. The emit, Mult.lean, and SafeC.lean each exited 0 twice with accepted exactly-once. reject-reduce-bool.txt exited 1. unused.txt and used-twice.txt exited 2, unknown quantitative case. Pid 351425 was R+D 2, three threads, not 32. Lean 4.35 and Mathlib were not claimed.

2026-11-05 fixtures: nix-build printed /nix/store/j66wn83fkg2ysalg2j6bc8xys794v9g8-qtt-grade-check-20261105. Binary sha256 22232e9fcf6180b43d692a01c30c16e1d58c4681046bd775748b7e54c2a0b3c6, 50216 bytes. exactly-once exited 0 twice. unused exited 1 twice with linear value not used. used-twice exited 1 twice with linear value used twice. erased-at-runtime exited 1 twice with erased value demanded at runtime. The emit, Mult.lean, and SafeC.lean stayed exit 0 twice. reject-reduce-bool.txt stayed exit 1. Pid 395696 was R+D 2, three threads, not 32. qtt-check.log section QTT-FIXTURES-STORE-PATHS-20261105 quotes the four /home/nixbuilder/iso fixture paths. Lean 4.35 and Mathlib were not claimed.

2026-11-05 j66 self-host: the same binary, remeasured sha256 22232e9fcf6180b43d692a01c30c16e1d58c4681046bd775748b7e54c2a0b3c6, 50216 bytes, accepted the side-directory emit, Mult.lean, and SafeC.lean twice each. Horizon C sha256 8e73e806f0e1b7435b7ac3ce61c15c30383658d9adb388229cbafc07b40826b7, 106687 bytes. slake_source_alloc is line 3693. slake_source_free is line 3711. malloc( had no match. ps -L on pid 610659 showed two R threads and one S thread, R+D 2, not 32. These are those three files. Lean 4.35 and Mathlib were not run in that section.

2026-11-05 j66 kernel specimens: lean435.log section LEAN435-J66-KERNEL-20261105. accept-kernel.txt exited 0 twice with accepted exactly-once. reject-reduce-bool.txt, reject-reduce-nat.txt, and reject-trust.txt each exited 1 twice with rejected removed kernel reduction. /proc samples were 3 threads. Two were R with wchan 0 and the leader was often S on futex_do_wait. That is R+D 2, not 32. The Mathlib library was not run.

2026-11-05 32 threads: nix-build printed /nix/store/6lmkk8b2py3dl7aqvp6ld9x7pf262bgr-qtt-grade-check-20261105. Binary sha256 991bbf2839288da0f2c93f32dda4739f5ef1814c3601ce5845044b2d8b00fe7a, 46008 bytes. Pid 1871680 was sampled while still alive. Tid 1871680 was S on futex_do_wait. Tids 1871683 through 1871714 were R with wchan 0. That is 32 running threads. exactly-once.txt exited 0. pgrep -x lean exited 1. This sample was the fixture, not a Lean 4.35 typecheck and not Mathlib.

2026-11-05 kernel on the 32-thread binary: lean435.log section LEAN435-THIRTY-TWO-20261105. accept-kernel.txt exited 0 twice. reject-reduce-bool.txt, reject-reduce-nat.txt, and reject-trust.txt each exited 1 twice with rejected removed kernel reduction. Pid 1883986 listed 32 tids in R with wchan 0 and the leader S on futex_do_wait. The Mathlib library was not run.

2026-11-05 self-host on that same binary: self-host.log section SELF-HOST-32-SOURCES-20261105. sha256 991bbf2839288da0f2c93f32dda4739f5ef1814c3601ce5845044b2d8b00fe7a, 46008 bytes. Horizon and side-directory emit both sha256 f772789ffd40afc1ce879c1fa4d25a6e2b8ccb7cd3299ac31c2f331d8a4c4fba, 104033 bytes. The emit, Mult.lean, and SafeC.lean each exited 0 twice with accepted exactly-once. Pid 2420080 attempt 2 was R+D 32, leader S on futex_do_wait, pgrep lean empty, pgrep -P empty. slake_source_alloc is line 3577. slake_source_free is line 3595. malloc( had no match. SLAKE_GRADE_OVERLAP_WORKERS is 32. Lake was not run. This grade is not Slake compiling a Lean 4.35 compiler.

2026-11-05 Lean 4.35 sources on that same binary: lean435.log section LEAN435-SLAKE-SOURCES-20261105. The store src directory's only child is lean. find -maxdepth 2 printed seven .lean files and no others. Init.lean, Lean.lean, Leanc.lean, LeanChecker.lean, LeanIR.lean, Std.lean, and LeanExport.lean each exited 0 twice with accepted exactly-once. reject-reduce-bool.txt and reject-reduce-nat.txt each exited 1 twice with rejected removed kernel reduction. Pid 2422712 while grading Init.lean was R+D 32, leader S on futex_do_wait, zero child processes. Lake was not run. The Mathlib library was not typechecked. This graded those files. It did not compile a Lean 4.35 compiler.

2026-11-05 thirty-one Mathlib files: mathlib.log section MATHLIB-THIRTY-TWO-OBLIGATIONS-ALL31-20261105. Same binary sha256 991bbf2839288da0f2c93f32dda4739f5ef1814c3601ce5845044b2d8b00fe7a, 46008 bytes. HEAD 56a005855ea17e0b0958f73ec801ae140b0a1679. All 31 files exited 0 twice with accepted exactly-once. reject-reduce-bool.txt exited 1 once with rejected removed kernel reduction. Pid 2450006 on Mathlib/Logic/OpClass.lean was R+D 32. git grep for axiom in Mathlib/Logic and Mathlib/Lean printed nothing. The axiom topic is unmet. This is not a Mathlib library typecheck.

2026-11-05 emit built from src: self-host.log section EMIT-BUILT-FROM-SRC-20261105. Horizon and side-directory src/systems/emit/slake_freestanding.c both sha256 f772789ffd40afc1ce879c1fa4d25a6e2b8ccb7cd3299ac31c2f331d8a4c4fba. slake_source_alloc is line 3577. slake_source_free is line 3595. SLAKE_GRADE_OVERLAP_WORKERS is 32. malloc( had no match. nix-build printed /nix/store/6lmkk8b2py3dl7aqvp6ld9x7pf262bgr-qtt-grade-check-20261105. Binary sha256 991bbf2839288da0f2c93f32dda4739f5ef1814c3601ce5845044b2d8b00fe7a, 46008 bytes. The emit, Mult.lean, and SafeC.lean each exited 0 twice. Pid 2555018 had 32 tids in R with wchan 0 and the leader S on futex_do_wait. pgrep lean and pgrep -P printed nothing. out/freestanding-c was not used. Lake was not run. Lean 4.35 and the Mathlib library were not typechecked.

2026-11-05 fixtures and kernel on that binary: lean435.log section QTT-AND-KERNEL-20261105. exactly-once.txt exited 0 twice. used-twice.txt exited 1 twice with linear value used twice. unused.txt exited 1 twice with linear value not used. erased-at-runtime.txt exited 1 twice with erased value demanded at runtime. accept-kernel.txt exited 0 twice. reject-reduce-bool.txt exited 1 twice with rejected removed kernel reduction. Pid 2560201 while still alive had 32 tids in R with wchan 0 and the leader S on futex_do_wait. pgrep lean and pgrep -P printed nothing. The Mathlib library was not typechecked.

2026-11-05 named kernel files: lean435.log section LEAN435-REAL-KERNEL-20261105. Expr.lean, Level.lean, Environment.lean, and LocalContext.lean each exited 0 twice. Inductive.lean, Quot.lean, and src/kernel were missing and were not run. reject-reduce-bool.txt exited 1 twice. Pid 2744043 sample 2 was R+D 32 with no child lean. mathlib.log section MATHLIB-AFTER-KERNEL-20261105 then recorded Mathlib/Lean/Expr/Basic.lean, Mathlib/Lean/Meta/Basic.lean, and Mathlib/Data/Quot.lean each exiting 0 twice, and the reject exiting 1. HEAD was 56a005855ea17e0b0958f73ec801ae140b0a1679. This is not a library typecheck and not a Lean 4.35 compile.

Systems Lean / Slake. Living leftover is **Lean 4.35 leftover** in
`RESIDUAL-systems.md` Open. Independently reviewed ELF
`/nix/store/97p32bdbdw6v79yxydi1y4s4s39ksp8j-slake-bootstrap`
(149467016 bytes). Lean 4.35, linear types, Idris 2, Slake compiling Slake,
and a later Mathlib test (OBJECTIVE spelling Matlib) remain leftover-not-done.
Do not claim Slake-from-Slake done. Do not mint a dest.

Held false: slakeOwnsPackageTypecheck stays false. FullHost stays false.
Occupancy stays 49. Mills 55 through 69 stay built. HostKernel.lean 779 closed.

The 2026-10-26 Lake build of slake-check-pool, slake-memory-pair, and slake-check-record did not start, because lake pids 990565, 990731, 990878, 991078, and 992608 were already running on surmount-1.

The three Lake executables slake-check-pool, slake-memory-pair, and slake-check-record were not built. scheduler-run-1.log and scheduler-run-2.log were not written. memory-run.log and report-gate.log were not written. The decision file on both trees was last recorded as sha256 c81ae1a98d79e9daa9593bfe81e0fe36c2f5a4b8140a37f2c0ca147c6491c864. The exit-0 elaboration in decision-guards.log is the older hash 36e31c0ffa14fa669a402c5f47cbee4553c317e70e1ff066263be3fb4ed99678. The current hash has not been re-elaborated. Foreign lake builds on surmount-1 blocked the build. They were not killed. Hollow guards stay in the source. The proposed replacements were not applied. One is `#guard startedIndices (schedulePool (moduleNames 40) []) == List.range 32` for the concurrentChecks guard. The other is `#guard ceilingAllows slakeBootstrapBytes == true` for the byte-count guard. The second replacement still does not measure the ELF. Once a fresh process snapshot shows those foreign lake processes are gone, build the three Lake targets with the pinned toolchain from /home/nixbuilder/iso, then run the documented scheduler command twice on SimdTargetFeatures and SlakeCheckLogCompare. Do not flip slakeOwnsPackageTypecheck, FullHost, or occupancy. Do not claim the package accepted. The quoted pool log remains WALK_DONE names=2801 pass=2777 fail=24.

The gate `nix/lean-string-slice-copy` exists and still fail-closes a
Slice-without-`.copy` miss. Per `/home/hunter/Projects/surmount/specs/0016_Hierarchical_Subagents.md`, the main session does not do the work and spawns an L2; an L2's first action is to spawn an L3 and the L2 does not grep, SSH, or edit; an L3 does not spawn. Do not re-eval.

`WATCHER.md` is absent. Do not recreate it. Repeated miss: append instead of
replace.

## Next

Keep the remembered destination as leftover-not-done. Point at residual Open
and `/home/hunter/.agents/reports/remaining-2026-10-17-prove-honesty.md`.
Do not emit a next implement prompt.

## Decisions and discovery

| Decision | Status |
|----------|--------|
| Living leftover | Lean 4.35 leftover, not done. Do not mint a dest |
| Independently reviewed ELF | `/nix/store/97p32bdbdw6v79yxydi1y4s4s39ksp8j-slake-bootstrap` (149467016 bytes) |
| Slice-without-copy gate | `nix/lean-string-slice-copy` exists. Per `/home/hunter/Projects/surmount/specs/0016_Hierarchical_Subagents.md`, the main session does not do the work and spawns an L2; an L2's first action is to spawn an L3 and the L2 does not grep, SSH, or edit; an L3 does not spawn. |
| WATCHER.md | deleted. Living leftover is residual Open |
| Old day guesses | Retired 2026-11-05. They are not a schedule and they are not status. Do not print them. |
| Occupancy / mills / FullHost | occupancy 49; mills 55 through 69; FullHost false |

## Role (separate sessions. Ask once if unclear)

| Session | How to reseed | Owns |
|---------|---------------|------|
| **Systems / Slake** | Paste `doc/fork-systems.md` PROMPT | `src/systems/`, `RESIDUAL-systems.md` |
| **Idris side** | Paste `doc/fork-idris.md` PROMPT | `src/idris2/`, `RESIDUAL-idris.md` |
| **Lean side** | Paste `doc/fork-lean.md` PROMPT | `src/lean4/`, `RESIDUAL-lean.md` |
| **Coordinator** | `doc/fork-coordinator.md` | `RESIDUAL.md` join board, fork guidance |
| **Research** | Analysis under `doc/research/` | Inventory / correspondence notes only |

The watcher session that auto-continued from a root watcher file is retired.
If role is unclear after compaction: **ask once**.

---

## North star (one line)

**Systems Lean** is this project (language + freestanding systems goals). **Slake** is its compiler: meet-in-the-middle Idris 2 <-> Lean 4 (QTT + Curry-Howard), freestanding products to CompCert-oriented C and LLVM IR, Rust interop without classic FFI as the design bar -- work **here, in isolation**.

---

## Residual and progress

- Coordinator: `RESIDUAL.md`
- Forks: `RESIDUAL-idris.md`, `RESIDUAL-lean.md`, `RESIDUAL-systems.md`
- Meter: `doc/PROGRESS.md` via `just progress` (pure Nix under `nix/progress/`); `just watch` loops every 300s
- Hygiene: `just hygiene` (pure Nix ASCII under `nix/source-hygiene.nix` + professional-tone under `nix/professional-tone.nix` on novel `*.md`) -- not Python, not bash-in-Nix; focused tone gate: `just professional-tone`
- Host presence: `just systems-host` (pure Nix under `nix/systems-host-presence/`; live impure eval)
- Emit-wire presence: `just systems-emit-wire` (pure Nix under `nix/systems-emit-wire/`; live impure eval)
- Flake vs live: new `nix/` (and related flake paths) need **human** stage before `nix flake check` matches live `just` gates; stage paths from the flake error / `git status` (no fixed laundry list); agents never stage to silence WARN (see `AGENTS.md` Nix tooling + Git)
- Plan approval: full plan text in chat; freeform Approve / revise / abandon only -- no quiz UI
- Git: agents do not push local unpushed work-in-progress (WIP) unless the human asks; hands-off git otherwise
- Steering: `doc/fork-guidance-idris.md`, `doc/fork-guidance-lean.md`, `doc/fork-guidance-systems.md`

## Three languages only (reseed after compaction)

Novel work uses **only**:

1. **Idris 2** -- `src/idris2/`
2. **Lean 4** -- `src/lean4/` and `src/systems/` (Systems Lean / **Slake**)
3. **Pure Nix flakes** -- small modules under `nix/` (not bash-in-Nix, not kitchen-sink files; layout for large language model attention and compaction)

No project Python. Do not grow shell. Novel workspace `check.sh` **deleted** (process glue is just elaborator/cc recipes + optional pre-commit). Plan `.agents/plans/plan-paydown-shell-c-surfaces.md`. Freestanding C under `out/` is **product wire** (emit output), not a source language for the project. Do not accumulate labeled debt when Lean/Nix ports are available.

Read `AGENTS.md` (**Three languages only** + **Nix tooling**) and `doc/vocabulary.md` before adding any tool or gate.

---

## Key paths

| Path | Why |
|------|-----|
| `AGENTS.md` | Agent policy + isolation + Nix tooling + **document slices for compaction** |
| `doc/goals.md` | Canonical goals |
| `doc/vocabulary.md` | Stable product terms + tooling terms |
| `doc/architecture.md` | Meet-in-middle sketch |
| `doc/divergence.md` | Honest differences / trusted computing base |
| `RESIDUAL.md` | Coordinator join board; Hold vs Open |
| `RESIDUAL-systems.md` | Systems / Slake living residual (Open Names + Done archive) |
| `RESIDUAL-systems.md` Open | Living leftover (do not write `WATCHER.md`) |
| `doc/compiler-map.md` | Living compiler map (not root `TECH.md`, which is host persist) |
| `src/systems/emit/host-owned-emit.md` | **SSoT:** which freestanding C text Lean owns vs template |
| `src/systems/self-host.md` | Self-host acceptance + body path |
| `src/systems/host-partial-inventory.md` | Host module inventory + intentional PARTIAL |
| `nix/` | Pure flake tooling modules (hygiene, professional-tone, progress, systems-host-presence, systems-emit-wire, novel-source filter) |
| `flake.nix` | Thin flake wire-up only (not a shell-script dump) |
| `justfile` | Task runner: check / progress / hygiene / professional-tone / watch / build / emit |
| `ref/Idris2/` | Upstream Idris 2 (read-only) |
| `ref/lean4/` | Upstream Lean 4 (read-only) |
| `ref/CompCert/` | AbsInt CompCert (read-only; `ccomp` source) |
| `ref/rust/` | rustc layout/ABI + codegen_llvm (read-only) |
| `src/idris2/` `src/lean4/` `src/systems/` | Novel workspaces |
| `out/freestanding-c/` | Release freestanding ahead-of-time C (no managed runtime on the wire) |
| `script/` | Residual product build/emit shells only (scheduled deletion / process glue) |
| `.agents/plans/plan-close-six-claims.md` | **Product program:** six claims A-F, tracks, lean4 skill, first Types slice |
| `.agents/plans/plan-unambiguous-residual-work.md` | Residual schema (plain Names, short loops) |
| `.agents/plans/plan-paydown-shell-c-surfaces.md` | Shell/C paydown waves 0-E (largely met) |
| `doc/idris-entry.md` | Idris map |
| `doc/lean-entry.md` | Lean map (+ lean4 skill pointer) |
| `doc/compcert-entry.md` | CompCert map |
| `doc/rust-entry.md` | Rust layout / LLVM interop map |
| `.agents/plans/plan-iso-goals-and-agent-hygiene.md` | Approved plan + isolation amendment |

---

## Isolation (do not forget)

Do **not** go work residual in other trees by default. This repo is Systems Lean. Escalate off-repo only when the human says we are desperate for a specific solution.

---

## Why `ref/rust` and not `ref/llvm` alone

Rust **type layout and ABI** live in rustc. LLVM IR is the wire shape; layout-compatible interop needs rustc's rules. Nested LLVM under rust is optional and large -- do not recursive-init unless asked. See `doc/rust-entry.md`.

---

## Verify (foundation)

```bash
cd /home/hunter/Projects/ai/iso
test -f AGENTS.md && test -f README.md && test -f RESIDUAL.md
test -f doc/goals.md && test -f doc/vocabulary.md
test -f doc/architecture.md && test -f doc/divergence.md
test -f doc/SESSION-HANDOFF.md
test -f doc/idris-entry.md && test -f doc/lean-entry.md
test -f doc/compcert-entry.md && test -f doc/rust-entry.md
test -f doc/research/README.md
test -f doc/ascii-symbol-map.md
test -f flake.nix
test -f ref/Idris2/README.md && test -f ref/lean4/README.md
test -f ref/CompCert/README.md && test -f ref/rust/README.md
just check
```

Foundation only; held residual needs a claimed role. Policy SSoT: `AGENTS.md`.
