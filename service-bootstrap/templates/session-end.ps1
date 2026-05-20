# Service session-end hook
# Trims session log to last 20 entries

$ROOT = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$LOG = Join-Path $ROOT ".claude\session-log.md"

if (-not (Test-Path $LOG)) { exit 0 }

$content = Get-Content $LOG -Raw
$entries = [regex]::Split($content, "(?m)(?=^## Session)") | Where-Object { $_ -match '\S' }

if ($entries.Count -gt 20) {
    $trimmed = $entries | Select-Object -Last 20
    ($trimmed -join "`n") | Out-File -FilePath $LOG -Encoding utf8
    Write-Host "Session log trimmed to 20 entries"
}
