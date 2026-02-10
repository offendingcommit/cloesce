Run all linters and formatters in check mode. Execute `.claude/scripts/lint.sh` which checks:
- Rust: `cargo fmt --check` and `cargo clippy -D warnings` for both `src/orm/` and `src/generator/`
- TypeScript: `prettier --check`, `oxlint`, and `tsc --noEmit` for `src/ts/`
- E2E: `prettier --check` and `oxlint` for `tests/e2e/`

If any check fails, run `.claude/scripts/format.sh` to auto-fix formatting, then address any remaining clippy/oxlint/type errors manually.
