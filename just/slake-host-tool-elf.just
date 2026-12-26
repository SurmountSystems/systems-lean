# Modular just: just/slake-host-tool-elf.just. Presence: nix/slake-host-tool-elf.nix.
# SLAKE_HOST_TOOL_ELF_V0. fail closed. lean -R. do not clang. not mill leanc. HOST-HOST-TOOL-ELF-LINK.
# Dest out/slake-host-tool-elf/slake-freestanding-self-host-complete.
# SlakeHostToolElfLink.lean SlakeHostToolElfMeasure.lean SlakeHostToolElfMeasureFields.lean SlakeHostToolElfMeasureGreen.lean SlakeHostToolElfMeasureX86.lean SlakeHostToolElfMeasureFieldsX86.lean SlakeHostToolElfMeasureReloc.lean SlakeHostToolElfCompleteOk.lean
slake-host-tool-elf-presence:
    just check-remote-one slake-host-tool-elf

slake-host-tool-elf: slake-host-tool-elf-presence
    just check-remote-one slake-host-tool-elf
