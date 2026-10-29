<#
Envia um arquivo para o Grupo Kanex Studios pela Open Cloud e mostra o assetId.
Modelos: .fbx .glb .gltf .rbxm · Imagens: .png .jpg .bmp .tga · Sons: .mp3 .ogg .wav .flac

Uso:
    tools\enviar-asset.ps1 -Arquivo "C:\...\Espada.fbx" -Nome "Espada Longa"
    tools\enviar-asset.ps1 -Arquivo "C:\...\Espada.fbx" -AtualizarId 123456   # nova versão, mesmo ID (só .fbx)
#>
param(
    [Parameter(Mandatory)] [string]$Arquivo,
    [string]$Nome = "",
    [string]$Descricao = "",
    [string]$Tipo = "",
    [string]$AtualizarId = ""
)
if (-not $Nome -and -not $AtualizarId) { throw "Passe -Nome (asset novo) ou -AtualizarId (nova versão)." }
$ErrorActionPreference = "Stop"
. "$PSScriptRoot\ler-env.ps1"
$vars = Read-DarkEnv

$formatos = @{
    ".fbx" = @("model/fbx", "Model"); ".glb" = @("model/gltf-binary", "Model")
    ".gltf" = @("model/gltf+json", "Model"); ".rbxm" = @("model/x-rbxm", "Model")
    ".png" = @("image/png", "Decal"); ".jpg" = @("image/jpeg", "Decal"); ".jpeg" = @("image/jpeg", "Decal")
    ".bmp" = @("image/bmp", "Decal"); ".tga" = @("image/tga", "Decal")
    ".mp3" = @("audio/mpeg", "Audio"); ".ogg" = @("audio/ogg", "Audio")
    ".wav" = @("audio/wav", "Audio"); ".flac" = @("audio/flac", "Audio")
}
$ext = [IO.Path]::GetExtension($Arquivo).ToLower()
if (-not $formatos.ContainsKey($ext)) { throw "Formato $ext não suportado." }
$contentType, $tipoPadrao = $formatos[$ext]
if (-not $Tipo) { $Tipo = $tipoPadrao }

Add-Type -AssemblyName System.Net.Http
$client = [System.Net.Http.HttpClient]::new()
$client.DefaultRequestHeaders.Add("x-api-key", $vars["ROBLOX_OPEN_CLOUD_KEY"])

if ($AtualizarId) {
    if ($ext -ne ".fbx") { throw "O Roblox só aceita nova versão de modelo em .fbx." }
    $pedido = @{ assetId = $AtualizarId } | ConvertTo-Json -Compress
} else {
    $pedido = @{
        assetType = $Tipo
        displayName = $Nome
        description = $Descricao
        creationContext = @{ creator = @{ groupId = $vars["ROBLOX_GROUP_ID"] } }
    } | ConvertTo-Json -Depth 5 -Compress
}

$form = [System.Net.Http.MultipartFormDataContent]::new()
$form.Add([System.Net.Http.StringContent]::new($pedido, [Text.Encoding]::UTF8, "application/json"), "request")
$bytes = [System.Net.Http.ByteArrayContent]::new([IO.File]::ReadAllBytes((Resolve-Path $Arquivo)))
$bytes.Headers.ContentType = [System.Net.Http.Headers.MediaTypeHeaderValue]::Parse($contentType)
$form.Add($bytes, "fileContent", [IO.Path]::GetFileName($Arquivo))

if ($AtualizarId) {
    $msg = [System.Net.Http.HttpRequestMessage]::new([System.Net.Http.HttpMethod]::Patch, "https://apis.roblox.com/assets/v1/assets/$AtualizarId")
    $msg.Content = $form
    $resp = $client.SendAsync($msg).Result
} else {
    $resp = $client.PostAsync("https://apis.roblox.com/assets/v1/assets", $form).Result
}
$corpo = $resp.Content.ReadAsStringAsync().Result
if (-not $resp.IsSuccessStatusCode) { throw "Envio recusado: $([int]$resp.StatusCode) $corpo" }
$operacao = ($corpo | ConvertFrom-Json).path

for ($i = 0; $i -lt 60; $i++) {
    Start-Sleep -Seconds 2
    $r = $client.GetAsync("https://apis.roblox.com/assets/v1/$operacao").Result
    $j = $r.Content.ReadAsStringAsync().Result | ConvertFrom-Json
    if ($j.done) {
        if (-not $j.response.assetId) { throw "Terminou sem assetId: $($j | ConvertTo-Json -Depth 6 -Compress)" }
        "assetId: $($j.response.assetId)"
        "moderação: $($j.response.moderationResult.moderationState)"
        exit 0
    }
}
throw "Ainda processando depois de 2 min ($operacao)."
