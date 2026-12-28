# SPDX-License-Identifier: Unlicense
# Delta reconciliation harness. Living dest C is the Lean-rules
# output already produced. That dest C is also given to gcc,
# clang/LLVM, cc, and ccomp when present. Lean-rules dest-emit C
# and dest-out C are compiled so they can be decompiled. Each
# compiler object is decompiled. Deltas are labeled
# lean-symbolic-emit versus each compiler. Byte identity is not
# claimed. Dest-emit and dest-out compile from the same
# slake_freestanding.c basename so STT_FILE is not emit.c vs out.c.
# A missing compiler is not-sampled, not identity.
# Occupancy stays 49. Does not mill. Does not run lake. Not mill 70.
# Spec citations (path plus clause only):
#   /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 6.3
#   /home/hunter/Projects/surmount/specs/0004_SSSSS.md Clause 4.8
#
#   import ./nix/delta-reconciliation { inherit pkgs; src = novelSource; }
#   -> derivation checks.delta-reconciliation / packages.delta-reconciliation
{ pkgs, src }:
pkgs.stdenv.mkDerivation {
  name = "delta-reconciliation";
  inherit src;
  nativeBuildInputs = [
    pkgs.gcc
    pkgs.clang
    pkgs.binutils
    pkgs.llvmPackages.llvm
    pkgs.diffutils
    pkgs.coreutils
    pkgs.gawk
    pkgs.gnugrep
  ];
  hardeningDisable = [ "all" ];
  dontConfigure = true;
  dontFixup = true;
  buildPhase = ''
    runHook preBuild
    set -euo pipefail
    mkdir -p work/dumps work/fn work/compile-unit
    report=work/report.txt
    deltas=work/deltas.txt
    : > "$report"
    : > "$deltas"

    lean_mod=src/systems/SystemsLean/DeltaReconciliation.lean
    lean_decompile=src/systems/SystemsLean/SymbolicEmitDecompile.lean
    emit_c=src/systems/emit/slake_freestanding.c
    emit_h=src/systems/emit/slake_freestanding.h
    out_c=out/freestanding-c/slake_freestanding.c
    out_h=out/freestanding-c/slake_freestanding.h

    missing=0
    for f in "$lean_mod" "$lean_decompile" "$emit_c" "$emit_h" "$out_c" "$out_h"; do
      if [[ ! -f "$f" ]]; then
        echo "missing dest or harness: $f" | tee -a "$report"
        missing=1
      fi
    done
    if [[ "$missing" -ne 0 ]]; then
      exit 1
    fi

    for needle in lean-symbolic-emit bothOutputsMustBeDecompiled dest-out.o destOutSharedCompileBasename; do
      if ! grep -q "$needle" "$lean_mod"; then
        echo "missing token $needle in $lean_mod" | tee -a "$report"
        missing=1
      fi
      if ! grep -q "$needle" "$lean_decompile"; then
        echo "missing token $needle in $lean_decompile" | tee -a "$report"
        missing=1
      fi
    done
    if [[ "$missing" -ne 0 ]]; then
      exit 1
    fi

    cp "$emit_h" work/slake_freestanding.h
    cp "$emit_c" work/emit.c
    cp "$out_c" work/out.c
    cp "$out_h" work/out.h
    cp "$lean_mod" work/DeltaReconciliation.lean
    cp "$lean_decompile" work/SymbolicEmitDecompile.lean
    cp "$emit_c" work/dumps/lean-symbolic-emit.source.c
    cp "$out_c" work/dumps/dest-out.source.c
    # Same compile-unit basename for dest-emit and dest-out. STT_FILE / .file
    # must not be emit.c vs out.c. Cite
    # /home/hunter/Projects/surmount/specs/0004_SSSSS.md Clause 4.8
    cp "$emit_h" work/compile-unit/slake_freestanding.h
    cp "$emit_c" work/compile-unit/slake_freestanding.c

    echo "spec: /home/hunter/Projects/surmount/specs/0002_Systems_Lean.md Clause 6.3" >> "$report"
    echo "spec: /home/hunter/Projects/surmount/specs/0004_SSSSS.md Clause 4.8" >> "$report"
    echo "LEAN_SYMBOLIC_EMIT source=$emit_c object=lean-symbolic-emit.o" | tee -a "$report"
    echo "DEST_OUT source=$out_c object=dest-out.o" | tee -a "$report"
    echo "input: dest C $emit_c given to Lean-rules output and to gcc, clang/LLVM, cc, ccomp" >> "$report"
    echo "flags: -std=c11 -Wall -ffreestanding -O0" >> "$report"
    echo "occupancy: 49" >> "$report"
    echo "systemsLeanReadyForUse: false" >> "$report"
    echo "byteIdentityClaimed: false" >> "$report"
    echo "BYTE_IDENTITY claimed=false" >> "$report"
    echo "bothOutputsMustBeDecompiled: true" >> "$report"

    if cmp -s work/emit.c work/out.c; then
      echo "SOURCE dest-emit vs dest-out object=slake_freestanding.c status=bytes-match" | tee -a "$report"
    else
      echo "SOURCE dest-emit vs dest-out object=slake_freestanding.c status=bytes-differ" | tee -a "$report"
      diff -u work/emit.c work/out.c >> "$deltas" || true
    fi
    if cmp -s work/slake_freestanding.h work/out.h; then
      echo "SOURCE dest-emit vs dest-out object=slake_freestanding.h status=bytes-match" | tee -a "$report"
    else
      echo "SOURCE dest-emit vs dest-out object=slake_freestanding.h status=bytes-differ" | tee -a "$report"
      diff -u work/slake_freestanding.h work/out.h >> "$deltas" || true
    fi

    flags="-std=c11 -Wall -ffreestanding -O0 -I work/compile-unit"

    decompile_obj() {
      local name="$1"
      local obj="$2"
      local dump="work/dumps/$name.objdump"
      local lldump="work/dumps/$name.llvm-objdump"
      objdump -d "$obj" > "$dump"
      echo "DECOMPILE side=$name tool=objdump dump=$name.objdump" | tee -a "$report"
      if command -v llvm-objdump >/dev/null 2>&1; then
        llvm-objdump -d "$obj" > "$lldump" || true
        if [[ -s "$lldump" ]]; then
          echo "DECOMPILE side=$name tool=llvm-objdump dump=$name.llvm-objdump" | tee -a "$report"
        fi
      fi
    }

    compile_c() {
      local name="$1"
      local compiler="$2"
      local src="$3"
      local label="$4"
      local obj="work/dumps/$name.o"
      if ! command -v "$compiler" >/dev/null 2>&1; then
        echo "DELTA side=$label compiler=$label object=$name.o section= function= status=not-sampled reason=compiler-absent" | tee -a "$report"
        return 0
      fi
      if "$compiler" $flags -c "$src" -o "$obj" 2> "work/dumps/$name.compile.err"; then
        echo "COMPILE side=$label compiler=$label object=$name.o status=ok" | tee -a "$report"
        sha256sum "$obj" | awk -v n="$name" '{print "object-sha256 side=" n " " $1}' | tee -a "$report"
        decompile_obj "$name" "$obj"
        if [[ "$compiler" == "ccomp" ]]; then
          if ccomp -S $flags "$src" -o "work/dumps/$name.ccomp-s" 2>> "work/dumps/$name.compile.err"; then
            echo "DECOMPILE side=$name tool=ccomp-S dump=$name.ccomp-s" | tee -a "$report"
          fi
        fi
      else
        echo "DELTA side=$label compiler=$label object=$name.o section= function= status=not-sampled reason=compile-failed" | tee -a "$report"
        cat "work/dumps/$name.compile.err" >> "$report" || true
      fi
    }

    extract_fn() {
      local dump="$1"
      local fn="$2"
      local dest="$3"
      awk -v fn="$fn" '
        index($0, "<" fn ">:") { p=1; print; next }
        p && $0 ~ /^[0-9a-fA-F]+ </ { exit }
        p { print }
      ' "$dump" > "$dest"
    }

    echo_cmp() {
      local label="$1"
      local a="$2"
      local b="$3"
      if [[ ! -f "$a" || ! -f "$b" ]]; then
        echo "$label:not-sampled" | tee -a "$report"
        return 0
      fi
      if cmp -s "$a" "$b"; then
        echo "$label:0" | tee -a "$report"
      else
        echo "$label:1" | tee -a "$report"
      fi
    }

    emit_text_only() {
      local obj="$1"
      local dest="$2"
      if [[ ! -f "$obj" ]]; then
        return 0
      fi
      objcopy -O binary -j .text "$obj" "$dest"
    }

    # Lean-rules dest-emit C compiled so it can be decompiled. Vehicle is $CC.
    # That is a vehicle, not a claim Lean emitted the object.
    # Dest-emit and named compilers share slake_freestanding.c so STT_FILE
    # is the same compile-unit basename, not emit.c.
    compile_c lean-symbolic-emit "$CC" work/compile-unit/slake_freestanding.c lean-symbolic-emit
    compile_c ccomp ccomp work/compile-unit/slake_freestanding.c ccomp
    compile_c gcc gcc work/compile-unit/slake_freestanding.c gcc
    compile_c clang clang work/compile-unit/slake_freestanding.c "clang/LLVM"
    compile_c cc "$CC" work/compile-unit/slake_freestanding.c cc
    # dest-out from the same basename. Overwrite compile-unit contents only.
    cp "$out_h" work/compile-unit/slake_freestanding.h
    cp "$out_c" work/compile-unit/slake_freestanding.c
    compile_c dest-out "$CC" work/compile-unit/slake_freestanding.c dest-out

    echo "compile-unit basename=slake_freestanding.c dest-emit and dest-out share STT_FILE" | tee -a "$report"
    echo_cmp CMP_C work/emit.c work/out.c
    echo_cmp CMP_H work/slake_freestanding.h work/out.h
    echo_cmp CMP_EMIT_OUT work/dumps/lean-symbolic-emit.o work/dumps/dest-out.o
    echo_cmp CMP_GCC_CC work/dumps/gcc.o work/dumps/cc.o
    echo_cmp CMP_GCC_CLANG work/dumps/gcc.o work/dumps/clang.o
    echo_cmp CMP_CC_CLANG work/dumps/cc.o work/dumps/clang.o
    emit_text_only work/dumps/lean-symbolic-emit.o work/dumps/lean-symbolic-emit.text
    emit_text_only work/dumps/dest-out.o work/dumps/dest-out.text
    echo_cmp CMP_EMIT_OUT_TEXT_ONLY work/dumps/lean-symbolic-emit.text work/dumps/dest-out.text
    emit_text_only work/dumps/gcc.o work/dumps/gcc.text
    emit_text_only work/dumps/cc.o work/dumps/cc.text
    echo_cmp CMP_GCC_CC_TEXT_ONLY work/dumps/gcc.text work/dumps/cc.text
    emit_text_only work/dumps/clang.o work/dumps/clang.text
    echo_cmp CMP_GCC_CLANG_TEXT_ONLY work/dumps/gcc.text work/dumps/clang.text
    if command -v ccomp >/dev/null 2>&1; then
      echo "CCOMP_PATH_PRESENT" | tee -a "$report"
    else
      echo "CCOMP_PATH_ABSENT" | tee -a "$report"
    fi
    if command -v readelf >/dev/null 2>&1; then
      for name in lean-symbolic-emit dest-out gcc clang cc; do
        if [[ -f "work/dumps/$name.o" ]]; then
          echo "STT_FILE object=$name.o" | tee -a "$report"
          readelf -s "work/dumps/$name.o" | grep FILE | tee -a "$report" || true
        fi
      done
    fi

    if [[ ! -s work/dumps/lean-symbolic-emit.objdump ]]; then
      echo "delta-reconciliation: missing Lean-rules decompile dump" | tee -a "$report"
      exit 1
    fi
    if [[ ! -s work/dumps/dest-out.objdump ]]; then
      echo "delta-reconciliation: missing dest-out decompile dump" | tee -a "$report"
      exit 1
    fi

    compiled=()
    for name in gcc clang cc ccomp; do
      if [[ -f "work/dumps/$name.o" ]]; then
        compiled+=("$name")
      fi
    done

    fn_names=()
    for dump in work/dumps/lean-symbolic-emit.objdump work/dumps/dest-out.objdump work/dumps/gcc.objdump work/dumps/clang.objdump work/dumps/cc.objdump work/dumps/ccomp.objdump; do
      [[ -f "$dump" ]] || continue
      while IFS= read -r fn; do
        [[ -z "$fn" ]] && continue
        already=0
        for e in "''${fn_names[@]+"''${fn_names[@]}"}"; do
          if [[ "$e" == "$fn" ]]; then
            already=1
            break
          fi
        done
        if [[ "$already" -eq 0 ]]; then
          fn_names+=("$fn")
        fi
      done < <(grep -oE '<[^>]+>:' "$dump" | tr -d '<>:' || true)
    done

    compare_pair() {
      local a="$1"
      local b="$2"
      local pair="$3"
      local oa="work/dumps/$a.o"
      local ob="work/dumps/$b.o"
      if [[ ! -f "$oa" ]]; then
        echo "DELTA pair=$pair object=$a.o section= function= status=not-sampled reason=missing-$a" | tee -a "$report"
        return 0
      fi
      if [[ ! -f "$ob" ]]; then
        echo "DELTA pair=$pair object=$b.o section= function= status=not-sampled reason=missing-$b" | tee -a "$report"
        return 0
      fi
      if cmp -s "$oa" "$ob"; then
        echo "DELTA pair=$pair object=$a.o-vs-$b.o section=.text function= status=bytes-match" | tee -a "$report"
      else
        echo "DELTA pair=$pair object=$a.o-vs-$b.o section=.text function= status=bytes-differ" | tee -a "$report"
        echo "--- $a.objdump vs $b.objdump ---" >> "$deltas"
        diff -u "work/dumps/$a.objdump" "work/dumps/$b.objdump" >> "$deltas" || true
      fi
      local fn
      for fn in "''${fn_names[@]+"''${fn_names[@]}"}"; do
        local fa="work/fn/''${pair}-''${fn}-a.txt"
        local fb="work/fn/''${pair}-''${fn}-b.txt"
        extract_fn "work/dumps/$a.objdump" "$fn" "$fa"
        extract_fn "work/dumps/$b.objdump" "$fn" "$fb"
        if [[ ! -s "$fa" && ! -s "$fb" ]]; then
          continue
        fi
        if [[ ! -s "$fa" ]]; then
          echo "DELTA pair=$pair object=$a.o-vs-$b.o section=.text function=$fn status=not-sampled reason=missing-in-$a" | tee -a "$report"
          continue
        fi
        if [[ ! -s "$fb" ]]; then
          echo "DELTA pair=$pair object=$a.o-vs-$b.o section=.text function=$fn status=not-sampled reason=missing-in-$b" | tee -a "$report"
          continue
        fi
        if cmp -s "$fa" "$fb"; then
          echo "DELTA pair=$pair object=$a.o-vs-$b.o section=.text function=$fn status=bytes-match" | tee -a "$report"
        else
          echo "DELTA pair=$pair object=$a.o-vs-$b.o section=.text function=$fn status=bytes-differ" | tee -a "$report"
        fi
      done
    }

    compare_pair lean-symbolic-emit gcc lean-symbolic-emit-vs-gcc
    compare_pair lean-symbolic-emit clang lean-symbolic-emit-vs-clang
    compare_pair lean-symbolic-emit cc lean-symbolic-emit-vs-cc
    compare_pair lean-symbolic-emit ccomp lean-symbolic-emit-vs-ccomp
    compare_pair lean-symbolic-emit dest-out lean-symbolic-emit-vs-dest-out

    all_match=1
    if [[ ! -f work/dumps/lean-symbolic-emit.o ]]; then
      all_match=0
    fi
    if [[ "''${#compiled[@]}" -lt 1 ]]; then
      all_match=0
    fi
    for name in dest-out "''${compiled[@]+"''${compiled[@]}"}"; do
      if [[ ! -f "work/dumps/$name.o" ]]; then
        all_match=0
        continue
      fi
      if ! cmp -s "work/dumps/lean-symbolic-emit.o" "work/dumps/$name.o"; then
        all_match=0
      fi
    done
    if [[ "$all_match" -eq 1 ]]; then
      echo "BYTE_IDENTITY measured_all_sampled_objects_match=true claimed=false" | tee -a "$report"
    else
      echo "BYTE_IDENTITY measured_all_sampled_objects_match=false claimed=false" | tee -a "$report"
    fi
    echo "sampled_compilers: ''${compiled[*]}" | tee -a "$report"
    echo "lean-symbolic-emit decompiled; dest-out decompiled; compilers decompiled" | tee -a "$report"
    cat "$report"
    runHook postBuild
  '';
  installPhase = ''
    runHook preInstall
    mkdir -p "$out/dumps"
    cp work/report.txt "$out/report.txt"
    cp work/deltas.txt "$out/deltas.txt"
    cp work/DeltaReconciliation.lean "$out/DeltaReconciliation.lean"
    cp work/SymbolicEmitDecompile.lean "$out/SymbolicEmitDecompile.lean"
    if ls work/dumps/* >/dev/null 2>&1; then
      cp work/dumps/* "$out/dumps/" || true
    fi
    echo "delta-reconciliation: Lean-rules and compiler dumps; byte identity not claimed" > "$out/ok"
    cat "$out/report.txt" >> "$out/ok"
    runHook postInstall
  '';
}
