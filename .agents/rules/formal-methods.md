---
trigger: always_on
---

# Formal Methods & Proof Discipline

Every algorithm, recursion scheme, and algebraic construction added to Endless must be backed by a rigorous equational or categorical proof.

## Core Principles

1. **Assume foundations, prove algorithms**:
   - Treat standard Algebra of Programming laws — universal properties of products, coproducts, exponentials, `cata`, `ana`, `hylo`, cancellation, reflection, fusion, absorption, mutual recursion, banana-split, adjunctions, functor laws, and monad laws — as established axioms.
   - Do **not** re-explain or re-derive basic combinators or foundational laws; focus proofs on the **algorithms** built on top of them.

2. **Calculation over invention**:
   - Derive implementations algebraically from their specification by solving universal equations rather than presenting an ad-hoc implementation and asserting correctness.
   - Write proofs as vertical, braced equational chains (`=`, `≡`, `⊆`, `⇐`), with **every step** explicitly citing the law applied.
   - Never skip side-conditions: when applying fusion (e.g., `cata`-fusion or `ana`-fusion), explicitly prove the fusion condition ($f \cdot \alpha = \beta \cdot F f$ or dual) as part of the calculation.

3. **Explicit totality & termination assumptions**:
   - State $\mathbf{Set}$ assumptions explicitly whenever partiality or termination matters (finite inputs, total algebras/genes, well-founded coalgebras for `ana` and `hylo`, domain preconditions such as $n > 0$).

4. **Tests are sanity checks, not proofs**:
   - Pair proved algorithms and algebraic laws with QuickCheck properties and HUnit tests in `test/`, but treat tests as executable validation rather than a substitute for equational proof.
