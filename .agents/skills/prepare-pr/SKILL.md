---
name: prepare-pr
description: Run Endless verification gates, CodeRabbit local review, Conventional Commit checks, and prepare a PR linked to its GitHub Issue.
---

# Prepare Pull Request

Use this skill when a feature branch for a single GitHub Issue is ready for review and merge.

## Steps

1. **Confirm branch & scope hygiene**:
   - Verify you are on a dedicated feature branch (never `main`), with clean Conventional Commits and no stray debug output, TODOs, or untracked artifacts (`git status`, `git log main..HEAD`).
   - Confirm all Definition-of-Done items for the commit type (`feat:`, `fix:`, `docs:`, `chore:`/`ci:`/`refactor:`) in `.agents/rules/haskell-conventions.md` are satisfied.

2. **Run local verification gates**:
   - Execute the `verify-project` checklist (`make lint`, `cabal build all --ghc-options="-Werror"`, `cabal test all --test-show-details=direct`, `make haddock`, and `make docs-check` whenever applicable).

3. **Run CodeRabbit review**:
   - Invoke the `coderabbit-review` / `code-review` workflow against local changes and resolve any valid findings before pushing.

4. **Push and open PR (with user confirmation)**:
   - Show the exact `git push` command and wait for explicit user approval before pushing to `origin`.
   - Draft the PR description using `.github/PULL_REQUEST_TEMPLATE.md` (with `Closes #<issue-number>` and accurate test commands; no emojis), then create the PR via GitHub MCP once pushed.
   - Remind the user to check CI (`Build, Test, Lint & Haddock` + `report-pdf` artifact preview if `docs/` changed) before merging.
