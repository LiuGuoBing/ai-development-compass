---
name: sync-template-numbering
description: Synchronize numbered template files and references. Use when adding, renaming, deleting, or changing T00-T19 templates, template titles, or README index entries.
---

# Skill: 同步模板编号

## 触发场景

当用户要求新增、调整、重命名或删除 `T00-T19` 相关模板时使用。

## 操作步骤

1. 阅读：

```text
README_文件索引.md
02_模板库/
```

2. 确认编号规则：

```text
T00-T19 为标准项目产出模板编号。
新增标准产出模板优先使用 T20+。
```

3. 同步修改：

```text
02_模板库/ 文件名
模板文件一级标题
README_文件索引.md
```

4. 检查：

```text
确认编号无缺失、无重复。
确认旧文件名没有残留引用。
确认 README 中的编号、文件名和标题一致。
```

## 输出要求

最终回复说明：

```text
新增/修改了哪些编号
同步了哪些文件
一致性检查结果
```
