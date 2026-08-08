---
name: structure-requirements
description: Turn incomplete product input into structured requirements. Use when requirements need clarification, user stories, business process diagrams, acceptance criteria, requirement traceability, or a shared product-development-testing understanding before module splitting.
---

# Structure Requirements

## Inputs

- Business background, PRD draft, function list, prototype or process notes.
- Existing clarification questions and stakeholder answers.

## Actions

1. Generate or update `T04_模板_需求澄清问题清单.md`.
2. Prioritize questions as P0, P1, P2. P0 blocks design or coding.
3. Draft or update `T02_模板_PRD需求文档.md`, then perform at least one structured PRD quality check before treating it as stable.
4. Convert confirmed needs into `T05_模板_用户故事文档.md`.
5. Draw or update business process with `T07_模板_标准化业务流程图.md`.
6. Confirm main flow, branch flow, abnormal flow, state change, data change, permission, audit needs, and page states.
7. Check consistency between clarification list, PRD, user stories, business process, and page interaction description. Record conflicts instead of silently choosing one version.
8. Link user stories, process nodes, function points, and acceptance criteria.
9. Do not allow module splitting while P0 clarification questions remain open or the PRD still has unresolved blocking gaps.
10. Update the master control's requirement-analysis conclusion and `requirement -> function -> acceptance -> mainline step` traceability. Unconfirmed needs remain marked as gaps and must not silently become implementation steps.

## Outputs

- Closed and open clarification list.
- PRD draft and PRD quality check conclusion.
- User stories.
- Standard business process diagram.
- Acceptance criteria draft.
- Requirement traceability relation.
- Consistency check conclusion for clarification list, PRD, stories, flow, and page interaction.
- Updated requirement-to-function traceability in the project master control.

## Exit Criteria

- P0 clarification questions are closed.
- PRD has passed at least one structured check and blocking gaps are explicit.
- Core business flow is confirmed by product, development, and test.
- PRD, flow, and page interaction description have no unresolved major conflict.
- Acceptance criteria can be used to split minimum modules.
