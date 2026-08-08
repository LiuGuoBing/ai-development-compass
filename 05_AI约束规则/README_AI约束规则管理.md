# AI 约束规则管理

## 1. 定位

`.mdc` 规则文件属于 AI 辅助开发中的“约束性上下文”，用于告诉 AI 在编码、改代码、生成测试和生成接口文档时必须遵守哪些项目规范。

| 类型 | 作用 | 示例 |
|---|---|---|
| 模板文件 | 规定项目要产出什么文档 | PRD、API 文档、测试用例、验收报告 |
| `.mdc` 规则文件 | 规定 AI 和开发过程必须怎么做 | Java 分层规范、Vue 组件规范、Git 规范、API 规范 |

## 2. 当前规则目录

```text
05_AI约束规则/
├─ common/
│  ├─ ai-behavior.md
│  ├─ security-and-privacy.md
│  ├─ testing-quality-gate.md
│  └─ config-and-secrets.md
├─ java/
│  └─ rules/
│     ├─ java-development.mdc
│     ├─ springboot.mdc
│     ├─ web-api.mdc
│     ├─ database.mdc
│     ├─ exception.mdc
│     ├─ git.mdc
│     └─ ...
└─ frontend/
   └─ rules/
      ├─ develop.mdc
      ├─ vue.mdc
      ├─ api.mdc
      ├─ mock.mdc
      ├─ git.mdc
      └─ ...
```

## 3. 在工作流中的位置

| 工作流环节 | 使用方式 |
|---|---|
| 技术方案设计 | 作为技术约束输入，判断方案是否符合项目架构和技术栈 |
| 开发计划与 AI 任务拆解 | 为每个 AI 编码任务标记需要引用哪些规则文件 |
| AI 辅助编码 | 将相关 `.mdc` 作为 Prompt 上下文或 Agent 规则文件 |
| AI 代码 Review | 用 `.mdc` 中的禁止事项、分层规则、命名规则、安全规则作为 Review 依据 |
| 测试与验收 | 用规则检查接口文档、Mock、错误处理、构建验证是否完整 |

## 3.1 公共规则优先级

公共规则适用于所有项目，优先于技术栈规则和项目专属规则。

| 公共规则 | 用途 |
|---|---|
| `common/ai-behavior.md` | AI 行为边界，防止猜需求、越权修改、伪造结果 |
| `common/security-and-privacy.md` | 敏感数据、安全合规、权限和审计 |
| `common/testing-quality-gate.md` | 构建、测试、Review、未执行说明 |
| `common/config-and-secrets.md` | 配置、密钥、环境隔离 |
| `common/state-and-enum-consistency.md` | 状态 / 枚举字典、稳定机器值、中文展示名和跨系统一致性 |

## 4. 推荐引用方式

在 `T14_模板_AI编码任务清单.md` 中，建议每个任务补充“适用规则文件”。

| AI 任务 | 类型 | 适用规则文件 |
|---|---|---|
| 实现订单创建接口 | 后端 | `java/rules/java-development.mdc`、`java/rules/web-api.mdc`、`java/rules/database.mdc` |
| 实现订单列表页面 | 前端 | `frontend/rules/develop.mdc`、`frontend/rules/vue.mdc`、`frontend/rules/api.mdc` |
| 修复接口异常处理 | 后端 | `java/rules/exception.mdc`、`java/rules/springboot.mdc` |
| 补充 Mock 接口 | 前端 | `frontend/rules/mock.mdc`、`frontend/rules/api.mdc` |

## 5. 规则文件分类

### 5.1 后端 Java 规则

| 规则文件 | 用途 |
|---|---|
| `java-development.mdc` | Java 项目总体开发规范、分层职责、禁止事项 |
| `springboot.mdc` | Spring Boot 通用最佳实践 |
| `web-api.mdc` | Web API 接口规范 |
| `database.mdc` | 数据库访问、SQL、表结构和数据处理规范 |
| `exception.mdc` | 异常处理、日志、事务异常规范 |
| `git.mdc` / `gitflow.mdc` | Git 提交和分支流程规范 |
| `global.mdc` | 全局约束 |

### 5.2 前端规则

| 规则文件 | 用途 |
|---|---|
| `develop.mdc` | 前端项目总体开发规范、API、Mock、组件和流程规范 |
| `vue.mdc` | Vue 3 组件、Composition API、性能、安全和测试规范 |
| `api.mdc` | 前端 API 调用规范 |
| `mock.mdc` | Mock 数据和 Mock 接口规范 |
| `getApi.mdc` | API 获取或生成相关约束 |
| `git.mdc` / `gitflow.mdc` | Git 提交和分支流程规范 |
| `global.mdc` | 全局约束 |

## 6. AI 编码任务中的使用口径

每个 AI 编码任务建议同时提供四类上下文：

```text
1. 业务上下文：用户故事、验收标准、最小功能模块拆分
2. 技术上下文：技术方案、API 文档、数据库设计、代码文件
3. 规则上下文：本任务适用的 .mdc 约束文件
4. 输出要求：修改文件、测试命令、Review 要点、风险说明
```

## 7. Review 时重点检查

| 检查项 | 来源 |
|---|---|
| 是否遵守分层职责 | Java / SpringBoot 规则 |
| 是否绕过权限、鉴权或参数校验 | API / 安全规则 |
| 是否直接操作数据库或跨层调用 | Java 分层规则 |
| 是否违反禁止事项 | 各类 `.mdc` 中的禁止项 |
| 是否同步更新 API 文档和 Mock | 前端 develop / api / mock 规则 |
| 是否执行构建、测试或必要检查 | 开发规范和 Review 清单 |

## 8. 管理建议

1. `.mdc` 文件按技术栈单独维护，不直接混入业务模板。
2. 每个项目必须把实际适用的公共规则、技术栈规则和项目专属规则复制到 `00_项目治理/AI约束规则/`，并在 `项目接入装配清单.md` 中记录来源版本。
3. 如果项目技术栈不同，应新建对应技术栈规则，如 `python/rules`、`dotnet/rules`。
4. 规则文件变更应记录版本，避免 AI 上下文前后不一致。
5. AI 任务清单中必须写明引用了哪些规则文件，方便 Review 追溯。
