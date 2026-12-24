---
name: plan-ai-coding-tasks
description: Convert technical design and minimum modules into AI-executable coding tasks. Use when preparing prompts, task boundaries, context packages, file-change plans, risk labels, review owners, and validation commands for AI-assisted implementation.
---

# Plan AI Coding Tasks

## Inputs

- Minimum module split, technical design, API document, database design.
- Existing codebase context and applicable AI rules.

## Actions

调度 V1 为本轮任务建立唯一 TASK 块，维护主控登记路径、父子与跨项目依赖。复用原编号，不另填表格状态。V1.1 迁移核对 legacy_id 和任务全键。

1. 按项目内《工程标准化规范》核对当前功能的获批依据，已有功能主档只引用，不另建进度表。使用 T14 或当前执行卡。并行时记录输入版本、文件归属、集成负责人及合并后验证方式。
2. Create one task per small, reviewable change. Keep the business module context attached.
3. For each task, specify:
   - goal
   - input documents
   - expected files or areas
   - output requirements
   - forbidden changes
   - applicable rules
   - risk level
   - reviewer
   - validation command or manual check
4. Mark tasks involving permissions, payments, data migration, deletion, production config, or sensitive data as high risk.
5. Separate exploratory analysis tasks from code-changing tasks.

## Outputs

- AI coding task list.
- Context package per task.
- Risk and review plan.
- Validation checklist.

## Exit Criteria

- Each AI task has clear boundaries and acceptance.
- High-risk tasks require human-led review.
- Validation method is written before implementation starts.
