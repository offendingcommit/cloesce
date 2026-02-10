Build all Cloesce components. Run the build script at `.claude/scripts/build.sh` which compiles:
1. The ORM crate to `wasm32-unknown-unknown`
2. The Generator crate to `wasm32-wasip1`
3. The TypeScript CLI (tsc + WASM module copy)

If the build fails, read the error output carefully and fix the issue. For Rust compilation errors, check the relevant crate under `src/orm/` or `src/generator/`. For TypeScript errors, check `src/ts/`.
