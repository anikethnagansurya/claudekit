# platform-docs Windows setup helper
# Patches .claude/settings.local.json hook commands from .sh to .ps1.
# Run once after cloning this repository on Windows.
# Usage: .\setup-windows.ps1

$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$SettingsFile = Join-Path $ScriptDir ".claude\settings.local.json"

if (-not (Test-Path $SettingsFile)) {
    Write-Error "settings.local.json not found at: $SettingsFile"
    exit 1
}

$content = Get-Content $SettingsFile -Raw
$patched = $content -replace 'session-start\.sh', 'session-start.ps1' `
                    -replace 'session-end\.sh',   'session-end.ps1'

if ($patched -eq $content) {
    Write-Host "settings.local.json already uses .ps1 hooks — no changes needed."
} else {
    $patched | Out-File -FilePath $SettingsFile -Encoding utf8
    Write-Host "Patched settings.local.json hooks to use .ps1 (Windows)."
}

Write-Host "Done. Open platform-docs in Claude Code and run /init-platform-docs."
