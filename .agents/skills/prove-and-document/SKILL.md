---
name: prove-and-document
description: Derive equational proofs for algorithms in lib/ and document them in docs/sections/ with commutative diagrams, calculation blocks, and BibTeX citations.
---

# Prove and Document an Algorithm

Use this skill when writing or updating the formal proof and literate report section for an algorithm in `lib/`.

## Steps

1. **Read the target implementation**:
   - Inspect the algorithm in `lib/<Module>.hs` and its tests in `test/<Module>Spec.hs`.
   - Identify the specification, base functor / recursion scheme (`cata`, `ana`, `hylo`, `Fix`, or monad), and any totality/termination preconditions.

2. **Derive the equational proof**:
   - Treat foundational laws (universal properties, cancellation, reflection, fusion, absorption, banana-split, functor/monad laws) as established axioms — do not re-derive them.
   - Construct a complete vertical calculation from specification to point-free implementation, citing the exact law at every step.
   - Explicitly discharge every side-condition (e.g., the fusion condition $f \cdot \alpha = \beta \cdot F f$).

3. **Write or update `docs/sections/<NN>-<module>.lhs`**:
   - Add a `\Topic{<Algorithm Name>}` section containing:
     1. Commutative diagram in `xymatrix` (use `@@` for literal `@`).
     2. `\begin{property}` stating the specification or invariant and any totality/termination assumptions.
     3. `\begin{calculation}` with `\jstep{=}{law}` steps and `\qedstep`.
     4. `\begin{code}` matching the GHC-typechecked implementation in `lib/`.
     5. `\begin{unittest}` with representative GHCi examples.
   - Cite any external theorems or papers using `\cite{...}` and ensure the entry exists in `docs/report.bib`.
   - Ensure `docs/report.lhs` includes the section file and `docs/ap-format.fmt` formats any new symbols.

4. **Verify**:
   - Run `make docs-check` (and `make docs` if TeX Live is installed) to confirm the literate Haskell type-checks and compiles cleanly.
