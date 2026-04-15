# Architecture

This file captures the stable shape of the system. Keep implementation detail in
the code and module-level docs. Keep decisions in
`docs/architecture/decisions/`.

## Current state

The application stack has not been selected yet. The repository currently
contains the engineering harness that will support development.

## Target architecture principles

- Prefer clear module boundaries over implicit coupling.
- Keep business rules separate from delivery mechanisms such as HTTP, CLI, UI,
  jobs, or persistence adapters.
- Make external dependencies explicit and replaceable.
- Keep high-risk behavior covered by tests or executable checks.
- Record meaningful tradeoffs as architecture decision records.

## Initial logical layers

Use these as a starting point once the stack is selected:

- Interface layer: UI, API, CLI, or job entry points.
- Application layer: use cases and orchestration.
- Domain layer: business rules and core types.
- Infrastructure layer: databases, external services, filesystem, queues, and
  platform integrations.

Dependencies should generally point inward. Infrastructure and interface code
may depend on application code; domain code should not depend on infrastructure
or framework details.

## Open decisions

- Product domain and first feature slice.
- Runtime and framework.
- Persistence model.
- Deployment target.
- Observability requirements.
