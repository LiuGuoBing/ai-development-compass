---
name: test-accept-delivery
description: Run integration, testing, acceptance, and delivery checks for AI-assisted development. Use when preparing or executing test plans, defect tracking, regression, business acceptance, release checks, or delivery reports for completed modules.
---

# Test Accept Delivery

## Inputs

- Implemented module, user stories, process diagram, acceptance criteria, API/database design, review records.

## Actions

1. Use `T16_模板_联调记录.md` for frontend-backend integration.
2. Use `T17_模板_测试计划与用例.md` for functional, API, permission, abnormal, boundary, and regression tests.
3. Use `T18_模板_缺陷记录与回归清单.md` for defects and retest.
4. Use `T19_模板_验收报告.md` for final acceptance.
5. Validate by business closure, not only by frontend display or API success.
6. Confirm data write, state transition, permission, error message, and rollback or recovery behavior.

## Outputs

- Integration record.
- Test plan and cases.
- Defect and regression list.
- Acceptance report.
- Delivery risk list.

## Exit Criteria

- Main flow, branch flow, abnormal flow, permission, and data scenarios are covered.
- P0/P1 defects are closed or explicitly accepted.
- Business owner or product owner accepts the module.
