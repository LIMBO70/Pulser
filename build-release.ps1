param(
    [switch]$RunTests,
    [switch]$Offline
)

$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location -LiteralPath $root

$gradle = Join-Path $root 'gradlew.bat'
$gradleFile = Join-Path $root 'app\build.gradle.kts'
$debugKeystore = Join-Path $env:USERPROFILE '.android\debug.keystore'
$nativeLib = Join-Path $root 'app\src\main\jniLibs\arm64-v8a\libwinsignin.so'
$apk = Join-Path $root 'app\build\outputs\apk\optimized\app-optimized.apk'
$outputDir = Join-Path $root 'outputs'
$expectedCertificate = 'BBC62E293B2B8D2556FF5B19D1147CB63B23DE2CD1523568E640D607BD8AD900'

function Fail([string]$message) {
    throw "[build-release] $message"
}

if (-not (Test-Path -LiteralPath $gradle)) { Fail "找不到 gradlew.bat: $gradle" }
if (-not (Test-Path -LiteralPath $gradleFile)) { Fail "找不到 app/build.gradle.kts" }
if (-not (Test-Path -LiteralPath $debugKeystore)) {
    Fail "找不到历史发行签名 debug.keystore: $debugKeystore"
}
if (-not (Test-Path -LiteralPath $nativeLib)) {
    Fail "缺少 Rust JNI 库: $nativeLib。请先按 README 构建 arm64-v8a/libwinsignin.so"
}

$gradleText = Get-Content -LiteralPath $gradleFile -Raw
$versionNameMatch = [regex]::Match($gradleText, 'versionName\s*=\s*"([^"]+)"')
$versionCodeMatch = [regex]::Match($gradleText, 'versionCode\s*=\s*(\d+)')
if (-not $versionNameMatch.Success) { Fail '无法从 app/build.gradle.kts 读取 versionName' }
if (-not $versionCodeMatch.Success) { Fail '无法从 app/build.gradle.kts 读取 versionCode' }
$versionName = $versionNameMatch.Groups[1].Value
$versionCode = $versionCodeMatch.Groups[1].Value

Write-Host "[build-release] 版本: $versionName (versionCode=$versionCode)"
Write-Host "[build-release] 签名: $debugKeystore"
Write-Host "[build-release] 构建 optimized（R8 + debug 签名）..."

$tasks = @(':app:assembleOptimized', '--console=plain')
if ($RunTests) {
    $tasks = @(':app:testDebugUnitTest', ':app:lintRelease', ':app:assembleOptimized', '--console=plain')
}
if ($Offline) { $tasks += "--offline" }
& $gradle @tasks
if ($LASTEXITCODE -ne 0) { Fail "Gradle 构建失败，退出码 $LASTEXITCODE" }
if (-not (Test-Path -LiteralPath $apk)) { Fail "构建成功但没有找到 APK: $apk" }

$sdk = if ($env:ANDROID_HOME) { $env:ANDROID_HOME } else { Join-Path $env:LOCALAPPDATA 'Android\Sdk' }
$buildToolsRoot = Join-Path $sdk 'build-tools'
$apksigner = $null
if (Test-Path -LiteralPath $buildToolsRoot) {
    $apksigner = Get-ChildItem -LiteralPath $buildToolsRoot -Directory -ErrorAction SilentlyContinue |
        Sort-Object Name -Descending |
        ForEach-Object { Join-Path $_.FullName 'apksigner.bat' } |
        Where-Object { Test-Path -LiteralPath $_ } |
        Select-Object -First 1
}
if (-not $apksigner) { Fail "找不到 apksigner.bat（Android SDK build-tools）" }

$tools = Split-Path -Parent $apksigner
& (Join-Path $tools 'zipalign.exe') -c -P 16 4 $apk
if ($LASTEXITCODE -ne 0) { Fail 'APK 未通过 16 KiB 对齐检查' }
$info = & (Join-Path $tools 'aapt.exe') dump badging $apk
if ($LASTEXITCODE -ne 0 -or $info[0] -notlike "package: name='org.example.winsignin' versionCode='$versionCode' versionName='$versionName'*" -or
    $info -contains 'application-debuggable' -or -not ($info -match "^native-code: 'arm64-v8a'\s*$")) {
    Fail 'APK 包名、版本、ABI 或调试标记与发布配置不符'
}
$mapping = Join-Path $root 'app\build\outputs\mapping\optimized\mapping.txt'
if (-not (Test-Path -LiteralPath $mapping -PathType Leaf)) { Fail '缺少 R8 mapping 文件' }

$verify = & $apksigner verify --print-certs $apk 2>&1
if ($LASTEXITCODE -ne 0) { Fail "APK 签名验证失败:`n$($verify -join [Environment]::NewLine)" }
$certLine = $verify | Select-String 'certificate SHA-256 digest:' | Select-Object -First 1
if (-not $certLine -or $certLine.Line -notmatch [regex]::Escape($expectedCertificate)) {
    Fail "签名证书与历史发行包不一致，未生成发行文件。实际验证输出:`n$($verify -join [Environment]::NewLine)"
}

New-Item -ItemType Directory -Path $outputDir -Force | Out-Null
$destination = Join-Path $outputDir "Pulsar-v$versionName-release.apk"
if (Test-Path -LiteralPath $destination) {
    $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
    $destination = Join-Path $outputDir "Pulsar-v$versionName-release-$stamp.apk"
    Write-Host "[build-release] 同版本发行包已存在，保留旧文件，输出到 $destination"
}
Copy-Item -LiteralPath $apk -Destination $destination
$hash = (Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash
$size = (Get-Item -LiteralPath $destination).Length
$filename = Split-Path -Leaf $destination
"$($hash.ToLowerInvariant())  $filename" | Set-Content -LiteralPath "$destination.sha256" -Encoding ascii
$privateDir = Join-Path $outputDir "private\$($filename.Substring(0, $filename.Length - 4))"
New-Item -ItemType Directory -Path $privateDir -Force | Out-Null
Copy-Item -LiteralPath $mapping -Destination (Join-Path $privateDir 'mapping.txt')

Write-Host ''
Write-Host '[build-release] 完成'
Write-Host "APK: $destination"
Write-Host "大小: $size bytes"
Write-Host "SHA256: $hash"
Write-Host '签名证书: Android Debug（与历史发行包一致）'
