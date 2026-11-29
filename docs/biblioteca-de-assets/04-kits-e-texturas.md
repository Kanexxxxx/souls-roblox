# 04 · Kits medievais, props, texturas e céus

Pesquisado em 28/11/2026 (sessão 2). Preços e licenças do Fab conferidos pela API interna no Chrome logado; Poly Haven e ambientCG conferidos pela API de cada site; o resto lido na página de cada fonte nesse dia.

## Resumo em 4 linhas

1. **O mundo realista vem de scans:** os assets do **Quixel Megascans no Fab estão grátis hoje** (licença Individual e Profissional a 0, com FBX e glTF). Há centenas de ruínas, muros de castelo, lápides, ossos, rochas, árvores mortas, baús e barris. É a base dos props e das ruínas.
2. **Texturas e céus CC0 de sobra:** Poly Haven (873 texturas, 999 HDRIs, 522 modelos), ambientCG (2.047 materiais, 440 HDRIs) e cgbookcase (582 texturas). Poly Haven e ambientCG já entregam **1K em PNG com normal OpenGL**, o formato do Roblox, sem reduzir.
3. **Não existe kit modular realista grátis pronto para o Roblox.** Os kits grátis são só Unreal/Unity ou estilizados (KayKit, Quaternius), e o estilizado fere a regra 9. O modular (parede, arco, coluna, escada) sai do Blender com textura PBR e de peças do Megascans.
4. **Falta no grátis:** sangue, cristal, superfícies mágicas, materiais luminosos e gárgulas. Plano: gerar material com o MCP do Roblox ou pintar no Blender.

## Como o Roblox usa cenário e material (o que importa)

| Regra | O que significa para o DARK |
| --- | --- |
| MeshPart: até **20 mil triângulos** por malha | Scan do Megascans vem pesado: usar o LOD que caiba ou reduzir no Blender (conferir os LODs no primeiro FBX baixado) |
| `SurfaceAppearance` com 4 mapas: **cor, normal, roughness, metal** | Oclusão (AO) entra multiplicada na cor; height só serve para gerar normal |
| Normal no formato **OpenGL** | Poly Haven: arquivo `nor_gl`. ambientCG: `NormalGL` (conferir o nome no primeiro ZIP) |
| Textura até **1024 px**, PNG | Poly Haven e ambientCG têm 1K PNG direto. Megascans vem em 2K a 8K: reduzir uma vez com `tools\reduzir-textura.py` |
| `MaterialVariant` (no `MaterialService`) | Texturas que repetem (pedra, lama, madeira) viram material do Roblox, inclusive do **terreno esculpido**. Padrão "Organic" ajuda a esconder a repetição |
| `Sky` usa **6 imagens quadradas** (frente, trás, lados, cima, baixo) | HDRI vem em uma imagem panorâmica: converter em 6 faces no Blender antes de subir |
| Iluminação: `Future`, `Atmosphere`, `Clouds`, `ColorCorrection`, `Bloom` | Névoa e clima sombrio se fazem com luz, sem asset extra |
| Colisão `Box` ou `Hull`; `RenderFidelity` Automatic | Scans com colisão exata pesam demais no servidor |
| Material emissivo | **Existe:** `SurfaceAppearance` e `MaterialVariant` têm máscara emissiva + `EmissiveStrength` + `EmissiveTint` (`08-compatibilidade.md`). `Neon` só para brilho chapado |

## Catálogo

Notas de 0 a 10: **V** qualidade · **T** técnica · **R** Roblox · **S** soulslike · **L** licença clara · **C** custo-benefício.

### Prioridade MÁXIMA

