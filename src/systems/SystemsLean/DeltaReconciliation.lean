/-
  SYSTEMS_LEAN_HOST partial -- delta reconciliation harness form.
  Cite (path plus clause only, not a second encoding):
  /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.4-3.6
  /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 6.3
  /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 4.2
  /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 4.2 item 6
  /home/hunter/Projects/surmount/specs/0004_SSSSS.md Clause 4.8
  Living dest C is the Lean symbolic-rules output already produced.
  Dest stepFn threads remaining fuel into checkCmdN. Dest execGo
  is the remaining-fuel walk. This module does not run lake, does
  not mill, and does not write dest C. The Nix harness decompiles
  that Lean-rules output and
  each named reference compiler output of the same dest C. Deltas
  are labeled. Byte identity of emit is not claimed. A missing
  compiler is not-sampled, not identity.
  Occupancy stays 49. slakeOwnsPackageTypecheck stays false.
  FullHost stays false. systemsLeanReadyForUse stays false.
  This module does not mill. Not mill 70. Zero sorry.
  UNIT_SURFACE host surface.
  Module: SystemsLean.DeltaReconciliation
  ASCII only. not freestanding C. Not product self-host complete.
  RUNTIME-FS.
-/

namespace SystemsLean.DeltaReconciliation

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

/-- Living Lean symbolic emit dest C. Lean-rules output. -/
def destEmitC : String := "src/systems/emit/slake_freestanding.c"

/-- Living product-out dest C. -/
def destOutC : String := "out/freestanding-c/slake_freestanding.c"

/-- Living Lean symbolic emit dest header. -/
def destEmitH : String := "src/systems/emit/slake_freestanding.h"

/-- Living product-out dest header. -/
def destOutH : String := "out/freestanding-c/slake_freestanding.h"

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

/-- Named reference compilers. CompCertTSO is in the spec set.
    This harness does not sample CompCertTSO. -/
inductive ReferenceCompiler where
  | ccomp
  | gcc
  | clangLlvm
  | cc
  | compCertTso

/-- Label used in harness stdout. -/
def compilerLabel : ReferenceCompiler -> String
  | .ccomp => "ccomp"
  | .gcc => "gcc"
  | .clangLlvm => "clang/LLVM"
  | .cc => "cc"
  | .compCertTso => "CompCertTSO"

/-- File basename for a compiler object. -/
def compilerFile : ReferenceCompiler -> String
  | .ccomp => "ccomp"
  | .gcc => "gcc"
  | .clangLlvm => "clang"
  | .cc => "cc"
  | .compCertTso => "compcerttso"

/-- Clause 4.8 pair: Lean-rules dump versus one compiler dump. -/
def pairLeanVs (c : ReferenceCompiler) : String :=
  "lean-symbolic-emit-vs-" ++ compilerFile c

/-- Reconciliation side: Lean-rules output, dest-out, or a compiler. -/
inductive ReconcileSide where
  | leanSymbolicEmit
  | destOut
  | reference : ReferenceCompiler -> ReconcileSide

/-- Label used in DECOMPILE and DELTA lines. -/
def sideLabel : ReconcileSide -> String
  | .leanSymbolicEmit => leanSymbolicEmitSide
  | .destOut => destOutSide
  | .reference c => compilerLabel c

/-- Requirement: decompile Lean-rules output and each compiler output. -/
def bothOutputsMustBeDecompiled : Bool := true

/-- GNU objdump decompile. -/
def decompileToolObjdump : String := "objdump"

/-- LLVM objdump decompile. -/
def decompileToolLlvmObjdump : String := "llvm-objdump"

/-- CompCert assembly dump when ccomp is present. -/
def decompileToolCcompS : String := "ccomp -S"

/-- Absent compiler or failed compile. Not byte identity. -/
def notSampledStatus : String := "not-sampled"

/-- Measured identical bytes this run. -/
def bytesMatchStatus : String := "bytes-match"

/-- Measured different bytes this run. -/
def bytesDifferStatus : String := "bytes-differ"

