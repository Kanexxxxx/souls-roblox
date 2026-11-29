# 02 · Animações de combate

Pesquisado em 28/11/2026 (sessão 2). Licenças e conteúdo conferidos na página de cada fonte nesse dia (Mixamo e Fab pelo Chrome logado).

## Resumo em 4 linhas

1. **O Mixamo é a base:** grátis, uso comercial liberado e com os pacotes que um souls-like pede (Espada e Escudo, Espada Grande, Machado, Magia, Criaturas, Zumbis). São 38 pacotes; uns 13 servem ao DARK.
2. **Quaternius (CC0) e Motifect (Fab, grátis) completam o que o Mixamo não tem bem:** combos separados golpe a golpe, esquivas, bloqueios, quedas e reações a golpe.
3. **Nada vem pronto para o R15 em bloco.** Toda animação passa pelo Blender (reajuste do esqueleto para o R15) e depois pelo Animation Editor do Roblox. Animação no Roblox **não tem root motion**: o golpe é "no lugar" e o script move o personagem.
4. **Faltam no grátis:** parry com contra-ataque e golpe pelas costas (são animações em par, feitas à mão), o moveset do Shinobi (katana e adagas duplas), a montaria e os golpes dos chefes. Plano: captura de vídeo do Roblox (grátis), ajuste no Blender e o Tripo para criaturas.

## Como o Roblox toca animação (o que importa)

| Regra | O que significa para o DARK |
| --- | --- |
| A animação precisa pertencer ao dono do jogo | Toda animação é publicada no **Grupo 563418151**. Animação de outra pessoa ou da Creator Store não toca |
| Sem root motion | Baixar a versão **in place** (no lugar) quando houver. O avanço do golpe e o rolamento são feitos por script (`LinearVelocity` no `HumanoidRootPart`) |
| Marcadores no tempo (`KeyframeMarker`, `GetMarkerReachedSignal`) | Marcam o início e o fim do dano, a janela de invencibilidade do rolamento e o ponto de cancelar. É assim que o combate fica justo |
| Prioridades (Core, Idle, Movement, Action, Action2 a Action4) | Ataque e esquiva em Action; reação a golpe em Action2 ou acima, para interromper o ataque |
| R15 = 15 peças ligadas por Motor6D | O jogador e os humanos (em bloco) usam isso. Monstros e chefes orgânicos usam malha com ossos (`Bone`), que aceita qualquer esqueleto |
| Importar FBX com animação | Animation Editor → Importar → de animação FBX. Os nomes dos ossos do FBX precisam bater com os do rig |

## Catálogo

Notas de 0 a 10: **V** visual · **T** técnica · **R** Roblox · **S** soulslike · **L** licença clara · **C** custo-benefício.

### Prioridade MÁXIMA (baixar)

