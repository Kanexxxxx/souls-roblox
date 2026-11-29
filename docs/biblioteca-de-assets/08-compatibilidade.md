# 08 · Compatibilidade com o Roblox (formatos, limites, conversão e desempenho)

Pesquisado em 28/11/2026 (sessão 2) na documentação oficial do Creator Hub (páginas atualizadas em 24/11/2026): importador 3D, especificações de malha e textura, SurfaceAppearance, MaterialVariant, áudio, Open Cloud Assets, partículas, Beam, Trail, otimização e LOD.

## Resumo em 4 linhas

1. **Quase tudo o que achamos entra no Roblox, mas pouca coisa entra direto.** Modelo e animação passam pelo Blender. Textura cai para 1024 px. Áudio cai para 48 kHz. Textura de partícula, material 1K e interface em PNG entram direto.
2. **Agora existe brilho próprio no material:** `SurfaceAppearance` e `MaterialVariant` têm mapa **emissivo** (`EmissiveMaskContent`, `EmissiveStrength`, `EmissiveTint`). Cristal, runa, olho e lava brilham sem precisar do material `Neon`.
3. **VFX de Unity e Unreal não funciona no Roblox:** não há shader próprio nem partícula em malha. Aproveitamos só as texturas e os flipbooks e refazemos o efeito com `ParticleEmitter`, `Beam`, `Trail`, luz e malha animada por script.
4. **Cuidado com a cota de áudio.** Pela Open Cloud, que é o caminho do nosso `enviar-asset.ps1`, a documentação diz **100 por mês** com a conta verificada e **10** sem verificar. Pelo Studio, são 2.000 e 100. Por isso, os lotes grandes de som sobem pelo Studio.

## Limites oficiais

| Item | Limite (documentação do Roblox) | O que fazer no DARK |
| --- | --- | --- |
| Formato de modelo | Importador: **FBX, OBJ e glTF**. Open Cloud (modelo): .fbx, .gltf, .glb, .rbxm, .rbxmx. Arquivos .blend não sobem | Padrão: **FBX** saindo do Blender (já em `pipeline-3d.md`) |
| Triângulos | **20.000 por malha** | Chefe em 3 a 4 peças; Megascans no LOD que caiba |
| Corpo de avatar (Auto Setup) | Cabeça 4.000, tronco 1.750, cada membro 1.248; **total 10.742** | Vale para monstro humanoide que passar pelo `auto_setup_avatar` |
| Ossos | R15 tem 15 ossos. O R15 avançado acrescenta até 37 opcionais. **No máximo 4 ossos por vértice**, sem peso no Root. Não há limite de ossos por personagem na documentação | Conferir os pesos no Blender: limpar para 4 por vértice antes de exportar |
| UV | **Um só conjunto**, dentro do quadrado 0–1. UV sobreposto é permitido | Tripo e Megascans: refazer o UV ao dividir em peças |
| Escala | O importador trabalha em studs. No Blender, exportar com **Apply Scalings: FBX Unit Scale** | Já está no preset do pipeline |
| Normal map | **Só OpenGL**, em espaço tangente. A malha precisa vir com tangentes | Poly Haven: usar o `nor_gl`. Megascans: conferir no primeiro download; se vier em DirectX, inverter o canal verde |
| Formato de imagem | PNG, JPG, TGA, BMP (o importador aceita também GIF). **SVG e EXR não sobem** | Sempre PNG. SVG dos kits de interface vira PNG; o EXR da Unity Labs não entra, usar o TGA |
| Resolução de textura | A própria documentação se contradiz: diz "até 4096×4096" em um ponto e "até 1024×1024" em outro (avatar: 2048). A Open Cloud aceita imagem com menos de 8000×8000 | **Ficar em 1024** até testar (ver "Divergências"). Guia do Roblox: 256 px para objeto de 5 studs, 512 para 10 e 1024 para 20 |
| Memória de textura | 1024 gasta **4 vezes** a memória de 512. Imagem pequena: até 256. Interface: até 512, a não ser que ocupe muito da tela | 1024 só em chefe, armadura do jogador e peças grandes do cenário |
| SurfaceAppearance | **5 mapas:** cor, normal, aspereza, metal e **máscara emissiva**. Aspereza, metal e emissivo em cinza de 8 bits. `AlphaMode`: Overlay (padrão), Transparency, TintMask e Opaque (beta). Scripts não mudam a maioria das propriedades | Variação de inimigo = outro `SurfaceAppearance` preparado antes, não troca por script |
| Emissivo | Máscara cinza × `EmissiveStrength` × `EmissiveTint`, **multiplicado pela cor do albedo** | Pintar a área que brilha na máscara e deixar a cor do albedo forte nela |
| MaterialVariant | Mesmos 5 mapas + `StudsPerTile` (tamanho da repetição) + `MaterialPattern`. Só funciona dentro de `MaterialService`. O alfa da cor é ignorado | Materiais de Poly Haven e ambientCG entram aqui |
| Terreno | Com **Expanded Terrain** ligado: **até 62 materiais próprios** no terreno. As propriedades físicas do MaterialVariant ainda não valem no terreno | Lama, pedra, musgo e cinza do mundo como materiais do terreno |
| Áudio | .mp3, .ogg, .wav ou .flac; **menos de 20 MB**, **até 7 min**, **até 48 kHz**; mono, estéreo ou 5.1. Pode pertencer ao Grupo. Áudio não aceita versão nova: cada correção gera outro ID | Converter com **ffmpeg** (já instalado) para 48 kHz antes de subir |
| Animação | A Open Cloud só aceita animação em **.rbxm/.rbxmx**, não em FBX | Caminho do `02-animacoes.md`: Blender → Animation Editor (importar FBX) → publicar no Grupo |
| Envio pela Open Cloud | Até **20 MB por arquivo** | Modelos grandes: dividir em peças, que já é a regra |
| Vídeo | .mp4/.mov, até 5 min, 20 por dia (conta verificada, 13+) | Fora do DARK (ver `07-cutscenes.md`) |

