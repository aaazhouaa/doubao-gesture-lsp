$ErrorActionPreference = 'Stop'
$project = Split-Path -Parent $PSScriptRoot
$version = '2.1.31'
# AGP refuses non-ASCII project paths and Robolectric cannot execute tests
# from them on this machine.  When launched from the Chinese desktop source
# directory, mirror the sources to an ASCII build directory, run the real
# release there, then copy the signed artifacts back into this project's dist.
if ($project -match '[^\x00-\x7F]') {
    $mirror = 'D:\DSH-gongzuo\DoubaoGestureLSP'
    Write-Host "Non-ASCII project path detected; building from ASCII mirror: $mirror"
    robocopy $project $mirror /MIR /XD build .gradle dist __pycache__ keystore /XF local.properties /NFL /NDL /NJH /NJS /NP | Out-Null
    if ($LASTEXITCODE -ge 8) { throw 'Failed to mirror sources to ASCII build directory' }
    & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $mirror 'tools\sign-release.ps1')
    if ($LASTEXITCODE -ne 0) { throw 'Release build failed in ASCII mirror' }
    $dist = Join-Path $project 'dist'
    New-Item -ItemType Directory -Force $dist | Out-Null
    Get-ChildItem -LiteralPath $dist -File -ErrorAction SilentlyContinue | Remove-Item -Force
    robocopy (Join-Path $mirror 'dist') $dist "DoubaoGestureLSP-$version*" /NFL /NDL /NJH /NJS /NP | Out-Null
    if ($LASTEXITCODE -ge 8) { throw 'Failed to copy release artifacts back' }
    Get-ChildItem -LiteralPath $dist -Filter "DoubaoGestureLSP-$version*" | Select-Object Name, Length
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
    $gradle = 'D:\DSH-gongzuo\toolchain\gradle\gradle-9.3.0\bin\gradle.bat'
}
if (-not (Test-Path -LiteralPath $gradle)) { throw 'Gradle 9.3.0 not found (expected D:\tools\gradle or D:\DSH-gongzuo\toolchain)' }
$keyDir = Join-Path $project 'keystore'
$keystore = Join-Path $keyDir 'doubao-gesture-release.jks'
$properties = Join-Path $keyDir 'keystore.properties'
New-Item -ItemType Directory -Force $keyDir, (Join-Path $project 'dist') | Out-Null

if (-not (Test-Path -LiteralPath $keystore)) {
    $password = [Guid]::NewGuid().ToString('N')
    "storePassword=$password`nkeyPassword=$password`nkeyAlias=doubao-gesture" |
        Set-Content -LiteralPath $properties -Encoding ASCII
    & "$javaHome\bin\keytool.exe" -genkeypair -v -keystore $keystore -alias doubao-gesture `
        -keyalg RSA -keysize 3072 -validity 10000 -storepass $password -keypass $password `
        -dname 'CN=Doubao Gesture LSP Module, OU=Local, O=Local, L=Local, ST=Local, C=CN'
    if ($LASTEXITCODE -ne 0) { throw 'Keystore generation failed' }
}

$config = @{}
Get-Content -LiteralPath $properties | ForEach-Object {
    $key, $value = $_ -split '=', 2
    $config[$key] = $value
}
$distDir = Join-Path $project 'dist'
Get-ChildItem -LiteralPath $distDir -File -ErrorAction SilentlyContinue | Remove-Item -Force
$env:JAVA_HOME = $javaHome
& $gradle -p $project :app:testDebugUnitTest :app:assembleRelease --no-daemon --console=plain
if ($LASTEXITCODE -ne 0) { throw 'Release build failed' }

$unsigned = Join-Path $project "dist\DoubaoGestureLSP-$version-unsigned.apk"
$signed = Join-Path $project "dist\DoubaoGestureLSP-$version.apk"
$aligned = "$signed.unaligned"
Copy-Item -LiteralPath (Join-Path $project 'app\build\outputs\apk\release\app-release-unsigned.apk') `
    -Destination $unsigned -Force
& "$buildTools\zipalign.exe" -f -p 4 $unsigned $aligned
if ($LASTEXITCODE -ne 0) { throw 'zipalign failed' }
& "$buildTools\apksigner.bat" sign --ks $keystore --ks-key-alias $config.keyAlias `
    --ks-pass "pass:$($config.storePassword)" --key-pass "pass:$($config.keyPassword)" `
    --out $signed $aligned
if ($LASTEXITCODE -ne 0) { throw 'APK signing failed' }
Remove-Item -LiteralPath $aligned -Force
& "$buildTools\apksigner.bat" verify --verbose --print-certs $signed
if ($LASTEXITCODE -ne 0) { throw 'APK verification failed' }
& "$buildTools\zipalign.exe" -c -v 4 $signed
if ($LASTEXITCODE -ne 0) { throw 'zipalign verification failed' }
Get-FileHash -Algorithm SHA256 $signed
