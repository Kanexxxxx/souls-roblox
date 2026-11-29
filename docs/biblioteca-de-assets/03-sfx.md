# 03 · SFX e áudio (efeitos, ambiente e música)

Pesquisado em 28/11/2026 (sessão 2). Licenças conferidas na página de cada fonte nesse dia; a biblioteca do Roblox foi conferida pela Creator Store no Chrome logado.

## Resumo em 4 linhas

1. **A maior fonte grátis já está dentro do Roblox:** mais de 100 mil efeitos e músicas profissionais licenciados, das contas **ProSoundEffects** (efeitos) e **APMOfficial** (música). Usa-se pelo ID, sem baixar, sem gastar cota de upload. Servem só dentro do Roblox, que é o nosso caso.
2. **Para editar e montar camadas** (o som único de cada chefe e de cada poder) precisamos de arquivos: Kenney (CC0), Leohpaz (grátis, uso comercial) e a amostra do Sonniss GDC 2026 (profissional, sem crédito).
3. **Áudio de outros usuários na Creator Store não serve:** muito é som tirado de anime e de outros jogos (achamos Bayonetta e Bleach na busca). Risco de direito autoral e de sumir do jogo.
4. **Falta no grátis:** tema musical próprio de cada chefe e a "voz" única de cada chefe. Plano: camadas de vozes de criatura com efeitos do Roblox; música própria depois.

## Como o Roblox toca áudio (o que importa)

| Regra | O que significa para o DARK |
| --- | --- |
| Upload: .mp3, .ogg, .wav ou .flac; até **20 MB**, **7 min** e **48 kHz** | Converter WAV grande (96 kHz do Sonniss) para 48 kHz antes de subir |
| Cota: **2.000 áudios por 30 dias** com a conta verificada por documento; **100** sem verificar | Os sons do DARK passam de 100. Conferir se a conta KANEXPRO9601 é verificada. **Pela Open Cloud a cota é menor** (100 verificada / 10 sem): subir lotes pelo Studio (`08-compatibilidade.md`) |
| Todo som nosso vai para o **Grupo 563418151** e fica privado | Nunca publicar na Creator Store (as licenças do Sonniss, do Pixabay e do Leohpaz proíbem distribuir o arquivo solto) |
| API de áudio nova: `AudioPlayer` → `AudioEmitter` (som 3D) e `AudioListener`; efeitos `AudioReverb`, `AudioEqualizer`, `AudioCompressor`, `AudioPitchShifter`, `AudioDistortion`, `AudioEcho`, `AudioFilter`, `AudioFader` | Dá para montar som em camadas e mudar o tom no próprio jogo, até com os sons da biblioteca do Roblox que não podemos baixar |
| `SoundService.AmbientReverb` (Cave, StoneCorridor, ConcertHall, Arena…) | Caverna e catedral ganham eco certo sem som extra |
| Sincronizar com a animação | O `KeyframeMarker` da animação dispara o som: zunido no fim da preparação, impacto quando o dano confirma |
| Passos por material | `Humanoid.FloorMaterial` escolhe a lista: pedra (Rock, Slate, Cobblestone), madeira (WoodPlanks), lama (Mud), grama (Grass, LeafyGrass), neve e gelo |
| Evitar repetição | 3 a 5 variações de cada som e tom sorteado de ±5 a 8% |
| Celular | Efeito 3D em mono; música e ambiente em estéreo; limitar sons ao mesmo tempo |

## Catálogo

Notas de 0 a 10: **V** qualidade · **T** técnica · **R** Roblox · **S** soulslike · **L** licença clara · **C** custo-benefício.

### Prioridade MÁXIMA

