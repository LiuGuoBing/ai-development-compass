---
name: plan-ai-coding-tasks
description: Convert technical design and minimum modules into AI-executable coding tasks. Use when preparing prompts, task boundaries, context packages, file-change plans, risk labels, review owners, and validation commands for AI-assisted implementation.
---

# Plan AI Coding Tasks

## Inputs

- Minimum module split, technical design, API document, database design.
- Existing codebase context and applicable AI rules.

## Actions

1. Use `T14_模板_AI编码任务清单.md`.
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
