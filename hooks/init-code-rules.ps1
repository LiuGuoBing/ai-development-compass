#requires -Version 7.0
param(
 [Parameter(Mandatory)][string]$CodeRoot,
 [Parameter(Mandatory)][string]$DocsRoot,
 [ValidateSet('预览','补齐','检查')][string]$Action='预览'
)
$ErrorActionPreference='Stop'
$root=(Resolve-Path -LiteralPath $CodeRoot).Path
$gov=Join-Path (Resolve-Path -LiteralPath $DocsRoot).Path '00_项目治理'
$name=Split-Path $root -Leaf
$profile=Join-Path $gov "开发仓装配/$name.json"
$config=Get-Content -LiteralPath $profile -Raw -Encoding utf8 | ConvertFrom-Json
if ($config.repo -cne $name -or $config.rules -isnot [array]) { throw '仓库或规则清单不匹配' }
$lines=@()
foreach($key in '项目定位','代码结构','适用模块及技术栈','规则来源版本'){
    $value=$config.$key
    if ($value -isnot [string] -or !$value.Trim() -or $value -match '[<>\r\n]'){throw "未填写：$key"}
    $lines+="$key：$value"
}
foreach($pair in @{'项目主控'='项目推进主控.md';'装配清单'='项目接入装配清单.md'}.GetEnumerator()){
    $p=Join-Path $gov $pair.Value
    if (!(Get-Item -LiteralPath $p).Length){throw "空文件：$p"}
    $lines+=($pair.Key+'：'+[IO.Path]::GetRelativePath($root,$p).Replace('\','/'))
}
$rules=@($config.rules | Sort-Object -Unique)
foreach($required in 'common/ai-behavior.md','common/document-sync.md'){
    if($required -notin $rules){throw "缺少基础规则 $required"}
}
foreach($rule in $rules){
    if($rule -isnot [string] -or $rule -notmatch '^[\w.-]+(?:/[\w.-]+)+$' -or $rule -match '(^|/)\.{1,2}(/|$)'){throw "无效路径 $rule"}
    $src=Get-Item -LiteralPath (Join-Path $gov "AI约束规则/$rule")
    if($src.PSIsContainer -or !$src.Length){throw "规则缺失 $rule"}
}
$entry=Join-Path $root 'AGENTS.md'
if(!(Test-Path -LiteralPath $entry)){
    if($Action -eq '检查'){throw '无 AGENTS.md'}
    if($Action -eq '预览'){Write-Output "待创建 AGENTS.md，选用 $($rules.Count) 项，未写入。";return}
    $text=@("# $name 开发入口",'')+$lines+@('','编码前读主控、装配清单及以下适用规则。缺失、冲突或过期时暂停相关编码。结束前回写原任务、验证结果和未测范围。','')+@($rules | ForEach-Object {"- .ai/rules/$_"})
    New-Item -Path $entry -ItemType File -Value ($text -join "`n") | Out-Null
}
$body=Get-Content -LiteralPath $entry -Raw -Encoding utf8
foreach($line in $lines[0..3]){
    if($line -cnotin ($body -split '\r?\n')){throw "入口字段与登记不一致，请合并：$line"}
}
$listed=@([regex]::Matches($body,'(?m)^- \.ai/rules/([^\r\n]+)') | ForEach-Object {$_.Groups[1].Value.Trim()})
if(!$listed.Count -or (Compare-Object $rules $listed -CaseSensitive)){throw '入口与登记规则不一致'}
$params=@{CodeRoot=$root;DocsRoot=$DocsRoot;Rules=$rules;Mode='复制'}
& "$PSScriptRoot/check-code-rules.ps1" @params -Action $Action
if($Action -eq '补齐'){& "$PSScriptRoot/check-code-rules.ps1" @params -Action 检查}
