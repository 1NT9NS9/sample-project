# Codex Project Notes

This directory contains project-level Codex guidance and examples.

Do not commit machine-specific secrets, private MCP credentials, auth tokens, or
local-only paths.

## Recommended Codex setup

- Use workspace-write sandboxing for normal development.
- Keep network access disabled by default unless a task requires dependency
  installation, package lookup, or external API access.
- Prefer medium reasoning for normal implementation and high reasoning for
  architectural changes, large refactors, security-sensitive work, or debugging
  ambiguous failures.
- Use skills only after a workflow repeats enough to deserve a reusable process.
- Use subagents for bounded, independent work with clear ownership.

See `config.example.toml` for a conservative project template.
