# T14 AI 编码任务清单

## 1. 基本信息

| 项目 | 内容 |
|---|---|
| 项目名称 | 订单审批协同 |
| 模块名称 | MVP |
| 负责人 | 周航 |
| 日期 | 2026-05-27 |

## 2. AI 编码任务列表

| 编号 | 任务名称 | 任务类型 | 输入资料 | 适用规则文件 | 输出要求 | 涉及文件 | 是否涉及敏感数据 | 是否涉及高风险模块 | 风险等级 | 测试命令 | 审核人 | Review 结论 | 状态 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| AI-001 | 订单申请列表与详情页 | 前端 | PRD、用户故事、API 文档 | `common/ai-behavior.md`、`frontend/rules/*` | 页面代码、状态展示、错误提示 | `src/views/order-approval/*` | 否 | 否 | 中 | `npm run test` | 陈宇 | 通过 | 已完成 |
| AI-002 | 提交申请与审批接口 | 后端 | PRD、流程图、数据库设计 | `common/testing-quality-gate.md`、`java/rules/*` | Controller、Service、参数校验 | `OrderApprovalController/Service` | 否 | 是 | 高 | `mvn test` | 周航 | 通过 | 已完成 |
| AI-003 | 审计日志与状态回写 | 后端 / 数据库 | 状态流转、数据库设计 | `common/security-and-privacy.md`、`java/rules/*` | 状态机校验、日志写入 | `OrderApprovalLog*` | 否 | 是 | 高 | `mvn test` | 周航 | 通过 | 已完成 |
| AI-004 | 测试用例补充 | 测试 | PRD、接口文档、异常场景 | `common/testing-quality-gate.md` | 接口测试、异常与权限用例 | `tests/order-approval/*` | 否 | 否 | 中 | `pytest` / 手工验证 | 赵婷 | 通过 | 已完成 |

## 3. 风险摘要

| 风险等级 | 任务 | 关注点 |
|---|---|---|
| 高 | AI-002 | 审批权限与状态流转 |
| 高 | AI-003 | 审计日志完整性、并发状态冲突 |
| 中 | AI-001 | 页面状态和异常提示一致性 |
