<#
Roda um script Luau num servidor do DARK [DEV] na nuvem (Open Cloud luau-execution) e mostra o
retorno e os prints. Não precisa do Studio aberto. Só aponta para o DEV, de propósito.

Uso:
    tools\rodar-luau.ps1 -Codigo 'return workspace:GetChildren()'
    tools\rodar-luau.ps1 -Arquivo "C:\...\script.luau"
#>
param(
    [string]$Arquivo = "",
    [string]$Codigo = ""
)
$ErrorActionPreference = "Stop"
. "$PSScriptRoot\ler-env.ps1"
$vars = Read-DarkEnv

if ($Arquivo) { $Codigo = Get-Content $Arquivo -Raw }
if (-not $Codigo) { throw "Passe -Codigo ou -Arquivo." }

$headers = @{ "x-api-key" = $vars["ROBLOX_OPEN_CLOUD_KEY"] }
$universo = $vars["ROBLOX_DEV_UNIVERSE_ID"]
$place = $vars["ROBLOX_DEV_PLACE_ID"]
$url = "https://apis.roblox.com/cloud/v2/universes/$universo/places/$place/luau-execution-session-tasks"
$tarefa = Invoke-RestMethod -Method Post -Uri $url -Headers $headers -ContentType "application/json" `
    -Body (@{ script = $Codigo } | ConvertTo-Json -Compress)

for ($i = 0; $i -lt 60; $i++) {
    Start-Sleep -Seconds 2
    $t = Invoke-RestMethod -Uri "https://apis.roblox.com/cloud/v2/$($tarefa.path)" -Headers $headers
    if ($t.state -in @("COMPLETE", "FAILED", "CANCELLED")) {
        "estado: $($t.state)"
        if ($t.output) { "retorno: $($t.output.results | ConvertTo-Json -Depth 6 -Compress)" }
        if ($t.error) { "erro: $($t.error.code) $($t.error.message)" }
        $logs = Invoke-RestMethod -Uri "https://apis.roblox.com/cloud/v2/$($tarefa.path)/logs" -Headers $headers
        foreach ($l in $logs.luauExecutionSessionTaskLogs) { $l.messages }
        exit 0
    }
}
throw "Ainda rodando depois de 2 min ($($tarefa.path))."
