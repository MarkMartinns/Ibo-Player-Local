param(
    [string]$ProjectRoot = "",
    [string]$ToolsDir = "$env:LOCALAPPDATA\apktools"
)

$ErrorActionPreference = 'Continue'
if (-not $ProjectRoot) { $ProjectRoot = Split-Path $PSScriptRoot -Parent }
$env:Path = [System.Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path", "User")

$updaterSrc = Join-Path $ProjectRoot "updater-src"
$stubsDir   = Join-Path $updaterSrc "stubs"
$workDir    = Join-Path $ProjectRoot ".build-updater"
$stubOut    = Join-Path $workDir "stubs-classes"
$appOut     = Join-Path $workDir "app-classes"
$dexOut     = Join-Path $workDir "dex"
$tempApk    = Join-Path $workDir "updater-temp.apk"
$bakOut     = Join-Path $workDir "baksmali"
$targetDir  = Join-Path $ProjectRoot "apk\smali_classes4\com\iboupdate"

if (Test-Path $workDir) { Remove-Item -Recurse -Force $workDir }
New-Item -ItemType Directory -Force -Path $stubOut, $appOut, $dexOut | Out-Null

# 1. Compile stubs
$stubFiles = Get-ChildItem -Path $stubsDir -Recurse -Filter "*.java" | ForEach-Object { $_.FullName }
& javac --release 8 -encoding UTF-8 -d $stubOut $stubFiles 2>&1
if ($LASTEXITCODE -ne 0) { throw "javac stubs failed" }

# 2. Compile GithubUpdater.java against stubs
$srcFiles = Get-ChildItem -Path (Join-Path $updaterSrc "com") -Recurse -Filter "*.java" | ForEach-Object { $_.FullName }
& javac --release 8 -encoding UTF-8 -cp $stubOut -d $appOut $srcFiles 2>&1
if ($LASTEXITCODE -ne 0) { throw "javac updater failed" }

# 3. Convert compiled classes to DEX via D8 (min-api 21, no desugaring needed since pure Java 7/8 anonymous classes)
$classFiles = Get-ChildItem -Path $appOut -Recurse -Filter "*.class" | ForEach-Object { $_.FullName }
& java -cp (Join-Path $ToolsDir "r8.jar") com.android.tools.r8.D8 --min-api 21 --no-desugaring --output $dexOut $classFiles 2>&1
if ($LASTEXITCODE -ne 0) { throw "D8 failed" }

# 4. Wrap classes.dex + original binary AndroidManifest.xml into a tiny APK and disassemble with apktool
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$manifestBin = Join-Path $ProjectRoot "apk\original\AndroidManifest.xml"
$zip = [System.IO.Compression.ZipFile]::Open($tempApk, [System.IO.Compression.ZipArchiveMode]::Create)
try {
    [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $manifestBin, "AndroidManifest.xml") | Out-Null
    [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, (Join-Path $dexOut "classes.dex"), "classes.dex") | Out-Null
} finally {
    $zip.Dispose()
}

& java -jar (Join-Path $ToolsDir "apktool.jar") d --no-res $tempApk -o $bakOut -f 2>&1
if ($LASTEXITCODE -ne 0) { throw "apktool baksmali failed" }

# 5. Copy generated com/iboupdate/*.smali into apk/smali_classes4/com/iboupdate
if (Test-Path $targetDir) { Remove-Item -Recurse -Force $targetDir }
New-Item -ItemType Directory -Force -Path $targetDir | Out-Null
Copy-Item -Path (Join-Path $bakOut "smali\com\iboupdate\*") -Destination $targetDir -Recurse -Force

# Clean up temp dir
Remove-Item -Recurse -Force $workDir

Write-Host "=== Generated smali files in $targetDir ==="
Get-ChildItem $targetDir | Select-Object Name, Length | Format-Table -AutoSize
