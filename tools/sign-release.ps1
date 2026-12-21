$ErrorActionPreference = 'Stop'
$project = Split-Path -Parent $PSScriptRoot
$javaHome = $env:JAVA_HOME
if (-not $javaHome) { $javaHome = 'C:\Program Files\Android\Android Studio\jbr' }
$sdk = $env:ANDROID_HOME
if (-not $sdk) { $sdk = $env:ANDROID_SDK_ROOT }
if (-not $sdk) { $sdk = Join-Path $env:LOCALAPPDATA 'Android\Sdk' }
$buildTools = Get-ChildItem (Join-Path $sdk 'build-tools') -Directory |
    Sort-Object { [version]$_.Name } -Descending | Select-Object -First 1 -ExpandProperty FullName
$gradle = $env:GRADLE_BAT
if (-not $gradle) {
    $gradleCommand = Get-Command gradle.bat -ErrorAction SilentlyContinue
    if (-not $gradleCommand) { $gradleCommand = Get-Command gradle -ErrorAction SilentlyContinue }
    if ($gradleCommand) { $gradle = $gradleCommand.Source }
}
if (-not $gradle) { throw 'Set GRADLE_BAT to gradle.bat or add Gradle 9.x to PATH.' }
if (-not (Test-Path -LiteralPath "$javaHome\bin\keytool.exe")) { throw 'Set JAVA_HOME to a JDK 17+ installation.' }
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
$env:JAVA_HOME = $javaHome
& $gradle -p $project :app:testDebugUnitTest :app:assembleRelease --no-daemon --console=plain
if ($LASTEXITCODE -ne 0) { throw 'Release build failed' }

$version = '2.1.6'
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