/-- Labeled delta row. -/
structure DeltaLabel where
  compiler : String
  object : String
  sectionName : String
  function : String
  status : String

/-- Not-sampled row constructor. -/
def notSampled (compiler : String) (reason : String) : DeltaLabel :=
  {
    compiler := compiler
    object := ""
    sectionName := ""
    function := ""
    status := notSampledStatus ++ ":" ++ reason
  }

/-- Lean-rules versus compiler row. -/
def leanVsCompiler
    (c : ReferenceCompiler) (object sectionName function status : String) :
    DeltaLabel :=
  {
    compiler := compilerLabel c
    object := object
    sectionName := sectionName
    function := function
    status := status
  }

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

/-- not-sampled is not bytes-match. -/
def notSampledEqualsBytesMatch : Bool := false

theorem not_sampled_is_not_identity :
    notSampledEqualsBytesMatch = false := rfl

/-- Spec 0004 major compiler labels. Set is not closed. -/
def specMajorCompilerLabels : List String :=
  ["ccomp", "CompCertTSO", "gcc", "clang/LLVM", "cc"]

/-- Major compiler set is not closed. -/
def majorCompilerSetClosed : Bool := false

/-- Quirk list is not specified yet. -/
def quirkListSpecified : Bool := false

/-- Weight formula is not specified yet. -/
def weightFormulaSpecified : Bool := false

/-- Spec 0004 does not name the decompiler tool. -/
def decompilerToolNamedBySpec : Bool := false

/-- GNU objdump is not a spec-named decompiler. -/
def objdumpIsSpecNamedDecompiler : Bool := false

/-- llvm-objdump is not a spec-named decompiler. -/
def llvmObjdumpIsSpecNamedDecompiler : Bool := false

/-- A $CC dest-C object is not Lean-emitted bytes. -/
def destCCompilerObjectIsLeanEmittedIdentity : Bool := false

/-- Clang dest-C object match is not Lean-emitted identity. -/
def clangDestCMatchIsLeanEmittedIdentity : Bool := false

/-- cc dest-C object match is not Lean-emitted identity. -/
def ccDestCMatchIsLeanEmittedIdentity : Bool := false

/-- Source C match is not object-byte identity. -/
def sourceCMatchClaimsObjectIdentity : Bool := false

/-- Dest-out function-dump match is not whole-object identity. -/
def destOutFunctionDumpMatchIsObjectIdentity : Bool := false

/-- Vehicle that compiles dest C so the object can be decompiled. -/
def leanRulesObjectCompileVehicle : String := "$CC"

/-- That vehicle object is not Lean-emitted bytes. -/
def leanRulesObjectIsLeanEmittedBytes : Bool := false

/-- BYTE_IDENTITY stays unclaimed when dest-C objects match. -/
def byteIdentityClaimedWhenDestCObjectsMatch : Bool := false

/-- A delta is not accepted as a rule without a Lean proof. -/
def deltaAcceptedAsRuleWithoutProof : Bool := false

/-- Neural ranking does not replace the Lean proof. -/
def neuralStepReplacesProof : Bool := false

/-- Security alone is not the only permitted objective. -/
def securityAloneOnlyPermittedObjective : Bool := false

/-- Performance alone is not the only permitted objective. -/
def performanceAloneOnlyPermittedObjective : Bool := false

/-- An objective of both is allowed. -/
def objectiveOfBothAllowed : Bool := true

/-- An objective of either security or performance is allowed. -/
def objectiveOfEitherAllowed : Bool := true

/-- Improvement is not claimed finished. -/
def improvementClaimedFinished : Bool := false

/-- Exactly one reference compiler is not claimed. -/
def exactlyOneReferenceCompilerClaimed : Bool := false

/-- This harness samples ccomp when the compiler is present. -/
def thisHarnessSamplesCcompWhenPresent : Bool := true

/-- This harness does not sample CompCertTSO. -/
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

/-- Cite spec0002Clause42Item6. Being a Spec 0004 major compiler
    is not that item. gcc does not satisfy it. -/
def gccSatisfies0002Clause42Item6 : Bool := false

