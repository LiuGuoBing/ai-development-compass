---
name: run-ai-development-workflow
description: Orchestrate the full company AI-assisted software development workflow. Use when a user wants to start, diagnose, advance, or govern an end-to-end AI-assisted project from kickoff through requirements, module splitting, technical design, AI coding tasks, review, testing, delivery, and retrospective.
---

# Run AI Development Workflow

## Purpose

Use this as the top-level dispatcher for a project. Treat `00_项目治理/项目推进主控.md` as the single dynamic source of truth, identify its one current main step, then invoke the matching phase skill or produce the next-step checklist.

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

按当前步骤选用已启用技能：目标定义或复盘用 `project-goals`，方案取舍用 `design-principles`，仅当关键不确定性会改变决策时用 `empirical-research`。不新增主步骤或例行报告。

调度 V1 只读主控白名单内唯一任务块。先核当前步骤、权限与依赖，校验失败暂停派发；接单、阻塞、中断及结束前按规范实际回写并复核，禁止从摘要猜进度。按声明版本校验；V1.1 批次失败不得部分派发。

业务项目每个主步骤都执行以下判断，不依赖单独启动复盘技能：

- 开始前按当前功能、技术栈查本地相关 BASE、EXP 和历史缺陷；核实边界，只将匹配项和验证动作列入执行卡。
- 发生人工纠正、反复返工、典型失败或有效新做法时保留事实。能改变后续做法才查重并更新原 EXP 或记待验证候选；没有经验库且无候选时不建文件。
- 关闭前在主控第 7 节记录“本轮经验：无新增”或新增、更新、复验的 EXP 及结果。只读任务只提出回写建议，不代签或关闭步骤。里程碑按需调用已启用的复盘技能整理增量。

1. For a concrete project, read `00_项目治理/项目推进主控.md` first. For framework maintenance, read `README_文件索引.md`, `AGENTS.md`, `vault/project-state.md`, and `00_入口总览/AI辅助开发推进主线.md`.
   For project execution, resolve template IDs through `00_项目治理/项目接入装配清单.md` and enabled skills through `00_项目治理/AI执行技能/已启用技能清单.md`. Use the registered local paths, not source-library filenames. If required assets are missing, report the gap and pause affected work. For initial setup without a master, start with project-kickoff-governance.
2. Confirm the control-file version, current main step, current status, previous-step evidence, required inputs, and next action. Do not infer a different current step from supporting files.
3. If the phase is unclear, list missing inputs and propose the earliest safe phase to start.
4. For the selected phase, produce:
   - inputs already available
   - inputs missing
   - actions to execute
   - expected outputs and templates
   - phase exit conditions
   - if the phase is product context or requirement structuring, state whether the PRD has passed at least one structured quality check
5. Update or propose updates to the master control file:
   - current main step and current action
   - previous-step evidence and unfinished work
   - inputs, prerequisites, dependencies, and expected outputs
   - acceptance criteria and human confirmation
   - requirement or mainline changes and affected downstream files
   - append-only progress record
6. When needed, produce a derived stage handoff output:
   - current goal
   - current phase conclusion
   - validated evidence
   - unfinished work
   - whether the current phase can close
   - whether the next phase can start
   - current risks and blockers
   - recommended next step
7. Generate roadmap, current-state, or handoff only as optional views derived from the master; they must record the source master version and must not diverge.
8. Update or recommend updates to `vault/project-state.md` when long-lived framework status changes.
9. In projects, reference failures from the master using local evidence. Only for framework maintenance, record repeated failures in `evals/failure-cases.md`.
10. Run `hooks/check-consistency.ps1` after changing shared templates, rules, or skill indexes.

## Guardrails

- Do not skip requirement structuring just because coding can start.
- Do not let a PRD move into module splitting before at least one structured quality check is complete.
- Do not treat chat history as the only context source; prefer durable artifacts.
- Treat one minimum module as a business closure across frontend, backend, database, permission, exception, test, and acceptance.
- Keep AI tasks small enough to review and test.
- Human review owns final quality; AI output is not automatically accepted.
- No work is complete without explicit validation evidence.
- A project has only one current main step. Parallel work is allowed only for independent subtasks under that step.
- Only human acceptance can close a main step. Requirement deviations must be recorded in the master before downstream documents are synchronized.
