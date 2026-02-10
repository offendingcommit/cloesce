#!/usr/bin/env bash
# Install dependencies and verify toolchain for Cloesce development
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"

echo "==> Checking Rust toolchain..."
rustc --version
cargo --version

echo "==> Checking WASM targets..."
rustup target list --installed | grep -q wasm32-unknown-unknown || {
    echo "    Adding wasm32-unknown-unknown target..."
    rustup target add wasm32-unknown-unknown
}
rustup target list --installed | grep -q wasm32-wasip1 || {
    echo "    Adding wasm32-wasip1 target..."
    rustup target add wasm32-wasip1
}

echo "==> Checking Node.js..."
node --version
npm --version

echo "==> Installing TypeScript dependencies (src/ts)..."
cd "$ROOT/src/ts"
npm install

echo "==> Installing E2E test dependencies..."
cd "$ROOT/tests/e2e"
npm install

echo "==> Setup complete. Run 'make build' to build the project."
