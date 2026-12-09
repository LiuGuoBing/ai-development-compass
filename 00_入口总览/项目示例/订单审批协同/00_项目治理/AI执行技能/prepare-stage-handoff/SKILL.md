---
name: prepare-stage-handoff
description: Prepare a stage handoff summary for an AI-assisted development project.
---

# Prepare Stage Handoff

## Purpose

用于汇总当前阶段结论，判断下一阶段准入，列出缺失输入、风险和阻塞，并在不重新评估完整项目流程的前提下给出下一步建议。

## Inputs

- 当前版本的 `00_项目治理/项目推进主控.md`、本阶段产出、已验证证据、缺失输入、风险、阻塞和验收结果。

## Actions

1. 以主控当前主步骤作为唯一当前状态来源，识别本阶段退出条件。
2. 汇总已验证证据、未完成项、风险和阻塞，判断阶段能否关闭、下一阶段能否开始。
3. 先更新主控；再生成 `阶段交接摘要` 等派生视图，并记录来源主控版本。

## Outputs

- 阶段交接摘要、验证证据摘要、未完成项、下一阶段准入判断、缺失输入、风险与阻塞、推荐下一动作。

## Exit Criteria

- 下一位人员或 AI 无需重新扫描整个项目，即可继续当前工作并理解阶段是否可关闭。
