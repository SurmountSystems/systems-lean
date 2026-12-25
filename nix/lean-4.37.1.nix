# SPDX-License-Identifier: Unlicense
# Upstream Lean 4.37.1, built by Nix so the interpreter is in the store.
# Shared by slake-bootstrap and product-wire-write. Do not rebuild lean4.
# Derivation attributes match the former inline copy in slake-bootstrap.nix.
# The sandbox stays on. Do not set a no-chroot attribute, and do not fetch
# the linux release tarball.
#
# The compiler source is leanprover/lean4 tag v4.37.1, the same pin as
# src/systems/lean-toolchain. It is not the nixpkgs lean 4.30.0 package.
# GMP 6.3.0, OpenSSL 3, and LibUV come from nixpkgs. USE_MIMALLOC is off
# so CMake does not clone mimalloc. leantar 0.1.20 is on PATH so CMake
# does not download it. Root CMakeLists.txt still clones cadical unless
# CADICAL, CADICAL_LIB, and CADICAL_INCLUDE_DIR are all set. nixpkgs
# cadical 2.1.3 is the wrong tag and does not set CADICAL_LIB. postPatch
# copies fetched tag rel-3.0.1 instead of that clone.
# There is no LEAN4LEAN or USE_LEAN4LEAN option. EXCLUDE_FROM_ALL does
# not skip the configure-time git check. lean4lean tag lean4-bundle-4.35
# is fetched, and postPatch copies that tree only if the target is built.
# nanoda, con-leche, and con-ron are not part of ALL, so postPatch drops
# their git clones and does not fetch them. The LibUV git clone is only
# in the Emscripten branch. Linux configure uses find_package(LibUV).
{ pkgs }:
let
  # nixpkgs cadical 2.1.3 is the wrong tag for Lean 4.37.1 (rel-3.0.1).
  # It stays on PATH. It does not set CADICAL_LIB, so configure still
  # enters the ExternalProject. The fetched tree is cadicalSrc.
  # Checks are off so a flaky cadical test cannot fail the bootstrap.
  cadical213 = (pkgs.cadical.override { version = "2.1.3"; }).overrideAttrs (_old: {
    doCheck = false;
  });

  # readelf -l: static-pie, no PT_INTERP, no NEEDED libs. Copy it.
  # Do not patchelf. pkgs.leangz is 0.1.19 and is the wrong version.
  leantar = pkgs.stdenv.mkDerivation {
    pname = "leantar";
    version = "0.1.20";
    src = pkgs.fetchzip {
      url = "https://github.com/digama0/leangz/releases/download/v0.1.20/leantar-v0.1.20-x86_64-unknown-linux-musl.tar.gz";
      hash = "sha256-zz6zDl07qKplGsi04YhKnOFyF3Xz4jzNQ2fW7m4imR8=";
    };
    dontConfigure = true;
    dontBuild = true;
    dontFixup = true;
    installPhase = ''
      runHook preInstall
      mkdir -p "$out/bin"
      cp leantar "$out/bin/leantar"
      chmod 755 "$out/bin/leantar"
      runHook postInstall
    '';
  };

  # Same tag in src/CMakeLists.txt and stage0/src/CMakeLists.txt.
  # Nested stage cmake does not receive the root cmakeFlags, so postPatch
  # writes this store path into both lists. make all does not build it.
  lean4leanSrc = pkgs.fetchFromGitHub {
    owner = "Kha";
    repo = "lean4lean";
    tag = "lean4-bundle-4.35";
    hash = "sha256-VTxvXgJrHeY4ZFRHuyCVFS+iMhTIgTn2h9CWK3BuA9k=";
  };

  # Root CMakeLists.txt ExternalProject, tag rel-3.0.1. Nested stage
  # cmake does not receive a CADICAL_LIB flag, so postPatch writes this
  # store path into the root list only. make builds it from that tree.
  cadicalSrc = pkgs.fetchFromGitHub {
    owner = "arminbiere";
    repo = "cadical";
    tag = "rel-3.0.1";
    hash = "sha256-oHebG9VBtEnxmBpfP6A/f/UNIx2AXbLPs0NHPoNlZfY=";
  };
