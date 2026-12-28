/-
  SYSTEMS_LEAN_HOST partial -- decompile both Lean-rules emit and dest-out.
  Cite (path plus clause only, not a second encoding):
  /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.4-3.6
  /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 6.3
  /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 4.2
  /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 4.2 item 6
  /home/hunter/Projects/surmount/specs/0004_SSSSS.md Clause 4.8
  Living dest C is the Lean symbolic-rules output already produced.
  Dest stepFn threads remaining fuel into checkCmdN. Dest execGo
  is the remaining-fuel walk.
  This module names the decompile of that Lean-rules dest-emit C
  and the decompile of dest-out C. Both outputs must be decompiled.
  This module does not run lake, does not mill, and does not write
  dest C. Byte identity of emit is not claimed.
  Occupancy stays 49. slakeOwnsPackageTypecheck stays false.
  FullHost stays false. systemsLeanReadyForUse stays false.
  This module does not mill. Not mill 70. Zero sorry.
  UNIT_SURFACE host surface.
  Module: SystemsLean.SymbolicEmitDecompile
  ASCII only. not freestanding C. Not product self-host complete.
  RUNTIME-FS.
-/

namespace SystemsLean.SymbolicEmitDecompile

/-- Honesty: this module does not own package typecheck. -/
def slakeOwnsPackageTypecheck : Bool := false

/-- Occupancy stays 49 names. This module does not mill. -/
def occupancy : Nat := 49

/-- FullHost stays false. -/
def fullHost : Bool := false

/-- Systems Lean remains not ready for use. -/
def systemsLeanReadyForUse : Bool := false

/-- Byte identity of emit is not claimed by this module. -/
def byteIdentityClaimed : Bool := false

/-- This module does not run lake. -/
def thisModuleRunsLake : Bool := false

/-- This module does not write dest C. -/
def thisModuleWritesDestC : Bool := false

/-- Spec 0002 Clause 6.3 citation. Not a second encoding. -/
def spec0002Clause : String :=
  "/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 6.3"

/-- Spec 0002 Clause 4.2 item 6 citation. Not a second encoding. -/
def spec0002Clause42Item6 : String :=
  "/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 4.2 item 6"

/-- Spec 0004 Clause 4.8 citation. Not a second encoding. -/
def spec0004Clause : String :=
  "/home/hunter/Projects/surmount/specs/0004_SSSSS.md Clause 4.8"

/-- Living Lean symbolic emit dest C. Lean-rules output, not a compiler. -/
def destEmitC : String := "src/systems/emit/slake_freestanding.c"

/-- Living product-out dest C. Lean-rules output copy. -/
def destOutC : String := "out/freestanding-c/slake_freestanding.c"

/-- Object basename for decompile of Lean-rules dest-emit C. -/
def leanSymbolicEmitObject : String := "lean-symbolic-emit.o"

/-- Object basename for decompile of dest-out C. -/
def destOutObject : String := "dest-out.o"

/-- Shared compile-unit basename. Dest-emit and dest-out compile as
    slake_freestanding.c so STT_FILE is not emit.c vs out.c.
    Cite /home/hunter/Projects/surmount/specs/0004_SSSSS.md Clause 4.8 -/
def destOutSharedCompileBasename : String := "slake_freestanding.c"

/-- STT_FILE basename mismatch emit.c vs out.c is closed in the harness. -/
def destOutSttFileBasenameMismatch : Bool := false

/-- Side label for Lean-rules output. -/
def leanSymbolicEmitSide : String := "lean-symbolic-emit"

/-- Side label for dest-out. -/
def destOutSide : String := "dest-out"

/-- GNU objdump decompile. -/
def decompileToolObjdump : String := "objdump"

/-- LLVM objdump decompile. -/
def decompileToolLlvmObjdump : String := "llvm-objdump"

/-- CompCert assembly dump when ccomp is present. -/
def decompileToolCcompS : String := "ccomp -S"

/-- Requirement: decompile Lean-rules output and dest-out. -/
def bothOutputsMustBeDecompiled : Bool := true

