# Cloesce - Data-First Compiler for Cloudflare

## Project Overview

Cloesce (Cloudflare + Coalesce) is a data-first compiler that builds full-stack applications on Cloudflare. Developers define **Models** as decorated TypeScript classes, and the compiler deterministically generates cloud infrastructure, database schemas (D1), backend services (Workers), and client code from those definitions.

**Version**: 0.1.0-alpha
**License**: Apache 2.0
**Node**: >=18.17
**Rust Edition**: 2024

## Architecture

The compiler has three main components:

1. **Frontend (TypeScript)** - `src/ts/`: CLI entry point, IDL extraction from `.cloesce.ts` files via `ts-morph`, and the runtime (Router + ORM). Outputs `cidl.pre.json`.
2. **Generator (Rust -> WASM)** - `src/generator/`: Semantic analysis of the CIDL, code generation for Workers and client code, wrangler config generation. Compiled to `wasm32-wasip1`.
3. **ORM (Rust -> WASM)** - `src/orm/`: Cloudflare D1 ORM using `sea-query`, compiled to `wasm32-unknown-unknown`.

### Compilation Pipeline
```
*.cloesce.ts --> [Extractor] --> cidl.pre.json --> [Generator] --> cidl.json + workers.ts + client.ts
                                                              --> [Migrations] --> *.sql
```

## Repository Layout

```
src/
  ts/              # TypeScript CLI & runtime (cmd-ts, ts-morph, wrangler)
    src/cli.ts     # Main CLI entry point
    src/extractor/ # Model extraction from TypeScript AST
    src/router/    # HTTP request routing runtime
    src/ui/        # Backend utilities
    tests/         # Vitest unit tests
  generator/       # Rust code generation workspace (8 crates)
    cli/           # Generator CLI binary
    ast/           # AST definitions (shared types)
    semantic/      # Semantic analysis pass
    client/        # Client code generator
    workers/       # Workers code generator
    migrations/    # Database migration generator
    wrangler/      # Wrangler config generator
  orm/             # Rust D1 ORM (WASM library)
tests/
  regression/      # Snapshot-based regression tests (Rust)
  e2e/             # End-to-end tests (Vitest + miniflare)
docs/              # mdbook documentation
examples/weather/  # Example project
proposals/         # RFC-style proposals
```

## CLI Commands

The `cloesce` CLI (`src/ts/src/cli.ts`) provides:

- `cloesce compile` - Full compilation pipeline (extract + generate)
- `cloesce extract [--project-name] [--in] [--out]` - Extract models from `.cloesce.ts` files into `cidl.pre.json`
- `cloesce migrate <name>` - Generate database migrations from CIDL changes

Configuration is via `cloesce.config.json`:
```json
{
  "paths": ["./src/data"],
  "projectName": "my-app",
  "outPath": ".generated",
  "workersUrl": "http://localhost:8787",
  "migrationsPath": "./migrations"
}
```

## Build & Development

### Quick Reference

| Task | Command |
|------|---------|
| Build everything | `make build` |
| Test everything | `make test` |
| Format everything | `make format` |
| Full pipeline | `make all` (format + build + test) |

### Build Details

- **ORM**: `cd src/orm && cargo build --target wasm32-unknown-unknown --release`
- **Generator**: `cd src/generator && cargo build --target wasm32-wasip1 --release`
- **TypeScript**: `cd src/ts && npm run build` (compiles TS + copies WASM modules)

### Testing

| Suite | Location | Runner | Command |
|-------|----------|--------|---------|
| TS Unit | `src/ts/` | vitest | `cd src/ts && npm test` |
| ORM Unit | `src/orm/` | cargo | `cd src/orm && cargo test` |
| Generator Unit | `src/generator/` | cargo | `cd src/generator && cargo test` |
| Regression | `tests/regression/` | cargo | `cd tests/regression && cargo run --bin regression -- --check` |
| E2E | `tests/e2e/` | vitest + miniflare | `cd tests/e2e && npm test` |

Regression snapshot management:
- `cargo run --bin regression` - Run with auto-update
- `cargo run --bin regression -- --check` - Fail if snapshots differ
- `cargo run --bin regression -- --fixture <name>` - Test specific fixture
- `cargo run --bin update` - Update snapshots
- `cargo run --bin update -- -d` - Delete snapshots

### Linting & Formatting

- **Rust**: `cargo fmt --all` (formatting), `cargo clippy --all-targets --all-features -- -D warnings` (linting)
- **TypeScript**: `prettier --write .` (formatting), `npx oxlint .` (linting)
- **Type checking**: `cd src/ts && npm run typecheck` (tsc --noEmit)

Pre-push hooks are defined in `.pre-commit-config.yaml` and enforce formatting + clippy + oxlint.

## Wrapper Scripts

Convenience scripts are available in `.claude/scripts/`:

| Script | Purpose |
|--------|---------|
| `build.sh` | Build all components (ORM WASM + Generator WASM + TypeScript) |
| `test.sh` | Run all test suites with individual status reporting |
| `format.sh` | Format all code (Rust + TypeScript) |
| `lint.sh` | Run all linters (clippy + oxlint + prettier check + typecheck) |
| `typecheck.sh` | TypeScript type checking only |
| `regression.sh` | Run regression tests with optional fixture targeting |

## Documentation

- **User docs**: https://cloesce.pages.dev (mdbook)
- **TypeScript API**: https://cloesce-ts.pages.dev (typedoc)
- **Source repo**: https://github.com/bens-schreiber/cloesce
- **Discord**: https://discord.gg/saVTbcGHwF

See `.claude/docs.md` for a full index of documentation chapters with direct links.

## Key Conventions

- Model files use the `.cloesce.ts` extension
- The CIDL intermediate representation is JSON (`cidl.pre.json` before semantic analysis, `cidl.json` after)
- Generated output defaults to `.generated/` directory
- WASM modules are the distribution mechanism for Rust components
- Contributions require discussion first, then RFC proposal for significant changes
- Two reviewer approvals needed for merge
- All features/fixes must include tests
