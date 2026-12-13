---
name: structure-requirements
description: Turn incomplete product input into structured requirements. Use when requirements need clarification, user stories, business process diagrams, acceptance criteria, requirement traceability, or a shared product-development-testing understanding before module splitting.
---

# Structure Requirements

## Inputs

- Business background, PRD draft, function list, prototype or process notes.
- Existing clarification questions and stakeholder answers.

## Actions

1. Work from the current master step. Record only unresolved questions affecting this increment; use T04 when a separate list helps.
2. Prioritize questions as P0, P1, P2. P0 blocks design or coding.
3. Check scope, actors, rules and observable acceptance criteria against confirmed inputs. Update T02 when applicable; a small clarification can stay on the master card.
4. Use T05 when distinct user goals need clarification and T07 when branching or handoffs need a diagram. Do not duplicate existing evidence.
5. For UI changes, use T06 or a local page reference with the delta. Validate uncertain interactions before requesting new visuals. Do not infer business rules from sample data.
6. Confirm main flow, branch flow, abnormal flow, state change, data change, permission, audit needs, and page states.
7. Check consistency between clarification list, PRD, user stories, business process, and page interaction description. Record conflicts instead of silently choosing one version.
8. Link user stories, process nodes, function points, and acceptance criteria.
9. Do not allow module splitting while P0 clarification questions remain open or the PRD still has unresolved blocking gaps.
10. Update the master control's requirement-analysis conclusion and `requirement -> function -> acceptance -> mainline step` traceability. Unconfirmed needs remain marked as gaps and must not silently become implementation steps.

## Outputs

The master trace and testable criteria are required. Keep other evidence below only where relevant; reference existing local sections instead of creating empty files.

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
- The current scope has passed a structured check; unresolved blockers stop the affected work.
- Core business flow is confirmed by product, development, and test.
- PRD, flow, and page interaction description have no unresolved major conflict.
- Acceptance criteria can be used to split minimum modules.
