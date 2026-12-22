$ErrorActionPreference = "Stop"

$root = Resolve-Path (Join-Path $PSScriptRoot "..")
Set-Location $root

Write-Host "== Check T00-T19 template files =="
$expected = 0..19 | ForEach-Object { "T{0:D2}" -f $_ }
$files = Get-ChildItem -LiteralPath ".\02_模板库" -File -Filter "T*_模板_*.md" |
  ForEach-Object {
    if ($_.Name -match "^(T\d\d)_") { $matches[1] }
  } |
  Sort-Object -Unique

$titles = Select-String -Path ".\02_模板库\T*_模板_*.md" -Pattern "^# T[0-9][0-9]" |
  ForEach-Object {
    if ($_.Line -match "# (T\d\d)") { $matches[1] }
  } |
  Sort-Object -Unique

$missingFiles = $expected | Where-Object { $_ -notin $files }
$missingTitles = $expected | Where-Object { $_ -notin $titles }

if ($missingFiles) {
  Write-Host "Missing template files: $($missingFiles -join ', ')" -ForegroundColor Red
} else {
  Write-Host "Template files complete." -ForegroundColor Green
}

if ($missingTitles) {
  Write-Host "Missing template titles: $($missingTitles -join ', ')" -ForegroundColor Red
} else {
  Write-Host "Template titles complete." -ForegroundColor Green
}

Write-Host "== Check old unnumbered template references =="
$oldPattern = "模板_(通用文档基础框架|业务背景与目标|PRD需求文档|功能清单|需求澄清问题清单|用户故事文档|页面需求与交互说明|标准化业务流程图|最小功能模块拆分|需求变更记录|UI走查清单|技术方案设计|API接口文档|数据库设计|AI编码任务清单|AI代码Review清单|联调记录|测试计划与用例|缺陷记录与回归清单|验收报告)\.md"
$oldRefs = Get-ChildItem -Recurse -File -Include "*.md", "*.html" |
  Select-String -Pattern $oldPattern |
  Where-Object {
    $line = $_.Line
    $match = [regex]::Match($line, $oldPattern)
    if (-not $match.Success) { return $false }
    $prefixStart = [Math]::Max(0, $match.Index - 4)
    $prefix = $line.Substring($prefixStart, $match.Index - $prefixStart)
    return ($prefix -notmatch "T\d\d_$")
  }

if ($oldRefs) {
  Write-Host "Old unnumbered template references found:" -ForegroundColor Yellow
  $oldRefs
} else {
  Write-Host "No old unnumbered template references found." -ForegroundColor Green
}

Write-Host "== Check platform rule entry files =="
$required = @(
  "AGENTS.md",
  "CLAUDE.md",
  "CURSOR.md",
  ".cursor\rules\ai-development-guidelines.mdc",
  "README_文件索引.md"
)

foreach ($file in $required) {
  if (Test-Path -LiteralPath $file) {
    Write-Host "Found: $file" -ForegroundColor Green
  } else {
    Write-Host "Missing: $file" -ForegroundColor Red
  }
}

Write-Host "== Check new maintenance directories =="
$dirs = @("skills", "vault", "evals", "rules", "hooks")
foreach ($dir in $dirs) {
  if (Test-Path -LiteralPath $dir) {
    Write-Host "Found: $dir" -ForegroundColor Green
  } else {
    Write-Host "Missing: $dir" -ForegroundColor Red
  }
}

Write-Host "== Check project master control =="
$masterControlRequired = @(
  ".\02_模板库\模板_项目推进主控.md",
  ".\00_入口总览\项目示例\订单审批协同\00_项目治理\项目推进主控.md"
)
foreach ($file in $masterControlRequired) {
  if (Test-Path -LiteralPath $file) {
    Write-Host "Found: $file" -ForegroundColor Green
  } else {
    Write-Host "Missing: $file" -ForegroundColor Red
  }
}

