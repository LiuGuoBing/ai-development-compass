# Hooks

本目录用于放资料库一致性校验逻辑。

当前没有强制自动执行机制，先以可手动运行的脚本和检查清单形式维护。

## 文件

| 文件 | 用途 |
|---|---|
| `check-consistency.ps1` | 检查模板编号、标题、旧文件名残留、平台规则入口 |

## 使用方式

在 PowerShell 中运行：

```powershell
.\hooks\check-consistency.ps1
```

