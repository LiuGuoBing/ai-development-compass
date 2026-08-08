---
name: collect-product-context
description: Collect and normalize product and business context before AI-assisted development. Use when product requirements are incomplete, scattered, informal, or need to be turned into initial PRD, function list, business goals, roles, flows, fields, permissions, and acceptance drafts.
---

# Collect Product Context

## Inputs

- Product notes, meeting records, screenshots, prototype links, legacy documents, customer feedback.
- Known business goal, user roles, function ideas, pain points, deadlines.

## Actions

1. Sort available material into business background, scope, roles, flows, pages, page states, data fields, permissions, exceptions, and acceptance notes.
2. Evaluate requirement clarity before treating the input as ready. Check whether goals, roles, flows, fields, permissions, exceptions, and acceptance have enough information.
3. Judge whether the available material is sufficient to create a PRD first draft. If goals, scope boundary, key roles, main flow, or acceptance are missing, route the gaps into clarification instead of pretending the PRD is ready.
4. Prioritize source collection in this order when relevant: prototype or page state material, business flow material, PRD or meeting notes, field and permission rules, then supplementary attachments.
5. Use `T01_模板_业务背景与目标.md` for why the project exists and how success is measured.
6. Use `T02_模板_PRD需求文档.md` for business goals, scope boundary, business rules, page requirements, and acceptance criteria.
7. Use `T03_模板_功能清单.md` for module list, priority, version boundary, and status.
8. Use `T04_模板_需求澄清问题清单.md` for missing or conflicting information, especially gaps that block a usable PRD first draft.
9. Continue asking for missing information when unknowns block requirement clarity or PRD draft quality. Do not fill gaps by invention.
10. Mark whether the requirement should enter prototype validation. Recommend prototype validation for page-heavy, interaction-heavy, exploratory, or obviously incomplete inputs.
11. Update `00_项目治理/项目推进主控.md` with the requirement source, initial target and boundary, known and unknown requirement-analysis items, and the current requirement-baseline step. Do not create implementation steps before blocking requirement gaps are explicit.

## Outputs

- Business background and goals.
- PRD draft or structured requirement draft.
- Function list.
- Clarification question list.
- Initial acceptance criteria.
- Requirement clarity conclusion.
- PRD first-draft readiness judgment.
- Prototype validation recommendation or exemption note.
- Updated master-control requirement input and current baseline step.

## Exit Criteria

- At least one usable source exists: PRD, prototype, function list, process notes, or meeting record.
- Core roles, flows, fields, permissions, and exceptions have initial descriptions.
- Major unknowns that block structured requirements have been converted into explicit questions.
- Unknowns are recorded and ready for requirement structuring.
