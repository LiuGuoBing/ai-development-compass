---
name: prepare-stage-handoff
description: Prepare a stage handoff summary for an AI-assisted development project. Use when Codex needs to summarize the current phase conclusion, judge readiness for the next phase, list missing inputs, record risks and blockers, and recommend the next step without re-evaluating the whole project workflow.
---

# Prepare Stage Handoff

## Inputs

- The current version of `00_项目治理/项目推进主控.md`.
- Current phase documents and outputs.
- Known missing inputs, risks, blockers, and acceptance results.
- Relevant stage gate criteria.

## Actions

1. Read the master control file and use its current main step as the only current-state source.
2. Identify the current phase and its expected exit conditions.
3. Summarize the current phase conclusion in one concise statement.
4. Record validated evidence such as compile, test, run, review, or manual verification results.
5. List unfinished work that must carry forward.
6. Judge whether the phase can close and whether the next phase can start.
7. List missing inputs that block the next phase.
8. Record current risks and blockers.
9. Recommend the next concrete action and the reading order for the next session.
10. Update the master control first; generate `current-state`, `roadmap`, or `handoff` only as derived views with the source master version.

## Outputs

- Stage handoff summary.
- Validated evidence summary.
- Unfinished-work list.
- Next-phase readiness judgment.
- Missing-input list.
- Risk and blocker list.
- Recommended next action.

## Exit Criteria

- The next person or AI can continue without rescanning the entire project.
- The handoff clearly states whether the phase is ready to close.
