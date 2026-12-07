param(
  [ValidateSet("antigravity", "claude", "codex", "all")]
  [string]$Target = "all",
  [string]$HomeDir = $env:USERPROFILE
)

$ErrorActionPreference = "Stop"
$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path

function Install-Antigravity {
  $dest = Join-Path $HomeDir ".gemini\config\plugins\checker-hate-this-shjt"
  New-Item -ItemType Directory -Force -Path $dest | Out-Null

  foreach ($file in @("plugin.json", "README.md")) {
    Copy-Item -Path (Join-Path $RepoRoot $file) -Destination (Join-Path $dest $file) -Force
  }
  foreach ($dir in @("rules", "skills", "assets")) {
    $targetSub = Join-Path $dest $dir
    if (Test-Path $targetSub) { Remove-Item -Recurse -Force $targetSub }
    Copy-Item -Path (Join-Path $RepoRoot $dir) -Destination $targetSub -Recurse -Force
  }
  Write-Host "[Antigravity] Installed plugin to $dest"
}

function Install-SkillsTo([string]$SkillsDest, [string]$Label, [string]$RuleTip) {
  New-Item -ItemType Directory -Force -Path $SkillsDest | Out-Null
  Get-ChildItem -Directory (Join-Path $RepoRoot "skills") | ForEach-Object {
    $targetDir = Join-Path $SkillsDest $_.Name
    if (Test-Path $targetDir) { Remove-Item -Recurse -Force $targetDir }
    Copy-Item -Path $_.FullName -Destination $targetDir -Recurse -Force
  }
  Write-Host "[$Label] Installed skills to $SkillsDest"
  Write-Host "[$Label] $RuleTip"
}

switch ($Target) {
  "antigravity" { Install-Antigravity }
  "claude" {
    Install-SkillsTo (Join-Path $HomeDir ".claude\skills") "Claude Code" "Optional: append rules\AGENTS.md to ~/.claude/CLAUDE.md or copy CLAUDE.md into your repo."
  }
  "codex" {
    Install-SkillsTo (Join-Path $HomeDir ".codex\skills") "Codex" "Optional: append rules\AGENTS.md to ~/.codex/AGENTS.md or copy AGENTS.md into your repo."
  }
  "all" {
    Install-Antigravity
    Install-SkillsTo (Join-Path $HomeDir ".claude\skills") "Claude Code" "Optional: append rules\AGENTS.md to ~/.claude/CLAUDE.md or copy CLAUDE.md into your repo."
    Install-SkillsTo (Join-Path $HomeDir ".codex\skills") "Codex" "Optional: append rules\AGENTS.md to ~/.codex/AGENTS.md or copy AGENTS.md into your repo."
  }
}
