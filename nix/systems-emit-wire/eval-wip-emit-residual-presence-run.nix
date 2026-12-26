# SPDX-License-Identifier: Unlicense
# Targeted presence eval for eval-wip-emit-residual-presence.nix.
# Horizon nix eval is forbidden. Run on surmount-2 under the file lock.
# Cite: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.lean
# Clause 4.1 item 3 and Clause 4.2 items 2, 4, 5.
# Does not claim residualFreeClaimed. Does not weaken residual-free-measure.nix.
# Absolute string reads keep dest C out of a Nix store copy of the tree.
let
  rootStr = "/mnt/hdd/projects/iso";
  readRel =
    rel:
    let
      p = rootStr + "/" + rel;
    in
    if builtins.pathExists p then builtins.readFile p else null;
  gate = import ./eval-wip-emit-residual-presence.nix {
    inherit readRel;
    emitC = "src/systems/emit/slake_freestanding.c";
  };
  violText =
    if gate.wipEmitResidualPresenceViolations == [ ] then
      "(none)"
    else
      builtins.concatStringsSep " | " gate.wipEmitResidualPresenceViolations;
in
"GREEN="
+ (if gate.wipEmitResidualPresenceGreen then "true" else "false")
+ "\nSUMMARY="
+ gate.wipEmitResidualPresenceSummary
+ "\nVIOLATIONS="
+ violText
+ "\n"
