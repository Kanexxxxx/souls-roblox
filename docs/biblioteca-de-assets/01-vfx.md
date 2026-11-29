# 01 · VFX: efeitos visuais dos poderes

Pesquisado em 28/11/2026 (sessão 2). Licenças conferidas na página de cada asset nesse dia.

## Resumo em 4 linhas

1. **Não existe pacote grátis de VFX realista pronto para o Roblox.** Os VFX grátis do Fab e da Unity Asset Store são sistemas de Niagara (Unreal) ou de Unity, quase todos estilizados. Deles só se aproveitam as texturas.
2. **O que serve é textura e flipbook livre (CC0)**: os 28 flipbooks da Unity Labs (fogo, fumaça e explosão realistas), as partículas do Kenney, as texturas de luz do RPicster e os ruídos da Screaming Brain.
3. **Gelo, raio, sagrado, sombra e necromancia não existem grátis com qualidade realista.** Vamos montar: ruído + Beam/Trail do Roblox, malhas de VFX feitas no Blender e flipbooks gerados (Blender ou vídeo do Higgsfield em fundo preto).
4. **A Creator Store do Roblox não serve para VFX:** a busca devolve lixo, e vários "Realistic Smoke" têm scripts e vêm de contas apagadas.

## Como o Roblox faz VFX (o que dá para usar)

| Recurso nativo | Para quê | Limite importante |
| --- | --- | --- |
| `ParticleEmitter` com Flipbook | Fogo, fumaça, explosão, brasa, faísca, alma | Grade **2×2, 4×4 ou 8×8** e textura de até **1024 px**. Um 8×8 dá quadros de 128 px; um 4×4, de 256 px |
| `Beam` | Raio, feixe, corrente espectral, tentáculo, cura | Textura que rola (`TextureSpeed`) + curva entre dois `Attachment` |
| `Trail` | Rastro de espada, de projétil e de esquiva | Textura esticada no movimento |
| Malha de VFX (`MeshPart` com textura transparente) | Onda de choque, corte, círculo mágico, cúpula de escudo | Modelada no Blender. Animar com TweenService |
| `PointLight`, `SpotLight`, `Highlight`, pós-processamento | Brilho do poder, flash de impacto, aura | Luz custa caro no celular: usar poucas e curtas |

- Não existe shader próprio no Roblox: dissolver, distorcer e "onda de calor" são simulados com flipbook, malha e transparência.
- `LightEmission = 1` faz o preto da textura sumir (modo aditivo). Por isso **vídeo de fogo em fundo preto vira flipbook** sem precisar de recorte.

## Catálogo

Notas de 0 a 10: **V** visual · **T** técnica · **R** Roblox · **S** soulslike · **L** licença clara · **C** custo-benefício.

### Prioridade MÁXIMA (baixar)

