# DARK — RPG Souls-like no Roblox

Projeto solo do Kainã (KANEXPRO9601) com o Claude. Lançamento 1.0: **26/07/2027**.
Fale sempre em **português (pt-BR)**, simples e direto: o Kainã não é programador nem modelador 3D.

## Onde está cada coisa

| O quê | Onde |
| --- | --- |
| Código (este repo) | `C:\Users\Kanex\OneDrive\Desktop\DARK` → github.com/Kanexxxxx/souls-roblox (privado). O OneDrive está desativado. |
| Planejamento | Google Drive: `G:\Meu Drive\Projeto RPG Souls-like Roblox` (comece pelo LEIA-ME) |
| Planilha mestre | `G:\Meu Drive\Projeto RPG Souls-like Roblox\00_Gestão\Checklist Mestre e Cronograma — RPG Souls-like Roblox (v2).xlsx`. Fica em .xlsx de propósito: leia e atualize com Python/openpyxl (`py`). Aba Tarefas: F=Escopo, G=Fase, H=Data-alvo, M=Status, N=Concluído em. |
| Arte conceitual | `02_Arte_Conceitual` no Drive (personagens em 4 vistas, ambientes, armas) |
| Modelos 3D / animações / áudio | `03_Modelos_3D`, `04_Animações`, `05_Áudio` no Drive |

## IDs do Roblox

| Item | ID |
| --- | --- |
| Usuário KANEXPRO9601 | 4021613870 |
| Grupo Kanex Studios (dono do jogo e de todos os assets) | 563418151 |
| Experiência DARK [DEV] | universo 10773644778 · place 79468344480303 |
| Experiências Teste e Produção | ainda não criadas (serão experiências separadas = DataStores separados) |

A chave Open Cloud fica em `.env` (`ROBLOX_OPEN_CLOUD_KEY`). **Nunca** imprima, registre ou faça commit dela. Leia do `.env` e envie no header `x-api-key`. Ela tem 11 sistemas (assets do grupo, places, datastores, luau-execution, memory-stores, ordered-data-stores, messaging, universe, thumbnail, developer-products, game-passes).

**Tripo (geração 3D):** use o CLI oficial `tripo` (pacote npm `tripo-cli`). O login já está feito: perfil `default`, região `ov`, chave guardada em `~/.tripo/config.json`, fora do repositório. Os modelos gerados vão para o Drive, em `03_Modelos_3D\_Gerados Tripo` (`default_output_dir`). A telemetria está desligada (`TRIPO_ANALYTICS_ENABLED=0`).

Regras de uso:

- **Sempre rode `tripo make … --dry-run` primeiro** e mostre o modelo e os créditos ao Kainã.
- **Só gere de verdade com o OK dele.** No terminal do Claude o CLI roda sem perguntar e já gasta os créditos.
- Preços (29/10/2026): H3.1 (`--model tripo-v3.1`) ≈ 20 créditos, até ~50 com extras. P2 = 110–130 créditos. Sem `--model`, o CLI costuma escolher o P2, mais caro.
- Saldo: `tripo balance`. Diagnóstico: `tripo doctor`.
- Não use o gerador Tripo do MCP do Blender: ele grava a chave dentro do .blend.

## Regras de ouro

1. **Código só nos arquivos de `src/`.** O Rojo sincroniza com o Studio. Nunca edite scripts dentro do Studio (o Rojo sobrescreve) e nunca use `multi_edit` do MCP em scripts sincronizados.
2. **O mundo (mapa, modelos, iluminação) fica no Studio**, com Team Create ligado. O `default.project.json` só cuida do código e dos pacotes, não de Workspace nem de Lighting.
3. **Todo asset** (modelo, animação, som, imagem) é publicado no **Grupo 563418151**. Animação fora do grupo não toca no jogo.
4. **Nunca escreva em DataStores da Produção** sem perguntar ao Kainã.
5. `--!strict` em todo módulo novo. Rode `selene src` e `stylua --check src` antes de commitar.
6. Commits em português, terminando com a linha de coautoria do Claude.
7. Depois de cada tarefa: marque Status = Feito e "Concluído em" na planilha. Na sexta, faça a conta da semana.
8. Configure as coisas **de forma completa na primeira vez**: o Kainã não gosta de voltar para editar configuração.

## Ferramentas

