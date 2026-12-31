# 已启用 AI 技能清单

> 本清单在项目启动时从资料库复制后，落为 `00_项目治理/AI执行技能/已启用技能清单.md`。每个启用 Skill 的原文件必须复制到同目录下对应 `<skill-name>/SKILL.md`，使其他 AI 无需访问母资料库也能读取并执行。

## 1. 基本信息

| 项目 | 内容 |
|---|---|
| 项目名称 |  |
| 对应项目主控版本 |  |
| 母库版本 / 提交 |  |
| 清单版本 |  |
| 最后更新时间 |  |
| 维护人 |  |

## 2. 已启用 Skills

填写要求：每项启用 Skill 都必须写清“主要用途”和“何时触发”；未启用的 Skill 可不复制、不登记。当前步骤实际要用的 Skill 还必须同步到 `项目推进主控.md` 的“当前步骤所需 Skills 与规则”表。

| Skill | 主要用途 | 复制来源版本 | 项目内路径 | 触发阶段 / 主步骤 | 必须读取的输入 | 预期输出 | 回写位置 | 是否需人工确认 | 状态 |
|---|---|---|---|---|---|---|---|---|---|
| `run-ai-development-workflow` | 按主控调度当前阶段和下一动作 |  | `00_项目治理/AI执行技能/run-ai-development-workflow/SKILL.md` | 全流程调度 /  | 项目主控、当前步骤输入 | 当前步骤执行与下一步建议 | 项目推进主控 | 是 | 未启用 |
| `project-kickoff-governance` | 建立治理基础和阶段门禁 |  | `00_项目治理/AI执行技能/project-kickoff-governance/SKILL.md` | 项目启动 /  | 项目目标、角色、风险 | 治理基础、门禁和启动结论 | 项目推进主控 | 是 | 未启用 |
| `collect-product-context` | 收集和结构化产品资料 |  | `00_项目治理/AI执行技能/collect-product-context/SKILL.md` | 产品输入 /  | 业务背景、PRD、原型、现有资料 | 产品输入结构化结论 | 项目推进主控 | 是 | 未启用 |
| `structure-requirements` | 形成澄清问题、流程和验收 |  | `00_项目治理/AI执行技能/structure-requirements/SKILL.md` | 需求澄清 /  | 产品输入、访谈、待确认事项 | 澄清问题、用户故事、流程、验收 | 项目推进主控 | 是 | 未启用 |
| `split-minimum-modules` | 拆分最小业务闭环和依赖 |  | `00_项目治理/AI执行技能/split-minimum-modules/SKILL.md` | 模块拆分 /  | 已确认需求、流程、验收 | 最小业务闭环、状态字典、依赖顺序 | 项目推进主控 | 是 | 未启用 |
| `validate-demand-clarity` | 评估模糊需求并提出追问 |  | `00_项目治理/AI执行技能/validate-demand-clarity/SKILL.md` | 模糊需求评估 /  | 原始需求、原型、问题清单 | 清晰度结论和补充建议 | 项目推进主控 | 是 | 未启用 |
| `project-goals` | 目标校准 |  | `00_项目治理/AI执行技能/project-goals/SKILL.md` | 项目启动、目标调整或迭代复盘时，将业务结果拆为可核验的成功指标 /  | 愿景、T01、实际数据 | 目标链与实测差距 | 当前执行卡及推进记录 | 是 | 未启用 |
| `design-principles` | 原则决策 |  | `00_项目治理/AI执行技能/design-principles/SKILL.md` | 建立项目决策原则、比较可行方案或复盘重复纠偏时，明确取舍和适用边界 /  | 目标、约束、已确认经验 | 原则条目或取舍依据 | 当前执行卡及推进记录 | 是 | 未启用 |
| `empirical-research` | 实证验证 |  | `00_项目治理/AI执行技能/empirical-research/SKILL.md` | 关键假设不确定、方案争议或试错成本高且证据会改变决策时开展最小验证；常规开发不触发 /  | 待决问题、目标、已有证据 | 验证结论与证据 | 当前执行卡及推进记录 | 是 | 未启用 |
| `review-prd-quality` | 检查 PRD 漏项和冲突 |  | `00_项目治理/AI执行技能/review-prd-quality/SKILL.md` | PRD 质量检查 /  | PRD、需求资料、验收标准 | 漏项、冲突和修订建议 | 项目推进主控 | 是 | 未启用 |
| `design-technical-solution` | 完成技术、API、数据库和风险设计 |  | `00_项目治理/AI执行技能/design-technical-solution/SKILL.md` | 技术方案 /  | 模块拆分、状态字典、技术约束 | 技术方案、API、数据库、风险 | 项目推进主控 | 是 | 未启用 |
| `plan-ai-coding-tasks` | 拆解 AI 任务及其上下文 |  | `00_项目治理/AI执行技能/plan-ai-coding-tasks/SKILL.md` | 开发计划 /  | 技术方案、规则、验收 | 可 Review 的任务清单 | 项目推进主控 | 是 | 未启用 |
| `execute-ai-coding-review` | 完成编码、验证和 Review |  | `00_项目治理/AI执行技能/execute-ai-coding-review/SKILL.md` | 编码 Review /  | 当前任务、规则、代码、测试 | 修改、验证和 Review 结论 | 项目推进主控 | 是 | 未启用 |
| `test-accept-delivery` | 执行联调、测试、回归和验收 |  | `00_项目治理/AI执行技能/test-accept-delivery/SKILL.md` | 测试验收 /  | 用例、缺陷、验收标准 | 测试、回归、验收结论 | 项目推进主控 | 是 | 未启用 |
| `prepare-stage-handoff` | 形成可续接的阶段交接摘要 |  | `00_项目治理/AI执行技能/prepare-stage-handoff/SKILL.md` | 阶段交接 /  | 主控、当前证据、风险 | 交接摘要和下一步建议 | 项目推进主控 | 是 | 未启用 |
| `retrospect-and-improve` | 度量效果并沉淀改进项 |  | `00_项目治理/AI执行技能/retrospect-and-improve/SKILL.md` | 复盘沉淀 /  | 交付结果、测试、缺陷、AI 记录 | 度量、失败案例和改进建议 | 项目推进主控 | 是 | 未启用 |

## 3. 启用与更新记录

| 编号 | 日期 | Skill | 操作 | 原因 / 影响 | 人工确认 |
|---|---|---|---|---|---|
| SK-001 |  |  | 启用 / 更新 / 停用 |  |  |

## 4. 使用规则

1. Skill 只说明稳定执行方法，项目业务事实必须读取项目主控和当前步骤列出的输入文件。
2. 当前主步骤必须在执行卡中指明本步骤需要的 Skill、规则和输入资料；未启用的 Skill 不得假设可用。
3. 复制 Skill 后不得静默改写其通用流程；项目差异写入项目专属规则或主控，并在本清单记录。
4. 如果 AI 平台支持本地 Skill 目录，可将同一份已复制 Skill 映射到该平台目录；平台适配不得形成第二份内容不同的 Skill。
