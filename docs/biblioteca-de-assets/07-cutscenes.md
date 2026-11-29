# 07 · Cutscenes e cinemáticas

Pesquisado em 28/11/2026 (sessão 2). Documentação do Roblox lida nesse dia (páginas atualizadas em 24/11/2026); Mixamo e Fab conferidos pelo Chrome logado; plugins pela API da Creator Store; Tripo pela documentação de desenvolvedor (developers.tripo3d.ai).

Complementa a categoria 02 (golpes, esquivas e reações de combate). Aqui ficam câmera, entrada de chefe, rosto, execuções, vitória, derrota, transformação e troca de fase.

## Resumo em 4 linhas

1. **Não existe pacote de cutscene pronto para o Roblox.** A cena é montada com câmera por script, animações, VFX (01), som (03) e pós-processamento. O Animation Editor **não anima câmera**. O Moon Animator 2, que anima, é **pago** (US$ 19,99). Vídeo pré-gravado custa **2.000 Robux por envio**. Caminho: **câmera animada no Blender e exportada para um módulo nosso em `src/`**.
2. **Animações de cena grátis existem.**
   - **Mixamo:** rugidos, gritos de guerra, provocações, ~35 mortes (inclusive por espada), ajoelhar, rezar, levantar, vitória, derrota, aterrorizado.
   - **Fab:** **Motifect Injured & Exhausted** (30: mancar, cair, rastejar ferido), Motifect Emotes (30), 31 capturas avulsas da Animation Shopee (esfaqueado, cortar a garganta, morrer de joelhos) e poses de cadáveres.
3. **Rosto:** o Roblox só anima rosto em **cabeça dinâmica** (FACS). O Avatar Setup gera esse rosto para humanoide de proporção normal. Monstro deformado ganha um **osso de mandíbula** no Blender (para rugir). Humano em bloco quase sempre usa elmo: a expressão vem do corpo.
4. **Criatura não humanoide:** o Tripo só tem "andar" pronto para quadrúpede, inseto e serpente. Entrada, rugido e troca de fase de criatura são animados no Blender. **Execução em par** (atacante e vítima) também, como já previsto na 02.

## Como o Roblox faz cena cinematográfica (o que importa)

| Regra | O que significa para o DARK |
| --- | --- |
| Câmera: `CameraType = Scriptable`, depois `CFrame` e `FieldOfView` (1 a 120, padrão 70) a cada quadro. Atualizar `Focus` (o detalhe do mundo depende dele) | Toda câmera de cena é código nosso. Nada de câmera "animada" pelo editor |
| Animation Editor: "só anima rigs" (ossos e MeshParts) | Câmera vem do Blender como tabela de quadros (ou como um osso de um rig invisível) |
| Pós-processamento: `DepthOfFieldEffect`, `BlurEffect`, `ColorCorrectionEffect`, `ColorGradingEffect`, `BloomEffect`, `SunRaysEffect`. Em `Lighting` vale para todos; dentro da `Camera`, só para aquele jogador | Cena roda **no cliente de cada jogador**, com foco e cor só para quem está vendo |
| Rosto: `FaceControls` com valores FACS de 0 a 1; editor de rosto (botão Face) no Animation Editor; animação de rosto **não se importa**, é feita no Studio | Rosto animado só em cabeça dinâmica, feito ou capturado dentro do Studio |
| Captura de Rosto (beta): webcam, até 60 s, cabeça compatível | O Kainã pode gravar o rosto de um NPC ou monstro humanoide de graça |
| Avatar Setup: gera rosto (FACS, olhos e boca) só em humanoide de 2 braços, 2 pernas, tronco e cabeça; cabeça até 4.000 triângulos; olhos, dentes e língua em peças separadas; sem membros desproporcionais | Serve para morto-vivo, cavaleiro corrompido, vampiro. Não serve para chefe deformado |
| Corpo **não tem formas de transformação** (morph): só ossos | Transformação = VFX forte + troca de modelo no pico + ossos crescendo |
| `VideoFrame`: até 5 min, conta verificada 13+, **2.000 Robux por envio** | Fora: custa Robux. Toda cena é feita dentro do jogo |
| Marcadores de animação (`KeyframeMarker`) | Disparam som, VFX e tremor de câmera no quadro certo (o mesmo sistema do combate) |

## Catálogo

