#!/usr/bin/env bash
# Simulate the full CI pipeline locally (mirrors .github/workflows/ci.yml)
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"

echo "===== CI Pipeline ====="

echo ""
echo "--- ORM: fmt + clippy + build + test ---"
cd "$ROOT/src/orm"
cargo fmt -- --check
cargo clippy --all-targets --all-features -- -D warnings
cargo build --target wasm32-unknown-unknown --release
cargo test

echo ""
echo "--- Generator: fmt + clippy + build + test ---"
cd "$ROOT/src/generator"
cargo fmt -- --check
cargo clippy --all-targets --all-features -- -D warnings
cargo build --release
cargo build --target wasm32-wasip1 --release
cargo test

echo ""
echo "--- TypeScript: install + format + typecheck + build + test ---"
cd "$ROOT/src/ts"
npm install
npm run format -- --check
npm run typecheck
npm run build
npm test

echo ""
echo "--- E2E: install + format + test ---"
cd "$ROOT/tests/e2e"
npm install
npm run format -- --check
npm test

echo ""
echo "--- Regression tests ---"
cd "$ROOT/tests/regression"
cargo run --bin regression -- --check

echo ""
echo "===== CI Pipeline Complete ====="
