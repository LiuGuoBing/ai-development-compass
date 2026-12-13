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
3. Read project AGENTS.md and the current master card. Resolve T15 and applicable rules via `00_项目治理/项目接入装配清单.md` and `00_项目治理/AI约束规则/`. Report missing required inputs before affected work.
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

- Changes match the task.
- Required validation has run or the reason it could not run is recorded.
- Human review can make an informed accept/reject decision.
