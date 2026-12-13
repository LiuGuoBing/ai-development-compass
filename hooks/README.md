# Hooks

本目录用于放资料库一致性校验逻辑。

当前没有强制自动执行机制，先以可手动运行的脚本和检查清单形式维护。

## 文件

| 文件 | 用途 |
|---|---|
| `check-consistency.ps1` | 检查模板编号、标题、旧文件名残留、平台规则入口 |
| `check-project.ps1` | 按项目主控第 4.2A 节和技能清单核对实际文件 |

## 使用方式

在 PowerShell 中运行：

```powershell
.\hooks\check-consistency.ps1
pwsh -File ./hooks/check-project.ps1 -Root F:/projects/example -Docs docs
```

文档就在仓库根时省略 `-Docs`。使用 PowerShell 7，退出码 0 表示基础引用检查通过，非 0 时按提示补缺。检查固定入口、装配清单第 3、4 节登记的治理和公共规则路径（不含可选试点记录）、全部已启用技能及执行卡列出的规则和技能。未登记的遗漏、版本差异、业务输入和实际验收仍须人工核对。

