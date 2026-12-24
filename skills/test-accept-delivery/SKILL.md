---
name: test-accept-delivery
description: Run integration, testing, acceptance, and delivery checks for AI-assisted development. Use when preparing or executing test plans, defect tracking, regression, business acceptance, release checks, or delivery reports for completed modules.
---

# Test Accept Delivery

## Inputs

- Implemented module, user stories, process diagram, acceptance criteria, API/database design, review records.

## Actions

1. 核对实际运行构建与获批依据版本，集成后重新验证受影响业务路径。按项目内《工程标准化规范》区分缺陷、需求变化和未验证项，结论回写主控，已有功能主档只索引证据。以下记录按实际场景选用，小改动可在执行卡记录等价证据。
   Use `T16_模板_联调记录.md` for frontend-backend integration.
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

按调度 V1 关联原任务，失败退整改，通过交人工验收。交接版本变化重新核对，未收到真实人工决定不得代签或关闭。V1.1 逐接收方复核 handoff_history；拒收必填 rejection_reason，变版先 RECHECK。

- Main flow, branch flow, abnormal flow, permission, and data scenarios are covered.
- P0/P1 defects are closed or explicitly accepted.
- Business owner or product owner accepts the module.
