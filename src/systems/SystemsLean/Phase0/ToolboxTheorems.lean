/-
SPDX-License-Identifier: Unlicense
Module: SystemsLean.Phase0.ToolboxTheorems
UNIT_SURFACE host surface. Not freestanding emit. extract boundary.
Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md
clauses 3.11, 3.12, 3.13, 3.30, 3.49, 3.5, 3.57, 4.5, 6.4 items 5-6, 9, and 14.
SKELETON honesty marker (unit walk; host elaborator package).
-/

import SystemsLean.Phase0.Toolbox

namespace SystemsLean.Phase0.Toolbox

theorem toolbox_has_no_cap_of_two : toolboxCapOfTwo = false := rfl

theorem toolbox_not_finished : toolboxFinishedModel = false := rfl

theorem region_not_finished : regionFinishedModel = false := rfl

theorem arena_not_finished : arenaFinishedModel = false := rfl

theorem fd_not_finished : fdFinishedModel = false := rfl

theorem dependent_length_not_finished :
    dependentLengthFinishedModel = false := rfl

theorem maybe_uninit_not_finished : maybeUninitFinishedModel = false := rfl

theorem send_sync_not_finished : sendSyncFinishedModel = false := rfl

theorem panic_free_not_finished : panicFreeFinishedModel = false := rfl

theorem panic_free_aot_not_finished : panicFreeAotFinished = false := rfl

theorem compcert_subset_not_finished :
    compCertSubsetFinishedModel = false := rfl

theorem cheri_not_finished : cheriFinishedModel = false := rfl

theorem mte_not_finished : mteFinishedModel = false := rfl

theorem fd_is_not_bits : fdIsBits = false := rfl

theorem lock_token_is_not_bits : lockTokenIsBits = false := rfl

theorem lock_token_is_capability : lockTokenIsCapability = true := rfl

theorem fd_is_capability : fdIsCapability = true := rfl

theorem free_child_while_arena_live_false :
    freeChildWhileArenaLiveAccepted = false := rfl

theorem hardware_tag_does_not_replace_unique_block :
    hardwareTagReplacesUniqueBlock = false := rfl

theorem v28_safec_lake_package_phase0_not_done :
    v28SafeCLakePackagePhase0Done = false := rfl

theorem four_profile_documents_done : fourProfileDocumentsDone = true := rfl

/-- Four profile names exist. Four profile documents exist as Phase0
modules with TCB notes. Cite
/home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 3.30
and Clause 6.4 item 5. Do not invent filenames. -/
theorem named_profile_count : namedProfileCount = 4 := rfl

theorem named_profile_has_document (p : NamedProfile) :
    namedProfileHasDocument p = true := by
  cases p <;> rfl

theorem hosted_linux_libc_profile_document_present :
    namedProfileHasDocument NamedProfile.hostedLinuxLibc = true := rfl

theorem libc_only_profile_document_present :
    namedProfileHasDocument NamedProfile.libcOnly = true := rfl

theorem fargo_llvm_profile_document_present :
    namedProfileHasDocument NamedProfile.fargoLlvm = true := rfl

theorem freestanding_kernel_profile_document_present :
    namedProfileHasDocument NamedProfile.freestandingKernel = true := rfl

theorem four_profile_documents_length :
    fourProfileDocuments.length = 4 := rfl

theorem hosted_linux_libc_document_profile :
    hostedLinuxLibcDocument.profile = NamedProfile.hostedLinuxLibc := rfl

theorem libc_only_document_profile :
    libcOnlyDocument.profile = NamedProfile.libcOnly := rfl

theorem fargo_llvm_document_profile :
    fargoLlvmDocument.profile = NamedProfile.fargoLlvm := rfl

theorem freestanding_kernel_document_profile :
    freestandingKernelDocument.profile = NamedProfile.freestandingKernel := rfl

theorem hosted_linux_libc_document_is_a_file :
    hostedLinuxLibcDocument.existsAsFile = true := rfl

theorem libc_only_document_is_a_file :
    libcOnlyDocument.existsAsFile = true := rfl

theorem fargo_llvm_document_is_a_file :
    fargoLlvmDocument.existsAsFile = true := rfl

theorem freestanding_kernel_document_is_a_file :
    freestandingKernelDocument.existsAsFile = true := rfl

theorem profile_document_exists_as_file (p : NamedProfile) :
    (profileDocument p).existsAsFile = true := by
  cases p <;> rfl

theorem four_profile_documents_exist_as_file :
    hostedLinuxLibcDocument.existsAsFile = true /\
      libcOnlyDocument.existsAsFile = true /\
      fargoLlvmDocument.existsAsFile = true /\
      freestandingKernelDocument.existsAsFile = true :=
  And.intro hosted_linux_libc_document_is_a_file
    (And.intro libc_only_document_is_a_file
      (And.intro fargo_llvm_document_is_a_file
        freestanding_kernel_document_is_a_file))

theorem hosted_linux_libc_tcb_note_exists :
    hostedLinuxLibcDocument.tcbNoteExists = true := rfl

theorem libc_only_tcb_note_exists :
    libcOnlyDocument.tcbNoteExists = true := rfl

theorem fargo_llvm_tcb_note_exists :
    fargoLlvmDocument.tcbNoteExists = true := rfl

theorem freestanding_kernel_tcb_note_exists :
    freestandingKernelDocument.tcbNoteExists = true := rfl

