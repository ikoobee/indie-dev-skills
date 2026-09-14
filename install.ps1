# indie-dev-skills 安装脚本
# 用法：
#   .\install.ps1                # 安装全部 20 个
#   .\install.ps1 -Level p0      # 只装 P0（第 1 周推荐）
#   .\install.ps1 -Level p1      # 装 P0+P1
#   .\install.ps1 -Category core,launch   # 只装指定类目
#   .\install.ps1 -Uninstall     # 卸载本套全部 skills
param(
    [ValidateSet('p0', 'p1', 'p2', 'all')]
    [string]$Level = 'all',
    [string[]]$Category = @(),
    [switch]$Uninstall
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$skillsSource = Join-Path $repoRoot 'skills'
$targetRoot = Join-Path $env:USERPROFILE '.claude\skills'

# 优先级表（未列出的默认 P2）
$priority = @{
    'core/scope-cutter'      = 0
    'core/tdd-workflow'      = 0
    'core/session-handoff'   = 0
    'launch/ship-check'      = 0
    'core/idea-validation'   = 1
    'develop/mvp-scaffold'   = 1
    'test/pre-release-qa'    = 1
    'design/landing-page'    = 1
    'launch/oss-readme'      = 1
}

function Get-AllSkillRels {
    Get-ChildItem -Path $skillsSource -Directory | ForEach-Object {
        $cat = $_.Name
        Get-ChildItem -Path $_.FullName -Directory | ForEach-Object { "$cat/$($_.Name)" }
    }
}

if ($Uninstall) {
    if (-not (Test-Path $targetRoot)) { Write-Host "nothing to uninstall ($targetRoot 不存在)"; exit 0 }
    $removed = 0
    foreach ($rel in Get-AllSkillRels) {
        $name = ($rel -split '/')[1]
        $dest = Join-Path $targetRoot $name
        if (Test-Path $dest) {
            Remove-Item $dest -Recurse -Force
            Write-Host "  removed  $name"
            $removed++
        }
    }
    Write-Host "`n已卸载 $removed 个 skill。"
    exit 0
}

# 层级语义：p0=仅P0；p1=P0+P1；p2/all=全部
function Test-Level($prio) {
    switch ($Level) {
        'p0'  { return $prio -eq 0 }
        'p1'  { return $prio -le 1 }
        'p2'  { return $true }
        'all' { return $true }
    }
}

if (-not (Test-Path $skillsSource)) { Write-Error "找不到 skills 目录：$skillsSource"; exit 1 }
New-Item -ItemType Directory -Force -Path $targetRoot | Out-Null

$installed = 0
$skipped = 0
foreach ($rel in (Get-AllSkillRels | Sort-Object)) {
    $cat, $name = $rel -split '/'
    if ($Category.Count -gt 0 -and $Category -notcontains $cat) { $skipped++; continue }
    $prio = if ($priority.ContainsKey($rel)) { $priority[$rel] } else { 2 }
    if (-not (Test-Level $prio)) { $skipped++; continue }

    $src = Join-Path $skillsSource $rel
    $dest = Join-Path $targetRoot $name
    if (Test-Path $dest) { Remove-Item $dest -Recurse -Force }   # 覆盖旧版
    Copy-Item -Path $src -Destination $dest -Recurse
    Write-Host ("  installed {0,-22} [P{1}]" -f $name, $prio)
    $installed++
}

Write-Host "`n已安装 $installed 个 skill 到 $targetRoot（跳过 $skipped 个）"
Write-Host "新开会话后输入 /skills 验证；或直接说「继续」读取 HANDOFF.md。"