## Como cada tipo de asset chega ao Roblox

| Tipo (de onde vem) | Chega como | Caminho | Blender? |
| --- | --- | --- | --- |
| Modelo de cenário (Megascans, Poly Haven, Tripo) | FBX, GLB ou OBJ com mapas de 2K a 8K | LOD até 20k triângulos, escala, tangentes, texturas reduzidas a 1024 (`tools\reduzir-textura.py`), AO multiplicado na cor → FBX → `tools\enviar-asset.ps1` | Sim |
| Material repetível (Poly Haven, ambientCG) | PNG 1K | Direto no `MaterialVariant`: cor, normal GL, aspereza e metal. Mapa ARM (Poly Haven): separar os canais | Não |
| Monstro e chefe (Tripo, Mixamo) | GLB ou FBX com skin | Limpar, dividir, 4 ossos por vértice → `auto_setup_avatar` (humanoide) ou FBX com ossos | Sim |
| Animação (Mixamo, Quaternius, Motifect, Rokoko) | FBX a 30 fps | Reajustar para o R15 → Animation Editor (importar FBX) → marcadores → publicar no Grupo | Sim |
| Textura de partícula (Kenney, RPicster, Screaming Brain) | PNG de 64 a 1024 | Direto em `ParticleEmitter`, `Beam` e `Trail` | Não |
| Flipbook (Unity Labs) | PNG/TGA (o EXR não entra) | Conferir a grade (2×2, 4×4, 8×8 ou Custom) e reduzir a 1024. Sequência solta vira grade com o `tools\montar-flipbook.py` (a fazer) | Não |
| Som (Kenney, Leohpaz, Sonniss) | WAV ou OGG (o Sonniss vem em até 96 kHz) | ffmpeg: 48 kHz, cortar o silêncio, normalizar → subir pelo Studio em lote | Não |
| Interface (Classic Dark Fantasy, Cinder) | PNG e SVG | PNG no tamanho em que aparece; SVG exportado para PNG; molduras em 9-slice | Não |
| Câmera de cena (nossa) | Câmera animada no Blender | `tools\exportar-camera.py` (a fazer) → ModuleScript em `src/shared/Cutscenes/` | Sim |

## VFX de Unity e Unreal: o que se aproveita

| Recurso da outra engine | É baseado em | No Roblox | Aproveita |
| --- | --- | --- | --- |
| Partícula de sprite (Shuriken, Niagara sprite) | Imagem e flipbook | `ParticleEmitter` com flipbook (2×2, 4×4, 8×8 ou Custom; modos Loop, OneShot, PingPong, Random; até 30 quadros por segundo) | A textura, sim |
| Ribbon e rastro | Imagem esticada | `Trail` (rastro de arma, projétil) ou `Beam` (raio, corrente, feixe entre 2 `Attachment`). `TextureMode`: Wrap, Static ou Stretch | A textura, sim |
| Partícula em malha (onda de choque, lasca, anel, cristal) | Malha | Não existe partícula em malha. `MeshPart` animada por script (tamanho, giro, transparência com `TweenService`) | A malha (via FBX), sim; o comportamento, não |
| Shader (dissolver, distorção, fresnel, refração, onda de calor) | Shader da engine | **Não existe.** Simular com flipbook, transparência em degradê, `Highlight` (contorno) e `ColorCorrection` | Não |
| Simulação de GPU (VFX Graph, fluido do Niagara) | Simulação | Não existe | Só renderizada como flipbook (Blender ou vídeo em fundo preto) |
| Decal projetado | Projeção | `Decal`/`Texture` presos a uma face (não envolvem curvas) | A textura, sim |
| Luz do efeito | Luz dinâmica | `PointLight`, `SpotLight` e `SurfaceLight` presas a um `Attachment`, **sem sombra** em efeito rápido | Ajustar |
| Pós-processamento | Volume de pós | `Bloom`, `ColorCorrection`, `ColorGrading`, `DepthOfField`, `Blur`, `SunRays` | Em parte |
| Tremor de câmera | Script ou blueprint | Script (RbxCameraShaker, MIT, em `07-cutscenes.md`) | Sim, refeito |

