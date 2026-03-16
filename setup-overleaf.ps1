# ============================================================
# Script de Setup: Sincronizar com Overleaf
# ============================================================
#
# USO:
#   .\setup-overleaf.ps1 -Token "olp_SeuTokenAqui"
#
# COMO OBTER O TOKEN:
#   1. Overleaf → Account Settings → Git Integration
#   2. "Generate Token" → copie o token
# ============================================================

param(
    [Parameter(Mandatory=$true)]
    [string]$Token
)

$ProjectId = "69b6ff26bec66014f9124821"
$OverleafUrl = "https://git:${Token}@git.overleaf.com/${ProjectId}"

Write-Host "`n=== Setup Overleaf ===" -ForegroundColor Cyan

# Configura remote com token
Write-Host "[1/4] Configurando remote..." -ForegroundColor Yellow
git remote set-url overleaf $OverleafUrl 2>$null
if ($LASTEXITCODE -ne 0) {
    git remote add overleaf $OverleafUrl
}

# Testa conexão
Write-Host "[2/4] Testando conexao..." -ForegroundColor Yellow
git ls-remote overleaf 2>$null | Out-Null
if ($LASTEXITCODE -ne 0) {
    Write-Host "`n[ERRO] Token invalido ou sem acesso ao projeto." -ForegroundColor Red
    Write-Host "Gere um novo token em: Account Settings → Git Integration" -ForegroundColor Red
    # Limpa token da URL por seguranca
    git remote set-url overleaf "https://git@git.overleaf.com/${ProjectId}"
    exit 1
}
Write-Host "  Conexao OK!" -ForegroundColor Green

# Puxa conteudo
Write-Host "[3/4] Puxando conteudo do Overleaf..." -ForegroundColor Yellow
git pull overleaf master --allow-unrelated-histories --no-edit
if ($LASTEXITCODE -ne 0) {
    Write-Host "[ERRO] Falha no pull. Verifique conflitos." -ForegroundColor Red
    exit 1
}

# Limpa template local se Overleaf ja tem main.tex
if ((Test-Path "main.tex") -and (Test-Path "template-local.tex")) {
    Remove-Item template-local.tex -Force
    git add -A
    git commit -m "chore: remove local template (using Overleaf version)" --allow-empty
}

Write-Host "[4/4] Pronto!" -ForegroundColor Green
Write-Host "`n=== Setup completo! ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "Comandos uteis:" -ForegroundColor Yellow
Write-Host "  git pull overleaf master   # puxar mudancas do Overleaf"
Write-Host "  git push overleaf master   # enviar mudancas pro Overleaf"
Write-Host ""
Write-Host "Arquivos no projeto:" -ForegroundColor Cyan
Get-ChildItem -Exclude .git,.vscode | ForEach-Object { Write-Host "  $_" }
