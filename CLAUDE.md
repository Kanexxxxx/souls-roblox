# DARK — RPG Souls-like no Roblox

Projeto solo do Kainã (KANEXPRO9601) com o Claude. **Sem prazo de lançamento**: o projeto anda no ritmo do dia, e o progresso é medido em porcentagem em `docs/ESTADO.md`.
Fale sempre em **português (pt-BR)**, simples e direto: o Kainã não é programador nem modelador 3D.

## Leia sob demanda (não carregue sem precisar)

| Antes de… | Leia |
| --- | --- |
| Gerar, editar ou enviar modelo, textura ou animação (Tripo, Blender, Roblox) | `docs/pipeline-3d.md` |
| Decidir qualquer coisa de design | `docs/decisoes.md` (e Pilares e GDD) |
| Saber o que está feito, as ferramentas e a % de cada área | `docs/ESTADO.md` |
| Buscar assets prontos (sites, licenças, contas) | `docs/fontes-de-assets.md` |
| Retomar o trabalho | `PASSAGEM.md` |

Para procurar algo nas notas, use `obsidian search` (o repo é um cofre do Obsidian) em vez de abrir arquivo por arquivo.

## Onde está cada coisa

| O quê | Onde |
| --- | --- |
| Código (este repo) | `C:\Users\Kanex\dark` → github.com/Kanexxxxx/souls-roblox (privado) |
| Cópia de trabalho de arte, modelos e docs | `Drive-DARK\` na raiz do repo, fora do Git. **Trabalhe aqui.** |
| Drive (original na nuvem) | Conta **179** (`H:`): `H:\Meu Drive\04 — PROJETOS\Programação\Jogos\Projeto RPG Souls-like Roblox`. Os Google Docs ficam na conta 684, que é a do conector |
| Planilha mestre | `Drive-DARK\00_Gestão\Checklist Mestre — DARK (v3, sem prazo).xlsx`. Leia e atualize com Python/openpyxl (`py`). Aba Tarefas: B=Área, F=Escopo, G=Fase, M=Status, N=Concluído em, O=Observações. A v2 (com prazo) está em `99_Arquivo` |
| Arte conceitual **atual** | `Drive-DARK\02_Arte_Conceitual\Personagens\Redesign (personagens únicos)` (94 personagens, 4 vistas cada; estilo **B**: humanos em bloco, monstros e chefes orgânicos, veja `docs/decisoes.md`). A v1 e a v2 (Chefes, Inimigos, NPCs etc.) e os nomes antigos do GDD (Soldado Oco, Cavaleiro Caído…) estão **superados** e ficam em `99_Arquivo (versões antigas)\Personagens v1 e v2 (superados pelo Redesign)` |

**Sincronizar com o Drive só no fim do dia** (ou quando a sessão estiver acabando): rode `tools\sincronizar-drive.ps1 -Simular`, confira, rode sem `-Simular` e avise o Kainã. Ao mover ou renomear algo dentro de `Drive-DARK\`, anote em `Drive-DARK\_movimentos-pendentes-no-drive.txt` (`origem => destino`) para o Drive acompanhar.

## IDs do Roblox

| Item | ID |
| --- | --- |
| Usuário KANEXPRO9601 | 4021613870 |
| Grupo Kanex Studios (dono do jogo e de todos os assets) | 563418151 |
| Experiência DARK [DEV] | universo 10773644778 · place 79468344480303 |
| Experiências Teste e Produção | ainda não criadas (serão experiências separadas = DataStores separados) |

A chave Open Cloud fica em `.env` (`ROBLOX_OPEN_CLOUD_KEY`). **Nunca** imprima, registre ou faça commit dela. Leia do `.env` e envie no header `x-api-key`. Ela tem 11 sistemas (assets do grupo, places, datastores, luau-execution, memory-stores, ordered-data-stores, messaging, universe, thumbnail, developer-products, game-passes).

**Tripo:** a API (CLI `tripo`) e o site tripo3d.ai são carteiras separadas. Regras de crédito em `docs/pipeline-3d.md`. Ao ler `~/.tripo/config.json`, mascare a chave (`tsk_…`).

## Regras de ouro

1. **Código só nos arquivos de `src/`.** O Rojo sincroniza com o Studio. Nunca edite scripts dentro do Studio (o Rojo sobrescreve) e nunca use `multi_edit` do MCP em scripts sincronizados.
2. **O mundo (mapa, modelos, iluminação) fica no Studio**, com Team Create ligado. O `default.project.json` só cuida do código e dos pacotes.
3. **Todo asset** (modelo, animação, som, imagem) é publicado no **Grupo 563418151**. Animação fora do grupo não toca no jogo.
4. **Nunca escreva em DataStores da Produção** sem perguntar ao Kainã.
5. `--!strict` em todo módulo novo. Rode `selene src` e `stylua --check src` antes de commitar.
6. Commits em português, terminando com a linha de coautoria do Claude.
7. Depois de cada tarefa: Status = Feito e "Concluído em" na planilha, e atualize a % em `docs/ESTADO.md`.
8. Configure as coisas **de forma completa na primeira vez**: o Kainã não gosta de voltar para editar configuração.
9. **Nada genérico.** Mundo realista, dark fantasy, nunca em blocos. Personagens: jogador e humanos em bloco, monstros e chefes orgânicos e realistas (opção B, `docs/decisoes.md`). Mundo **não** se monta com formas geométricas feitas por código (foi o que deixou o mapa genérico em 28/11): use assets escaneados/PBR, modelos gerados a partir da arte e terreno esculpido.

## Ferramentas

| Ferramenta | Uso |
| --- | --- |
| `rokit install` | Instala as versões fixadas em `rokit.toml` (rojo, wally, selene, stylua, lune, blink, wally-package-types) |
| `wally install` | Baixa as bibliotecas de `wally.toml` em `Packages/`, `ServerPackages/` e `DevPackages/` (fora do Git) |
| `rojo serve` | Sincronização (porta 34872). No Studio: Plugins → Rojo → Connect |
| `rojo sourcemap default.project.json -o sourcemap.json` + `wally-package-types --sourcemap sourcemap.json Packages/` | Tipos das bibliotecas para o autocomplete |
| MCP `roblox-studio` | `list_roblox_studios` primeiro (o id muda a cada abertura). Tem skills próprias (`list_roblox_skills`) e geradores grátis do Roblox (malha, material, textura, animação) |
| MCP `blender` | `get_addon_status` → `get_scene_info` → `execute_blender_code` / `look` |
| `tripo` (CLI) | Geração 3D pela API. Regras em `docs/pipeline-3d.md` |
| `tools\enviar-asset.ps1 -Arquivo … -Nome …` | Sobe modelo, imagem ou som para o Grupo pela Open Cloud e devolve o assetId (`-AtualizarId <id>` = nova versão, só .fbx) |
| `py tools\reduzir-textura.py ENTRADA.png SAIDA.png --tamanho 1024 --tipo cor\|normal\|cinza` | Reduz textura uma única vez (Lanczos, PNG) |
| `tools\rodar-luau.ps1 -Codigo '…'` | Roda Luau num servidor do DARK [DEV] na nuvem, sem o Studio |
| `tools\sincronizar-drive.ps1 [-Simular]` | Leva `Drive-DARK\` para o `H:` sem apagar nada lá (aplica os movimentos anotados e copia o que é novo) |

## Bibliotecas escolhidas (não trocar sem motivo forte)

| Uso | Biblioteca | Onde |
| --- | --- | --- |
| Saves | ProfileStore (lm-loleris) | ServerScriptService.ServerPackages |
| Rede | Blink (gera código a partir de `.blink`) | `src/shared/Net` (quando criado) |
| Interface | React + ReactRoblox (jsdotlua) | ReplicatedStorage.Packages |
| Debug e admin | Iris (painel) + Cmdr (console) | ReplicatedStorage.Packages |
| Utilitários | Trove, Signal, Promise | ReplicatedStorage.Packages |
| Testes | Jest + JestGlobals (jsdotlua) | ReplicatedStorage.DevPackages |

## Estrutura do código

| Pasta | Vai para | Conteúdo |
| --- | --- | --- |
| `src/shared` | ReplicatedStorage.Shared | Módulos do cliente e do servidor, dados de balanceamento |
| `src/server` | ServerScriptService.Server | Servidor autoritativo: dano, saves, IA, anti-exploit |
| `src/client` | StarterPlayerScripts.Client | Câmera, controles, interface, efeitos |