$masterIndexRef = Select-String -LiteralPath ".\README_文件索引.md" -SimpleMatch "模板_项目推进主控.md"
$masterDirectoryRef = Select-String -LiteralPath ".\00_入口总览\项目文档目录结构.md" -SimpleMatch "项目推进主控.md"
if ($masterIndexRef -and $masterDirectoryRef) {
  Write-Host "Master control references complete." -ForegroundColor Green
} else {
  Write-Host "Master control reference missing from README or project directory structure." -ForegroundColor Red
}

Write-Host "== Check project bootstrap assets =="
$bootstrapFiles = @(
  ".\02_模板库\模板_项目接入装配清单.md",
  ".\02_模板库\模板_已启用AI技能清单.md",
  ".\02_模板库\模板_真实试点验证记录.md",
  ".\04_AI约束规则\common\recommended-project-defaults.md",
  ".\04_AI约束规则\common\state-and-enum-consistency.md",
  ".\04_AI约束规则\common\api-contract-and-compatibility.md",
  ".\04_AI约束规则\common\dependency-and-license.md",
  ".\04_AI约束规则\common\document-sync.md",
  ".\04_AI约束规则\common\data-migration.md",
  ".\04_AI约束规则\common\logging-observability.md",
  ".\04_AI约束规则\common\frontend-ux.md",
  ".\04_AI约束规则\common\time-money-i18n.md"
)
foreach ($file in $bootstrapFiles) {
  if (Test-Path -LiteralPath $file) {
    Write-Host "Found: $file" -ForegroundColor Green
  } else {
    Write-Host "Missing: $file" -ForegroundColor Red
  }
}
$bootstrapIndexRefs = @(
  "模板_项目接入装配清单.md",
  "模板_已启用AI技能清单.md",
  "模板_真实试点验证记录.md",
  "recommended-project-defaults.md",
  "state-and-enum-consistency.md",
  "api-contract-and-compatibility.md",
  "dependency-and-license.md",
  "document-sync.md",
  "data-migration.md",
  "logging-observability.md",
  "frontend-ux.md",
  "time-money-i18n.md"
)
$missingBootstrapIndexRefs = $bootstrapIndexRefs | Where-Object {
  -not (Select-String -LiteralPath ".\README_文件索引.md" -SimpleMatch $_ -Quiet)
}
if ($missingBootstrapIndexRefs) {
  Write-Host "Missing bootstrap index references: $($missingBootstrapIndexRefs -join ', ')" -ForegroundColor Red
} else {
  Write-Host "Project bootstrap index references complete." -ForegroundColor Green
}

Write-Host "== Check project Skill visibility =="
$skillVisibilityFiles = @(
  ".\02_模板库\模板_项目接入装配清单.md",
  ".\02_模板库\模板_已启用AI技能清单.md",
  ".\02_模板库\模板_项目推进主控.md",
  ".\00_入口总览\AI辅助开发推进主线.md",
  ".\00_入口总览\项目示例\订单审批协同\00_项目治理\AI执行技能\已启用技能清单.md"
)
$missingSkillVisibilityFiles = $skillVisibilityFiles | Where-Object { -not (Test-Path -LiteralPath $_) }
if ($missingSkillVisibilityFiles) {
  Write-Host "Missing Skill visibility files: $($missingSkillVisibilityFiles -join ', ')" -ForegroundColor Red
} else {
  $skillVisibilityChecks = @(
    @{ File = ".\02_模板库\模板_已启用AI技能清单.md"; Text = "主要用途" },
    @{ File = ".\02_模板库\模板_项目推进主控.md"; Text = "当前步骤所需 Skills 与规则" },
    @{ File = ".\00_入口总览\AI辅助开发推进主线.md"; Text = "Skills 阶段使用映射" },
    @{ File = ".\00_入口总览\项目示例\订单审批协同\00_项目治理\项目推进主控.md"; Text = "当前步骤所需 Skills 与规则" },
    @{ File = ".\00_入口总览\项目示例\订单审批协同\00_项目治理\AI执行技能\已启用技能清单.md"; Text = "阶段映射与后续启用" }
  )
  $missingSkillVisibilityChecks = $skillVisibilityChecks | Where-Object {
    -not (Select-String -LiteralPath $_.File -SimpleMatch $_.Text -Quiet)
  }
  $sampleCopiedSkills = @(
    ".\00_入口总览\项目示例\订单审批协同\00_项目治理\AI执行技能\run-ai-development-workflow\SKILL.md",
    ".\00_入口总览\项目示例\订单审批协同\00_项目治理\AI执行技能\test-accept-delivery\SKILL.md",
    ".\00_入口总览\项目示例\订单审批协同\00_项目治理\AI执行技能\prepare-stage-handoff\SKILL.md"
  )
  $missingSampleCopiedSkills = $sampleCopiedSkills | Where-Object { -not (Test-Path -LiteralPath $_) }
  if ($missingSkillVisibilityChecks -or $missingSampleCopiedSkills) {
    $missingSkillVisibilityChecks | ForEach-Object {
      Write-Host "Missing Skill visibility marker '$($_.Text)' in $($_.File)" -ForegroundColor Red
    }
    if ($missingSampleCopiedSkills) {
      Write-Host "Missing copied sample Skills: $($missingSampleCopiedSkills -join ', ')" -ForegroundColor Red
    }
  } else {
    Write-Host "Project Skill visibility complete." -ForegroundColor Green
  }
}