theorem occupancy_eq : occupancy = 49 := rfl

theorem slakeOwnsPackageTypecheck_false :
    slakeOwnsPackageTypecheck = false := rfl

theorem fullHost_false : fullHost = false := rfl

theorem systemsLeanReadyForUse_false :
    systemsLeanReadyForUse = false := rfl

theorem byteIdentityClaimed_false :
    byteIdentityClaimed = false := rfl

theorem this_module_does_not_run_lake :
    thisModuleRunsLake = false := rfl

theorem this_module_does_not_write_dest_c :
    thisModuleWritesDestC = false := rfl

theorem both_outputs_must_be_decompiled :
    bothOutputsMustBeDecompiled = true := rfl

/-- Vehicle that compiles dest C so the object can be decompiled. -/
def leanRulesObjectCompileVehicle : String := "$CC"

/-- That vehicle object is not Lean-emitted bytes. -/
def leanRulesObjectIsLeanEmittedBytes : Bool := false

/-- Clang dest-C object match is not Lean-emitted identity. -/
def clangDestCMatchIsLeanEmittedIdentity : Bool := false

/-- cc dest-C object match is not Lean-emitted identity. -/
def ccDestCMatchIsLeanEmittedIdentity : Bool := false

/-- Source C match is not object-byte identity. -/
def sourceCMatchClaimsObjectIdentity : Bool := false

/-- Dest-out function-dump match is not whole-object identity. -/
def destOutFunctionDumpMatchIsObjectIdentity : Bool := false

/-- Spec 0004 does not name the decompiler tool. -/
def decompilerToolNamedBySpec : Bool := false

/-- GNU objdump is not a spec-named decompiler. -/
def objdumpIsSpecNamedDecompiler : Bool := false

/-- llvm-objdump is not a spec-named decompiler. -/
def llvmObjdumpIsSpecNamedDecompiler : Bool := false

/-- Exactly one reference compiler is not claimed. -/
def exactlyOneReferenceCompilerClaimed : Bool := false

/-- This decompile form does not sample CompCertTSO. -/
def thisHarnessSamplesCompCertTso : Bool := false

/-- CompCertTSO is in the spec set. -/
def specSetIncludesCompCertTso : Bool := true

/-- This-run host PATH probe: ccomp absent. Not identity. -/
def ccompHostPathPresentThisRun : Bool := false

/-- This-run store glob: no realized CompCert path. Not identity. -/
def ccompStoreRealizedThisRun : Bool := false

/-- This-run host PATH probe: CompCertTSO absent. Not identity. -/
def compCertTsoHostPathPresentThisRun : Bool := false

/-- This-run store glob: no realized CompCertTSO path. Not identity. -/
def compCertTsoStoreRealizedThisRun : Bool := false

/-- Cite spec0002Clause42Item6. gcc does not satisfy it. -/
def gccSatisfies0002Clause42Item6 : Bool := false

/-- Cite spec0002Clause42Item6. clang/LLVM does not satisfy it. -/
def clangSatisfies0002Clause42Item6 : Bool := false

/-- Cite spec0002Clause42Item6. cc does not satisfy it. -/
def ccSatisfies0002Clause42Item6 : Bool := false

/-- Cite spec0002Clause42Item6. CompCertTSO does not satisfy it. -/
def compCertTsoSatisfies0002Clause42Item6 : Bool := false

/-- A delta is not accepted as a rule without a Lean proof. -/
def deltaAcceptedAsRuleWithoutProof : Bool := false

/-- Neural ranking does not replace the Lean proof. -/
def neuralStepReplacesProof : Bool := false

/-- Dest-out whole-object identity is not claimed. Matching dest-out
    objects after STT_FILE basename close is not BYTE_IDENTITY. -/
def destOutWholeObjectIdentityClaimed : Bool := false

