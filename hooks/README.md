# Hooks

本目录用于放资料库一致性校验逻辑。

PowerShell 脚本入库统一使用 UTF-8 BOM，详见[工程标准化规范](../01_流程规范/工程标准化规范.md#脚本存库编码)。

当前没有强制自动执行机制，先以可手动运行的脚本和检查清单形式维护。

## 文件

| 文件 | 用途 |
|---|---|
| `check-consistency.ps1` | 检查模板编号、标题、旧文件名残留、平台规则入口 |
| `check-project.ps1` | 按项目主控第 4.2A 节和技能清单核对实际文件 |

## 使用方式

调度 V1（Python 3.10+，标准库）：在母库运行 `python hooks/check-dispatch.py 01_流程规范/任务调度V1/脱敏示例.md`。项目副本使用 `python check-dispatch.py --package . 任务.md 交接.md`（在规范包目录运行，换成全部实际文档路径）。仅退出 0 可消费。校验器针对随附 Schema 的字段子集及业务规则，不验证授权真实性、证据内容或历史快照差异。

运行 `python hooks/test-dispatch.py` 回归两版协议。`--output full --root <共同文档根>` 返回 documents 和 decisions；路径超出根目录时整批失败。

以下机制参考 GitHub Spec Kit 的覆盖分析、OpenSpec 的增量变更和 Ruler 的单源分发，按本库格式独立实现，不依赖外部工具。

### 本步编号覆盖（可选）

在 PowerShell 7 传入主控及仅含当前步骤的 T14、T17 Markdown 文件，可传路径数组：

```powershell
./hooks/check-coverage.ps1 -Master ./项目推进主控.md -Step S001 -Tasks ./任务.md -Tests ./用例.md
```

使用模板原表头及半角竖线，不在单元格内嵌竖线。主控第 2B 节按 R-001、F-001、AC-01 登记，任务输入和用例第二列填 F-001/AC-01。检查关联缺失和超范围，不推断遗漏整条需求、业务语义或实测结论。非标准编号或小改动在执行卡人工核对。

### 代码规则分发

下方命令默认只检查。加 `-Action 预览` 列出待补文件；确认后加 `-Action 补齐` 仅复制缺失副本。先按模板配置 AGENTS.md，已有差异或入口漏列时不执行补齐。完成后用默认检查复核。

在 PowerShell 7 中，从母库按装配清单第 5A 节传入完整选用列表，逐仓只读核对。例如：

```powershell
./hooks/check-code-rules.ps1 -CodeRoot F:/projects/backend -DocsRoot F:/projects/docs -Mode 复制 -Rules 'common/ai-behavior.md','java/rules/java-development.mdc','project/业务与模块边界.md'
```

同仓使用 `-Mode 引用`，文档根须位于代码根内。入口按模板每行写 `- 相对路径`。检查六个入口字段和治理文件实际路径，自动纳入 common/ai-behavior.md 和 common/document-sync.md。独立仓比较文件字节，换行差异也会报出。存量入口先按模板补齐字段；平台识别、规则适用性、版本和回写事实仍需人工复核。

启用 retrospect-and-improve 时核对项目内复盘规范；不要求预建空经验库或报告。

项目检查要求治理目录有工程标准化规范。主控第 1 节“当前功能主档路径”可留空，填入时检查该文件是否可读。历史功能主档和验收内容仍由人工核对。

在 PowerShell 中运行：

```powershell
.\hooks\check-consistency.ps1
pwsh -File ./hooks/check-project.ps1 -Root F:/projects/example -Docs docs
```

文档就在仓库根时省略 `-Docs`。使用 PowerShell 7，退出码 0 表示基础引用检查通过，非 0 时按提示补缺。检查固定入口、装配清单第 3、4 节登记的治理和公共规则路径（不含可选试点记录）、全部已启用技能及执行卡列出的规则和技能。未登记的遗漏、版本差异、业务输入和实际验收仍须人工核对。

## 文档治理与存量迁移

运行 `python hooks/check-docs.py 项目文档根目录`，每次一个项目。默认核对普通 Markdown 行内相对路径、编号头重复或占位、阶段目录和主控。历史快照与模板跳过，按实际目录追加 `--skip 目录名`。旧目录试迁可用 `--links-only`。不解析锚点、引用式链接、复杂嵌套或任务状态。错误退出 1。配合 check-project.ps1 和 check-dispatch.py 使用。运行 `python hooks/test-docs.py` 复验。
文件名以“备份.md”结尾的快照单列显示，不计入现行错误。默认略过隐藏路径、99_ 和备份_ 前缀路径、模板目录与模板文件。--skip 按名称匹配。编号检查限于引用行内的文档编号头，不检查完全缺失的编号头。

## 独立开发仓首次编码前检查

新建、接入、升级或更换技术栈时，在创建目录后、首次编码前运行 hooks/init-code-rules.ps1（PowerShell 7）。按装配清单 5A 选取公共、技术栈、项目专属规则及依赖，将确认的集合登记到项目文档 00_项目治理/开发仓装配/代码仓目录名.json。一个仓一份。示例仅演示字段，正式项目须按实际技术栈扩充 rules。

```json
{"repo":"demo","项目定位":"示例","代码结构":"src","适用模块及技术栈":"示例模块","规则来源版本":"v1","rules":["common/ai-behavior.md","common/document-sync.md"]}
```

从母库根执行，路径使用实际仓根。独立仓没有母库时，可配套分发两个规则脚本到同一工具目录。

```powershell
./hooks/init-code-rules.ps1 -CodeRoot ../demo -DocsRoot ../demo-docs -Action 预览
./hooks/init-code-rules.ps1 -CodeRoot ../demo -DocsRoot ../demo-docs -Action 补齐
./hooks/init-code-rules.ps1 -CodeRoot ../demo -DocsRoot ../demo-docs -Action 检查
```

授权后补齐仅创建缺失入口及选定副本，保留已存在的本地文件。已有入口按模板合并，冲突需先解决。检查对照登记字段、主控和装配清单路径、选用集合及源文件哈希，未验证母库提交真实性或 AI 运行时加载。把检查作为初始化流程和构建前置步骤，失败停止相关编码。仅创建文件夹不会运行脚本。同仓引用继续用原检查器。
