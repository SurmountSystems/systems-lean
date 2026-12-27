# SPDX-License-Identifier: Unlicense
# Host presence: mill 1-3 dest Lean mains plus occupancy dest Lean.
# Joined via specs.nix. Sub-1-KLOC. No bash, no Python.
# Does not grep just recipe comments. occupancy-49 and
# regenerate-product-path are dest Lean, not just-comment greps.
{
  hostSpecsFirstHostTool = [
    {
      rel = "src/systems/SystemsLean/OccupancyTheorems.lean";
      all = [
        "occupancy 49"
        "slakeOwnsPackageTypecheck stays false"
        "FullHost stays false"
        "Do not claim 50"
      ];
    }
    {
      rel = "src/systems/SystemsLean/RuntimeBenchFailClosedShapeMain.lean";
      all = [
        "RuntimeBenchFailClosedShape"
      ];
    }
    {
      rel = "src/systems/SystemsLean/RuntimeBenchStackTwinMain.lean";
      all = [
        "RuntimeBenchStackTwin"
      ];
    }
    {
      rel = "src/systems/SystemsLean/ProductPathReadSsotMain.lean";
      all = [
        "ProductPathReadSsot"
      ];
    }
    {
      rel = "src/systems/host-tools-inventory.md";
      all = [
        "69 of 69"
        "slake-runtime-bench-fail-closed-shape"
        "slake-runtime-bench-stack-twin"
        "slake-read-product-ssot"
      ];
    }
  ];
}
