$ErrorActionPreference = "Stop"

param(
    [Parameter(Mandatory = $true)]
    [string]$GameBin64Path
)

$repoRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$dll = Join-Path $repoRoot "release\d3d12.dll"
$exe = Join-Path $GameBin64Path "CrimsonDesert.exe"
$target = Join-Path $GameBin64Path "d3d12.dll"

if (!(Test-Path $dll)) {
    throw "Nao encontrei release\d3d12.dll."
}

if (!(Test-Path $exe)) {
    throw "Nao encontrei CrimsonDesert.exe em: $GameBin64Path"
}

$stamp = Get-Date -Format "yyyyMMdd_HHmmss"
$backup = Join-Path $GameBin64Path "RX580CrimsonBackup_$stamp"
New-Item -ItemType Directory -Force -Path $backup | Out-Null

if (Test-Path $target) {
    Copy-Item -LiteralPath $target -Destination (Join-Path $backup "d3d12.dll") -Force
}

Copy-Item -LiteralPath $dll -Destination $target -Force

Write-Host "Fix instalado em:"
Write-Host $target
Write-Host ""
Write-Host "Backup criado em:"
Write-Host $backup