Notas de 0 a 10: **V** qualidade · **T** técnica · **R** Roblox · **S** soulslike · **L** licença clara · **C** custo-benefício.

### Prioridade MÁXIMA

| Asset | Conteúdo | Formato | Licença | Roblox | V T R S L C |
| --- | --- | --- | --- | --- | --- |
| **Sistema de cena próprio** (câmera do Blender + módulo em `src/client`) | Câmera animada no Blender (posição, rotação, lente) exportada quadro a quadro para um ModuleScript; um tocador que move a câmera, dispara marcadores (som, VFX, tremor), deixa pular e devolve o controle | Python no Blender → Luau | Nosso | Direto. Passo a passo abaixo | 8 8 10 10 10 10 |
| **[Mixamo](https://www.mixamo.com/#/?page=1&type=Motion)**: animações de cena | **Entrada e ameaça:** Rugido, Rugido Mutante, Grito de Zumbi, Provocação em Pé Grito de Guerra, Provocação com Soco no Peito, Ameaçador, Músculos Mutantes Flexionando. **Troca de fase:** Aprimoramento da Espada Grande, Aprimoramento de Espada e Escudo (o "carregar poder"), Ajoelhar-se, Levantando-se. **Morte e derrota:** ~35 mortes (Morte de Espada e Escudo, Morte por Espada de Duas Mãos, pela frente, pelas costas, de joelhos), Derrotado. **Vitória:** Vitória, Victory Idle, Saudação, Curva Formal Rápida. **Reações:** Aterrorizado, Assustado, Surpreso, Gesto de Raiva, Olhar ao Redor, Orando. **Execução:** Esfaqueamento, Assassinato Brutal, Golpe Duplo de Adaga | FBX (binário, 30 fps, sem skin) | Mesmos termos da 02: grátis com conta Adobe, **uso comercial em jogos**, proibido redistribuir solto | Reajuste para o R15 (02) ou direto no monstro humanoide | 8 7 7 9 9 10 |
| **[Motifect Injured & Exhausted](https://www.fab.com/listings/76ca1f84-1b3e-4b66-8157-c25002890676)** (Fab) | **30 animações** de estado ferido: mancar, segurar ferimento, desabar, rastejar ferido, respirar pesado. Prévia de cada clipe no site da Motifect | FBX, 30 fps, esqueleto humanoide | Fab: faixas **Individual e Profissional grátis**. A descrição fala em "uso comercial em projetos Unreal"; a licença do Fab vale para o arquivo FBX | Reajustar (mesmo caminho do Motifect Combat da 02) | 7 7 7 9 8 9 |

### Prioridade ALTA

| Asset | Conteúdo | Formato | Licença | Roblox | V T R S L C |
| --- | --- | --- | --- | --- | --- |
| [Dead Bodies Sitting & Lying Poses](https://www.fab.com/listings/63ed216a-416f-4337-a2a9-0a3ba69aa6f2) (nikoff, Fab) | Poses paradas de captura real: corpos deitados de costas e de bruços, sentados escorados na parede | FBX (+ Unreal) | Fab: **Individual grátis** (Profissional é pago: vale enquanto o faturamento for menor que US$ 100 mil por ano) | Pose parada no R15 em bloco ou no morto-vivo: cadáveres no cenário contam a história do lugar | 7 7 7 9 8 9 |
| Animation Shopee (Fab, 31 grátis avulsas; ex.: [Cutting the throat](https://www.fab.com/listings/fe4c96a6-5461-4258-9241-dba837d6439c), [Stabbed](https://www.fab.com/listings/c3ea8d07-e05e-45fe-a560-3dd0a20bf8c5)) | Capturas reais avulsas. Servem: **Cutting the throat** (execução, atacante), **Stabbed** (vítima), **Dying**, **kneel down and dead**, Lying on the floor, hung onto something, Celebrating victory, Disappointed | FBX, 30 fps, 65 ossos | Fab: Individual e Profissional grátis (conferido em 5 delas) | Reajustar. Só o lado do atacante na execução: a vítima vem de outra animação | 6 7 7 8 9 9 |
| [Motifect Emotes & Social](https://www.fab.com/listings/9b07a055-d31d-41fc-96f6-c86f4aed7ae2) (Fab) | 30 gestos: acenar, apontar, curvar-se, concordar, negar, **poses de vitória** | FBX, 30 fps | Igual ao Injured | NPCs do Elo e da vila, vitória sobre chefe | 6 7 7 6 8 9 |
| [Realistic Acting Animation Mocap Pack](https://www.fab.com/listings/b07dd992-3ef4-45d0-a6b8-47cddbaed25b) (Mocap.in, Fab) | 9 animações de atuação com emoção e linguagem corporal | FBX | Fab: **Individual grátis** (Profissional pago) | Conversas e cenas de NPC | 6 7 7 6 8 8 |
| [RbxCameraShaker](https://github.com/Sleitnick/RbxCameraShaker) (Sleitnick) | Tremor de câmera com predefinições (impacto, explosão, terremoto, câmera na mão) | Luau (módulo) | **MIT** | Direto no cliente. Rugido, passo de chefe gigante, golpe pesado | 7 8 10 8 10 10 |
| Rosto no Studio: editor de rosto + **Captura de Rosto** (webcam) | Expressão e fala em cabeça dinâmica | Dentro do Studio | Ferramenta do Roblox, grátis | Só cabeça dinâmica (Avatar Setup em humanoide) | 6 7 10 6 10 10 |

### Prioridade COMPLEMENTAR

| Asset | Observação |
| --- | --- |
| Tripo `anim retarget`, presets bípedes | Mais de 100 prontos (afraid, angry, bow, cast_a_spell, cheer, defeat, frightened, hurt, look_around…), **10 créditos por animação**; esqueleto 25 créditos, conferência grátis. Só vale para monstro gerado no Tripo que não passe pelo Mixamo. Criaturas não humanoides só têm "andar" (quadruped, hexapod, octopod) e "marchar" (serpentine, aquatic) |
| [CMU Motion Capture Database](https://mocap.cs.cmu.edu/) | Pode entrar em produto vendido; **proibido revender os dados**, mesmo convertidos. Pede o crédito "obtained from mocap.cs.cmu.edu". Qualidade crua (mãos e dedos dos pés com ruído). BVH vem de sites externos |
| [ActorCore grátis](https://actorcore.reallusion.com/3d-motion/free) (Reallusion) | 33 animações do dia a dia; licença Standard permite jogos e exportação, mas exige **conta nova** (até 10 downloads grátis por dia). Não compensa agora |
| Rokoko Video (plano Starter grátis) | 30 s de vídeo por mês, só FBX. Os termos dizem que o resultado é do usuário, mas não falam claramente em uso comercial. A captura de vídeo do Roblox (02) faz o mesmo sem limite |
| Rokoko Ultimate mocap pack (já na 02) | Poses de super-herói e magia servem de base para "carregar poder" e transformação |
| MCP `generate_animation` (já na 02) | Testar para gestos simples de NPC |

### Descartados

| Asset | Motivo |
| --- | --- |
| Moon Animator 2 (US$ 19,99, em promoção) e Shotline (US$ 9,99) | Pagos. Bons (Shotline anima câmera, luz, som e legenda numa linha do tempo), mas compra só com autorização do Kainã |
| "Moon Animator 2 [CRACKED]" na Creator Store | Pirataria |
| Plugins grátis de cutscene da Creator Store (ICan's Cutscene, descontinuado, e outros) | Código de terceiros sem licença clara; o módulo próprio é pequeno |
| Vídeo pré-gravado (`VideoFrame`) | 2.000 Robux por envio |
| Bandai Namco Research Motion Dataset | **CC BY-NC**: proíbe uso comercial |
| FREE Dramatic Death (Darkania, CC BY), Camera Shakes Free Pack (Boom-E), ActorCore Sample Motions, MoCap Online Free | Só Unreal |

## Como montar cada momento do briefing

Regra de ritmo (souls-like): cena curta (5 a 10 s), **sempre pulável**, e o jogador volta com controle total. Troca de fase acontece **dentro da luta**, sem tirar a câmera do jogador.

| Momento | Como fazer |
| --- | --- |
| **Entrada de chefe** | Câmera do Blender (3 ou 4 tomadas) + animação de entrada (humanoide: Mixamo Rugido, Grito de Guerra, Ameaçador; criatura: Blender) + nome na barra de chefe (06) + música do chefe (03) + tremor (CameraShaker) + poeira e névoa (01). Servidor deixa o chefe parado e invulnerável até a cena acabar |
| **Entrada de criatura gigante** | Câmera baixa olhando para cima, lente mais fechada, tremor a cada passo (marcador na animação), rugido com osso de mandíbula feito no Blender |
| **Apresentação de personagem (NPC)** | Câmera curta sobre o ombro + gesto (Motifect Emotes, Mixamo Saudação, Curva Formal) + caixa de diálogo (06) |
| **Transformação** | Sem morph no Roblox: VFX forte (01) + clarão (`ColorCorrection`) + troca de modelo no pico do clarão + ossos crescendo na animação |
| **Mudança de fase** | Chefe se ajoelha ou "carrega poder" (Mixamo Aprimoramento, Ajoelhar-se), grito, aura de VFX, música muda, cor da cena muda; 2 a 4 s, sem cortar a câmera |
| **Câmeras cinematográficas** | Sistema de cena próprio (abaixo) + profundidade de campo (`DepthOfFieldEffect`) na câmera do jogador |
| **Animação facial e expressões** | Monstro humanoide com cabeça dinâmica: rosto pelo Avatar Setup + editor de rosto ou Captura de Rosto. Criatura deformada: osso de mandíbula. Humano em bloco: elmo ou rosto fixo; emoção pelo corpo |
| **Movimentação corporal e reações** | Mixamo (Aterrorizado, Assustado, Gesto de Raiva), Motifect Injured, Realistic Acting |
| **Execução** (golpe pelas costas, contra-ataque) | Par atacante + vítima animado no Blender com o mesmo tempo: atacante do Mixamo (Esfaqueamento, Assassinato Brutal) ou Animation Shopee (Cutting the throat); vítima da Animation Shopee (Stabbed, kneel down and dead) ou Mixamo (mortes). Câmera aproxima por 1 s, opcional |
| **Vitória** | Chefe cai (morte do Mixamo ou do Blender) + câmera lenta simulada (câmera recuando devagar) + texto próprio na tela + som de vitória (03); jogador em pose (Mixamo Vitória ou Motifect Emotes) |
| **Derrota** (morte do jogador) | Morte do Mixamo pela direção do golpe + Motifect Injured (desabar) + tela de morte **com texto e som nossos** (nada copiado de outro jogo) + volta à Âncora |
| **Cenário que conta história** | Cadáveres em pose (Dead Bodies), NPC morrendo encostado (Motifect Injured) |

## Câmera do Blender para o Roblox (passo a passo)

1. **Blender:** importar o cenário (ou uma versão simples dele) e o chefe na mesma escala (1 m = 1 stud, `pipeline-3d.md`). Animar a câmera a 30 fps: posição, rotação e distância focal.
2. **Exportar:** um script Python nosso (`tools/exportar-camera.py`, a criar) grava cada quadro como posição, rotação e campo de visão **vertical** em graus num ModuleScript em `src/shared/Cutscenes/`. Converte o eixo Z para cima do Blender no Y para cima do Roblox.
3. **Animações do chefe e do cenário** saem do mesmo arquivo do Blender, começando no mesmo quadro 0, e são publicadas no Grupo.
4. **Tocador** (`src/client`, a criar):
   - Põe `CameraType = Scriptable` e interpola os quadros no `RenderStepped`.
   - Dispara os marcadores: som, VFX e tremor.
   - Mostra faixas pretas e o botão "pular".
   - No fim, devolve a câmera ao jogador.
5. **Servidor:** avisa o início da cena, segura o chefe (parado e invulnerável) e libera a luta quando todos terminam ou pulam.

## Testes grátis

Nenhum necessário. Moon Animator 2 e Shotline são pagos (não vi teste grátis). O plano grátis do Rokoko Video é permanente, mas limitado e desnecessário.

## Lacunas

| Falta | Plano |
| --- | --- |
| Entrada, rugido e troca de fase de criaturas não humanoides | Animação à mão no Blender (o Tripo só tem andar). Se ficar lento demais, o Cascadeur Indie (pago, 02) é o candidato, só com autorização |
| Execuções em par | Blender, sincronizando atacante e vítima |
| Rosto de monstro deformado | Osso de mandíbula e pálpebras no Blender, sem FACS |
| Exportador de câmera e tocador de cena | Escrever quando o primeiro chefe estiver pronto (código, fase de programação) |
