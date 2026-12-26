# Endless Haskell Conventions

## Module Hierarchy

All library code lives under the `Endless.*` namespace:

- `Endless.Algebra` — core point-free combinators (`/\`, `><`, `\/`, `-|-`, `p1`, `p2`, `i1`, `i2`, `guard`, `cond`, `swap`, `dup`, `join`, `ap`, `rexp`, `lexp`, natural isomorphisms, polymorphic `zero`/`one`, `while`).
- `Endless.Data.<Name>` — concrete algebraic and coinductive datatypes (`Maybe`, `Nat`, `List`, `BTree`, `LTree`, `Stream`, `RTree`, ...).
- `Endless.Monad.<Name>` — Kleisli calculus, monadic recursion (`Core`, `Recursion`), and concrete monads (`State`, `Dist`, `Pair`, ...).
- `Endless.Scheme.<Name>` — generic fixed-point and recursion-scheme layer (`Fix`, `para`, `apo`, `zygo`, `histo`, ...).

## Style, Types & Correctness

- **Point-free first**: Express definitions using the combinators in `Endless.Algebra` whenever point-free form clarifies the algebraic structure.
- **Keep functions small and readable**: Split complex algebras/coalgebras into named local `where` helpers rather than deeply nested expressions.
- **Total natural numbers**: Use `Numeric.Natural.Natural` for natural-number inputs/outputs (arbitrary precision, total `outNat`, zero `Int` overflow). **Never use `NPlusKPatterns`**.
- **Deforested hylomorphisms**: Always define `hylo<Type> f g = f . rec<Type> (hylo<Type> f g) . g` (not `cata<Type> f . ana<Type> g`) so intermediate structures are not materialized.
- **Standard instances**: Derive `Eq` and `Show` on every custom algebraic datatype.
- **Strict compiler hygiene**: Code must build cleanly with `-Wall` and `-Werror` (zero warnings).

## Module Layout

Every datatype module in `lib/Endless/Data/` follows this section order:
1. Haddock module header (`Module`, `Description`, `Copyright`, `License`, `Maintainer`, `Stability`).
2. `-- Datatype definition` — datatype declaration (with `deriving (Eq, Show)` if custom), `in<Type>`, `out<Type>`, `base<Type>`.
3. `-- Ana + Cata + Hylo` — `rec<Type>`, `ana<Type>`, `cata<Type>`, deforested `hylo<Type>`.
4. `-- Others` — `Functor`/`Applicative`/`Monad` instances, derived combinators, and algorithms.

## Registration, Documentation & Formatting

- Every public function must have a Haddock docstring (noting any domain preconditions).
- Register new library modules in `exposed-modules` and new test modules in `other-modules` in `endless.cabal` (and import them in `test/Main.hs`).
- Format all Haskell files with `fourmolu` (`fourmolu.yaml`) before committing.

## Definition-of-Done Matrix (by Conventional Commit / PR Type)

| Change Type | `lib/` | `test/` | `docs/` | Required Gates |
| :--- | :--- | :--- | :--- | :--- |
| `feat:` (algorithm / datatype / monad) | `Endless.*` + Haddock | Algebraic laws + spec QuickCheck + HUnit | Diagrams + `calculation` proof + primary BibTeX + type-checked snippet | Derivation-First Checkpoint, `make lint`, `-Werror` build, `make test`, `make haddock`, `make docs-check`, CodeRabbit review |
| `fix:` (bug / spec mismatch) | Minimal fix | Regression test reproducing bug | Update proof/diagram if spec or derivation changed | `make lint`, `-Werror` build, `make test`, `make docs-check` |
| `docs:` (proof / diagram / report) | — | — | Updated `.lhs`/`.bib`/`.fmt` | `make docs-check`, CI `report-pdf` visual preview |
| `chore:` / `ci:` / `refactor:` | As scoped | Existing tests pass (or expanded) | Only if API or structure changed | `make lint`, `-Werror` build, `make test`, `make haddock` (`make docs-check` if `lib/` or `docs/` changed) |
