---
name: retrospect-and-improve
description: Retrospect AI-assisted development outcomes and improve reusable assets. Use after a project or milestone to measure AI effectiveness, capture useful prompts, record failure cases as evals, update rules, improve templates, and refresh vault state.
---

# Retrospect And Improve

## Inputs

- Delivery result, review records, test results, defects, time data, AI task records, stakeholder feedback.

## Actions

1. Use `02_模板库/模板_AI效果度量表.md` to measure adoption, saved time, rework, defects, and useful scenarios.
2. Add repeated failures to `evals/failure-cases.md`.
3. Add repeated successful procedures to `skills/` only when they are stable and reusable.
4. Add repeated rules or constraints to `04_AI约束规则/` or `rules/` according to scope.
5. Update `vault/project-state.md` and `vault/decisions.md` for long-lived status and decisions.
6. If template numbering, platform rules, or directories change, run `hooks/check-consistency.ps1`.

## Outputs

- AI effectiveness summary.
- Failure cases and regression checks.
- Rule, template, or skill improvement suggestions.
- Updated project state and decisions.

## Exit Criteria

- Lessons are captured in the right durable location.
- Repeated failures have prevention or detection measures.
- The process library is easier to reuse in the next project.
