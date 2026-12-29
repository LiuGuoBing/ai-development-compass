---
name: project-kickoff-governance
description: Establish project governance for AI-assisted development. Use when starting a new project, preparing a pilot, defining roles, setting AI usage boundaries, creating stage gates, or deciding whether a project is ready to enter requirement work.
---

# Project Kickoff Governance

## Inputs

- Project name, business owner, product owner, technical owner, test owner.
- Known scope, deadline, constraints, risk areas, sensitive data boundaries.
- Existing project documents, if any.

## Actions

1. 确认项目根目录和文档根目录。已有项目先读文档根下的 `00_项目治理/项目推进主控.md`，保留进度和项目差异，不覆盖已有文件。首次装配从指定来源包的模板库取主控、项目接入装配清单，分别落为治理目录下的同名文件（去掉“模板_”）。
2. 按装配清单第 3–7 节逐项核对并补齐：根目录项目 AGENTS.md（指向实际主控，不复制母库维护指令）、治理文件、公共规则、适用技术栈、已确认的项目专属约束。明确角色、安全边界和阶段门禁；RACI 和度量表按需使用。
3. 从来源包复制已启用技能到 `00_项目治理/AI执行技能/<skill-name>/SKILL.md`，包含运行必需的配套文件。在同级“已启用技能清单.md”登记触发条件、输入、输出及主控回写位置。按第 8 节只装配当前需要的业务模板。
4. 在装配清单登记来源版本、实际项目路径和结果。在主控执行卡登记唯一当前步骤、输入、适用规则和技能、验收条件及下一动作。复核时仅使用项目副本；缺少必需来源或有冲突时列出缺项，停止受影响的装配，不伪造文件或勾选通过。

5. 按清单第 5A 节保留本地装配标准和入口模板。建仓或接入时核对每个代码根的授权，合并入口；同仓引用，独立仓按原相对路径复制适用规则到 .ai/rules/。逐仓从入口检查并登记版本与差异。未建仓只标待建，不阻塞产品阶段；不得把未核对的仓库交给编码。

## Exit Criteria

按装配清单第 10 节装配调度 V1 包、登记主控白名单，排除模板和示例；旧项目只切换已核实范围。新项目用 V1.1，按登记模板核对项目及身份。

核对治理目录中的《工程标准化规范》及项目差异。只有需要独立交接时才按清单第 8 节建立功能主档，在主控第 2B 节登记，并在该功能为当前任务时填写第 1 节的相对路径。

按装配清单第 10 节从项目入口实际打开主控、两份清单及执行卡所需文件，检查技能和规则可读、路径有效、无母库运行依赖。记录证据和待确认项；仅在适用项通过且人工确认后结束启动。

独立仓建仓、接入、升级和换栈时，按《开发工程规范装配标准》在项目治理目录的开发仓装配子目录登记每仓 JSON。首次编码前调用 init-code-rules.ps1 预览，授权补齐后执行检查。记录仓名、规则数、版本、冲突和实测范围。仅有目录或未通过校验不能视为已装配。
