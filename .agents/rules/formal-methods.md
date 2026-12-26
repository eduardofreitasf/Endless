# Formal Methods & Proof Discipline

Every algorithm, recursion scheme, and algebraic/monadic construction added to Endless must be backed by a rigorous equational or categorical proof.

## Core Principles

1. **Assume foundations, prove algorithms**:
   - Treat standard Algebra of Programming laws — universal properties of products, coproducts, exponentials, `cata`, `ana`, `hylo`, cancellation, reflection, fusion, absorption, mutual recursion, banana-split, adjunctions, functor laws, strong monad / Kleisli laws — as established axioms.
   - Do **not** re-explain basic combinators or re-derive foundational laws; focus proofs on the **algorithms** built on top of them.

2. **Derivation-First Checkpoint (mandatory on every `feat:`)**:
   - Before writing any Haskell (`lib/`), tests (`test/`), or LaTeX (`docs/`) for a new algorithm, datatype, recursion scheme, or monad, first present:
     1. The mathematical specification and totality/termination preconditions.
     2. The equational derivation sketch (and planned diagram shape).
     3. The exact file plan.
   - Wait for user approval of the derivation before generating code or LaTeX.

3. **Calculation over invention**:
   - Derive implementations algebraically from their specification by solving universal equations rather than presenting an ad-hoc implementation and asserting correctness.
   - Write proofs as vertical, braced equational chains (`=`, `≡`, `⊆`, `⇐`), with **every step** explicitly citing the law applied.
   - Never skip side-conditions: when applying fusion (e.g., `cata`-fusion, `ana`-fusion, or monadic fusion), explicitly prove the fusion condition ($f \cdot \alpha = \beta \cdot F f$ or dual) as part of the calculation.

4. **Explicit totality & termination assumptions**:
   - State $\mathbf{Set}$ assumptions explicitly whenever partiality or termination matters (finite inputs, total algebras/genes, well-founded coalgebras for `ana` and `hylo`, domain preconditions such as $b > 0$ for `idiv`).

5. **Primary academic literature only**:
   - Cite published primary literature in `docs/report.bib` (e.g., Bird & de Moor 1997, Meijer-Fokkinga-Paterson 1991, Hutton 1999, Gibbons 2003, Wadler 1995, Moggi 1991, Hinze-Wu-Gibbons 2015, Oliveira 2008).
   - Never cite local draft textbooks or unpublished lecture notes (such as `pdbc.pdf`).

6. **Tests are sanity checks, not proofs**:
   - Pair proved algorithms and algebraic laws with QuickCheck properties and HUnit tests in `test/`, treating tests as executable validation rather than a substitute for equational proof.
