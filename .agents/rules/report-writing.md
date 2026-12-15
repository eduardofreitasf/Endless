---
trigger: model_decision
description: Apply when writing, editing, or reviewing the literate Haskell LaTeX report in docs/
---

# Literate Report Writing Rules (`docs/`)

The report in `docs/` documents and proves the **algorithms** implemented in `lib/` using Literate Haskell (`lhs2TeX`) and LaTeX.

## Scope & Alignment

- **1:1 with `lib/`**: Each library module has a corresponding section `docs/sections/<NN>-<module>.lhs` included in `docs/report.lhs`.
- **Algorithms, not textbook basics**: Do not re-explain basic combinators or re-prove foundational laws. Document the algorithms built on top of them, referencing established laws in proof steps.
- **Library bridge**: Literate code must type-check against `../lib` (importing `Algebra`, `List`, `Nat`, `BTree`, `LTree`, `Maybe`, etc. — not legacy template modules).

## Structure per Algorithm

Use the triple-level presentation inside each `\Topic{...}`:
1. **Diagram**: Commutative diagram in `xymatrix` showing types and recursion-scheme shape (remember `@@` for literal `@` in `lhs2TeX`).
2. **Proof (`calculation`)**: Complete vertical equational derivation using `\begin{calculation} ... \jstep{=}{law} ... \qedstep \end{calculation}`. Discharge all fusion/absorption side-conditions explicitly.
3. **Executable code**: GHC-typechecked `\begin{code} ... \end{code}` block matching `lib/`.
4. **Sanity check**: `\begin{unittest} ... \end{unittest}` showing representative GHCi evaluations (and `\begin{property}` for key invariants).

## Citations & Notation

- **BibTeX citations**: Cite any external theorem, law, or literature reference with `\cite{...}` backed by an entry in `docs/report.bib`.
- **Notation extension points**:
  - Add prose/equation macros to `docs/ap-symbols.sty`.
  - Add literal Haskell typesetting rules (for `Algebra` operators and `cata*`/`ana*`/`hylo*`) to `docs/ap-format.fmt`.
