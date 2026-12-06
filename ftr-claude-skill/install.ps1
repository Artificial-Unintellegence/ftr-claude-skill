param(
    [switch]$Local
)

$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$SrcSkill = Join-Path $ScriptDir ".claude\skills\ftr\SKILL.md"

if ($Local) {
    $DestDir = Join-Path (Get-Location) ".claude\skills\ftr"
    $Scope = "project-local ($DestDir)"
} else {
    $DestDir = Join-Path $HOME ".claude\skills\ftr"
    $Scope = "global ($DestDir)"
}

New-Item -ItemType Directory -Force -Path $DestDir | Out-Null
Copy-Item -Path $SrcSkill -Destination (Join-Path $DestDir "SKILL.md") -Force

Write-Host "✅ Installed /ftr skill to $Scope"
Write-Host "👉 Run 'claude' in any project and type: /ftr <your task>"
