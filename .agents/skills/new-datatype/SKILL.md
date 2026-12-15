---
name: new-datatype
description: Scaffold a new datatype, recursion-scheme, or monad module in Endless (lib/, test/, docs/sections/, endless.cabal, test/Main.hs, docs/report.lhs).
---

# New Datatype / Structure Scaffold

Use this skill when adding a new datatype, generic recursion scheme (e.g. `Fix`), or monad module to Endless.

## Steps

1. **Create `lib/<Name>.hs`**:
   - Include a complete Haddock module header.
   - Define the datatype (if custom), `in<Name>`, `out<Name>`, `base<Name>`.
   - Define `rec<Name>`, `ana<Name>`, `cata<Name>`, `hylo<Name>` (or `Fix`/monad primitives as appropriate).
   - Add `Functor` / `Monad` instances and initial algorithms with Haddock docstrings.
   - Use combinators from `Algebra`.

2. **Create `test/<Name>Spec.hs`**:
   - Use `Test.Tasty`, `Test.Tasty.HUnit`, and `Test.Tasty.QuickCheck`.
   - Include QuickCheck properties verifying core laws (`in . out == id`, `out . in == id`, functor/monad laws, and algorithm specifications) plus HUnit edge-case tests.

3. **Register in `endless.cabal` and `test/Main.hs`**:
   - Add `<Name>` to `library -> exposed-modules` in `endless.cabal`.
   - Add `<Name>Spec` to `test-suite endless-test -> other-modules` in `endless.cabal`.
   - Import `<Name>Spec` and include its test tree in `test/Main.hs`.

4. **Create `docs/sections/<NN>-<name>.lhs`**:
   - Copy the structure of `docs/sections/00-template.lhs`.
   - Document the algorithms built on `<Name>` using `xymatrix` diagrams, complete `calculation` proofs (`\jstep{=}{law}` + `\qedstep`), `\begin{code}` blocks, `\begin{unittest}`, and BibTeX `\cite{...}` for any external theorems.
   - Add `%include sections/<NN>-<name>.lhs` to `docs/report.lhs`.
   - If new operators or `cata<Name>`/`ana<Name>`/`hylo<Name>` tokens are introduced, add `%format` rules to `docs/ap-format.fmt`.

5. **Verify**:
   - Format with `make format` and run `make check`, `make haddock`, and `make docs-check`.
