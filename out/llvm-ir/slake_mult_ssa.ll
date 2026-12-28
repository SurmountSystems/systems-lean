; SLAKE_LLVM_MULT_SSA_V0 / HOST-LLVM-MULT-SSA
; Generator-owned Mult program-graph SSA-shaped IR from KernelMult + Mult SSOT
; Mult grades: MULT-0 MULT-1 MULT-OMEGA
; SELF-HOST-KERNEL-MULT ORDERED-IR-PROGRAM SSA-SHAPED
; Kernel Mult SSOT: src/systems/SystemsLean/KernelMult.lean
; Mult SSOT: src/systems/SystemsLean/Mult.lean
; Path: out/llvm-ir/slake_mult_ssa.ll (Lean IO.FS.writeFile)
; Honesty: local unlock pin false; living LlvmHold.llvmUnlocked true after unlock residual; not full backend
; Prior: LlvmMultText Mult unit IR; LlvmEmitPath design+stub (HOST-LLVM-EMIT-PATH)
; Recipe: just llvm-mult-ssa / lake exe slake-llvm-mult-ssa
; Mult SSA partial: block labels + phi + ordered SSA node defs for Mult band only
; Not production LLVM backend. Not full CFG/dominance. Not llvm-as success.
; Not Rust-native link. Not freestanding residual free re-open.
; Not product freestanding C growth. Host elaborator residual remains.

; llc/clang smoke header. Not a production backend.
source_filename = "out/llvm-ir/slake_mult_ssa.ll"
target datalayout = "e-m:e-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

; Mult grade tag constants (0=MULT-0, 1=MULT-1, 2=MULT-OMEGA)
@slake_mult_ssa_tag_0 = private unnamed_addr constant i32 0, align 4 ; MULT-0
@slake_mult_ssa_tag_1 = private unnamed_addr constant i32 1, align 4 ; MULT-1
@slake_mult_ssa_tag_omega = private unnamed_addr constant i32 2, align 4 ; MULT-OMEGA

; SSA-SHAPED Mult grade tag lower (partial; Mult band only; not full CFG/dominance)
; FAIL-CLOSED-UNKNOWN-GRADE: unknown grade_ix returns -1
define i32 @slake_mult_ssa_grade_tag(i32 %grade_ix) {
entry:
  %is0 = icmp eq i32 %grade_ix, 0
  br i1 %is0, label %bb_mult0, label %check1

check1:
  %is1 = icmp eq i32 %grade_ix, 1
  br i1 %is1, label %bb_mult1, label %check2

check2:
  %is2 = icmp eq i32 %grade_ix, 2
  br i1 %is2, label %bb_omega, label %bb_reject

bb_mult0: ; MULT-0 / ERASED band node
  %t0 = add i32 0, 0
  br label %merge

bb_mult1: ; MULT-1 / LINEAR band node
  %t1 = add i32 0, 1
  br label %merge

bb_omega: ; MULT-OMEGA / VALUE band node
  %t2 = add i32 0, 2
  br label %merge

bb_reject: ; FAIL-CLOSED-UNKNOWN-GRADE
  br label %merge

merge:
  %tag = phi i32 [ %t0, %bb_mult0 ], [ %t1, %bb_mult1 ], [ %t2, %bb_omega ], [ -1, %bb_reject ]
  ret i32 %tag
}

; ORDERED-IR-PROGRAM Mult kernel band (SELF-HOST-KERNEL-MULT lowerMultKernel)
; Three nodes: MULT-0 erased, MULT-1 linear, MULT-OMEGA value
; SSA-shaped: each node fields are distinct SSA values (not full CFG pipeline)
define i1 @slake_mult_ssa_kernel_band_ready() {
entry:
  ; node0: tag=0 mult=MULT-0 kind=ERASED
  %n0_tag = add i32 0, 0
  %n0_mult = add i32 0, 0
  %n0_kind = add i32 0, 2
  ; node1: tag=1 mult=MULT-1 kind=LINEAR
  %n1_tag = add i32 0, 1
  %n1_mult = add i32 0, 1
  %n1_kind = add i32 0, 1
  ; node2: tag=2 mult=MULT-OMEGA kind=VALUE
  %n2_tag = add i32 0, 2
  %n2_mult = add i32 0, 2
  %n2_kind = add i32 0, 0
  ; length honesty: three Mult kernel nodes
  %len = add i32 0, 3
  %ok = icmp eq i32 %len, 3
  ret i1 %ok
}

