param(
    [Parameter(Mandatory = $true)]
    [string]$UpdateUrl,
    [string]$ProjectRoot = ""
)

$ErrorActionPreference = 'Stop'
if (-not $ProjectRoot) { $ProjectRoot = Split-Path $PSScriptRoot -Parent }
$url = $UpdateUrl.Trim()
$javaFile = Join-Path $ProjectRoot "updater-src\com\iboupdate\GithubUpdater.java"
$content = [System.IO.File]::ReadAllText($javaFile, [System.Text.UTF8Encoding]::new($false))
$updated = [regex]::Replace($content, 'public static String UPDATE_ENDPOINT = "[^"]*";', "public static String UPDATE_ENDPOINT = `"$url`";")
[System.IO.File]::WriteAllText($javaFile, $updated, [System.Text.UTF8Encoding]::new($false))
Write-Host "Updated UPDATE_ENDPOINT in GithubUpdater.java -> $url"
powershell -ExecutionPolicy Bypass -File (Join-Path $ProjectRoot "scripts\compile-updater.ps1") -ProjectRoot $ProjectRoot
