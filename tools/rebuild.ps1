# One-shot rebuild: swipe.dex from runtime-src, then tests + release + sign.
# Usage: powershell -NoProfile -ExecutionPolicy Bypass -File tools\rebuild.ps1 [-SkipDex]
param([switch]$SkipDex)
$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not $SkipDex) {
    & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $here 'build-dex.ps1')
    if ($LASTEXITCODE -ne 0) { throw "build-dex failed ($LASTEXITCODE)" }
}
& powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $here 'sign-release.ps1')
if ($LASTEXITCODE -ne 0) { throw "sign-release failed ($LASTEXITCODE)" }
