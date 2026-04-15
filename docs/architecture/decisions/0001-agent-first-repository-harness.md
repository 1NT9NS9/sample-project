# ADR 0001: Agent-first repository harness

## Status

Accepted

## Context

The project is starting before the application stack is known. Development will
use Codex heavily, so the repository needs clear instructions, durable context,
and executable checks from the start.

## Decision

Create a thin repository harness:

- `AGENTS.md` as the short agent entry point.
- `docs/` for durable product, architecture, quality, and plan context.
- `scripts/verify-repo.ps1` as the base executable repository check.
- `.codex/` for project-level Codex templates and guidance.
- `.github/` for GitHub-native instructions and CI.

Do not add Claude-specific configuration because the project is Codex-focused.

## Consequences

Positive:

- Agents get a consistent map of the repository.
- Repository rules can become executable checks.
- Long-lived knowledge avoids bloating `AGENTS.md`.

Negative:

- The harness needs maintenance as the project evolves.
- The initial CI is generic until a stack is selected.
- Over-documentation remains a risk if documents are not kept concise.
