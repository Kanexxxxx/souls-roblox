# Estado do DARK

Atualizado em **28/11/2026**. **Sem prazo de lançamento**: o projeto anda no ritmo do dia e o progresso é medido em %.

## Progresso

O cálculo vem da aba Tarefas da planilha `Drive-DARK\00_Gestão\Checklist Mestre — DARK (v3, sem prazo).xlsx`:
- Conta só as tarefas do escopo **Lançamento 1.0** (859). Há mais 688 de pós-lançamento.
- % = tarefas **Feitas** ÷ total da área. "Em andamento" não entra na conta.

**Geral: 2,8%** (24 de 859 feitas, 50 em andamento)

| Área | Feitas / Total | % | Em andamento |
| --- | --- | --- | --- |
| Ambiente (ferramentas instaladas) | 8 / 13 | 62% | 2 |
| Game Design e História | 7 / 69 | 10% | 1 |
| Mundo e Cenários | 3 / 56 | 5% | 10 |
| Sistemas de Programação | 4 / 104 | 4% | 1 |
| VFX e Iluminação | 1 / 44 | 2% | 1 |
| Personagens | 1 / 52 | 2% | 34 (artes conceituais) |
| Chefes, Armas, Itens, Interface, Animação, Som, Testes, Cutscenes, Marketing | 0 | 0% | — |

| Fase (em ordem, sem datas) | % |
| --- | --- |
| 1 · Fundação | 19% (20 de 103) |
| 2 · Fatia Vertical | 3% |
| 3 · Reino Cinzento · 4 · Terras Congeladas · 5 · Polimento | 0% |

Para atualizar: rode o cálculo com `py` + openpyxl (agrupando por coluna B = Área) e troque os números acima.

## Situação de cada parte

- **Código (`src/`):** só tem o "Hello". Rojo, Wally, Selene e StyLua funcionam, e o CI está no GitHub.
- **Mapa:** a tentativa de 27/11, feita no Antigravity, ficou genérica: blocos e formas feitas por código.
  - As tarefas MUN-009, MUN-010 e MUN-012 foram **reabertas**.
  - Refazer com terreno esculpido, Megascans e modelos gerados a partir da arte (veja `docs/fontes-de-assets.md`).
  - Raio-X de 28/11: o mundo publicado é teste (props repetidos em simetria, terreno 62% rocha, Neon como luz). O Kainã autorizou **apagar e refazer**; falta abrir o Studio em modo edição e exportar o `.rbxm` de backup antes.
- **Biblioteca de assets (28/11):** pesquisa completa em `docs/biblioteca-de-assets/`.
  - Baixados, todos com licença registrada: 150 modelos e 128 texturas e céus para as 5 dimensões, além de VFX, sons, interface e 15 pacotes de animação (Mixamo e Quaternius).
  - Falta o Megascans, que depende de aceitar o EULA do Fab.
- **Personagens:** valem os **94 do Redesign**, a versão 3, em `02_Arte_Conceitual\Personagens\Redesign (personagens únicos)`, com 4 vistas cada. Os números 12, 15, 30, 37, 40 e 41 não existem.
  - A v1 e a v2 foram para `99_Arquivo`.
  - Estilo contado em 28/11: **92 em blocos** (com textura realista), 1 misto (059) e 1 orgânico (051).
  - **Estilo decidido em 28/11 (opção B, `docs/decisoes.md`):** jogador e humanos em bloco; monstros e chefes orgânicos e realistas.
- **Modelos 3D:**
  - Há 10 peças de cenário do Reino Cinzento em `03_Modelos_3D\Cenario_ReinoCinzento`: arco, árvore, casa em ruína, escada, muro, pilar, ponte, portão, rocha e torre. Foram feitas no Blender com texturas Poly Haven (tarefa MUN-001).
  - Ainda **não foram conferidas** contra o padrão realista: abrir no Blender e decidir se ficam antes de usar no mapa novo.
  - Nenhum personagem em 3D ainda.

## Ferramentas

| O quê | Situação |
| --- | --- |
| rojo 7.7.1 · wally 0.3.2 · selene 0.32.0 · stylua 2.6.0 · lune 0.11.1 · blink 0.18.9 · wally-package-types 1.7.0 · rokit 1.2.0 | ✅ Últimas versões (conferido em 28/11) |
| tripo-cli 0.11.4 | ✅ Atualizado em 28/11. Também roda como MCP (`tripo mcp`) |
| MCPs: roblox-studio, blender, higgsfield, google drive | ✅ Ligados neste projeto |
| Skills do projeto (`.claude\skills`) | ✅ scenario-blender-expert, asset-optimization, obsidian-cli, obsidian-markdown, systematic-debugging, verification-before-completion |
| `tools\` | ✅ enviar-asset, rodar-luau, reduzir-textura, ler-env, sincronizar-drive |
| Contas Epic Games (Fab/Megascans), Adobe ID (Mixamo), Rokoko e itch.io | ⏳ O Kainã está criando e deixando logado no Chrome (28/11) |
| Destruição de cenário | ⏳ Pré-fratura no Blender (Cell Fracture). Nada a instalar |

## Créditos de geração

| Carteira | Saldo | Como usar |
| --- | --- | --- |
| Tripo API | 100 | CLI `tripo` (40 por modelo de 4 vistas) |
| Tripo site (plano Pro) | 3.273 | Só pelo navegador (Claude in Chrome) + DCC Bridge para o Blender. Uso comercial liberado |
| MCP do Roblox | Grátis | `generate_mesh`, `material`, `texture`, `animation` |
