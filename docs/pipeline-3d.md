# Pipeline 3D do DARK (Tripo → Blender → Roblox)

> Leia este arquivo antes de gerar, editar ou enviar qualquer modelo, textura ou animação.

## Tripo

**Tripo (geração 3D):** use o CLI oficial `tripo` (pacote npm `tripo-cli`). O login já está feito: perfil `default`, região `ov`, chave guardada em `~/.tripo/config.json`, fora do repositório. Os modelos gerados vão para o Drive, em `03_Modelos_3D\_Gerados Tripo` (`default_output_dir`). A telemetria está desligada (`TRIPO_ANALYTICS_ENABLED=0`).

Regras de uso:

- **Sempre rode `tripo make … --dry-run` primeiro** e mostre o modelo e os créditos ao Kainã.
- **Só gere de verdade com o OK dele.** No terminal do Claude o CLI roda sem perguntar e já gasta os créditos.
- Preços medidos em 29/10/2026 com `--dry-run` (H3.1 + PBR, textura padrão / detalhada):
  - Texto: 20 / 30 créditos.
  - 1 imagem ou 4 vistas: 30 / 40 créditos.
  - Malha Ultra: +20.
  - P2: 110–130. Sem `--model`, o CLI costuma escolher o P2, que é mais caro.
- Carteiras (28/11/2026): a API tem 100 créditos. Dos 850 do bônus de cadastro, 750 foram gastos em outros projetos, e pelo que diz o CLI eles não renovam sozinhos. O site tripo3d.ai tem 3.273 créditos, numa carteira separada que só pode ser usada pelo navegador.
- Saldo: `tripo balance`. Diagnóstico: `tripo doctor`.
- Não use o gerador Tripo do MCP do Blender: ele grava a chave dentro do .blend.

## Blender → Roblox (testado em 29/10/2026)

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

## Monstros orgânicos e chefes: da imagem ao Roblox (aprovado em 30/11/2026)

O caminho é: **imagem conceitual do ChatGPT → preparo da referência → Tripo → GLB original → limpeza no Blender → FBX → Roblox Studio.**

- Krita e Higgsfield são opcionais.
- Jogador e humanos (em bloco, estilo B) não passam por aqui: usam o corpo R15.

1. **Original.** Baixe o PNG do ChatGPT (nunca um print) e guarde na pasta da arte sem nenhuma edição.
2. **Análise, antes de qualquer gasto.** Anote o resultado como "apta", "apta com preparo" ou "não apta", com o motivo. Confira:
   - **A imagem:**
     - uma criatura só, inteira, nada cortado na borda;
     - sem cenário, texto ou marca d'água;
     - fundo liso e luz sem sombra dura escondendo detalhe;
     - 1024 px ou mais no lado maior de cada vista.
   - **A pose e as vistas:**
     - pose neutra: bípede em A ou T, pés no chão, asas e cauda sem cruzar o corpo (por causa do Rigify);
     - as vistas batem entre si em proporção e detalhe.
   - **Partes finas** (corrente, véu, cabelo, fumaça, chama) saem mal no Tripo. Anote para fazer no Blender ou como VFX.
   - **Classificação Moderada e PI:** sem sangue realista, nada sensual, nada de outra franquia.
3. **Preparo.** Trabalhe em cópias, em `Drive-DARK\03_Modelos_3D\_Preparo Tripo\<NN_nome>\`, em PNG quadrado com fundo limpo.
   - Uma folha com 4 vistas lado a lado vira 4 arquivos, com os nomes que o Tripo entende: `front.png`, `back.png`, `left.png` e `right.png`. Sem esses nomes, ele lê na ordem frente, esquerda, costas, direita.
   - No primeiro piloto, confira se a "DIREITA" da arte é o `right` do Tripo.
4. **Parâmetros (padrão):** `tripo make front.png left.png back.png right.png --model tripo-v3.1 --param pbr=true --param texture_quality=detailed -o "<_Gerados Tripo>\<NN_nome>"`.
   - Sem `--then`: o rig sai do Rigify, no Blender, e o `convert:fbx` não é usado.
5. **Simulação.** Rode o mesmo comando com `--dry-run --json`. Ele não envia a imagem, não cria tarefa e não gasta crédito.
   - Mostre ao Kainã o modelo, os parâmetros, `generation_credits_estimate`, os avisos (`warnings`) e os erros.
   - O que vier em `--then` não entra na estimativa, e isso **não** quer dizer custo zero.
6. **Esperar o OK por escrito para aquele lote.** Antes, `tripo balance`. Depois de gerar, anote o gasto real (`credits_consumed`).
7. **GLB original intocado** em `03_Modelos_3D\_Gerados Tripo\<NN_nome>\`. Trabalhe numa cópia.
8. **Blender:**
   - limpeza: peças soltas, normais, 1 m = 1 stud, frente em −Y, pés em Z = 0;
   - peças e texturas de 1024, assadas como na seção acima;
   - **Rigify**, só para monstros e chefes: exportar só os ossos DEF, com no máximo 4 ossos por vértice.
9. **FBX → Roblox:** preset "Roblox DARK - Modelo" e `tools\enviar-asset.ps1`, que publica no Grupo. **Só com a autorização do Kainã:** publicar asset é permanente e passa por moderação.
