# Modular just: just/slake-produced-elf.just. Presence: nix/slake-produced-elf.nix.
# SLAKE_PRODUCED_ELF_V0. fail closed. clang. lean -R. not mill leanc.
# Dest out/slake-produced-elf/slake-hello.
slake-produced-elf-presence:
    just check-remote-one slake-produced-elf

slake-produced-elf: slake-produced-elf-presence
    just check-remote-one slake-produced-elf

slake-produced-elf-check: slake-produced-elf-presence
    just check-remote-one slake-produced-elf
