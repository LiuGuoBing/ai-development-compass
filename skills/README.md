# Skills

本目录用于沉淀资料库维护中的重复流程。

Skill 不是普通说明文档，而是给 AI Agent 执行某类重复任务时使用的操作步骤。凡是重复出现三次以上、需要跨文件同步、容易漏改的流程，都应沉淀为 Skill。

## 当前 Skills

### 主线总控型

| Skill | 用途 |
|---|---|
| `run-ai-development-workflow/` | 读取项目推进主控，按当前唯一主步骤调度从启动到复盘的完整 AI 辅助开发流程 |
| `prepare-stage-handoff/` | 先回写主控，再按需生成阶段交接摘要、入口判断、缺失项、风险和下一步 |

### 主线阶段型

| Skill | 阶段 | 用途 |
|---|---|---|
| `project-kickoff-governance/` | 项目启动 | 建立角色、AI 使用边界、阶段门禁和度量方式 |
| `collect-product-context/` | 产品输入 | 收集并结构化业务背景、PRD、功能清单、原型、字段、权限和验收草稿 |
| `structure-requirements/` | 需求澄清 | 形成澄清问题、用户故事、业务流程图和验收标准 |
| `split-minimum-modules/` | 模块拆分 | 按最小业务闭环拆分前端、后端、数据库、权限、异常、测试和验收 |
| `design-technical-solution/` | 技术方案 | 形成架构、API、数据库、权限、状态、安全和风险设计 |
| `plan-ai-coding-tasks/` | 开发计划 | 将模块拆成可 Review、可验证的 AI 编码任务 |
| `execute-ai-coding-review/` | 编码 Review | 执行 AI 辅助编码、范围控制、验证和人工 Review |
| `test-accept-delivery/` | 测试验收 | 完成联调、测试、缺陷回归、验收和交付检查 |
| `retrospect-and-improve/` | 复盘沉淀 | 度量 AI 效果，沉淀失败案例、规则、模板、Skill 和项目状态 |

### 扩展能力型

| Skill | 对应扩展 | 用途 |
|---|---|---|
| `validate-demand-clarity/` | 需求收敛增强 | 对模糊需求做清晰度评估、追问和原型验证判断 |
| `project-goals/` | 目标校准 | 项目启动、目标调整或迭代复盘时，将业务结果拆为可核验的成功指标 |
| `design-principles/` | 原则决策 | 建立项目决策原则、比较可行方案或复盘重复纠偏时，明确取舍和适用边界 |
| `empirical-research/` | 实证验证 | 关键假设不确定、方案争议或试错成本高且证据会改变决策时开展最小验证；常规开发不触发 |
| `review-prd-quality/` | PRD 质量检查 | 对 PRD 初稿做完整性、冲突和遗漏项检查，输出修订建议 |

说明：

- `create-prd-skill` / `check-prd-skill` 在本资料库中按“PRD 生成与检查扩展”接入，不原样复制为第二套本地大 Skill。
- 当前优先复用 `collect-product-context/`、`structure-requirements/` 和 `review-prd-quality/` 承接该扩展。
- 对应挂载规则见 `00_入口总览/扩展能力挂载清单.md`，模板映射见 `01_流程规范/PRD生成与检查扩展_模板映射说明.md`。

### 资料库维护型

| Skill | 用途 |
|---|---|
| `sync-template-numbering/` | 同步 `T00-T19` 模板编号、文件名、标题、矩阵和 README |
| `sync-agent-rules/` | 同步 `AGENTS.md`、`CLAUDE.md`、`CURSOR.md` 和 Cursor rules |
| `add-ai-rule/` | 新增公共约束或技术栈规则，并更新索引 |

## 使用原则

1. 修改前先判断是否已有 Skill 可用。
2. Skill 只描述稳定流程，不写一次性的项目讨论。
3. Skill 变更后，需要同步更新本目录 README。
4. 所有项目都先按主线推进；是否启用扩展能力由阶段复杂度和任务指令决定。
5. 开发流程型 Skill 按阶段调用；跨阶段推进时优先使用 `run-ai-development-workflow/`。
6. 阶段 Skill 只负责“怎么推进”，具体产出仍使用 `02_模板库/` 中的模板文件。
7. 扩展能力型 Skill 不替代主线，只在需要时挂载增强。
8. 总控 / 交接类 Skill 负责判断当前阶段、生成交接信息和推荐下一步，不替代阶段 Skill 本身。
9. 具体项目只有 `00_项目治理/项目推进主控.md` 可以声明当前主步骤；其他 Skill 和状态文件只能读取或回写该主控。
10. 项目接入时，必须将当前阶段已启用的 Skill 复制到 `00_项目治理/AI执行技能/<skill-name>/SKILL.md`，并用 `已启用技能清单.md` 记录来源版本、触发条件、输入、输出和主控回写位置；未启用 Skill 不复制。
