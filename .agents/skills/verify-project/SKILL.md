---
name: verify-project
description: Run the full Endless verification suite (fourmolu lint, -Werror cabal build, cabal test, cabal haddock, and docs literate Haskell check across all sections).
---

# Verify Project

Use this skill before opening a PR, cutting a release, or finishing any change.

## Checklist

Run the following checks from the repository root:

1. **Format check**: `make lint` (`fourmolu --mode check` over `lib/` and `test/`).
2. **Strict zero-warning build**: `cabal build all --ghc-options="-Werror"`.
3. **Tests**: `cabal test all --test-show-details=direct` (HUnit + QuickCheck).
4. **Haddock**: `make haddock` (`cabal haddock`).
5. **Literate report type-check**: `make docs-check` (`ghc -fno-code -i../lib` over `report.lhs` and all real sections in `docs/sections/`).
6. **PDF build (when `lhs2TeX` is installed locally)**: `make docs` (always verified in GitHub Actions CI as well).

Report any warnings, test failures, formatting diffs, or LaTeX/`lhs2TeX` errors concisely with file paths and line numbers.
