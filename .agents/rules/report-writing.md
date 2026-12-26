---
trigger: model_decision
description: Apply when writing, editing, or reviewing the literate Haskell LaTeX report in docs/
---

# Literate Report Writing Rules (`docs/`)

The report in `docs/` is a co-equal artifact alongside `lib/`: it visually explains and equationally proves **every non-trivial algorithm** implemented in `Endless.*` using Literate Haskell (`lhs2TeX`) and LaTeX.

## Scope, Structure & Zero-Drift Coupling

- **Parts I–III organization** in `docs/report.lhs`:
  - **Part I**: Inductive Datatypes and Pure Schemes (`Nat`, `List`, `BTree`, `LTree`, cross-referencing multi-datatype algorithms such as `mergeSort` via `LTree`).
  - **Part II**: Monads and Effectful Calculation (`Core`/Kleisli, `Recursion`, `State`, `Dist`, `Pair`/Adjunctions).
  - **Part III**: Coinduction and Generic Schemes (`Stream`, `RTree`, `Fix`, `para`/`apo`/`zygo`/`histo`).
- **Algorithms, not textbook basics**: Assume established Algebra of Programming laws; skip trivial `in`/`out`/basic combinators (keep those in Haddock) and document the real algorithms built on top of them.
- **Zero-Drift Coupling**: Implementations live in `lib/` — do **not** duplicate drifting copies of implementations inside `docs/sections/*.lhs`. Instead:
  - Import `Endless.Algebra` and the relevant `Endless.*` module(s) in the hidden module header (`%if False \begin{code} ... \end{code} %endif`).
  - Present the derived point-free formula in math/`calculation` conclusions (or `\begin{spec}`), and use `\begin{code}` for GHC-typechecked examples or equivalence checks referencing the real `Endless.*` symbols.
  - Ensure `make docs-check` type-checks `docs/report.lhs` **and** every real section file in `docs/sections/` against `../lib`.

## Visual & Calculational Structure per Algorithm

Use this presentation inside each `\Topic{...}`:
1. **Intuition diagram (TikZ)**: Problem/dataflow/virtual-tree schematic (divide-and-conquer split, BST structure, move tree, probability tree) wherever visual intuition clarifies the algorithm.
2. **Categorical diagram (`xymatrix`)**: Commutative square or double-square showing the base functor and virtual intermediate datatype sitting between `ana` and `cata` (or Kleisli commuting square for monadic algorithms). Always escape `@` as `@@` inside `xymatrix` for `lhs2TeX`.
3. **Specification & preconditions (`property`)**: Formal specification and explicit totality/termination preconditions.
4. **Equational derivation (`calculation`)**: Complete vertical chain using `\begin{calculation} ... \jstep{=}{law} ... \qedstep \end{calculation}` discharging all fusion/absorption side-conditions.
5. **Verified check (`code` + `unittest`)**: GHC-typechecked `\begin{code}` check against `Endless.*` and representative `\begin{unittest}` GHCi evaluations.

## Citations & Notation

- **Primary literature only**: Cite external theorems, laws, and papers with `\cite{...}` backed by published academic entries in `docs/report.bib` (never cite draft notes such as `pdbc.pdf`).
- **Notation extension points**:
  - Add prose/equation macros (e.g., `\kcomp`, `\mlift`) to `docs/ap-symbols.sty`.
  - Add literal Haskell typesetting rules (for `Endless.Algebra` operators, `Natural`, and `cata*`/`ana*`/`hylo*`/`cataM`) to `docs/ap-format.fmt`.
