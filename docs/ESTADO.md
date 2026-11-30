# Estado do DARK

Atualizado em **30/11/2026**. **Sem prazo de lançamento**: o projeto anda no ritmo do dia e o progresso é medido em %.

## Progresso

O cálculo vem da aba Tarefas da planilha `Drive-DARK\00_Gestão\Checklist Mestre — DARK (v3, sem prazo).xlsx`:

- Conta só as tarefas do escopo **Lançamento 1.0** (859). Há mais 688 de pós-lançamento.
- % = tarefas **Feitas** ÷ total da área. "Em andamento" não entra na conta.

**Geral: 2,9%** (25 de 859 feitas, 52 em andamento; recalculado em 30/11)

| Área | Feitas / Total | % | Em andamento |
| --- | --- | --- | --- |
| Ambiente (ferramentas instaladas) | 9 / 13 | 69% | 2 |
| Game Design e História | 7 / 69 | 10% | 2 |
| Mundo e Cenários | 3 / 56 | 5% | 10 |
| Sistemas de Programação | 4 / 104 | 4% | 1 |
| VFX e Iluminação | 1 / 44 | 2% | 1 |
| Personagens | 1 / 52 | 2% | 34 (artes conceituais) |
| Som e Música | 0 / 39 | 0% | 1 |
| Lançamento e Marketing | 0 / 23 | 0% | 1 |
| Chefes, Armas, Itens, Interface, Animação, Testes, Cutscenes | 0 | 0% | — |

| Fase (em ordem, sem datas) | % |
| --- | --- |
| 1 · Fundação | 20% (21 de 103) |
| 2 · Fatia Vertical | 3% (4 de 123) |
| 3 · Reino Cinzento · 4 · Terras Congeladas · 5 · Polimento | 0% |

Para atualizar: rode o cálculo com `py` + openpyxl (agrupando por coluna B = Área) e troque os números acima.

## Situação de cada parte

- **Código (`src/`):** só tem o "Hello". Rojo, Wally, Selene e StyLua funcionam, e o CI está no GitHub.
- **Mapa:** a tentativa de 27/11, feita no Antigravity, ficou genérica: blocos e formas feitas por código.
  - As tarefas MUN-009, MUN-010 e MUN-012 foram **reabertas**.
  - Refazer com terreno esculpido, Megascans e modelos gerados a partir da arte (veja `docs/fontes-de-assets.md`).
  - Raio-X de 28/11: o mundo publicado é teste (props repetidos em simetria, terreno 62% rocha, Neon como luz). O Kainã autorizou **apagar e refazer**.
  - **Backup feito em 30/11 (Etapa 0):** versão 41 do place e dois `.rbxm` conferidos com o Lune (mundo, terreno, luz e materiais; e as bibliotecas). Estão em `99_Arquivo (versões antigas)\Mundo de teste ReinoCinzento (30-11-2026, antes de refazer)`, com um `LEIA-ME.txt` que explica como restaurar.
  - **Levantamento de 30/11** (Studio em edição):
    - O mundo atual mede ≈ 2.050 × 2.050 studs, ou ≈ 2 min andando reto.
    - Tem 2.451 pedras Poly Haven repetidas, e as ruínas ficam num canto pequeno (300 × 241 studs).
    - O novo terá **24.000 × 24.000 studs** (25 min; veja `docs/decisoes.md`).
    - O que fica: a luz, a neblina e o céu `DARK_*`, os 9 materiais `DARK_RC_*` e o StreamingEnabled, que já está ligado.
    - O que será refeito: o terreno, o espalhamento das pedras, as 10 CEN e os 14 `Hero_*`.
- **Biblioteca de assets (28/11):** pesquisa completa em `docs/biblioteca-de-assets/`.
  - Baixados, todos com licença registrada: 150 modelos e 128 texturas e céus para as 5 dimensões, além de VFX, sons, interface e 15 pacotes de animação (Mixamo e Quaternius).
  - Megascans: já baixados e convertidos (30/11). Falta o Kainã confirmar que o EULA do Fab foi aceito.
  - Recontagem de 30/11: 32 Megascans e 27 Poly Haven convertidos (PBR, 1024). O inventário dizia 35 e 30. Esses modelos são a base do kit do Reino Cinzento.
- **Personagens:** valem os **94 do Redesign**, a versão 3, em `02_Arte_Conceitual\Personagens\Redesign (personagens únicos)`, com 4 vistas cada. Os números 12, 15, 30, 37, 40 e 41 não existem.
  - A v1 e a v2 foram para `99_Arquivo`.
  - Estilo contado em 28/11: **92 em blocos** (com textura realista), 1 misto (059) e 1 orgânico (051).
  - **Estilo decidido em 28/11 (opção B, `docs/decisoes.md`):** jogador e humanos em bloco; monstros e chefes orgânicos e realistas.
