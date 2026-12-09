---
name: run-ai-development-workflow
description: Orchestrate the full company AI-assisted software development workflow.
---

# Run AI Development Workflow

## Purpose

将 `00_项目治理/项目推进主控.md` 作为唯一动态事实源，识别唯一当前主步骤，并调度对应阶段 Skill 或给出下一步检查清单。

## Phase Map

| 阶段 | 使用 Skill | 主要产出 |
|---|---|---|
| 项目启动 | `project-kickoff-governance` | RACI、AI 边界、阶段门禁 |
| 产品输入 | `collect-product-context` | 业务背景、PRD 初稿准备、功能清单 |
| 需求结构化 | `structure-requirements` | 澄清问题、用户故事、流程图、验收 |
| 模块拆分 | `split-minimum-modules` | 最小业务闭环 |
| 技术方案 | `design-technical-solution` | 技术方案、API、数据库、权限 |
| AI 任务计划 | `plan-ai-coding-tasks` | AI 编码任务清单和上下文 |
| 编码与 Review | `execute-ai-coding-review` | 代码变更、Review、验证结果 |
| 测试与验收 | `test-accept-delivery` | 测试、缺陷、验收报告 |
| 复盘 | `retrospect-and-improve` | AI 效果度量、失败案例、规则或模板改进 |

## Operating Steps

1. 先读取项目主控，确认当前主步骤、状态、上一步证据、必需输入和下一动作。
2. 不从其他状态文件推断或切换当前主步骤；阶段不清晰时列出缺失输入并提出最早可安全开始的阶段。
3. 执行选定阶段时，列出已有和缺失输入、动作、预期产出、退出条件和人工确认事项。
4. 将当前主步骤、证据、风险、未完成项和下一动作回写主控；阶段交接视图只能从主控派生。
5. 修改共享模板、规则或 Skill 索引后，运行 `hooks/check-consistency.ps1`。

## Guardrails

- 任何时刻只有一个当前主步骤；并行仅限于该步骤下互不冲突且可分别验证的子任务。
- 不跳过需求结构化，不以 AI 输出代替人工验收。
- 没有明确验证证据和人工确认，不得关闭主步骤。
