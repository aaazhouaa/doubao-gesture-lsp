# Create a local maintenance backup under ../backups/<version>.
# Never includes keystore/, app/libs/host/ or build caches inside the zip;
# shared signing keys and host jars are kept once in ../backups/_shared/.
[CmdletBinding()]
param(
    [string]$Version = '',
    [switch]$SyncShared,
    [string]$TargetDir = ''
)

$ErrorActionPreference = 'Stop'
$project = Split-Path -Parent $PSScriptRoot
$sourceRoot = Split-Path -Parent $project
$backupsRoot = Join-Path $sourceRoot 'backups'
$sharedRoot = Join-Path $backupsRoot '_shared'

Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

function Write-Utf8NoBom {
    param([string]$Path, [string]$Content)
    [System.IO.File]::WriteAllText($Path, $Content, (New-Object System.Text.UTF8Encoding($false)))
}

function Save-SharedEnvironment {
    $ksSrc = Join-Path $project 'keystore'
    $hostSrc = Join-Path $project 'app\libs\host'
    if (-not (Test-Path (Join-Path $ksSrc 'doubao-gesture-release.jks'))) {
        throw "Keystore not found in $ksSrc"
    }
    $hostJars = @(Get-ChildItem -LiteralPath $hostSrc -Filter '*.jar' -ErrorAction SilentlyContinue)
    if ($hostJars.Count -lt 4) {
        throw "Host stub jars missing in $hostSrc (expected 4 jars)"
    }
    New-Item -ItemType Directory -Force -Path (Join-Path $sharedRoot 'keystore'), (Join-Path $sharedRoot 'app\libs\host') | Out-Null
    Copy-Item -Path (Join-Path $ksSrc '*') -Destination (Join-Path $sharedRoot 'keystore') -Force
    Copy-Item -Path (Join-Path $hostSrc '*.jar') -Destination (Join-Path $sharedRoot 'app\libs\host') -Force
    $lines = @(
        '本目录保存签名私钥与编译桩各一份，供所有历史源码快照还原构建环境使用，请勿上传公开 GitHub。',
        '',
        '包含内容：',
        '- keystore/                正式签名私钥 doubao-gesture-release.jks 及 keystore.properties',
        '- app/libs/host/           豆包输入法 1.5.11 编译桩 classes*.jar（4 个）',
        '',
        '还原某个历史版本源码后，把本目录的 keystore 复制到项目根目录，',
        '把 app/libs/host 复制到项目的 app/libs/ 下，即可直接运行 tools\sign-release.ps1 离线构建。'
    )
    Write-Utf8NoBom (Join-Path $sharedRoot '说明.txt') (($lines -join "`r`n") + "`r`n")
    Write-Host "Shared keystore and host stubs synced to: $sharedRoot"
}

if ($SyncShared) {
    Save-SharedEnvironment
}

$gradleText = Get-Content -LiteralPath (Join-Path $project 'app\build.gradle') -Raw -Encoding UTF8
if (-not $Version) {
    if ($gradleText -match "versionName\s+'([^']+)'") {
        $Version = $Matches[1]
    } else {
        throw "Cannot read versionName from app/build.gradle; pass -Version explicitly"
    }
}

if (-not $TargetDir) {
    $TargetDir = Join-Path $backupsRoot $Version
}
New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null

$apkName = "DoubaoGestureLSP-$Version.apk"
$apkSrc = Join-Path $project "dist\$apkName"
if (-not (Test-Path -LiteralPath $apkSrc)) {
    throw "Signed APK not found: $apkSrc (run tools\sign-release.ps1 first)"
}
Copy-Item -LiteralPath $apkSrc -Destination (Join-Path $TargetDir $apkName) -Force

$zipName = "DoubaoGestureLSP-$Version-source.zip"
$zipPath = Join-Path $TargetDir $zipName
if (Test-Path -LiteralPath $zipPath) { Remove-Item -LiteralPath $zipPath -Force }

