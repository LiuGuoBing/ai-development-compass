---
name: split-minimum-modules
description: Split requirements into minimum deliverable full-stack modules. Use when converting structured requirements into module units that include frontend, backend, database, permissions, exceptions, tests, and acceptance criteria rather than separate isolated frontend or backend tasks.
---

# Split Minimum Modules

## Inputs

- User stories, business process, function list, acceptance criteria.
- Known page, API, database, permission, and test constraints.

## Actions

1. Use `T08_模板_最小功能模块拆分.md`.
2. Split by minimum business closure first, not by technical layer first.
3. For each module, include:
   - business goal and user story
   - frontend page or interaction
   - backend API or service
   - database table, field, state, migration
   - permission and data scope
   - abnormal and boundary cases
   - test cases and acceptance criteria
4. Mark dependencies between modules.
5. Identify modules too large for AI coding and split them further inside the module.

## Outputs

- Minimum function module list.
- Module boundary and dependency map.
- Full-stack delivery checklist per module.

## Exit Criteria

- Every module has frontend, backend, database, permission, exception, test, and acceptance coverage.
- No module depends on an unstated business decision.
- Modules are ready for technical design.