Write-Host "== Check Java recommended defaults =="
$javaRecommendedDefaults = ".\04_AI约束规则\java\rules\recommended-defaults.mdc"
$javaRecommendedDefaultsRefs = @(
  ".\04_AI约束规则\java\rules\README.md",
  ".\04_AI约束规则\README_AI约束规则管理.md",
  ".\02_模板库\模板_项目接入装配清单.md"
)
if (-not (Test-Path -LiteralPath $javaRecommendedDefaults)) {
  Write-Host "Missing: $javaRecommendedDefaults" -ForegroundColor Red
} elseif ($javaRecommendedDefaultsRefs | Where-Object { -not (Select-String -LiteralPath $_ -SimpleMatch "recommended-defaults.mdc" -Quiet) }) {
  Write-Host "Java recommended defaults reference missing." -ForegroundColor Red
} else {
  Write-Host "Java recommended defaults complete." -ForegroundColor Green
}

Write-Host "== Check frontend recommended defaults =="
$frontendRecommendedDefaults = ".\04_AI约束规则\frontend\rules\recommended-defaults.mdc"
$frontendRecommendedDefaultsRefs = @(
  ".\04_AI约束规则\frontend\rules\README.md",
  ".\04_AI约束规则\README_AI约束规则管理.md",
  ".\02_模板库\模板_项目接入装配清单.md"
)
if (-not (Test-Path -LiteralPath $frontendRecommendedDefaults)) {
  Write-Host "Missing: $frontendRecommendedDefaults" -ForegroundColor Red
} elseif ($frontendRecommendedDefaultsRefs | Where-Object { -not (Select-String -LiteralPath $_ -SimpleMatch "recommended-defaults.mdc" -Quiet) }) {
  Write-Host "Frontend recommended defaults reference missing." -ForegroundColor Red
} else {
  Write-Host "Frontend recommended defaults complete." -ForegroundColor Green
}

$masterSections = @(
  "一体化推进思想",
  "需求分析结论",
  "需求—功能—主线追踪",
  "功能依赖与实施排序",
  "唯一主线推进表",
  "当前步骤执行卡",
  "当前步骤闭环门禁",
  "人工验收与偏差反馈",
  "需求与主线变更记录",
  "推进记录",
  "多人和多 AI 接入协议"
)
$missingMasterSections = $masterSections | Where-Object {
  -not (Select-String -LiteralPath ".\02_模板库\模板_项目推进主控.md" -SimpleMatch $_ -Quiet)
}
if ($missingMasterSections) {
  Write-Host "Missing master control sections: $($missingMasterSections -join ', ')" -ForegroundColor Red
} else {
  Write-Host "Master control sections complete." -ForegroundColor Green
}

