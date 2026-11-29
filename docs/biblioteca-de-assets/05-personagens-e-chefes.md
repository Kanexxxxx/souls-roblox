# 05 · Personagens, criaturas e chefes

Pesquisado em 28/11/2026 (sessão 2). Fab conferido pela API interna e Mixamo pela página, ambos no Chrome logado; Tripo pela ajuda do CLI (sem gastar crédito); ferramentas do Roblox pela descrição do MCP `roblox-studio`.

**Regra da opção B:** jogador e humanos em bloco (R15 de cubos com material realista); monstros, criaturas e chefes orgânicos.

> **Decisão de 28/11/2026 (Kainã):** nenhum personagem vem de biblioteca. Os ~94 do Redesign são modelados no Tripo a partir da arte, no tamanho certo, e animados. As fontes de personagem pronto abaixo ficam só como registro da pesquisa; desta nota, vale a parte de **animação e rig**.

## Resumo em 4 linhas

1. **Não existe biblioteca grátis de monstros realistas prontos para um souls-like.** No Fab grátis há poucos, espalhados, quase todos demo ou CC BY e de qualidade irregular. O Mixamo tem 108 personagens com esqueleto; uns 15 são monstros que servem (zumbis, esqueleto, demônio, vampiro, goblin, mutantes).
2. **O caminho principal é o nosso:** arte do Redesign refeita orgânica → **Tripo** (nível A ou B) → esqueleto. Para humanoide, o **Avatar Auto Setup do Roblox** (grátis, no MCP: `auto_setup_avatar`) transforma o modelo em R15, e aí ele toca as **mesmas animações R15** da categoria 02.
3. **Para o que não é humanoide**, o Tripo faz o esqueleto por tipo: quadrúpede (montaria, lobos, bestas), hexápode e octópode (insetos, aranhas), ave (criaturas voadoras), serpente e aquático.
4. **Jogador e humanos em bloco não vêm de biblioteca:** corpo R15 de cubos do próprio Studio, armaduras e capacetes como acessórios rígidos feitos no Tripo/Blender com textura PBR (categoria 04).

## Como o Roblox monta personagem (o que importa)

| Regra | O que significa para o DARK |
| --- | --- |
| Corpo **R15** (15 partes) é o padrão; **R15+** acrescenta juntas no tronco, pescoço, mãos e pés | Monstro humanoide em R15 toca todas as animações R15 (Mixamo reajustado, captura por vídeo, gerador) |
| `auto_setup_avatar` (Avatar Auto Setup): modelo parado → R15 com esqueleto em 3 a 5 min; modo **Development** = personagem só do jogo (NPC) | Saída padrão para monstro humanoide gerado no Tripo. Grátis |
| Peças na hora do Auto Setup: Body, Layered (roupa em camadas), Rigid (acessório fixo, ex.: capacete, arma) | Armadura de monstro pode ser parte do corpo ou acessório rígido trocável |
| Malha com esqueleto próprio (bones) importada por FBX | Chefe e criatura não humanoide entram assim, com animação própria |
| Até 20 mil triângulos e 4 ossos por vértice por malha; textura 1024 | Chefe em 3 a 4 peças (nível A do `pipeline-3d.md`) |
| Animações e modelos no **Grupo 563418151** | Animação de outro dono não toca |

## Catálogo

Notas de 0 a 10: **V** qualidade · **T** técnica · **R** Roblox · **S** soulslike · **L** licença clara · **C** custo-benefício.

### Prioridade MÁXIMA

