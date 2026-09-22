# skill-lint.ps1 — indie-dev-skills 静态自检（只读，本地与 CI 共用）
# 检查：SKILL.md 存在性 / frontmatter(name=目录名, description) / 引用完整(断链与跨skill标注)
#      / checkbox 格式 / README 数量声明对账 / install.ps1 优先级表指向
# 发现问题输出清单并 exit 1；全过输出 OK。
# 用法：pwsh scripts/skill-lint.ps1   （或 powershell -ExecutionPolicy Bypass -File scripts/skill-lint.ps1）
$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$skillsRoot = Join-Path $repoRoot 'skills'
$errors = @()

function Show-Rel($dir) { "skills/$(Split-Path -Leaf (Split-Path -Parent $dir.FullName))/$(Split-Path -Leaf $dir.FullName)" }

# 1) 每个 skill 目录必须有 SKILL.md
$skillDirs = @(Get-ChildItem $skillsRoot -Directory | ForEach-Object { Get-ChildItem $_.FullName -Directory })
foreach ($d in $skillDirs) {
    if (-not (Test-Path (Join-Path $d.FullName 'SKILL.md'))) {
        $errors += "缺 SKILL.md：$(Show-Rel $d)"
    }
}

# 2) frontmatter：name = 目录名；description 存在且 ≤ 1024 字符
foreach ($d in $skillDirs) {
    $f = Join-Path $d.FullName 'SKILL.md'
    if (-not (Test-Path $f)) { continue }
    $raw = Get-Content $f -Raw
    if ($raw -notmatch '(?m)^name:\s*(\S+)\s*$') {
        $errors += "frontmatter 缺 name：$(Show-Rel $d)"
    }
    elseif ($Matches[1] -ne (Split-Path -Leaf $d.FullName)) {
        $errors += "name($($Matches[1])) 与目录名不一致：$(Show-Rel $d)"
    }
    if ($raw -notmatch '(?m)^description:\s*(.+)$') {
        $errors += "frontmatter 缺 description：$(Show-Rel $d)"
    }
    elseif ($Matches[1].Length -gt 1024) {
        $errors += "description 超 1024 字符：$(Show-Rel $d)"
    }
}

# 3) 引用完整：SKILL.md 里提到的 references/<file>.md 必须本地存在；
#    不在本地时，该行必须标注跨 skill 出处（如 `/pre-release-qa` 的 references/…）
foreach ($d in $skillDirs) {
    $f = Join-Path $d.FullName 'SKILL.md'
    if (-not (Test-Path $f)) { continue }
    foreach ($line in (Get-Content $f)) {
        foreach ($m in [regex]::Matches($line, 'references/[\w.-]+\.md')) {
            $n = ($m.Value -split '/')[-1]
            if (Test-Path (Join-Path $d.FullName "references\$n")) { continue }
            if ($line -match '(?:^|[^\w/])/[a-z][a-z0-9-]+') { continue }  # 行内有 /skill-name 跨skill标注（排除 references/ 前缀自身）
            $errors += "可疑引用：$(Show-Rel $d) → $($m.Value)（本地无此文件，且该行未标注跨 skill 出处）"
        }
    }
}

# 4) checkbox 格式：- [] （缺空格）不渲染
foreach ($f in @(Get-ChildItem $skillsRoot -Recurse -Filter *.md)) {
    $i = 0
    foreach ($line in (Get-Content -LiteralPath $f.FullName)) {
        $i++
        if ($line -match '^\s*-\s*\[\]\s') {
            $errors += "checkbox 缺空格：$($f.FullName.Substring($repoRoot.Length + 1)):$i"
        }
    }
}

# 5) README 数量声明对账（历史性表述在 DESIGN 附录，不扫）
$actual = $skillDirs.Count
$readme = Get-Content (Join-Path $repoRoot 'README.md') -Raw
foreach ($m in [regex]::Matches($readme, '(?i)(\d+)\s*个[^。，\n]{0,12}skill')) {
    $stated = [int]$m.Groups[1].Value
    if ($stated -ne $actual) {
        $errors += "README 声明 $stated 个 skill，实际 $actual（片段：「$($m.Value)」）"
    }
}

# 6) SSH URL 必须用占位符：git@github.com: 后面直接跟用户名 = 个人身份入库（发布红线）
foreach ($f in @(Get-ChildItem $repoRoot -Recurse -Filter *.md | Where-Object { $_.FullName -notmatch '\\.git\\' })) {
    foreach ($m in [regex]::Matches((Get-Content -LiteralPath $f.FullName -Raw), 'git@github\.com:(?!<)[A-Za-z0-9_-]+')) {
        $errors += "SSH URL 未用占位符：$($f.FullName.Substring($repoRoot.Length + 1)) → $($m.Value)…（应写 git@github.com:<你的用户名>/…）"
    }
}

# 7) install.ps1 优先级表键必须对应真实目录（增删/改名 skill 后防漂移）
$install = Get-Content (Join-Path $repoRoot 'install.ps1') -Raw
foreach ($m in [regex]::Matches($install, "'([a-z]+/[a-z0-9-]+)'\s*=\s*\d+")) {
    $rel = $m.Groups[1].Value
    if (-not (Test-Path (Join-Path $skillsRoot ($rel -replace '/', '\')))) {
        $errors += "install.ps1 优先级表指向不存在的 skill：$rel"
    }
}

if ($errors.Count -gt 0) {
    Write-Host "skill-lint：发现 $($errors.Count) 个问题" -ForegroundColor Red
    $errors | ForEach-Object { Write-Host "  [X] $_" -ForegroundColor Red }
    exit 1
}
Write-Host "skill-lint：OK（$($skillDirs.Count) 个 skill · frontmatter/引用/checkbox/数量声明/优先级表 全部通过）"
exit 0
