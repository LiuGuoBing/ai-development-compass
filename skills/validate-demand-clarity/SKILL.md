---
name: validate-demand-clarity
description: Validate requirement clarity for incomplete, page-heavy, interaction-heavy, or exploratory product requests. Use when Codex needs to assess whether the current material is clear enough to proceed, identify missing information, decide whether prototype validation is needed, and structure follow-up questions before formal requirement work.
---

# Validate Demand Clarity

## Inputs

- Product notes, PRD draft, meeting record, prototype, screenshots, process notes, field or permission rules.
- Known goals, roles, pages, flows, exceptions, and acceptance expectations.

## Actions

1. Assess clarity across these dimensions: business goal, user roles, main flow, branch flow, abnormal flow, page states, fields, permissions, and acceptance.
2. Mark each dimension as clear, partially clear, or unclear.
3. Generate follow-up questions only for unclear or contradictory dimensions.
4. Recommend prototype validation for page-heavy, interaction-heavy, exploratory, or incomplete requirements.
5. If prototype validation is not appropriate, record the exemption reason and the replacement confirmation method.
6. Decide whether the requirement is ready for `collect-product-context` and `structure-requirements`, or whether more product input is needed first.

## Outputs

- Requirement clarity conclusion.
- Structured follow-up question list.
- Prototype validation recommendation or exemption note.
- Readiness conclusion for formal requirement structuring.

## Exit Criteria

- Blocking ambiguity is visible and categorized.
- Prototype validation recommendation is explicit.
- The next step is clear: proceed, enrich input, or hold for clarification.