| Ferramenta | Uso |
| --- | --- |
| `rokit install` | Instala as versões fixadas em `rokit.toml` (rojo, wally, selene, stylua, lune, blink, wally-package-types) |
| `wally install` | Baixa as bibliotecas de `wally.toml` em `Packages/`, `ServerPackages/` e `DevPackages/` (fora do Git) |
| `rojo serve` | Servidor de sincronização (porta 34872). No Studio: Plugins → Rojo → Connect (Auto Reconnect ligado) |
| `rojo sourcemap default.project.json -o sourcemap.json` + `wally-package-types --sourcemap sourcemap.json Packages/` | Tipos das bibliotecas para o autocomplete (rodar depois de `wally install`) |
| MCP `roblox-studio` | `list_roblox_studios` primeiro (o id muda a cada abertura), depois play, Output, captura de tela, `execute_luau` (no contexto Edit não dá para ler algumas propriedades protegidas, como Lighting.Technology) |
| MCP `blender` | `get_addon_status` → `get_scene_info` → `execute_blender_code` / `look`. Regras de escala e exportação na seção abaixo |
| `tools\enviar-asset.ps1 -Arquivo … -Nome …` | Sobe modelo (.fbx .glb .rbxm), imagem (.png .jpg) ou som (.mp3 .ogg .wav) para o Grupo pela Open Cloud e devolve o assetId |
| `tools\rodar-luau.ps1 -Codigo '…'` (ou `-Arquivo`) | Roda Luau num servidor do DARK [DEV] na nuvem, sem o Studio aberto, e mostra retorno e prints. Só aponta para o DEV |

## Pipeline Blender → Roblox (testado em 29/10/2026)

- **1 m no Blender = 1 stud** (unidades Metric, escala 1.0). Boneco R15 padrão = 5,46 studs de altura.
- **Frente do modelo = −Y no Blender** (vista Front, tecla 1), em pé sobre o chão (Z = 0). Na importação o Roblox gira 180° no eixo vertical, sem espelhar, e a frente vira o LookVector (−Z).
- Arquivo-modelo: **File → New → DARK Roblox** no Blender (cópia no Drive: `03_Modelos_3D\00 · Modelo Base DARK (1m = 1 stud).blend`). Tem o manequim R15 em tamanho real e a seta da frente na coleção "Referencia (nao exporta)", que não pode ser selecionada. A coleção ativa é "Modelo (exporta)".
- Exportar com os presets **"Roblox DARK - Modelo"** ou **"Roblox DARK - Animacao"** da janela Export FBX: só selecionados, FBX Units Scale, sem leaf bones, só ossos deform, texturas embutidas.
- Limites do Roblox: 20.000 triângulos por malha (a contagem aparece no viewport) e no máximo 4 ossos por vértice.

## Bibliotecas escolhidas (não trocar sem motivo forte)

| Uso | Biblioteca | Onde |
| --- | --- | --- |
| Saves | ProfileStore (lm-loleris) | ServerScriptService.ServerPackages |
| Rede | Blink (ferramenta: gera código a partir de arquivos `.blink`) | `src/shared/Net` (quando criado) |
| Interface | React + ReactRoblox (jsdotlua) | ReplicatedStorage.Packages |
| Debug e admin | Iris (painel) + Cmdr (console) | ReplicatedStorage.Packages |
| Utilitários | Trove, Signal, Promise | ReplicatedStorage.Packages |
| Testes | Jest + JestGlobals (jsdotlua) | ReplicatedStorage.DevPackages |

## Estrutura do código

| Pasta | Vai para | Conteúdo |
| --- | --- | --- |
| `src/shared` | ReplicatedStorage.Shared | Módulos usados pelo cliente e pelo servidor, dados de balanceamento |
| `src/server` | ServerScriptService.Server | Servidor autoritativo: dano, saves, IA, anti-exploit |
| `src/client` | StarterPlayerScripts.Client | Câmera, controles, interface, efeitos |

## Decisões tomadas

- Personagem **híbrido**: esqueleto R15 (animações compartilhadas) + malhas/armaduras próprias.
- 4 classes no lançamento: Cavaleiro, Shinobi, Feiticeiro, Berserker.
- Escopo 1.0: Reino Cinzento + Terras Congeladas; as dimensões 3–5 entram em atualizações.
- Nome do jogo ainda em aberto (provisório "DARK").