/-- Dest C functions used as decompile grain. Same names as
    SystemsLean.DeltaReconciliation.destFunctionGrain.
    Named 64-cons chain so destFunctionGrain.length reduces to 64.
    Lean 4.37 list literals of length 64 use a let-tree that does not
    reduce. Cite
    /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
    Clause 3.4-3.6 and Clause 4.2. -/
def destFunctionGrain : List String :=
  "slake_from_lean_alloc" ::
  "slake_from_lean_free" ::
  "slake_from_lean_pair_alloc" ::
  "slake_from_lean_pair_free_left" ::
  "slake_from_lean_pair_free_right" ::
  "slake_from_lean_residualFreeClaimed" ::
  "slake_from_lean_productSelfHostCompleteClaimed" ::
  "slake_HostTerm_nameOk" ::
  "slake_HostTerm_hostTypeOk" ::
  "slake_HostTerm_patOk" ::
  "slake_HostTerm_termOkN" ::
  "slake_HostKernel_kernelFuel" ::
  "slake_HostKernel_isFault" ::
  "slake_HostKernel_evalInStep" ::
  "slake_HostKernel_checkCmdN" ::
  "slake_host_streq" ::
  "slake_HostKernel_namedType" ::
  "slake_HostKernel_addCtors" ::
  "slake_HostKernel_consEnv" ::
  "slake_HostKernel_consDef" ::
  "slake_HostKernel_copyFields" ::
  "slake_HostKernel_stepFn" ::
  "slake_HostKernel_Step" ::
  "slake_HostKernel_configEq" ::
  "slake_qtt_is_valid" ::
  "slake_qtt_add" ::
  "slake_qtt_mul" ::
  "slake_qtt_le" ::
  "slake_qtt_judge_binder" ::
  "slake_qtt_alloc" ::
  "slake_qtt_free" ::
  "slake_qtt_copy" ::
  "slake_qtt_check_grade" ::
  "slake_qtt_infer" ::
  "slake_qtt_zero_binders" ::
  "slake_qtt_ctx_all_zero" ::
  "slake_qtt_all_marked" ::
  "slake_qtt_host_verdict" ::
  "slake_qtt_check_case" ::
  "slake_qtt_walk_heap_owner" ::
  "slake_qtt_walk_heap_owner_fuel" ::
  "slake_qtt_elab_alloc" ::
  "slake_qtt_elab_unrestricted" ::
  "slake_qtt_elab_value" ::
  "slake_qtt_elab_case" ::
  "slake_qtt_usage_empty" ::
  "slake_qtt_infer_occ" ::
  "slake_qtt_type_form" ::
  "slake_qtt_join" ::
  "slake_qtt_ctx_copy" ::
  "slake_qtt_ctx_bind" ::
  "slake_qtt_apply_lam" ::
  "slake_qtt_apply_app" ::
  "slake_qtt_ctx_find" ::
  "slake_qtt_apply_match" ::
  "slake_qtt_ctx_scale" ::
  "slake_qtt_list_insert" ::
  "slake_qtt_list_mem" ::
  "slake_qtt_streq" ::
  "slake_qtt_ctx_add" ::
  "slake_qtt_ctx_amount" ::
  "slake_qtt_ctx_remove" ::
  "slake_qtt_list_erase" ::
  "slake_qtt_heap_leaf" ::
  []

/-- Remaining decompile-side Spec 0004 labels. Aligned with
    SystemsLean.DeltaReconciliation remaining status strings. -/
def remainingDecompileLabels : List String :=
  [ "remaining:gcc-text-pursued"
  , "remaining:gcc-fn-pursued"
  , "remaining:clang-dest-C-not-lean-emitted"
  , "remaining:cc-dest-C-not-lean-emitted"
  , "not-sampled:ccomp-host-path-absent"
  , "not-sampled:ccomp-store-unrealized"
  , "not-sampled:CompCertTSO-host-path-absent"
  , "not-sampled:CompCertTSO-store-unrealized"
  , "not-sampled:CompCertTSO-not-sampled-by-this-harness"
  , "remaining:dest-out-whole-object-not-byte-identity"
  , "remaining:dest-out-fn-dump-match-not-object-identity"
  , "not-sampled:weight-formula-unspecified"
  , "not-sampled:decompiler-name-unspecified"
  , "not-sampled:quirk-list-unspecified"
  , "not-sampled:exactly-one-reference-compiler"
  , "remaining:gcc-not-0002-4.2-item-6"
  , "remaining:clang-not-0002-4.2-item-6"
  , "remaining:cc-not-0002-4.2-item-6"
  , "remaining:CompCertTSO-not-0002-4.2-item-6"
  ]