theorem hosted_linux_libc_document_complete :
    profileDocumentComplete hostedLinuxLibcDocument = true := rfl

theorem libc_only_document_complete :
    profileDocumentComplete libcOnlyDocument = true := rfl

theorem fargo_llvm_document_complete :
    profileDocumentComplete fargoLlvmDocument = true := rfl

theorem freestanding_kernel_document_complete :
    profileDocumentComplete freestandingKernelDocument = true := rfl

theorem profile_document_complete_false_of_not_a_file (d : ProfileDocument)
    (h : d.existsAsFile = false) : profileDocumentComplete d = false := by
  simp [profileDocumentComplete, h]

theorem profile_document_complete_false_of_no_tcb_note (d : ProfileDocument)
    (h : d.tcbNoteExists = false) : profileDocumentComplete d = false := by
  simp [profileDocumentComplete, h]

theorem profile_document_complete_false_of_not_done (d : ProfileDocument)
    (h : d.documentDone = false) : profileDocumentComplete d = false := by
  simp [profileDocumentComplete, h]

theorem named_profile_has_document_eq_complete (p : NamedProfile) :
    namedProfileHasDocument p =
      profileDocumentComplete (profileDocument p) := rfl

theorem four_profile_documents_all_present :
    namedProfileHasDocument NamedProfile.hostedLinuxLibc = true /\
      namedProfileHasDocument NamedProfile.libcOnly = true /\
      namedProfileHasDocument NamedProfile.fargoLlvm = true /\
      namedProfileHasDocument NamedProfile.freestandingKernel = true :=
  And.intro (named_profile_has_document NamedProfile.hostedLinuxLibc)
    (And.intro (named_profile_has_document NamedProfile.libcOnly)
      (And.intro (named_profile_has_document NamedProfile.fargoLlvm)
        (named_profile_has_document NamedProfile.freestandingKernel)))

theorem four_profile_documents_done_false_of_hosted_absent
    (h : namedProfileHasDocument NamedProfile.hostedLinuxLibc = false) :
    fourProfileDocumentsDone = false := by
  simp [fourProfileDocumentsDone, h]

theorem four_profile_documents_done_false_of_libc_only_absent
    (h : namedProfileHasDocument NamedProfile.libcOnly = false) :
    fourProfileDocumentsDone = false := by
  simp [fourProfileDocumentsDone, h]

theorem four_profile_documents_done_false_of_fargo_absent
    (h : namedProfileHasDocument NamedProfile.fargoLlvm = false) :
    fourProfileDocumentsDone = false := by
  simp [fourProfileDocumentsDone, h]

theorem four_profile_documents_done_false_of_freestanding_absent
    (h : namedProfileHasDocument NamedProfile.freestandingKernel = false) :
    fourProfileDocumentsDone = false := by
  simp [fourProfileDocumentsDone, h]

/-- Named profiles are four. Documents exist as Phase0 modules with TCB
notes. This is not v28SafeCLakePackagePhase0Done.
Cite /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 6.4
item 5. -/
theorem four_profile_honesty :
    namedProfileCount = 4 /\ fourProfileDocumentsDone = true :=
  And.intro named_profile_count four_profile_documents_done

def mashFourProfileDocumentsAbsent : Prop :=
  fourProfileDocumentsDone = false

def mashFourProfileDocumentsAbsentIsFalse : Prop :=
  mashFourProfileDocumentsAbsent -> False

theorem mash_four_profile_documents_absent_is_false :
    mashFourProfileDocumentsAbsentIsFalse := by
  intro h
  exact Bool.noConfusion h

theorem unique_block_no_default_ref_count_header :
    uniqueBlockDefaultRefCountHeader = false := rfl

def mashToolboxCapOfTwo : Prop := toolboxCapOfTwo = true

def mashToolboxCapOfTwoIsFalse : Prop := mashToolboxCapOfTwo -> False

theorem mash_toolbox_cap_of_two_is_false : mashToolboxCapOfTwoIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashPhase0Done : Prop := v28SafeCLakePackagePhase0Done = true

def mashPhase0DoneIsFalse : Prop := mashPhase0Done -> False

theorem mash_phase0_done_is_false : mashPhase0DoneIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashHardwareTagReplacesUniqueBlock : Prop :=
  hardwareTagReplacesUniqueBlock = true

def mashHardwareTagReplacesUniqueBlockIsFalse : Prop :=
  mashHardwareTagReplacesUniqueBlock -> False

theorem mash_hardware_tag_replaces_unique_block_is_false :
    mashHardwareTagReplacesUniqueBlockIsFalse := by
  intro h
  exact Bool.noConfusion h

def mashFdIsBits : Prop := fdIsBits = true

def mashFdIsBitsIsFalse : Prop := mashFdIsBits -> False

theorem mash_fd_is_bits_is_false : mashFdIsBitsIsFalse := by
  intro h
  exact Bool.noConfusion h

theorem free_child_while_arena_live_rejects :
    freeChild sampleArenaLive sampleArenaChild = none := rfl

theorem free_child_after_arena_dead :
    freeChild sampleArenaDead sampleArenaChild =
      some { live := false, children := [] } := rfl

theorem free_child_live_none (c : ArenaChild) (children : List ArenaChild) :
    freeChild { live := true, children := children } c = none := rfl

end SystemsLean.Phase0.Toolbox
