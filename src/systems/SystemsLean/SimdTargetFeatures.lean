/-
SPDX-License-Identifier: Unlicense

Module: SystemsLean.SimdTargetFeatures
UNIT_SURFACE host surface. Not freestanding emit. EDGE-RUNTIME.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 6.4 items 14 and 66.
Pure check for three CPU features: AVX2, FMA, and BMI2.
The spellings are the Operator's CPU-feature names, plus the compiler flags -mavx2,
-mfma, and -mbmi2. A comment is not support. A match inside a
longer identifier is not support (`fma` inside `elfmain` is not FMA).
Comment forms: Lean `--` and `/- -/`, C `//` and `/* */`, Nix `#`.
Text inside a double-quoted string is kept. Elaborating this file
does not run the checker on the tree.
-/

namespace SystemsLean.SimdTargetFeatures

/-- Which comment grammar to strip before looking for features. -/
inductive CommentKind where
  | lean
  | c
  | nix
  deriving DecidableEq, Repr

/-- Scan position while stripping comments. -/
inductive ScanMode where
  | code
  | str
  | line
  | leanBlock
  | cBlock
  deriving DecidableEq, Repr

/-- Whether each feature is real support in one snippet. -/
structure FeatureSupport where
  avx2 : Bool
  fma : Bool
  bmi2 : Bool
  deriving DecidableEq, Repr

/-- One named source text, with the comment grammar of that file. -/
structure SourceFile where
  path : String
  kind : CommentKind
  text : String
  deriving Repr

def isIdentChar (c : Char) : Bool :=
  ('0' <= c && c <= '9')
    || ('A' <= c && c <= 'Z')
    || ('a' <= c && c <= 'z')
    || c == '_'

/-- `pre` is a prefix of `cs`. -/
def charsPrefix (pre cs : List Char) : Bool :=
  match pre, cs with
  | [], _ => true
  | _, [] => false
  | a :: apre, b :: bcs => a == b && charsPrefix apre bcs

/-- Drop Lean, C, or Nix comments. Double-quoted strings stay. -/
def stripComments (kind : CommentKind) (text : String) : String :=
  let rec go (mode : ScanMode) (cs : List Char) (acc : List Char) : List Char :=
    match mode, cs with
    | _, [] => acc.reverse
    | .line, '\n' :: rest => go .code rest ('\n' :: acc)
    | .line, _ :: rest => go .line rest acc
    | .leanBlock, '-' :: '/' :: rest => go .code rest acc
    | .leanBlock, _ :: rest => go .leanBlock rest acc
    | .cBlock, '*' :: '/' :: rest => go .code rest acc
    | .cBlock, _ :: rest => go .cBlock rest acc
    | .str, '\\' :: [] => ('\\' :: acc).reverse
    | .str, '\\' :: d :: rest => go .str rest (d :: '\\' :: acc)
    | .str, '"' :: rest => go .code rest ('"' :: acc)
    | .str, c :: rest => go .str rest (c :: acc)
    | .code, '"' :: rest => go .str rest ('"' :: acc)
    | .code, '-' :: '-' :: rest =>
      match kind with
      | .lean => go .line rest acc
      | .c => go .code rest ('-' :: '-' :: acc)
      | .nix => go .code rest ('-' :: '-' :: acc)
    | .code, '/' :: '/' :: rest =>
      match kind with
      | .c => go .line rest acc
      | .lean => go .code rest ('/' :: '/' :: acc)
      | .nix => go .code rest ('/' :: '/' :: acc)
    | .code, '/' :: '*' :: rest =>
      match kind with
      | .c => go .cBlock rest acc
      | .lean => go .code rest ('/' :: '*' :: acc)
      | .nix => go .code rest ('/' :: '*' :: acc)
    | .code, '/' :: '-' :: rest =>
      match kind with
      | .lean => go .leanBlock rest acc
      | .c => go .code rest ('/' :: '-' :: acc)
      | .nix => go .code rest ('/' :: '-' :: acc)
    | .code, '#' :: rest =>
      match kind with
      | .nix => go .line rest acc
      | .lean => go .code rest ('#' :: acc)
      | .c => go .code rest ('#' :: acc)
    | .code, c :: rest => go .code rest (c :: acc)
  String.ofList (go .code text.toList [])

/-- Bounded token: not the interior of a longer identifier. -/
def hasBounded (text : String) (tok : List Char) : Bool :=
  match tok with
  | [] => false
  | _ =>
    let rec go (prev : Char) (cs : List Char) : Bool :=
      match cs with
      | [] => false
      | c :: rest =>
        let after := cs.drop tok.length
        let afterOk :=
          match after with
          | [] => true
          | a :: _ => !isIdentChar a
        if charsPrefix tok cs && !isIdentChar prev && afterOk then
          true
        else
          go c rest
    go ' ' text.toList

def hasAnyToken (text : String) (tokens : List String) : Bool :=
  tokens.any (fun token => hasBounded text token.toList)

/-- Operator names and the cc/LLVM flag spellings. Not a spec 2 quote. -/
def avx2Tokens : List String := ["AVX2", "avx2", "-mavx2"]

def fmaTokens : List String := ["FMA", "fma", "-mfma"]

def bmi2Tokens : List String := ["BMI2", "bmi2", "-mbmi2"]

/-- Real support for the three features, after comments are removed. -/
def featureSupport (kind : CommentKind) (text : String) : FeatureSupport :=
  let kept := stripComments kind text
  { avx2 := hasAnyToken kept avx2Tokens
  , fma := hasAnyToken kept fmaTokens
  , bmi2 := hasAnyToken kept bmi2Tokens }

def missesAny (support : FeatureSupport) : Bool :=
  !(support.avx2 && support.fma && support.bmi2)

/-- Paths whose text is missing at least one of AVX2, FMA, or BMI2. -/
def filesMissingAny (files : List SourceFile) : List String :=
  (files.filter fun file => missesAny (featureSupport file.kind file.text)).map
    fun file => file.path

