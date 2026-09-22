# indie-dev-skills 安装脚本
# 用法：
#   .\install.ps1                # 安装全部 21 个
#   .\install.ps1 -Level p0      # 只装 P0（第 1 周推荐）
#   .\install.ps1 -Level p1      # 装 P0+P1
#   .\install.ps1 -Category core,launch   # 只装指定类目
#   .\install.ps1 -Uninstall     # 卸载本套全部 skills
# 卸载按安装清单（~/.claude/skills/.indie-dev-skills.txt，安装时自动累积记录），
# 只删本套装过的目录，不动第三方同名 skill；旧版安装无清单时退回按目录名匹配。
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
    $manifestPath = Join-Path $targetRoot '.indie-dev-skills.txt'
    if (Test-Path $manifestPath) {
        # 按安装清单卸载：只删本套装过的，不碰第三方同名目录
        $names = @(Get-Content $manifestPath | Where-Object { $_.Trim() })
        foreach ($name in $names) {
            if (-not $name) { continue }
            $dest = Join-Path $targetRoot $name
            if (Test-Path $dest) {
                Remove-Item $dest -Recurse -Force
                Write-Host "  removed  $name"
                $removed++
            }
        }
        Remove-Item $manifestPath -Force
    }
    else {
        Write-Host "未找到安装清单（旧版安装？），退回按仓内目录名匹配卸载"
        foreach ($rel in Get-AllSkillRels) {
            $name = ($rel -split '/')[1]
            $dest = Join-Path $targetRoot $name
            if (Test-Path $dest) {
                Remove-Item $dest -Recurse -Force
                Write-Host "  removed  $name"
                $removed++
            }
        }
        # 清掉可能残留的旧版清单文件（含 v2.2 首版写坏的 .json）
        Remove-Item (Join-Path $targetRoot '.indie-dev-skills.json') -Force -ErrorAction SilentlyContinue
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
$installedNames = @()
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
    $installedNames += $name
}

# 安装清单：union 累积记录本套装过哪些，供 -Uninstall 精确卸载
# 格式：纯文本每行一个 skill 名（不用 JSON——PS 5.1 的 ConvertTo-Json 会把数组包成 {"value":[...]}）
$manifestPath = Join-Path $targetRoot '.indie-dev-skills.txt'
Remove-Item (Join-Path $targetRoot '.indie-dev-skills.json') -Force -ErrorAction SilentlyContinue   # 清理 v2.2 首版坏清单
$existing = @()
if (Test-Path $manifestPath) { $existing = @(Get-Content $manifestPath | Where-Object { $_.Trim() }) }
@($existing + $installedNames | Select-Object -Unique) | Set-Content -Path $manifestPath -Encoding UTF8

Write-Host "`n已安装 $installed 个 skill 到 $targetRoot（跳过 $skipped 个）"
Write-Host "新开会话后输入 /skills 验证；或直接说「继续」读取 HANDOFF.md。"
