# Rebuild app/src/main/resources/swipe.dex from runtime-src (smali 3.0.10).
# Usage:  powershell -NoProfile -ExecutionPolicy Bypass -File tools\build-dex.ps1
# The Gradle "smali-runner" helper project is created under %TEMP% on first use
# (only needs network once to fetch com.android.tools.smali:smali:3.0.10).
param(
    [string]$Java = 'D:\Android\Android Studio\jbr\bin\java.exe',
    [string]$Gradle = 'D:\tools\gradle\gradle-9.3.0\bin\gradle.bat',
    [string]$Runner = (Join-Path $env:TEMP 'doubao-smali-runner')
)
$ErrorActionPreference = 'Stop'
$project = Split-Path -Parent $PSScriptRoot
$src = Join-Path $project 'runtime-src'
$out = Join-Path $project 'app\src\main\resources\swipe.dex'

if (-not (Test-Path -LiteralPath $Java)) { throw "java not found: $Java (pass -Java)" }
if (-not (Test-Path -LiteralPath $Gradle)) { throw "gradle not found: $Gradle (pass -Gradle)" }

if (-not (Test-Path -LiteralPath (Join-Path $Runner 'build.gradle'))) {
    New-Item -ItemType Directory -Force -Path $Runner | Out-Null
    Set-Content -LiteralPath (Join-Path $Runner 'settings.gradle') -Value "rootProject.name = 'smali-runner'" -Encoding ASCII
    $gradleText = @'
plugins { id 'java' }
repositories { google(); mavenCentral() }
configurations { smali }
dependencies { smali 'com.android.tools.smali:smali:3.0.10' }
tasks.register('printCp') {
    doLast { println "CLASSPATH=" + configurations.smali.asPath }
}
'@
    Set-Content -LiteralPath (Join-Path $Runner 'build.gradle') -Value $gradleText -Encoding ASCII
}

$env:JAVA_HOME = Split-Path (Split-Path $Java)
$line = & $Gradle -p $Runner -q printCp --no-daemon --console=plain 2>$null | Select-String '^CLASSPATH=' | Select-Object -First 1
if (-not $line) { throw 'gradle printCp failed (check network / gradle path)' }
$cp = $line.Line.Substring('CLASSPATH='.Length)

& $Java -Xmx2g -cp $cp com.android.tools.smali.smali.Main assemble $src -o $out
if ($LASTEXITCODE -ne 0) { throw "smali assemble failed (exit $LASTEXITCODE)" }
$hash = (Get-FileHash -Algorithm SHA256 -LiteralPath $out).Hash
Write-Host "swipe.dex rebuilt: $((Get-Item -LiteralPath $out).Length) bytes  SHA-256 $hash"
