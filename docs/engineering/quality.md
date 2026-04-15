# Quality Gates

Quality rules should become executable whenever practical.

## Current base check

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File ./scripts/verify-repo.ps1
```

CI runs:

```powershell
pwsh ./scripts/verify-repo.ps1 -Strict
```

## Add stack-specific checks here

After choosing the implementation stack, define exact commands for:

- formatting
- linting
- type checking or static analysis
- unit tests
- integration tests
- production build
- smoke or end-to-end tests for user-facing flows

## Merge standard

A change is merge-ready when:

- required checks pass
- behavior changes have tests
- documentation reflects workflow or architecture changes
- risky dependency, security, or boundary changes are called out
- review comments are resolved or explicitly deferred
