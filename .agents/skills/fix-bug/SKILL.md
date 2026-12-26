---
name: fix-bug
description: Reproduce, diagnose, and fix a bug or specification mismatch in Endless with a regression test and proof alignment check.
---

# Fix Bug / Specification Mismatch

Use this skill when addressing a `bug` issue or any discrepancy between a Haskell implementation and its mathematical specification.

## Steps

1. **Reproduce with a failing regression test first**:
   - Inspect the reported bug against the mathematical specification and existing tests in `test/`.
   - Add a focused HUnit or QuickCheck regression test that demonstrates the failure (e.g., non-commutative operator for `foldlList`, `Empty` base case for `depthBalanceBTree`, large `Natural` inputs for overflow).

2. **Check the derivation and scope the minimal fix**:
   - Identify whether the bug is an implementation error or an error in the underlying equational derivation.
   - Apply the minimal fix in `lib/Endless/...` keeping functions small, point-free where clear, and `-Werror`-clean.

3. **Align `docs/` if needed**:
   - If the specification, preconditions, or derivation changed, update the corresponding section in `docs/sections/` and re-verify `make docs-check`.

4. **Verify**:
   - Confirm the new regression test passes and run the full `verify-project` checklist (`make lint`, `-Werror` build, `make test`, `make haddock`, `make docs-check`).
   - Commit with Conventional Commit type `fix(<scope>): ...` referencing the GitHub Issue (`Closes #<N>`).
