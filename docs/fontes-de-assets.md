# Fontes de assets do DARK

Pesquisado em 28/11/2026. Licenças e preços mudam: **confira a página da licença antes de baixar** e registre o asset na aba Licenças da planilha (tarefa MUN-004).

## Regras para usar asset de fora

- **Licença:** precisa permitir uso comercial em jogo, em qualquer engine.
  - Pode usar: CC0, Fab Standard, Mixamo e BlenderKit Royalty-Free.
  - CC BY também, mas exige crédito na tela de créditos do jogo.
  - **Nunca use** licenças NC (não comercial) nem "Editorial", nem nada que proíba outras engines.
- **No Roblox, o asset fica privado no Grupo.** Nunca publique na Creator Store como modelo grátis: isso é redistribuir.
- **Nada da Toolbox ou da Creator Store com scripts** (risco de backdoor). Se usar algo de lá, só a malha.
- **Tudo passa pelo pipeline** (`docs/pipeline-3d.md`): limites de malha do Roblox, textura de 1024 px e escala.
- **Visual do cenário:** realista, dark fantasy (personagens: humanos em bloco, monstros e chefes orgânicos, veja `docs/decisoes.md`). Kits estilizados ou low-poly (Kenney, KayKit, Quaternius, Synty) **não servem** para o visual final, só para blockout e testes.

## Contas que o Kainã precisa criar (todas grátis)