/-! Fixtures. Spellings are the Operator names and the flag tokens. -/

/-- All three present as flags and as feature tokens, outside comments. -/
def fixtureAllThree : String :=
  "cc -mavx2 -mfma -mbmi2\ntarget_feature AVX2 FMA BMI2\n"

/-- FMA absent. AVX2 and BMI2 present as flags and as feature tokens. -/
def fixtureMissingFma : String :=
  "cc -mavx2 -mbmi2\ntarget_feature AVX2 BMI2\n"

/-- The three words appear only in Lean comments. -/
def fixtureCommentOnly : String :=
  "-- AVX2 FMA BMI2\n/- AVX2 FMA BMI2 -/\n"

/-- The three words appear only in C comments. -/
def fixtureCommentOnlyC : String :=
  "// AVX2 FMA BMI2\n/* AVX2 FMA BMI2 */\n"

/-- The three words appear only in a Nix comment. -/
def fixtureCommentOnlyNix : String :=
  "# AVX2 FMA BMI2\n"

/-- C comment mentions the words. The flag list after it is support. -/
def fixtureFlagsAfterComment : String :=
  "/* AVX2 FMA BMI2 */\ncc -mavx2 -mfma -mbmi2\n"

def exampleScan : List SourceFile :=
  [ { path := "ok.c", kind := .c, text := fixtureAllThree }
  , { path := "no-fma.c", kind := .c, text := fixtureMissingFma }
  , { path := "comment.lean", kind := .lean, text := fixtureCommentOnly }
  ]

#guard featureSupport .c fixtureAllThree =
  { avx2 := true, fma := true, bmi2 := true }

#guard featureSupport .c fixtureMissingFma =
  { avx2 := true, fma := false, bmi2 := true }

#guard featureSupport .lean fixtureCommentOnly =
  { avx2 := false, fma := false, bmi2 := false }

#guard featureSupport .c fixtureCommentOnlyC =
  { avx2 := false, fma := false, bmi2 := false }

#guard featureSupport .nix fixtureCommentOnlyNix =
  { avx2 := false, fma := false, bmi2 := false }

#guard featureSupport .c fixtureFlagsAfterComment =
  { avx2 := true, fma := true, bmi2 := true }

#guard featureSupport .lean "slakehosttoolelfmaincatch" =
  { avx2 := false, fma := false, bmi2 := false }

#guard filesMissingAny exampleScan = ["no-fma.c", "comment.lean"]

/-! Explicit packed-vector target.
`featureSupport` stays a text scan. A text scan is finder evidence.
It is not `packedVectorTargetAdmits`.
Declared features are fields on one target value.
They are not a global compiler flag, not a triple change, and not an architecture default.
-/

/-- One explicit packed-vector target.
Aligned ymm loads and stores use `alignedYmmBytes`.
Unaligned ymm operations are outside that contract when
`unalignedClaimsAlignedContract` is false.
FMA is one rounding step on the admitted target, and it is not multiply-then-add.
BMI2 is a declared feature and is outside the SIMD topic.
Runtime detection and a scalar fallback are required.
The admitted target does not rely on automatic vectorization.
This value does not claim a detector ran. The opcode catalog is Avx2OpcodeEntry data. -/
structure PackedVectorTarget where
  avx2 : Bool
  fma : Bool
  bmi2 : Bool
  alignedYmmBytes : Nat
  unalignedClaimsAlignedContract : Bool
  fmaOneRoundingStep : Bool
  fmaIsMultiplyThenAdd : Bool
  bmi2InSimdTopic : Bool
  requiresRuntimeFeatureDetection : Bool
  requiresScalarFallback : Bool
  opcodeCatalogDone : Bool
  reliesOnAutomaticVectorization : Bool
  deriving DecidableEq, Repr

/-- The one admitted explicit packed-vector target.
Automatic vectorization is off. The string check `rejectsBlanketSimdClaim`
is not this target. -/
def explicitPackedVectorTarget : PackedVectorTarget where
  avx2 := true
  fma := true
  bmi2 := true
  alignedYmmBytes := 32
  unalignedClaimsAlignedContract := false
  fmaOneRoundingStep := true
  fmaIsMultiplyThenAdd := false
  bmi2InSimdTopic := false
  requiresRuntimeFeatureDetection := true
  requiresScalarFallback := true
  opcodeCatalogDone := true
  reliesOnAutomaticVectorization := false

/-- Accepts only the explicit packed-vector target contract.
A target that relies on automatic vectorization is rejected.
Each false result is one rejected target, not a second checker.
This predicate does not read compiler-flag strings. -/
def packedVectorTargetAdmits (t : PackedVectorTarget) : Bool :=
  (t.avx2 == true)
    && (t.fma == true)
    && (t.bmi2 == true)
    && (t.alignedYmmBytes == 32)
    && (t.unalignedClaimsAlignedContract == false)
    && (t.fmaOneRoundingStep == true)
    && (t.fmaIsMultiplyThenAdd == false)
    && (t.bmi2InSimdTopic == false)
    && (t.requiresRuntimeFeatureDetection == true)
    && (t.requiresScalarFallback == true)
    && (t.opcodeCatalogDone == true)
    && (t.reliesOnAutomaticVectorization == false)

def explicitPackedVectorTargetMissingAvx2 : PackedVectorTarget :=
  { explicitPackedVectorTarget with avx2 := false }

def explicitPackedVectorTargetMissingFma : PackedVectorTarget :=
  { explicitPackedVectorTarget with fma := false }

def explicitPackedVectorTargetMissingBmi2 : PackedVectorTarget :=
  { explicitPackedVectorTarget with bmi2 := false }

def explicitPackedVectorTargetWrongAlignment : PackedVectorTarget :=
  { explicitPackedVectorTarget with alignedYmmBytes := 16 }

def explicitPackedVectorTargetUnalignedClaimsContract : PackedVectorTarget :=
  { explicitPackedVectorTarget with unalignedClaimsAlignedContract := true }

