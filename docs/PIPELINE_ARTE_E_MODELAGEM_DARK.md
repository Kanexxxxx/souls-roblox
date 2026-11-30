# Pipeline de arte, modelagem e audiovisual do DARK

> Criado em 29/11/2026, a partir da auditoria do PC e de 6 frentes de pesquisa (agentes 1 a 6).
> Relatórios brutos: `C:\Users\Kanex\DARK-brutos\pesquisa-ferramentas-29-11\` (fora do Git).
> Este documento **não instala nada**. Tudo marcado "precisa de OK" depende do Kainã.
> Prompt para colar no início de uma sessão de criação: `docs/prompt-ferramentas-modelagem.md`.

**Legenda das colunas de classe:** **Essencial** (entra no pipeline), **Recomendada** (ganho grande, falta validar), **Experimental** (só em piloto), **Não recomendada**.
**Estado:** ✅ já temos e validado · 🔧 já temos, precisa de ajuste · ➕ não temos e vale · ⛔ não temos e não vale agora.
"Compat. 5.2 SIM(manifesto)" significa que a faixa de versões do manifesto inclui o Blender 5.2. **Nada foi testado no Blender ainda.**

---

## 1. Inventário: o que o DARK já tem (e em que estado)

| Categoria | O que existe | Onde | Estágio real | Licença | Próxima ação |
| --- | --- | --- | --- | --- | --- |
| Personagens do Tripo | Gerados no **site** tripo3d.ai (plano Pro) | Conta do site | **Não verificado.** Nenhum GLB do DARK no PC. O histórico da API (`~/.tripo/history.jsonl`) só tem outros projetos | Tripo Pro, comercial | Listar no site (só leitura, com OK). **Não gerar de novo** (seção 11) |
| Animações genéricas | 13 pacotes Mixamo (~405 FBX), Motifect Combat (40 FBX), Quaternius UAL 1 e 2 | `Drive-DARK\04_Animações\_Biblioteca` | Baixadas. **Nenhuma convertida para R15** | Mixamo: uso em jogo, sem redistribuir. UAL: CC0. Motifect: confirmar | Triagem (seção 8). **Nunca apagar** |
| Cenário do Reino Cinzento | 10 peças `CEN_*_v01.fbx` (arco, árvore, casa, escada, muro, pilar, ponte, portão, rocha, torre), 3 a 12 MB cada | `Drive-DARK\03_Modelos_3D\Cenario_ReinoCinzento` | Exportadas, **não revisadas nem publicadas** | Próprias + texturas CC0 | Gate de qualidade (etapa 13); 12 MB indica excesso de triângulos |
| Scans | 35 Megascans (abadia) + 30 Poly Haven | mesma pasta, subpastas `Megascans…` e `PolyHaven…` | Convertidos para FBX | Fab Individual / CC0 | Mesma revisão; usar como **peça de apoio**, nunca como landmark |
| Céu e HDRI | Skybox "Overcast Soil" (6 faces) + 5 HDRIs 4K | `…\Ceu (Overcast Soil)`, `_Biblioteca\PolyHaven - *` | Pronto | CC0 | Usar na luz do Reino Cinzento |
| Texturas PBR | ~176 conjuntos (Poly Haven, ambientCG, Megascans) | `03_Modelos_3D\Texturas_PolyHaven_CC0` e `_Biblioteca` | Baixadas | CC0 / Fab | Reduzir a 1024 com `reduzir-textura.py` → MaterialVariant |
| Arquivo-base do Blender | `00 · Modelo Base DARK (1m = 1 stud).blend`, `dark.blend` | `Drive-DARK\03_Modelos_3D` | Pronto (presets de export) | Próprio | Base de toda peça nova |
| Áudio | Kenney (4 pacotes) + Leohpaz RPG Essentials (334 ogg + 48 wav) | `Drive-DARK\05_Áudio\_Biblioteca` | Baixado, nada no Roblox | CC0 / pague o quanto quiser | Usar só como **camada** (seção 9) |
| Áudio Sonniss GDC 2026 (7,47 GB) | Citado na passagem de 28/11 como baixado em `C:\Users\Kanex\DARK-brutos` | — | **Não está mais no PC** (procurado em 29/11) | Sonniss: livre de royalties | Perguntar ao dono se apagou; baixar de novo só os ~70 arquivos úteis |
| VFX (texturas) | Kenney Particle/Smoke, RPicster, Screaming Brain Noise, Unity Labs Flipbooks (514 png + 37 exr + 28 tga) | `Drive-DARK\08_VFX\_Biblioteca` | Baixado | CC0 | Matéria-prima do kit autoral (seção 9) |
| UI | Cinder UI, Classic Dark Fantasy UI | `Drive-DARK\06_UI\_Biblioteca` | Baixado | CC0 / comercial | Fora deste documento |
| Narrativa | GDD v0.2, Pilares, pesquisa de cutscenes de 28/11 | `Drive-DARK\_Docs online (cópia de leitura)`, `docs\biblioteca-de-assets\07-cutscenes.md` | **Não há bíblia narrativa, roteiro nem arcos** | Próprio | Seção 10 |
| Personagem Mixamo solto | `Maw J Laygo.fbx` | `C:\Users\Kanex\Downloads` | Baixado | Mixamo | Contra a decisão de 28/11. Ignorar (o dono decide se apaga) |

---

## 2. Auditoria das ferramentas (29/11/2026)

### 2.1 Versões no PC
| Ferramenta | Versão | Onde |
| --- | --- | --- |
| Blender | 5.2 | `C:\Program Files\Blender Foundation\Blender 5.2` |
| Python | 3.14.7 | PATH (`py`) |
| Node | 24.20.0 | PATH |
| git | 2.56.1 | PATH |
| rokit | 1.2.0 | PATH; instala as versões de `rokit.toml` |
| Rojo / wally / selene / stylua / lune / blink / wally-package-types | 7.7.1 / 0.3.2 / 0.32.0 / 2.6.0 / 0.11.1 / 0.18.9 / 1.7.0 | via rokit |
| tripo (CLI) | 0.11.4 | PATH; chave em `~/.tripo/config.json` |
| MCPs | roblox-studio (oficial), blender, higgsfield, Google Drive, Claude in Chrome | config do Claude Code |

Hardware: RTX 4060 8 GB, Ryzen 7 5700X, 16 GB de RAM, Windows 11. Esse é o limite para IA local: modelos que pedem 24 GB ou Linux estão fora.

### 2.2 Skills e agentes

> **Situação em 30/11/2026:** depois das correções da seção 2.3, o projeto tem **68 skills**, todas com SKILL.md válido e em UTF-8 limpo, e o CATALOGO mostra o DARK. Tem também **7 agentes**: os 5 `roblox-asset-*` e os novos `arquiteto-de-personagens` e `diretor-narrativo` (só leem o canon e gravam propostas em `docs/propostas/`). As pastas `.claude\skills` e `.claude\agents` saíram do Git. O texto abaixo é a auditoria de 29/11.

- **Caminho real do projeto:** `C:\Users\Kanex\dark`. A pasta `OneDrive\Desktop\DARK` citada num prompt antigo **não existe**.
- **Contagens:**
  - 605 = biblioteca central (`C:\Users\Kanex\Skills-Biblioteca\skills`).
  - 6 = foto do `ESTADO.md` de 28/11.
  - **86 = o que existe hoje** em `dark\.claude\skills` (instaladas em 29/11 ~12:08, fora do Git).
- **Agentes no projeto:** 5 (`roblox-asset-anim/map/mesh/sfx/vfx`, SyphoDev) em `dark\.claude\agents`. Sem o orquestrador da SyphoDev eles quase não têm uso (seção 13).
- **Mecânica das skills:**
  - SKILL.md válido em 85 de 86. A exceção é a **`roblox-dev-skill`, que não tem SKILL.md e não carrega**.
  - Nenhum script apaga algo além de cache ou arquivo temporário.
- **Rede:**
  - Normal: 127.0.0.1 (MCP), apis.roblox.com, GitHub.
  - **Serviços de IA de terceiros:** `roblox-3d-model` (Kaggle, Cloudflare, HuggingFace, Pollinations) e `roblox-texture-gen` (Pollinations). Mandam o prompt para fora e a licença do que sai não é clara.
- **Codificação:** os SKILL.md da SyphoDev e da `animate-roblox-characters` vieram com BOM e acentos quebrados. É cosmético e não muda as instruções.
- **`gerar_catalogo.py`:** o dicionário PROJETOS não tem "dark". O `pacotes\dark.txt` foi escrito à mão e o CATALOGO não mostra o DARK.
- **Quarentena:** `C:\Users\Kanex\DARK-brutos\quarentena-ferramentas\roblox\` guarda cópias rasas (só leitura) de `animate-roblox-characters`, `forgewright`, `roblox-ai-skills`, `roblox-dev-skill` e `vfxskill`.

### 2.3 Correções C1–C5 (aplicadas em 30/11/2026, com OK do Kainã)

| # | Correção | Efeito | Resultado em 30/11/2026 |
| --- | --- | --- | --- |
| C1 | Copiar o `SKILL.md` (e o `metadata.json`) do repositório oficial MSayib/roblox-dev-skill (MIT) para a biblioteca e para o projeto, em UTF-8 sem BOM | `roblox-dev-skill` passa a carregar | ✅ `SKILL.md`, `metadata.json` (v2.23.0) e `LICENSE` (MIT) copiados da cópia da quarentena, conferidos byte a byte. A skill carrega. Causa: a instalação de 29/11 deixou o `SKILL.md` solto na raiz do repositório; essa cópia foi para `DARK-brutos\backups\` |
| C2 | Regravar os SKILL.md com BOM em UTF-8 limpo | Descrição legível no menu de skills | ✅ 145 SKILL.md (projeto e biblioteca) sem BOM e com os acentos consertados. A conferência depois da correção achou 0 pendentes |
| C3 | Acrescentar `"dark": Path(r"C:\Users\Kanex\dark"),` em PROJETOS (`gerar_catalogo.py`) e rodar o script | O CATALOGO passa a mostrar o DARK | ✅ O CATALOGO mostra o DARK, e o `pacotes\dark.txt` agora é gerado pelo script (68 skills). O antigo, escrito à mão, não tinha `obsidian-cli`, `obsidian-markdown`, `systematic-debugging` nem `verification-before-completion` |
| C4 | Desligar no DARK as 19 skills redundantes da seção 5.2 (tirar da pasta do projeto; continuam na biblioteca) | Menos tokens por sessão e menos instrução conflitante | ✅ 18 saíram do projeto (86 → 68). A `roblox-vfx` ficou, porque a seção 5.2 só a tira "se o `vfxskill` entrar" (teste na seção 9.1) |
| C5 | Rastrear `.claude\skills` e `.claude\agents` no Git **ou** pôr no `.gitignore` | Hoje 25 arquivos estão rastreados e o resto está solto | ✅ Opção `.gitignore`: a biblioteca é a fonte. Os 24 arquivos de skills saíram do índice e continuam no disco; o `.claude\settings.json` segue no Git. Como refazer as pastas: `docs/ESTADO.md` → "Skills e agentes" |

Backups de antes das correções: `C:\Users\Kanex\DARK-brutos\backups\` (`dark-claude-antes-C1-C5-30-11-2026.tgz`, `biblioteca-skillmd-dark-antes-C1-C5-30-11-2026.tgz`, `biblioteca-pacotes-catalogo-antes-C3-30-11-2026.tgz`).
Achado fora de C1–C5 (não mexi): a `scenario-blender-expert` do projeto (18/11) é mais velha que a da biblioteca (29/11). Atualizar é decisão do Kainã.

---

## 3. Matriz unificada de ferramentas

Regra: **uma ferramenta principal por função e no máximo uma alternativa.** O resto vai para "Não recomendada" ou "Não agora".

### 3.1 Modelagem, arquitetura e natureza (Blender)
| Ferramenta | Função e ganho | Custo / licença | Compat. 5.2 | Caminho / fonte | Manutenção / risco | Status | Classe |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Blender 5.2 | Programa principal de criação | grátis, GPL | — | `C:\Program Files\Blender Foundation\Blender 5.2` | Oficial | ✅ já instalado | Essencial |
| Geometry Nodes (nativo) | Muralhas, arcos, telhados, ruínas e dispersão paramétricos, feitos por código e reutilizáveis | grátis, GPL | SIM | embutido | Oficial | ✅ | Essencial |
| Arch Generator | Arco gótico, pilar e estruturas prontas para ajustar | grátis, GPL-3 | SIM (mín. 5.0) | extensions.blender.org/add-ons/arch-generator | baixo | ➕ novo | Recomendada (alternativa ao GN puro) |
| BagaPie 11 | Mais de 50 ferramentas: dispersão, hera, arrays aleatórios | grátis, GPL-3 | SIM (mín. 5.0) | extensions.blender.org/add-ons/bagapie | baixo (só abre o navegador para a documentação) | ➕ novo | Recomendada |
| Cell Fracture (extensão oficial) | Ruínas pré-fraturadas (muralha, coluna, estátua) | grátis, GPL-3 | SIM(manifesto) | extensions.blender.org/add-ons/cell-fracture | baixo | ➕ novo | Recomendada |
| H-Style RBD Nodes | Fratura por nós + física, exporta FBX | grátis, GPL-3 | SIM (mín. 5.2) | extensions.blender.org/add-ons/h-style-rbd-nodes | médio (v1.0.2) | ➕ | Experimental (alternativa ao Cell Fracture) |
| Building Tools | Paredes, janelas, portas, telhados | grátis, MIT | não verificado | github.com/ranjian0/building_tools | médio; difícil de usar por script | ➕ | Experimental |
| HiFi Builder | Arquitetura modular para engine | grátis, GPL-3 | SIM(manifesto) | extensions.blender.org | médio (pouco conhecido) | ➕ | Experimental |
| Archimesh, Archipack, Modular Tiles | Arquitetura de estilo moderno / sem confirmação no 5.2 | grátis | — | — | — | ⛔ | Não recomendada |
| Sapling Tree Gen | Árvores mortas e retorcidas paramétricas | grátis, GPL-3 | SIM (mín. 5.2) | extensions.blender.org/add-ons/sapling-tree-gen | baixo | ➕ | Recomendada |
| Modular Tree 5.6 | Árvores por nós, mais realistas | grátis, GPL-3 | SIM (mín. 4.5) | extensions.blender.org/add-ons/modular-tree | médio (código nativo: ler antes) | ➕ | Experimental (alternativa ao Sapling) |
| IvyGen, Easy Tree, Scatter Objects | Coberto pelo BagaPie / Sapling | grátis | — | — | — | ⛔ | Não recomendada |
| Geo-Scatter 5.6 | Dispersão profissional | ~US$ 99 (preço antigo) | SIM | superhivemarket.com/products/scatter | baixo | ⛔ pago | Só com OK, e só se o BagaPie não bastar |

### 3.2 Limpeza de modelo de IA, retopologia, UV, bake e LOD
| Ferramenta | Função e ganho | Custo / licença | Compat. 5.2 | Caminho / fonte | Manutenção / risco | Status | Classe |
| --- | --- | --- | --- | --- | --- | --- | --- |
| QuadriFlow, Decimate, Remesh, Shrinkwrap, Smart UV, Pack Islands, bake do Cycles | Base do pipeline, tudo por bpy | grátis | SIM | embutido | Oficial | ✅ | Essencial |
| AutoRemesher (huxingyi) + ponte (adriflex) | Remesh em quads grátis, para limpar Tripo e scans | grátis; app GPL-3, ponte com licença "Other" (ler) | não verificado | github.com/huxingyi/autoremesher | app v1.2.0 em 23/08/2026; **binário externo** | ➕ | Recomendada |
| NexTopo Free | Remesh + LOD + bake num painel (máx. 5.000 quads) | grátis (Full pago) | SIM 4.2–5.2 | superhivemarket.com | médio (binário do vendedor) | ➕ | Experimental (alternativa) |
| QRemeshify, Instant Meshes, TexTools | Parados desde 2022–2024 | grátis | não verificado | GitHub | médio-alto | ⛔ | Não recomendada |
| Quad Remesher | Melhor remesh comercial | pago (preço atual não verificado) | não verificado | exoside.com | — | ⛔ | Só com OK, e só se o grátis falhar |
| The Better Baker 5.1.1 | Bake PBR de vários objetos de uma vez | grátis, GPL-3 | SIM (mín. 5.1) | extensions.blender.org/add-ons/thebetterbaker | baixo | ➕ | Recomendada |
| Texel Kit | Medir e igualar a densidade de textura | grátis, GPL-3 | SIM(manifesto) | extensions.blender.org/add-ons/texel-kit | baixo | ➕ | Recomendada |
| Propgon UV Trim | UV de trim sheet (muralhas e pedra modulares) | grátis, GPL-3 | SIM(manifesto) | extensions.blender.org/add-ons/propgon-uv-trim | baixo | ➕ | Recomendada |
| Packer-IO + UnwrellaConnect | Empacotamento de UV grátis | grátis | 5.2 não confirmado | akiko-plays.itch.io | médio (.exe fora da plataforma oficial) | ➕ | Experimental |
| LOD Gen, expLODe | LOD em poucos cliques | grátis | SIM(manifesto) | extensions.blender.org | imaturo (v0.0.5) | ⛔ | Não recomendada: Decimate por bpy + `bx-lod-pipeline` bastam |
| UVPackmaster 4, Zen UV completo | UV pack pago | pago | — | — | — | ⛔ | Só com OK |

### 3.3 Materiais e texturas
| Ferramenta | Função e ganho | Custo / licença | Compat. | Caminho / fonte | Manutenção / risco | Status | Classe |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Material Maker | Materiais **originais** e repetíveis por nós (pedra antiga, gelo, metal); exporta PNG PBR | grátis, MIT | programa separado (Windows) | github.com/RodZill4/material-maker | ~6,4 mil estrelas; atualizado em 28/11/2026; baixo | ➕ | Recomendada (principal para materiais repetíveis) |
| Ucupaint 3.0.2 | Pintura em camadas **sobre o modelo** (desgaste, musgo, sujeira) com bake | grátis, GPL-3 | SIM (mín. 4.2) | extensions.blender.org/add-ons/ucupaint | baixo | ➕ | Recomendada (principal para pintura no modelo) |
| Node Wrangler (nativo) | Importar conjunto PBR com Ctrl+Shift+T | grátis | SIM | embutido | — | ✅ | Essencial |
| PBR Lookdev 5.0 | Lookdev em camadas | grátis, GPL-3 | SIM (mín. 5.1) | extensions.blender.org | médio | ➕ | Experimental (alternativa ao Ucupaint) |
| ArmorPaint | Pintura 3D | licença "Other"; binário pago ou compilar | — | armorpaint.org | — | ⛔ | Não agora |
| Krita AI Diffusion | Arte conceitual e pintura de apoio (local) | grátis, GPL | roda na 4060 | github.com/Acly/krita-ai-diffusion | — | ➕ | Experimental (só conceito, nunca textura final sem revisão) |
| Dream Textures | Gera só a cor (albedo) | GPL | — | — | — | ⛔ | Não recomendada |
| `roblox-texture-gen` (skill) | Textura por IA via Pollinations | grátis; saída sem licença clara | — | `dark\.claude\skills\roblox-texture-gen` | **serviço externo** | 🔧 instalada | Não recomendada para asset final |
| Studio `generate_material` / `generate_texture` | Rascunho rápido dentro do Studio | grátis | — | MCP roblox-studio | — | ✅ | Experimental (rascunho, referência) |

### 3.4 Geração 3D por IA (apoio, nunca substituto do artista)
| Ferramenta | Função | Custo / licença | Compat. PC | Fonte | Risco | Status | Classe |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Tripo (site + CLI 0.11.4, plano Pro) | Monstros, chefes, peças únicas a partir da arte | créditos; comercial | nuvem | tripo3d.ai | gasta crédito: sempre `--dry-run` + OK | ✅ | Essencial |
| ComfyUI-Trellis2 (FP8/GGUF) | Imagem → 3D **local** | grátis, MIT; precisa do DINOv3 da Meta (acesso liberado por pedido) | 6–6,5 GB (não verificado) | github.com/Aero-Ex/ComfyUI-Trellis2-GGUF | médio | ➕ | Experimental (melhor candidato local) |
| TripoSG | Malha local sem textura | grátis, MIT | 8 GB | GitHub VAST-AI-Research | médio | ➕ | Experimental (plano B) |
| Hunyuan3D 2.1 | Imagem → 3D local | licença exclui UE, Reino Unido e Coreia do Sul; 10–29 GB | não cabe completo | GitHub Tencent | **alto** (licença) | ⛔ | Não recomendada |
| TRELLIS.2 oficial, SF3D, SPAR3D, Meshy | 24 GB/Linux; qualidade baixa; duplicaria o Tripo | — | — | — | — | ⛔ | Não recomendada |
| `roblox-3d-model` (skill) | Hi3DGen via Kaggle/HF | grátis; rota Kaggle desativada pelo autor | — | `dark\.claude\skills\roblox-3d-model` | serviço externo; conflita com o Tripo | 🔧 | Não recomendada |
| Studio `generate_mesh` / `generate_procedural_model` | Blockout e rascunho no Studio | grátis | — | MCP roblox-studio | — | ✅ | Experimental |
| Gerador 3D do MCP blender (`generate_3d`) | Integração com Tripo | créditos | — | MCP blender | grava a chave dentro do .blend | ⛔ | Não usar |

### 3.5 Rig, animação e captura
| Ferramenta | Função | Custo / licença | Compat. | Fonte / caminho | Risco | Status | Classe |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Rigify (nativo) | Rig humanoide e base de criatura | grátis | SIM | embutido | — | ✅ | Essencial |
| `animate-roblox-characters` | Animação R6/R15 no Blender com rig autêntico do Roblox; export `.rbxanim`/FBX; prévia em GIF | grátis, MIT (add-on Cautioned interno é GPL-3+) | pede Blender ≥4.5; testado pelo autor no 5.1.2 | `dark\.claude\skills\animate-roblox-characters` | rede só para baixar o próprio cache (lista fixa + sha256) | 🔧 instalada, falta o teste no 5.2 | Essencial |
| Animation Editor do Roblox | Polimento final e marcadores de evento | grátis | — | Studio | — | ✅ | Essencial |
| `roblox-animation` (SyphoDev) | Pose em JSON + folha de contato para conferir | licença própria (uso comercial livre) | — | `dark\.claude\skills\roblox-animation` | duplicaria o pipeline | 🔧 | Experimental (só para conferência, não como pipeline paralelo) |
| Cascadeur | Física e poses-chave para golpes pesados | grátis = não comercial; **Indie ~US$ 8/mês** (receita < US$ 100 mil/ano); Pro ~US$ 33/mês (conferir em cascadeur.com/plans) | Windows | cascadeur.com | — | ➕ pago | Recomendada, **só com OK** e só para golpes de chefe e golpes pesados |
| CloudRig | Rigs de criaturas | grátis, GPL-3 | SIM (5.0–6.0) | extensions.blender.org/add-ons/cloudrig | médio | ➕ | Experimental (no piloto de chefe) |
| Mixamo | Base e referência de tempo | grátis; uso em jogo sem redistribuir | — | mixamo.com | rig diferente do R15 | ✅ (405 FBX) | Referência |
| Studio `generate_animation` | Rascunho de pose | grátis | — | MCP | qualidade de rascunho | ✅ | Experimental |
| Rokoko Vision, FreeMoCap | Captura por vídeo | Rokoko: 30 s/mês grátis, uso comercial não verificado; FreeMoCap: AGPL | — | rokoko.com, pypi freemocap | licença | ⛔ | Não agora |
| Moon Animator 2 | Animador no Studio | ~US$ 29,99 (não verificado) | — | Creator Store | sobreposto ao Blender | ⛔ | Não agora |
| "Moon Animator grátis" (GitHub zildjibian) | Cópia vazada | — | — | — | **pirataria / risco** | ⛔ | Não recomendada |
| Auto-Rig Pro | Rig pago | US$ 50 / 25 | — | — | Rigify cobre | ⛔ | Não agora |

### 3.6 Terreno, montagem do mundo e luz
| Ferramenta | Função | Custo / licença | Compat. | Fonte | Risco | Status | Classe |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Terrain Editor + importador de heightmap (Studio) | Terreno esculpido; 1 px = 4 studs, até 4096×4096 (~2.500 px bastam para 3×3 km) | grátis | — | create.roblox.com/docs (Terrain Editor) | limite de altura Y não verificado | ✅ | Essencial |
| Blender Geometry Nodes / ANT Landscape | Gerar o heightmap com erosão e falésia, grátis | grátis | SIM | embutido / extensão | — | ✅ | Recomendada (rota grátis) |
| Gaea 2 Indie | Erosão de alto nível | pago (teto de receita com fontes conflitantes) | Windows | quadspinner.com/Order | — | ⛔ pago | Só com OK, depois do piloto grátis |
| Gaea Community, World Machine Basic, World Creator Community | Edições gratuitas | **proibidas para uso comercial** | — | — | licença | ⛔ | Não recomendada |
| Copernicus DEM | Relevo real como base | grátis (confirmar licença) | — | opentopography.org | licença | ➕ | Experimental |
| Atlas Studio, Terrain Studio v2, Asset Brush (plugins) | Pintar terreno e espalhar objetos no Studio | preço não verificado / grátis | — | Creator Store | **código fechado com acesso total**: testar só numa cópia do place | ➕ | Experimental |
| F3X, Atmos, ScatterForge, Surface Studio | Sobrepostos ou fracos | — | — | — | — | ⛔ | Não recomendada |
| Iluminação nativa (Future, Atmosphere, ColorCorrection, Bloom, Clouds) | Clima do mundo | grátis | — | Studio | Future pesa no celular | ✅ | Essencial |
| Skybox de HDRI (Poly Haven) | Céu realista, 1024–2048 px por face | CC0 | — | já baixado | — | ✅ | Essencial |

### 3.7 Skills do Claude (as principais; a lista completa de redundâncias está na seção 5)
| Skill | Para quê | Licença | Estado |
| --- | --- | --- | --- |
| `scenario-blender-expert` (+ `-hard-surface`, `-sculpting`, `-retopology`, `-uv-baking`, `-texturing-shading`, `-geometry-nodes`, `-rigging`, `-animation`, `-hair`, `-lighting-rendering`, `-export`) | Protocolo do Blender 5.2, `bx_audit.py`, `bx_review.py` (perfil `roblox`). **Carregar primeiro** em todo trabalho de Blender | MIT | ✅ |
| `bx-environment-artist`, `bx-genre-soulslike`, `bx-fantasy-worlds`, `bx-set-dressing`, `bx-creature-artist`, `bx-character-artist`, `bx-prop-artist`, `bx-lod-pipeline`, `bx-collision-proxy`, `bx-qa-review` | Direção de arte e etapas específicas | MIT | ✅ |
| `scenario-roblox-expert` (+ `-environment`, `-assets`, `-animation`, `-vfx-audio`, `-performance`) | Roteador do Roblox | MIT | ✅ |
| `ash-roblox-*` (6) | Design de mundo, pipeline de asset, combate, sensação de jogo, desempenho, Studio | MIT | ✅ |
| `animate-roblox-characters` | Animação R15 autoral | MIT | 🔧 (teste no 5.2) |
| `roblox-dev-skill` | Roteador com 14 guias | MIT | 🔧 **quebrada** (C1) |
| `vfxskill` (adnvli) | VFX de Roblox com referências medidas de ~5.000 emissores | MIT; Node 18+ | ➕ na quarentena; Recomendada (decidir contra `roblox-vfx`) |
| skills `rbx-*` do MCP | Análise de cena, perfil de desempenho, simulador de dispositivo, importação | oficial | ✅ |

> **Seções 3.8 (VFX, poderes, dano, áudio) e 3.9 (narrativa, cutscene, voz)**: veja as seções 9 e 10, preenchidas com os agentes 5 e 6.

---

## 4. Ferramenta por etapa para um castelo ou ambiente autoral (pergunta 6)

| Etapa | Ferramenta principal | Apoio | Saída |
| --- | --- | --- | --- |
| Brief em números | — (planilha + `bx-genre-soulslike`) | `ash-roblox-world-level-design` | Tamanho em studs, distância de câmera, orçamento de tris e textura |
| Referência | `Drive-DARK\02_Arte_Conceitual\Ambientes` + 3 fotos reais (gótico, românico) | Krita AI Diffusion (experimental) | Silhueta descrita antes de modelar |
| Blockout | Blender + `scenario-blender-expert` | `bx-blender-modeler`; manequim R15 do arquivo-base | Massas na grade de 4/8/16 studs |
| Kit modular | Geometry Nodes + `bx-environment-artist` | Arch Generator | Parede, arco, coluna, contraforte, ameia, escada, piso, telhado, janela gótica |
| Peças únicas (portão, rosácea, gárgula) | Escultura (`scenario-blender-sculpting`) | Tripo (com OK) | Malha alta |
| Ruína e quebra | Cell Fracture | H-Style RBD Nodes | Variações destruídas |
| Natureza junto ao castelo | BagaPie (hera, dispersão) + Sapling (árvore morta) | Modular Tree | Vegetação contida |
| Retopologia | nativos + `scenario-blender-retopology` | AutoRemesher | ≤20k tris por malha |
| UV e trim sheet | Smart UV + Propgon UV Trim + Texel Kit | Packer-IO | Densidade igual em todo o kit |
| Bake | The Better Baker | bake do Cycles por bpy | Normal (OpenGL), AO |
| Material | Material Maker (repetível) + Ucupaint (pintura no modelo) | texturas CC0 como base | PNG 1024/512/256 |
| LOD e colisão | `bx-lod-pipeline` + `bx-collision-proxy` | Decimate | Malha de colisão simples |
| Gate de qualidade | `bx_audit.deliverable(objs, profile="roblox")` + `bx_review.py` | `bx-qa-review` | Folha de revisão aprovada |
| Export e envio | Preset "Roblox DARK - Modelo" → `tools\enviar-asset.ps1` (com OK) | `scenario-blender-export` | assetId no Grupo 563418151 |
| Montagem no Studio | MCP roblox-studio + terreno esculpido | Atlas / Asset Brush (experimental, numa cópia) | Cena com variação |
| Luz | Future + Atmosphere + ColorCorrection + Bloom + skybox de HDRI | `scenario-roblox-environment` | Clima do bioma |
| Desempenho | `rbx-scene-analysis`, `rbx-perf-profiling`, Device Simulator | `ash-roblox-performance-optimization` | Números dentro das metas |

---

## 5. Tarefa → skill

### 5.1 Qual usar (principal, apoio, redundante)
| Tarefa | Principal | Apoio | Redundante (não carregar) |
| --- | --- | --- | --- |
| Blockout | scenario-blender-expert | bx-blender-modeler, scenario-roblox-environment | scenario-blender-blockout (feito para prévia de vídeo), blender-3d-modeling, 3d-modeling, modeling |
| Kit modular / castelo | bx-environment-artist | bx-genre-soulslike, bx-fantasy-worlds, bx-set-dressing, scenario-blender-geometry-nodes | bx-historical-worlds, bx-biome-worlds, roblox-map |
| Escultura | scenario-blender-sculpting | bx-sculpting | — |
| Retopologia | scenario-blender-retopology | bx-retopology | — |
| UV e bake | scenario-blender-uv-baking | bx-uv-workflow, bx-texture-workflow | — |
| PBR | scenario-blender-texturing-shading | bx-materials, bx-realistic-style, bx-dark-gritty-mood | texturing, shader-techniques, bx-lookdev, roblox-texture-gen |
| LOD | bx-lod-pipeline | asset-optimization, scenario-roblox-assets | — |
| Colisão | bx-collision-proxy | scenario-blender-export | — |
| Rig | scenario-blender-rigging | bx-rigging, animate-roblox-characters | — |
| Animação | animate-roblox-characters + scenario-roblox-animation | scenario-blender-animation, bx-animation | roblox-animation (só conferência) |
| Luz | scenario-roblox-environment | scenario-blender-lighting-rendering | bx-lighting, bx-horror-style |
| VFX no Blender (flipbook) | scenario-blender-geometry-nodes | bx-vfx-fx | roblox-vfx (estilo anime) |
| Export | scenario-blender-export | scenario-roblox-assets, ash-roblox-asset-pipeline | — |
| Criatura / personagem | bx-creature-artist, bx-character-artist | scenario-blender-hair | — |
| Armas e armaduras | scenario-blender-hard-surface | bx-prop-artist | bx-hard-surface |

### 5.2 Candidatas a desligar no DARK (19; continuam na biblioteca)
`3d-modeling`, `modeling`, `texturing`, `shader-techniques`, `blender-3d-modeling`, `blender-automation`, `game-developer` (Unity/Unreal), `fw-roblox-engineer` (sem licença; duplica `scenario-roblox-expert`), `roblox-3d-model` (serviços externos), `roblox-map` (mundo por código, contra a regra 9), `roblox-vfx` (estilo anime; se o `vfxskill` entrar), `scenario-blender-blockout`, `bx-hard-surface`, `bx-lookdev`, `bx-lighting`, `bx-historical-worlds`, `bx-biome-worlds`, `bx-cosmic-eldritch-horror`, `bx-horror-style`.
Também: os 5 agentes `roblox-asset-*` só funcionam com o orquestrador da SyphoDev, que não está instalado. `bx-blender-director` compete com `scenario-blender-expert` como roteador: manter só como consulta.
**Aplicado em 30/11/2026 (C4):** as 18 primeiras saíram do projeto e continuam na biblioteca. A `roblox-vfx` ficou até a decisão sobre o `vfxskill` (seção 9.1). Os 5 agentes `roblox-asset-*` continuam no projeto (tirar não fazia parte de C1–C5).

---

## 6. Pipeline padrão de cada asset (14 etapas)

| # | Etapa | Como no DARK | Ferramenta |
| --- | --- | --- | --- |
| 1 | Brief visual | Uso no jogo, bioma, escala em studs (1 m = 1 stud), distância de câmera, interação, orçamento (≤20k tris por malha; textura 1024 herói, 512 médio, 256 pequeno) | planilha, `bx-genre-soulslike` |
| 2 | Referência e conceito | Arte de `Ambientes`/Redesign; herói com 4 vistas | Drive-DARK, Krita AI (opcional) |
| 3 | Blockout | Silhueta e leitura a distância; teste com o manequim R15 | Blender, `scenario-blender-expert` |
| 4 | Modelagem | Manual + Geometry Nodes; detalhe só onde a câmera vê | GN, Arch Generator, BagaPie, escultura |
| 5 | Retopologia e otimização | Preservar silhueta; tris por MeshPart | nativos, AutoRemesher |
| 6 | UV | Sem sobreposição indesejada; densidade igual; trim sheet ou atlas | Smart UV, Propgon, Texel Kit |
| 7 | Bake | Normal (OpenGL), AO multiplicado na cor | The Better Baker |
| 8 | Material PBR | Cor, normal, rugosidade, metálico; emissivo só por máscara | Material Maker, Ucupaint |
| 9 | Variações | Dano, desgaste, sujeira, musgo/neve, assimetria, sem duplicar tudo | Ucupaint, Cell Fracture |
| 10 | Colisão e LOD | `CollisionFidelity` Box/Hull; colisor simples; streaming | `bx-collision-proxy`, `bx-lod-pipeline` |
| 11 | Exportação | Preset "Roblox DARK - Modelo" (frente = −Y). **Nunca um segundo padrão de escala** | `scenario-blender-export` |
| 12 | Importação no Studio | `enviar-asset.ps1` (com OK) → MeshPart + SurfaceAppearance; conferir tamanho, normal, colisão, pivô e aparência sob a luz real | MCP roblox-studio |
| 13 | Revisão | `bx_audit` + `bx_review` no Blender **e** screenshot no Studio em vários ângulos e distâncias | `bx-qa-review`, `screen_capture` |
| 14 | Registro | Original, arquivo de trabalho, texturas, export, licença/proveniência, versão, assetId e notas | planilha mestre + `LICENCAS.txt` na pasta do asset |

**Pasta padrão de cada asset** (em `Drive-DARK\03_Modelos_3D\<Área>\<ID>_<Nome>\`):
`01_referencias\` · `02_blend\` · `03_texturas\` · `04_export\` · `05_revisao\` · `LICENCAS.txt`.

**Padrão de qualidade:**
- Realista e detalhado, mas legível em combate. Partícula nunca esconde inimigo, telegraph ou caminho.
- Trim sheet, normal map ou decal no lugar de geometria quando resolverem.
- Landmark = peça única de alta qualidade. Massa do cenário = peça modular reutilizada, com variação para não se notar a repetição.
- **Metas:** <1.000 draw calls, <1 M triângulos visíveis, partículas ≤100/s no celular.
- **Teste:** Device Simulator em qualidade baixa, com vários jogadores, inimigos e efeitos ao mesmo tempo.

---

## 7. Backlog de conteúdo (por categoria e bioma)

Ordem dentro de cada bioma: **kit base → landmark → arena → dressing**. Tudo passa pelo piloto antes de escalar.

| Bioma | Kit de arquitetura | Ambiente | Landmark / arena | Materiais originais |
| --- | --- | --- | --- | --- |
| **Reino Cinzento** (lançamento) | Fundação, piso, degrau, escadaria; parede reta, curva e quebrada; quina, contraforte, pilastra, coluna, capitel; arco gótico, porta, janela, vitral original; arcada, abóbada, cúpula; ameia, parapeito, telhado, torre, pináculo, passarela; portão monumental, grade, corrente, ponte; variações intacta, velha, queimada, rachada e destruída | Estrada antiga, vilarejo abandonado, cemitério, claustro, cripta, altar; raízes, árvores mortas, fungos; cinzas, poeira, névoa, feixes de luz | **Castelo principal** (silhueta legível de longe, torres de alturas diferentes, entrada monumental, pátios, áreas destruídas); arenas de chefe; Âncora | Pedra antiga com variação de cor, umidade, musgo, quina gasta, fuligem |
| **Terras Congeladas** (lançamento) | O mesmo kit com neve acumulada por declive e gelo nas quinas; fortaleza e ruínas cobertas | Montanha, vale, geleira, falésia, caverna, lago congelado; árvores mortas, estalactites, detritos de gelo; neve soprada, névoa fria | Fortaleza congelada; arena de gelo | Gelo translúcido, gelo rachado, neve, rocha exposta |
| **Masmorras e interiores** (os dois biomas) | Corredor, sala de armadilha, câmara, porta secreta, passagem estreita, elevador, sala de tesouro, cripta | — | Arenas validadas primeiro para navegação e combate | Reaproveitar os materiais do bioma |
| **Heróis** (transversal) | Armas por classe, escudos, armaduras em peças, capacetes, mantos | — | Chefes, minichefes, Âncora, Elo, relíquias, portais | Metal, couro, tecido |

---

## 8. Animação de combate R15 autoral (pergunta 7)

**Pipeline de um golpe autoral:**
1. **Ficha do golpe:** arma, peso, duração (leve ~0,6 s, pesado ~1,0–1,5 s), custo de stamina, janela de punição.
2. **Referência:** clip genérico triado (abaixo) ou vídeo de esgrima histórica. Só referência de tempo, nunca cópia.
3. **Blender 5.2** com o rig R15 autêntico da `animate-roblox-characters`, em 4 fases: antecipação → **frame de impacto** → continuação → recuperação.
4. **Polimento** no Graph Editor: arcos, peso, pés plantados.
5. **Marcadores de evento** (`Hit`, `Som`, `VFX`) no frame de impacto.
6. **Export** `.rbxanim` → publicação no Grupo (com OK) → ajuste fino e eventos no Animation Editor.
7. **Validação** no Studio, com o personagem real e a câmera do jogo.

Cascadeur (Indie, pago) só entra se o Blender não der peso suficiente aos golpes pesados de chefe.

**Monstros e chefes:** Tripo → retopologia leve → Rigify ou CloudRig → animação no Blender → FBX com Motor6D/AnimationConstraint. Começar com **um** chefe piloto.

**Triagem das animações genéricas (por pacote; clip a clip ainda falta):**
| Pacote | Categoria (brief) | Uso |
| --- | --- | --- |
| Quaternius UAL 1 e 2 (CC0) | Aproveitável provisoriamente | Locomoção neutra de protótipo e de NPC secundário |
| Mixamo: espada, machado, esquiva | Boa base para adaptação | Tempo e pose de referência; retarget para R15 |
| Mixamo: Pro Espada e Escudo, Espada Grande, Feitiços | Aproveitável após polimento / referência | Só o que passar no checklist |
| Mixamo: Criaturas, Zumbis | Boa base para adaptação | Retarget para rigs orgânicos |
| Motifect Combat (Fab) | **Pendente de licença** | Não usar até confirmar a licença do Fab |
| Qualquer clip reprovado | Não adequada para o combate final | **Manter arquivado**, nunca apagar |

**Checklist por clip (0–2 pontos cada):** antecipação; frame de impacto legível; contato e pés plantados; recuperação e janela de punição; sem pé deslizando; encaixe no R15; loop limpo; duração compatível com a stamina; licença.

---

## 9. VFX, poderes, dano e áudio (agente 5)

> Detalhes, receitas dos 16 efeitos, ficha de poder com 2 exemplos, curvas de som e fontes: `C:\Users\Kanex\DARK-brutos\pesquisa-ferramentas-29-11\agente-5-vfx-poderes-audio.md`. Números marcados como "proposta" são do agente 5 e precisam ser medidos no piloto. Nada foi instalado, baixado nem gerado.

### 9.1 Ferramentas de VFX
| Ferramenta | Função | Custo / licença | Estado | Classe |
| --- | --- | --- | --- | --- |
| `ParticleEmitter` com flipbook 4×4/8×8, `Trail`, `Beam`, `PointLight` curto | Base de todo efeito | nativo | ✅ | Essencial |
| Malha de efeito do Blender (meia-lua, anel, onda, véu) + `TweenService` | Golpe com forma; uma malha serve para muitos poderes | grátis | ✅ (falta fazer as malhas) | Essencial |
| Biblioteca local CC0 (Unity Labs Flipbooks, Kenney Particle e Smoke, RPicster, Screaming Brain) | Texturas do lançamento | CC0 | ✅ `Drive-DARK\08_VFX\_Biblioteca` | Essencial |
| `tools\montar-flipbook.py` (a escrever) | Montar folhas 4×4/8×8 em 1024 px, converter TGA/EXR, remontar as folhas 5×5 e 16×4 | grátis (Python + Pillow; Pillow instalado: não verificado) | ➕ | Essencial |
| Blender 5.2 (EEVEE + simulation zone) | Folhas próprias: cinza, brasa, névoa do Vazio, gelo | grátis | ✅ (Mantaflow na 5.2: não verificado) | Essencial |
| Effekseer 1.80.8 | Efeito mágico estilizado (runas, anéis), exporta a folha pronta | grátis, MIT | ➕ | Recomendada |
| Material Maker / Screaming Brain | Ruído sem emenda que rola no `Trail` e no `Beam` | grátis, MIT / CC0 | ➕ / ✅ | Recomendada |
| `vfxskill` (adnvli, na quarentena) | Método medido para VFX sério: ~5 cores, camadas pretas, orçamento, captura quadro a quadro | grátis, MIT. **Nunca rodar `upload.mjs`** | ➕ (testada em 30/11: boa para cinza, brasa e poeira; a fumaça saiu com cara de anime) | Recomendada. Instalar e tirar a `roblox-vfx` é decisão do Kainã (PLANO 7.1) |
| `roblox-vfx` (SyphoDev) | Estilo anime por padrão, contexto caro. Ocupa 1,3 MB; os ~250 MB são uma preparação que nunca foi feita aqui | licença própria "free" | 🔧 fica no DARK até a decisão sobre o `vfxskill` | Redundante |
| Layout `Custom` de flipbook (1–64 por eixo) | Usar as folhas 16×4 e 20×4 sem remontar | nativo, **beta** desde 13/10/2025 | ➕ (beta) | Experimental |
| `ParticleEmitter2D` | Só interface (tela de morte) | nativo, beta, ainda não publica | ⛔ por agora | Não agora |
| EmberGen (JangaFX) | Fumaça e fogo volumétricos | Instalado; teste grátis ativo até ≈29/12/2026, sem uso comercial. A licença paga (US$ 300 no 1º ano, depois US$ 180/ano) fica só como alternativa futura: **nada de compra** (30/11) | 🔧 só para avaliar, no P3 | O que sair do teste não vai para o jogo publicado |
| Skills do MCP do Studio (`rbx-perf-profiling`, `rbx-device-simulator-lua`, `rbx-network-simulator`, `rbx-scene-analysis`) | Medir o custo do efeito, celular simulado, atraso de rede | grátis | ✅ | Essencial |

**O que já serve sem trabalho (medido no disco):**
- Cloud01–04 e WispySmoke01–03b (8×8, 1024 px, com transparência) entram direto em `Grid8x8`. Só falta converter de TGA para PNG.
- FireBall01–04 são 8×8 sem transparência e entram com `LightEmission = 1`.
- Explosion (5×5), Flame, SmallFlame e DiscSmoke (16×4) e CandleSmoke (20×4) precisam ser **remontadas**.

### 9.2 Pipeline de VFX (8 passos)
1. **Ficha do poder** (9.4): camadas, ~5 cores, aviso e orçamento.
2. **Textura:** biblioteca CC0 → Blender → Effekseer → Material Maker, nesta ordem. EmberGen só com OK. A textura é **em tons de cinza** e a cor vem da propriedade `Color` do emissor.
3. **Montar a folha** com `montar-flipbook.py` (1024 px, PNG). Fumaça com transparência; fogo e faísca com fundo preto e `LightEmission = 1`.
4. **Conferir:** o tamanho é múltiplo exato do grid; senão o Roblox marca `FlipbookIncompatible`.
5. **Enviar para o Grupo** com `enviar-asset.ps1`, **com OK** e dizendo antes quantos envios serão.
6. **Definir o efeito em `src/`** como tabela de dados `--!strict`. Isso é efeito, não cenário, então não fere a regra 9.
7. **Disparar:**
   - pelo **marcador da animação** (`GetMarkerReachedSignal("Impacto")`), nunca por timer;
   - o acerto vem do servidor por um evento **não confiável** do Blink;
   - **o dano nunca espera o VFX.**
8. **Medir:** MicroProfiler, celular simulado, 3 níveis de gráfico e captura em 4–6 momentos do efeito.

### 9.3 Orçamento de VFX (proposta; medir no P2)
| Tipo | Emissores | Partículas vivas (PC / celular) | Luzes | Duração |
| --- | --- | --- | --- | --- |
| Golpe comum, passo, poeira | até 4 | 40 / 20 | 0 | até 0,6 s |
| Bloqueio e aparo | até 5 | 50 / 25 | 1 pulso de 0,15 s (só no aparo) | até 0,5 s |
| Arte de arma ou feitiço | até 10 | 150 / 70 | 1 | até 1,5 s |
| Golpe grande de chefe | até 16 | 300 / 120 | 1 ou 2 | até 2 s |
| Aura contínua (buff, Âncora) | até 3 | `Rate` total de 40/s (15/s no celular) | 0 ou 1 fixa | contínua |

**Nível de detalhe:**
- O nível vem do `SavedQualityLevel` (no "Automático", tratar como médio).
- Por distância:
  - até 40 studs, tudo;
  - de 40 a 120, metade;
  - acima de 120, só a forma principal.
- O efeito de outro jogador do co-op fica sempre um nível abaixo.
- **O aviso de ataque nunca é cortado**, em nenhum nível (regra "todo ataque tem aviso" do GDD).
- O guia oficial fala em até 400 partículas/s (100/s no celular), e o cliente desliga flipbooks quando falta memória.

**Efeitos com receita pronta no relatório (16):**
- **combate:** rastro de arma, faísca de bloqueio, aparo (diferente do bloqueio), poeira de rolamento, quebra de postura, morte em cinzas, crítico;
- **mundo:** véu do chefe e aura da Âncora;
- **frascos:** cura e mana;
- **buffs:** fogo, gelo, sagrado, sombra e raio.

**Regras de cor:** "energia saturada, matéria desaturada", camadas pretas em 7–35% dos emissores, branco só em formas finas, o fogo termina em preto e nunca há tela branca de anime.

### 9.4 Ficha de design de poder (pergunta 8)
- **Modelo:** 21 campos, com os tempos em quadros a 60 q/s:
  - preparação, ativo e recuperação;
  - custo de stamina e de mana;
  - alcance e forma do acerto;
  - aviso;
  - camadas de VFX e de som;
  - resposta do alvo;
  - nível de detalhe.
- **Regra fixa:** o aviso nunca some.
- **Exemplo físico, "Golpe Descendente de Cinzas" (Cavaleiro):**
  - preparação de 32 quadros, ativo de 5, recuperação de 45;
  - stamina 30 + mana 10;
  - onda de cinza de 4 studs de raio;
  - não dá para aparar; a saída é rolar para o lado.
- **Exemplo mágico, "Coluna de Brasa" (Feiticeiro):**
  - círculo de aviso no chão por 0,6 s, visível para todos;
  - coluna de fogo que acumula Queimadura;
  - chão em brasa por 2 s.
- **Sincronia:** animação, VFX, som, hitstop (50–150 ms) e tremor de câmera (0,3–0,8 s) disparam pelos mesmos marcadores (`Aviso`, `RastroLiga`, `Impacto`, `RastroDesliga`, `Fim`).

### 9.5 Ferimentos, sangue e icor dentro da Moderada (pergunta 9)
**O que a Roblox diz (conferido em 29/11/2026):**
- A **Moderada** permite "moderate violence, light realistic blood".
- A **Restricted** permite "strong violence, heavy realistic blood", só para 18+ com idade verificada, e "you can't change the maturity".
- Personagem que some ou vira fumaça ao morrer conta como violência **não realista**.
- Gore extremo realista é proibido em qualquer nível.
- A página de diretrizes ainda usa os rótulos antigos (13+/17). Siga sempre a mais restritiva.

**Regra do DARK:** estilizado, sem ferida e sem desmembramento; a morte desfaz o corpo em cinza.

| Família | No golpe | Na morte |
| --- | --- | --- |
| Humanos em bloco | Pó vinho-escuro que some em 0,4 s | Desfaz em cinza |
| Mortos-vivos | Osso e pó | Vira pó |
| Feras | Pelo e pó escuro | Fumaça escura |
| Insetos e aberrações | Icor âmbar ou verde | O icor vira vapor |
| Espectrais | Névoa e luz | Implode em luz |
| Corrompidos | Piche preto | Derrete e vira fumaça |

- **Código:** tudo numa única tabela, `src/shared/Dados/DanoVisual.luau`.
- **+18:** é só uma segunda tabela, ativada depois do OK do Kainã e do questionário refeito.
- ⚠️ **Risco:** os "Rios de Sangue" do GDD. A sugestão é dar cara de seiva ou cera brilhante e declarar isso no questionário.

### 9.6 SFX e Foley (pergunta 10)
- **Camadas de um impacto:**
  - antecipação (o aviso);
  - transiente de 0–30 ms (casa com o hitstop);
  - corpo de 30–250 ms;
  - cauda de 250 ms a 1,5 s;
  - voz.
- **Tabelas no relatório:** arma × armadura (com os arquivos Kenney e Leohpaz que já temos) e passos por `FloorMaterial` + camada de armadura.
- **Sons que faltam:** passos em lama, gelo, areia, metal e chão de cinza.

| Ferramenta | Uso | Custo / licença | Estado | Classe |
| --- | --- | --- | --- | --- |
| Audacity 4.0.2 | Cortar, normalizar, 48 kHz, variações (não usar a nuvem audio.com) | grátis | ✅ instalado | Essencial |
| ffmpeg | Conversão em lote | grátis | ✅ | Essencial |
| Ocenaudio 3.20.4+ | Editor rápido e espectro (**nunca a 3.20.3**) | grátis | ➕ | Alternativa |
| Reaper | Montar camadas em várias trilhas | 60 dias grátis, depois **US$ 60** | ⛔ por agora | Só com OK |
| Biblioteca de áudio do Roblox + skill `roblox-sfx` | Primeira escolha: zero envio e zero cota; a skill prova que o som toca | grátis (só dentro do Roblox) | ✅ | Essencial |
| Kenney + Leohpaz | Protótipo do piloto | CC0 / grátis (Leohpaz: manter privado) | ✅ | Essencial |
| Sonniss GDC 2026 | Camadas profissionais (criatura, arma, magia) | Licença Sonniss 2.0: comercial, sem crédito; proíbe redistribuir e treinar IA | ⚠️ **não está mais no PC** (seção 1) | Recomendada |
| Freesound (só CC0 e CC BY) | Um som que faltar | grátis; **nunca NC** | ➕ | Apoio |
| BBC Sound Effects | — | uso comercial só pago | ⛔ | Não recomendada |
| ElevenLabs SFX (skill `sound-effects` da biblioteca) | Som que não existe em biblioteca (voz do Vazio, assinatura de chefe) | Free não é comercial; Starter US$ 6/mês; proíbe distribuir o som solto; a instalação sugere `npm -g` ou `curl \| sh` (proibidos) | ⛔ por agora | Só com OK, depois do piloto |
| Higgsfield (SFX, Suno, voz) | Idem | não reclama a saída, mas **treina com o que você gera** | ⛔ por agora | Só com OK |

### 9.7 Música adaptativa e áudio no mundo
**Como montar:**
- Usar a API nova: os stems são `AudioPlayer` iniciados juntos com `Play(SoundService:GetMixerTime() + 0.1)`.
- Um `AudioFader` por stem, ligados num fader "Música". `TweenService` faz os fades, e as trocas caem no compasso.
- Um `AudioCompressor` com sidechain abaixa a música sob golpes e falas.
- O servidor só marca atributos (`EmCombate`, `Fase` do chefe).
- `Sound` e `SoundGroup` são "discouraged" pela doc e ficam só para protótipo.

**De onde vem a música:**
- biblioteca do Roblox + Scott Buckley (CC BY, dar crédito) no protótipo;
- ~~compositor contratado~~: **fora, por decisão de 30/11** (nada de contratar nem comprar). Os temas de chefe, da Âncora e do menu vêm da biblioteca do Roblox, de música com licença aberta ou de composição própria com programas grátis, sempre em stems;
- IA só como rascunho:
  - Suno Free não é comercial, e assinar depois não dá direito ao que foi feito antes. O Pro custa US$ 10/mês.
  - Udio: não recomendado.

**Áudio espacial:**
- `AudioEmitter:SetDistanceAttenuation` aceita até 400 pontos, e o relatório traz curvas por tipo de som.
- `AngleAttenuation` serve para o rugido direcional do chefe.
- **Acoustic Simulation** (22/09/2026, só na API nova): eco e oclusão automáticos. Pode baixar a precisão ou desligar para manter o fps; `AudioReverb` por zona é o plano B.

**Celular:** cerca de 24 sons ao mesmo tempo, 2 stems no gráfico baixo, mono no 3D e 48 kHz.

**Envio de áudio:**
- Até 7 min, 20 MB e 48 kHz, sem custo.
- Não há versão nova: cada correção vira um ID novo, por isso o manifesto de IDs (seção 10.5).
- Cota em conflito: 2.000/100 contra 100/10 por 30 dias. A trilha completa deve precisar de 80–100 envios.

### 9.8 Pilotos P2 e P3 (só plano, custo zero)
**P2, "Golpe Descendente de Cinzas" no DARK [DEV]:**
- **Animação:** R15 de 82 quadros, com os marcadores `Aviso` (10), `RastroLiga` (28), `Impacto` (33), `RastroDesliga` (38) e `Fim` (82).
- **Envios ao Grupo, com OK:**
  - 4 imagens CC0 (WispySmoke02 e Kenney spark, trace e dirt);
  - até 6 sons Kenney/Leohpaz tratados no Audacity;
  - 1 animação.
- **Código** (Rojo, `--!strict`):
  - `src/shared/VFX/Definicoes/`;
  - `src/shared/Dados/DanoVisual.luau`;
  - `src/client/VFX/init.luau` (`VFX.play` com nível de detalhe);
  - `src/client/Audio/Sfx.luau`;
  - `src/shared/Net/combate.blink` (evento não confiável `EfeitoCombate`);
  - `src/server/Combate/`.
- **Testes:** MicroProfiler, celular simulado, 200 ms de atraso, 2 clientes e 3 níveis de gráfico.
- **Aprovado quando:**
  - o aviso fica legível por pelo menos 0,5 s;
  - o VFX não esconde o aviso;
  - som e imagem caem no mesmo quadro;
  - o golpe usa até 5 emissores + 1 Trail e até 60 partículas.

**P3, logo depois: "Coluna de Brasa"** (poder mágico completo, com a ficha da seção 9.4).

---

## 10. Narrativa, cutscenes e voz pt-BR (agente 6)

> Detalhes, modelos prontos (bíblia, arco, Fountain, ink, ficha de voz, contrato) e fontes oficiais: `C:\Users\Kanex\DARK-brutos\pesquisa-ferramentas-29-11\agente-6-narrativa-cutscenes-voz.md`. Datas e números de serviços externos foram tirados das páginas oficiais pelo agente 6 e **não foram testados**.

### 10.1 Situação hoje
- **Não existe nada de narrativa:** sem bíblia, roteiro, fala, storyboard, voz nem código de cutscene.
  - `tools/exportar-camera.py`, planejado em 28/11, ainda não foi criado.
  - `01_Design_e_História` tem só uma pasta vazia.
- **A planilha usa nomes de antes do Redesign** (Cavaleiro Caído, Velho Sábio Cego…). "O Vazio Coroado" e "fragmento da coroa" só aparecem na planilha, nunca no GDD, e ficam **a confirmar**.
- **Bloqueio principal:** nenhum dos 94 personagens do Redesign tem papel ou dimensão definidos. Sem isso, não há bíblia de chefes nem de NPCs.

### 10.2 Como a história se conecta entre dimensões sem contradizer o GDD (pergunta 12)
1. **Bíblia no Obsidian:** `Drive-DARK\01_Design_e_História\Bíblia\`, uma nota por entidade.
   - `00 Cânone.md` guarda só fatos aprovados, com data e fonte (GDD, Pilar ou conversa com o Kainã).
   - Cada fato leva a etiqueta `#cânone`, `#proposta` ou `#descartado`. **Nada vira cânone sem o Kainã.**
