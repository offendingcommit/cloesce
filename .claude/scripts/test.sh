#!/usr/bin/env bash
# Run all Cloesce test suites with individual status reporting
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
FAILED=0

run_suite() {
    local name="$1"
    shift
    echo "==> Running $name..."
    if "$@"; then
        echo "    PASS: $name"
    else
        echo "    FAIL: $name"
        FAILED=1
    fi
}

run_suite "TypeScript unit tests" bash -c "cd '$ROOT/src/ts' && npm test"
run_suite "ORM unit tests" bash -c "cd '$ROOT/src/orm' && cargo test"
run_suite "Generator unit tests" bash -c "cd '$ROOT/src/generator' && cargo test"
run_suite "Regression tests" bash -c "cd '$ROOT/tests/regression' && cargo run --bin regression -- --check"
run_suite "E2E tests" bash -c "cd '$ROOT/tests/e2e' && npm test"

if [ "$FAILED" -ne 0 ]; then
    echo "==> Some test suites failed."
    exit 1
fi

echo "==> All test suites passed."
