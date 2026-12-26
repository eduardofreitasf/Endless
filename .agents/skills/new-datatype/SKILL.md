---
name: new-datatype
description: Scaffold a new datatype or recursion-scheme module in Endless (lib/Endless/Data/ or lib/Endless/Scheme/, test/, docs/sections/, endless.cabal, test/Main.hs, docs/report.lhs).
---

# New Datatype / Scheme Scaffold

Use this skill when adding a new datatype (`Endless.Data.<Name>`) or generic recursion-scheme module (`Endless.Scheme.<Name>`) to Endless.

## Steps

1. **Derivation-First Checkpoint (mandatory before editing)**:
   - Present the base functor, `in`/`out` isomorphism, recursion schemes, planned algorithms with totality/termination preconditions, equational derivation sketches, and exact file list.
   - Wait for user approval before writing code or LaTeX.

2. **Create `lib/Endless/Data/<Name>.hs` (or `lib/Endless/Scheme/<Name>.hs`)**:
   - Include a complete Haddock module header.
   - Define the datatype with `deriving (Eq, Show)` (if custom), `in<Name>`, `out<Name>`, `base<Name>`.
   - Define `rec<Name>`, `ana<Name>`, `cata<Name>`, and **deforested** `hylo<Name> f g = f . rec<Name> (hylo<Name> f g) . g`.
   - Use `Numeric.Natural.Natural` for natural numbers (never `NPlusKPatterns`), combinators from `Endless.Algebra`, and Haddock docstrings on every export.

3. **Create `test/<Name>Spec.hs`**:
   - Use `Test.Tasty`, `Test.Tasty.HUnit`, and `Test.Tasty.QuickCheck`.
   - Provide a sized `Arbitrary` instance (if custom ADT), QuickCheck properties verifying `in . out == id`, `out . in == id`, `Functor` laws, `cata`/`ana`/`hylo` reflection, and algorithm specifications, plus HUnit edge-case tests.

4. **Register in `endless.cabal` and `test/Main.hs`**:
   - Add `Endless.Data.<Name>` (or `Endless.Scheme.<Name>`) to `library -> exposed-modules` in `endless.cabal`.
   - Add `<Name>Spec` to `test-suite endless-test -> other-modules` in `endless.cabal`.
   - Import `<Name>Spec` and include its test tree in `test/Main.hs`.

5. **Create `docs/sections/<NN>-<name>.lhs` (Zero-Drift Coupling)**:
   - Copy `docs/sections/00-template.lhs` and import `Endless.Algebra` + `Endless.Data.<Name>` in the hidden header.
   - Document non-trivial algorithms using TikZ intuition diagrams, `xymatrix` categorical diagrams (`@@` for literal `@`), `property`, vertical `calculation` proofs (`\jstep{=}{law}` + `\qedstep`), type-checked `\begin{code}` snippets referencing `Endless.*`, `\begin{unittest}`, and primary BibTeX `\cite{...}` entries in `docs/report.bib`.
   - Include the section under the appropriate Part in `docs/report.lhs` and add `%format` rules to `docs/ap-format.fmt` for any new operators or schemes.

6. **Verify**:
   - Format with `make format` and run the `verify-project` checklist (`make lint`, `-Werror` build, `make test`, `make haddock`, `make docs-check`).