Por isso a categoria 01 só deu MÁXIMA a texturas e flipbooks: são a parte que sobrevive à troca de engine.

## Desempenho e celular

Números oficiais:

- A 60 fps, cada quadro tem **16,67 ms**. Como exemplo de base, o Roblox sugere **menos de 1.000 draw calls e de 1.000.000 de triângulos**. Não há número separado para celular.
- **Instancing:** malhas com o mesmo `MeshId` e o mesmo `SurfaceAppearance` são desenhadas de uma vez. Por isso, cada malha sobe **uma vez só** e é duplicada no Studio. Importar o mapa inteiro de uma vez pode dar IDs diferentes a malhas iguais.
- **`RenderFidelity`:** em Automatic (o padrão), a malha fica no detalhe máximo até 250 studs, no médio de 250 a 500 e no mínimo acima de 500. Performance força o mais leve.
- **`CollisionFidelity`:** Box é o que gasta menos memória. Objeto pequeno de cenário fica em Box, e enfeite fica com `CanCollide` desligado.
- **Streaming e LOD:** `StreamingEnabled` já vem ligado nos places novos. O **SLIM** troca modelos parados por versões mais leves de longe. Ele exige streaming, place publicado e Team Create, e não vale para modelo com Humanoid. O LOD de avatares em SLIM (`EnableSLIMAvatars`) é só para R15.
- **Sombras somem abaixo do nível de qualidade 4.** Luz pequena fica com `Shadows` desligado, e peça pequena ou distante com `CastShadow` desligado.
- **Partículas:** `Rate` vai até 400 por segundo, mas no celular o máximo é **100**. A vida máxima é de 20 s. No celular com pouca memória, os flipbooks são desligados, então **o efeito precisa continuar legível parado**. Partícula grande e transparente pesa (overdraw).
- A menor distância de visão, na qualidade mínima, é de 500 studs.

Proposta para o DARK:

| Regra | Por quê |
| --- | --- |
| Efeito de combate com `Emit(n)` em rajada; emissor contínuo com `Rate` de até 100 | Limite do celular |
| Poucas partículas grandes e bem desenhadas em vez de muitas pequenas transparentes | Overdraw |
| Uma textura de efeito reaproveitada em várias cores | Memória (o próprio Roblox recomenda) |
| Textura por tamanho: 256 (pequeno), 512 (médio), 1024 (chefe, jogador, peça grande) | Guia oficial e memória |
| Cenário em `RenderFidelity` Automatic, objetos distantes em Performance | LOD automático |
| Medir com o MicroProfiler (skill `rbx-perf-profiling`) e testar no Device Simulator (skill `rbx-device-simulator-lua`) na qualidade baixa | Ver flipbook, sombra e distância como no celular |

## Divergências na documentação (testar na prática)

| Ponto | O que a documentação diz | Como resolver |
| --- | --- | --- |
| Resolução máxima de textura | 4096 numa frase e 1024 em outra (avatar: 2048) | Subir **1 mapa de 2048** e ler o tamanho na `SurfaceAppearance`, como no teste do pipeline. Até lá, 1024 |
| Cota de áudio | Studio: 2.000 (verificada) e 100. Open Cloud: 100 (verificada) e 10 | Conferir no Creator Hub quanto resta para a conta e para o Grupo. Subir lotes pelo Studio |
| .glb | A Open Cloud aceita; o importador só lista .gltf | Seguir com FBX |
| Cota de imagens e malhas | Não informada | Sem limite conhecido; observar no primeiro lote grande |

## Testes grátis

Nenhum necessário: tudo desta categoria é do Roblox ou ferramenta livre já instalada (Blender, ffmpeg, Python).

## Lacunas

| Falta | Plano |
| --- | --- |
| Saber se a conta KANEXPRO9601 é verificada por documento | O Kainã confere nas configurações do Roblox (muda a cota de áudio e de vídeo) |
| `tools\montar-flipbook.py` | Fazer quando montar o primeiro poder (já previsto em `01-vfx.md`) |
| `tools\exportar-camera.py` | Fazer na primeira cena (já previsto em `07-cutscenes.md`) |
| Script de conversão de áudio em lote (ffmpeg) | Fazer junto com o primeiro lote de sons |
| Teste do emissivo | Uma runa ou cristal com máscara emissiva no Studio, antes de definir o padrão de brilho |
