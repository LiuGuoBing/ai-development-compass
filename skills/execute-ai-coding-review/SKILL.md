---
name: execute-ai-coding-review
description: Execute AI-assisted coding with human review discipline. Use when implementing an AI coding task, reviewing AI-generated changes, checking scope, running validation, recording review results, or preventing unrelated modifications.
---

# Execute AI Coding Review

## Inputs

- AI coding task, relevant requirements, technical design, applicable rules, codebase context.

## Actions

1. Read the task and relevant source files before editing.
2. Keep edits within the declared scope.
3. 从目标代码仓 AGENTS.md 读取唯一主控执行卡，按项目装配清单第 5A 节核对本仓技术栈、入口、实际规则路径与版本。同仓读文档规则，独立仓检查 .ai/rules/ 副本与项目有效规则一致。缺失、冲突或过期时暂停相关编码，报告差异，不自行覆盖。评审按 T15 核对实际遵循情况。
4. Run the validation method defined in the task.
5. Use `T15_模板_AI代码Review清单.md` to review:
   - requirement match
   - scope control
   - security and privacy
   - error handling
   - tests and regressions
   - maintainability
6. Record failures and regression evidence in the project review or defect record and reference it from the current master step.

## Outputs

- Code or document changes.
- Validation result.
- AI code review checklist.
- Known risks or follow-up tasks.

## Exit Criteria

执行开发任务时按调度 V1 更新 TASK 块的结果、修改文件、验证证据、下一角色及同步情况，追加历史和修订。校验回读后才可提交评审；只读评审不代写状态。V1.1 按 document-sync.md 回写交接事件并核对末事件。

- Changes match the task.
- Required validation has run or the reason it could not run is recorded.
- Human review can make an informed accept/reject decision.
