# Security Rules

Security-sensitive behavior should be designed explicitly and tested where
practical.

## Secrets

- Do not commit secrets, tokens, private keys, or production credentials.
- Use `.env.example` for names and shapes only.
- Keep real credentials in the runtime secret manager or local environment.

## Dependencies

- Prefer well-maintained dependencies with clear licensing and update paths.
- Document why a new dependency is needed when it affects runtime behavior.
- Pin or lock dependencies once the stack is chosen.

## Inputs and outputs

- Validate untrusted input at the boundary.
- Encode or escape output for the target context.
- Avoid logging secrets, personal data, or sensitive request payloads.

## Permissions

- Use least privilege for tokens, service accounts, filesystem access, and
  network access.
- Keep Codex network access disabled by default unless the task needs it.