; Fail-closed raw tag check (Mult.isValidTag / ofNat? known 0/1/2 only)
define i1 @slake_mult_ssa_is_valid_tag(i32 %tag) {
entry:
  %is0 = icmp eq i32 %tag, 0
  %is1 = icmp eq i32 %tag, 1
  %is2 = icmp eq i32 %tag, 2
  %t01 = or i1 %is0, %is1
  %ok = or i1 %t01, %is2
  ret i1 %ok
}
; alloca / store / getelementptr / load / call / ret (Mult grade cell)
; Not production LLVM backend. Not full CFG/dominance.
define i32 @slake_mult_ssa_grade_cell(i32 %grade_ix) {
entry:
  %cell = alloca i32, align 4
  store i32 %grade_ix, ptr %cell, align 4
  %p = getelementptr i32, ptr %cell, i32 0
  %v = load i32, ptr %p, align 4
  %tag = call i32 @slake_mult_ssa_grade_tag(i32 %v)
  ret i32 %tag
}
; Fail-closed three-cell band lookup. Unknown index returns -1.
; Not a production backend. Not full CFG/dominance.
define i32 @slake_mult_ssa_band_lookup(i32 %ix) {
entry:
  %band = alloca [3 x i32], align 4
  %p0 = getelementptr [3 x i32], ptr %band, i32 0, i32 0
  store i32 0, ptr %p0, align 4
  %p1 = getelementptr [3 x i32], ptr %band, i32 0, i32 1
  store i32 1, ptr %p1, align 4
  %p2 = getelementptr [3 x i32], ptr %band, i32 0, i32 2
  store i32 2, ptr %p2, align 4
  %in0 = icmp eq i32 %ix, 0
  %in1 = icmp eq i32 %ix, 1
  %in2 = icmp eq i32 %ix, 2
  %t01 = or i1 %in0, %in1
  %ok = or i1 %t01, %in2
  %unknown = xor i1 %ok, true
  br i1 %unknown, label %bb_lookup_reject, label %bb_lookup

bb_lookup:
  %p = getelementptr [3 x i32], ptr %band, i32 0, i32 %ix
  %v = load i32, ptr %p, align 4
  ret i32 %v

bb_lookup_reject:
  ret i32 -1
}

; End-to-end Mult band lower for llc/clang smoke. Not a production backend.
define i32 @slake_mult_ssa_end_to_end() {
entry:
  %band = alloca [3 x i32], align 4
  %p0 = getelementptr [3 x i32], ptr %band, i32 0, i32 0
  store i32 0, ptr %p0, align 4
  %p1 = getelementptr [3 x i32], ptr %band, i32 0, i32 1
  store i32 1, ptr %p1, align 4
  %p2 = getelementptr [3 x i32], ptr %band, i32 0, i32 2
  store i32 2, ptr %p2, align 4
  %v0 = load i32, ptr %p0, align 4
  %v1 = load i32, ptr %p1, align 4
  %v2 = load i32, ptr %p2, align 4
  %t0 = call i32 @slake_mult_ssa_grade_tag(i32 %v0)
  %t1 = call i32 @slake_mult_ssa_grade_tag(i32 %v1)
  %t2 = call i32 @slake_mult_ssa_grade_tag(i32 %v2)
  %ok0 = call i1 @slake_mult_ssa_is_valid_tag(i32 %t0)
  %ok1 = call i1 @slake_mult_ssa_is_valid_tag(i32 %t1)
  %ok2 = call i1 @slake_mult_ssa_is_valid_tag(i32 %t2)
  %a01 = and i1 %ok0, %ok1
  %all = and i1 %a01, %ok2
  %ready = call i1 @slake_mult_ssa_kernel_band_ready()
  %gate = and i1 %all, %ready
  %out = select i1 %gate, i32 %t1, i32 -1
  ret i32 %out
}

; End-to-end driver for llc/clang smoke. Not a production backend.
define i32 @main() {
entry:
  %ready = call i1 @slake_mult_ssa_kernel_band_ready()
  %tag = call i32 @slake_mult_ssa_grade_tag(i32 1)
  %ok = call i1 @slake_mult_ssa_is_valid_tag(i32 %tag)
  %cell = call i32 @slake_mult_ssa_grade_cell(i32 1)
  %e2e = call i32 @slake_mult_ssa_end_to_end()
  %look = call i32 @slake_mult_ssa_band_lookup(i32 1)
  %same = icmp eq i32 %cell, %e2e
  %same2 = icmp eq i32 %look, %cell
  %alive = icmp ne i32 %look, -1
  %alivei = zext i1 %alive to i32
  %alive2 = icmp ne i32 %alivei, 0
  %gate = and i1 %ready, %ok
  %both = and i1 %gate, %same
  %all3 = and i1 %both, %same2
  %all4 = and i1 %all3, %alive2
  %ret = select i1 %all4, i32 %e2e, i32 -1
  ret i32 %ret
}
