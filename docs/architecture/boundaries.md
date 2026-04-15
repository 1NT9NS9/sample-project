# Architecture Boundaries

Use this file to keep module ownership and dependency direction explicit.

## Dependency direction

The default dependency direction is:

Interface -> Application -> Domain
Infrastructure -> Application -> Domain

Domain code should not depend on framework, persistence, transport, or UI
details.

## Boundary rules

- Public module APIs should be small and intentional.
- Cross-boundary calls should go through application use cases or explicit
  adapters.
- Do not let external service schemas leak into domain objects without a mapping
  layer.
- Prefer dependency inversion over importing infrastructure from core logic.
- Add tests around behavior that crosses boundaries.

## Adding a dependency

Before adding a new dependency, document:

- why the dependency is needed
- why the standard library or existing dependency is insufficient
- runtime, security, and maintenance risks
- how the dependency will be tested or isolated