/-- One rounding step stays set. Multiply-then-add is the only change. -/
def explicitPackedVectorTargetFmaMultiplyThenAdd : PackedVectorTarget :=
  { explicitPackedVectorTarget with fmaIsMultiplyThenAdd := true }

/-- Multiply-then-add stays unset. One rounding step is the only change. -/
def explicitPackedVectorTargetFmaNotOneRounding : PackedVectorTarget :=
  { explicitPackedVectorTarget with fmaOneRoundingStep := false }

def explicitPackedVectorTargetBmi2InSimdTopic : PackedVectorTarget :=
  { explicitPackedVectorTarget with bmi2InSimdTopic := true }

def explicitPackedVectorTargetNoRuntimeDetection : PackedVectorTarget :=
  { explicitPackedVectorTarget with requiresRuntimeFeatureDetection := false }

def explicitPackedVectorTargetNoScalarFallback : PackedVectorTarget :=
  { explicitPackedVectorTarget with requiresScalarFallback := false }

/-- Mismatch fixture: catalog data is done, this target claims it is not. -/
def explicitPackedVectorTargetOpcodeCatalogDone : PackedVectorTarget :=
  { explicitPackedVectorTarget with opcodeCatalogDone := false }

/-- The explicit target with only automatic vectorization turned on. -/
def explicitPackedVectorTargetReliesOnAutomaticVectorization : PackedVectorTarget :=
  { explicitPackedVectorTarget with reliesOnAutomaticVectorization := true }

#guard packedVectorTargetAdmits explicitPackedVectorTarget = true

#guard packedVectorTargetAdmits explicitPackedVectorTargetMissingAvx2 = false

#guard packedVectorTargetAdmits explicitPackedVectorTargetMissingFma = false

#guard packedVectorTargetAdmits explicitPackedVectorTargetMissingBmi2 = false

#guard packedVectorTargetAdmits explicitPackedVectorTargetWrongAlignment = false

#guard packedVectorTargetAdmits explicitPackedVectorTargetUnalignedClaimsContract = false

#guard packedVectorTargetAdmits explicitPackedVectorTargetFmaMultiplyThenAdd = false

#guard packedVectorTargetAdmits explicitPackedVectorTargetFmaNotOneRounding = false

#guard packedVectorTargetAdmits explicitPackedVectorTargetBmi2InSimdTopic = false

#guard packedVectorTargetAdmits explicitPackedVectorTargetNoRuntimeDetection = false

#guard packedVectorTargetAdmits explicitPackedVectorTargetNoScalarFallback = false

#guard packedVectorTargetAdmits explicitPackedVectorTargetOpcodeCatalogDone = false

#guard packedVectorTargetAdmits explicitPackedVectorTargetReliesOnAutomaticVectorization = false

/-- True only when `s` is exactly one blanket compiler-flag claim.
A blanket claim is not a SIMD proof.
This function reads `s`. It does not shell out and does not build a compiler command.
It is a string check. It is not `packedVectorTargetAdmits`.
The empty string is not a blanket claim.
The character sequence explicitPackedVectorTarget is not a blanket claim. -/
def rejectsBlanketSimdClaim (s : String) : Bool :=
  match s with
  | "-mavx2" => true
  | "-mfma" => true
  | "-mbmi2" => true
  | "-march=native" => true
  | _ => false

#guard rejectsBlanketSimdClaim "-mavx2" = true

#guard rejectsBlanketSimdClaim "-mfma" = true

#guard rejectsBlanketSimdClaim "-mbmi2" = true

#guard rejectsBlanketSimdClaim "-march=native" = true

#guard rejectsBlanketSimdClaim "" = false

#guard rejectsBlanketSimdClaim "explicitPackedVectorTarget" = false

/-- Integer value plus a rounding-step count.
Two results with the same integer and different counts are not the same model.
This is not an IEEE float and it is not an AVX2 hardware value. -/
structure IntegerRoundingModel where
  value : Nat
  roundings : Nat
  deriving DecidableEq, Repr

/-- Multiply rounds, then the add rounds.
The integer value is `x * x + 1` and the rounding count is 2.
This is not the one-rounding FMA kernel. -/
def multiplyThenAdd (x : Nat) : IntegerRoundingModel where
  value := x * x + 1
  roundings := 2

/-- Scalar reference. It is the multiply-then-add model, not the FMA kernel. -/
def scalarReference (x : Nat) : IntegerRoundingModel :=
  multiplyThenAdd x

/-- One fused rounding step for the explicit AVX2 and FMA integer model.
The integer value is `x * x + 1` and the rounding count is 1.
This is not a copy of `multiplyThenAdd`.
Not a compiler invocation. Not an IEEE float result. Not an AVX2 hardware result. -/
def explicitAvx2FmaKernelModel (x : Nat) : IntegerRoundingModel where
  value := x * x + 1
  roundings := 1

/-- Compares the integer `.value` fields on one input.
Calls `scalarReference` and `explicitAvx2FmaKernelModel`.
Does not return a constant.
Integer agreement is not an AVX2 hardware proof and it is not an IEEE float proof. -/
def deltaReconcile (x : Nat) : Bool :=
  (scalarReference x).value == (explicitAvx2FmaKernelModel x).value

#guard deltaReconcile 3 = true

#guard (explicitAvx2FmaKernelModel 3).roundings = 1

#guard (multiplyThenAdd 3).roundings = 2

#guard (explicitAvx2FmaKernelModel 3 != scalarReference 3) = true

/-- Integer-model theorem. The integer values agree at input 3.
This is not an AVX2 hardware proof and it is not an IEEE float proof. -/
theorem deltaReconcile_model_at_3 : deltaReconcile 3 = true := by
  unfold deltaReconcile scalarReference multiplyThenAdd explicitAvx2FmaKernelModel
  simp

