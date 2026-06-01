---
name: sync-template-numbering
description: Synchronize numbered template files and references. Use when adding, renaming, deleting, or changing T00-T19 templates, template titles, matrix references, template mapping files, or README index entries.
---

# Skill: 同步模板编号

## 触发场景

当用户要求新增、调整、重命名或删除 `T00-T19` 相关模板时使用。

## 操作步骤

1. 阅读：

```text
README_文件索引.md
03_图表矩阵/开发AI辅助流程_角色输入产出矩阵.md
03_图表矩阵/角色输入产出矩阵_模板对应关系.md
02_模板库/
```

2. 确认编号规则：

```text
T00-T19 为角色输入产出矩阵中的产出模板编号。
新增矩阵产出模板优先使用 T20+。
```

3. 同步修改：

```text
02_模板库/ 文件名
模板文件一级标题
03_图表矩阵/开发AI辅助流程_角色输入产出矩阵.md
03_图表矩阵/角色输入产出矩阵_模板对应关系.md
README_文件索引.md
```

4. 检查：

```text
确认编号无缺失、无重复。
确认旧文件名没有残留引用。
确认矩阵中的产出编号和模板对应关系一致。
```

## 输出要求

最终回复说明：

```text
新增/修改了哪些编号
同步了哪些文件
一致性检查结果
```
