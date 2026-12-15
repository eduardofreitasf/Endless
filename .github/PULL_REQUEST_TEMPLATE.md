## Summary

<!-- 1-3 sentences: what this PR does and why. -->

## Changes

<!-- Bullet list of concrete changes, grouped by area if the diff spans multiple modules. -->

-

## Why

<!-- The motivation: what problem this solves or what it enables. Skip if identical to Summary. -->

## How to test

```bash
make check
make docs-check
```

## Related issues

<!-- Closes #<issue-number> or N/A -->

## Checklist

- [ ] Code formatted with `fourmolu` (`make lint`)
- [ ] Unit and QuickCheck property tests added/updated (`make test`)
- [ ] Equational proofs and `docs/sections/` updated for new/changed algorithms (`make docs-check`)
- [ ] Haddock documentation builds cleanly (`make haddock`)
- [ ] No secrets or debug code left in
