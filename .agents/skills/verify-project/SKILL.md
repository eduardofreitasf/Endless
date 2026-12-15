---
name: verify-project
description: Run the full Endless verification suite (fourmolu lint, cabal build, cabal test, cabal haddock, and docs literate Haskell check).
---

# Verify Project

Use this skill before opening a PR, cutting a release, or finishing a multi-file change.

## Checklist

Run the following checks from the repository root:

1. **Format check**: `make lint` (`fourmolu --mode check` over `lib/` and `test/`).
2. **Build**: `make build` (`cabal build` with `-Wall`).
3. **Tests**: `make test` (`cabal test` — HUnit + QuickCheck).
4. **Haddock**: `make haddock` (`cabal haddock`).
5. **Literate report check**: `make docs-check` (`make -C docs check`, and `make docs` if building the PDF).

Report any warnings, test failures, formatting diffs, or LaTeX/`lhs2TeX` errors concisely with file paths and line numbers.