| Asset | Conteúdo | Formato | Licença | Roblox | V T R S L C |
| --- | --- | --- | --- | --- | --- |
| **Tripo** (CLI `tripo`, plano Pro) + **rig do Tripo** | Gera cada monstro e chefe a partir da arte do Redesign refeita orgânica. `tripo anim rig --rig-type` com biped, quadruped, hexapod, octopod, avian, serpentine, aquatic ou others; bípede pode sair no padrão **Mixamo** (`--spec mixamo`). `tripo anim retarget` aplica até 5 animações prontas por vez, com opção sem deslocamento (`--animate-in-place`) | GLB na entrada, FBX na saída | Nosso, gerado no plano pago (ver `pipeline-3d.md`) | Nível A (chefe, 40 créditos) ou B (inimigo, 40). Custo do rig e das animações em créditos: conferir antes de usar | 8 7 9 10 9 8 |
| **Avatar Auto Setup do Roblox** (MCP `auto_setup_avatar`) | Esqueleto R15 ou R15+ automático para qualquer modelo humanoide parado | Dentro do Studio | Ferramenta do Roblox, grátis | Saída direta; depois publicar no Grupo | 7 8 10 9 10 10 |
| **[Mixamo](https://www.mixamo.com/#/?page=1&type=Character)**: personagens | 108 personagens com esqueleto. **Servem como monstros:** Warrok (fera grande), Mutante, Skeletonzombie, Warzombie, Zombiegirl, Vampiro, Demon, Parasita, Maw, Mremireh, Goblin, Ganfaul, Yaku, Morak, Bruto. Humanos (Paladino, Cavaleiro, Guardas do Castelo) só como referência | FBX com skin | Mesmos termos das animações: grátis com conta Adobe, **uso comercial em jogos**, proibido redistribuir solto | Esqueleto Mixamo: reajustar para R15 ou passar pelo Auto Setup. Mapas de textura a conferir no download (converter para os 4 do Roblox) | 6 8 7 7 9 9 |

### Prioridade ALTA

| Asset | Conteúdo | Formato | Licença | Roblox | V T R S L C |
| --- | --- | --- | --- | --- | --- |
| MCP `generate_avatar` | Gera personagem R15 com esqueleto por texto (modo `npc` com roupa embutida) | Asset do Roblox | Do próprio Roblox, grátis | Direto. **Testar** a qualidade para monstros humanoides e figurantes | ? 8 10 ? 9 10 |
| MCP `generate_mesh` | Malha texturizada por texto, até 20 mil triângulos, em até 8 peças | Asset do Roblox | Do Roblox, grátis | Direto. Bom para criatura parada, ovos, casulos, restos | 6 8 10 6 9 10 |
| Rig no Blender (Rigify) | Esqueleto à mão para chefe que o Tripo não resolva | FBX | Ferramenta livre | Manual, mais lento | 8 6 8 9 10 6 |

### Prioridade COMPLEMENTAR (conferir visual um a um antes de usar)

| Asset | Licença | Observação |
| --- | --- | --- |
| [Realistic Unicorn Horse Free Version](https://www.fab.com/listings/45f41957-e8c8-47b7-a2a6-06ed08695f95) (PolyReady, Fab) | Fab Individual e Profissional grátis | Versão grátis de modelo pago: esqueleto e **só a animação parada (idle)**. Única montaria realista grátis achada; tirar o chifre |
| Abyssal Reaper – Free Demo (PolyReady, Fab) | Fab grátis | Demo de criatura com esqueleto e animação |
| Werewolf animated and rigged (Dom Baker, Fab) | Fab grátis | 1 animação; o próprio autor diz que a textura precisa de ajuste |
| Skeleton Necromancer (Feyloom, Fab) | Fab grátis | Com esqueleto; FBX e Unreal |
| Cursed Undead Soldier, Prowler Dragon Variant, Insectoid Monster, Armored Guard Knight (DM-913, Fab) | **CC BY** (crédito obrigatório) | Arquivo do Blender, com esqueleto e algumas animações |
| Spider animated character, Free Wild Wolf, Monster (Khornes) | **CC BY** | Aranha com animação; lobo só GLB |
| Capacetes medievais (Medieval Helmet Kapalin, Medieval Russian Helmet etc.) | **CC BY** | Referência ou acessório de monstro |

Créditos CC BY vão numa tela de créditos do jogo e na aba Licenças da planilha.

### Descartados

| Asset | Motivo |
| --- | --- |
| Personagens da Quaternius e KayKit | Estilizados/low-poly: não combinam com monstro orgânico realista |
| Personagens "Stylized"/"Hand Painted" do Fab (Stylized Dark Fantasy Skeleton/Zombie, Demon Imp, Zombie Commoner…) | Estilo pintado à mão, não realista |
| Personagens grátis da Epic para Unreal (ex.: Paragon) e os do Fab só para Unreal/Unity | Licença presa ao motor |
| Personagens e pacotes de NPC da Creator Store | Regra do projeto: nada com script, licença incerta |
| Humanos realistas de qualquer biblioteca | Opção B: humano é em bloco |

## De onde vem cada tipo do briefing

| Tipo | Caminho |
| --- | --- |
| Cavaleiros, guerreiros, soldados **vivos** | Humano = **bloco**: R15 de cubos + armadura como acessório rígido (Tripo nível A/B ou Blender, textura PBR) |
| Soldados corrompidos, esqueletos, mortos-vivos | Tripo bípede → Auto Setup R15. Base rápida: Mixamo Skeletonzombie, Warzombie, Zombiegirl. São monstros (orgânicos), como diz `docs/decisoes.md` |
| Demônios, monstros humanoides | Tripo bípede → Auto Setup R15; base rápida: Mixamo Demon, Warrok, Mutante, Goblin, Vampiro |
| Bestas gigantes, lobos, **montaria** | Tripo quadrúpede (`--rig-type quadruped`); demo do Realistic Unicorn Horse como base da montaria |
| Criaturas voadoras | Tripo ave (`avian`) |
| Aranhas, insetos | Tripo octópode/hexápode |
| Dragões e serpentes | Tripo ave ou serpente; dragão só na Atualização 2 |
| Chefes de grande porte | Tripo nível A (3 a 4 peças), esqueleto do Tripo ou Blender, animação própria (categoria 02: Mixamo Criaturas, Tripo retarget, Blender) |

## Armaduras, capacetes e variações (humanos em bloco)

- **Corpo:** R15 de cubos do próprio Studio, com material realista (pele, tecido, couro, metal da categoria 04).
- **Armadura e capacete:** acessórios **rígidos** presos às juntas do R15. Gerados no Tripo a partir das vistas da arte (nível A para as 4 classes) e ajustados no Blender ao tamanho dos cubos.
- **Variações:** a mesma peça com outro material (`SurfaceAppearance` diferente) dá vários inimigos e NPCs sem modelar de novo.

## Do modelo ao Roblox (monstro humanoide)

1. Arte do Redesign refeita orgânica (a versão em bloco é só referência de silhueta e cor).
2. Tripo nível A ou B (`--dry-run` antes e OK do Kainã) → GLB em `03_Modelos_3D\_Gerados Tripo`.
3. Blender: limpar, dividir em peças se for chefe, reduzir texturas para 1024.
4. Studio: `auto_setup_avatar` (modo Development, R15) → conferir pesos dos ossos.
5. Animações R15 da categoria 02 + marcadores de dano. Publicar tudo no Grupo.

Não humanoide: no passo 4 usar `tripo anim rig --rig-type <tipo>` (ou Blender) e importar o FBX com ossos.

## Testes grátis

Nenhum compensa: Tripo já é Pro com créditos no site, e as ferramentas do Roblox são grátis.

## Lacunas

| Falta | Plano |
| --- | --- |
| Montaria realista com animações de galope | Tripo quadrúpede ou a demo do unicórnio; animação no Blender |
| Animações de criaturas não humanoides | Tripo retarget (presets) + Blender; conferir custo em créditos |
| Arte orgânica dos monstros e chefes | Refazer a partir da arte em bloco antes de gerar (sem as palavras proibidas no prompt) |
| Qualidade do `generate_avatar` | Testar com 1 monstro humanoide no Studio |
