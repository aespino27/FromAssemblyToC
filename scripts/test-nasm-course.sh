#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD_DIR="$ROOT/build/nasm-course"
EXPECTED="NASM source becomes an executable."

bash "$ROOT/scripts/build-nasm-course.sh"

set +e
actual="$("$BUILD_DIR/01_source_anatomy")"
status=$?
set -e

if [[ "$actual" != "$EXPECTED" ]]; then
    printf 'FAIL: module 01 output mismatch\nExpected: %s\nActual:   %s\n' \
        "$EXPECTED" "$actual" >&2
    exit 1
fi

if [[ "$status" -ne 0 ]]; then
    echo "FAIL: module 01 returned status $status" >&2
    exit 1
fi

echo "All NASM course checks passed."
