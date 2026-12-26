# Modular just: just/compcert.just. product-compcert-matrix. COMPCERT-CCOMP-SMOKE.
# COMPCERT-NIX-RESOLVE. FREESTANDING-UNDER-CCOMP. MULT-PACKAGE-UNDER-CCOMP. Do not remill.
ccomp-resolve:
    echo "do not remill"
ccomp-smoke:
    just check-remote-one systems-emit-wire
freestanding-under-ccomp:
    just check-remote-one systems-emit-wire
mult-package-under-ccomp:
    just check-remote-one systems-emit-wire
product-compcert-matrix:
    just check-remote-one systems-emit-wire
