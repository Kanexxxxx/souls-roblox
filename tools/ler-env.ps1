# Lê o .env da raiz do repositório e devolve as variáveis (a chave nunca é mostrada).
function Read-DarkEnv {
    $arquivo = Join-Path (Split-Path $PSScriptRoot -Parent) ".env"
    if (-not (Test-Path $arquivo)) { throw "Não achei o .env em $arquivo" }
    $vars = @{}
    Get-Content $arquivo | ForEach-Object {
        if ($_ -match '^\s*([A-Z0-9_]+)=(.*)$') { $vars[$Matches[1]] = $Matches[2].Trim() }
    }
    if (-not $vars["ROBLOX_OPEN_CLOUD_KEY"]) { throw "ROBLOX_OPEN_CLOUD_KEY está vazia no .env" }
    return $vars
}
