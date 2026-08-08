# 项目状态索引

## 当前定位

本文件保留资料库总体状态总览，用于快速查看目录、已完成事项和待补充事项。

更细分的长期状态工件见：

```text
vault/vision.md
vault/roadmap.md
vault/current-state.md
vault/handoff.md
```

本资料库是公司级 AI 辅助软件开发流程、模板、矩阵和约束规则资料库。

## 当前结构

```text
00_入口总览/
01_流程规范/
02_模板库/
03_图表矩阵/
04_评审建议/
05_AI约束规则/
skills/
vault/
evals/
rules/
hooks/
```

## 已完成

| 类别 | 状态 |
|---|---|
| 开发推进主线 | 已完成 |
| 基础框架总纲 | 已完成 |
| 输入产出工作流 | 已完成 |
| 工作流流程图 | 已完成 |
| 角色输入产出矩阵 | 已完成 |
| `T00-T19` 模板编号 | 已完成 |
| 模板文件编号前缀 | 已完成 |
| AI 约束规则目录 | 已完成 |
| 公共 P0 约束 | 已完成 |
| `AGENTS.md` / `CLAUDE.md` / Cursor rules | 已完成 |
| 资料库维护型 Skills | 已完成 |
| 端到端开发流程型 Skills | 已完成 |
| 状态工件模型（资料库层） | 已完成 |
| 状态工件模板（项目复用层） | 已完成 |
| PRD 生成与检查闭环 | 已完成 |
| PRD 生成与检查扩展挂载 | 已完成 |
| 人机协作式推导框架目标 | 已完成 |
| 官方虚拟完整项目示例 | 已完成 |
| 公共规则模型身份解耦 | 已完成 |
| Agent 工具权限、证据和停止条件模板 | 已完成 |
| 模型升级回归基线 | 已完成 |

## 待补充

| 优先级 | 事项 |
|---|---|
| P1 | 补齐 `common/document-sync.md` |
| P1 | 补齐 `common/data-migration.md` |
| P1 | 补齐 `common/logging-observability.md` |
| P1 | 补齐 `common/dependency-and-license.md` |
| P2 | 补齐 `common/frontend-ux.md` |
| P2 | 补齐 `common/time-money-i18n.md` |
| P2 | 将常见失败案例继续沉淀到 `evals/` |
| P2 | 将一致性检查脚本继续增强到 `hooks/` |
| P2 | 根据真实试点项目继续校准各阶段 Skill 的触发条件和输出粒度 |
| P2 | 用真实试点项目验证状态工件是否足够轻量和可持续 |

## 当前维护原则

1. `AGENTS.md` 是最完整的 Agent 入口规则。
2. `CLAUDE.md` 和 Cursor rules 是平台适配层。
3. `02_模板库` 放项目产出模板。
4. `05_AI约束规则` 放 AI 编码和开发约束。
5. `rules/` 放本资料库的 Agent 权限规则。
6. `hooks/` 放一致性校验脚本和检查逻辑。