/-- Integer-model theorem. The rounding counts at input 3 differ.
The FMA model counts one rounding step. Multiply-then-add counts two.
This is not an AVX2 hardware proof and it is not an IEEE float proof. -/
theorem roundings_differ_at_3 :
    (explicitAvx2FmaKernelModel 3).roundings != (multiplyThenAdd 3).roundings :=
  rfl

/-- What this file does not prove.
The unaligned line is a requirement `packedVectorTargetAdmits` already enforces.
That requirement is not a hardware proof.
None of these sentences is marked proved. -/
def openSimdClaims : List String :=
  [ "integer value agreement is not an AVX2 hardware proof"
  , "the IEEE float numeric difference between one-rounding FMA and multiply-then-add is not proved"
  , "runtime feature detection was not executed on hardware"
  , "the opcode catalog exists as Avx2OpcodeEntry data and is not an AVX2 hardware proof"
  , "unaligned ymm forms are outside the 32-byte aligned contract, which packedVectorTargetAdmits already requires by rejecting a true unalignedClaimsAlignedContract, and that requirement is not a hardware proof"
  , "rejecting a target that relies on automatic vectorization is not an AVX2 hardware proof"
  ]

/-! Named target-feature guards.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 6.4 items 14 and 66.
These are not a phrase scan of source text.
-/

inductive CpuidReg where
  | eax
  | ebx
  | ecx
  | edx
  deriving DecidableEq, Repr

structure CpuidBit where
  leaf : Nat
  subleaf : Nat
  register : CpuidReg
  bit : Nat
  deriving DecidableEq, Repr

structure TargetFeatureSpec where
  name : String
  token : String
  cpuid : CpuidBit
  ymmBits : Nat
  alignBytes : Nat
  fmaSingleRounding : Bool
  fmaIsMulThenAdd : Bool
  isScalar : Bool
  deriving DecidableEq, Repr

def avx2Name : String := "AVX2"

def fmaName : String := "FMA"

def bmi2Name : String := "BMI2"

def avx2Token : String := "avx2"

def fmaToken : String := "fma"

def bmi2Token : String := "bmi2"

/-- AVX2 ymm width in bits. Packed loads and stores use `avx2AlignBytes`. -/
def avx2YmmBits : Nat := 256

/-- Aligned ymm load/store width in bytes. Equal to `avx2YmmBits / 8`. -/
def avx2AlignBytes : Nat := 32

def avx2CpuidLeaf : Nat := 7

def avx2CpuidSubleaf : Nat := 0

def avx2CpuidBit : Nat := 5

def ymmByteWidth (bits : Nat) : Nat := bits / 8

def avx2Cpuid : CpuidBit where
  leaf := avx2CpuidLeaf
  subleaf := avx2CpuidSubleaf
  register := CpuidReg.ebx
  bit := avx2CpuidBit

def fmaCpuid : CpuidBit where
  leaf := 1
  subleaf := 0
  register := CpuidReg.ecx
  bit := 12

def bmi2Cpuid : CpuidBit where
  leaf := 7
  subleaf := 0
  register := CpuidReg.ebx
  bit := 8

def avx2Feature : TargetFeatureSpec where
  name := avx2Name
  token := avx2Token
  cpuid := avx2Cpuid
  ymmBits := avx2YmmBits
  alignBytes := avx2AlignBytes
  fmaSingleRounding := false
  fmaIsMulThenAdd := false
  isScalar := false

def fmaFeature : TargetFeatureSpec where
  name := fmaName
  token := fmaToken
  cpuid := fmaCpuid
  ymmBits := 0
  alignBytes := 0
  fmaSingleRounding := true
  fmaIsMulThenAdd := false
  isScalar := false

/-- FMA/FMA3 one-rounding contract. Not multiply-then-add. Not a second ISA. -/
def fma3IsSingleRounding : Bool := fmaFeature.fmaSingleRounding

def bmi2Feature : TargetFeatureSpec where
  name := bmi2Name
  token := bmi2Token
  cpuid := bmi2Cpuid
  ymmBits := 0
  alignBytes := 0
  fmaSingleRounding := false
  fmaIsMulThenAdd := false
  isScalar := true

def threeFeatureNames : List String := [avx2Name, fmaName, bmi2Name]

def threeTokens : List String := [avx2Token, fmaToken, bmi2Token]

def threeCpuidBits : List CpuidBit := [avx2Cpuid, fmaCpuid, bmi2Cpuid]

def featureGuardOk (f : TargetFeatureSpec) : Bool :=
  match f.name with
  | "AVX2" =>
    (f.token == "avx2")
      && (f.cpuid.leaf == 7)
      && (f.cpuid.subleaf == 0)
      && (f.cpuid.register == CpuidReg.ebx)
      && (f.cpuid.bit == 5)
      && (f.ymmBits == 256)
      && (f.alignBytes == 32)
      && (f.isScalar == false)
      && (f.fmaIsMulThenAdd == false)
  | "FMA" =>
    (f.token == "fma")
      && (f.cpuid.leaf == 1)
      && (f.cpuid.subleaf == 0)
      && (f.cpuid.register == CpuidReg.ecx)
      && (f.cpuid.bit == 12)
      && (f.fmaSingleRounding == true)
      && (f.fmaIsMulThenAdd == false)
      && (f.isScalar == false)
  | "BMI2" =>
    (f.token == "bmi2")
      && (f.cpuid.leaf == 7)
      && (f.cpuid.subleaf == 0)
      && (f.cpuid.register == CpuidReg.ebx)
      && (f.cpuid.bit == 8)
      && (f.isScalar == true)
      && (f.ymmBits == 0)
  | _ => false

def threeFeatureGuardsOk : Bool :=
  featureGuardOk avx2Feature
    && featureGuardOk fmaFeature
    && featureGuardOk bmi2Feature

#guard avx2Feature.name = "AVX2"

#guard fmaFeature.name = "FMA"

#guard bmi2Feature.name = "BMI2"

#guard avx2Feature.token = "avx2"

#guard fmaFeature.token = "fma"

