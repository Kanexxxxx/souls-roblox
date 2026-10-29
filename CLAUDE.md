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
- Preços medidos em 29/10/2026 com `--dry-run` (H3.1 + PBR, textura padrão / detalhada):
  - Texto: 20 / 30 créditos.
  - 1 imagem ou 4 vistas: 30 / 40 créditos.
  - Malha Ultra: +20.
  - P2: 110–130. Sem `--model`, o CLI costuma escolher o P2, que é mais caro.
- Carteiras: os 850 créditos da API vieram do bônus de cadastro e, pelo que diz o CLI, não renovam sozinhos. Os 550 créditos do site tripo3d.ai são outra carteira, que só pode ser usada pelo navegador.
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
| `tools\enviar-asset.ps1 -Arquivo … -Nome …` | Sobe modelo (.fbx .glb .rbxm), imagem (.png .jpg) ou som (.mp3 .ogg .wav) para o Grupo pela Open Cloud e devolve o assetId. Com `-AtualizarId <id>`, envia uma nova versão do mesmo asset (só .fbx) |
| `py tools\reduzir-textura.py ENTRADA.png SAIDA.png --tamanho 1024 --tipo cor\|normal\|cinza` | Reduz uma textura para 1024, 512 ou 256 uma única vez, com Lanczos, em PNG. O normal map é renormalizado e a aspereza/metal saem em 1 canal |
| `tools\rodar-luau.ps1 -Codigo '…'` (ou `-Arquivo`) | Roda Luau num servidor do DARK [DEV] na nuvem, sem o Studio aberto, e mostra retorno e prints. Só aponta para o DEV |

## Pipeline Blender → Roblox (testado em 29/10/2026)

- **1 m no Blender = 1 stud** (unidades Metric, escala 1.0). Boneco R15 padrão = 5,46 studs de altura.
- **Frente do modelo = −Y no Blender** (vista Front, tecla 1), em pé sobre o chão (Z = 0). Na importação o Roblox gira 180° no eixo vertical, sem espelhar, e a frente vira o LookVector (−Z).
- Arquivo-modelo: **File → New → DARK Roblox** no Blender (cópia no Drive: `03_Modelos_3D\00 · Modelo Base DARK (1m = 1 stud).blend`). Tem o manequim R15 em tamanho real e a seta da frente na coleção "Referencia (nao exporta)", que não pode ser selecionada. A coleção ativa é "Modelo (exporta)".
- Exportar com os presets **"Roblox DARK - Modelo"** ou **"Roblox DARK - Animacao"** da janela Export FBX: só selecionados, FBX Units Scale, sem leaf bones, só ossos deform, texturas embutidas.
- Limites do Roblox: 20.000 triângulos por malha (a contagem aparece no viewport) e no máximo 4 ossos por vértice.

### Padrão de qualidade (testado em 29/10/2026)

Prioridade do Kainã: **textura com detalhe em todo canto** (referência: Elden Ring), sem pesar o jogo em nenhum aparelho.

- **Entrada vinda do Tripo ou de outra IA: GLB**, o formato nativo deles. Não use o `convert:fbx` do Tripo. Guarde o original em `03_Modelos_3D\_Gerados Tripo`.
- **Envio ao Roblox: FBX**, com o preset e `tools\enviar-asset.ps1`. No teste, o Roblox criou MeshPart + SurfaceAppearance com os 4 mapas PBR (cor, normal, aspereza, metal) em 1024×1024, idênticos pixel a pixel ao original.
  - O GLB também chega idêntico, mas cria uma pasta a mais e não aceita nova versão.
- **Texturas:** PNG (nunca JPEG), no máximo 1024×1024 (limite do Roblox). Normal map no padrão OpenGL, que é o do Blender. Salve as imagens em arquivo antes de exportar: o FBX embute a partir do arquivo.
- **Níveis do Tripo.** Use sempre `--model tripo-v3.1 --param pbr=true --param texture_quality=detailed`.
  - A malha Ultra não compensa: o Roblox corta para 20k triângulos e o detalhe da malha vira normal map de qualquer jeito.
  - A textura `extreme` (8K) também não: o Roblox reduz tudo para 1024.

| Nível | O quê | Entrada | Créditos | No Roblox |
| --- | --- | --- | --- | --- |
| A | Chefes e armaduras das 4 classes | 4 vistas da arte | 40 | 3–4 peças, cada uma com texturas próprias de 1024; até 20k triângulos por peça |
| B | Inimigos comuns, NPCs, armas | 4 vistas ou 1 imagem | 40 | 1–2 peças de 1024; 5–10k triângulos |
| C | Objetos (barril, caixa, tocha) | texto | 30 | texturas de 512; até 3k triângulos |
| Cenário | Chão, paredes, rochas | Poly Haven (grátis, CC0) | 0 | MaterialVariant repetível de 1024 |

- **Dividir em peças** (níveis A e B): no Blender, separe a malha, faça UVs novas para cada peça e asse (bake) da textura original do Tripo para texturas de 1024 por peça. Assim a textura grande do Tripo é aproveitada inteira.
- Os limites de peso são valores iniciais: valide no PER-004 e formalize no GD-012. Use RenderFidelity Automatic (o LOD do Roblox) e CollisionFidelity Box ou Hull nas peças que são só visuais.

### Transferência sem perda (nada de "efeito WhatsApp")

