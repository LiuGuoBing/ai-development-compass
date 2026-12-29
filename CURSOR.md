# CURSOR.md

## 1. 用途

本资料库提供 Cursor 项目规则，用于让 Cursor 在打开本目录时自动加载 AI 辅助开发资料库的行为准则。

规则文件位置：

```text
.cursor/rules/ai-development-guidelines.mdc
```

完整资料库维护规则见：

```text
AGENTS.md
```

Cursor 规则应与 `AGENTS.md` 保持一致。

## 2. 使用方式

在 Cursor 中打开本目录后，检查项目规则是否生效。

该规则主要约束：

1. 修改前先阅读索引和主线文档。
2. 不猜需求，不扩大范围。
3. 修改模板编号时保持文件名、标题、矩阵和 README 同步。
4. 新增规则文件放入 `04_AI约束规则`。
5. 不把项目专属规则混入公司公共规范。
6. 重复流程沉淀到 `skills/`，项目状态沉淀到 `vault/`。
7. 失败案例沉淀到 `evals/`，权限规则沉淀到 `rules/`，校验逻辑沉淀到 `hooks/`。
8. 在具体业务项目中先读取 `00_项目治理/项目推进主控.md`，其他状态文件不得形成第二套当前状态。

## 3. 与 Claude Code 的关系

Claude Code 主要读取：

```text
CLAUDE.md
```

Cursor 主要读取：

```text
.cursor/rules/*.mdc
```

两者内容应该保持一致。修改行为准则时，请同步检查：

```text
CLAUDE.md
CURSOR.md
AGENTS.md
.cursor/rules/ai-development-guidelines.mdc
```

## 4. 迁移到其他项目

如果某个具体业务项目也要使用这套规则，可以复制：

```text
CLAUDE.md
.cursor/rules/ai-development-guidelines.mdc
AGENTS.md
04_AI约束规则/common/
rules/permissions.md
02_模板库/模板_项目推进主控.md
02_模板库/模板_项目接入装配清单.md
02_模板库/模板_已启用AI技能清单.md
```

并将主控模板落为：

```text
00_项目治理/项目推进主控.md
```

再按项目技术栈选择：

```text
04_AI约束规则/java/rules/
04_AI约束规则/frontend/rules/
```

并按当前阶段复制已启用的 `skills/<skill-name>/SKILL.md` 至：

```text
00_项目治理/AI执行技能/<skill-name>/SKILL.md
```

项目内必须维护 `00_项目治理/项目接入装配清单.md` 和 `00_项目治理/AI执行技能/已启用技能清单.md`。

## 文档治理与存量迁移

维护项目资料时遵循 `01_流程规范/文档治理与存量迁移.md` 或装配后的项目副本。先查权威来源，按角色回写，保留原编号与历史证据。
