# ==============================================================================
# H-Studio — Inicializador Oficial (http://127.0.0.1:8000)
# ==============================================================================
$Root = $PSScriptRoot
$nodeExe = if (Test-Path "D:\tools\node\node.exe") { "D:\tools\node\node.exe" } else { "node" }
Write-Host "Iniciando H-Studio em http://127.0.0.1:8000 ..." -ForegroundColor Cyan
Set-Location $Root
& $nodeExe (Join-Path $Root "painel\app\launch.cjs")
