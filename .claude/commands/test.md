Run the full Cloesce test suite. Execute `.claude/scripts/test.sh` which runs all test suites:
1. TypeScript unit tests (`src/ts/` via vitest)
2. ORM unit tests (`src/orm/` via cargo test)
3. Generator unit tests (`src/generator/` via cargo test)
4. Regression snapshot tests (`tests/regression/`)
5. End-to-end tests (`tests/e2e/` via vitest + miniflare)

If any suite fails, investigate the failure and fix the issue. For regression test failures, compare the actual output against the expected snapshots in `tests/regression/`.
