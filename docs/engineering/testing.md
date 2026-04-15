# Testing Strategy

The project stack is not selected yet. This file defines the baseline testing
expectations that should be made concrete after the stack is chosen.

## Baseline expectations

- Unit tests cover pure business behavior.
- Integration tests cover persistence, external adapters, and important
  boundary crossings.
- Smoke tests cover the main user path once an executable application exists.
- Regression tests are added for fixed bugs.
- Tests should be deterministic and not depend on hidden local state.

## Agent workflow

When changing behavior, Codex should:

1. Identify the affected behavior.
2. Add or update tests close to the behavior.
3. Run the narrow test first.
4. Run the broader quality gate before handoff.

## Gaps to fill later

- Test framework.
- Coverage target, if useful.
- Test data strategy.
- External service mocking strategy.
- End-to-end test environment.
