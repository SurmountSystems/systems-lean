/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase2.CompCertSequentialFaithfulness
UNIT_SURFACE host surface. Not freestanding emit. EDGE-PROP.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.9, 3.16, 3.17, 3.18, 3.5, 3.57, 4.5, 6.4 items 5-6 and 26.
SKELETON honesty marker (unit walk; host elaborator package).
CompCert sequential unique C faithfulness CONTRACT as a model.
This is not Toolbox.compCertSubsetFinishedModel.
-/

namespace SystemsLean.Phase2.CompCertSequentialFaithfulness

/-- Named sequential subset. Official CompCert does not prove threads. -/
structure SequentialSubset where
  sequential : Bool
  officialCompCertProvesThreads : Bool
  containerOfInFragment : Bool
  inlineAsmInFragment : Bool
  deriving DecidableEq, Repr

def sequentialSubset : SequentialSubset where
  sequential := true
  officialCompCertProvesThreads := false
  containerOfInFragment := false
  inlineAsmInFragment := false

def sequentialSubsetNamed (s : SequentialSubset) : Bool :=
  s.sequential
    && (s.officialCompCertProvesThreads == false)
    && (s.containerOfInFragment == false)
    && (s.inlineAsmInFragment == false)

/-- Unique C on the sequential fragment. Full ISO C is not an isomorphism. -/
structure UniqueC where
  sequentialUniqueC : Bool
  uniqueBlockMalloc : Bool
  fullIsoCIsomorphism : Bool
  deriving DecidableEq, Repr

def uniqueC : UniqueC where
  sequentialUniqueC := true
  uniqueBlockMalloc := true
  fullIsoCIsomorphism := false

def uniqueCNamed (u : UniqueC) : Bool :=
  u.sequentialUniqueC
    && u.uniqueBlockMalloc
    && (u.fullIsoCIsomorphism == false)

/-- Faithfulness statement: CompCertRefines of sequential unique C.
Naming the statement is not a claim that a real emit was refined. -/
structure FaithfulnessStatement where
  namedCompCertRefines : Bool
  sequentialUniqueC : Bool
  refinementClaimedDone : Bool
  inhabitingHoldsIsRealEmit : Bool
  deriving DecidableEq, Repr

def faithfulnessStatement : FaithfulnessStatement where
  namedCompCertRefines := true
  sequentialUniqueC := true
  refinementClaimedDone := false
  inhabitingHoldsIsRealEmit := false

def faithfulnessStatementNamed (f : FaithfulnessStatement) : Bool :=
  f.namedCompCertRefines
    && f.sequentialUniqueC
    && (f.refinementClaimedDone == false)
    && (f.inhabitingHoldsIsRealEmit == false)

structure CompCertSequentialFaithfulnessContract where
  subset : SequentialSubset
  uniqueC : UniqueC
  faithfulness : FaithfulnessStatement
  deriving DecidableEq, Repr

def compCertSequentialFaithfulnessContract :
    CompCertSequentialFaithfulnessContract where
  subset := sequentialSubset
  uniqueC := uniqueC
  faithfulness := faithfulnessStatement

/-- Contract model exists. Distinct from Toolbox.compCertSubsetFinishedModel. -/
def phase2CompCertSequentialFaithfulnessContractModelExists : Bool :=
  sequentialSubsetNamed
      compCertSequentialFaithfulnessContract.subset
    && uniqueCNamed compCertSequentialFaithfulnessContract.uniqueC
    && faithfulnessStatementNamed
      compCertSequentialFaithfulnessContract.faithfulness

def phase2CompCertSequentialFaithfulnessEmitDone : Bool := false

def phase2CompCertSequentialFaithfulnessFinishedModel : Bool := false

#guard sequentialSubsetNamed sequentialSubset = true

#guard uniqueCNamed uniqueC = true

#guard faithfulnessStatementNamed faithfulnessStatement = true

#guard phase2CompCertSequentialFaithfulnessContractModelExists = true

#guard phase2CompCertSequentialFaithfulnessEmitDone = false

#guard phase2CompCertSequentialFaithfulnessFinishedModel = false

end SystemsLean.Phase2.CompCertSequentialFaithfulness
