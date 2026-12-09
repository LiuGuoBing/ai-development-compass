---
name: test-accept-delivery
description: Run integration, testing, acceptance, and delivery checks for AI-assisted development.
---

# Test Accept Delivery

## Purpose

用于已完成模块的联调、测试、回归、业务验收、上线前检查和交付风险确认。

## Inputs

- 已实现模块、用户故事、流程图、验收标准、API / 数据库设计和 Review 记录。

## Actions

1. 使用 `T16_模板_联调记录.md` 记录前后端联调。
2. 使用 `T17_模板_测试计划与用例.md` 覆盖功能、接口、权限、异常、边界和回归测试。
3. 使用 `T18_模板_缺陷记录与回归清单.md` 记录缺陷与复测。
4. 使用 `T19_模板_验收报告.md` 记录最终验收；上线前核对发布、回滚、监控和关键路径验证。
5. 按业务闭环验证，而不只检查页面展示或接口成功：确认数据写入、状态流转、权限、错误信息和回滚或恢复行为。

## Outputs

- 联调记录、测试计划与用例、缺陷与回归清单、验收报告、交付风险清单。

## Exit Criteria

- 主流程、分支流程、异常、权限和数据场景均已覆盖；P0/P1 缺陷关闭或被显式接受；业务或产品负责人确认。
