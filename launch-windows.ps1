$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
  Write-Host "Claude Code is not installed or not on PATH."
  Write-Host "Install Claude Code, then reopen this folder and run: claude"
  exit 1
}

claude "Read CLAUDE.md and complete the entire Gumroad preview, fix, publish, URL, and checkout verification workflow."