in
pkgs.stdenv.mkDerivation {
  pname = "lean4";
  version = "4.37.1";

  src = pkgs.fetchFromGitHub {
    owner = "leanprover";
    repo = "lean4";
    tag = "v4.37.1";
    hash = "sha256-hQrGbXoGd6/j2taKTGeY3XQ+clK5YFHYPHoQhDgBZms=";
  };

  # Copy lean4lean into the external-project source dir, which is under
  # the build tree, not the store. Copy cadical the same way into the
  # root list. Drop git clones that configure would evaluate. LibUV
  # stays in the unevaluated Emscripten branch.
  postPatch = ''
    lean4lean_src=${lean4leanSrc}
    cadical_src=${cadicalSrc}
    rewrite_cmake() {
      srcfile="$1"
      tmpfile="$srcfile.rewritten"
      awk -v lean4lean_src="$lean4lean_src" -v cadical_src="$cadical_src" '
        function drop_git_tag() {
          if ((getline nxt) > 0) {
            if (nxt ~ /^[[:space:]]*GIT_TAG[[:space:]]/) {
              return
            }
            print nxt
          }
        }
        /^[[:space:]]*GIT_REPOSITORY https:\/\/github.com\/Kha\/lean4lean$/ {
          print "    DOWNLOAD_COMMAND ''${CMAKE_COMMAND} -E copy_directory " lean4lean_src " <SOURCE_DIR>"
          print "    UPDATE_COMMAND \"\""
          drop_git_tag()
          next
        }
        /^[[:space:]]*GIT_REPOSITORY https:\/\/github.com\/arminbiere\/cadical$/ {
          print "    DOWNLOAD_COMMAND ''${CMAKE_COMMAND} -E copy_directory " cadical_src " <SOURCE_DIR>"
          print "    UPDATE_COMMAND \"\""
          drop_git_tag()
          next
        }
        /^[[:space:]]*GIT_REPOSITORY https:\/\/github.com\/(ammkrn\/nanoda_lib|leanprover\/con-leche|leanprover\/con-ron|leanprover\/lean-beam)$/ {
          print "    DOWNLOAD_COMMAND ''${CMAKE_COMMAND} -E echo \"not part of ALL\""
          print "    UPDATE_COMMAND \"\""
          drop_git_tag()
          next
        }
        /^[[:space:]]*GIT_SUBMODULES ""$/ {
          next
        }
        { print }
      ' "$srcfile" > "$tmpfile"
      mv "$tmpfile" "$srcfile"
    }
    rewrite_cmake src/CMakeLists.txt
    rewrite_cmake stage0/src/CMakeLists.txt
    rewrite_cmake CMakeLists.txt
    for f in src/CMakeLists.txt stage0/src/CMakeLists.txt; do
      if grep -q "GIT_REPOSITORY https://github.com/Kha/lean4lean" "$f" \
        || grep -q "GIT_REPOSITORY https://github.com/ammkrn/nanoda_lib" "$f" \
        || grep -q "GIT_REPOSITORY https://github.com/leanprover/con-leche" "$f" \
        || grep -q "GIT_REPOSITORY https://github.com/leanprover/con-ron" "$f" \
        || grep -q "GIT_REPOSITORY https://github.com/leanprover/lean-beam" "$f"; then
        echo "git clone still present in $f" >&2
        exit 1
      fi
      if ! grep -q "copy_directory $lean4lean_src" "$f"; then
        echo "lean4lean source path missing in $f" >&2
        exit 1
      fi
    done
    if grep -q "GIT_REPOSITORY https://github.com/arminbiere/cadical" CMakeLists.txt; then
      echo "git clone still present in CMakeLists.txt" >&2
      exit 1
    fi
    if ! grep -q "copy_directory $cadical_src" CMakeLists.txt; then
      echo "cadical source path missing in CMakeLists.txt" >&2
      exit 1
    fi
  '';

  preConfigure = ''
    patchShebangs stage0/src/bin src/bin
  '';

  postConfigure = ''
    unset enableParallelBuilding
    unset enableParallelInstalling
    unset CMAKE_BUILD_PARALLEL_LEVEL
  '';

  nativeBuildInputs = [
    pkgs.cmake
    pkgs.pkg-config
    cadical213
    leantar
  ];

  buildInputs = [
    pkgs.gmp
    pkgs.libuv
    pkgs.openssl
  ];

  cmakeFlags = [
    "-DUSE_GITHASH=OFF"
    "-DINSTALL_LICENSE=OFF"
    "-DINSTALL_CADICAL=OFF"
    "-DCCACHE=OFF"
    "-DLLVM=OFF"
    "-DUSE_MIMALLOC=OFF"
  ];

  enableParallelBuilding = false;
  doCheck = false;
}
