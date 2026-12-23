# One-shot rebuild: Java runtime + tests + release + sign.
# Usage: powershell -NoProfile -ExecutionPolicy Bypass -File tools\rebuild.ps1
$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
& powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $here 'sign-release.ps1')
if ($LASTEXITCODE -ne 0) { throw "sign-release failed ($LASTEXITCODE)" }
