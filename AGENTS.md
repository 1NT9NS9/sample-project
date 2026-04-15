# Agent Instructions

This repository is prepared for Codex-first development. Keep this file short.
Use it as a routing map, not as the full project manual.

## Read first

Before making non-trivial changes, read the relevant files:

- `README.md` for repository purpose and setup.
- `ARCHITECTURE.md` for system shape and ownership boundaries.
- `docs/product/requirements.md` for product intent.
- `docs/engineering/quality.md` for required checks.
- `docs/engineering/testing.md` for test expectations.
- `docs/engineering/security.md` for security constraints.
- `docs/architecture/boundaries.md` before changing dependencies or module boundaries.

## Working rules

- Prefer small, reviewable changes.
- Do not rewrite unrelated files.
- Do not remove user changes unless the user explicitly asks.
- Use `rg` for search when available.
- Keep generated artifacts out of the repository unless explicitly needed.
- Do not commit secrets, tokens, local credentials, or private machine paths.
- Add or update tests when behavior changes.
- Update docs when changing architecture, public behavior, or project workflow.

## Planning

Use `docs/plans/active/` for multi-step work that spans multiple files, unclear
requirements, migrations, or architectural changes. Move completed plans to
`docs/plans/completed/`.

Small single-file changes do not need a plan file.

## Quality gate

Run the base repository check before handoff:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File ./scripts/verify-repo.ps1
```

When a real stack is added, also run the stack-specific commands listed in
`docs/engineering/quality.md`.

## Definition of Done

A task is done when:

- The requested behavior is implemented.
- Relevant tests or checks pass.
- Affected docs are updated.
- Security and boundary rules were considered.
- The final response states what changed and what was verified.
