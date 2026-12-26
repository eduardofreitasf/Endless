---
name: add-monad
description: Scaffold a new monad or monadic-recursion module in Endless (lib/Endless/Monad/, test/, docs/sections/, endless.cabal, test/Main.hs, docs/report.lhs).
---

# Add Monad Module

Use this skill when adding a Part II monad or effectful-calculation module under `Endless.Monad.<Name>`.

## Steps

1. **Derivation-First Checkpoint (mandatory before editing)**:
   - Present the monad construction (functor/adjunction origin $T = R \cdot L$, unit $\eta$, multiplication $\mu$, strength, or Kleisli combinators), target monadic algorithms (via `cataM`/`anaM`/`hyloM`), equational derivation sketch, planned Kleisli diagrams, and file list.
   - Wait for user approval before writing code or LaTeX.

2. **Create `lib/Endless/Monad/<Name>.hs`**:
   - Complete Haddock module header and docstrings on all exports.
   - Derive `Eq` and `Show` where applicable; implement lawful `Functor`, `Applicative`, and `Monad` instances alongside point-free Kleisli combinators (reusing `Endless.Algebra` and `Endless.Monad.Core`).
   - Avoid `NPlusKPatterns` and ensure `-Werror`-clean compilation.

3. **Create `test/<Name>Spec.hs`**:
   - Use `Test.Tasty`, `Test.Tasty.HUnit`, and `Test.Tasty.QuickCheck`.
   - Test all `Functor` and `Monad` laws (left identity, right identity, associativity), Kleisli/strength coherence, and specification properties for every derived monadic algorithm (e.g., probability mass conservation for `Dist`, labelling invariants for `State`).
   - Register in `endless.cabal` (`exposed-modules` and `other-modules`) and `test/Main.hs`.

4. **Create Part II section `docs/sections/<NN>-monad-<name>.lhs` (Zero-Drift Coupling)**:
   - Import `Endless.Algebra` and `Endless.Monad.<Name>` in the hidden header.
   - Include visual intuition diagrams (TikZ), Kleisli/adjunction `xymatrix` diagrams, vertical `calculation` proofs, GHC-typechecked `\begin{code}` checks, `\begin{unittest}` examples, and primary academic citations in `docs/report.bib` (Moggi 1991, Wadler 1995, etc.).
   - Include under Part II in `docs/report.lhs` and update `docs/ap-format.fmt` / `docs/ap-symbols.sty` for any new monadic notation.

5. **Verify**:
   - Format with `make format` and run the full `verify-project` checklist.
