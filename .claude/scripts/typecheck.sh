#!/usr/bin/env bash
# Run TypeScript type checking (tsc --noEmit)
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"

echo "==> Type checking src/ts..."
cd "$ROOT/src/ts"
npm run typecheck

echo "==> Type check passed."
