<#
Sincroniza a copia de trabalho (Drive-DARK\) com o Google Drive da conta 179 (H:). Rode so no fim do dia.

1. Aplica no H: as mudancas de lugar anotadas em Drive-DARK\_movimentos-pendentes-no-drive.txt
   (linhas "origem => destino", caminhos relativos). Quem nao existe no H: e ignorado.
2. Copia para o H: o que for novo ou mais recente (robocopy). NUNCA apaga nada no H:
   e nunca troca um arquivo do H: mais novo por um mais velho daqui.

Nao vai para o Drive: "_Docs online (copia de leitura)" (os originais ja sao Google Docs)
e os arquivos de controle "_movimentos-*".

Uso:
  tools\sincronizar-drive.ps1 -Simular   # mostra o que faria, sem mudar nada
  tools\sincronizar-drive.ps1            # faz de verdade
#>
param([switch]$Simular)
$ErrorActionPreference = 'Stop'

$origem = Join-Path $PSScriptRoot '..\Drive-DARK' | Resolve-Path | Select-Object -ExpandProperty Path
$destino = Resolve-Path 'H:\Meu Drive\04*PROJETOS\Programa*\Jogos\Projeto RPG Souls-like Roblox' -ErrorAction SilentlyContinue |
    Select-Object -First 1 -ExpandProperty Path
if (-not $destino) { throw 'Nao achei a pasta do projeto no H:. O Google Drive da conta 179 esta aberto?' }
Write-Host "Origem : $origem"
Write-Host "Destino: $destino"

# 1. Mudancas de lugar
$lista = Join-Path $origem '_movimentos-pendentes-no-drive.txt'
if (Test-Path -LiteralPath $lista) {
    foreach ($linha in Get-Content -LiteralPath $lista -Encoding utf8) {
        if ($linha -notmatch '^(.+?) => (.+)$') { continue }
        $de = Join-Path $destino ($Matches[1] -replace '/', '\')
        $para = Join-Path $destino ($Matches[2] -replace '/', '\')
        if (-not (Test-Path -LiteralPath $de)) { Write-Host "  (nao existe no Drive, pulei) $($Matches[1])"; continue }
        if (Test-Path -LiteralPath $para) { Write-Host "  (destino ja existe, pulei) $($Matches[2])"; continue }
        Write-Host "  mover: $($Matches[1])  ->  $($Matches[2])"
        if (-not $Simular) {
            New-Item -ItemType Directory -Force -Path (Split-Path $para -Parent) | Out-Null
            Move-Item -LiteralPath $de -Destination $para
        }
    }
    if (-not $Simular) {
        $feito = Join-Path $origem ("_movimentos-aplicados-{0:yyyy-MM-dd_HHmm}.txt" -f (Get-Date))
        Move-Item -LiteralPath $lista -Destination $feito
    }
}

# 2. Copia sem perda (sem /PURGE e sem /MIR: nada e apagado no Drive)
$opcoes = @('/E', '/XO', '/COPY:DAT', '/DCOPY:T', '/R:2', '/W:5', '/NP', '/NDL',
    '/XD', '_Docs online*', '.obsidian',
    '/XF', '_movimentos-*', 'desktop.ini', 'Thumbs.db')
if ($Simular) { $opcoes += '/L' }
robocopy $origem $destino @opcoes
$codigo = $LASTEXITCODE
if ($codigo -ge 8) { throw "robocopy falhou (codigo $codigo)" }
Write-Host ($(if ($Simular) { 'Simulacao concluida: nada foi mudado.' } else { 'Drive sincronizado.' }))
exit 0