/-- Cite spec0002Clause42Item6. clang/LLVM does not satisfy it. -/
def clangSatisfies0002Clause42Item6 : Bool := false

/-- Cite spec0002Clause42Item6. cc does not satisfy it. -/
def ccSatisfies0002Clause42Item6 : Bool := false

/-- Cite spec0002Clause42Item6. CompCertTSO does not satisfy it. -/
def compCertTsoSatisfies0002Clause42Item6 : Bool := false

/-- Dest C functions used as decompile grain. Names are the gcc
    function-grain rows this harness dumped as bytes-differ.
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

/-- Function-grain remaining delta constructor. -/
def destFnRemaining
    (c : ReferenceCompiler) (fn status : String) : DeltaLabel :=
  leanVsCompiler c
    ("lean-symbolic-emit.o-vs-" ++ compilerFile c ++ ".o")
    ".text" fn status

/-- Dest-out remaining row constructor. -/
def destOutRemaining (status : String) : DeltaLabel :=
  {
    compiler := "dest-out"
    object := "lean-symbolic-emit.o-vs-dest-out.o"
    sectionName := ".text"
    function := ""
    status := status
  }

/-- gcc function-grain remaining rows for every dest grain name. -/
def gccFnRemainingDeltas : List DeltaLabel :=
  destFunctionGrain.map (fun fn => destFnRemaining .gcc fn "remaining:gcc-fn-pursued")

/-- Remaining Spec 0004 labeled deltas. Not a this-run object measurement. -/
def remainingLabeledDeltas : List DeltaLabel :=
  [ leanVsCompiler .gcc
      "lean-symbolic-emit.o-vs-gcc.o" ".text" ""
      "remaining:gcc-text-pursued" ] ++
  gccFnRemainingDeltas ++
  [ leanVsCompiler .clangLlvm
      "lean-symbolic-emit.o-vs-clang.o" ".text" ""
      "remaining:clang-dest-C-not-lean-emitted"
  , leanVsCompiler .cc
      "lean-symbolic-emit.o-vs-cc.o" ".text" ""
      "remaining:cc-dest-C-not-lean-emitted"
  , notSampled "ccomp" "host-path-absent"
  , notSampled "ccomp" "store-unrealized"
  , notSampled "CompCertTSO" "host-path-absent"
  , notSampled "CompCertTSO" "store-unrealized"
  , notSampled "CompCertTSO" "not-sampled-by-this-harness"
  , destOutRemaining "remaining:dest-out-whole-object-not-byte-identity"
  , destOutRemaining "remaining:dest-out-fn-dump-match-not-object-identity"
  , { compiler := "unspecified"
      object := ""
      sectionName := ""
      function := ""
      status := "not-sampled:weight-formula-unspecified" }
  , { compiler := "unspecified"
      object := ""
      sectionName := ""
      function := ""
      status := "not-sampled:decompiler-name-unspecified" }
  , { compiler := "unspecified"
      object := ""
      sectionName := ""
      function := ""
      status := "not-sampled:quirk-list-unspecified" }
  , { compiler := "unspecified"
      object := ""
      sectionName := ""
      function := ""
      status := "not-sampled:exactly-one-reference-compiler" }
  , leanVsCompiler .gcc
      "lean-symbolic-emit.o-vs-gcc.o" "" ""
      "remaining:gcc-not-0002-4.2-item-6"
  , leanVsCompiler .clangLlvm
      "lean-symbolic-emit.o-vs-clang.o" "" ""
      "remaining:clang-not-0002-4.2-item-6"
  , leanVsCompiler .cc
      "lean-symbolic-emit.o-vs-cc.o" "" ""
      "remaining:cc-not-0002-4.2-item-6"
  , leanVsCompiler .compCertTso
      "lean-symbolic-emit.o-vs-compcerttso.o" "" ""
      "remaining:CompCertTSO-not-0002-4.2-item-6"
  ]

theorem major_compiler_set_not_closed :
    majorCompilerSetClosed = false := rfl

theorem quirk_list_not_specified :
    quirkListSpecified = false := rfl

theorem weight_formula_not_specified :
    weightFormulaSpecified = false := rfl

