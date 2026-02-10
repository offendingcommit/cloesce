#!/usr/bin/env bash
# Run regression tests with optional fixture targeting
# Usage:
#   ./regression.sh              # Run all regression tests (check mode)
#   ./regression.sh --fixture X  # Run specific fixture
#   ./regression.sh --update     # Update all snapshots
#   ./regression.sh --delete     # Delete all snapshots
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$ROOT/tests/regression"

case "${1:-check}" in
    --update)
        echo "==> Updating regression snapshots..."
        cargo run --bin update
        ;;
    --delete)
        echo "==> Deleting regression snapshots..."
        cargo run --bin update -- -d
        ;;
    --fixture)
        if [ -z "${2:-}" ]; then
            echo "Error: --fixture requires a name argument"
            exit 1
        fi
        echo "==> Running regression for fixture: $2..."
        cargo run --bin regression -- --fixture "$2"
        ;;
    check|"")
        echo "==> Running regression tests (check mode)..."
        cargo run --bin regression -- --check
        ;;
    *)
        echo "Usage: $0 [--update|--delete|--fixture <name>|check]"
        exit 1
        ;;
esac

echo "==> Done."
