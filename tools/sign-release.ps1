$ErrorActionPreference = 'Stop'
$project = Split-Path -Parent $PSScriptRoot
# AGP refuses non-ASCII project paths and Robolectric cannot execute tests
# from them on this machine.  When launched from the Chinese desktop source
# directory, mirror the sources to an ASCII build directory, run the real
# release there, then copy the release artifacts back into this project's
# release build directory.
if ($project -match '[^\x00-\x7F]') {
    $mirror = 'D:\DSH-gongzuo\DoubaoGestureLSP'
    Write-Host "Non-ASCII project path detected; building from ASCII mirror: $mirror"
    robocopy $project $mirror /MIR /XD build .gradle dist __pycache__ /NFL /NDL /NJH /NJS /NP | Out-Null
    if ($LASTEXITCODE -ge 8) { throw 'Failed to mirror sources to ASCII build directory' }
    & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $mirror 'tools\sign-release.ps1')
    if ($LASTEXITCODE -ne 0) { throw 'Release build failed in ASCII mirror' }
    $outDir = Join-Path $project 'app\build\outputs\apk\release'
    New-Item -ItemType Directory -Force $outDir | Out-Null
    Get-ChildItem -LiteralPath $outDir -File -ErrorAction SilentlyContinue | Remove-Item -Force
    robocopy (Join-Path $mirror 'app\build\outputs\apk\release') $outDir "app-release*" /NFL /NDL /NJH /NJS /NP | Out-Null
    if ($LASTEXITCODE -ge 8) { throw 'Failed to copy release artifacts back' }
    Get-ChildItem -LiteralPath $outDir | Select-Object Name, Length
    exit 0
}
$javaHome = 'D:\tools\jdk\jdk-21.0.13.1+2'
if (-not (Test-Path -LiteralPath $javaHome)) {
    $javaHome = 'D:\Android\Android Studio\jbr'
}
$sdk = Join-Path $env:LOCALAPPDATA 'Android\Sdk'
$buildTools = Join-Path $sdk 'build-tools\37.0.0'
$gradle = 'D:\tools\gradle\gradle-9.3.0\bin\gradle.bat'
if (-not (Test-Path -LiteralPath $gradle)) {
    $gradle = 'D:\DSH-gongzuo\toolchain\gradle-9.3.0\bin\gradle.bat'
}
if (-not (Test-Path -LiteralPath $gradle)) { throw 'Gradle 9.3.0 not found (expected D:\tools\gradle or D:\DSH-gongzuo\toolchain)' }
$env:JAVA_HOME = $javaHome
# Signing happens inside Gradle: app/build.gradle uses signingConfigs.release
# when keystore/ has the release material, otherwise signingConfigs.debug.
& $gradle -p $project :app:testDebugUnitTest :app:assembleRelease --no-daemon --console=plain
if ($LASTEXITCODE -ne 0) { throw 'Release build failed' }

$outDir = Join-Path $project 'app\build\outputs\apk\release'
$signed = Join-Path $outDir 'app-release.apk'
if (-not (Test-Path -LiteralPath $signed)) {
    throw "Missing signed release APK: $signed (check release signingConfig in app/build.gradle)"
}
& "$buildTools\apksigner.bat" verify --verbose --print-certs $signed
if ($LASTEXITCODE -ne 0) { throw 'APK verification failed' }
& "$buildTools\zipalign.exe" -c -v 4 $signed
if ($LASTEXITCODE -ne 0) { throw 'zipalign verification failed' }
Get-FileHash -Algorithm SHA256 $signed
Get-ChildItem -LiteralPath $outDir | Select-Object Name, Length
