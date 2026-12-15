---
trigger: always_on
---

# Endless Haskell Conventions

## Style & Combinators

- **Point-free first**: Express definitions using the core combinators in `lib/Algebra.hs` (`/\`, `><`, `\/`, `-|-`, `p1`, `p2`, `i1`, `i2`, `guard`, `cond`, `swap`, `dup`, `join`, `ap`, `rexp`, `lexp`) whenever point-free form clarifies the algebraic structure.
- **Keep functions small and readable**: Split complex algebras/coalgebras into named local `where` helpers rather than deeply nested expressions.

## Module Layout

Every datatype module in `lib/` follows this section order:
1. Haddock module header (`Module`, `Description`, `Copyright`, `License`, `Maintainer`, `Stability`).
2. `-- Datatype definition` — datatype declaration (if custom), `in<Type>`, `out<Type>`, `base<Type>`.
3. `-- Ana + Cata + Hylo` — `rec<Type>`, `ana<Type>`, `cata<Type>`, `hylo<Type>`.
4. `-- Others` — `Functor`/`Monad` instances, derived combinators, and algorithms.

## Registration, Documentation & Formatting

- Every public function must have a Haddock docstring.
- Register new library modules in `exposed-modules` and new test modules in `other-modules` in `endless.cabal` (and import them in `test/Main.hs`).
- Format all Haskell files with `fourmolu` (`fourmolu.yaml`) and verify `cabal build`, `cabal test`, `fourmolu --mode check`, and `cabal haddock` pass cleanly before finishing.
