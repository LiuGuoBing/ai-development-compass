param(
    [Parameter(Mandatory)][string]$Root,
    [string]$Docs = '.'
)
$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path -LiteralPath $Root).Path
$base = [IO.Path]::GetFullPath($Docs, $repo)
$gov = '00_项目治理'

function Read-Local([string]$path, [string]$folder = $base) {
    $path = $path.Trim(' ', [char]96)
    if (!$path -or $path -match '<|\.\.\.|(^|[/\\])\.\.([/\\]|$)' -or [IO.Path]::IsPathRooted($path)) {
        throw "请填写项目内实际相对路径：$path"
    }
    $file = Join-Path $folder $path
    if (!(Test-Path -LiteralPath $file -PathType Leaf)) { throw "缺少项目文件：$file" }
    $body = Get-Content -LiteralPath $file -Raw -Encoding utf8
    if ([string]::IsNullOrWhiteSpace($body)) { throw "空文件：$file" }
    return $body
}

function Rows($body, $heading) {
    $inside = $false
    foreach ($line in ($body -split '\r?\n')) {
        if ($line -match '^##+ ') {
            if ($inside) { return }
            $inside = $line.StartsWith($heading)
        } elseif ($inside -and $line.StartsWith('|') -and $line -notmatch '^\|\s*-') {
            ,@($line.Trim('|').Split('|') | ForEach-Object { $_.Trim(' ', [char]96) })
        }
    }
    if (!$inside) { throw "找不到章节：$heading" }
}

$null = Read-Local 'AGENTS.md' $repo
$master = Read-Local "$gov/项目推进主控.md"
$null = Read-Local "$gov/工程标准化规范.md"
foreach ($row in (Rows $master '## 1.')) {
    if ($row[0] -eq '当前功能主档路径' -and $row[1]) {
        $null = Read-Local $row[1]
    }
}
$manifest = Read-Local "$gov/项目接入装配清单.md"
$skills = Read-Local "$gov/AI执行技能/已启用技能清单.md"
foreach ($section in '## 3.', '## 4.') {
    $items = @(Rows $manifest $section | Select-Object -Skip 1)
    if (!$items.Count) { throw "装配清单缺少登记项：$section" }
    foreach ($row in $items) {
        if ($section -eq '## 3.' -and $row[0] -match '试点') { continue }
        $path = if ($section -eq '## 3.') { $row[2] } else { $row[1] }
        if ($path -ne 'AGENTS.md') { $null = Read-Local $path }
    }
}
$enabled = @()
foreach ($row in (Rows $skills '## 2.')) {
    if ($row[-1] -ne '已启用') { continue }
    $null = Read-Local $row[3]
    if ($row[0] -eq 'retrospect-and-improve') {
        $null = Read-Local '08_复盘沉淀/复盘与经验积累规范.md'
    }
    $enabled += $row[3]
}
$count = 0
foreach ($row in (Rows $master '### 4.2A ')) {
    if ($row[0] -notin 'Skill','规则') { continue }
    $null = Read-Local $row[1]
    if ($row[0] -eq 'Skill' -and $row[1] -notin $enabled) { throw "主控引用未启用技能：$($row[1])" }
    $count++
}
if (!$count) { throw '执行卡未登记规则或技能' }
Write-Output "基础引用检查通过：已启用技能 $($enabled.Count)，当前引用 $count。仍需人工验收。"
