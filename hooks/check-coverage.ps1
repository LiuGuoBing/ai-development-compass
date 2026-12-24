param(
    [Parameter(Mandatory)][string]$Master,
    [Parameter(Mandatory)][string]$Step,
    [Parameter(Mandatory)][string[]]$Tasks,
    [Parameter(Mandatory)][string[]]$Tests
)
$ErrorActionPreference = 'Stop'
function Read-Rows($files, $header) {
    foreach ($file in $files) {
        $inside = $false
        foreach ($line in Get-Content -LiteralPath $file -Encoding utf8) {
            if (!$line.StartsWith('|')) { $inside = $false; continue }
            $cells = @($line.Trim('|').Split('|') | ForEach-Object { $_.Trim().Trim([char]96) })
            if ($cells[0] -eq $header[0]) { $inside = $cells[1] -eq $header[1]; continue }
            if ($inside -and $cells[0] -notmatch '^-+$') { ,$cells }
        }
    }
}
$required = @{}
$issues = @()
foreach ($r in @(Read-Rows $Master @('需求编号','用户 / 业务目标'))) {
    if ($r[5] -ne $Step) { continue }
    $ids = [regex]::Matches($r[4],'\bAC-\d+\b')
    if (!$r[0] -or !$r[2] -or !$ids.Count) { $issues += "主控缺需求、功能或验收编号：$($r[0]) $($r[2])"; continue }
    foreach ($id in $ids) { $required["$($r[2])/$($id.Value)"] = $r[0] }
}
if (!$required.Count) { throw "主控无可检查的步骤：$Step $issues" }
foreach ($kind in '任务','用例') {
    $found = @()
    if ($kind -eq '任务') { $rows = @(Read-Rows $Tasks @('编号','任务名称')); $column = 3 }
    else { $rows = @(Read-Rows $Tests @('用例编号','模块 / 功能编号与验收条件')); $column = 1 }
    foreach ($r in $rows) {
        $refs = [regex]::Matches($r[$column],'(?<![\w-])F-\d+/AC-\d+(?![\w-])')
        if (!$refs.Count -or !$r[0]) { $issues += "$kind $($r[0]) 缺编号或关联" }
        foreach ($ref in $refs) {
            if (!$required.ContainsKey($ref.Value)) { $issues += "$kind $($r[0]) 超出本步：$($ref.Value)" }
            $found += $ref.Value
        }
    }
    foreach ($key in $required.Keys) {
        if ($key -notin $found) { $issues += "$($required[$key]) $key 缺$kind" }
    }
}
if ($issues.Count) { throw ($issues -join [Environment]::NewLine) }
Write-Output "$Step 的 $($required.Count) 个功能验收编号均关联任务与用例。未判断语义或实测结果。"
