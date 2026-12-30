# Removes .log files older than 7 days from a target folder
param (
    [string]$Path = ".",
    [int]$Days = 7
)

$cutoff = (Get-Date).AddDays(-$Days)
Get-ChildItem -Path $Path -Filter "*.log" -Recurse |
    Where-Object { $_.LastWriteTime -lt $cutoff } |
    Remove-Item -Force -Verbose
