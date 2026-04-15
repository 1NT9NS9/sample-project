# Code Review Checklist

Use this checklist for human and agent-assisted review.

## Correctness

- The change solves the requested problem.
- Edge cases are covered or explicitly documented.
- Error handling is intentional.
- Tests cover new or changed behavior.

## Maintainability

- The change follows existing structure and naming.
- New abstractions remove real complexity.
- Public APIs and module boundaries stay clear.
- Documentation is updated when behavior or workflow changes.

## Security and operations

- No secrets or local credentials are committed.
- New dependencies are justified.
- Logs do not expose sensitive data.
- Failure modes are visible and diagnosable.

## Agent-specific review

- The final response says what changed and what was verified.
- Any skipped checks are called out with the reason.
- Generated code is not accepted without tests or direct inspection.