| Asset | Conteúdo | Formato | Licença | Roblox | V T R S L C |
| --- | --- | --- | --- | --- | --- |
| [Mixamo (Adobe)](https://www.mixamo.com/#/?page=1&type=MotionPack): pacotes de combate | **Espada e Escudo (49)**, **Pro Espada e Escudo (51)**, **Espada Grande (51)**, **Pro Machado de Combate (47)**, **Mágico Profissional (56)**, Feitiços Mágicos (13), Locomoção Mágica (16), Ação e Aventura (22: rolamentos e saltos), Masculino Ferido (20: andar ferido), Criaturas (19), NPCs de Criaturas (12), Zumbi Assustador (12), Zumbis Não Tão Assustadores (24). Total: ~392 animações | FBX (escolher: binário, 30 fps, sem skin, "in place" quando aparecer) | Grátis com conta Adobe. **Uso comercial liberado** em jogos; **proibido** redistribuir os arquivos soltos | Reajustar para o R15 no Blender (passo a passo abaixo) | 8 7 7 9 9 10 |
| [Quaternius: Universal Animation Library 2](https://quaternius.com/packs/universalanimationlibrary2.html) (versão Standard) | Parte grátis de 130+ animações: **combos de 3 e 4 golpes, separados golpe a golpe com a recuperação** (bom para encadear ataques), corpo a corpo armado, parkour, zumbi | FBX, GLB (o .blend é da versão paga) | **CC0**, sem crédito | Rig humanoide universal: reajustar para o R15. Vem com e sem root motion | 7 9 8 8 10 10 |
| [Quaternius: Universal Animation Library](https://quaternius.com/packs/universalanimationlibrary.html) (versão Standard) | Parte grátis de 120+ animações: locomoção, combate, mortes | FBX, GLB | **CC0** | Igual à UAL 2 | 7 9 8 6 10 10 |
| [Motifect Combat Motion Pack](https://www.fab.com/listings/af87dd66-962e-4079-8e2e-6ec665818c90) (Fab) | **40 animações**: socos, chutes, **bloqueios, esquivas**, estocadas, golpes de espada, combos, **reações a golpe, quedas** e posturas de combate. Prévia de cada clipe em [motifect.io/en/packs/combat](https://motifect.io/en/packs/combat) | FBX, 30 fps | **Fab Standard, faixa Individual grátis** (vale para quem fatura menos de US$ 100 mil por ano) | Esqueleto humanoide: reajustar | 6 7 7 8 9 9 |

### Prioridade ALTA

| Asset | Conteúdo | Formato | Licença | Roblox | V T R S L C |
| --- | --- | --- | --- | --- | --- |
| [KinemIQ](https://kinemiq.app/free-game-animations/) | **460 clipes** num visualizador no navegador: 68 ataques (golpes de espada, combos), 64 posturas (segurar espada, guarda), **28 bloqueios e esquivas** (espada, escudo, rolamento), reações a golpe, morte | FBX, GLB ou BVH; com root motion ou no lugar | Mistura: 175 **CC0** (Quaternius), 170 **CC BY 4.0** (100STYLE) e 115 **CC BY 3.0** (ACCAD). Os CC BY pedem **crédito** (o crédito vem dentro do arquivo). Conta grátis a partir da 2ª exportação | Um só esqueleto para todos: um mapeamento de reajuste serve para tudo | 7 8 7 7 8 9 |
| [Rokoko: Ultimate mocap pack](https://www.rokoko.com/resources/download-263-rokoko-motion-capture-assets) | **263 animações de captura real**, que incluem os pacotes grátis de luta (13), artes marciais (6), zumbi (12), magia, super-herói e poses paradas | FBX, esqueleto do Mixamo, 30 fps | Página diz uso **comercial liberado**; crédito e redistribuição não citados. Formulário de cadastro (conta já logada no Chrome) | Mesmo caminho do Mixamo | 8 8 7 6 8 9 |
| [Kevin Iglesias: Human Melee Animations FREE](https://kevdev.itch.io/human-melee-animatons-free) | 94 arquivos (masculino e feminino): **postura de combate para cada tipo de arma**, 1 ataque de mão direita, 1 de mão esquerda, 1 de duas mãos, 1 de haste, 1 de escudo, reação a golpe, morte, corrida em 8 direções | FBX + arquivo do Blender, 12 MB | **A página não diz a licença.** Pague o quanto quiser (pode ser zero). Conferir com o autor antes de usar | Humanoide (Unity/Godot/Unreal) | 8 8 7 8 4 9 |
| [Animaster: Free Animation Pack](https://www.fab.com/listings/542135c0-074c-4710-aab8-2accf3cacd03) (Fab) | **15 poses paradas de NPCs medievais**: guarda, ferreiro, ladrão, mago, lojista, prisioneiro, zumbi | FBX (esqueleto do UE5) | **CC BY** (crédito) | Reajustar. Ótimo para vilas e o Elo | 7 7 6 8 8 8 |
| Mixamo: pacotes de apoio | Pro Arco Longo (39), Gestos Básico (15: emotes), Locomoção (12), Capoeira (39: base de chutes e acrobacias do Shinobi) | FBX | Igual ao Mixamo | Igual | 7 7 7 6 9 9 |
| [Captura de animação do Roblox](https://create.roblox.com/docs/pt-br/animation/capture) | Transforma **vídeo** (.mp4/.mov, uma pessoa, uma tomada de até 15 s, câmera parada) em quadros-chave do **R15**. Ligar em Arquivo → Recursos beta → Live Animation Creator | Dentro do Studio | Ferramenta do Roblox; o resultado é nosso | **Já sai no R15**, sem reajuste. Precisa de limpeza à mão | 5 6 10 6 10 10 |

### Prioridade COMPLEMENTAR (só se faltar)

| Asset | Conteúdo | Por que não é ALTA |
| --- | --- | --- |
| [MoCap Online: T.C. Sword grátis](https://mocaponline.itch.io/free-3d-sword-animation-pack) | Golpes de espada de captura real + extra "inspirado em souls"; ZIP de 55 MB com FBX, Blender e outros | A licença se contradiz: "sem teto de faturamento" e, na mesma página, "licença comercial acima do limite". Só usar depois de ler [mocaponline.com/pages/licensing](https://mocaponline.com/pages/licensing) |
| [CMU Motion Capture Database](https://mocap.cs.cmu.edu/) | Milhares de capturas reais; tem artes marciais e boxe, **sem espada** | Formato antigo (ASF/AMC). O FAQ diz que pode copiar, modificar e redistribuir, mas não fala em uso comercial: confirmar na página principal |
| Fab grátis só para Unreal: [Mega Spear Animation Pack](https://www.fab.com/listings/a6f8de4a-b0a3-4b9b-8afc-bd6f1bf20bfa), [RamsterZ Free Anims Vol. 1](https://www.fab.com/listings/9319491d-0e91-422c-9b67-ad4bf6c01a02), [Free Animation Library](https://www.fab.com/listings/481ef75b-892b-424f-a213-f1cc058c9c19), [Free Anims Mix Pack](https://www.fab.com/listings/6eea6416-92c7-498e-a005-f5d604690bcb) | Lança completa (Mega Spear) e misturas de combate | Só vêm no formato do Unreal: precisa instalar o Unreal Editor (grátis, mas pesado) para exportar FBX |
| [Mocap.in: Fight Mocap Animation Data](https://www.fab.com/listings/feecc400-e1ae-4ed8-a5b7-7f230508a707) (Fab) | 10 golpes de luta sem arma, FBX | Sem arma; Fab Individual grátis |
| Gerador de animação do Roblox (MCP `generate_animation`) | Animação por texto, grátis | Qualidade ainda não testada no DARK. Testar num golpe simples |
| Rokoko Video (captura por vídeo com IA) | Vídeo → animação | Licença do plano grátis não conferida |

### Descartados

| Asset | Motivo |
| --- | --- |
| [Rapa Motion: Melee Strikes](https://rapamotion.itch.io/meleestrikes) | Pago (US$ 39,99) e sem arma |
| Reallusion "Free Fight" | Parece pago, com teste; licença do iClone não conferida |
| DeepMotion (plano grátis) | O que sai do plano grátis é **só para uso não comercial** |
| Cascadeur (versão grátis) | Uso **não comercial** e só exporta no formato próprio (.casc) |
| Pacotes grátis da Unity Asset Store (Kevin Iglesias, Explosive) e conteúdo da Epic | Dúvida de licença fora da Unity; conteúdo da Epic é só para o Unreal |
| Animações da Creator Store e do catálogo do Roblox | Pertencem a outras contas: não tocam no jogo do Grupo |

## Reajuste para o R15 em bloco (passo a passo)

1. **Baixar** do Mixamo em FBX binário, 30 fps, sem skin; marcar "in place" quando aparecer.
2. **Exportar o rig R15** do DARK pelo Studio com o plugin [Rig Exporter / Animation Importer](https://devforum.roblox.com/t/blender-rig-exporter-animation-importer/34729) e abrir no Blender.
3. **Reajustar** a animação do esqueleto do Mixamo para o R15 no Blender. Opções grátis: o próprio Animation Importer, o plugin da Rokoko para Blender (tem reajuste; conta Rokoko já existe) ou o [HEAT](https://devforum.roblox.com/t/motion-capture-animation-into-roblox-with-heat-tutorial/3127168). Um mapeamento de ossos salvo serve para todas as animações da mesma fonte.
4. **Corrigir o corpo em bloco:** braços grossos atravessam o tronco. Afastar os braços uns graus numa camada por cima e conferir a arma na mão (`RightGripAttachment`).
5. **Importar no Studio** (Animation Editor → Importar de FBX), pôr os marcadores de dano e de invencibilidade e **publicar no Grupo 563418151**.
6. **Ritmo souls:** golpes de chefe e de arma pesada mais lentos (70 a 80% da velocidade), com preparação clara e recuperação longa. O jogador precisa ler o golpe.

## Mapa por classe

| Classe | Base | Completa com | O que falta |
| --- | --- | --- | --- |
| Cavaleiro (espada e escudo) | Mixamo Espada e Escudo + Pro Espada e Escudo | Motifect (bloqueios), Kevin Iglesias (escudo) | Parry com contra-ataque |
| Berserker (espadão e machado) | Mixamo Espada Grande + Pro Machado | Quaternius UAL 2 (combos golpe a golpe), Kevin Iglesias (duas mãos) | Golpe carregado com pulo |
| Feiticeiro (magia) | Mixamo Mágico Profissional + Feitiços Mágicos + Locomoção Mágica | Rokoko (magia) | Conjurar com cajado e catalisador na mão |
| Shinobi (ágil) | Mixamo Ação e Aventura (rolamentos) | Motifect (esquivas, estocadas), KinemIQ, Capoeira | **Katana e adagas duplas**: captura de vídeo do Roblox + ajuste |

### O moveset que todo personagem precisa (e de onde vem)

| Ação | Fonte |
| --- | --- |
| Parado em guarda, andar, correr, correr em círculo travado no alvo (8 direções) | Mixamo (pacotes de cada arma), Kevin Iglesias |
| Rolamento (4 direções), passo para trás | Mixamo Ação e Aventura, Motifect, KinemIQ |
| Ataque leve em sequência (3 a 4), ataque forte, ataque correndo | Mixamo, Quaternius UAL 2 |
| Defender, golpe na defesa, quebra de guarda | Mixamo Espada e Escudo, Motifect |
| Reação a golpe leve e forte, cair e levantar, morrer | Mixamo, Motifect, Kevin Iglesias |
| Usar item, descansar na Âncora, pegar item, abrir porta, escada | Mixamo (avulsas, fora dos pacotes) |
| Parry, contra-ataque, golpe pelas costas | **Feito à mão** (animação em par, atacante e vítima juntos) |
| Montar, cavalgar, atacar montado | **Lacuna** (ver categoria 05 para o cavalo) |

## Monstros e chefes (orgânicos)

- **Monstros humanoides** (mortos-vivos, cavaleiros corrompidos): o **auto-rig do Mixamo** aceita a malha orgânica (do Tripo, em pose T ou A) e aplica qualquer animação do Mixamo direto, sem passar pelo R15. Os pacotes Criaturas, NPCs de Criaturas e Zumbis já servem para eles.
- **Chefes humanoides:** mesma base, com golpes mais lentos e exagerados e combinações próprias montadas no Blender.
- **Chefes e criaturas não humanoides** (quadrúpedes, aranhas, dragões): rig e animação pelo **Tripo** (usa créditos da carteira da API, regras em `docs/pipeline-3d.md`) ou à mão no Blender. Os pacotes de monstros da Quaternius com animação entram na categoria 05.

## Testes grátis

**Nenhum compensa agora.** O Cascadeur (o melhor para animar luta à mão) só serve no plano pago Indie (cerca de US$ 8/mês no plano anual ou US$ 19 no mensal, teto de US$ 100 mil por ano; [conferir em cascadeur.com/plans](https://cascadeur.com/plans)). O DeepMotion grátis não permite uso comercial. A captura de vídeo do Roblox faz o mesmo papel de graça. Se um dia os chefes pedirem animação feita à mão, o Cascadeur Indie é o candidato, e só com autorização do Kainã.

## Lacunas e como vamos fazer

| Falta | Como fazer |
| --- | --- |
| Parry, contra-ataque, golpe pelas costas | Animar em par no Blender a partir de golpes do Mixamo (atacante) e de reações (vítima), com o mesmo tempo |
| Katana e adagas duplas (Shinobi) | Captura de vídeo do Roblox (o Kainã grava o movimento) + limpeza; ou golpes do Mixamo com a arma trocada |
| Montaria | Procurar cavalo animado CC0 na categoria 05; o cavaleiro montado sai de pose fixa + animação curta |
| Golpes únicos de chefe | Tripo (criaturas) ou Blender, com referência de vídeo |
