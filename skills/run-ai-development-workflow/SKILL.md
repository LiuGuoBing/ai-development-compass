---
name: run-ai-development-workflow
description: Orchestrate the full company AI-assisted software development workflow. Use when a user wants to start, diagnose, advance, or govern an end-to-end AI-assisted project from kickoff through requirements, module splitting, technical design, AI coding tasks, review, testing, delivery, and retrospective.
---

# Run AI Development Workflow

## Purpose

Use this as the top-level dispatcher for a project. First determine the project's current phase, then invoke the matching phase skill or produce the next-stage checklist and stage handoff summary.

## Phase Map

| Phase | Use Skill | Main Outputs |
|---|---|---|
| Project kickoff | `project-kickoff-governance` | RACI, AI boundary, stage gate |
| Product context | `collect-product-context` | Business background, PRD first-draft readiness, function list |
| Requirement structuring | `structure-requirements` | Clarification list, PRD draft and check result, user stories, process map |
| Minimum module split | `split-minimum-modules` | Full-stack minimum modules |
| Technical design | `design-technical-solution` | Tech design, API, database, permission |
| AI task planning | `plan-ai-coding-tasks` | AI coding task list and context package |
| Coding and review | `execute-ai-coding-review` | Code changes, review record, validation result |
| Test and acceptance | `test-accept-delivery` | Test cases, defects, acceptance report |
| Retrospective | `retrospect-and-improve` | AI effect metrics, failure cases, rule/template updates |

## Operating Steps

1. Read `README_文件索引.md`, `AGENTS.md`, `vault/project-state.md`, and `00_入口总览/AI辅助开发推进主线.md`.
2. Identify the current project phase from available artifacts, not from assumptions.
3. If the phase is unclear, list missing inputs and propose the earliest safe phase to start.
4. For the selected phase, produce:
   - inputs already available
   - inputs missing
   - actions to execute
   - expected outputs and templates
   - phase exit conditions
   - if the phase is product context or requirement structuring, state whether the PRD has passed at least one structured quality check
5. Produce stage handoff output:
   - current goal
   - current phase conclusion
   - validated evidence
   - unfinished work
   - whether the current phase can close
   - whether the next phase can start
   - current risks and blockers
   - recommended next step
6. Recommend status artifact updates:
   - identify the highest-priority entry document for the next session
   - update `current-state` when progress or blockers change
   - update `roadmap` when priorities or phase sequence changes
   - generate or refresh `handoff` when work crosses sessions, people, or tools
7. Update or recommend updates to `vault/project-state.md` when long-lived status changes.
8. Record repeated failures in `evals/failure-cases.md`.
9. Run `hooks/check-consistency.ps1` after changing shared templates, rules, or skill indexes.

## Guardrails

- Do not skip requirement structuring just because coding can start.
- Do not let a PRD move into module splitting before at least one structured quality check is complete.
- Do not treat chat history as the only context source; prefer durable artifacts.
- Treat one minimum module as a business closure across frontend, backend, database, permission, exception, test, and acceptance.
- Keep AI tasks small enough to review and test.
- Human review owns final quality; AI output is not automatically accepted.
- No work is complete without explicit validation evidence.