2. **História em pedaços, por 4 canais** (GDD, seção 4):
   - **ambiente:** "o que aconteceu aqui?" sem texto;
   - **descrição de item:** um fato por item;
   - **NPCs enigmáticos:** cada um tem o que sabe, o que esconde e o que nunca diz;
   - **quests opcionais:** registradas no diário, que guarda o que o jogador viu e não a explicação.
3. **Um arco por dimensão,** sempre no mesmo modelo: conflito, mistério, pistas, NPCs, chefes e ligações.
   - Cutscenes de cada dimensão:
     - 3 cenas-chave curtas: estabelecimento (20–45 s), revelação (20–40 s) e conclusão (15–30 s);
     - 1 entrada de 5–15 s por chefe principal (ideal 8–10 s);
     - microcenas de até 5 s **sem tirar o controle**.
   - A abertura do jogo é extra, só no Reino Cinzento.
4. **Continuidade:** a tabela "Fatos que cruzam dimensões" da bíblia é conferida antes de escrever qualquer cena. O mapa de relações sai do grafo do Obsidian.
5. **Tom:** pt-BR sóbrio, sem "vós" caricato e sem anglicismo nas falas. O glossário só com o cânone e a pronúncia: Âncora, Elo, Vazio, Nova Jornada, Lua Vermelha.