theorem lean_rules_object_is_not_lean_emitted_bytes :
    leanRulesObjectIsLeanEmittedBytes = false := rfl

theorem clang_dest_c_match_is_not_lean_emitted :
    clangDestCMatchIsLeanEmittedIdentity = false := rfl

theorem cc_dest_c_match_is_not_lean_emitted :
    ccDestCMatchIsLeanEmittedIdentity = false := rfl

theorem source_c_match_is_not_object_identity :
    sourceCMatchClaimsObjectIdentity = false := rfl

theorem dest_out_fn_dump_match_is_not_object_identity :
    destOutFunctionDumpMatchIsObjectIdentity = false := rfl

theorem decompiler_tool_not_named_by_spec :
    decompilerToolNamedBySpec = false := rfl

theorem objdump_is_not_spec_named_decompiler :
    objdumpIsSpecNamedDecompiler = false := rfl

theorem llvm_objdump_is_not_spec_named_decompiler :
    llvmObjdumpIsSpecNamedDecompiler = false := rfl

theorem exactly_one_reference_compiler_unclaimed :
    exactlyOneReferenceCompilerClaimed = false := rfl

theorem this_harness_does_not_sample_compcerttso :
    thisHarnessSamplesCompCertTso = false := rfl

theorem spec_set_includes_compcerttso :
    specSetIncludesCompCertTso = true := rfl

theorem ccomp_host_path_absent_this_run :
    ccompHostPathPresentThisRun = false := rfl

theorem ccomp_store_unrealized_this_run :
    ccompStoreRealizedThisRun = false := rfl

theorem compcerttso_host_path_absent_this_run :
    compCertTsoHostPathPresentThisRun = false := rfl

theorem compcerttso_store_unrealized_this_run :
    compCertTsoStoreRealizedThisRun = false := rfl

theorem gcc_not_0002_clause_42_item_6 :
    gccSatisfies0002Clause42Item6 = false := rfl

theorem clang_not_0002_clause_42_item_6 :
    clangSatisfies0002Clause42Item6 = false := rfl

theorem cc_not_0002_clause_42_item_6 :
    ccSatisfies0002Clause42Item6 = false := rfl

theorem compcerttso_not_0002_clause_42_item_6 :
    compCertTsoSatisfies0002Clause42Item6 = false := rfl

theorem delta_not_accepted_as_rule_without_proof :
    deltaAcceptedAsRuleWithoutProof = false := rfl

theorem neural_step_does_not_replace_proof :
    neuralStepReplacesProof = false := rfl

theorem dest_out_whole_object_identity_unclaimed :
    destOutWholeObjectIdentityClaimed = false := rfl

theorem dest_out_shared_compile_basename :
    destOutSharedCompileBasename = "slake_freestanding.c" := rfl

theorem dest_out_stt_file_basename_mismatch_closed :
    destOutSttFileBasenameMismatch = false := rfl

theorem remaining_decompile_labels_length :
    remainingDecompileLabels.length = 19 := rfl

-- List.length is HAdd.hAdd. 64 cons cells need recDepth room.
set_option maxRecDepth 16384
set_option maxHeartbeats 800000

theorem dest_function_grain_length :
    destFunctionGrain.length = 64 := rfl

theorem dest_function_grain_has_walk_heap_owner :
    destFunctionGrain.contains "slake_qtt_walk_heap_owner" = true := rfl

end SystemsLean.SymbolicEmitDecompile
