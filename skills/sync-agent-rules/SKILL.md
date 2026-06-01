---
name: sync-agent-rules
description: Synchronize AI agent behavior rules across AGENTS.md, CLAUDE.md, CURSOR.md, and Cursor .mdc rule files. Use when communication preferences, safety rules, validation rules, platform entry files, or agent operating principles change.
---

# Skill: 同步 Agent 规则

## 触发场景

当用户要求调整 AI 行为偏好、平台入口规则、工作方式、红线、验证方式时使用。

## 操作步骤

1. 阅读：

```text
AGENTS.md
CLAUDE.md
CURSOR.md
.cursor/rules/ai-development-guidelines.mdc
README_文件索引.md
```

2. 判断规则类型：

| 类型 | 主要落点 |
|---|---|
| 通用 Agent 行为 | `AGENTS.md` |
| Claude Code 适配 | `CLAUDE.md` |
| Cursor 说明 | `CURSOR.md` |
| Cursor 自动规则 | `.cursor/rules/ai-development-guidelines.mdc` |

3. 同步原则：

```text
AGENTS.md 是最完整的通用入口。
CLAUDE.md 和 Cursor rules 只保留平台适配和核心摘要。
核心行为准则变更时，必须检查四处是否需要同步。
```

4. 检查：

```text
确认 AGENTS.md 包含完整规则。
确认 CLAUDE.md 指向 AGENTS.md。
确认 CURSOR.md 指向 .cursor/rules 和 AGENTS.md。
确认 .cursor/rules/*.mdc 与 AGENTS.md 不冲突。
```

## 输出要求

最终回复说明：

```text
同步了哪些平台入口
哪些规则以 AGENTS.md 为准
是否存在未同步风险
```
