# DARK — RPG Souls-like no Roblox

Código do jogo (nome provisório). Lançamento 1.0 planejado para 26/07/2027.
Planejamento, cronograma e arte ficam no Google Drive, na pasta "Projeto RPG Souls-like Roblox" (comece pelo LEIA-ME).

## Ferramentas

As versões estão fixadas em `rokit.toml`: Rojo, Wally, Selene, StyLua, Lune, Blink e wally-package-types.

```bash
rokit install      # instala as ferramentas do projeto
wally install      # baixa as bibliotecas (Packages/, ServerPackages/, DevPackages/)
```

As bibliotecas escolhidas estão em `wally.toml` e o motivo de cada uma está em `CLAUDE.md`.

Scripts de apoio em `tools/` (leem a chave do `.env`):

```powershell
tools\enviar-asset.ps1 -Arquivo "C:\...\Espada.fbx" -Nome "Espada Longa"   # sobe para o Grupo
tools\rodar-luau.ps1 -Codigo 'return #workspace:GetChildren()'           # roda Luau no DEV
```

## Rodar no Studio

1. Abra o Roblox Studio e um place (o place de Dev).
2. No terminal, dentro desta pasta: `rojo serve`
3. No Studio: aba **Plugins → Rojo → Connect**.

Daí em diante, o que for salvo em `src/` aparece no Studio na hora.

## Regras

- O código só se edita nos arquivos de `src/`, nunca dentro do Studio: o Rojo sobrescreve.
- O mundo (mapa, modelos) fica no Studio; os modelos reutilizáveis viram Packages.
- Segredos (chave Open Cloud) ficam no `.env`, que não vai para o GitHub.

## Estrutura

| Pasta | Vai para | O quê |
| --- | --- | --- |
| `src/shared` | ReplicatedStorage.Shared | Módulos usados pelo cliente e pelo servidor |
| `src/server` | ServerScriptService.Server | Lógica do servidor (dano, saves, IA) |
| `src/client` | StarterPlayerScripts.Client | Câmera, controles, interface |