| Asset | Conteúdo | Formato | Licença | Roblox | V T R S L C |
| --- | --- | --- | --- | --- | --- |
| **Biblioteca licenciada do Roblox**: contas [ProSoundEffects](https://create.roblox.com/store/audio?keyword=creature%20roar) e APMOfficial (e DistrokidOfficial para música) | Mais de 100 mil efeitos e músicas profissionais. Achados no teste: "Armor Metal Clanks", "Creature Roar Constant Deep Throat", "Heavenly Presence Eerie Choir" (coral sinistro), "Cinematic Tension", "Tales Of Fate", "The Ordeal of Boiling" (música tensa de 2 a 3 min) | Asset do Roblox (não se baixa) | Grátis para usar em experiências do Roblox (docs de áudio do Roblox) | **Usa direto pelo ID.** Na Toolbox, conferir que o criador é ProSoundEffects, APMOfficial ou DistrokidOfficial | 8 9 10 8 9 10 |
| [Kenney: RPG Audio](https://kenney.nl/assets/rpg-audio), [Impact Sounds](https://kenney.nl/assets/impact-sounds), [UI Audio](https://kenney.nl/assets/ui-audio), [Interface Sounds](https://kenney.nl/assets/interface-sounds) | 50 de RPG (passos, armas, objetos) + 130 impactos + 50 de interface + Interface Sounds (quantidade não conferida) | Áudio (formato a conferir no ZIP) | **CC0** | Direto | 6 8 9 6 10 9 |
| [Leohpaz: RPG Essentials SFX Free](https://leohpaz.itch.io/rpg-essentials-sfx-free) | 48 sons: **magia por elemento** (fogo, gelo, trovão, água, vento, terra, veneno, carregar), cura e buff, passos, pulo, ataque, corte, garra, mordida, bloqueio, morte de inimigo, interface. ZIP de 15 MB | Áudio (formato não dito na página) | Pague o quanto quiser. **Uso comercial liberado**, crédito opcional; proibido vender ou redistribuir o pacote | Direto | 6 8 9 7 9 9 |
| [Sonniss GDC 2026](https://gdc.sonniss.com/) (amostra) | 347 arquivos de 122 bibliotecas profissionais, 2 a 4 de cada. **Uns 70 servem ao DARK:** vozes de criaturas mortas-vivas (Humanoid Creatures Vol 4, Vox Bestiae), **gritos de esforço humano** (Vox Hominis, Cinematic Fight), armas (Melee Weapons 2, Historical Weapons 2), zunidos e impactos elementais, gelo, magia (Emotion and Magic, Fantasy Game 2), texturas sinistras, ambientes assombrados, metal gemendo, vento, chuva e tempestade, sinos de igreja, fogueira, impactos colossais, dinossauros (base de rugido) | WAV, **7,47 GB** em 5 ZIPs ([lista dos arquivos](https://docs.google.com/spreadsheets/d/1MkoGwA6FfgNXhye9wLnY0gNLvjEp4H2iYXM1YxMI6Qs/edit?usp=sharing)) | Licença Sonniss 2.0: **uso comercial, sem crédito**, para sempre; proibido distribuir o som solto ou em pacote; proibido treinar IA | Converter para 48 kHz. Baixar **fora** do `Drive-DARK` e copiar só os úteis | 9 7 8 9 8 8 |

### Prioridade ALTA

| Asset | Conteúdo | Formato | Licença | Roblox | V T R S L C |
| --- | --- | --- | --- | --- | --- |
| [Leohpaz: Minifantasy Dungeon Audio](https://leohpaz.itch.io/minifantasy-dungeon-sfx-pack) | 62 efeitos (baús, portas, combate de humano e orc, passos em pedra, espada acerta e erra) + **2 músicas de masmorra** (exploração e batalha) | ZIP de 5 MB (efeitos) e 25 MB (música) | Pague o quanto quiser; uso comercial; crédito opcional; proibido redistribuir | Direto | 6 8 9 7 9 9 |
| [Scott Buckley](https://www.scottbuckley.com.au/library/) (música) | Orquestral sombria: "Eyes In The Void" (marcha gótica), "Katabasis I", "Anabasis I" (cordas sombrias), "Penumbra", "Song Of The Forge" (marcha com coral) | Áudio (formato a conferir) | **CC BY 4.0: crédito no jogo** ([tabela de licença](https://www.scottbuckley.com.au/library/licensing/) marca jogos como liberado). Sem crédito, US$ 75 AUD por faixa | Subir no Grupo, privado | 9 8 8 9 8 8 |
| [Freesound](https://freesound.org/) (só CC0 e CC BY) | Qualquer som específico que faltar | Formato original do autor | Licença **por som**: filtrar CC0; CC BY pede crédito; **nunca** NC | Direto | 7 7 8 7 7 8 |
| [Pixabay: efeitos](https://pixabay.com/sound-effects/) | Grande acervo geral | Formato a conferir | Pixabay: uso sem crédito; proibido distribuir o arquivo solto | Direto | 6 7 8 6 8 8 |

### Prioridade COMPLEMENTAR (só se faltar)

| Asset | Por que não é ALTA |
| --- | --- |
| [Sonniss GDC 2015 a 2024](https://sonniss.com/gameaudiogdc/) | Bibliotecas completas, mesma licença, mas cada ano tem de 9 a 48 GB e só vem inteiro. Baixar um ano só quando um som faltar e a lista dele confirmar que tem |
| [Shapeforms Audio Free](https://shapeforms.itch.io/shapeforms-audio-free-sfx) | 180 sons, quase tudo ficção científica e interface (talvez "Arcane Activations" sirva para magia). Licença completa num arquivo à parte, não lido |
| Mixkit e ZapSplat | Licença não conferida (o texto do Mixkit não carregou; o ZapSplat bloqueou o leitor). Conferir pelo Chrome antes de usar |
| Biblioteca de efeitos do Higgsfield | Existe no conector; licença e custo não conferidos |

### Descartados

| Fonte | Motivo |
| --- | --- |
| Áudio de outros usuários na Creator Store | Muito som tirado de anime e de jogos; pode ser removido e sumir do DARK |
| Qualquer som com licença NC (não comercial) | O DARK pode ganhar dinheiro |
| Little Robot Sound Factory | Página do itch.io fora do ar (404) |

## De onde vem cada som

### Combate

| Som | Fonte |
| --- | --- |
| Zunido de espada (leve e pesada) | ProSoundEffects; Sonniss Melee Weapons 2, Historical Weapons 2, Elemental Mutation Whooshes |
| Metal em metal, golpe em armadura, escudo | ProSoundEffects ("Armor Metal Clanks"…); Kenney Impact Sounds |
| Gritos de esforço do personagem | Sonniss Vox Hominis e Cinematic Fight |
| Passos (pedra, madeira, lama, grama) | ProSoundEffects; Kenney RPG Audio; Leohpaz (pedra) |
| Rugido e respiração de criatura | Sonniss Humanoid Creatures Vol 4, Vox Bestiae, Dinosaurs; ProSoundEffects ("Creature Roar…") |

### Poderes (7 momentos: carregar, ativar, lançar, deslocar, impactar, explodir, dissipar)

| Elemento | Fonte base | Camada para dar identidade |
| --- | --- | --- |
| Fogo | Leohpaz (fogo); ProSoundEffects; Sonniss Campfire | Grave com `AudioDistortion` |
| Gelo | Sonniss "100 kHz Designed Ice"; Leohpaz (gelo) | Tom alto com `AudioPitchShifter` |
| Raio | Leohpaz (trovão); Sonniss Arc; ProSoundEffects | Estalo + trovão distante |
| Sombra | Sonniss Sinister Textures 4 e 5, Moaning Metal, The Death Whistle, Ghostly Presences | `AudioReverb` longo |
| Sagrado | ProSoundEffects "Heavenly Presence Eerie Choir"; Sonniss Church Bells | Coral + sino |
| Necromancia e invocação | Sonniss Humanoid Creatures Vol 4 + Sinister Textures | Vozes em tom baixo |
| Portal e escudo mágico | Sonniss Air Designed; ProSoundEffects | Zumbido em laço |
| Transformação e golpe especial de chefe | Sonniss Cinematic Horn Braams, Effective Trailer Booms, Colossal Impacts | Grave + silêncio antes do golpe |

### Ambiente

| Lugar | Fonte |
| --- | --- |
| Caverna e masmorra | ProSoundEffects; Sonniss Haunting Ambiences 3 e 5, Strange Game Ambient Loops 3; Leohpaz Dungeon; `AmbientReverb = Cave` |
| Vento, chuva e tempestade | Sonniss Extreme Winds, Chimney Wind, Interior Wind Rain and Storms, Stormy Night Ambience, Back Garden Storm |
| Fogo (tochas, Âncora) | Sonniss Campfire e Campfire Ambisonic; ProSoundEffects |
| Catedral | ProSoundEffects (buscar "church interior") + Sonniss Church Bells + `AmbientReverb = ConcertHall` |
| Interface e menus | Kenney UI Audio e Interface Sounds; Leohpaz; Sonniss User Interface e Hybrid Game & UI |

### Música

| Uso | Fonte |
| --- | --- |
| Exploração e tensão | APMOfficial (busca "dark", "cinematic tension"); Scott Buckley (crédito) |
| Masmorra | Leohpaz Dungeon (2 faixas) |
| Chefes | **Lacuna**: tema próprio para cada chefe. Até lá, APMOfficial com troca de faixa por fase (`AudioFader` para a transição) |

## Identidade sonora de chefe (receita)

Cada chefe tem um kit: 1 voz base (criatura do Sonniss ou do ProSoundEffects) com tom próprio, 1 material (metal, osso, pedra, carne), 1 som de assinatura que avisa o golpe mais perigoso e a música por fase. O aviso sonoro vem **antes** do golpe: é o que deixa o chefe justo.

## Testes grátis

Nenhum necessário para áudio. Gerador de som por IA (ElevenLabs e parecidos) é pago e fica para depois, só com autorização do Kainã.
