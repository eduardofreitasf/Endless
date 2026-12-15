SRCS = $(shell find lib test -name "*.hs")

.PHONY: format lint build test check haddock haddock-open repl repl-test docs docs-check clean

format:
	fourmolu --mode inplace $(SRCS)

lint:
	fourmolu --mode check $(SRCS)

build:
	cabal build

test:
	cabal test

check: lint build test

haddock:
	cabal haddock

haddock-open:
	cabal haddock --open

repl:
	cabal repl

repl-test:
	cabal repl test:endless-test

docs:
	$(MAKE) -C docs

docs-check:
	$(MAKE) -C docs check

clean:
	cabal clean
	$(MAKE) -C docs clean
