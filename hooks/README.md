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

在 PowerShell 7 中，从母库按装配清单第 5A 节传入完整选用列表，逐仓只读核对。例如：

```powershell
./hooks/check-code-rules.ps1 -CodeRoot F:/projects/backend -DocsRoot F:/projects/docs -Mode 复制 -Rules 'common/ai-behavior.md','java/rules/java-development.mdc','project/业务与模块边界.md'
```

同仓使用 `-Mode 引用`，文档根须位于代码根内。入口按模板每行写 `- 相对路径`。独立仓比较文件字节，换行差异也会报出。仅检查指定列表和入口中的治理文件名，不代替实际从入口访问主控、确认完整性和人工评审。

启用 retrospect-and-improve 时核对项目内复盘规范；不要求预建空经验库或报告。

项目检查要求治理目录有工程标准化规范。主控第 1 节“当前功能主档路径”可留空，填入时检查该文件是否可读。历史功能主档和验收内容仍由人工核对。

在 PowerShell 中运行：

```powershell
.\hooks\check-consistency.ps1
pwsh -File ./hooks/check-project.ps1 -Root F:/projects/example -Docs docs
```

文档就在仓库根时省略 `-Docs`。使用 PowerShell 7，退出码 0 表示基础引用检查通过，非 0 时按提示补缺。检查固定入口、装配清单第 3、4 节登记的治理和公共规则路径（不含可选试点记录）、全部已启用技能及执行卡列出的规则和技能。未登记的遗漏、版本差异、业务输入和实际验收仍须人工核对。

