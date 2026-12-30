# Clears user and system temp directories and optionally empties the Recycle Bin
param (
    [switch]$IncludeRecycleBin
)

$tempPaths = @(
    $env:TEMP,
    "C:\Windows\Temp"
)

foreach ($path in $tempPaths) {
    if (Test-Path $path) {
        Write-Host "Cleaning $path..." -ForegroundColor Cyan
        Get-ChildItem -Path $path -Recurse -Force -ErrorAction SilentlyContinue |
            Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
    }
}

if ($IncludeRecycleBin) {
    Write-Host "Emptying Recycle Bin..." -ForegroundColor Cyan
    Clear-RecycleBin -Force -ErrorAction SilentlyContinue
}

Write-Host "Cleanup complete." -ForegroundColor Green