$moduleClosureSections = @(
  "业务闭环定义",
  "业务逻辑闭环",
  "状态闭环",
  "数据闭环",
  "闭环完整性检查"
)
$missingModuleClosureSections = $moduleClosureSections | Where-Object {
  -not (Select-String -LiteralPath ".\02_模板库\T08_模板_最小功能模块拆分.md" -SimpleMatch $_ -Quiet)
}
if ($missingModuleClosureSections) {
  Write-Host "Missing T08 closure sections: $($missingModuleClosureSections -join ', ')" -ForegroundColor Red
} else {
  Write-Host "T08 closure sections complete." -ForegroundColor Green
}

$stateDictionaryChecks = @(
  @{ File = ".\02_模板库\T08_模板_最小功能模块拆分.md"; Text = "状态字典与展示映射" },
  @{ File = ".\02_模板库\T12_模板_API接口文档.md"; Text = "状态字典与展示约定" },
  @{ File = ".\02_模板库\T13_模板_数据库设计.md"; Text = "状态字典一致性" },
  @{ File = ".\02_模板库\T06_模板_页面需求与交互说明.md"; Text = "中文展示规则" },
  @{ File = ".\02_模板库\T15_模板_AI代码Review清单.md"; Text = "中文展示名" }
)
$missingStateDictionaryChecks = $stateDictionaryChecks | Where-Object {
  -not (Select-String -LiteralPath $_.File -SimpleMatch $_.Text -Quiet)
}
if ($missingStateDictionaryChecks) {
  $missingStateDictionaryChecks | ForEach-Object {
    Write-Host "Missing state dictionary requirement '$($_.Text)' in $($_.File)" -ForegroundColor Red
  }
} else {
  Write-Host "State dictionary and Chinese display requirements complete." -ForegroundColor Green
}

Write-Host "== Check technology-neutral core rules =="
$coreRuleFiles = @(
  ".\04_AI约束规则\java\rules\java-development.mdc",
  ".\04_AI约束规则\java\rules\web-api.mdc",
  ".\04_AI约束规则\java\rules\base.mdc",
  ".\04_AI约束规则\java\rules\global.mdc",
  ".\04_AI约束规则\frontend\rules\develop.mdc",
  ".\04_AI约束规则\frontend\rules\api.mdc",
  ".\04_AI约束规则\frontend\rules\global.mdc"
)
$projectBoundPatterns = @(
  "GYL B2B",
  "商城\\+供应链",
  "MD5\\.create",
  "/api/(admin|app|wms)",
  "Vant 4",
  "mockManager"
)
$projectBoundCoreRuleRefs = Select-String -Path $coreRuleFiles -Pattern $projectBoundPatterns
if ($projectBoundCoreRuleRefs) {
  Write-Host "Project-bound or unsafe content found in core rules:" -ForegroundColor Red
  $projectBoundCoreRuleRefs
} else {
  Write-Host "Core Java and frontend rules are technology-neutral." -ForegroundColor Green
}

Write-Host "== Check model-neutral public rules =="
$modelBoundPatterns = @(
  "你是Claude\s*[0-9]",
  "你是GPT[- ]?[0-9]",
  "\[MODE:\s*(RESEARCH|INNOVATE|PLAN|EXECUTE|REVIEW)\]",
  "思维链",
  "推理过程"
)
$publicRuleFiles = @(
  ".\04_AI约束规则\common\*.md",
  ".\04_AI约束规则\java\rules\*.mdc",
  ".\04_AI约束规则\frontend\rules\*.mdc"
)
$modelBoundRefs = Select-String -Path $publicRuleFiles -Pattern $modelBoundPatterns |
  Where-Object {
    $_.Line -notmatch "不要求.*思维链|不要求.*推理过程|暴露隐藏思维链|具体模型版本、固定模式声明、思维链"
  }

if ($modelBoundRefs) {
  Write-Host "Model-bound or reasoning-exposure rules found:" -ForegroundColor Red
  $modelBoundRefs
} else {
  Write-Host "Public rules are model-neutral." -ForegroundColor Green
}
