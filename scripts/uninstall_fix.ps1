$ErrorActionPreference = "Stop"

param(
    [Parameter(Mandatory = $true)]
    [string]$GameBin64Path
)

$target = Join-Path $GameBin64Path "d3d12.dll"

if (Test-Path $target) {
    Remove-Item -LiteralPath $target -Force
    Write-Host "d3d12.dll removida."
} else {
    Write-Host "Nenhuma d3d12.dll encontrada na pasta bin64."
}

Write-Host "Fix removido."