theorem decompiler_tool_not_named_by_spec :
    decompilerToolNamedBySpec = false := rfl

theorem objdump_is_not_spec_named_decompiler :
    objdumpIsSpecNamedDecompiler = false := rfl

theorem llvm_objdump_is_not_spec_named_decompiler :
    llvmObjdumpIsSpecNamedDecompiler = false := rfl

theorem dest_c_object_is_not_lean_emitted :
    destCCompilerObjectIsLeanEmittedIdentity = false := rfl

theorem clang_dest_c_match_is_not_lean_emitted :
    clangDestCMatchIsLeanEmittedIdentity = false := rfl

theorem cc_dest_c_match_is_not_lean_emitted :
    ccDestCMatchIsLeanEmittedIdentity = false := rfl

theorem source_c_match_is_not_object_identity :
    sourceCMatchClaimsObjectIdentity = false := rfl

theorem dest_out_fn_dump_match_is_not_object_identity :
    destOutFunctionDumpMatchIsObjectIdentity = false := rfl

theorem dest_out_shared_compile_basename :
    destOutSharedCompileBasename = "slake_freestanding.c" := rfl

theorem dest_out_stt_file_basename_mismatch_closed :
    destOutSttFileBasenameMismatch = false := rfl

theorem lean_rules_object_is_not_lean_emitted_bytes :
    leanRulesObjectIsLeanEmittedBytes = false := rfl

theorem byte_identity_unclaimed_when_dest_c_match :
    byteIdentityClaimedWhenDestCObjectsMatch = false := rfl

theorem delta_not_accepted_as_rule_without_proof :
    deltaAcceptedAsRuleWithoutProof = false := rfl

theorem neural_step_does_not_replace_proof :
    neuralStepReplacesProof = false := rfl

theorem security_alone_not_only_objective :
    securityAloneOnlyPermittedObjective = false := rfl

theorem performance_alone_not_only_objective :
    performanceAloneOnlyPermittedObjective = false := rfl

theorem objective_of_both_allowed :
    objectiveOfBothAllowed = true := rfl

theorem objective_of_either_allowed :
    objectiveOfEitherAllowed = true := rfl

theorem improvement_not_claimed_finished :
    improvementClaimedFinished = false := rfl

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

theorem pair_lean_vs_gcc :
    pairLeanVs .gcc = "lean-symbolic-emit-vs-gcc" := rfl

theorem pair_lean_vs_clang :
    pairLeanVs .clangLlvm = "lean-symbolic-emit-vs-clang" := rfl

theorem pair_lean_vs_cc :
    pairLeanVs .cc = "lean-symbolic-emit-vs-cc" := rfl

theorem pair_lean_vs_ccomp :
    pairLeanVs .ccomp = "lean-symbolic-emit-vs-ccomp" := rfl

theorem pair_lean_vs_compcerttso :
    pairLeanVs .compCertTso = "lean-symbolic-emit-vs-compcerttso" := rfl

theorem compiler_label_compcerttso :
    compilerLabel .compCertTso = "CompCertTSO" := rfl

-- List.length is HAdd.hAdd. 64 cons cells need recDepth room.
set_option maxRecDepth 16384
set_option maxHeartbeats 800000

theorem dest_function_grain_length :
    destFunctionGrain.length = 64 := rfl

theorem gcc_fn_remaining_length :
    gccFnRemainingDeltas.length = 64 := rfl

theorem remaining_labeled_deltas_length :
    remainingLabeledDeltas.length = 82 := rfl

theorem gcc_fn_remaining_head :
    (gccFnRemainingDeltas.head?).map (fun d => d.function) =
      some "slake_from_lean_alloc" := rfl

theorem gcc_fn_remaining_last :
    (gccFnRemainingDeltas.getLast?).map (fun d => d.function) =
      some "slake_qtt_heap_leaf" := rfl

theorem dest_function_grain_has_walk_heap_owner :
    destFunctionGrain.contains "slake_qtt_walk_heap_owner" = true := rfl

end SystemsLean.DeltaReconciliation
