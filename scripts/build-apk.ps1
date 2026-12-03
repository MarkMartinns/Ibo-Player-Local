param(
    [string]$ProjectRoot = "",
    [string]$ToolsDir = "$env:LOCALAPPDATA\apktools"
)

$ErrorActionPreference = 'Continue'
if (-not $ProjectRoot) { $ProjectRoot = Split-Path $PSScriptRoot -Parent }
$env:Path = [System.Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path", "User")

$apkDir = Join-Path $ProjectRoot "apk"
$distDir = Join-Path $ProjectRoot "dist"
$signedDir = Join-Path $distDir "signed"
$ksFile = Join-Path $ProjectRoot "signing\ibo-release.jks"
$ksEnv  = Join-Path $ProjectRoot "signing\keystore.env"

if (-not (Test-Path $ksFile) -or -not (Test-Path $ksEnv)) {
    throw "Keystore não encontrado em signing\ibo-release.jks / signing\keystore.env"
}

$cfg = @{}
Get-Content $ksEnv | ForEach-Object {
    if ($_ -match '^([^#=]+)=(.*)$') {
        $cfg[$matches[1].Trim()] = $matches[2].Trim()
    }
}

$yml = Get-Content (Join-Path $apkDir "apktool.yml") -Raw
$vName = if ($yml -match 'versionName:\s*([^\r\n]+)') { $matches[1].Trim().Trim("'""") } else { "4.2" }

New-Item -ItemType Directory -Force -Path $distDir, $signedDir | Out-Null
$unsignedApk = Join-Path $distDir "app-unsigned.apk"
if (Test-Path $unsignedApk) { Remove-Item -Force $unsignedApk }
Get-ChildItem $signedDir -ErrorAction SilentlyContinue | Remove-Item -Force

Write-Host "=== 1/3 Rebuilding APK with apktool ==="
& java -Xmx2g -jar (Join-Path $ToolsDir "apktool.jar") b $apkDir -o $unsignedApk 2>&1
if ($LASTEXITCODE -ne 0) { throw "apktool build failed (exit $LASTEXITCODE)" }

Write-Host "=== 2/3 Zipaligning and signing APK ==="
& java -jar (Join-Path $ToolsDir "uber-apk-signer.jar") `
    --apks $unsignedApk `
    --ks $ksFile `
    --ksAlias $cfg["KEY_ALIAS"] `
    --ksPass $cfg["KEYSTORE_PASSWORD"] `
    --ksKeyPass $cfg["KEY_PASSWORD"] `
    --out $signedDir 2>&1
if ($LASTEXITCODE -ne 0) { throw "uber-apk-signer failed (exit $LASTEXITCODE)" }

$builtSigned = Get-ChildItem $signedDir -Filter "*-aligned-signed.apk" | Select-Object -First 1
if (-not $builtSigned) { throw "Signed APK not found in $signedDir" }

$finalApk = Join-Path $distDir "IBO-Player-Pro-v$vName.apk"
Move-Item -Force $builtSigned.FullName $finalApk

Write-Host "=== 3/3 Verifying APK signature ==="
& java -jar (Join-Path $ToolsDir "uber-apk-signer.jar") --onlyVerify --apks $finalApk 2>&1
if ($LASTEXITCODE -ne 0) { throw "APK signature verification failed (exit $LASTEXITCODE)" }

Write-Host "=== SUCCESS: $finalApk ==="
Get-Item $finalApk | Select-Object FullName, Length | Format-List
