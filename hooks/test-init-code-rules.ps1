#requires -Version 7.0
$ErrorActionPreference='Stop'
$base=Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
$code=Join-Path $base 'demo'
$docs=Join-Path $base 'docs'
$gov=Join-Path $docs '00_项目治理'
$init=Join-Path $PSScriptRoot 'init-code-rules.ps1'
New-Item -ItemType Directory -Path $code,"$gov/开发仓装配","$gov/AI约束规则/common" | Out-Null
foreach($name in '项目推进主控','项目接入装配清单'){Set-Content "$gov/$name.md" 'demo'}
foreach($name in 'ai-behavior','document-sync'){Set-Content "$gov/AI约束规则/common/$name.md" 'demo'}
Set-Content "$gov/开发仓装配/demo.json" '{"repo":"demo","项目定位":"示例","代码结构":"src","适用模块及技术栈":"测试","规则来源版本":"v1","rules":["common/ai-behavior.md","common/document-sync.md"]}'
$argsMap=@{CodeRoot=$code;DocsRoot=$docs}
& $init @argsMap -Action 预览
if(Get-ChildItem $code -Force){throw '预览写入'}
& $init @argsMap -Action 补齐
& $init @argsMap -Action 补齐
function Assert-Blocked([string]$pattern){
    try { & $init @argsMap -Action 补齐 } catch {if($_.Exception.Message -match $pattern){return};throw}
    throw "未拦截 $pattern"
}
$entry="$code/AGENTS.md"
$original=Get-Content $entry -Raw
Set-Content $entry ($original.Replace('v1','v2'))
Assert-Blocked '登记不一致'
Set-Content $entry $original
$copy="$code/.ai/rules/common/document-sync.md"
Set-Content $copy 'local'
Assert-Blocked '副本差异'
if((Get-Content $copy) -ne 'local'){throw '已覆盖'}
Write-Output 'PASS'