- Os arquivos só passam por Drive, pasta do projeto, Tripo CLI, Blender e Open Cloud: nenhum deles recomprime. **Nunca** passe arquivos por WhatsApp, Discord, print de tela, Google Fotos ou e-mail com "reduzir tamanho".
- Arte conceitual: baixe o arquivo original (PNG) da ferramenta de IA, nunca um print.
- Use formatos sem perda em todas as etapas: imagem em PNG; modelo em GLB na entrada e FBX na saída; áudio original em WAV ou FLAC. JPEG e MP3 só quando a fonte já vier assim.
- Não comprima malhas: no Tripo, não use `compress`; no export glTF do Blender, deixe o Draco desligado e use `export_image_format='AUTO'`, que mantém o PNG.
- Reduza cada textura **uma vez só**, no fim, com `py tools\reduzir-textura.py`. A ferramenta usa o filtro Lanczos, renormaliza o normal map, não sobrescreve o original e recusa aumentar a imagem.
- O original do Tripo fica guardado sem alteração em `_Gerados Tripo`. Trabalhe sempre numa cópia.
- **Melhorar um modelo que já está no jogo:** `tools\enviar-asset.ps1 -Arquivo … -AtualizarId <id>` (só .fbx). O ID continua o mesmo e entra uma nova versão (testado).
- **Conferir as texturas que o Roblox gerou:** pelo MCP do Studio no modo Edit, com `AssetService:CreateEditableImageAsync(Content.fromAssetId(id))`. A chave Open Cloud não tem permissão para baixar assets.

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
- **Mundo grande:** o jogo completo terá ≈ 50% do mapa do Elden Ring (~40 km²). Cada dimensão tem ≈ 3×3 km (~10.000×10.000 studs, centralizada na origem). O lançamento sai com ≈ 16 km².
- **Um place por dimensão** no mesmo universo (os saves são os mesmos), ligados por portais com TeleportService. O grupo do co-op viaja junto. Cada place usa StreamingEnabled. Motivo: acima de ~20 mil studs do centro, a precisão do Roblox começa a falhar.
- **Montaria no lançamento, só para viajar:** não luta montado e não entra em masmorras nem arenas. Soma-se à viagem rápida entre Âncoras e aos portais.
- **Ponto de descanso = Âncora**, nunca "fogueira", que é do Dark Souls. A Âncora é um pilar de pedra com correntes que prende a alma ao mundo para o Vazio não levá-la; nela o jogador cura, reabastece os frascos, salva, sobe de nível e viaja. Ao lado da porta de cada chefe há um **Elo**, o ponto de retorno: no máximo ~30 s de caminhada, sem inimigos no caminho. Quem morre na luta volta no Elo.
- **Mundo grande precisa ser cheio:** algo interessante a cada 30–60 s de caminhada, peças modulares reaproveitadas e geração de terreno.
- **Pilares e GDD** (29/10/2026): os documentos `Pilares do Jogo — DARK` (aprovado) e `GDD vivo — DARK (v0.2)` ficam em `01_Design_e_História`. Antes de decidir qualquer coisa de design, consulte os dois. Resumo:
  - **Dificuldade única**, sem modo fácil, mas justa: todo ataque tem aviso e o chefe nunca reage ao botão apertado. Todo inimigo tem ponto fraco, e alguns chefes têm imunidades. A IA adaptativa é só nos chefes principais.
  - **Co-op de até 4 jogadores**, com jogo cruzado entre as plataformas do Roblox. Em grupo, o dano de cada jogador cai e o chefe resiste mais. A ajuda de NPC existe em só metade dos chefes, e os 2 chefes finais são sem ajuda.
  - **Itens únicos de chefe** só melhoram derrotando o mesmo chefe de novo. Os chefes principais não voltam; para enfrentá-los de novo existe a **Nova Jornada (NG+)**, que entra no lançamento.
  - **Raças:** Humano, Elfo e 1 monstro, todas no mesmo corpo R15. **Montarias:** 2–3 de chão no lançamento; o dragão chega na Atualização 2. A árvore de habilidades fica fora do lançamento.
  - **Vendas:** visual, passes e materiais de melhoria só até +5. Nunca poder direto nem caixinhas aleatórias pagas.
  - **Salvamento:** salva sozinho com frequência, nunca no meio de luta de chefe.
  - **Classificação no Roblox:** lança na **Moderada** (sangue leve ou estilizado, sem romance, sem conteúdo sexual) e sobe para **+18 só no futuro** (POS-027). Essa subida não tem volta e exige refazer o questionário de maturidade antes de qualquer conteúdo +18.
  - **Propriedade intelectual:** as mecânicas podem ser usadas à vontade; nomes, personagens, arte, música e textos são sempre próprios. Nunca copie Torrent, "YOU DIED", Estus, Malenia ou "fogueira". O termo "Oco", que vem da premissa, deve ser revisto na GD-013.
- Nome do jogo ainda em aberto (provisório "DARK").
- **Visual dark fantasy realista, nunca em blocos.** A referência oficial são as 20 imagens de `02_Arte_Conceitual\Ambientes`. As versões quadradas estão em `99_Arquivo (versões antigas)\Ambientes quadrados (estilo bloco - NÃO USAR)`. Em pedidos de imagem ou 3D para IA, **nunca** escreva "Roblox", "blocky", "voxel" ou "Minecraft".
