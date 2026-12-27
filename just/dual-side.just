# Modular just: just/dual-side.just -- typecheck plus elaborate flake aliases.
# Do not fold typecheck into just check. Do not remill.
idris-elaborate:
    just check-remote-one idris-elaborate

lean-elaborate:
    just check-remote-one lean-elaborate

systems-lake:
    just check-remote-one lean-side-presence

slake-typecheck-src-systems:
    just check-remote-one slake-typecheck-src-systems

systems-cc-probe:
    just check-remote-one systems-cc-probe

watch:
    just check-remote-one systems-host-presence
