<#
.SYNOPSIS
  一键将 my-prompt-reverse 同步安装到本机的 AI Agent 技能目录（支持 Antigravity / Codex / Claude Code）。
.EXAMPLE
  .\scripts\sync-skill.ps1
  .\scripts\sync-skill.ps1 -Targets antigravity,codex,claude
#>

param(
    [string[]]$Targets = @("antigravity")
)

$ErrorActionPreference = "Stop"
$SkillName = "my-prompt-reverse"
$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path

$TargetMap = @{
    "antigravity" = Join-Path $env:USERPROFILE ".gemini\config\skills\$SkillName"
    "codex"       = Join-Path $env:USERPROFILE ".codex\skills\$SkillName"
    "claude"      = Join-Path $env:USERPROFILE ".claude\skills\$SkillName"
}

foreach ($t in $Targets) {
    $key = $t.ToLower().Trim()
    if (-not $TargetMap.ContainsKey($key)) {
        Write-Warning "未知目标 '$t'，已跳过（可选：antigravity, codex, claude）"
        continue
    }

    $dest = $TargetMap[$key]
    New-Item -ItemType Directory -Force -Path $dest | Out-Null

    # 仅同步核心 Skill 文件与规范库，排除 .git 与本地测试图
    Copy-Item -Path (Join-Path $RepoRoot "SKILL.md") -Destination $dest -Force

    $refDest = Join-Path $dest "references"
    if (Test-Path $refDest) { Remove-Item -Recurse -Force $refDest }
    Copy-Item -Path (Join-Path $RepoRoot "references") -Destination $refDest -Recurse -Force

    Write-Host "[OK] 已同步 $SkillName -> $dest" -ForegroundColor Green
}
