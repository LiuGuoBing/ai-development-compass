# Skills

本目录用于沉淀资料库维护中的重复流程。

Skill 不是普通说明文档，而是给 AI Agent 执行某类重复任务时使用的操作步骤。凡是重复出现三次以上、需要跨文件同步、容易漏改的流程，都应沉淀为 Skill。

## 当前 Skills

### 资料库维护型

| Skill | 用途 |
|---|---|
| `sync-template-numbering/` | 同步 `T00-T19` 模板编号、文件名、标题、矩阵和 README |
| `sync-agent-rules/` | 同步 `AGENTS.md`、`CLAUDE.md`、`CURSOR.md` 和 Cursor rules |
| `add-ai-rule/` | 新增公共约束或技术栈规则，并更新索引 |

### 开发流程型

| Skill | 阶段 | 用途 |
|---|---|---|
| `run-ai-development-workflow/` | 总控 | 判断项目阶段，调度从启动到复盘的完整 AI 辅助开发流程 |
| `prepare-stage-handoff/` | 交接闭环 | 生成阶段交接摘要、下一阶段入口判断、缺失项、风险和推荐下一步 |
| `project-kickoff-governance/` | 项目启动 | 建立角色、AI 使用边界、阶段门禁和度量方式 |
| `collect-product-context/` | 产品输入 | 收集并结构化业务背景、PRD、功能清单、原型、字段、权限和验收草稿 |
| `structure-requirements/` | 需求澄清 | 形成澄清问题、用户故事、业务流程图和验收标准 |
| `review-prd-quality/` | PRD 质检 | 对 PRD 初稿做完整性、冲突和遗漏项检查，输出修订建议 |
| `split-minimum-modules/` | 模块拆分 | 按最小业务闭环拆分前端、后端、数据库、权限、异常、测试和验收 |
| `design-technical-solution/` | 技术方案 | 形成架构、API、数据库、权限、状态、安全和风险设计 |
| `plan-ai-coding-tasks/` | 开发计划 | 将模块拆成可 Review、可验证的 AI 编码任务 |
| `execute-ai-coding-review/` | 编码 Review | 执行 AI 辅助编码、范围控制、验证和人工 Review |
| `test-accept-delivery/` | 测试验收 | 完成联调、测试、缺陷回归、验收和交付检查 |
| `retrospect-and-improve/` | 复盘沉淀 | 度量 AI 效果，沉淀失败案例、规则、模板、Skill 和项目状态 |

## 使用原则

1. 修改前先判断是否已有 Skill 可用。
2. Skill 只描述稳定流程，不写一次性的项目讨论。
3. Skill 变更后，需要同步更新本目录 README。
4. 开发流程型 Skill 按阶段调用；跨阶段推进时优先使用 `run-ai-development-workflow/`。
5. 阶段 Skill 只负责“怎么推进”，具体产出仍使用 `02_模板库/` 中的模板文件。
6. 总控 / 交接类 Skill 负责判断当前阶段、生成交接信息和推荐下一步，不替代阶段 Skill 本身。
