---
name: design-technical-solution
description: Produce technical design for AI-assisted development modules. Use when confirmed requirements or minimum modules need architecture, API, database, permission, state machine, security, logging, monitoring, migration, rollback, or risk design before AI coding tasks are created.
---

# Design Technical Solution

## Inputs

- Minimum module split, user stories, business process, acceptance criteria.
- Existing architecture, coding rules, common constraints, technology stack rules.

## Actions

1. Use `T11_模板_技术方案设计.md` for architecture and module implementation design.
2. Use `T12_模板_API接口文档.md` for endpoints, parameters, responses, errors, and auth.
3. Use `T13_模板_数据库设计.md` for tables, fields, indexes, constraints, migration, and rollback.
4. Apply relevant rules from `04_AI约束规则/common/`, `java/rules/`, and `frontend/rules/`.
5. Explicitly review permission, state transition, data consistency, idempotency, logging, monitoring, and security risks.
6. Record unresolved design risks before moving to AI task planning.

## Outputs

- Technical design.
- API document.
- Database design.
- Permission and state design.
- Risk and dependency list.

## Exit Criteria

- Technical owner has reviewed the design.
- API, database, permission, and state changes are clear.
- High-risk items have owner, mitigation, and validation method.