| Asset | Conteúdo | Formato | Licença | Roblox | V T R S L C |
| --- | --- | --- | --- | --- | --- |
| [Unity Labs: flipbooks de VFX](https://unity.com/blog/engine-platform/free-vfx-image-sequences-flipbooks) | **28 efeitos realistas** feitos no Houdini: 10 fumaças (vela, nuvens, fumaça fina), 7 explosões (com e sem fogo, HD), 11 fogos (4 bolas de fogo, chamas, chama pequena). Cada um vem como flipbook pronto, sequência EXR (HDR) e TGA | ZIP com PNG/TGA/EXR, 4 a 15 MB cada. Links diretos no padrão `unity3d.com/files/labs/downloads/vfx/assets01/<Nome>/<Nome>-flipbooks.zip`, **testados em 28/11 (200 OK)** | **CC0**, sem crédito | Bom. Reduzir para 1024 px e remontar em 8×8 ou 4×4 | 9 8 8 9 10 10 |
| [Kenney Particle Pack](https://kenney.nl/assets/particle-pack) | 80 texturas de partícula (fogo, fumaça, magia, faísca, eletricidade, luz), 512×512 | PNG | **CC0** | Direto no `ParticleEmitter` | 6 8 9 6 10 9 |
| [Kenney Smoke Particles](https://kenney.nl/assets/smoke-particles) | 70 fumaças em 5 estilos (preta, explosão, clarão, sopro branco…) | PNG | **CC0** | Direto | 6 8 9 6 10 9 |
| [RPicster: texturas de partícula e VFX](https://github.com/RPicster/Godot-particle-and-vfx-textures) | Luzes, lens flare, brilhos, fagulhas e formas de partícula em 1024, 256 e 64 px, em versão preto-e-branco e com alfa. Traz os arquivos do Blender | PNG ([ZIP do repositório](https://github.com/RPicster/Godot-particle-and-vfx-textures/archive/refs/heads/main.zip)) | **CC0**, crédito opcional | Direto (1024 px já é o limite) | 7 9 9 7 10 9 |
| [Screaming Brain: Abstract Noise Pack](https://screamingbrainstudios.itch.io/abstract-noise-pack) | 100 ruídos sem emenda em 512, 256 e 128 px. Base de Beam rolando, energia sombria, corrupção, dissolver | PNG (RAR) | **CC0** | Direto em `Beam`/`Trail` | 7 9 8 8 10 9 |

### Prioridade ALTA

| Asset | Conteúdo | Formato | Licença | Roblox | V T R S L C |
| --- | --- | --- | --- | --- | --- |
| [Flashy Feather: Free Resource Library](https://flashyfeather.itch.io/free-resource-library) | Texturas, máscaras, sprites e flipbooks de um artista de VFX (Vol. 01, 2,5 MB, e Vol. 02, 7 MB). A página não lista o conteúdo | RAR | Uso pessoal e comercial; **proibido redistribuir** os arquivos soltos (no jogo pode) | Provavelmente direto. Abrir e conferir | 7 8 8 7 8 9 |
| [Brackeys VFX Bundle](https://brackeysgames.itch.io/brackeys-vfx-bundle) | Texturas de partícula, flipbooks e spritesheets (26 MB). É remix do RPicster, do Kenney, de Thomas Iché e do CodeManu | PNG | CC0 declarado, **mas** os spritesheets do CodeManu nasceram CC BY 4.0: se usar esses, dar crédito | Direto | 6 7 8 5 7 8 |
| Vídeo real de fogo, fumaça, faísca e brasa em fundo preto ([Pixabay](https://pixabay.com/videos/search/fire%20black%20background/), [Pexels](https://www.pexels.com/search/videos/fire%20black%20background/)) → flipbook | O fogo mais realista possível. Converter com script: corta 64 quadros, monta 8×8 em 1024 px | MP4 → PNG | Pixabay: pode modificar e usar sem crédito; não pode revender o arquivo solto nem usar se tiver marca. Pexels: parecido. **Conferir cada vídeo** | Bom, com `LightEmission = 1` | 9 6 7 9 8 9 |
| [2 explosões realistas (DevForum)](https://devforum.roblox.com/t/2-free-realistic-flipbook-particle-explosions/3035597) | 2 flipbooks 8×8 feitos no Blender. O próprio autor diz que não ficaram ótimos | ID Roblox 17040521870 + Google Drive | "Use em qualquer jogo, sem crédito" (sem licença formal) | Já está no Roblox | 6 7 10 7 7 8 |
| Runas livres: [Runes 2D](https://opengameart.org/content/runes-2d) (512/256/128 px) e [Kenney Rune Pack](https://opengameart.org/content/rune-pack) | Runas para montar **círculos mágicos** e símbolos sagrados próprios (não existe pacote CC0 de círculo mágico bom) | PNG | **CC0** | Montar no Blender/editor e usar em malha plana ou `Decal` | 6 8 8 7 10 8 |

### Prioridade COMPLEMENTAR (só se faltar)

| Asset | Por que fica em segundo plano |
| --- | --- |
| [PVFX Foundry, 253 efeitos](https://nerijs.itch.io/pvfx-foundry-thirteen) (CC0) | Ótimo e completo (fogo, gelo, raio, sagrado, sombra), mas é **pixel art**. Serve só de referência de timing |
| [Taproot Free VFX Sampler](https://www.fab.com/listings/6a42f65b-2c0a-45c4-bae3-1f6da3849fad) e [Free RPG VFX Sprite Sheet Starter](https://www.fab.com/listings/ac9355c4-4e44-4878-b6b1-e62644ee6d02) (Fab, grátis, licença Fab Standard) | Desenho animado (cartoon) |
| [Magic Circles 3D Free](https://www.fab.com/listings/e2f94d82-6a57-4e1d-a76c-a8728eb089ab) (Fab, **CC BY**, Unity) | Exige crédito e as texturas precisam ser extraídas do pacote Unity |
| Niagara grátis do Fab: [Sparks Embers](https://www.fab.com/listings/48e20eb7-0812-4670-b206-44d3b5aa8a01), [Cinematic Indoor Explosion](https://www.fab.com/listings/cea1bcc8-651c-4ce6-ac75-328354168d42), [Free Blood VFX](https://www.fab.com/listings/e91427a9-d3dd-448e-96ce-357a7c233107), [PortalFX](https://www.fab.com/listings/aeb9fe88-41d6-4ba7-947d-0bfa5c1e74e6) (CC BY) | Só abrem no Unreal. Tirar as texturas exige instalar o Unreal (~60 GB). Não vale agora |
| [DAVFX, 39 texturas](https://www.patreon.com/DAVFX/posts/free-vfx-160940289) (Patreon) | A matéria diz "uso comercial", mas não há licença escrita. Conferir antes |
| [Realistic Smoke Particle](https://create.roblox.com/store/asset/12778766895) (Creator Store, sem script, 88% de 70 votos) | Único resultado decente da Creator Store. Melhor fazer o nosso com Unity Labs |
| [Open-Source Mesh Flipbook Pack](https://devforum.roblox.com/t/open-source-mesh-flipbook-pack/3635032) (.rbxm com módulo) | Ideia útil (flipbook em malha, dissolver, onda de choque), mas sem licença escrita e com script. Estudar a técnica, não importar |

### Descartados

- **Pagos** (regra: não comprar): [Arcane Magic Circles](https://game-dev-goose.itch.io/arcane-magic-circles) (US$ 4,99, 50 círculos de 1024 px, o melhor de círculo mágico), [Vefects Flipbook VFX](https://vefects.itch.io/flipbook-vfx-unreal-engine) (US$ 27,99), Elemental Spell VFX Vol. 1 (Fab, pago), Advanced VFX Plugin do DevForum (3.000 Robux; texturas de origem duvidosa), pacotes do BuiltByBit.
- **Lightning VFX Free Pack (GoVFX):** a página saiu do ar (404).
- **Unity VFX Graph Samples e conteúdo da Epic (Content Examples, Niagara da Epic):** licenças que só valem dentro da Unity ou do Unreal.
- **Creator Store do Roblox:** resultados ruins, muitos com scripts de contas apagadas (risco de backdoor).

## O que não existe grátis e como vamos fazer

| Elemento | Caminho |
| --- | --- |
| Fogo, fumaça, explosão | Unity Labs (pronto) + vídeo real em fundo preto |
| **Gelo** (cristal, espinho, nevasca) | Malhas de cristal no Blender ou no `generate_mesh` do MCP do Roblox + partícula de neve (Kenney) + flipbook de névoa fria (fumaça da Unity Labs tingida de azul) |
| **Raio** (descarga, corrente, arco) | `Beam` com textura de raio desenhada por nós (ou gerada no Blender) + ruído rolando + `PointLight` piscando. Raio em cadeia = vários Beams entre alvos |
| **Sombrio** (fumaça negra, tentáculo, corrupção, portal) | Fumaça da Unity Labs em cor escura **sem** `LightEmission` (fumaça que tapa a luz) + Beams de ruído + malha de portal girando |
| **Sagrado** (luz dourada, raio celestial, círculo) | Texturas de luz do RPicster + círculo de runas próprio + `Beam` vertical + pós-processamento (Bloom) |
| **Sangue e necromancia** (alma, crânio espectral, névoa vermelha) | Fumaça tingida + flipbook de alma gerado (Higgsfield em fundo preto). Sangue **leve** por causa da classificação Moderada |
| **Arcano** (runa, esfera, feixe) | Runas CC0 + ruído + `Beam` |
| Onda de choque, corte de espada, cúpula de escudo | Malhas de VFX no Blender (anel, meia-lua, esfera) com textura de gradiente |

## As 8 etapas de cada poder (exemplo: bola de fogo)

| Etapa | O que aparece | De onde vem |
| --- | --- | --- |
| 1. Preparação | Brasa subindo na mão | Kenney (spark) |
| 2. Acúmulo | Esfera crescendo + luz | Unity Labs `FireBall01` + `PointLight` |
| 3. Conjuração | Círculo de runas no chão | Runas CC0 em malha plana |
| 4. Lançamento | Clarão + tremor de câmera | RPicster (flare) |
| 5. Projétil e rastro | Bola + `Trail` de fogo + fumaça | Unity Labs + `Trail` com ruído |
| 6. Impacto | Explosão + onda de choque | Unity Labs `Explosion02HD` + malha de anel |
| 7. Efeito secundário | Chão em chamas por 2 s | Unity Labs `Flame02` |
| 8. Dissipação | Fumaça fina subindo | Unity Labs `WispySmoke01` |

## Desempenho (celular)

- Toda textura em **1024 px no máximo** (o Roblox reduz o resto). Preferir 4×4 de 256 px para efeitos grandes e 8×8 de 128 px para pequenos.
- Usar `ParticleEmitter:Emit(n)` em rajadas, nunca emissor ligado o tempo todo durante o combate.
- No máximo 1 ou 2 luzes dinâmicas por poder, e só durante o impacto.
- Um único conjunto de texturas reaproveitado em várias cores (`Color` do emissor) poupa memória.

## Ferramentas para converter

- Falta um script nosso: `tools\montar-flipbook.py` (sequência de imagens ou vídeo → grade 8×8 ou 4×4 em 1024 px). Fazer quando for montar o primeiro poder.
- [VFX Editor](https://github.com/VirtualButFake/vfx-editor) (plugin grátis no GitHub para montar VFX no Studio). Licença não conferida; testar antes.
