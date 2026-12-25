# Conformance roadmap

This roadmap is not specification 0002. The specification is `/home/hunter/Projects/surmount/specs/0002_Systems_Lean.lean`. This file only names remaining work toward that specification. It does not copy the specification encoding. The build and check surface is an idiomatic Nix flake (`packages`, `apps`, `checks`) behind a thin justfile (`just build` is `nix run .#product-wire-write`; Wave 1 is `just check-remote`).

The Slake bootstrap typecheck is remaining work and is not finished (Clause 3.10, Clause 4.2 item 7, and Clause 5 item 7).

Byte identity of emit is remaining work and is not finished (Clause 4.2 item 6, Clause 5 item 6, and Clause 6.3).

The FastSafeC balance proof is remaining work and is not finished (Clause 4.2 item 6, Clause 6.3, and Clause 6.4 item 2).

This roadmap does not claim that every Clause 5 conformance item is finished. It does not claim that the product typer is finished (Clause 5 item 17 and Clause 6.4 item 8). It does not claim that PanicFreeAOT is finished (Clause 3.24 and Clause 6.4 item 8).