$excludeDirs = @('.git', '.gradle', 'build', 'dist', 'keystore', 'host', '__pycache__', '.idea')
$excludeFiles = @('local.properties')
$rootPrefix = 'DoubaoGestureLSP/'

$stream = [System.IO.File]::Open($zipPath, [System.IO.FileMode]::CreateNew)
try {
    $archive = New-Object System.IO.Compression.ZipArchive($stream, [System.IO.Compression.ZipArchiveMode]::Create)
    try {
        $files = Get-ChildItem -LiteralPath $project -Recurse -File -Force | Where-Object {
            $rel = $_.FullName.Substring($project.Length + 1)
            $segments = $rel -split '[\\/]'
            $skip = $false
            foreach ($seg in $segments) {
                if ($excludeDirs -contains $seg) { $skip = $true; break }
            }
            if (-not $skip -and $excludeFiles -contains $rel) { $skip = $true }
            -not $skip
        } | Sort-Object FullName

        foreach ($f in $files) {
            $rel = $f.FullName.Substring($project.Length + 1).Replace('\', '/')
            [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
                $archive, $f.FullName, ($rootPrefix + $rel),
                [System.IO.Compression.CompressionLevel]::Optimal) | Out-Null
        }
    } finally {
        $archive.Dispose()
    }
} finally {
    $stream.Dispose()
}

$legacyZip = Join-Path $TargetDir "DoubaoGestureLSP-$Version-full-source.zip"
if (Test-Path -LiteralPath $zipPath) {
    if (Test-Path -LiteralPath $legacyZip) { Remove-Item -LiteralPath $legacyZip -Force }
}

$apkSha = (Get-FileHash -Algorithm SHA256 -LiteralPath (Join-Path $TargetDir $apkName)).Hash.ToLowerInvariant()
$zipSha = (Get-FileHash -Algorithm SHA256 -LiteralPath $zipPath).Hash.ToLowerInvariant()
$sumsName = "SHA256SUMS-$Version.txt"
Write-Utf8NoBom (Join-Path $TargetDir $sumsName) ("{0}  {1}`r`n{2}  {3}`r`n" -f $apkSha, $apkName, $zipSha, $zipName)

$noteLines = @(
    "豆包下滑手势 $Version 本地维护备份",
    "GitHub: https://github.com/screaminrain/doubao-gesture-lsp/releases/tag/v$Version",
    '',
    '文件说明：',
    "1. $apkName",
    '   已签名正式安装包，可直接覆盖安装。',
    "2. $zipName",
    '   精简源码快照（含源码、单元测试、docs、tools、xposed-stub），不含构建缓存。',
    '   按设计不含 keystore/ 私钥与 app/libs/host/ 编译桩（所有版本完全相同，统一放在 ..\backups\_shared\）。',
    "3. $sumsName",
    '   上述两个文件的 SHA-256 校验值。',
    '',
    '如何还原此版本并离线构建：',
    "1. 解压 $zipName，进入里面的 DoubaoGestureLSP 目录。",
    '2. 把 ..\backups\_shared\keystore 复制到该目录根目录（即 DoubaoGestureLSP\keystore）。',
    '3. 把 ..\backups\_shared\app\libs\host 整个目录复制到 DoubaoGestureLSP\app\libs\ 下。',
    '4. 运行 powershell -NoProfile -ExecutionPolicy Bypass -File tools\sign-release.ps1。',
    '',
    '注意：',
    '- _shared\ 内包含签名私钥，切勿上传公开 GitHub；建议另拷一份到 U 盘或网盘离线保存。',
    '- 日常开发请直接在桌面源码目录的 DoubaoGestureLSP\ 中进行（已关联 GitHub main 分支）。'
)
Write-Utf8NoBom (Join-Path $TargetDir '备份说明.txt') (($noteLines -join "`r`n") + "`r`n")
Write-Host ("Backup created: {0}" -f $TargetDir)
Get-ChildItem -LiteralPath $TargetDir | Select-Object Name, Length
