#!/usr/bin/env bash
# Build all Cloesce components: ORM (WASM) + Generator (WASM) + TypeScript CLI
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"

echo "==> Building ORM (wasm32-unknown-unknown)..."
cd "$ROOT/src/orm"
cargo build --target wasm32-unknown-unknown --release

echo "==> Building Generator (wasm32-wasip1)..."
cd "$ROOT/src/generator"
cargo build --target wasm32-wasip1 --release

echo "==> Building TypeScript CLI..."
cd "$ROOT/src/ts"
npm run build

echo "==> Build complete."