### 10.3 Ferramentas de roteiro e cutscene
| Ferramenta | Função | Custo / licença | Estado | Classe |
| --- | --- | --- | --- | --- |
| Obsidian | Bíblia e mapa de relações | grátis | ✅ já instalado | Essencial |
| Fountain (formato de texto) | Roteiro de cutscene com IDs de fala (`RC_CUT02_F001`) e notas de câmera | aberto | ➕ (só formato) | Essencial |
| ink / Inky | Diálogo com ramos e prévia jogável | grátis, MIT (github.com/inkle/ink) | ➕ | Recomendada |
| Tabelas Luau tipadas (`src/shared/Dialogos`) + conversor Lune | Diálogo dentro do jogo | grátis | ➕ | Essencial (quando houver código de diálogo) |
| tinta (ink em Lua) | Rodar ink direto no jogo | grátis, MIT | ➕ | Experimental (adaptar para Luau) |
| Yarn Spinner, Twine, Trelby, WriterSolo | Alternativas de escrita | grátis | ➕ | Não agora |
| Highland Pro | Roteiro | pago, só macOS | ⛔ | Não recomendada |
| Grease Pencil do Blender (`scenario-blender-grease-pencil`, na biblioteca) | Storyboard sobre a cena | grátis | 🔧 na biblioteca, não instalada | Recomendada |
| VSE do Blender | Animatic com voz e música temporárias | grátis | ✅ | Essencial |
| Câmera do Blender → `tools/exportar-camera.py` → player próprio | Cutscene dentro do motor (decidido em 28/11) | grátis | ➕ (a criar) | Essencial |
| `RequestStreamAroundAsync` + `ModelStreamingMode` PersistentPerPlayer | Carregar o local antes de a cena começar | nativo | ✅ | Essencial |
| Animation Editor | Animar atores da cena (não anima câmera) | grátis | ✅ | Essencial |
| Moon Animator 2, Shotline | Editor de cena | pagos | ⛔ | Só com OK |
| Cutscenify e outros plugins da comunidade | Editor de cena | Cutscenify é CC BY-NC-ND (segundo relato); os outros não declaram licença | ⛔ | Não recomendada |
| VideoFrame (vídeo pré-gravado) | Cena em vídeo | **2.000 Robux por envio**, ID verificada, beta | ⛔ | Só trailer fora do Roblox |
| `writing-fragments` (biblioteca) | Tirar a lore da cabeça do Kainã com perguntas | grátis | 🔧 na biblioteca | Experimental |

