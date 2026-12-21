# ==============================================================================
# H-Studio — Instalador Oficial de Dependências Locais (Windows)
# ==============================================================================
$ErrorActionPreference = "Continue"
$Root = $PSScriptRoot
$BinDir = Join-Path $Root "painel\ferramentas\bin"
New-Item -ItemType Directory -Force -Path $BinDir | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $Root "0-marcas"), (Join-Path $Root "2-minha-voz"), (Join-Path $Root "3-referencias"), (Join-Path $Root "4-estilos"), (Join-Path $Root "6-prontos"), (Join-Path $Root "painel\dados"), (Join-Path $Root "painel\canais") | Out-Null

Write-Host "=== H-Studio :: Instalando dependências locais ===" -ForegroundColor Cyan

# 1. Node.js 22+
if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
  Write-Host "[1/4] Instalando Node.js LTS via winget..." -ForegroundColor Yellow
  winget install --id OpenJS.NodeJS.LTS -e --source winget --accept-package-agreements --accept-source-agreements
} else {
  Write-Host "[1/4] Node.js detectado: $(node --version)" -ForegroundColor Green
}

# 2. yt-dlp.exe oficial (GitHub)
$ytdlp = Join-Path $BinDir "yt-dlp.exe"
if (-not (Test-Path $ytdlp)) {
  Write-Host "[2/4] Baixando yt-dlp.exe oficial..." -ForegroundColor Yellow
  Invoke-WebRequest -Uri "https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp.exe" -OutFile $ytdlp -UseBasicParsing
} else {
  Write-Host "[2/4] yt-dlp.exe já instalado." -ForegroundColor Green
}

# 3. FFmpeg (winget se não estiver no PATH ou local)
if (-not (Get-Command ffmpeg -ErrorAction SilentlyContinue) -and -not (Test-Path (Join-Path $BinDir "ffmpeg.exe"))) {
  Write-Host "[3/4] Instalando FFmpeg via winget..." -ForegroundColor Yellow
  winget install --id Gyan.FFmpeg -e --source winget --accept-package-agreements --accept-source-agreements
} else {
  Write-Host "[3/4] FFmpeg disponível." -ForegroundColor Green
}

# 4. uv (Python rápido)
if (-not (Get-Command uv -ErrorAction SilentlyContinue)) {
  Write-Host "[4/4] Instalando uv (https://github.com/astral-sh/uv)..." -ForegroundColor Yellow
  irm https://astral.sh/uv/install.ps1 | iex
} else {
  Write-Host "[4/4] uv já instalado." -ForegroundColor Green
}

Write-Host ""
Write-Host "Instalação concluída! Rode .\INICIAR-HSTUDIO.ps1 para abrir em http://127.0.0.1:8000" -ForegroundColor Green