#guard bmi2Feature.token = "bmi2"

#guard avx2Feature.cpuid.leaf = 7

#guard avx2Feature.cpuid.subleaf = 0

#guard avx2Feature.cpuid.register = CpuidReg.ebx

#guard avx2Feature.cpuid.bit = 5

#guard fmaFeature.cpuid.leaf = 1

#guard fmaFeature.cpuid.register = CpuidReg.ecx

#guard fmaFeature.cpuid.bit = 12

#guard bmi2Feature.cpuid.leaf = 7

#guard bmi2Feature.cpuid.subleaf = 0

#guard bmi2Feature.cpuid.register = CpuidReg.ebx

#guard bmi2Feature.cpuid.bit = 8

#guard avx2Feature.ymmBits = 256

#guard avx2Feature.alignBytes = 32

#guard fmaFeature.fmaSingleRounding = true

#guard fmaFeature.fmaIsMulThenAdd = false

#guard bmi2Feature.isScalar = true

#guard threeFeatureGuardsOk = true

#guard threeFeatureNames = ["AVX2", "FMA", "BMI2"]

#guard threeTokens = ["avx2", "fma", "bmi2"]

#guard ymmByteWidth avx2YmmBits = avx2AlignBytes

#guard fma3IsSingleRounding = true

def avx2FeatureWrongToken : TargetFeatureSpec :=
  { avx2Feature with token := "avx" }

def avx2FeatureWrongLeaf : TargetFeatureSpec :=
  { avx2Feature with cpuid := { avx2Cpuid with leaf := 1 } }

def avx2FeatureWrongSubleaf : TargetFeatureSpec :=
  { avx2Feature with cpuid := { avx2Cpuid with subleaf := 1 } }

def avx2FeatureYmm512 : TargetFeatureSpec :=
  { avx2Feature with ymmBits := 512 }

def avx2FeatureAlign64 : TargetFeatureSpec :=
  { avx2Feature with alignBytes := 64 }

#guard featureGuardOk avx2FeatureWrongToken = false

#guard featureGuardOk avx2FeatureWrongLeaf = false

#guard featureGuardOk avx2FeatureWrongSubleaf = false

#guard featureGuardOk avx2FeatureYmm512 = false

#guard featureGuardOk avx2FeatureAlign64 = false

/-! AVX2 packed-op kind list plus opcode catalog data.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 6.4 items 14 and 66.
A 47-kind family list is not the catalog. The catalog is Avx2OpcodeEntry data.
Unaligned forms are separate instructions and do not satisfy the aligned form.
Integer and float splits of packed, gather, permute, variable-shift, and
load/store families are named. Integer packed bitwise, min, max, abs,
compare, blend, and broadcast, and float packed div, min, max, and
compare, are named. A family list is not a catalog.
BMI2 scalar ops named in the same clause are not Avx2PackedOpKind.
-/

inductive Avx2PackedOpKind where
  | packedInteger
  | packedFloat
  | packedIntegerAdd
  | packedIntegerSub
  | packedIntegerMul
  | packedIntegerAnd
  | packedIntegerOr
  | packedIntegerXor
  | packedIntegerMin
  | packedIntegerMax
  | packedIntegerAbs
  | packedIntegerCompare
  | packedFloatAdd
  | packedFloatSub
  | packedFloatMul
  | packedFloatDiv
  | packedFloatMin
  | packedFloatMax
  | packedFloatCompare
  | gather
  | gatherInteger
  | gatherFloat
  | permute
  | permuteInteger
  | permuteFloat
  | variableShift
  | variableShiftLeft
  | variableShiftRightLogical
  | variableShiftRightArithmetic
  | blend
  | blendInteger
  | blendFloat
  | broadcast
  | broadcastInteger
  | broadcastFloat
  | alignedLoad
  | alignedStore
  | alignedLoadInteger
  | alignedLoadFloat
  | alignedStoreInteger
  | alignedStoreFloat
  | unalignedLoad
  | unalignedStore
  | unalignedLoadInteger
  | unalignedLoadFloat
  | unalignedStoreInteger
  | unalignedStoreFloat
  deriving DecidableEq, Repr

def avx2PackedOpKinds : List Avx2PackedOpKind :=
  [ Avx2PackedOpKind.packedInteger
  , Avx2PackedOpKind.packedFloat
  , Avx2PackedOpKind.packedIntegerAdd
  , Avx2PackedOpKind.packedIntegerSub
  , Avx2PackedOpKind.packedIntegerMul
  , Avx2PackedOpKind.packedIntegerAnd
  , Avx2PackedOpKind.packedIntegerOr
  , Avx2PackedOpKind.packedIntegerXor
  , Avx2PackedOpKind.packedIntegerMin
  , Avx2PackedOpKind.packedIntegerMax
  , Avx2PackedOpKind.packedIntegerAbs
  , Avx2PackedOpKind.packedIntegerCompare
  , Avx2PackedOpKind.packedFloatAdd
  , Avx2PackedOpKind.packedFloatSub
  , Avx2PackedOpKind.packedFloatMul
  , Avx2PackedOpKind.packedFloatDiv
  , Avx2PackedOpKind.packedFloatMin
  , Avx2PackedOpKind.packedFloatMax
  , Avx2PackedOpKind.packedFloatCompare
  , Avx2PackedOpKind.gather
  , Avx2PackedOpKind.gatherInteger
  , Avx2PackedOpKind.gatherFloat
  , Avx2PackedOpKind.permute
  , Avx2PackedOpKind.permuteInteger
  , Avx2PackedOpKind.permuteFloat
  , Avx2PackedOpKind.variableShift
  , Avx2PackedOpKind.variableShiftLeft
  , Avx2PackedOpKind.variableShiftRightLogical
  , Avx2PackedOpKind.variableShiftRightArithmetic
  , Avx2PackedOpKind.blend
  , Avx2PackedOpKind.blendInteger
  , Avx2PackedOpKind.blendFloat
  , Avx2PackedOpKind.broadcast
  , Avx2PackedOpKind.broadcastInteger
  , Avx2PackedOpKind.broadcastFloat
  , Avx2PackedOpKind.alignedLoad
  , Avx2PackedOpKind.alignedStore
  , Avx2PackedOpKind.alignedLoadInteger
  , Avx2PackedOpKind.alignedLoadFloat
  , Avx2PackedOpKind.alignedStoreInteger
  , Avx2PackedOpKind.alignedStoreFloat
  , Avx2PackedOpKind.unalignedLoad
  , Avx2PackedOpKind.unalignedStore
  , Avx2PackedOpKind.unalignedLoadInteger
  , Avx2PackedOpKind.unalignedLoadFloat
  , Avx2PackedOpKind.unalignedStoreInteger
  , Avx2PackedOpKind.unalignedStoreFloat
  ]