- **Modelos 3D:**
  - Há 10 peças de cenário do Reino Cinzento em `03_Modelos_3D\Cenario_ReinoCinzento`: arco, árvore, casa em ruína, escada, muro, pilar, ponte, portão, rocha e torre. Foram feitas no Blender com texturas Poly Haven (tarefa MUN-001).
  - **Conferidas em 30/11** com render no Blender:
    - São leves (de 1,3 mil a 17,7 mil triângulos), mas parecem caixas com tijolo bege repetido, nada góticas.
    - Veredito: **refazer**. Servem só como rascunho de tamanho.
    - Já estão no place como pacotes (`CEN_*_v01`), na pasta `DARK_AssetLibrary`.
    - Na mesma pasta há 14 `Hero_*`, sem PBR e fora de escala, que também serão refeitos.
  - Nenhum personagem em 3D ainda.

## Ferramentas

| O quê | Situação |
| --- | --- |
| rojo 7.7.1 · wally 0.3.2 · selene 0.32.0 · stylua 2.6.0 · lune 0.11.1 · blink 0.18.9 · wally-package-types 1.7.0 · rokit 1.2.0 | ✅ Últimas versões (conferido em 28/11) |
| tripo-cli 0.11.4 | ✅ Atualizado em 28/11. Usado só pela CLI (não está ligado como MCP, e não precisa) |
| MCPs: roblox-studio, blender, higgsfield, google drive | ✅ Ligados neste projeto |
| Skills e agentes do projeto | ✅ 68 skills e 2 agentes, fora do Git (veja "Skills e agentes" abaixo) |
| Biblioteca (`C:\Users\Kanex\Skills-Biblioteca`) | ✅ 677 skills e 83 agentes (contagem de 30/11) |
| `tools\` | ✅ enviar-asset, rodar-luau, reduzir-textura, ler-env, sincronizar-drive |
| Blender 5.2 | ✅ Rigify (rig de monstros e chefes) e Node Wrangler (materiais) ligados em 30/11. Nenhum outro complemento externo sem autorização |
| JangaFX (EmberGen, LiquiGen, IlluGen, GeoGen) | 🔧 Instalados, em teste grátis até ≈29/12/2026. **Só para avaliar** (P3 e P6): o que sair do teste não vai para o jogo publicado. Nada de compra |
| Audacity 4.0.2 | ✅ Instalado (cortar, normalizar, 48 kHz). Não usar a nuvem audio.com |
| Voz sintética (Piper e Chatterbox) | ✅ Testados em 30/11, grátis e no PC (resultado no PLANO, parte 8.2). Falta o Kainã escolher a voz |
| vfxskill | 🔧 Testada isolada em 30/11 (PLANO, parte 7.1). O Kainã quer ver as duas em ação, lado a lado, antes de escolher |
| Contas Epic Games (Fab/Megascans), Adobe ID (Mixamo), Rokoko e itch.io | ⏳ O Kainã está criando e deixando logado no Chrome (28/11) |
| Destruição de cenário | ⏳ Pré-fratura no Blender. O Cell Fracture não vem mais com o Blender: virou extensão, e só entra com autorização |

## Skills e agentes

- Ficam em `.claude\skills` (68) e `.claude\agents` (2), **fora do Git** desde 30/11. A fonte é a biblioteca, e o backup dela é o repositório `Kanexxxxx/grok`.
- Agentes: só os 2 narrativos (`arquiteto-de-personagens` e `diretor-narrativo`), que só gravam propostas em `docs/propostas/`.
- Os 5 `roblox-asset-*` (`-anim`, `-map`, `-mesh`, `-sfx`, `-vfx`) saíram do projeto em 30/11. Ficam guardados em `Skills-Biblioteca\agentes` (e cópia em `DARK-brutos\backups\30-11-noite\agents`) para o Kainã estudar.
- `scenario-blender-expert`: agora é a versão de 29/11 da biblioteca (a de 18/11 está no mesmo backup).
- Para refazer as pastas num PC novo (depois, reinicie a sessão do Claude):

```powershell
C:\Users\Kanex\Skills-Biblioteca\instalar.ps1 -Projeto C:\Users\Kanex\dark -Pacote dark
C:\Users\Kanex\Skills-Biblioteca\instalar.ps1 -Projeto C:\Users\Kanex\dark -Agentes arquiteto-de-personagens,diretor-narrativo
```

- O pacote `dark` (`pacotes\dark.txt`) é gerado pelo `ferramentas\gerar_catalogo.py` e bate com as 68 skills do projeto (conferido em 30/11).

## Créditos de geração

| Carteira | Saldo | Como usar |
| --- | --- | --- |
| Tripo API | 100 | CLI `tripo` (40 por modelo de 4 vistas) |
| Tripo site (plano Pro) | 3.273 | Só pelo navegador (Claude in Chrome) + DCC Bridge para o Blender. Uso comercial liberado |
| MCP do Roblox | Grátis | `generate_mesh`, `material`, `texture`, `animation` |
