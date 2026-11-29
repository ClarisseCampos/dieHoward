#!/usr/bin/env bash
set -e

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$PROJECT_DIR"

export PYTHONPATH="$PROJECT_DIR"
export PYTHONUTF8=1
export PYTHONIOENCODING=utf-8

BIN_RELEASE="$PROJECT_DIR/gui/src-tauri/target/release/gui"
BIN_DEBUG="$PROJECT_DIR/gui/src-tauri/target/debug/gui"

if [ -x "$BIN_RELEASE" ]; then
    exec "$BIN_RELEASE" "$@"
elif [ -x "$BIN_DEBUG" ]; then
    exec "$BIN_DEBUG" "$@"
else
    echo "Binário da interface não encontrado. Compile em gui/ com: cargo tauri build --no-bundle"
    read -rp "Pressione Enter para sair..."
    exit 1
fi
