#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD_DIR="$ROOT/build/nasm-course"
SOURCE_DIR="$ROOT/courses/nasm-x86-64/examples"

command -v nasm >/dev/null 2>&1 || {
    echo "Error: nasm is required." >&2
    exit 1
}
command -v ld >/dev/null 2>&1 || {
    echo "Error: GNU ld is required." >&2
    exit 1
}

mkdir -p "$BUILD_DIR"

nasm -f elf64 -Wall -Werror \
    "$SOURCE_DIR/01_source_anatomy.asm" \
    -o "$BUILD_DIR/01_source_anatomy.o"

ld -o "$BUILD_DIR/01_source_anatomy" \
    "$BUILD_DIR/01_source_anatomy.o"

echo "NASM course examples built successfully."