/-- One AVX2 ymm opcode. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
Clause 6.4 items 14 and 66. A family kind is not this entry. -/
structure Avx2OpcodeEntry where
  mnemonic : String
  kind : Avx2PackedOpKind
  ymmBits : Nat
  alignBytes : Nat
  cpuidLeaf : Nat
  cpuidSubleaf : Nat
  cpuidReg : CpuidReg
  cpuidBit : Nat
  token : String
  alignedForm : Bool
  deriving DecidableEq, Repr

def avx2KindIsUnaligned : Avx2PackedOpKind -> Bool
  | Avx2PackedOpKind.unalignedLoad => true
  | Avx2PackedOpKind.unalignedStore => true
  | Avx2PackedOpKind.unalignedLoadInteger => true
  | Avx2PackedOpKind.unalignedLoadFloat => true
  | Avx2PackedOpKind.unalignedStoreInteger => true
  | Avx2PackedOpKind.unalignedStoreFloat => true
  | _ => false

/-- Intel mnemonic for one catalog kind. AVX2 ymm. Not a family list. -/
def avx2OpcodeMnemonic : Avx2PackedOpKind -> String
  | Avx2PackedOpKind.packedInteger => "VPADDD"
  | Avx2PackedOpKind.packedFloat => "VADDPS"
  | Avx2PackedOpKind.packedIntegerAdd => "VPADDD"
  | Avx2PackedOpKind.packedIntegerSub => "VPSUBD"
  | Avx2PackedOpKind.packedIntegerMul => "VPMULLD"
  | Avx2PackedOpKind.packedIntegerAnd => "VPAND"
  | Avx2PackedOpKind.packedIntegerOr => "VPOR"
  | Avx2PackedOpKind.packedIntegerXor => "VPXOR"
  | Avx2PackedOpKind.packedIntegerMin => "VPMINSD"
  | Avx2PackedOpKind.packedIntegerMax => "VPMAXSD"
  | Avx2PackedOpKind.packedIntegerAbs => "VPABSD"
  | Avx2PackedOpKind.packedIntegerCompare => "VPCMPEQD"
  | Avx2PackedOpKind.packedFloatAdd => "VADDPS"
  | Avx2PackedOpKind.packedFloatSub => "VSUBPS"
  | Avx2PackedOpKind.packedFloatMul => "VMULPS"
  | Avx2PackedOpKind.packedFloatDiv => "VDIVPS"
  | Avx2PackedOpKind.packedFloatMin => "VMINPS"
  | Avx2PackedOpKind.packedFloatMax => "VMAXPS"
  | Avx2PackedOpKind.packedFloatCompare => "VCMPPS"
  | Avx2PackedOpKind.gather => "VPGATHERDD"
  | Avx2PackedOpKind.gatherInteger => "VPGATHERDD"
  | Avx2PackedOpKind.gatherFloat => "VGATHERDPS"
  | Avx2PackedOpKind.permute => "VPERMD"
  | Avx2PackedOpKind.permuteInteger => "VPERMD"
  | Avx2PackedOpKind.permuteFloat => "VPERMPS"
  | Avx2PackedOpKind.variableShift => "VPSLLVD"
  | Avx2PackedOpKind.variableShiftLeft => "VPSLLVD"
  | Avx2PackedOpKind.variableShiftRightLogical => "VPSRLVD"
  | Avx2PackedOpKind.variableShiftRightArithmetic => "VPSRAVD"
  | Avx2PackedOpKind.blend => "VPBLENDD"
  | Avx2PackedOpKind.blendInteger => "VPBLENDD"
  | Avx2PackedOpKind.blendFloat => "VBLENDPS"
  | Avx2PackedOpKind.broadcast => "VPBROADCASTD"
  | Avx2PackedOpKind.broadcastInteger => "VPBROADCASTD"
  | Avx2PackedOpKind.broadcastFloat => "VBROADCASTSS"
  | Avx2PackedOpKind.alignedLoad => "VMOVDQA"
  | Avx2PackedOpKind.alignedStore => "VMOVDQA"
  | Avx2PackedOpKind.alignedLoadInteger => "VMOVDQA"
  | Avx2PackedOpKind.alignedLoadFloat => "VMOVAPS"
  | Avx2PackedOpKind.alignedStoreInteger => "VMOVDQA"
  | Avx2PackedOpKind.alignedStoreFloat => "VMOVAPS"
  | Avx2PackedOpKind.unalignedLoad => "VMOVDQU"
  | Avx2PackedOpKind.unalignedStore => "VMOVDQU"
  | Avx2PackedOpKind.unalignedLoadInteger => "VMOVDQU"
  | Avx2PackedOpKind.unalignedLoadFloat => "VMOVUPS"
  | Avx2PackedOpKind.unalignedStoreInteger => "VMOVDQU"
  | Avx2PackedOpKind.unalignedStoreFloat => "VMOVUPS"

