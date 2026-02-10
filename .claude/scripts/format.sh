#!/usr/bin/env bash
# Format all code across the monorepo (Rust + TypeScript)
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"

echo "==> Formatting TypeScript (src/ts)..."
cd "$ROOT/src/ts"
npm run format:fix

echo "==> Formatting Rust ORM..."
cd "$ROOT/src/orm"
cargo fmt --all

echo "==> Formatting Rust Generator..."
cd "$ROOT/src/generator"
cargo fmt --all

echo "==> Formatting E2E tests..."
cd "$ROOT/tests/e2e"
npm run format:fix

echo "==> Formatting Regression tests..."
cd "$ROOT/tests/regression"
cargo fmt --all

echo "==> All formatting complete."