| # | Site | Conta | Para quê |
| --- | --- | --- | --- |
| 1 | [Fab](https://www.fab.com) | Epic Games | **A fonte nº 1 do mundo realista.** Megascans voltou a ser grátis em 12/11/2026: são mais de 23 mil assets escaneados (rochas, penhascos, ruínas, neve, gelo, árvores, chão e texturas). A licença Fab Standard vale para qualquer engine. O site também dá assets grátis todo mês. |
| 2 | [Mixamo](https://www.mixamo.com) | Adobe ID | Centenas de animações (andar, rolar, golpes, mortes). Pode usar em jogo comercial sem royalties, mas não pode redistribuir os arquivos soltos. Para o Roblox: plugin RoMixamo ou retarget no Blender. |
| 3 | [Rokoko Motion Library](https://www.rokoko.com/resources/motion-library-10-free-fight-and-weapon-animations) | Rokoko | Dois pacotes grátis de mocap de luta e armas (10 e 13 animações). |
| 4 | [MoCap Online](https://mocaponline.itch.io/free-3d-sword-animation-pack) | itch.io | Pacote grátis de animações de espada (T.C. Sword) em FBX. |
| 5 | [BlenderKit](https://www.blenderkit.com) (opcional) | BlenderKit | Biblioteca que abre dentro do Blender, com uma parte grátis (CC0/RF). O plano Full custa uns US$ 9/mês (≈ R$ 50), acima do teto de R$ 20: **não assinar por enquanto.** |

- **Já temos:** Tripo (API e site), Higgsfield, Roblox (Open Cloud) e Google Drive.
- **Não precisam de conta:** [Poly Haven](https://polyhaven.com), [ambientCG](https://ambientcg.com), ShareTextures e cgbookcase (todos CC0).

**Teste grátis** de ferramenta paga: pode usar se ela for realmente boa. Antes de começar, confirme com o Kainã. Confira também que o que for baixado no teste continua liberado depois de cancelar, e cancele antes da cobrança.

Nenhuma assinatura paga até R$ 20/mês vence o combo grátis de Fab/Megascans, Poly Haven e Mixamo. Se um dia valer pagar algo, os candidatos são:
- BlenderKit Full, uns US$ 9/mês, para catálogo enorme dentro do Blender;
- Cascadeur Indie, uns US$ 8/mês no plano anual, para animação própria. O Cascadeur grátis não serve: é não comercial e só exporta `.casc`.

## O que vem de onde

| Necessidade | Fonte principal | Alternativa |
| --- | --- | --- |
| Cenário realista (ruínas, rochas, penhascos, chão) | Fab/Megascans | Modelos do Poly Haven (o MCP do Blender busca e importa direto) |
| Terras Congeladas (neve, gelo, rocha congelada) | Coleções de neve e gelo do Megascans, mais materiais de neve do ambientCG e do Poly Haven | Terreno do Roblox com MaterialVariants de neve e gelo |
| Casas, castelos, arquitetura | Gerar a partir da arte (Tripo, usando os conceitos de `02_Arte_Conceitual\Ambientes`), mais kitbash com peças do Megascans | Kits pagos do Fab, só com o OK do Kainã |
| Texturas de RPG (pedra, madeira, metal, couro, tecido) | ambientCG e Poly Haven (CC0) | Superfícies do Megascans e `generate_material` do MCP do Roblox |
| Armas, escudos, loot | Tripo a partir da arte (`02_Arte_Conceitual\Armas e Acessórios`, 56 artes) | `generate_mesh` do MCP do Roblox, para props pequenos |
| Personagens, armaduras, inimigos, chefes | Tripo com 4 vistas da arte do Redesign, depois limpeza no Blender | Nada pronto serve: são personagens únicos |
| Animações | Mixamo, Rokoko e MoCap Online | `generate_animation` do MCP do Roblox (grátis); Cascadeur Indie, só se precisar |
| Efeitos e poderes (fogo, fumaça, explosão, magia) | [Flipbooks CC0 da Unity Labs](https://unity.com/blog/engine-platform/free-vfx-image-sequences-flipbooks), convertidos para 1024 px em grade 4×4 ou 8×8 (as únicas que o Roblox aceita), mais as [2 explosões grátis do DevForum](https://devforum.roblox.com/t/2-free-realistic-flipbook-particle-explosions/3035597) | Higgsfield: gerar um vídeo curto do efeito em fundo preto e transformar em flipbook |
| Destruição do mapa pelo chefe | Pré-fraturar a peça no Blender (Cell Fracture, que já vem no Blender) e, na hora do golpe, trocar a peça inteira pelos pedaços com física, mais poeira e detritos | Módulos open source de voxel ([VoxelDestruct](https://devforum.roblox.com/t/voxeldestruct-voxelated-destruction-physics-with-greedy-meshing-hitboxes-and-more/3044264), [LDS](https://armahan.github.io/LDS/)). **Evitar:** quebram em cubos, o que fica com cara de bloco |
| Desintegração | Partículas de cinza e brasa em flipbook saindo do corpo, enquanto o modelo some em camadas (transparência e Highlight). O Roblox não aceita shader próprio | — |
| Transições (tela, portal, morte, entrada de chefe) | Código de interface (TweenService) com flipbooks e pós-processamento | — |

## Geradores de 3D por IA

| Ferramenta | O que temos | Observação |
| --- | --- | --- |
| Tripo pela API (CLI `tripo`) | 100 créditos | Um modelo de 4 vistas (v3.1, PBR, textura detalhada) custa 40 créditos |
| Tripo pelo site | 3.273 créditos | **Carteira separada da API** (está na ajuda oficial), então a CLI não usa esses créditos. Caminho: o Claude opera o site pelo Chrome (Claude in Chrome) e o **DCC Bridge** manda o modelo pronto para o Blender. Plano **Pro**: uso comercial liberado e os modelos são do Kainã |
| MCP do Roblox (`generate_mesh`, `material`, `texture`, `animation`) | Grátis | Bom para props e materiais. Para personagens, a qualidade fica abaixo do Tripo |
| Higgsfield `generate_3d` | Créditos Higgsfield | Ainda não testado |
| Meshy | 100 créditos/mês grátis | No plano grátis a licença é CC BY: evitar para assets principais |
| Rodin (Hyper3D) | Plano grátis | Topologia limpa para personagens. Conferir a licença comercial |
| Hunyuan3D / TRELLIS | Open source | Exigem GPU forte em casa |

## Fontes da pesquisa

- [Megascans grátis de novo (CG Channel, 11/2026)](https://cgchannel.com/2026/11/epic-has-made-megascans-free-again-for-good-this-time) · [Digital Production](https://digitalproduction.com/2026/11/13/quixel-megascans-free-again)
- [BlenderKit: preços](https://www.blenderkit.com/plans/pricing) · [FAQ de licença](https://www.blenderkit.com/faq-frequently-asked-questions/)
- [Sites CC0 de textura e modelo (Cinevva, 2026)](https://app.cinevva.com/guides/free-textures-hdris-materials)
- [Mixamo: perguntas frequentes (Adobe)](https://helpx.adobe.com/au/creative-cloud/faq/mixamo-faq.html) · [RoMixamo](https://devforum.roblox.com/t/plugin-romixamo-use-mixamo-animations-in-roblox-easily-as-one-click-v500/3655115)
- [Cascadeur: planos](https://cascadeur.com/plans)
- [Créditos do site e da API do Tripo são separados](https://www.tripo3d.ai/help/credit/how-do-credits-work) · [DCC Bridge para Blender](https://www.tripo3d.ai/blog/tripo-dcc-bridge-for-blender)
- [Unity Asset Store em outras engines](https://support.unity.com/hc/en-us/articles/34387186019988-Can-I-use-assets-from-the-Asset-Store-with-other-engines): permitido em geral, mas no Roblox há dúvida sobre sublicença. Evitar
- [Sketchfab migrando para o Fab](https://dev.epicgames.com/documentation/fab/migrating-assets-to-fab): só CC BY migra, e exige crédito