**Fluxo de uma cutscene (10 passos):** história aprovada → roteiro `.fountain` → storyboard (4–8 quadros) → **animatic com voz temporária: aprovação do Kainã aqui, antes de animar** → câmera e blocking no Blender em escala → animação com marcadores de som e VFX → export para `src/shared/Cutscenes/<ID>.luau` → voz, música e SFX → integração (player no cliente, servidor decide) → teste com 4 clientes, simulador de rede e celular.
Pasta: `Drive-DARK\09_Cutscenes\<ID>\` (criar quando o primeiro piloto começar).

### 10.4 Co-op de até 4 jogadores
- **Início:** o servidor decide e começa em `GetServerTimeNow() + 1,5`, depois de pré-carregar o local.
- **Quando nunca toca:** em combate, e de novo depois de o jogador morrer e voltar ao Elo.
- **Pular:** cada um pula segurando 1 s. O controle volta para **todos juntos**, com tempo-limite de segurança.
- **Durante a cena:** todos ficam invulneráveis e o chefe fica parado.
- **Quem chega atrasado** não vê a cena e nasce no ponto certo.
- **Contra controle preso:** uma única função `Restaurar()` com watchdog evita câmera ou controles travados.
- **Saves:** a flag de cena vista fica no ProfileStore, e nada é salvo no meio da luta.
- **Teleporte:** o grupo leva a cena junto no `TeleportData`.

### 10.5 Voz em pt-BR: caminho misto
| Fase | Voz | Por quê |
| --- | --- | --- |
| Agora até o protótipo | **TTS nativo do Roblox (`AudioTextToSpeech`)**, vozes pt **1001** (masculina) e **1002** (feminina), sempre com legenda | Uso básico grátis e sem envio de arquivo |
| Animatic | **Piper** (voz pt_BR "faber", CC0) e **Chatterbox Multilingual** (MIT, com marca d'água invisível), gerados no PC | Tempo e ritmo reais, sem custo |
| Lançamento | **Decidido em 30/11: sem atores e sem serviço pago.** Voz sintética grátis e local: Piper ou Chatterbox, testados em 30/11 (PLANO 8.2), e a escolha é do Kainã. Ninguém tem a voz clonada sem autorização | Custo zero, dentro das regras do Kainã |
| Monstros e chefes orgânicos | Grunhidos e efeitos com sound design (seção 9) | Não precisam de fala |

**Limites do TTS do Roblox:**
- Roda só no cliente e aceita 300 caracteres por pedido.
- Até 1 + 6 × jogadores pedidos por minuto (25 com 4 jogadores).
- Não tem SSML e erra nomes próprios.
- **O sotaque (Brasil ou Portugal) não foi verificado.**

**Não usar:**
- F5-TTS (pesos não comerciais) e XTTS-v2 (licença não comercial; a Coqui fechou).
- **ElevenLabs Free:** não tem licença comercial. A licença começa no Starter (US$ 6/mês), e o WAV só vem no Pro.

**Outros serviços:**
- **Azure** (voz Francisca, SSML com fonemas): alternativa paga. Os termos do plano grátis não foram verificados.
- **Higgsfield:** você é dono das saídas, mas o plano grátis põe marca d'água e o serviço pode treinar IA com o seu conteúdo. A qualidade em pt-BR não foi verificada.

**Ator brasileiro:**
- Custo: cerca de R$ 500–1.000 por hora de gravação (estimativa de mercado).
- ⚠️ **A Lei 6.533/78, art. 13, proíbe a "cessão"** de direitos de artistas profissionais. O contrato tem de ser de **licença ou autorização de uso com remuneração**.
- O relatório traz 10 cláusulas-modelo:
  - proibir clonagem por IA sem novo contrato;
  - exigir nova autorização se o jogo virar +18;
  - entregar em WAV 48 kHz/24 bits.
- **Um advogado precisa revisar.**

**Nunca:** clonar a voz de pessoa real sem consentimento por escrito, nem imitar dublador ou personagem famoso.

**Áudio no Roblox:**
- Não aceita versão nova: cada correção vira um ID novo. Por isso, um manifesto de assetIds em `src/shared/Cutscenes/Audio.luau`.
- A cota de envio diverge: a página de áudio diz 2.000/100 por 30 dias, a da Open Cloud diz 100/10. **Não verificado qual vale.**
- Moderação: cada áudio fica privado até passar.

### 10.6 Acessibilidade e localização
- **Legenda pt-BR ligada por padrão:** até 2 linhas de 42 caracteres, no mínimo 1,2 s na tela e cerca de 15 caracteres por segundo.
- **Opções:** pular segurando o botão e reduzir o tremor de câmera.
- **Idiomas:** pt-BR é a base e o inglês vem depois, pela tabela de localização. Não foi verificado se a tradução automática aceita português como idioma-fonte.
- **Textos de item:** nome até 32 caracteres, descrição curta até 90, lore até 300, item de chefe até 400 (conferido por teste Jest).

### 10.7 Esforço estimado (só referência)
Entrada de chefe: 11–21 h. Cena-chave: 20–40 h. A ferramenta de cutscene custa 30–50 h, uma vez só. Por dimensão: ~150 h. Lançamento (2 dimensões): ~300 h.

### 10.8 Piloto P4: "RC_CUT02, Chegada ao Reino Cinzento" (só plano)
- **O que é:** cena dentro do motor, 20–25 s, para até 4 jogadores, com voz temporária pt-BR e legenda. Prova a ferramenta inteira: câmera do Blender → Luau → player sincronizado → voz → legenda → pular → devolver o controle.
- **Por que esta cena:** não depende de chefe nem de criatura, que ainda não existem, e usa a **Âncora**, que já é cânone.
- **Roteiro e storyboard:**
  - Roteiro: 1–2 falas de narrador, com até 120 caracteres no total (provisórias).
  - Storyboard em 4 planos:
    1. geral com cinza caindo, 5 s;
    2. o grupo saindo do portal, 5 s;
    3. close na Âncora com as runas acendendo pelo marcador `corrente_acende`, 6 s;
    4. volta para a câmera de jogo, com transição de 1 s.
- **Câmera e atores:**
  - A câmera é feita no Blender 5.2, com o terreno do local em escala e lentes de 24/35/50 mm.
  - Os atores são os personagens dos jogadores em pose de espera. **Nenhum modelo novo.**
- **Áudio:**
  - Ambiente com vento, cinza e brasa, trilha de drone grave e o som da corrente e das runas (seção 9).
  - Voz pelo TTS do Roblox (1001/1002) no grupo de mixagem "Voz". A música abaixa durante a fala.
  - 2 falas × 4 clientes = 8 pedidos, dentro do limite de 25 por minuto.
- **Testes:**
  - Studio com 4 clientes.
  - Rede simulada a 200 ms com 2% de perda.
  - Casos extremos: 1 cliente entrando no meio, 1 pulando no 1º segundo e 1 caindo durante a cena.
  - Celular pequeno.
- **Pronto quando:**
  - os 4 clientes ouvem a fala com menos de 0,2 s de diferença;
  - nenhum controle fica preso em 20 repetições;
  - quem pula espera os outros;
  - quem chega atrasado não vê a cena;
  - a legenda é legível no celular.
- **Esforço:** a ferramenta leva 30–50 h (vale para todas as cenas) e a cena, 6–10 h.
- **Custo:** zero.
- **Arquivos que nasceriam:**
  - `tools/exportar-camera.py`;
  - `src/shared/Cutscenes/Tipos.luau` e `RC_CUT02.luau`;
  - `src/client/Cutscenes/Player.luau` e `Legendas.luau`;
  - `src/server/Cutscenes/Diretor.luau`;
  - a definição Blink em `src/shared/Net`.
- **Teste de voz junto com o piloto:** a mesma fala gerada no TTS do Roblox, no Piper e no Chatterbox. O Kainã escolhe de ouvido, e assim se verifica o sotaque das vozes 1001/1002.

---

## 11. Personagens do Tripo até o Roblox, sem gastar crédito à toa (pergunta 13)

1. **Listar antes de gerar.** Com OK do dono, abrir tripo3d.ai pelo Claude in Chrome **só para ler**. Anotar cada modelo do DARK: personagem do Redesign, data, estágio (malha, textura, rig) e o que falta.
2. **Baixar, não regerar.** Antes de clicar, conferir se baixar ou converter formato cobra crédito. Guardar o original em `Drive-DARK\03_Modelos_3D\Personagens\<ID>_<Nome>\00_original_tripo\` e nunca sobrescrever.
3. **Blender:**
   - Importar no arquivo-base; escala 1 m = 1 stud; frente −Y.
   - Contar os tris. Se passar de 20k, dividir em peças ou retopologizar com AutoRemesher ou os nativos.
   - UV e bake 1024 por peça.
   - Rig com Rigify/CloudRig (monstros) ou R15 (humanos em bloco), no máximo 4 ossos por vértice.
4. **Gate:** `bx_audit` + `bx_review`. Só se reprovar **e** o conserto custar mais que uma geração é que se pensa em gerar de novo, e mesmo assim com `--dry-run`, mostrando o custo e esperando OK.
5. **Export:** preset "Roblox DARK - Modelo"/"Animacao" → `enviar-asset.ps1` (com OK) → teste no Studio.
6. **Registro:** planilha (ID da tarefa no Tripo, assetId) para nunca gerar o mesmo personagem duas vezes.

---

## 12. Licenças e segurança (regras que não mudam)

- Licença verificada **separadamente** para código, modelo, textura, modelo de IA, add-on e saída gerada. Código MIT não torna livre o que a ferramenta gera.
- Registrar em `LICENCAS.txt`: URL, autor, licença, data da consulta, restrição comercial e crédito exigido.
- Edições "Community", "Basic" ou "Free" não comerciais (Gaea, World Machine, World Creator, Cascadeur grátis) **não entram no produto**.
- Plugin do Creator Store é código fechado com acesso total: testar só numa cópia do place. Nada da Toolbox com script.
- Nunca rodar `npx skills add`, `skillfish`, `install.ps1` de terceiros, `curl | bash` ou `irm | iex`. Ferramenta da internet vai primeiro para a quarentena e é lida inteira.
- Sem upload, publicação ou troca de assetId sem OK. Nunca imprimir a chave do `.env`. Tripo sempre com `--dry-run`.
- Auto-execução de scripts do Blender desligada para arquivos de fora.
- Classificação Moderada: sem gore realista; sangue estilizado (seção 9).

---

## 13. O que não instalar, comprar ou manter, e por quê (pergunta 14)

| Item | Por quê |
| --- | --- |
| Hunyuan3D 2.1 | Licença exclui UE, Reino Unido e Coreia do Sul; não cabe nos 8 GB |
| TRELLIS.2 oficial, SF3D, SPAR3D, Meshy | 24 GB/Linux, qualidade baixa ou duplicaria o Tripo |
| Gaea, World Machine e World Creator nas edições grátis | Não comerciais |
| Moon Animator "grátis" do GitHub | Cópia vazada |
| Moon Animator 2, Auto-Rig Pro, Geo-Scatter, Quad Remesher, UVPackmaster | Pagos e cobertos por ferramentas grátis; só se o piloto provar que falta |
| QRemeshify, Instant Meshes, TexTools, LOD Gen | Parados ou imaturos; há alternativa melhor |
| `roblox-3d-model`, `roblox-texture-gen` | Mandam prompt para serviços de terceiros; saída sem licença clara |
| `roblox-map` | Monta o mundo por código (contra a regra 9) |
| `fw-roblox-engineer` (Forgewright) | Sem licença; duplica `scenario-roblox-expert`; ruído de orquestrador |
| 5 agentes `roblox-asset-*` | Dependem de um orquestrador que não temos |
| Instalador da SyphoDev (`install.ps1`) | Copia para `~/.claude` (proibido pela regra global) |
| ArmorPaint, Dream Textures | Licença ou resultado não compensam agora |
| Personagem Mixamo `Maw J Laygo.fbx` | Contra a decisão de não usar personagem da internet |
| EmberGen | US$ 300 no 1º ano; a Unity Labs CC0 já cobre fogo, fumaça e explosão. Reavaliar pelo teste grátis depois do piloto |
| Reaper (depois dos 60 dias grátis) | US$ 60; o Audacity resolve o piloto |
| BBC Sound Effects, Udio | BBC: comercial só pago. Udio: downloads desligados e direitos incertos |
| Suno Free, Eleven Music Free | Sem uso comercial; assinar depois não legaliza o que foi feito antes |
| Instalar a skill `sound-effects` com `npm -g` ou `curl \| sh` | Instalador global, contra a regra global |
| `upload.mjs` do `vfxskill` | Usa outra chave; enviar só pelo `enviar-asset.ps1` |
| F5-TTS, XTTS-v2 (Coqui) | Voz: pesos ou licença não comerciais (a Coqui fechou) |
| ElevenLabs Free para voz do jogo | Não tem licença comercial; só a partir do Starter, com OK |
| VideoFrame para cutscene dentro do jogo | 2.000 Robux por envio, exige ID verificada e está em beta; só para trailer |
| Cutscenify e outros plugins de cutscene da comunidade | Licença CC BY-NC-ND (segundo relato) ou sem licença declarada |
| Highland Pro, Moon Animator 2, Shotline | Pagos; Highland só roda no macOS. Shotline só se o Kainã quiser linha do tempo visual (com OK) |
| Clonar voz de pessoa real | Só com consentimento por escrito; nunca imitar dublador ou personagem famoso |

---

## 14. Pilotos (planejados, nada executado)

Só depois de aprovar os pilotos se escala a produção.

| # | Piloto | O que prova | Ferramentas | Pasta | Custo |
| --- | --- | --- | --- | --- | --- |
| **P1** | **Arco gótico + trecho de muralha/torre** com material de pedra antiga original | Que conseguimos fazer arquitetura autoral e não genérica | Blender 5.2, GN ou Arch Generator, `bx-environment-artist`, Material Maker, Ucupaint, Texel Kit, The Better Baker, `bx_audit`/`bx_review`, MCP Studio | `Drive-DARK\03_Modelos_3D\Kit_Arquitetura_ReinoCinzento\P1_ArcoGotico\` e `…\Materiais_DARK\MAT_PedraAntiga_v01\` | grátis (os add-ons precisam de OK para instalar) |
| **P2** | **"Golpe Descendente de Cinzas": golpe pesado R15 com VFX e SFX sincronizados** (82 quadros; marcadores `Aviso`/`RastroLiga`/`Impacto`/`RastroDesliga`/`Fim`) | Animação autoral + rastro, onda de cinza e faíscas + som em camadas, tudo no mesmo quadro, dentro do orçamento (até 5 emissores + 1 Trail, até 60 partículas) | `animate-roblox-characters`, Animation Editor, `vfxskill` (se aprovada), biblioteca CC0, Audacity, `montar-flipbook.py` (seção 9.8) | `Drive-DARK\04_Animações\P2_GolpePesado\` | zero (4 imagens + até 6 sons + 1 animação no Grupo, com OK) |
| **P3** | **"Coluna de Brasa": um poder mágico completo** (ficha, paleta, animação, VFX, som, dano, resposta do alvo) | Que o sistema de poderes fecha de ponta a ponta, com aviso visível para todos | seções 9.4 e 9.5 | `Drive-DARK\08_VFX\P3_ColunaDeBrasa\` | zero (IA paga só com OK) |
| **P4** | **Cutscene "RC_CUT02, Chegada ao Reino Cinzento"** (20–25 s, roteiro e voz pt-BR) | Que a ferramenta de cutscene funciona de ponta a ponta e sincroniza 4 jogadores | Fountain, Blender 5.2 (câmera), `exportar-camera.py` (a criar), TTS do Roblox 1001/1002, Piper e Chatterbox no teste de voz (seção 10.8) | `Drive-DARK\09_Cutscenes\RC_CUT02\` | zero (ferramenta 30–50 h + cena 6–10 h) |
| **P5** | **Um personagem já gerado no Tripo até o Studio** | Rota sem gastar crédito novo (seção 11) | Chrome (só leitura), Blender, AutoRemesher, Rigify | `Drive-DARK\03_Modelos_3D\Personagens\` | zero crédito |

**Na fila depois:**
- Trecho de terreno por heightmap (caminho, desnível, falésia, ponto de interesse) pela rota grátis do Blender.
- Rocha ou estátua comparando modelagem manual e Tripo.

**Critérios de aprovação:**
- Silhueta convincente na distância do jogo; detalhe e material sem cara genérica.
- Sem emenda de UV, normal invertida, mapa errado ou material lavado.
- Dentro dos limites, com colisão adequada; importação sem erro e conferida no Studio.
- Animação sem pé deslizando, rig quebrado ou pose ilegível.
- VFX não esconde o telegraph.
- Desempenho dentro das metas; arquivos-fonte e licenças guardados.

---

## 15. Os quatro estados (resumo)

- **✅ Já temos e validado:** Blender 5.2 com Rigify e Node Wrangler (ligados em 30/11); Geometry Nodes; ferramentas Roblox via rokit; MCP do Studio (skills `rbx-*`, geradores de rascunho); Tripo Pro; skills `scenario-*`, `bx-*` principais e `ash-*`; texturas, céu e HDRI CC0; arquivo-base do Blender; `enviar-asset.ps1`, `reduzir-textura.py`, `rodar-luau.ps1`; `roblox-dev-skill`, encoding dos SKILL.md e `gerar_catalogo.py` (corrigidos em 30/11, seção 2.3).
- **🔧 Já temos, precisa de ajuste:**
  - `animate-roblox-characters` (testar no 5.2);
  - `roblox-vfx`: fica ou sai, decisão sua. O `vfxskill` foi testado em 30/11 e a recomendação é trocar (seção 16, item 3). As outras 18 redundantes saíram em 30/11;
  - 10 peças `CEN_*` não revisadas;
  - 450 animações genéricas sem triagem;
  - personagens do Tripo não listados;
  - áudio e VFX genéricos ainda sem uso.
- **➕ Não temos e vale (grátis):**
  - Material Maker, Ucupaint, Arch Generator, BagaPie, Cell Fracture, Sapling Tree Gen;
  - The Better Baker, Texel Kit, Propgon UV Trim, AutoRemesher;
  - `vfxskill`;
  - narrativa e voz: Fountain, ink/Inky, Piper (voz pt_BR "faber", CC0), Chatterbox Multilingual (MIT), TTS do Roblox (1001/1002), `exportar-camera.py` e o player de cutscene (a criar), `scenario-blender-grease-pencil` e `writing-fragments` (estão na biblioteca);
  - VFX e áudio: Effekseer (MIT), `tools\montar-flipbook.py` (a escrever), Audacity, Ocenaudio 3.20.4+, Freesound (só CC0/CC BY), Acoustic Simulation e a API de áudio nova (nativas, ainda não usadas).
- **➕ Vale, mas é pago (só com OK):**
  - Cascadeur Indie (golpes pesados);
  - Gaea Indie (se a rota grátis de terreno não bastar);
  - EmberGen e Reaper (depois do piloto);
  - ElevenLabs Starter (SFX único ou voz de NPC menor);
  - compositor e atores de voz (lançamento).
- **⛔ Não temos e não vale agora:** seção 13.

---

## 16. Decisões pendentes do dono
1. ~~Aplicar as correções C1–C5?~~ ✅ Aplicadas em 30/11/2026 (seção 2.3).
2. ~~Desligar as 19 skills redundantes no DARK?~~ ✅ 18 de 19 em 30/11 (C4); a `roblox-vfx` depende do item 3.
3. `vfxskill` (adnvli) entra no lugar da `roblox-vfx` no DARK? O agente 5 comparou as duas (seção 9.1) e **recomenda que sim**. **Testado em 30/11 (isolado, sem envio):**
   - a poeira de cinza e a brasa ficaram boas;
   - a fumaça do Vazio saiu com cara de anime e não serve;
   - a skill é leve (89 linhas contra 1.301).
   - Detalhes em `PLANO_DE_PRODUCAO_DARK.md` §7.1 e `C:\Users\Kanex\DARK-brutos\teste-vfxskill-30-11\RESULTADO.md`. **Falta só o seu sim.**
4. Instalar as extensões grátis do Blender da seção 15 (vão para o Blender inteiro, não só para o DARK)? **Respondido em 30/11:** só Rigify e Node Wrangler (já ligados). Outros complementos, só com nova autorização.
5. Baixar o Material Maker (programa portátil, oficial)?
6. Listar os personagens do site do Tripo pelo Chrome (só leitura)?
7. Pagos (Cascadeur Indie, Gaea Indie): **respondido em 30/11:** nada de compra, assinatura ou crédito. Pagos só aparecem como alternativa futura nos relatórios.
8. **Narrativa (agente 6):**
   - a. Dar papel e dimensão a cada um dos 94 personagens do Redesign. **Isso bloqueia** a bíblia de chefes e de NPCs. (30/11: o agente `arquiteto-de-personagens` foi criado para propor esse mapa; o canon continua sendo decisão do Kainã.)
   - b. "O Vazio Coroado" e "fragmento da coroa", que só aparecem na planilha: manter, trocar ou descartar?
   - c. Trocar o termo "Oco" (GD-013)?
   - d. Deixar pular a cutscene já na 1ª vez? A recomendação é **sim**, segurando o botão.
   - e. Verba de voz para o lançamento: ator, ElevenLabs ou os dois? **Respondido em 30/11:** sem atores e sem serviço pago por enquanto; voz local e grátis (teste Piper × Chatterbox, PLANO parte 8.2).
   - f. A conta KANEXPRO9601 tem **ID verificada**? Isso muda a cota de áudio e é obrigatório para vídeo.
   - g. CUT-001 fala em "Pessoa 2", mas o projeto é solo. A sugestão é trocar para "o Kainã consegue montar uma cena simples sozinho".
   - h. A entrada de chefe dura 5–10 s em um documento e 5–15 s em outro. A sugestão é 8–10 s, com no máximo 15 s.
9. **VFX e áudio (agente 5):**
   - a. Escrever `tools\montar-flipbook.py`?
   - b. Baixar o Effekseer e o Audacity (ambos grátis)?
   - c. EmberGen: **respondido em 30/11:** não comprar. O teste grátis do JangaFX está ativo e serve só para avaliar, no P3 e no P6 (PLANO parte 16).
   - d. IA de áudio (ElevenLabs US$ 6/mês, Suno Pro US$ 10/mês, Higgsfield, que treina com o que você gera): **respondido em 30/11:** nada de assinatura nem crédito.
   - e. Pedir orçamentos a um compositor para os temas de chefe e da Âncora?
   - f. Que aparência dar aos "Rios de Sangue" do GDD? A sugestão é seiva ou cera brilhante.
   - g. Aprovar as cores por família (9.5) e o orçamento de VFX (9.3) depois de medir no P2.
   - h. A ID verificada (8f) também vale para a cota de envio de áudio.

---

## 17. Respostas curtas às 15 perguntas
| # | Pergunta | Resposta (onde está o detalhe) |
| --- | --- | --- |
| 1 | O que já temos para usar agora | Seção 1 e o estado ✅ da seção 15 |
| 2 | O que precisa de ajuste | Estado 🔧 da seção 15 |
| 3 | O que criar do zero | Castelo e kit modular, arenas, chefes, armas, Âncora/Elo, animações de combate, VFX e som com identidade, roteiro e voz (seções 7, 8, 9, 10) |
| 4 | O que falta | Estado ➕ da seção 15 |
| 5 | As 8–12 melhores, por impacto | 1. Blender 5.2 + `scenario-blender-expert` · 2. Geometry Nodes + `bx-environment-artist` · 3. `animate-roblox-characters` · 4. Material Maker · 5. Ucupaint · 6. Tripo (personagens já gerados) · 7. The Better Baker + Texel Kit + Propgon · 8. AutoRemesher · 9. MCP do Studio (`rbx-scene-analysis`, `rbx-perf-profiling`) · 10. kit de VFX (seção 9) · 11. áudio (seção 9) · 12. voz/cutscene (seção 10) |
| 6 | Ferramenta por etapa do castelo | Seção 4 |
| 7 | Animação R15 autoral × genérica | Seção 8 |
| 8 | Poderes sincronizados | Ficha de 21 campos em quadros a 60 q/s. Animação, VFX, som, hitstop e tremor de câmera disparam pelos mesmos marcadores. O acerto vem do servidor por evento não confiável, e o dano nunca espera o VFX. Seções 9.2–9.4 |
| 9 | Ferimentos, sangue e icor (Moderada) | Estilizado, sem ferida e sem desmembramento: pó, osso, icor, névoa ou piche por família. A morte desfaz em cinza (conta como violência não realista). Uma tabela só (`DanoVisual.luau`); o +18 é uma segunda tabela. Seção 9.5 |
| 10 | SFX, Foley e música | Impacto em 5 camadas; Audacity + biblioteca do Roblox + Kenney/Leohpaz/Sonniss. Música em stems na API nova, com fader, sidechain e Acoustic Simulation. Compositor para os temas; IA só como rascunho. Seções 9.6–9.7 |
| 11 | Roteiro, cutscene e voz pt-BR | Fountain + ink/Inky para escrever; cutscene sempre dentro do motor (câmera do Blender → Luau), sincronizada pelo servidor; voz mista: TTS do Roblox agora, Piper e Chatterbox no animatic, atores brasileiros no lançamento (contrato de licença, não de cessão). Seções 10.3–10.5 e 10.8 |
| 12 | História conectada entre dimensões | Bíblia no Obsidian com etiquetas cânone/proposta, um arco por dimensão no mesmo modelo, 4 canais de história em pedaços e a tabela de fatos que cruzam dimensões. Seção 10.2 |
| 13 | Tripo → Blender → Roblox sem gastar crédito | Seção 11 |
| 14 | O que não vale | Seção 13 |
| 15 | Próximos pilotos | Seção 14 |
