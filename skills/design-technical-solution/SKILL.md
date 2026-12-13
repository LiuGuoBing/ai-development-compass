---
name: design-technical-solution
description: Produce technical design for AI-assisted development modules. Use when confirmed requirements or minimum modules need architecture, API, database, permission, state machine, security, logging, monitoring, migration, rollback, or risk design before AI coding tasks are created.
---

# Design Technical Solution

## Inputs

- Current master step, confirmed scope and acceptance criteria; existing stories or flows if relevant.
- Existing architecture, coding rules, common constraints, technology stack rules.

## Actions

1. Compare the current request with the existing implementation. For a local change with no new design decision, record scope and verification on the master card. Use T11 for material decisions, cross-module dependencies or high risks.
2. Update T12 for changed API contracts and T13 for changed database structures or migrations. Reference unchanged sources. Honor explicit system design deliverables.
3. Do not add speculative infrastructure or fallback behavior. Stop at the requested design; do not start coding without authorization.
4. Read the project's local common and applicable stack rules, including mobile rules for target platforms.
5. Explicitly review permission, state transition, data consistency, idempotency, logging, monitoring, and security risks.
6. Record unresolved design risks before moving to AI task planning.

## Outputs

- Record the chosen approach, affected scope, checks and local evidence paths in the master step. Attach only applicable design, contract, data, permission and risk details.

## Exit Criteria

- Technical owner has reviewed the design.
- API, database, permission, and state changes are clear.
- High-risk items have owner, mitigation, and validation method.
