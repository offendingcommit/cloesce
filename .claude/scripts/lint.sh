#!/usr/bin/env bash
# Run all linters across the monorepo
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
FAILED=0

check() {
    local name="$1"
    shift
    echo "==> $name..."
    if "$@"; then
        echo "    OK: $name"
    else
        echo "    FAIL: $name"
        FAILED=1
    fi
}

# Rust
check "cargo fmt (ORM)" bash -c "cd '$ROOT/src/orm' && cargo fmt -- --check"
check "cargo clippy (ORM)" bash -c "cd '$ROOT/src/orm' && cargo clippy --all-targets --all-features -- -D warnings"
check "cargo fmt (Generator)" bash -c "cd '$ROOT/src/generator' && cargo fmt -- --check"
check "cargo clippy (Generator)" bash -c "cd '$ROOT/src/generator' && cargo clippy --all-targets --all-features -- -D warnings"

# TypeScript
check "prettier (src/ts)" bash -c "cd '$ROOT/src/ts' && npm run format -- --check"
check "oxlint (src/ts)" bash -c "cd '$ROOT/src/ts' && npx oxlint ."
check "typecheck (src/ts)" bash -c "cd '$ROOT/src/ts' && npm run typecheck"
check "prettier (tests/e2e)" bash -c "cd '$ROOT/tests/e2e' && npm run format -- --check"
check "oxlint (tests/e2e)" bash -c "cd '$ROOT/tests/e2e' && npx oxlint ."

if [ "$FAILED" -ne 0 ]; then
    echo "==> Some lint checks failed."
    exit 1
fi

echo "==> All lint checks passed."