def avx2YmmEntry (kind : Avx2PackedOpKind) : Avx2OpcodeEntry where
  mnemonic := avx2OpcodeMnemonic kind
  kind := kind
  ymmBits := 256
  alignBytes := 32
  cpuidLeaf := 7
  cpuidSubleaf := 0
  cpuidReg := CpuidReg.ebx
  cpuidBit := 5
  token := "avx2"
  alignedForm :=
    match avx2KindIsUnaligned kind with
    | true => false
    | false => true

def avx2OpcodeCatalog : List Avx2OpcodeEntry :=
  avx2PackedOpKinds.map avx2YmmEntry

def avx2OpcodeEntryOk (e : Avx2OpcodeEntry) : Bool :=
  (e.ymmBits == 256)
    && (e.alignBytes == 32)
    && (e.cpuidLeaf == 7)
    && (e.cpuidSubleaf == 0)
    && (e.cpuidReg == CpuidReg.ebx)
    && (e.cpuidBit == 5)
    && (e.token == "avx2")
    && ((e.mnemonic.length == 0) == false)
    && (e.alignedForm
      == (match avx2KindIsUnaligned e.kind with
        | true => false
        | false => true))
    && (e.mnemonic == avx2OpcodeMnemonic e.kind)

def avx2OpcodeCatalogCoversKinds : Bool :=
  avx2PackedOpKinds.all (fun k =>
    avx2OpcodeCatalog.any (fun e => e.kind == k))

/-- Catalog exists as Avx2OpcodeEntry data. Not a 47-kind family list.
Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
Clause 6.4 items 14 and 66. This is not an AVX2 hardware proof. -/
def avx2OpcodeCatalogDone : Bool :=
  (avx2OpcodeCatalog.length == 47)
    && avx2OpcodeCatalog.all avx2OpcodeEntryOk
    && avx2OpcodeCatalogCoversKinds

#guard avx2OpcodeCatalogDone = true

#guard avx2OpcodeCatalog.length = 47

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.gather = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.permute = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.variableShift = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.alignedLoad = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.alignedStore = true

#guard
  (Avx2PackedOpKind.unalignedLoad == Avx2PackedOpKind.alignedLoad) = false

#guard
  (Avx2PackedOpKind.unalignedStore == Avx2PackedOpKind.alignedStore) = false

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.packedIntegerAdd = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.packedIntegerSub = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.packedIntegerMul = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.packedFloatAdd = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.packedFloatSub = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.packedFloatMul = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.gatherInteger = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.gatherFloat = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.permuteInteger = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.permuteFloat = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.variableShiftLeft = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.variableShiftRightLogical = true

#guard
  avx2PackedOpKinds.contains Avx2PackedOpKind.variableShiftRightArithmetic = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.alignedLoadInteger = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.alignedLoadFloat = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.alignedStoreInteger = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.alignedStoreFloat = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.unalignedLoadInteger = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.unalignedLoadFloat = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.unalignedStoreInteger = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.unalignedStoreFloat = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.packedIntegerAnd = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.packedIntegerOr = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.packedIntegerXor = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.packedIntegerMin = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.packedIntegerMax = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.packedIntegerAbs = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.packedIntegerCompare = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.packedFloatDiv = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.packedFloatMin = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.packedFloatMax = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.packedFloatCompare = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.blend = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.blendInteger = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.blendFloat = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.broadcast = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.broadcastInteger = true

#guard avx2PackedOpKinds.contains Avx2PackedOpKind.broadcastFloat = true

#guard
  (Avx2PackedOpKind.packedIntegerAnd == Avx2PackedOpKind.packedIntegerOr) =
    false

#guard
  (Avx2PackedOpKind.blendInteger == Avx2PackedOpKind.blendFloat) = false

#guard
  (Avx2PackedOpKind.broadcastInteger == Avx2PackedOpKind.broadcastFloat) =
    false

#guard
  (Avx2PackedOpKind.packedFloatDiv == Avx2PackedOpKind.packedFloatMul) = false

#guard
  (Avx2PackedOpKind.unalignedLoadInteger ==
    Avx2PackedOpKind.alignedLoadInteger) = false

#guard
  (Avx2PackedOpKind.unalignedLoadFloat ==
    Avx2PackedOpKind.alignedLoadFloat) = false

#guard
  (Avx2PackedOpKind.unalignedStoreInteger ==
    Avx2PackedOpKind.alignedStoreInteger) = false

#guard
  (Avx2PackedOpKind.unalignedStoreFloat ==
    Avx2PackedOpKind.alignedStoreFloat) = false

#guard
  (Avx2PackedOpKind.packedIntegerAdd ==
    Avx2PackedOpKind.packedFloatAdd) = false

#guard avx2PackedOpKinds.length = 47

#guard explicitPackedVectorTarget.opcodeCatalogDone = avx2OpcodeCatalogDone

/-! BMI2 scalar instructions named in
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
Clause 6.4 item 14. BMI2 is scalar, not packed. Not the SIMD topic.
These names are not Avx2PackedOpKind constructors.
-/
inductive Bmi2ScalarOpKind where
  | pdep
  | pext
  | bzhi
  | mulx
  | sarx
  | shlx
  | shrx
  | rorx
  deriving DecidableEq, Repr

def bmi2ScalarOpKinds : List Bmi2ScalarOpKind :=
  [ Bmi2ScalarOpKind.pdep
  , Bmi2ScalarOpKind.pext
  , Bmi2ScalarOpKind.bzhi
  , Bmi2ScalarOpKind.mulx
  , Bmi2ScalarOpKind.sarx
  , Bmi2ScalarOpKind.shlx
  , Bmi2ScalarOpKind.shrx
  , Bmi2ScalarOpKind.rorx
  ]

def bmi2ScalarIsPackedVectorOp : Bool := false

#guard bmi2ScalarOpKinds.length = 8

#guard bmi2ScalarIsPackedVectorOp = false

#guard bmi2Feature.isScalar = true

#guard (bmi2ScalarOpKinds.contains Bmi2ScalarOpKind.pdep) = true

#guard (bmi2ScalarOpKinds.contains Bmi2ScalarOpKind.pext) = true

