# Passagem — 30/11/2026 (Reino Cinzento: backup feito, testando texturas)

## Feito hoje

- As respostas de 30/11 viraram decisão em `docs/decisoes.md`: sem compras, JangaFX só para avaliar, opção C, eventos, monstros ChatGPT → Tripo, Blender, agentes e voz. O plano ganhou a parte 16, e os três finais estão em `docs/propostas/tres-finais.md`.
- **Reino Cinzento grande** (`docs/decisoes.md`): 20 a 25 min de travessia, desenho souls-like e mapa cheio. O prompt de trabalho é `docs/prompt-continuar-mundo.md`.
- **Levantamento do mundo** (item 1 do prompt; detalhes no `docs/ESTADO.md`):
  - O Studio está com o DARK [DEV] aberto em edição. O Blender está fechado, e o complemento MCP dele está desatualizado; o Blender sem janela, pela linha de comando, funciona.
  - O mundo atual mede ≈ 2.050 × 2.050 studs (≈ 2 min andando reto). Está cinza e vazio, sem vegetação, com 2.451 pedras repetidas e as ruínas num canto.
  - O que presta: a luz, a neblina e o céu `DARK_*`, os 9 materiais `DARK_RC_*`, os 32 Megascans e os 27 Poly Haven convertidos, a `_Biblioteca` e as artes E01 a E20, que são o alvo.
  - O que será refeito: as 10 CEN (caixas de tijolo bege), os 14 `Hero_*`, o terreno e o espalhamento.
  - O StreamingEnabled está ligado. Falta pôr `Workspace.ModelStreamingBehavior = Improved`, que só dá para mudar à mão, nas Properties do Studio.
  - Os agentes diretor-narrativo e arquiteto foram **pausados pelo Kainã** antes de escrever; ainda só liam. Os pedidos, os registros e como continuar estão em `C:\Users\Kanex\DARK-brutos\agentes-pausados-30-11\LEIA-ME.md`.

## Onde parou

- **Etapa 0 feita:** versão 41 do place e dois `.rbxm` conferidos com o Lune em `Drive-DARK\99_Arquivo (versões antigas)\Mundo de teste ReinoCinzento (30-11-2026, antes de refazer)`. O `LEIA-ME.txt` de lá explica como restaurar.
- O Kainã mandou seguir modelando. As CEN ficam, mas com textura escura no lugar do bege, e começou o teste lado a lado das ferramentas de textura.

## Próximo passo (ordem do prompt; cada etapa só com OK)

1. Teste de textura nas CEN, comparando o Blender com PBR, o `generate_texture` e o MaterialVariant. Depois mostrar ao Kainã.
2. Planta vista de cima, em 24.000 × 24.000 studs (MUN-008). As propostas dos agentes entram quando o Kainã mandar retomá-los.
3. Relevo P6 e limites do mapa (MUN-009 e MUN-010):
   - mapa de altura em 2×2 pedaços, porque cada importação vai até 16.384 studs;
   - o GeoGen serve só para avaliar.
4. Piloto P1: arco gótico com muralha.
5. Área por área (MUN-025 a MUN-033).

- Depois disso, o que já estava na fila: roteiro do Reino Cinzento, custo da voz e a demonstração vfxskill × `roblox-vfx`.

## Arquivos-chave

`docs/prompt-continuar-mundo.md` · `docs/decisoes.md` · `docs/PLANO_DE_PRODUCAO_DARK.md` (partes 14 e 16) · `docs/ESTADO.md` · planilha v3

## Pendências

- As técnicas o Claude decide. Do Kainã: OK da planta, e o ModelStreamingBehavior. Quando chegar a hora: as vozes, o NG+ e a 1ª imagem de monstro.
- Ainda de antes: a linha do CLAUDE.md em "Leia sob demanda" não foi aplicada, porque o conteúdo não foi achado.
