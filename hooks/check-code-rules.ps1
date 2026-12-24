param(
    [Parameter(Mandatory)][string]$CodeRoot,
    [Parameter(Mandatory)][string]$DocsRoot,
    [Parameter(Mandatory)][ValidateSet('引用','复制')][string]$Mode,
    [Parameter(Mandatory)][string[]]$Rules,
    [ValidateSet('检查','预览','补齐')][string]$Action = '检查'
)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $CodeRoot).Path
$gov = Join-Path (Resolve-Path -LiteralPath $DocsRoot).Path '00_项目治理'
$source = Join-Path $gov 'AI约束规则'
$target = if ($Mode -eq '复制') { Join-Path $root '.ai/rules' } else { $source }
$entry = Get-Content -LiteralPath (Join-Path $root 'AGENTS.md') -Raw -Encoding utf8
foreach ($label in '项目定位','代码结构','项目主控','装配清单','适用模块及技术栈','规则来源版本') {
    $lines = [regex]::Matches($entry,"(?m)^$label：([^\r\n]*)")
    if ($lines.Count -ne 1) { throw "入口字段缺失或重复：$label" }
    $value = $lines[0].Groups[1].Value.Trim()
    if (!$value -or $value.Contains('<')) { throw "入口字段未填写：$label" }
    $name = @{'项目主控'='项目推进主控.md';'装配清单'='项目接入装配清单.md'}[$label]
    if ($name) {
        $expected = Join-Path $gov $name
        if ([IO.Path]::GetFullPath($value,$root) -ne $expected -or !(Get-Item -LiteralPath $expected).Length) {
            throw "入口路径不匹配或文件为空：$label $value"
        }
    }
}
if ($entry -match '(?m)^- <[^>]+>') { throw '入口规则占位符未替换' }
$Rules = @($Rules) + @('common/ai-behavior.md','common/document-sync.md') | Sort-Object -Unique
$pending = @()
$conflicts = @()
foreach ($rule in ($Rules | Sort-Object -Unique)) {
    if (!$rule -or $rule -match '(^|/)\.\.(/|$)|[:\\]' -or [IO.Path]::IsPathRooted($rule)) { throw "无效规则路径：$rule" }
    $file = Join-Path $target $rule
    $relative = [IO.Path]::GetRelativePath($root,$file).Replace('\','/')
    if ($relative.StartsWith('../') -or [IO.Path]::IsPathRooted($relative)) { throw '引用不在代码根内，请核对装配方式' }
    if ($entry -notmatch ('(?m)^- ' + [regex]::Escape($relative) + '\s*$')) { throw "入口未列出：$relative" }
    $origin = Join-Path $source $rule
    if (!(Test-Path -LiteralPath $origin -PathType Leaf) -or !(Get-Item -LiteralPath $origin).Length) { throw "规则来源缺失或为空：$rule" }
    if ($Mode -eq '复制') {
        $cursor = $root
        foreach ($part in $relative.Split('/')) {
            $cursor = Join-Path $cursor $part
            if ((Get-Item -Force -LiteralPath $cursor -ErrorAction SilentlyContinue).Attributes -band [IO.FileAttributes]::ReparsePoint) { throw "不写入链接路径：$relative" }
        }
        if (!(Test-Path -LiteralPath $file)) {
            $pending += [pscustomobject]@{Source=$origin; Target=$file}
            Write-Output "待补齐：$relative"
        } elseif ((Get-FileHash -LiteralPath $origin).Hash -ne (Get-FileHash -LiteralPath $file).Hash) {
            $conflicts += $relative
        }
    }
}
if ($conflicts.Count) { throw "副本差异，请人工合并：$($conflicts -join ', ')" }
if ($Action -eq '预览') { Write-Output "预览结束，待补齐 $($pending.Count) 项，未写入。"; return }
if ($pending.Count -and $Action -eq '检查') { throw '缺少代码仓规则副本' }
foreach ($item in $pending) {
    $null = [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($item.Target))
    [IO.File]::Copy($item.Source,$item.Target,$false)
    if ((Get-FileHash -LiteralPath $item.Source).Hash -ne (Get-FileHash -LiteralPath $item.Target).Hash) { throw "复制后校验失败：$($item.Target)" }
}
Write-Output "已核对 $($Rules.Count) 个指定规则。仍需核对主控定位、选用范围及版本登记。"
