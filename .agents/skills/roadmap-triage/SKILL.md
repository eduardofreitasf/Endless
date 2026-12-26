---
name: roadmap-triage
description: Inspect Endless GitHub Milestones and Issues, recommend the next focused single-PR issue respecting dependencies, and initiate the Derivation-First Checkpoint.
---

# Roadmap Triage

Use this skill at the start of a session when deciding what to work on next in Endless.

## Steps

1. **Inspect current project state**:
   - Check open GitHub Issues and PRs on `eduardofreitasf/Endless` (grouped by Milestone: `v0.2.0` -> `v1.0.0` -> `v1.1.0 - Monads` -> `Future`).
   - Check local git branch, recent commits, and `CHANGELOG.md` / `.release-please-manifest.json`.

2. **Respect milestone order and dependencies**:
   - Prioritize unblocked issues in the active milestone (e.g., finish `v0.2.0` before `v1.0.0` proofs, and `v1.0.0` before `v1.1.0` Monads; within Monads, `Core` -> `Recursion` -> `State`/`Dist`/`Pair`).
   - Recommend **one** focused single-PR issue at a time so diffs remain small and easy to review.

3. **Hand off cleanly**:
   - Present the recommended issue number, scope, and file list.
   - If the selected issue is a `feat:` or `docs:` proof section, immediately begin the **Derivation-First Checkpoint** (specification + derivation sketch + planned diagrams) and wait for approval before editing files.
