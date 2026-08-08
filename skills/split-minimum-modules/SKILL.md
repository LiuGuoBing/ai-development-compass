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
4. For each business increment, explicitly verify business-logic, state, data, role/permission, exception/compensation, function-association, and acceptance closures. State closure must include one dictionary key, stable machine value, confirmed Chinese display name, and consistent use across database, API, logs, and pages. `Not applicable` requires a reason.
5. For foundation-only modules, define technical completion evidence and the downstream business steps they enable instead of pretending they are business closures.
6. Mark dependencies between modules.
7. Classify each function or module by its role in the delivery progression: requirement baseline, minimum foundation, function skeleton, core closure, improvement, association/integration, complex scenario, or complete delivery.
8. Order the modules by real foundation, business, data, interface, and external dependencies. Do not order only by frontend/backend ownership or document phase.
9. Update `00_项目治理/项目推进主控.md` with the dependency table, closure gate, and the single ordered `S001...` mainline.
10. Identify modules too large for AI coding and split them further inside the current main step.

## Outputs

- Minimum function module list.
- Module boundary and dependency map.
- Full-stack delivery checklist per module.
- Ordered implementation mainline from minimum foundation to complete delivery.

## Exit Criteria

- Every module has frontend, backend, database, permission, exception, test, and acceptance coverage.
- No module depends on an unstated business decision.
- Modules are ready for technical design.
- Every planned function maps to a requirement, acceptance criterion, dependency position, maturity label, and mainline step.
- Every business increment has explicit business-logic, state, data, permission, exception, association, and acceptance closure conclusions.
- Every user-facing status or enum has a confirmed Chinese display mapping, and no endpoint or page uses a conflicting value or label.
