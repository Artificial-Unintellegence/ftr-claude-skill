param(
    [switch]$Local
)

$ErrorActionPreference = "Stop"
$RepoUrl = "https://githubusercontent.com"

if ($Local) {
    $TargetDir = Join-Path (Get-Location) ".claude\skills\ftr"
    $Scope = "project-local ($TargetDir)"
} else {
    $TargetDir = Join-Path $HOME ".claude\skills\ftr"
    $Scope = "global ($TargetDir)"
}

Write-Host "Installing /ftr Claude Code skill ($Scope)..." -ForegroundColor Cyan
New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null

$TargetFile = Join-Path $TargetDir "SKILL.md"
Invoke-WebRequest -Uri $RepoUrl -OutFile $TargetFile -UseBasicParsing

Write-Host "Done! Installed to $TargetFile" -ForegroundColor Green
Write-Host "Run '/ftr <your task>' inside Claude Code to start."