| Asset | Conteúdo | Formato | Licença | Roblox | V T R S L C |
| --- | --- | --- | --- | --- | --- |
| **[Quixel Megascans no Fab](https://www.fab.com/sellers/Quixel%20Megascans)** (assets 3D e superfícies) | Scans reais. Resultados grátis do Quixel na busca (≈, a busca do Fab é fraca): ruínas medievais ~80, muro de castelo ~49, lápides ~71, gótico ~30, calçamento ~90, crânios e ossos ~72, caixão ~27 (Roman Stone Coffin), estátua ~18 (Roman Statue), penhasco ~86, árvore morta ~73, raízes ~54, destroços ~74, vela ~21, candelabro ~28, baú ~38, barril ~24, corrente ~20, porta ~41, pântano ~83, junco ~52, gelo ~63, neve ~68, caverna ~73, mina ~36 | FBX, glTF, ZBrush (3D); `texture-set` e glTF (superfícies) | Licença Fab, **Individual 0 e Profissional 0** (conferido hoje em Mossy Castle Wall, Old Gravestone, Historic Medieval Church Ruin, Wooden Chest, Cave Rock e Old Mine). Uso em jogo liberado; proibido distribuir o arquivo solto | Reduzir malha (≤20 mil) e textura (1024). **Pegar já:** o preço pode mudar, e o que entra na conta fica | 10 6 7 9 8 10 |
| **[Poly Haven](https://polyhaven.com/)** | **873 texturas** (pedra/tijolo ~380, lama/terra ~259, madeira ~159, musgo ~64, metal/ferrugem ~54, couro/tecido ~43), **999 HDRIs** (61 noturnos, ~455 nublados), **522 modelos** (~62 de ruína, castelo, pedra, crânio, vela, barril, baú, arma) | Mapas: cor, `nor_gl`, `nor_dx`, rough, AO, displacement, ARM. **1K** em JPG, PNG ou EXR | **CC0**: uso comercial, sem crédito | 1K PNG direto para `MaterialVariant`/`SurfaceAppearance` | 9 9 9 7 10 10 |
| **[ambientCG](https://ambientcg.com/)** | **2.047 materiais** (metal 215, chão 169, rocha 76, musgo 49), **440 HDRIs**, 2.943 modelos 3D | ZIP em 1K, 2K, 4K e 8K, JPG ou PNG (lista de mapas a conferir no primeiro ZIP) | **CC0** 1.0: uso comercial, pode ir no jogo, crédito opcional | **1K-PNG** direto | 8 9 9 7 10 10 |

### Prioridade ALTA

| Asset | Conteúdo | Formato | Licença | Roblox | V T R S L C |
| --- | --- | --- | --- | --- | --- |
| [cgbookcase](https://www.cgbookcase.com/textures) | 582 texturas. Úteis: Marble 01–09, Granite, Natural Stone, Old Iron 01, Bronze, Rusty Metal, Leather (preto, marrom, vermelho), Fabric 01–10, Mossy Rock, Mossy Bark, **Liquid Stains 01–03** (base de sangue), **Water Droplets** (superfície molhada), Dirt, Gravel | 1K a 8K (mapas e formato a conferir) | **CC0** 1.0, sem crédito | Reduzir se baixar acima de 1K | 8 8 8 7 10 9 |
| [Tower and Castle Walls](https://www.fab.com/listings/bed12176-8829-4786-9569-fc23ca76ff70) (Lucas Leme, Fab) | Torre e muros de castelo modulares | FBX | Licença Fab Individual grátis | Conferir visual e polígonos antes | 6 7 7 7 8 8 |
| MCP do Roblox: `generate_material` e `generate_texture` | Gera `MaterialVariant` e textura por texto, de graça | Asset do Roblox | Do próprio Roblox | Direto no Studio | 6 8 10 7 9 10 |

Uso do MCP: cobrir o que não existe em CC0 (sangue seco, cristal, pedra rúnica, superfície mágica). Nos prompts, nunca escrever "Roblox", "blocky", "voxel" ou "Minecraft".

### Prioridade COMPLEMENTAR

| Asset | Por que só complementar |
| --- | --- |
| [Textures.com](https://www.textures.com/free) (grátis com conta) | Uso em jogo liberado, mas licença Indie com limite de US$ 150 mil, proibido treinar IA e multa de € 10 mil por quebra de regra. Limite diário grátis não informado. Os CC0 acima cobrem o mesmo |
| Sketchfab CC0 (pelo `search_assets` do MCP do Blender) | Licença muda de modelo para modelo; a busca do site não abriu no leitor. Usar só modelo com CC0 confirmado na página |
| [Threedscans](https://threedscans.com/) (estátuas de museu) | Nenhum texto de licença encontrado no site. Não usar até confirmar |
| Smithsonian 3D e Scan The World (estátuas) | Sites bloqueiam o leitor web (403). Conferir pelo Chrome se faltar estátua |
| Fotogrametria de terceiros no Fab (ex.: vendedor 33333DDDDD, castelos e igrejas) | Modelos soltos, sem kit; conferir licença um a um |

### Descartados

| Asset | Motivo |
| --- | --- |
| Megascans Samples (Dark Ruins, Medieval Village, Goddess Temple) | Só Unreal Engine |
| Modular Fantasy Castle (Forge of Fantasy), Gothic props pack 1 (E.Bolday), Fantasy Desert Ruins | Só Unreal Engine (e os dois primeiros pedem crédito CC BY) |
| Altar Ruins Free | Só Unity |
| KayKit (Kay Lousberg) e kits da Quaternius | CC0 e compatíveis com Roblox, mas **estilizados/low-poly**: ferem a regra 9 no mundo |
| [ShareTextures](https://www.sharetextures.com/p/license) | "CC0" com regras próprias que proíbem uso em **conteúdo violento**: risco num jogo de combate |
| Modelos da Creator Store do Roblox | Regra do projeto: nada com script e nada de terceiros sem licença clara |

## De onde vem cada ambiente do briefing

| Ambiente | Base (scan) | Textura e terreno |
| --- | --- | --- |
| Castelos, fortalezas, torres, portões | Megascans: muro de castelo, ruínas medievais, porta; Tower and Castle Walls | Pedra e tijolo do Poly Haven |
| Catedrais góticas | Megascans "gothic" e Historic Medieval Church Ruin (poucos: ~30) | Mármore e granito (cgbookcase); peças góticas no Blender ou Tripo a partir da arte |
| Vilas abandonadas | Megascans Historic Medieval (fazenda, armaria, biblioteca), barril, baú, porta | Madeira velha, lama |
| Ruínas antigas, altares, templos | Megascans Roman (estátua, caixão de pedra, placa de mármore), destroços | Pedra com musgo |
| Florestas sombrias | Megascans árvore morta, raízes, Megaplants | Chão de folhas e terra (Poly Haven, ambientCG) |
| Pântanos | Megascans Swamp Water, junco (Megaplants Dry Common) | Lama, musgo, água parada |
| Montanhas geladas | Megascans Ice Cliff, Snow Embankment, penhascos | Neve e gelo do ambientCG |
| Cavernas e minas | Megascans Cave Rock, Old Mine | Rocha (ambientCG), terreno esculpido |
| Catacumbas, cemitérios, masmorras | Megascans lápides, caixão, crânios e ossos, corrente, vela, candelabro | Pedra úmida, calçamento |
| Arenas de chefe | Montagem com as peças acima, uma identidade por chefe | Material próprio por arena (`generate_material`) |

## Texturas por material do briefing

| Material | Fonte |
| --- | --- |
| Pedra envelhecida, mármore | Poly Haven (~380 pedra/tijolo), cgbookcase Marble e Granite |
| Madeira | Poly Haven (~159) |
| Ferro, aço, ferrugem | ambientCG Metal (215), cgbookcase Old Iron e Rusty Metal |
| Ouro, prata, bronze | cgbookcase Bronze; ouro e prata a buscar no ambientCG Metal |
| Couro, tecido | cgbookcase Leather e Fabric, Poly Haven (~43) |
| Molhado | cgbookcase Water Droplets + roughness baixa |
| Lama, musgo | Poly Haven (~259 lama/terra, ~64 musgo), ambientCG (49 musgo) |
| Sangue | cgbookcase Liquid Stains tingido; decal; ou `generate_texture` |
| Ossos | Scans do Megascans (crânios e ossos ~72) |
| Cristal, mágico, luminoso | Gerar (`generate_material`) + máscara emissiva + luz (`08-compatibilidade.md`) |

## Céu e luz

- **HDRIs:** Poly Haven (999; 61 noturnos, ~455 nublados; preferir a categoria **Pure Skies**, só céu) e ambientCG (440). Converter em 6 faces no Blender e subir como `Sky` no Grupo.
- **Receita de luz sombria:** `Lighting.Technology = Future`, `Atmosphere` densa e fria, `ColorCorrection` com pouca saturação, `Bloom` leve, `Clouds` cobrindo o céu. Cada dimensão (place) com a sua receita.

## Já baixado (28/11/2026)

Tudo em `Drive-DARK\03_Modelos_3D\_Biblioteca\`, CC0, com `LICENCA.txt` e linha na aba Licenças.

| Dimensão | Texturas PBR 1K | Céus 4K |
| --- | --- | --- |
| Reino Cinzento | 39 (castelo, muralha, igreja, calçamento, chão de floresta, terra queimada, raízes, madeira velha, telhado) + metais, musgo e rocha do ambientCG | 8 (nublado, neblina, entardecer, noite) |
| Terras Congeladas | Neve (5 + 3 do ambientCG), gelo (4 do ambientCG), rocha com líquen, rocha escura | 3 |
| Abismo Carmesim | Lama e terra vermelhas, chão rachado, tijolo vermelho, rocha vulcânica, 5 lavas | 2 (pôr do sol avermelhado) |
| Vale dos Dragões | Penhasco, areia de praia, arenito, ruína antiga, forte de coral, tábuas de navio e cais | 1 |
| Trono Partido | Mármore (4 + 2 do ambientCG), granito, ardósia, mosaico, ônix, travertino, madeira escura, grade de ferro | 1 |

**Modelos 3D (Poly Haven, 150, pasta `PolyHaven Modelos\<tema>\`):**

- rochas e penhascos (26);
- árvores mortas, raízes e plantas (23);
- portão de castelo, grade de ferro, forte modular, cais, 4 navios, canhão (11);
- iluminação (10), recipientes (26), móveis góticos e rústicos (24), estátuas (11);
- armas e ferramentas (19), que servem de cenário: armaria, ferraria, vila.

Os acima de 20 mil triângulos estão marcados na planilha: reduzir no Blender antes de subir.

**Ainda falta (só no Fab, Megascans):** ruínas, muros de castelo, lápides, ossos, caixões, peças góticas, Ice Cliff, pântano e rocha de caverna. Depende de aceitar o EULA do Fab (licença Individual, grátis).

## Do Megascans ao Roblox (passo a passo)

1. No Fab, adicionar o asset à conta (licença **Individual**, grátis) e baixar o **FBX**.
2. No Blender: escolher o LOD que caiba em 20 mil triângulos (ou reduzir), conferir escala e origem.
3. Texturas: reduzir para 1024 com `tools\reduzir-textura.py` (`--tipo cor`, `normal` ou `cinza`); multiplicar o AO na cor.
4. Exportar FBX e subir com `tools\enviar-asset.ps1` (vai para o Grupo 563418151, privado).
5. No Studio: MeshPart + `SurfaceAppearance` com os 4 mapas, colisão `Box` ou `Hull`.

Texturas que repetem (Poly Haven e ambientCG em 1K PNG) pulam o passo 3 e viram `MaterialVariant`.

## Kits modulares: o que fazer

Não há kit modular realista grátis para o Roblox. Plano:
- **Peças de destaque** (muro em ruína, lápide, estátua, baú) vêm do Megascans.
- **Peças de encaixe** (parede, arco, coluna, escada, piso, telhado) são modeladas no **Blender**, numa grade fixa de studs, com chanfro e textura PBR do Poly Haven ou ambientCG. Não são formas montadas por código (regra 9).
- Peças góticas únicas (portão monumental, rosácea, gárgula) saem do **Tripo** a partir da arte.

## Testes grátis

Nenhum compensa: as fontes CC0 e o Megascans grátis cobrem tudo o que existe pronto.

## Lacunas

| Falta | Plano |
| --- | --- |
| Kit modular realista | Blender + Megascans + Tripo (acima) |
| Gárgulas e estatuária gótica | Megascans tem pouco (corbel decorativo); Tripo a partir da arte |
| Sangue, cristal, superfície mágica, luminoso | `generate_material`/`generate_texture`, ou pintar no Blender |
| Visual do Tower and Castle Walls | Conferir no Fab antes de baixar |
