---
name: review-prd-quality
description: Review a PRD draft for completeness, conflict, and missing information before module splitting. Use when a PRD exists but may still have gaps in goals, scope, roles, rules, data, flow, interaction, exceptions, or acceptance.
---

# Review PRD Quality

## Inputs

- PRD draft.
- Clarification question list.
- Function list, prototype, process notes, and acceptance notes when available.

## Actions

1. Review the PRD against these dimensions: goal, scope boundary, target roles, key scenarios, business rules, data definitions, status flow, permissions, page interaction, exceptions, and acceptance.
2. Distinguish between blocking gaps and non-blocking improvements. Blocking gaps should become P0 clarification items.
3. Compare PRD with `T04_模板_需求澄清问题清单.md`, `T05_模板_用户故事文档.md`, and `T06_模板_页面需求与交互说明.md` when they exist.
4. Record conflicts instead of resolving them silently.
5. Output a short review result with three parts: confirmed completeness, missing items, and revision suggestions.
6. Do not rewrite the entire PRD. The purpose is to improve review quality and decide whether the PRD can move forward.

## Outputs

- PRD quality review conclusion.
- Blocking gaps and non-blocking improvements.
- Recommended revisions and follow-up clarification items.

## Exit Criteria

- Blocking gaps are either closed or explicitly moved into the clarification list.
- The team can tell whether the PRD is ready for stories, process mapping, and module splitting.
