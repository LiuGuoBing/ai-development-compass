param(
    [Parameter(Mandatory)][string]$CodeRoot,
    [Parameter(Mandatory)][string]$DocsRoot,
    [Parameter(Mandatory)][ValidateSet('引用','复制')][string]$Mode,
    [Parameter(Mandatory)][string[]]$Rules
)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $CodeRoot).Path
$gov = Join-Path (Resolve-Path -LiteralPath $DocsRoot).Path '00_项目治理'
$source = Join-Path $gov 'AI约束规则'
$target = if ($Mode -eq '复制') { Join-Path $root '.ai/rules' } else { $source }
$entry = Get-Content -LiteralPath (Join-Path $root 'AGENTS.md') -Raw -Encoding utf8
foreach ($name in '项目推进主控.md','项目接入装配清单.md') {
    if (!$entry.Contains($name) -or !(Get-Item -LiteralPath (Join-Path $gov $name)).Length) {
        throw "入口未指明或治理文件为空：$name"
    }
}
if ($entry -match '(?m)^(项目主控|装配清单|适用模块及技术栈|规则来源版本)：\s*<') { throw '入口占位符未替换' }
foreach ($rule in $Rules) {
    if (!$rule -or $rule -match '(^|/)\.\.(/|$)|[:\\]' -or [IO.Path]::IsPathRooted($rule)) { throw "无效规则路径：$rule" }
    $file = Join-Path $target $rule
    $relative = [IO.Path]::GetRelativePath($root,$file).Replace('\','/')
    if ($relative.StartsWith('../') -or [IO.Path]::IsPathRooted($relative)) { throw '引用不在代码根内，请核对装配方式' }
    if ($entry -notmatch ('(?m)^- ' + [regex]::Escape($relative) + '\s*$')) { throw "入口未列出：$relative" }
    if (!(Get-Item -LiteralPath $file).Length) { throw "规则为空：$relative" }
    if ($Mode -eq '复制') {
        $origin = Join-Path $source $rule
        if ((Get-FileHash -LiteralPath $origin).Hash -ne (Get-FileHash -LiteralPath $file).Hash) { throw "副本差异：$relative" }
    }
}
Write-Output "已核对 $($Rules.Count) 个指定规则。仍需核对主控定位、选用范围及版本登记。"
