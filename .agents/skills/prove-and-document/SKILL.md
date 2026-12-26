---
name: prove-and-document
description: Derive equational proofs and visual diagrams for algorithms in lib/Endless/ and document them in docs/sections/ using Zero-Drift Coupling and primary BibTeX citations.
---

# Prove and Document an Algorithm

Use this skill when writing or updating the formal proof, visual diagrams, and literate report section for an algorithm in `lib/Endless/`.

## Steps

1. **Read the target implementation**:
   - Inspect the algorithm in `lib/Endless/...` and its tests in `test/<Module>Spec.hs`.
   - Identify the specification, base functor / recursion scheme (`cata`, `ana`, `hylo`, `cataM`, `Fix`), and totality/termination preconditions.

2. **Derivation-First Checkpoint**:
   - Treat foundational Algebra of Programming and Kleisli laws as established axioms — do not re-derive them.
   - Present the specification, vertical equational derivation sketch (explicitly discharging every fusion/absorption side-condition), planned TikZ + `xymatrix` diagrams, and primary citations for user approval before editing `docs/`.

3. **Write or update `docs/sections/<NN>-<module>.lhs` (Zero-Drift Coupling)**:
   - Import `Endless.Algebra` and the target `Endless.*` module(s) in the hidden header (`%if False \begin{code} ... \end{code} %endif`) — never duplicate drifting copies of `lib/` implementations.
   - Inside `\Topic{<Algorithm Name>}`, provide:
     1. TikZ intuition/dataflow/virtual-tree diagram where it clarifies the algorithm.
     2. Categorical `xymatrix` diagram (escape `@` as `@@` for `lhs2TeX`) showing the functor and virtual intermediate structure or Kleisli square.
     3. `\begin{property}` stating the specification and totality/termination preconditions.
     4. `\begin{calculation}` with `\jstep{=}{law}` steps and `\qedstep`.
     5. GHC-typechecked `\begin{code}` usage/equivalence check referencing `Endless.*` + `\begin{unittest}` with representative GHCi evaluations.
   - Cite published primary literature with `\cite{...}` backed by `docs/report.bib` (never cite draft notes such as `pdbc.pdf`).
   - Ensure `docs/report.lhs` includes the section under the right Part and `docs/ap-format.fmt` / `docs/ap-symbols.sty` define any new notation.

4. **Verify**:
   - Run `make docs-check` (and `make docs` if `lhs2TeX` + TeX Live are installed locally) to confirm all literate sections type-check against `../lib` and compile cleanly.
