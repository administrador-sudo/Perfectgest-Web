# Publicar / atualizar politicas do Scanner de Rotulo Carnivoro IA no site (Play Console).
# Le CARNIVORO-IA-APP/docs, gera o HTML estatico e, sem -SkipPublish, faz push origin main.
# NAO usa Blueprint nem leads-api.
#
# Uso:
#   & "C:\Users\Usuario\ProjetosPerfect\fabrica\Projetos\webs\Web_perfectgest\scripts\publicar_politicas_carnivoro_ia.ps1" -NoPause
#   & "...\scripts\publicar_politicas_carnivoro_ia.ps1" -SkipPublish -NoPause
#
# URLs:
#   https://perfectgestdev.com/carnivoro-ia-politica-privacidade
#   https://perfectgestdev.com/carnivoro-ia-termos
#   https://perfectgestdev.com/carnivoro-ia-exclusao-dados
#   https://perfectgestdev.com/carnivoro-ia-faq

param(
    [switch]$SkipPublish,
    [string]$Msg = 'politicas Scanner de Rotulo Carnivoro IA (Play)',
    [switch]$NoPause
)

$ErrorActionPreference = 'Stop'

$SiteRoot = 'C:\Users\Usuario\ProjetosPerfect\fabrica\Projetos\webs\Web_perfectgest'
$SyncJs = Join-Path $SiteRoot 'scripts\carnivoro-ia-sync-legal-from-md.cjs'
$StaticJs = Join-Path $SiteRoot 'scripts\carnivoro-ia-static-html.cjs'
$BuildWeb = Join-Path $SiteRoot 'build\web'
$PublishJs = Join-Path $SiteRoot 'scripts\publish-web.cjs'

$Urls = @(
    'https://perfectgestdev.com/carnivoro-ia-politica-privacidade',
    'https://perfectgestdev.com/carnivoro-ia-termos',
    'https://perfectgestdev.com/carnivoro-ia-exclusao-dados',
    'https://perfectgestdev.com/carnivoro-ia-faq'
)

$Expected = @(
    'carnivoro-ia-politica-privacidade.html',
    'carnivoro-ia-termos.html',
    'carnivoro-ia-exclusao-dados.html',
    'carnivoro-ia-faq.html'
)

function Write-Step([string]$Text) {
    Write-Host ""
    Write-Host "=== $Text ===" -ForegroundColor Cyan
}

if (-not (Test-Path -LiteralPath $SiteRoot)) {
    throw "Site nao encontrado: $SiteRoot"
}
if (-not (Test-Path -LiteralPath $SyncJs)) {
    throw "Falta sync: $SyncJs"
}
if (-not (Test-Path -LiteralPath $StaticJs)) {
    throw "Falta gerador HTML: $StaticJs"
}

Set-Location -LiteralPath $SiteRoot

Write-Step '1) Ler markdowns do app e atualizar carnivoro-ia-legal-data.cjs'
node $SyncJs
if ($LASTEXITCODE -ne 0) { throw "carnivoro-ia-sync-legal-from-md falhou ($LASTEXITCODE)" }

Write-Step '2) Gerar HTML estatico carnivoro-ia-*'
if (-not (Test-Path -LiteralPath $BuildWeb)) {
    New-Item -ItemType Directory -Path $BuildWeb -Force | Out-Null
}
node $StaticJs $BuildWeb
if ($LASTEXITCODE -ne 0) { throw "carnivoro-ia-static-html falhou ($LASTEXITCODE)" }

foreach ($f in $Expected) {
    $p = Join-Path $BuildWeb $f
    if (-not (Test-Path -LiteralPath $p)) {
        throw "HTML em falta apos gerar: $p"
    }
}
Write-Host "OK: $($Expected.Count) paginas em $BuildWeb" -ForegroundColor Green

if (-not $SkipPublish) {
    Write-Step '3) publish-web (flutter build + spa-legal-paths com Carnivoro IA + push main)'
    if (-not (Test-Path -LiteralPath $PublishJs)) {
        throw "Falta $PublishJs"
    }
    $cur = (& git rev-parse --abbrev-ref HEAD).Trim()
    if ($cur -ne 'main') {
        throw "Branch atual e '$cur'; publish-web exige main."
    }
    node $PublishJs "--msg=$Msg"
    if ($LASTEXITCODE -ne 0) { throw "publish-web falhou ($LASTEXITCODE)" }
} else {
    Write-Step '3) SkipPublish — HTML local gerado; sem deploy'
}

Write-Step '4) URLs a validar (HTTP 200 apos CDN / Auto-Deploy static)'
$Urls | ForEach-Object { Write-Host "  $_" }

Write-Host ""
Write-Host 'Render: so o servico static perfectgest-web-desenvolvedor-apps (nao Blueprint / leads-api).' -ForegroundColor Yellow
Write-Host 'Concluido.' -ForegroundColor Green

if (-not $NoPause) {
    Read-Host 'Enter para sair'
}
exit 0
