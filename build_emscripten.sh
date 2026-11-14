#!/usr/bin/env bash
# Builds cadical for wasm in its own build-wasm/ (the native build/ stays) and
# installs it into $EMINSTALL. Run from anywhere, after source ~/emscripten.sh.
set -euo pipefail
REPO="$(cd "$(dirname "$(readlink -f "$0")")/." && pwd)"
SAT_DIR="$(cd "$REPO/.." && pwd)"
mkdir -p "$REPO/build-wasm"
cd "$REPO/build-wasm"
emcmake cmake -DCMAKE_BUILD_TYPE=Release -DBUILD_SHARED_LIBS=OFF \
    -DCMAKE_INSTALL_PREFIX="${EMINSTALL}" -DENABLE_TESTING=OFF \
    "$REPO"
emmake make -j"$(nproc)"
emmake make install
