# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html)
and Conventional Commits.

## [0.3.1](https://github.com/eduardofreitasf/Endless/compare/v0.3.0...v0.3.1) (2026-12-27)


### Bug Fixes

* **release:** copy cabal-generated Haddock tarball in release.yml ([1bb1b01](https://github.com/eduardofreitasf/Endless/commit/1bb1b011f137631f2c49ff9680eacae4e3648623))

## [0.3.0](https://github.com/eduardofreitasf/Endless/compare/v0.2.0...v0.3.0) (2026-12-27)


### ⚠ BREAKING CHANGES

* **list:** Utils module is removed; import part from Endless.Data.List instead.
* **lib:** Top-level modules Algebra, Maybe, Nat, List, BTree, and LTree are moved to Endless.Algebra and Endless.Data.*.

### Code Refactoring

* **lib:** move core and datatype modules under Endless.* ([6122b83](https://github.com/eduardofreitasf/Endless/commit/6122b8320f61d0e5d8bb4f744dbff3adf52caa2d)), closes [#6](https://github.com/eduardofreitasf/Endless/issues/6)
* **list:** absorb Utils.part via cataList and remove Utils ([9ad90fd](https://github.com/eduardofreitasf/Endless/commit/9ad90fdcc2dcd39a40a8f9dfc89af5f048bdb57b)), closes [#6](https://github.com/eduardofreitasf/Endless/issues/6)

## [0.2.0](https://github.com/eduardofreitasf/Endless/compare/v0.1.2...v0.2.0) (2026-12-27)


### ⚠ BREAKING CHANGES

* **lib:** Nat and numeric List/BTree signatures now use Numeric.Natural instead of Int/Integer, and List.join/List.sep are renamed to joinList/sepList.

### Bug Fixes

* **lib:** deforest hylo*, fix balanceDepth/foldlList, and use Natural ([0c64c8f](https://github.com/eduardofreitasf/Endless/commit/0c64c8fa60dc7629ba2fbe294ebe030519c7953e)), closes [#5](https://github.com/eduardofreitasf/Endless/issues/5)

## [0.1.2](https://github.com/eduardofreitasf/Endless/compare/v0.1.1...v0.1.2) (2026-12-27)


### Features

* add Nat module to cabal config ([033d762](https://github.com/eduardofreitasf/Endless/commit/033d7626dae17e5673578ff00d6cb81edfc6bcfd))
* first draft of binary tree module ([f99c648](https://github.com/eduardofreitasf/Endless/commit/f99c648abebf3562c5a8ae92090e7be0bcdf86a5))
* formatting configs and Makefile for automatization ([d32c746](https://github.com/eduardofreitasf/Endless/commit/d32c746a43dbcbae58cd1772295ecd0fcbc755fc))
* leaf tree base operators ([693a761](https://github.com/eduardofreitasf/Endless/commit/693a7616aadab01eeeda2a7cd0041f2045254a2c))
* List data type module ([ccedf7a](https://github.com/eduardofreitasf/Endless/commit/ccedf7a1544fb0ea8440c3f4c97b931db55f2c66))
* List test suite ([64de0aa](https://github.com/eduardofreitasf/Endless/commit/64de0aa1ac89acd53fbb43e5ec65823379759284))
* **list:** implement insertionSort, mergeSort, and dropList ([88205a0](https://github.com/eduardofreitasf/Endless/commit/88205a0104bd6e8812b01cc655459217c683cde7))
* **LTree:** add other functions and documentation ([0756216](https://github.com/eduardofreitasf/Endless/commit/075621659cb1f693707ffc43f0f293b4fdbd8c5e))
* Natural Numbers data type module ([63f4561](https://github.com/eduardofreitasf/Endless/commit/63f4561f487222f0b81b58db094127047f2f93c2))
* Natural Numbers test suite ([8d4d233](https://github.com/eduardofreitasf/Endless/commit/8d4d233a6e2545d145afd647aa1e3b8c2f2b070e))
* start of utility module ([59266e7](https://github.com/eduardofreitasf/Endless/commit/59266e7201779902c1b7eee5d3906f32c33279ff))
* tests for Algebra module ([e7e345c](https://github.com/eduardofreitasf/Endless/commit/e7e345c09dbdd2296dd878c023eca2fa65acb255))
* tests for Maybe module ([6105c7c](https://github.com/eduardofreitasf/Endless/commit/6105c7c54a1411d1bd343027839048bf641e884d))


### Bug Fixes

* **build:** resolve pre-existing -Wall warnings for -Werror ([8c28b72](https://github.com/eduardofreitasf/Endless/commit/8c28b72805f695bc704281b2d54d6c5ebed9fc81)), closes [#4](https://github.com/eduardofreitasf/Endless/issues/4)
* **ci:** install lhs2TeX before TeX Live to skip Guide2.tex build ([d231e68](https://github.com/eduardofreitasf/Endless/commit/d231e68f9139f5fb76716b672e229445ccded19c)), closes [#4](https://github.com/eduardofreitasf/Endless/issues/4)
* **ci:** install lmodern package for lhs2tex and LaTeX builds ([6f15af2](https://github.com/eduardofreitasf/Endless/commit/6f15af2d21b200c35a35d1ec418fd140ad83011b)), closes [#4](https://github.com/eduardofreitasf/Endless/issues/4)
* **ci:** install texlive-fonts-extra for lhs2tex 1.26 newtxmath ([477cfa2](https://github.com/eduardofreitasf/Endless/commit/477cfa2cbc770622fcfc7870c2cfadfa262ad14c)), closes [#4](https://github.com/eduardofreitasf/Endless/issues/4)
* **ci:** install texlive-plain-generic for newtxmath binhex.tex ([17912db](https://github.com/eduardofreitasf/Endless/commit/17912db31e9cd109d5fe3568427104bc7f338a80)), closes [#4](https://github.com/eduardofreitasf/Endless/issues/4)
* docs gitignore rules ([6954d76](https://github.com/eduardofreitasf/Endless/commit/6954d7635ed69172579fddb78544e2acbb4730b9))
* **docs:** point LIBDIR to ../lib in docs/Makefile ([289a50f](https://github.com/eduardofreitasf/Endless/commit/289a50f83bae0b07f597a500f480ad22685d82f0))
* rename cabal config ([ea4aa1f](https://github.com/eduardofreitasf/Endless/commit/ea4aa1f49fc93b102c862c0f78652b3d6c5c3445))
* specify function imports in Maybe module ([0b51b82](https://github.com/eduardofreitasf/Endless/commit/0b51b8261c7b14cc226826b111d3c5ad5180be21))

## [0.1.1](https://github.com/eduardofreitasf/Endless/compare/Endless-v0.1.0...Endless-v0.1.1) (2026-12-15)


### Features

* add Nat module to cabal config ([033d762](https://github.com/eduardofreitasf/Endless/commit/033d7626dae17e5673578ff00d6cb81edfc6bcfd))
* first draft of binary tree module ([f99c648](https://github.com/eduardofreitasf/Endless/commit/f99c648abebf3562c5a8ae92090e7be0bcdf86a5))
* formatting configs and Makefile for automatization ([d32c746](https://github.com/eduardofreitasf/Endless/commit/d32c746a43dbcbae58cd1772295ecd0fcbc755fc))
* leaf tree base operators ([693a761](https://github.com/eduardofreitasf/Endless/commit/693a7616aadab01eeeda2a7cd0041f2045254a2c))
* List data type module ([ccedf7a](https://github.com/eduardofreitasf/Endless/commit/ccedf7a1544fb0ea8440c3f4c97b931db55f2c66))
* List test suite ([64de0aa](https://github.com/eduardofreitasf/Endless/commit/64de0aa1ac89acd53fbb43e5ec65823379759284))
* **list:** implement insertionSort, mergeSort, and dropList ([88205a0](https://github.com/eduardofreitasf/Endless/commit/88205a0104bd6e8812b01cc655459217c683cde7))
* **LTree:** add other functions and documentation ([0756216](https://github.com/eduardofreitasf/Endless/commit/075621659cb1f693707ffc43f0f293b4fdbd8c5e))
* Natural Numbers data type module ([63f4561](https://github.com/eduardofreitasf/Endless/commit/63f4561f487222f0b81b58db094127047f2f93c2))
* Natural Numbers test suite ([8d4d233](https://github.com/eduardofreitasf/Endless/commit/8d4d233a6e2545d145afd647aa1e3b8c2f2b070e))
* start of utility module ([59266e7](https://github.com/eduardofreitasf/Endless/commit/59266e7201779902c1b7eee5d3906f32c33279ff))
* tests for Algebra module ([e7e345c](https://github.com/eduardofreitasf/Endless/commit/e7e345c09dbdd2296dd878c023eca2fa65acb255))
* tests for Maybe module ([6105c7c](https://github.com/eduardofreitasf/Endless/commit/6105c7c54a1411d1bd343027839048bf641e884d))


### Bug Fixes

* docs gitignore rules ([6954d76](https://github.com/eduardofreitasf/Endless/commit/6954d7635ed69172579fddb78544e2acbb4730b9))
* **docs:** point LIBDIR to ../lib in docs/Makefile ([289a50f](https://github.com/eduardofreitasf/Endless/commit/289a50f83bae0b07f597a500f480ad22685d82f0))
* rename cabal config ([ea4aa1f](https://github.com/eduardofreitasf/Endless/commit/ea4aa1f49fc93b102c862c0f78652b3d6c5c3445))
* specify function imports in Maybe module ([0b51b82](https://github.com/eduardofreitasf/Endless/commit/0b51b8261c7b14cc226826b111d3c5ad5180be21))

## [0.1.0] - 2026-01-01

### Added
- Core point-free combinators in `Algebra`.
- Base-functor recursion schemes (`cata`, `ana`, `hylo`) and algorithms for `Maybe`, `Nat`, `List`, `BTree`, and `LTree`.
- Tasty + HUnit + QuickCheck test suite.
- Literate Haskell (`lhs2TeX`) report scaffolding in `docs/`.
