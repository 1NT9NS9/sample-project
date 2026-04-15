# GitHub Coding Instructions

Follow `AGENTS.md` first. This file exists so GitHub-native coding tools have a
short pointer to the same repository rules used by Codex.

## Expectations

- Keep pull requests small and scoped.
- Preserve existing behavior unless the task explicitly changes it.
- Update tests and docs when behavior, architecture, or workflow changes.
- Run `pwsh ./scripts/verify-repo.ps1 -Strict` before handoff.
- Do not introduce secrets, private credentials, or machine-specific paths.

## Context files

- `ARCHITECTURE.md`
- `docs/product/requirements.md`
- `docs/architecture/boundaries.md`
- `docs/engineering/quality.md`
- `docs/engineering/testing.md`
- `docs/engineering/security.md`
- `docs/engineering/code-review.md`
