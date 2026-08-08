---
name: add-ai-rule
description: Add or classify AI development rules for the company process library. Use when creating common constraints, technology-stack rules, .mdc rules, or deciding whether a rule belongs in public common rules, Java rules, frontend rules, or a project-specific repository.
---

# Skill: 新增 AI 约束规则

## 触发场景

当用户要求新增公共约束、技术栈约束、`.mdc` 规则或项目专属规则时使用。

## 操作步骤

1. 阅读：

```text
04_AI约束规则/README_AI约束规则管理.md
04_AI约束规则/公共约束缺口与补充建议.md
README_文件索引.md
```

2. 判断规则层级：

| 层级 | 目录 |
|---|---|
| 公司公共约束 | `04_AI约束规则/common/` |
| Java / 后端技术栈 | `04_AI约束规则/java/rules/` |
| 前端技术栈 | `04_AI约束规则/frontend/rules/` |
| 项目专属规则 | 不放入公共规则，建议放具体项目仓库 |

3. 过滤项目专属内容：

不得把以下内容提升为公共规则：

```text
具体系统名
具体模块名
具体 API 前缀
具体工具类路径
具体业务域
具体项目文档名
```

4. 同步索引：

```text
04_AI约束规则/README_AI约束规则管理.md
README_文件索引.md
```

## 输出要求

最终回复说明：

```text
新增规则文件
规则层级
是否存在项目专属内容
同步更新的索引
```