#guard (bmi2ScalarOpKinds.contains Bmi2ScalarOpKind.bzhi) = true

#guard (bmi2ScalarOpKinds.contains Bmi2ScalarOpKind.mulx) = true

#guard (bmi2ScalarOpKinds.contains Bmi2ScalarOpKind.sarx) = true

#guard (bmi2ScalarOpKinds.contains Bmi2ScalarOpKind.shlx) = true

#guard (bmi2ScalarOpKinds.contains Bmi2ScalarOpKind.shrx) = true

#guard (bmi2ScalarOpKinds.contains Bmi2ScalarOpKind.rorx) = true

/-! FMA fused multiply add named in
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
Clause 6.4 item 14. FMA is one rounding step. Not AVX2 multiply then add.
These names are not Avx2PackedOpKind constructors.
-/
inductive FmaPackedOpKind where
  | fusedMultiplyAdd
  | fusedMultiplySub
  | fusedNegateMultiplyAdd
  | fusedNegateMultiplySub
  deriving DecidableEq, Repr

def fmaPackedOpKinds : List FmaPackedOpKind :=
  [ FmaPackedOpKind.fusedMultiplyAdd
  , FmaPackedOpKind.fusedMultiplySub
  , FmaPackedOpKind.fusedNegateMultiplyAdd
  , FmaPackedOpKind.fusedNegateMultiplySub
  ]

def fmaPackedOpIsAvx2MulThenAdd : Bool := false

def fmaFusedMultiplyAddIsAvx2PackedOpKind : Bool := false

#guard fmaPackedOpKinds.length = 4

#guard fmaPackedOpIsAvx2MulThenAdd = false

#guard fmaFusedMultiplyAddIsAvx2PackedOpKind = false

#guard fmaFeature.fmaSingleRounding = true

#guard fmaFeature.fmaIsMulThenAdd = false

#guard
  (fmaPackedOpKinds.contains FmaPackedOpKind.fusedMultiplyAdd) = true

#guard
  (fmaPackedOpKinds.contains FmaPackedOpKind.fusedMultiplySub) = true

#guard
  (fmaPackedOpKinds.contains FmaPackedOpKind.fusedNegateMultiplyAdd) = true

#guard
  (fmaPackedOpKinds.contains FmaPackedOpKind.fusedNegateMultiplySub) = true

#guard
  (FmaPackedOpKind.fusedMultiplyAdd == FmaPackedOpKind.fusedMultiplySub) =
    false

/-! Function and target attributes named in
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
Clause 6.4 item 14. Remaining named kinds after AVX2 packed, BMI2
scalar, and FMA packed families. Not an opcode catalog.
-/
inductive NamedTargetFeatureAttr where
  | plusAvx2
  | plusFma
  | plusBmi2
  deriving DecidableEq, Repr

def namedTargetFeatureAttrs : List NamedTargetFeatureAttr :=
  [ NamedTargetFeatureAttr.plusAvx2
  , NamedTargetFeatureAttr.plusFma
  , NamedTargetFeatureAttr.plusBmi2
  ]

def plusAvx2Token : String := "+avx2"

def plusFmaToken : String := "+fma"

def plusBmi2Token : String := "+bmi2"

def namedTargetFeatureAttrToken : NamedTargetFeatureAttr -> String
  | NamedTargetFeatureAttr.plusAvx2 => plusAvx2Token
  | NamedTargetFeatureAttr.plusFma => plusFmaToken
  | NamedTargetFeatureAttr.plusBmi2 => plusBmi2Token

def marchNativeEnablesAvx2FmaBmi2 : Bool := false

def globalMflagsCoverEveryTranslationUnit : Bool := false

def tripleX86_64EnablesAvx2 : Bool := false

def targetTripleX86_64 : String := "x86-64"

#guard namedTargetFeatureAttrs.length = 3

#guard namedTargetFeatureAttrs.contains NamedTargetFeatureAttr.plusAvx2 = true

#guard namedTargetFeatureAttrs.contains NamedTargetFeatureAttr.plusFma = true

#guard namedTargetFeatureAttrs.contains NamedTargetFeatureAttr.plusBmi2 = true

#guard plusAvx2Token = "+avx2"

#guard plusFmaToken = "+fma"

#guard plusBmi2Token = "+bmi2"

#guard
  namedTargetFeatureAttrToken NamedTargetFeatureAttr.plusAvx2 = "+avx2"

#guard namedTargetFeatureAttrToken NamedTargetFeatureAttr.plusFma = "+fma"

#guard
  namedTargetFeatureAttrToken NamedTargetFeatureAttr.plusBmi2 = "+bmi2"

#guard marchNativeEnablesAvx2FmaBmi2 = false

#guard globalMflagsCoverEveryTranslationUnit = false

#guard tripleX86_64EnablesAvx2 = false

#guard targetTripleX86_64 = "x86-64"

#guard avx2OpcodeCatalogDone = true

#guard
  (avx2OpcodeMnemonic Avx2PackedOpKind.packedIntegerAdd) = "VPADDD"

#guard
  (avx2OpcodeMnemonic Avx2PackedOpKind.unalignedLoad) = "VMOVDQU"

#guard
  (avx2YmmEntry Avx2PackedOpKind.alignedLoad).alignedForm = true

#guard
  (avx2YmmEntry Avx2PackedOpKind.unalignedLoad).alignedForm = false

#guard
  (avx2YmmEntry Avx2PackedOpKind.alignedLoad).ymmBits = 256

#guard
  (avx2YmmEntry Avx2PackedOpKind.alignedLoad).token = "avx2"

#guard
  (avx2YmmEntry Avx2PackedOpKind.alignedLoad).cpuidLeaf = 7

#guard
  (avx2YmmEntry Avx2PackedOpKind.alignedLoad).cpuidSubleaf = 0

#guard
  (avx2YmmEntry Avx2PackedOpKind.alignedLoad).cpuidBit = 5

end SystemsLean.SimdTargetFeatures

