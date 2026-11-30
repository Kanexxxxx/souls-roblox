# Plano de produção do DARK: análise de 29/11/2026

> **Atualizado em 30/11/2026 com as suas respostas.** O que foi decidido, feito e testado está na **parte 16**. Nas outras partes, as notas "30/11" mostram o que mudou.
> **Em 29/11 a etapa foi só de análise.** Nada foi instalado, desinstalado, apagado, gerado, exportado, enviado, comprado ou commitado. Planilha, GDD, CLAUDE.md e código ficaram como estavam.
> Os preços e as regras vêm das páginas oficiais, lidas em **29/11/2026**. A lista está no fim.
> O que já está explicado no `docs/PIPELINE_ARTE_E_MODELAGEM_DARK.md` (aqui chamado de **PIPELINE**) não foi repetido: indico a seção.

## Legendas

- **Como eu uso a ferramenta:**
  - A = MCP;
  - B = API;
  - C = linha de comando;
  - D = script Python;
  - E = automação de tela;
  - F = você exporta e me entrega.
  
  E e F não são ruins: só precisam de você no meio.
- **Situação:** Em uso · Instalada · Configurada · Testada · Planejada e aprovada · Pesquisada mas não aprovada · Em avaliação · Não confirmada · Abandonada. Baixar não é instalar, e instalar não é funcionar.
- **Custo:** A Essencial · B Importante · C Opcional · D Futuro · E Não precisamos agora.
- **Licença:** ✅ pode · ❌ não pode · (c) pode, com condição · ❓ não confirmado.

## Resumo em 1 minuto

> **O que mudou em 30/11** (detalhes na parte 16):
> - **2:** o teste do JangaFX está ativo desde o download (vence por volta de 29/12) e serve só para avaliar. Nada de compra.
> - **3:** Rigify e Node Wrangler foram ligados. Nenhum outro complemento entra sem a sua autorização.
> - **4:** os 2 agentes narrativos foram criados. Os "3 finais" viraram uma proposta pendente, fora do canon e da 1.0.
> - **6:** o teste de voz foi feito; a escolha é sua.
> - **7:** sem compras, a música vem da Creator Store, de licenças abertas ou de composição própria com programas grátis.
> - **8:** as correções C1 a C5 foram feitas.

1. **Não precisa recomeçar.** O DARK está em 2,8% (24 de 859 tarefas do lançamento), mas a base existe: código configurado, 94 personagens desenhados, bibliotecas grandes baixadas e 10 peças de cenário. Falta produzir em lotes, depois de provar cada rota com um piloto.
2. **JangaFX:**
   - EmberGen, LiquiGen e GeoGen foram instalados hoje. O IlluGen só foi baixado.
   - Não achei prova de que o teste de 30 dias começou.
   - O que sai do teste **não pode ter uso comercial**.
   - A Black Friday (30% no plano Indie anual) acaba em 30/11. Recomendo **não comprar agora** e testar primeiro.
3. **Blender:** nenhum dos 13 add-ons pedidos foi baixado nem instalado. Rigify e Node Wrangler vêm com o Blender, mas parecem desligados. O glTF está ligado.
4. **Personagens e história:**
   - Os 94 existem só em 2D. Não há mapa de papel e dimensão nem bíblia narrativa.
   - Os agentes "Arquiteto de Personagens" e "Diretor Narrativo" não existem.
   - O final da 1.0 não está definido, e os "3 finais" não aparecem em nenhum documento.
5. **Animações:** 455 foram baixadas e nenhuma foi convertida para R15. Pela Open Cloud, animação só sobe como `.rbxm` salvo no Studio.
6. **Voz sem atores:** há duas opções grátis para testar de ouvido antes de escolher.
   - Piper: 4 vozes pt-BR.
   - Chatterbox: modelo pt-BR próprio, mas grava uma marca d'água inaudível em todo áudio.
7. **Música sem compositor dá:** Creator Store, músicas com licença aberta ou IA paga (Suno Pro, ElevenLabs). Cada uma tem uma regra de licença diferente (parte 8).
8. **Infraestrutura sã:** o `registry = "test"` do `wally.lock` é inofensivo. Há 28 registros desatualizados ou divergentes (parte 1.4) para corrigir com seu OK.

---

## 1. Situação do projeto

### 1.1 Progresso (planilha v3, escopo Lançamento 1.0)

| Área | Feitas / Total | Em andamento |
| --- | --- | --- |
| Ambiente | 8 / 13 | 2 |
| Game Design e História | 7 / 69 | 1 |
| Sistemas de Programação | 4 / 104 | 1 |
| Mundo e Cenários | 3 / 56 | 10 |
| Personagens | 1 / 52 | 34 |
| VFX e Iluminação | 1 / 44 | 1 |
| Lançamento e Marketing | 0 / 23 | 1 |
| Chefes | 0 / 98 | 0 |
| Armas e Equipamentos | 0 / 124 | 0 |
| Itens e Economia | 0 / 59 | 0 |
| Interface | 0 / 75 | 0 |
| Animação | 0 / 56 | 0 |
| Som e Música | 0 / 39 | 0 |
| Testes e QA | 0 / 27 | 0 |
| Cutscenes | 0 / 20 | 0 |
| **Total** | **24 / 859 (2,8%)** | **50** |

Por fase:

| Fase | Feitas / Total |
| --- | --- |
| Fundação | 20 / 103 |
| Fatia Vertical | 4 / 123 |
| Reino Cinzento | 0 / 445 |
| Terras Congeladas | 0 / 167 |
| Polimento | 0 / 21 |

Nenhuma tarefa foi concluída hoje.

### 1.2 Computador (conferido hoje)

| Peça | O que tem | Efeito no DARK |
| --- | --- | --- |
| Processador | Ryzen 7 5700X | Bom para Blender e Studio |
| Placa de vídeo | RTX 4060 com 8 GB | Passa no mínimo do EmberGen (GTX 1060). A JangaFX e o Chatterbox não informam quanta memória de vídeo precisam |
| Memória | 16 GB (2×8 GB, 3200); 5,8 GB livres na medição | **Gargalo:** Blender, Studio e JangaFX abertos juntos apertam |
| Disco C: | 166 GB livres | Suficiente |
| Sistema | Windows 11 Pro | — |

### 1.3 Integrações: o que existe e o que funciona

| Integração | Existe? | Testada hoje? | Observação |
| --- | --- | --- | --- |
| MCP roblox-studio | Ligado | Responde, mas a lista veio vazia porque o Studio estava fechado | Abra o Studio para eu conferir o mundo e o Grupo |
| MCP blender | Ligado | Não | **Nunca** usar o gerador Tripo dele: ele pode gravar a chave no `.blend` |
| MCP higgsfield | Ligado | Não | Saldo e licença não conferidos |
| Google Drive (conector, conta 684) | Ligado | Não | O Drive de trabalho é o `H:` (conta 179) |
| Claude in Chrome | Disponível | Não | Para listar, só lendo, o que já foi gerado no site do Tripo (P5) |
| Tripo CLI 0.11.4 | Instalada | Não (regra desta etapa) | **Não** está ligada como MCP, ao contrário do que diz o ESTADO |
| Open Cloud (`enviar-asset`, `rodar-luau`) | Configurada | Não | `rodar-luau` só no DEV |
| Rojo, Wally, Selene, StyLua | Configurados, com CI no GitHub | Não | — |
| Conector de `OneDrive\Desktop\DARK` | Registro órfão | — | A pasta não existe. Remover com seu OK |

### 1.4 Divergências (os dois registros, lado a lado)

| # | Um registro diz | O outro registro (ou o que achei) | Sugestão |
| --- | --- | --- | --- |
| 1 | Seu texto: Drive em `G:` | Na prática: `H:` (conta 179) | Usar `H:` |
| 2 | GDD (linha 14): lançamento em 26/07/2027. Marcos: beta em 12/07 | CLAUDE.md e ESTADO: sem prazo | Tirar as datas do GDD e dos Marcos |
| 3 | Seu texto: o teste do JangaFX começa no 1º export | EULA, item 2.4: 30 dias depois da ativação | Vale o EULA |
| 4 | FAQ da JangaFX: a licença fica sua depois de 18 meses pagos | EULA, itens 2.5 e 2.7: 12 meses | Perguntar à JangaFX antes de usar essa forma de pagamento |
| 5 | PIPELINE §13: não instalar o EmberGen | EmberGen, LiquiGen e GeoGen instalados hoje | Atualizar o PIPELINE e manter instalados |
| 6 | PIPELINE §15: "não temos" Audacity | Audacity 4.0.2 instalado | Atualizar |
| 7 | PIPELINE (linha 731): Rigify e Node Wrangler "validados" | Não aparecem ligados nas preferências do Blender | Ligar |
| 8 | ESTADO: Cell Fracture "nada a instalar" | Não vem mais com o Blender: virou extensão | Atualizar |
| 9 | ESTADO: Megascans "falta aceitar o EULA" | Já baixados e convertidos | Confirmar que o EULA do Fab foi aceito |
| 10 | ESTADO: 6 skills no projeto | 86 skills | Atualizar |
| 11 | Inventário da manhã: 605 skills na biblioteca | Contagem da tarde: 677 | Atualizar |
| 12 | Inventário: 35 Megascans e 30 Poly Haven convertidos | Contagem: 32 e 27 | Recontar na revisão |
| 13 | Planilha (MUN-001): 10 peças "aprovadas no Grupo 563418151" | Inventário: "não revisadas nem publicadas" | Conferir no Studio (estava fechado) |
| 14 | Aba Ferramentas: faltam a chave, o Grupo e as bibliotecas | Tudo isso existe | Atualizar |
| 15 | Planilha e Marcos usam nomes antigos: Soldado Oco, Cavaleiro Caído, Lorde Carniceiro, Rei Caído das Ruínas, Donzela do Fogo (também nas VFX-027 a 030) | Valem o Redesign de 94 e a regra de propriedade intelectual | Renomear depois do mapa dos 94 |
| 16 | Planilha, no lançamento: VFX-020 (Milagres do Clérigo), GD-040 (árvore de habilidades), CUT-046 (intros de 20 chefes) | GDD: Clérigo só na Atualização 1, árvore fora do lançamento, 8 chefes no lançamento | Ajustar o escopo dessas tarefas |
| 17 | Open Cloud: 100 áudios por mês com ID verificada, 10 sem | Página de envio de áudio: 2.000 a cada 30 dias com ID verificada, 100 sem | Conferir no 1º envio |
| 18 | PIPELINE: TTS com vozes 1001 e 1002, até 25 por minuto | Página oficial: exemplo com "1" e "2", sem lista de idiomas nem limites | Atualizar e testar pt-BR |
| 19 | PIPELINE: verba para atores e compositor | Seu texto: não contratar | Tirar do PIPELINE |
| 20 | PIPELINE: vfxskill "no lugar" da roblox-vfx | Seu texto: não substituir | Manter as duas e avaliar |
| 21 | Seu texto: "3 finais" | Nenhum documento fala nisso. Os Marcos dizem "final", no singular | Pergunta 4 |
| 22 | GDD e decisões: NG+ no lançamento | Marcos: "final e NG+" só na Atualização 3 | Decidir. O final da 1.0 não está definido |
| 23 | `wally.toml`: índice oficial | `wally.lock`: `registry = "test"` | Inofensivo (parte 13) |
| 24 | Conectores: há uma entrada para `OneDrive\Desktop\DARK` | Essa pasta não existe | Remover a entrada |
| 25 | Decisão de 28/11: nenhum personagem vem da internet | `Maw J Laygo.fbx` (Mixamo) está em Downloads | Você decide se apaga |
| 26 | GD-012 e CUT-001: "Pessoa 1 / Pessoa 2" | O projeto é solo | Ajustar o texto |
| 27 | ESTADO: o Tripo "também roda como MCP" | Não está ligado como MCP | Atualizar (a CLI basta) |
| 28 | PIPELINE: roblox-vfx com ~250 MB | Inventário: 1,3 MB no disco | Não muda nenhuma decisão |

> **30/11:**
> - **Resolvidas:** #3 (o teste foi ativado no download), #4 (deixou de importar: nada de compra), #5, #6 e #19 (PIPELINE atualizado), #7 (Rigify e Node Wrangler ligados), #8, #10, #11 e #27 (ESTADO atualizado), #20 (as duas skills ficam até a sua decisão, depois do teste da parte 7.1), #21 (proposta em `docs/propostas/tres-finais.md`) e #28 (os ~250 MB são uma preparação que nunca foi feita aqui).
> - **Em parte:** #9 (o ESTADO diz que os Megascans já estão baixados; falta você confirmar o EULA do Fab).
> - **Continuam abertas:** as outras, que dependem de você ou do Studio aberto.

---

## 2. Pipeline completo

### 2.1 Rota de cada tipo de asset

| Tipo | Rota | Onde eu ajudo |
| --- | --- | --- |
| Jogador e humanos (em bloco) | Arte do Redesign → Tripo (dry-run e seu OK) → Blender (1 m = 1 stud, pivô no chão, até 20 mil triângulos, PNG até 1024) → FBX → Studio → Grupo | A, B, C |
| Monstros e chefes (orgânicos) | Arte refeita orgânica → recortar as 4 vistas → Tripo multivista → **guardar o GLB original** → Blender (retopologia e limpeza) → Rigify/CloudRig (PIPELINE, linha 292) → FBX → Studio | A, B, C |
| Armas e armaduras | Tripo a partir da arte, ou Blender (skill bx-hard-surface) → atlas de textura → FBX. A armadura do jogador é uma peça presa ao R15 | A, C |
| Arquitetura (castelo, aldeia) | Kit modular no Blender (Geometry Nodes e, se aprovado, Arch Generator) + scans → FBX. Nunca formas montadas por código no Studio (regra 9) | A, D |
| Rochas, chão e detalhes | Megascans e Poly Haven já baixados → reduzir textura → FBX | A, D |
| Terreno | Terrain do Roblox esculpido + MaterialVariants. O relevo base sai de um heightmap (Blender ou GeoGen, P6) | A, F |
| Materiais | Texturas CC0 → `reduzir-textura.py` (1024) → MaterialVariant ou SurfaceAppearance | D, A |
| Animações | Parte 6 | A, B |
| VFX | Parte 7 | A, D, F |
| Áudio e voz | Parte 8 | C, D, F |
| Cutscenes | Parte 9 | A |
| Integração no Roblox | Tudo publicado no Grupo 563418151 → ID anotado → teste no DARK [DEV], no PC e no celular | A, B |

### 2.2 Quanto existe em cada estágio

| Tipo | Baixado | Organizado | Revisado | Editado | Convertido | Integrado | Testado no Roblox |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Animações | 455: 405 Mixamo (13 pacotes), 40 Motifect, 10 UAL | Por pacote | 0 | 0 | 0 para R15 | 0 | 0 |
| Peças CEN do Reino Cinzento | Feitas por nós: 10 | Sim | 0 contra o padrão realista | 10 no Blender | 10 FBX (3 a 12 MB cada) | ❓ (divergência 13) | Não confirmado |
| Modelos e scans da biblioteca | 183 FBX. Pastas: 33 Megascans, 99 Poly Haven, 30 ambientCG | Por fonte | 0 | — | 32 Megascans + 27 Poly Haven prontos para o Roblox | 0 | 0 |
| Texturas PBR | 15 Poly Haven + as da biblioteca | Por fonte | 0 | — | Reduzir a 1024 quando usar | 0 | 0 |
| Céu | 6 faces + 5 HDRIs | Sim | Pronto | — | PNG | 0 | 0 |
| Sons | 382 (334 OGG + 48 WAV) | Por pacote | 0 | 0 | — | 0 | 0 |
| Texturas de VFX | 579 (514 PNG + 37 EXR + 28 TGA) | Por pacote | 0 | 0 | 0 | 0 | 0 |
| Interface | 1.199 PNG + 636 SVG | Por pacote | 0 | 0 | — | 0 | 0 |
| Personagens | 94 artes 2D com 4 vistas | Sim | Estilo contado | — | 0 em 3D no PC (as gerações no site do Tripo não foram conferidas) | 0 | 0 |

### 2.3 O que fazer com IA e o que fazer à mão

| O quê | Como | Por quê |
| --- | --- | --- |
| Os 94 personagens | Tripo a partir da arte (decisão de 28/11) | Já está pago (Pro). Os humanos usam a arte em bloco. Os monstros e chefes precisam antes da arte orgânica |
| Arquitetura modular | Blender, à mão e por script (Geometry Nodes) | A IA não entrega peças que encaixam na grade, e a arquitetura se repete muito |
| Rochas, chão, troncos | Scans prontos | Mais realistas que IA, grátis e já baixados |
| Props pequenos (barril, tocha, caixa) | Blender ou Tripo | Fica o que passar na revisão gastando menos |
| Texturas | CC0 escaneadas | As skills que geram textura mandam o pedido para serviços de terceiros, e a licença do que sai não é clara |
| Geradores do Studio (malha, material, textura, animação) | Só rascunho e teste | Grátis, mas longe do padrão realista |
| Meshy | Não precisamos (custo E) | O Tripo Pro já está pago (PIPELINE §13) |

### 2.4 Gerar em lote sem desperdício (Tripo)

Saldo:
- **Site:** 3.273 créditos. Dá ≈81 modelos de 4 vistas, se o site cobrar os mesmos 40 créditos da API.
- **API:** 100 créditos, ou seja, 2 modelos.

Não dá para fazer os 94 de uma vez: comece pelo Reino Cinzento.

1. Fazer o mapa dos 94: papel, dimensão, tamanho, bloco ou orgânico.
2. Recortar as 4 vistas de cada folha com `tools\recortar-vistas.py` (a escrever, com seu OK). Hoje a arte é uma folha larga com FRENTE, COSTAS, DIREITA e ESQUERDA, e o multivista precisa de 4 imagens separadas.
3. Listar o que já foi gerado no site (P5), para não gerar de novo.
4. Rodar `tripo make … --dry-run` em cada um. Isso mostra o modelo, os parâmetros e os créditos.
5. Fazer um lote piloto com 1 personagem por tamanho: pequeno, humano, grande e chefe enorme.
6. Anotar os créditos na aba "Créditos 3D" da planilha (com seu OK).
7. Guardar sempre o GLB original.
8. Nunca usar o gerador Tripo do MCP do Blender.

---

## 3. Ferramentas

| Ferramenta | Para quê | Situação | Como eu uso |
| --- | --- | --- | --- |
| Roblox Studio | Motor do jogo | Em uso | A |
| Rojo 7.7.1 · Wally 0.3.2 · Selene · StyLua · Lune · Blink | Código | Configurada, com CI | C |
| `tools\enviar-asset.ps1` e `tools\rodar-luau.ps1` | Subir assets e rodar Luau no DEV | Configurada | B |
| `tools\reduzir-textura.py` e `tools\sincronizar-drive.ps1` | Reduzir texturas e sincronizar o Drive | Configurada | D, C |
| Blender 5.2.2 | Modelagem, retopologia e rig | Instalada, com MCP ligado | A |
| Tripo (site, plano Pro) | 3D a partir da arte | Em uso, segundo você. As gerações não foram conferidas | E/F (pelo Chrome) |
| Tripo CLI 0.11.4 | 3D pela API | Instalada | C (sempre com dry-run) |
| Higgsfield | Imagem, vídeo e 3D | MCP ligado. Não confirmada | A |
| Krita 5.3.4 | Pintura 2D (por exemplo, refazer a arte orgânica) | Instalada | F |
| Audacity 4.0.2 | Editar som | Instalada | F |
| FFmpeg 9.0.2 | Converter e igualar o volume de sons em lote | Instalada | C |
| OBS 33 | Gravar a tela e trailers | Instalada | F |
| EmberGen 1.2.10 · LiquiGen 1.0.10 · GeoGen 0.5.6-beta | VFX e terreno | Instaladas hoje. O teste não foi confirmado | F |
| IlluGen 1.1.6 | VFX estilizado | Baixada, não instalada | — |
| Epic Games Launcher | Fab e Megascans | Instalada | F |
| Node 24 · Python 3.12 e 3.14 · Git · GitHub CLI | Base para os scripts | Instaladas | C, D |
| Obsidian 1.15 | Notas (o repositório é um cofre) | Em uso | C |
| 86 skills e 5 agentes | — | Parte 10 | — |

**O que falta** (nada disso foi instalado):
- add-ons do Blender (parte 5);
- um motor de voz pt-BR para o teste: Piper ou Chatterbox (parte 8);
- dois scripts pequenos, só com seu OK, os dois da classe D:
  - `tools\recortar-vistas.py`, que corta a folha de 4 vistas;
  - `tools\montar-flipbook.py`, que junta quadros numa grade 4×4 ou 8×8 de 1024 px;
- mais memória RAM (parte 11).

---

## 4. JangaFX, um por um

### 4.1 O que cada programa faz

| | EmberGen | LiquiGen | IlluGen | GeoGen (beta) |
| --- | --- | --- | --- | --- |
| Faz | Fumaça, fogo, explosões | Líquidos | Texturas e malhas de efeito estilizado | Terreno e relevo |
| Uso no DARK | Cinzas e brasas (o "sangue" da classificação Moderada no Reino Cinzento), fumaça, tochas, magia | Água. Sangue só se a classificação subir. "Rios de Sangue" (a aparência está em aberto) | Ondas de energia, runas, cortes | Relevo do Reino Cinzento (MUN-009/010) |
| Exporta | Sequências e flipbooks em EXR, PNG e TGA; VDB; vetores de movimento; mapas normal e de profundidade. Não exporta malha | Alembic; flipbooks em EXR, PNG e TGA; flipbooks de malha; VAT; mapas normal e de refração; decals animados. Não exporta OBJ, FBX nem GLB | Texturas 2D, flipbooks, atlas, malhas 3D, VAT, flowmaps, distorção de UV. A página não cita formatos de arquivo | Malha de terreno, máscaras, mapas de cor, planos de água, heightmaps, planetas. A página não cita formatos nem 16 bits |
| Serve direto no Roblox | PNG. EXR e TGA precisam ser convertidos | PNG | A página não permite saber | A página não permite saber |
| Não serve no Roblox | VDB | Alembic e VAT | VAT | — |
| No PC | Instalado em 29/11 | Instalado em 29/11 | Só o instalador | Instalado em 29/11 |
| Custo | B (depois do P3) | D | C | C (depende do P6) |

**Qual é o mais pesado?**
- Nenhuma página diz.
- Só o EmberGen publica requisitos: Windows 10 ou Linux, 4 núcleos de 2,5 GHz, GTX 1060 ou melhor e 8 GB de RAM.
- Nenhuma página informa a memória de vídeo necessária.
- Tamanho dos instaladores: IlluGen 229,6 MB · GeoGen 139 MB · LiquiGen 100,1 MB · EmberGen 69,8 MB. Instalador maior não quer dizer programa mais pesado.

**Automação:** nenhuma das 6 páginas oficiais cita linha de comando, Python, processamento em lote ou MCP. Isso quer dizer "não informado", não "não existe". Por enquanto fica na classe F (você exporta, eu confiro e ajusto) ou E.

### 4.2 Rota do flipbook (efeito animado numa imagem só)

Flipbook é uma imagem com os quadros da animação em grade, como um gibi. O ParticleEmitter do Roblox toca os quadros em sequência.

1. Simular **em tons de cinza**: a cor vem depois, do próprio ParticleEmitter.
2. Exportar um flipbook PNG quadrado, de 1024 px, em grade 4×4 ou 8×8:
   - 4×4 dá 256 px por quadro;
   - 8×8 dá 128 px por quadro: mais fluido, mas menos nítido.
3. Ajustar, se precisar, com `montar-flipbook.py` (proposto) ou `reduzir-textura.py`.
4. Conferir a transparência: fundo vazio e nenhuma borda entre os quadros.
5. Subir como Imagem para o Grupo, **com seu OK**.
6. No ParticleEmitter, ajustar `FlipbookLayout` (Grid4x4 ou Grid8x8), `FlipbookMode`, `FlipbookFramerate` e `Color`.

### 4.3 Teste grátis: regras do EULA (versão de 19/07/2025, item 2.4)

> **30/11:** você confirmou que o teste foi ativado no download, em 29/11. Ele vence por volta de **29/12/2026**. A regra abaixo foi aprovada.

- Dura **30 dias a partir da ativação**, não a partir do primeiro export.
- Não tem limite de função. Dá para exportar durante o teste; depois que vence, não exporta mais.
- O EULA diz que os exports do teste não podem ser usados comercialmente, a menos que uma licença seja comprada. Mas ele não define "comercial" e não diz se o que foi exportado no teste fica liberado depois da compra.
- **Regra aprovada em 30/11:**
  - tudo o que sair do teste fica numa pasta de avaliação (por exemplo, `Drive-DARK\08_VFX\_Teste JangaFX (só avaliação)`) e nunca vai para o jogo publicado;
  - se um resultado for aprovado, anoto antes da publicação como ele será refeito com uma ferramenta liberada (biblioteca grátis, Blender ou vfxskill);
  - nada de compra: a licença paga fica só como alternativa futura.
- **O que encontrei no PC em 29/11:** o EmberGen gravou um log e falou com o servidor de licença; o GeoGen só criou cache; a pasta do LiquiGen estava vazia. Isso combina com a ativação no download.
- Não existe edição grátis. A licença educacional é sob pedido, paga e não comercial.

### 4.4 Preços (página oficial, 29/11/2026, em dólar, sem impostos)

| Licença Indie permanente (1º ano) | Black Friday (até 30/11) | Preço normal | Manutenção por ano |
| --- | --- | --- | --- |
| Suíte (os 4) | US$ 367,50 | US$ 525 | US$ 315 |
| EmberGen | US$ 210 | US$ 300 | US$ 180 |
| LiquiGen | US$ 210 | US$ 300 | US$ 180 |
| IlluGen | US$ 210 | US$ 300 | US$ 180 |
| GeoGen (beta) | US$ 105 | US$ 150 | US$ 90 |

- **Desconto:** vale só no plano **Indie anual**. A página não diz a hora em que acaba no dia 30/11.
- **Manutenção:** **renova sozinha**, mas dá para desmarcar na compra.
- **Quem é Indie:** receita ou investimento abaixo de US$ 1 milhão, "o que for maior". Pela leitura do texto, conta a receita bruta de todas as fontes, inclusive a do Roblox.
- **Outras formas de pagar:**
  - a página não mostra os valores da assinatura mensal ou anual;
  - o "rent to own" (pagar por mês até a licença ficar sua) também não tem valores. O FAQ fala em 18 meses seguidos e o EULA (itens 2.5 e 2.7) fala em 12;
  - os US$ 19,99 por mês apareceram só num resumo de busca, não na página oficial.
- **Outras regras:** não exige crédito no jogo; não diz quem é dono do que é exportado; a chave fica presa a um computador.
- **EmberGen 2.0:** não aparece nas páginas oficiais. Só um site de terceiros fala de um alfa em 25/11.

### 4.5 Opções (nenhuma compra foi feita)

> **Decidido em 30/11: nada de compra**, nem na Black Friday nem em outra promoção, e nenhuma assinatura. A tabela fica só como registro do que foi analisado.

| Opção | Custo | A favor | Contra |
| --- | --- | --- | --- |
| 1. Comprar o EmberGen agora | US$ 210 | Economiza US$ 90 | Compra sem testar no Roblox |
| **2. Testar primeiro (P3) e decidir depois (recomendado)** | US$ 300, ou o preço da próxima promoção | Só paga se o programa provar valor | Perde o desconto, e a data da próxima promoção é desconhecida |
| 3. Comprar a suíte | US$ 367,50 | Leva os 4 | Só compensa se 2 ou mais passarem no teste. EmberGen + GeoGen custa US$ 315 (menos que a suíte); EmberGen + LiquiGen custa US$ 420 (mais) |

**Por que recomendo testar primeiro:** as 579 texturas de VFX grátis já baixadas (incluindo os flipbooks da Unity Labs) cobrem o começo. O EmberGen só se paga se o P3 mostrar flipbooks de cinza e brasa que essas bibliotecas não têm e que ficam bons em 1024 px no celular. Se vencer o teste e você comprar, desmarque a renovação automática da manutenção.

---

## 5. Blender e modelagem

Nenhum dos 13 foi baixado nem instalado nesta etapa. A coluna "Roda no 5.2?" vem do manifesto da extensão: só o teste confirma que funciona.

> **30/11:** você autorizou só o Rigify e o Node Wrangler, que já vêm com o Blender. Os dois foram ligados e salvos nas preferências; nada foi baixado. Os outros 11 continuam fora até você autorizar.

| Add-on | Para quê no DARK | No PC | Roda no 5.2? | Repete outra coisa? | Como eu uso | Sugestão (só com seu OK) |
| --- | --- | --- | --- | --- | --- | --- |
| Arch Generator | Arcos, pilares e estruturas góticas (P1) | Não baixado | Sim, pelo manifesto (mín. 5.0) | Em parte: o Geometry Nodes faz o mesmo, com mais trabalho | A/D | Instalar para o P1 |
| BagaPie 11 | Hera, dispersão, arrays aleatórios | Não baixado | Sim (mín. 5.0) | Substitui IvyGen e Scatter Objects | A/D | Instalar para o P1 e o set dressing |
| Cell Fracture | Ruínas pré-fraturadas (muralha, coluna, estátua) | Não baixado. Não vem mais com o Blender: virou extensão | Sim, pelo manifesto | Não | A/D | Instalar quando chegar a destruição |
| Sapling Tree Gen | Árvores mortas e retorcidas | Não baixado | Sim (mín. 5.2) | Não. O Modular Tree é a alternativa | A/D | Instalar para a Floresta Podre (MUN-026) |
| Ucupaint 3.0.2 | Pintar textura em camadas, com bake | Não baixado | Sim (mín. 4.2) | Em parte: Material Maker e The Better Baker | A/D, em parte | Só se o P1 pedir pintura à mão |
| The Better Baker 5.1.1 | Bake PBR de vários objetos de uma vez | Não baixado | Sim (mín. 5.1) | Em parte: o bake do Cycles por script | A/D | Instalar para o P1 |
| Texel Kit | Igualar a densidade de textura no kit | Não baixado | Sim, pelo manifesto | Não | A/D | Instalar para o P1 |
| Propgon UV Trim | UV de trim sheet (muralhas e pedra) | Não baixado | Sim, pelo manifesto | Não | A/D | Instalar para o P1 |
| AutoRemesher | Malha limpa em quadrados para os modelos do Tripo e os scans | Não baixado | Não verificado: é um programa externo + uma ponte | Em parte: o remesh nativo (QuadriFlow) | C/F | Testar no P5. Antes, ler a licença da ponte ("Other") |
| Rigify | Esqueleto de monstros e chefes | Vem com o Blender; **ligado em 30/11** | Sim (nativo) | Não | A/D | Feito. Usar no P5 |
| Node Wrangler | Atalhos de nós (Ctrl+Shift+T) | Vem com o Blender; **ligado em 30/11** | Sim (nativo) | Não | Ajuda você no uso à mão; eu não preciso dele | Feito (como usar: parte 16) |
| glTF | Importar o GLB do Tripo | Vem com o Blender; ligado | Sim | Não | A/D | Nada a fazer |
| Material Maker | Criar materiais por nós | Não baixado. É um programa separado (MIT), não um add-on | Não se aplica | Em parte: as texturas CC0 já baixadas | F (exporta PNG) | Só se o P1 mostrar falta de material |

- As regras de exportação estão no PIPELINE e não mudam:
  - 1 m = 1 stud e frente para −Y;
  - até 20 mil triângulos e até 4 ossos por vértice;
  - PNG até 1024 e normal OpenGL;
  - presets "Roblox DARK - Modelo" e "Roblox DARK - Animacao".
- Os pagos (Auto-Rig Pro por US$ 50 ou 25, Geo-Scatter) ficam fora por agora.
- **Nunca** usar o gerador Tripo do MCP do Blender.

---

## 6. Animações

- **Estoque:** 455 animações (405 Mixamo em 13 pacotes, 40 Motifect Combat, 10 Quaternius UAL). Foram separadas só por pacote, e nenhuma foi convertida para R15.
- **Rota:**
  1. Separar nas 5 categorias (PIPELINE §8).
  2. Passar para o rig R15 autêntico no Blender. A skill animate-roblox-characters tem esse rig.
  3. Pôr marcadores (KeyframeMarkers) nos quadros-chave.
  4. Importar no Studio e salvar como `.rbxm`.
  5. Subir pela Open Cloud (B) ou pelo Animation Editor (F), sempre no Grupo 563418151. Animação fora do Grupo não toca.
  6. Testar no DEV.
- **Por que salvar no Studio:** a documentação da Open Cloud só aceita animação em `.rbxm`/`.rbxmx` e avisa que arquivo editado fora do Studio pode não subir ou não funcionar.
- **Marcadores padrão:** `Aviso` · `RastroLiga` · `Impacto` · `RastroDesliga` · `Fim`, e `Passo` nas animações de andar.
- **Sincronia de dano, VFX e som:**
  - O cliente escuta os marcadores (`GetMarkerReachedSignal`) e dispara o rastro, a faísca e o som.
  - O **servidor decide o dano** pela própria tabela de tempos e nunca espera o VFX.
  - Testar com atraso de rede (skill `rbx-network-simulator`).
- **Monstros e chefes orgânicos:** precisam de esqueleto próprio (Rigify ou CloudRig) e de animação própria. É o trabalho mais caro e fica para o piloto de chefe.
- **Licenças:**
  - Mixamo: pode usar no jogo, mas não pode repassar os arquivos.
  - UAL: CC0.
  - Motifect (Fab): a confirmar.
- **Cascadeur:** só se as animações prontas não cobrirem os chefes. O preço de ~US$ 8 por mês não foi verificado.

---

## 7. VFX

### 7.1 vfxskill × roblox-vfx

| | vfxskill (adnvli) | roblox-vfx (SyphoDev) |
| --- | --- | --- |
| Situação | Baixada na quarentena; não instalada | Instalada no projeto |
| Licença | MIT | Fica no repositório de origem (registrar) |
| Estilo | Baseada em ~5.000 emissores medidos (PIPELINE) | Anime, por padrão |
| Precisa de | Node 18 ou mais novo (temos o 24) | — |
| Cuidado | **Nunca** rodar o `upload.mjs` | Gasta muito contexto |
| Recomendação | Avaliar no P2, com seu OK | Manter |

Nada é substituído: as duas ficam até o P2 mostrar qual serve ao estilo realista.

**Teste isolado em 30/11/2026** (detalhes em `C:\Users\Kanex\DARK-brutos\teste-vfxskill-30-11\RESULTADO.md`):

- **Como foi feito:** o vfxskill desenhou 4 texturas do Reino Cinzento no Blender em segundo plano, sem o Studio e sem enviar nada. As preferências do Blender e a quarentena ficaram idênticas (hash conferido). O `upload.mjs` e o `preview`, que grava na pasta do Studio, ficaram de fora.
- **Resultado:**
  - a poeira de cinza (impacto e Âncora) e a brasa ficaram boas;
  - o floco de cinza funciona, mas pede bordas mais quebradas;
  - a fumaça do Vazio saiu com cara de anime e **não serve**.
  - A checagem da skill passou nas 3 folhas e devolveu os ajustes da `ParticleEmitter`.
- **Comparação:**
  - a `roblox-vfx` tem 1.301 linhas (uns 20 mil tokens a cada uso), é voltada a anime e pede 250 MB de preparação que nunca foi feita aqui;
  - o vfxskill tem 89 linhas e não pede preparação.
- **Recomendação:**
  - usar o vfxskill para efeitos "desenhados" (cinza, brasa, poeira, faísca, runa, rastro de arma);
  - para fumaça e fogo realistas, usar folha renderizada: Blender com `bx-vfx-fx`, ou o EmberGen em teste, só para comparar.
- **Decisão sua:** instalar o vfxskill (sem o `upload.mjs`) e tirar a `roblox-vfx` do projeto. Ela continua guardada na biblioteca.

### 7.2 Peças do Roblox e desempenho no celular

- **`ParticleEmitter` com flipbook:** fumaça, cinza, faísca e poeira.
- **`Beam`:** raios e laços de magia.
- **`Trail`:** rastro da arma, ligado e desligado pelos marcadores.
- **`Emit(n)`:** estouro de partículas no impacto, sem deixar o emissor ligado.
- **Reaproveitar efeitos (pooling) e ter níveis de qualidade:** menos partículas no celular.
- **Texturas em tons de cinza:** a cor vem do `Color`.
- **Orçamento por efeito:** em vez de chutar um número, medir no P2 com o MicroProfiler (skill `rbx-perf-profiling`) e o simulador de dispositivos (skill `rbx-device-simulator-lua`).
- **Sangue na classificação Moderada:** no Reino Cinzento, cinzas e brasas no lugar do sangue (GDD, linha 127).

---

## 8. Áudio e vozes

### 8.1 Ferramentas

| Ferramenta | Situação | Como eu uso | Para quê |
| --- | --- | --- | --- |
| FFmpeg 9.0.2 | Instalada | C | Converter para OGG e igualar o volume em lote, sem precisar de você |
| Audacity 4.0.2 | Instalada | F | Edição à mão. O `mod-script-pipe`, que me deixaria comandar o Audacity, não foi encontrado |
| REAPER 7.86 | Não instalado | — | Só se precisar de mixagem séria: US$ 60 (com desconto, para quem fatura até US$ 20 mil por ano) ou US$ 225. Tem avaliação de 60 dias |
| Biblioteca | 382 sons (Kenney, Leohpaz) | — | Camadas de passos, impactos e interface |

**Limites do Roblox para áudio:**
- **Quantos envios (divergência):** a página da Open Cloud diz 100 por mês com ID verificada (10 sem). A página de envio de áudio diz 2.000 a cada 30 dias com ID verificada (100 sem). Confirmar no primeiro envio.
- **Tamanho:** cada áudio tem no máximo 7 min e 20 MB.
- **Atualização:** áudio **não pode ser atualizado**. Cada versão nova ganha um ID novo.

### 8.2 Vozes (sem atores)

| Opção | pt-BR | Custo | Licença | Onde roda | Atenção |
| --- | --- | --- | --- | --- | --- |
| TTS do Roblox (`AudioTextToSpeech`) | Não confirmado: a página oficial não lista idiomas | Não informado | — | Dentro do jogo | O exemplo oficial usa as vozes "1" e "2". O PIPELINE fala em 1001/1002 e 25 por minuto (divergência) |
| Piper | 4 vozes masculinas: cadu, faber e jeff (qualidade média), edresson (baixa) | Grátis | O programa é GPL-3.0 (o original, MIT, foi arquivado em 06/10/2025). Vozes: cadu, faber e jeff com dados CC0; edresson CC BY 4.0, que exige crédito (conferido em 30/11) | No PC (`pip install piper-tts`) | Roda só no processador no Windows (testado em 30/11) |
| Chatterbox | Modelo pt-BR próprio (500M) | Grátis | MIT | No PC. A versão Nano roda no processador | O projeto foi "aposentado" em agosto/2026. Todo áudio leva uma **marca d'água inaudível (PerTh)**, sem jeito documentado de tirar. Cabe nos 8 GB da placa: usou 3,4 GB no pico (teste de 30/11) |

**Recomendação de 29/11:** gravar as mesmas falas nas vozes do Piper e no Chatterbox pt-BR, e você escolhe de ouvido. Foi feito em 30/11, antes do P4.

**Teste de 30/11/2026.** Os áudios e todos os números estão em `C:\Users\Kanex\DARK-brutos\teste-voz-30-11\saida\`. Para ouvir e dar nota, abra o `ouvir.html`.

- **Como foi feito:** 5 frases de teste (não são canon): narração, NPC cansado, chefe com raiva, sussurro com medo, e números com palavras difíceis. O Whisper transcreveu cada áudio para medir a pronúncia.
- **Pronúncia** (palavras erradas; quanto menor, melhor): Piper faber 0%, Piper cadu 1,1%, Chatterbox 1,2%, Piper jeff 13,6% e Piper edresson 17,7%.
- **Entonação:** cadu (10,6 semitons) e Chatterbox (10,0) variam mais; faber (8,3) é mais contido; jeff e edresson saem planos. Só o Chatterbox tem controle de emoção (`exaggeration`). O Piper é mais estável: as repetições da mesma frase quase não mudam.
- **Peso:** o Piper roda no processador, uns 30 vezes mais rápido que a própria fala, com 326 MB de RAM. O Chatterbox usa a placa de vídeo (3,4 GB dos 8 GB) e 4,9 GB de RAM, e leva mais ou menos o tempo da fala para gerar.
- **Formato:** WAV 16-bit mono; Piper em 22.050 Hz (edresson em 16.000 Hz) e Chatterbox em 24.000 Hz.
- **Efeitos:** armadura e catedral funcionaram; espectro e monstro grave atrapalharam a compreensão e precisam de ajuste.
- **Falta voz feminina:** as 4 vozes do Piper são masculinas, e o Chatterbox tem 1 voz embutida. Outra voz no Chatterbox exige um áudio de referência, só com autorização de quem fala. Candidato grátis ainda não testado: Kokoro (tem voz pt-BR feminina, licença Apache-2.0).
- **Minha sugestão, antes de você ouvir:** Piper faber para NPCs e falas curtas (leve e limpo) e Chatterbox para narrador e chefes, onde a emoção conta. **A escolha é sua**, de ouvido. Antes de usar no jogo, conferir de novo a licença da voz escolhida.

### 8.3 Música sem compositor

| Fonte | Custo | No Roblox | Fora do Roblox (trailer) | Atenção |
| --- | --- | --- | --- | --- |
| Creator Store (áudio do Roblox) | Grátis | ✅ dentro dos jogos | ❓ | Não li os termos de cada faixa |
| Incompetech | Grátis | (c) com crédito (CC BY) | (c) com crédito | — |
| Free Music Archive | Grátis | Depende da faixa | Depende da faixa | Ler a licença de cada uma |
| OpenGameArt | Grátis | ❓ | ❓ | A página bloqueou a leitura |
| Suno Pro | US$ 10 por mês ou US$ 96 por ano | (c) | (c) | O plano grátis não permite uso comercial. No Pro, o uso comercial vale só para as faixas baixadas dentro da cota (20 por mês). Os termos, em vigor desde 03/09/2026, não garantem direito autoral. Remix nunca é comercial |
| ElevenLabs Music Starter | US$ 6 por mês (Black Friday até 01/12) | (c) | (c) | O uso comercial é liberado, menos cinema, TV, rádio e "Studio Games". "Indie Game" é quem ganhou menos de US$ 500 mil e tem receita de jogos abaixo de US$ 1 milhão. Os planos Free e Starter são "para uso individual". O Starter dá 30 min de download por mês e não permite distribuir em streaming |
| Udio | — | ❓ | ❓ | Não consegui confirmar |
| Você mesmo compor | Waveform Free 14.1 e LMMS são grátis; o REAPER é pago | (c) | (c) | Não encontrei os termos comerciais do Waveform nem a licença do LMMS |

### 8.4 Música dinâmica

- Cada região tem 3 camadas que tocam juntas: **exploração**, **perigo** e **chefe**.
- O jogo só muda o volume de cada camada, com transição de 1 a 3 s. Isso usa a nova API de áudio do Roblox: `AudioPlayer` → `AudioFader`.
- O chefe com 2 fases troca de camada na fase 2.
- Funciona com música de qualquer fonte da tabela, desde que as camadas combinem entre si.

---

## 9. Cutscenes

- Sempre **dentro do motor** (câmera do Roblox + animações), nunca em vídeo.
- **Piloto "Chegada ao Reino Cinzento":** é o P4 (tarefas CUT-010/011; roteiro RC_CUT02 do PIPELINE §10.8), com 2 ajustes:
  1. Um plano a mais mostrando o vale e o castelo. A cena fica com ≈22–23 s, dentro dos 20–25 s pedidos.
  2. As posições de câmera são marcadas no Studio e guardadas numa tabela no código. Isso substitui o exportador de câmera do Blender, estimado em 30–50 h.
- **Pular a cena:**
  - segurar o botão para pular;
  - quem pula espera os outros do grupo;
  - quem entra depois não vê a cena;
  - ninguém leva dano durante a cena.
- **`VideoFrame` (vídeo dentro do jogo):** só para trailer. Custa 2.000 Robux por envio e está em beta.
- **Tarefas ligadas:** CUT-001 (ferramenta), CUT-002 (guia) e CUT-003 (storyboards). A CUT-046 pede intros de **20** chefes, mas o GDD tem 8 no lançamento (divergência 16).

---

## 10. Skills e agentes

> **30/11:** a tabela foi atualizada depois das correções C1 a C5 (resultado no PIPELINE §2.3).

| Item | Situação |
| --- | --- |
| Skills no projeto | **68** em `.claude\skills`, fora do Git (C5). A `roblox-dev-skill` voltou a carregar (C1) e os SKILL.md perderam o BOM (C2) |
| Biblioteca | 677 skills e 83 agentes (os 81 de antes + os 2 narrativos) |
| Agentes no projeto | **7**: os 5 `roblox-asset-*` (`-anim`, `-map`, `-mesh`, `-sfx`, `-vfx`) e os 2 narrativos. Os 5 foram feitos para um "orquestrador" que não existe no projeto; manter ou tirar é decisão sua |
| Quarentena | animate-roblox-characters, forgewright, roblox-ai-skills, roblox-dev-skill e vfxskill (PIPELINE, linha 65). O vfxskill foi testado em 30/11 (parte 7.1) |
| Skill que manda pedidos para fora | `roblox-texture-gen` usa serviço de IA de terceiros. Não usar para asset final (a `roblox-3d-model` saiu do projeto na C4) |
| Catálogo | O DARK entrou no `gerar_catalogo.py` (C3), que agora gera o `pacotes\dark.txt` |
| Skills redundantes | 18 das 19 saíram do projeto e continuam na biblioteca (C4). A `roblox-vfx` fica até você decidir sobre o vfxskill |

**Agentes narrativos (criados em 30/11):**
- `arquiteto-de-personagens` e `diretor-narrativo` ficam na biblioteca e foram instalados só no DARK, em `.claude\agents`.
- Eles leem o GDD e o `docs/decisoes.md` e só gravam propostas em `docs/propostas/`. O canon só muda com o seu OK.
  - **Arquiteto de Personagens:** a ficha de cada um dos 94 (papel, dimensão, tamanho, bloco ou orgânico, se é chefe), conferida com o GDD e sem nomes de outras franquias.
  - **Diretor Narrativo:** bíblia narrativa, finais, falas das cutscenes e coerência com a classificação Moderada.
- O `fruta-roteirista` da biblioteca foi conferido: é roteirista de novelinha de frutas de outro projeto e não tem relação com o DARK.
- **Para os agentes carregarem, a sessão do Claude precisa ser reiniciada.**

### 10.1 Conferência narrativa

- **94 personagens:**
  - Não há mapa de papel e dimensão, e isso trava a narrativa e o Tripo. **30/11:** o Arquiteto de Personagens pode propor o mapa, que só vale com o seu OK.
  - A planilha ainda usa os nomes antigos dos chefes: Cavaleiro Caído, Guardião da Floresta Podre, Lorde Carniceiro, Rei Caído das Ruínas.
- **Companheiros:** só quando a história justificar. Pets e invocações não vão para todo mundo. O PER-094 Gato Preto e o PER-095 Cachorro Lobo (com as animações ANI-082/083) não têm papel nos documentos que li.
- **Ajuda de NPC:** vale em 4 dos 8 chefes do lançamento, e os 2 chefes finais não têm ajuda. Quais são os 4 ainda está em aberto (GDD §13).
- **Classificação Moderada:** confirmada (decisões e GDD).
- **Finais:**
  - **30/11:** os "3 finais" são uma ideia nova, registrada como proposta em `docs/propostas/tres-finais.md`, fora do canon e da 1.0. Em qual atualização entram, quem decide é você.
  - Até 29/11, "3 finais" não aparecia em nenhum documento.
  - Os Marcos falam em "final", no singular, só na Atualização 3.
  - O final da 1.0 não está definido.
  - A NG+ está no lançamento pelo GDD, mas na Atualização 3 pelos Marcos.
- **Risco de propriedade intelectual:**
  - "Oco" (parecido com Hollow) e "Donzela do Fogo" (parecido com Fire Keeper, na MUN-025) lembram outra franquia. Trocar na GD-013/015, com seu OK.
  - "Estilo Malenia" (GDD) e "estilo Ash of War" (GD-045) só servem como nota interna, nunca como nome dentro do jogo.

---

## 11. Custos e aquisições

Antes de qualquer compra, conferi as bibliotecas: 579 texturas de VFX, 382 sons, 455 animações, 183 modelos e 94 artes. Os preços são os oficiais de 29/11/2026, em dólar e sem impostos. O câmbio e o IOF do cartão somam por cima.

> **Decidido em 30/11: nenhuma compra**, assinatura ou crédito, nem em promoção. A tabela fica só como lista de alternativas futuras; nada dela será comprado sem um novo OK seu.

| Categoria | Item | Preço | Por quê e quando |
| --- | --- | --- | --- |
| A Essencial | Nada | — | Dá para seguir só com o que já temos |
| B Importante | EmberGen Indie | US$ 300 (US$ 210 até 30/11) | Só se o P3 provar valor |
| B Importante | RAM de 32 GB | Não verificado | 16 GB apertam com Blender, Studio e JangaFX juntos. Conferir a placa-mãe antes |
| C Opcional | GeoGen | US$ 150 | Só se vencer o Blender no P6 |
| C Opcional | IlluGen | US$ 300 | Faz efeitos estilizados, e o DARK é realista |
| C Opcional | REAPER | US$ 60 | Só se a mixagem pedir |
| C Opcional | ElevenLabs Music Starter | US$ 6 por mês | Música por IA, com as regras da parte 8 |
| C Opcional | Suno Pro | US$ 10 por mês | O mesmo |
| C Opcional | Cascadeur | ~US$ 8 por mês (não verificado) | Só se faltar animação de chefe |
| D Futuro | LiquiGen | US$ 300 | Quando houver água ou sangue de verdade |
| D Futuro | Suíte JangaFX | US$ 525 | Só se 2 ou mais programas passarem no teste |
| D Futuro | Gaea 2 Indie | Não verificado (o teto de receita tem fontes conflitantes) | Só depois do P6 |
| E Não agora | Meshy, Hunyuan, Auto-Rig Pro, Moon Animator, Udio, VideoFrame (2.000 Robux por vídeo), atores e compositor | — | Repetem o que já temos ou fogem do plano |

---

## 12. Licenças por tipo de uso

| Fonte | Avaliar | Uso interno | Protótipo | Publicar grátis | Distribuir os arquivos | Ganhar dinheiro no futuro |
| --- | --- | --- | --- | --- | --- | --- |
| JangaFX (teste) | ✅ | ✅ | (c) só avaliação | ❌ ("comercial" não é definido; tratar como proibido) | ❌ | ❌ |
| JangaFX Indie (comprado) | ✅ | ✅ | ✅ | ✅ | ❓ (dentro do jogo, ✅) | (c) receita abaixo de US$ 1 milhão |
| Tripo site (Pro) | ✅ | ✅ | ✅ | ✅ | ❓ | ✅ (decisão de 28/11) |
| Tripo API | ✅ | ✅ | ✅ | ❓ | ❓ | ❓ (a decisão cobre só o site) |
| Mixamo | ✅ | ✅ | ✅ | ✅ | ❌ | ✅ |
| Motifect (Fab) | ✅ | ✅ | ✅ | ❓ | ❓ | ❓ |
| Megascans (Fab) | ✅ | ✅ | ✅ | ❓ (confirmar o EULA do Fab) | ❓ | ❓ |
| Quaternius UAL, Poly Haven, ambientCG, Kenney (CC0) | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Leohpaz | ✅ | ✅ | ✅ | ❓ | ❓ | ❓ |
| Piper | ✅ | ✅ | ✅ | ❓ (depende da voz) | ❓ | ❓ |
| Chatterbox | ✅ | ✅ | ✅ | ✅ (com marca d'água) | ✅ | ✅ (com marca d'água) |
| Suno grátis | ✅ | ✅ | ✅ | ❌ | ❌ | ❌ |
| Suno Pro | ✅ | ✅ | ✅ | (c) cota de downloads | ❓ | (c) |
| ElevenLabs Music Free e Starter | ✅ | ✅ | ✅ | (c) | ❌ (sem streaming) | (c) |
| Creator Store | ✅ | ✅ | ✅ | ✅ no Roblox | ❓ | ✅ no Roblox |
| Incompetech | ✅ | ✅ | ✅ | (c) com crédito | (c) com crédito | (c) com crédito |
| Higgsfield | ❓ | ❓ | ❓ | ❓ | ❓ | ❓ (plano e licença não conferidos) |
| Gaea Community | ✅ | ✅ | ✅ | ❓ | ❓ | ❌ (proibida para uso comercial) |

---

## 13. Pendências

### 13.1 Infraestrutura

- **`wally.toml` × `wally.lock`:**
  - **O que acontece:** o `wally.toml` aponta o índice oficial (`UpliftGames/wally-index`), mas o `wally.lock` diz `registry = "test"`.
  - **Por quê:** o Wally 0.3.2 escreve sempre "test" quando gera o lock (função `from_resolve`, no `lockfile.rs`). A instalação não usa esse campo: ela lê o registro de cada pacote.
  - **Conclusão:** **inofensivo, não precisa corrigir.** Não li todo o código do Wally (`resolution.rs` e a pasta `commands/`) e não achei issue sobre isso no GitHub.
- **C1 a C5 (PIPELINE §2.3): feitas em 30/11**, com backup em `C:\Users\Kanex\DARK-brutos\backups\`:
  - C1: a `roblox-dev-skill` voltou a carregar;
  - C2: 145 SKILL.md sem o BOM (marca invisível no começo do arquivo);
  - C3: "dark" entrou no `gerar_catalogo.py`;
  - C4: 18 das 19 skills redundantes saíram do projeto (86 → 68); a `roblox-vfx` fica até a decisão sobre o vfxskill;
  - C5: `.claude\skills` e `.claude\agents` foram para o `.gitignore`; a biblioteca é a fonte.
- Remover o conector órfão de `OneDrive\Desktop\DARK`.
- Antes de apagar o mundo de teste (já autorizado em 28/11), exportar o `.rbxm` para `99_Arquivo`.
- **Planilha e Drive: feitos em 30/11.**
  - Backup das duas versões em `C:\Users\Kanex\DARK-brutos\backups\planilha-30-11\` (`local.xlsx` e `drive.xlsx`).
  - A comparação célula a célula das 8 abas achou só 4 diferenças, todas na coluna Observações da aba Tarefas (ANI-008, VFX-001, SOM-001 e CUT-001):
    - a versão local tinha as notas de 29/11;
    - a do Drive estava vazia ou tinha o mesmo texto, só que sem o final.
  - Não havia conflito: a versão local continha tudo o que estava no Drive e virou a versão mesclada.
  - Registrado na planilha:
    - AMB-009 Feito (Tripo pelo site Pro, sem assinatura nova);
    - SOM-001 e GD-084 em andamento;
    - notas em PER-001, VFX-001, AMB-011 e SIS-133.
    - Progresso: 2,9% (25 de 859).
  - Sincronização: primeiro a simulação (`-Simular`), conferida, depois a cópia de verdade.
    - Subiram 657 arquivos (≈957 MB): a biblioteca Megascans e Poly Haven, as conversões do Reino Cinzento, as animações Motifect, 4 scripts e a planilha.
    - Nada foi apagado no Drive, não havia mudança de pasta pendente e não houve falha.
    - A planilha no `H:` ficou idêntica à local.

### 13.2 Registros para atualizar (com seu OK)

> **30/11:** o ESTADO e as linhas do PIPELINE marcadas abaixo foram atualizados. GDD e Marcos não foram mexidos: as datas e a NG+ são decisões suas.

- **ESTADO (atualizado em 30/11):**
  - skills: de 6 para 68 (eram 86 antes da C4);
  - Megascans: já baixados;
  - Cell Fracture: virou extensão;
  - Tripo: não está ligado como MCP;
  - Audacity e JangaFX: instalados.
- **Planilha (continuam abertos: dependem do mapa dos 94 ou de decisão sua):**
  - aba Ferramentas (diz que faltam a chave, o Grupo e as bibliotecas);
  - nomes antigos;
  - tarefas fora do escopo do GDD no lançamento (VFX-020, GD-040, CUT-046);
  - "Pessoa 2" (GD-012, CUT-001);
  - MUN-001 × inventário.
- **GDD e Marcos:**
  - datas (26/07/2027 e beta em 12/07) × "sem prazo";
  - NG+ no lançamento × Atualização 3.
- **PIPELINE (atualizado em 30/11, menos o TTS):**
  - EmberGen "não instalar" → instalado, em teste, só para avaliar;
  - Audacity "não temos" → instalado;
  - verba de atores e compositor → fora (nada de contratar);
  - vfxskill "no lugar" → testado; a troca é decisão sua;
  - TTS 1001/1002: falta testar se o TTS do Roblox fala pt-BR.

### 13.3 O que não consegui confirmar

> **Confirmado em 30/11:**
> - o teste do JangaFX foi ativado no download (você confirmou);
> - o Rigify e o Node Wrangler estavam desligados e agora estão ligados;
> - as vozes do Piper: cadu, faber e jeff com dados CC0, edresson CC BY 4.0; o Piper roda só no processador no Windows;
> - o Chatterbox cabe na placa de 8 GB (3,4 GB no pico);
> - a `roblox-vfx` ocupa 1,3 MB; os ~250 MB são uma preparação que ela pede e que nunca foi feita aqui.
>
> O resto da lista continua sem confirmação.

**JangaFX**
- Se o teste foi ativado.
- A automação e os formatos de malha.
- Os requisitos do LiquiGen, do IlluGen e do GeoGen.

**Studio, Tripo e Blender**
- Se as 10 peças CEN estão mesmo no Grupo (o Studio estava fechado).
- O que já foi gerado no site do Tripo.
- Se o Rigify e o Node Wrangler estão desligados (pelas preferências, parecem).

**Vozes**
- Se o TTS do Roblox fala pt-BR.
- A licença de cada voz do Piper, e se o Piper roda só no processador no Windows.
- Se o Chatterbox cabe nos 8 GB da placa.

**Música**
- Os termos do Waveform e do LMMS.
- O uso da Creator Store fora do Roblox.
- O Udio e o Splice INSTRUMENT.

**Licenças e preços**
- O saldo e a licença do Higgsfield.
- As licenças de Leohpaz, Motifect e Megascans (Fab).
- Onde foi parar o Sonniss.
- Os preços de RAM, Cascadeur e Gaea.

**Outro**
- O tamanho real da roblox-vfx.

### 13.4 Decisões antigas ainda abertas

- **Do GDD (§13):**
  - nome do jogo;
  - frase da tela de morte;
  - termo "Oco" (GD-013/015);
  - quais 4 chefes têm ajuda;
  - montarias e raça monstro;
  - calendário de eventos (o modelo foi aprovado em 30/11; falta o calendário em si);
  - GD-047 e POS-027.
- **Outras:** Sonniss, EULA do Fab, ID verificada da conta, aparência dos "Rios de Sangue" e Vazio Coroado.
- O resto está no PIPELINE §16.

---

## 14. Plano de produção (piloto: Reino Cinzento)

O escopo do Reino Cinzento não muda: o plano só coloca em ordem as tarefas que já existem.

### Etapa 0: preparar (sem custo)

1. Receber suas respostas da parte 15. **Feito em 30/11.**
2. Fazer as correções C1 a C5 e atualizar os registros, com seu OK. **Feito em 30/11** (parte 16).
3. Fazer o mapa dos 94 personagens: papel, dimensão, tamanho, bloco ou orgânico, chefe ou não. O Arquiteto de Personagens pode fazer a proposta, e o mapa só vale com o seu OK.
4. Fazer o backup `.rbxm` do mundo atual em `99_Arquivo`. Depois, apagar e refazer.

### Etapa 1: pilotos (provar cada rota com uma peça)

| Piloto | O quê | Tarefas | Pronto quando | Custo |
| --- | --- | --- | --- | --- |
| P1 | Arco gótico + muralha com o material MAT_PedraAntiga | MUN-001, MUN-009 | Passa na revisão (triângulos, textura 1024) e fica realista no Studio | 0 |
| P2 | "Golpe Descendente de Cinzas": animação, VFX e som juntos | ANI-008, VFX-001, SOM-001 | Os marcadores disparam o rastro, o impacto e o som, e o servidor decide o dano | 0 |
| P3 | Flipbook de cinza, brasa e fumaça: EmberGen (teste, só avaliação) × vfxskill × bibliotecas grátis × Blender (`bx-vfx-fx`) | VFX-001 | A comparação em 1024 no celular mostra qual rota liberada entrega o efeito. Se o EmberGen vencer, fica anotado como refazer com ferramenta liberada antes de publicar | 0 (só avaliação; nada de compra) |
| P4 | Cutscene "Chegada ao Reino Cinzento" (≈22–23 s) com a voz escolhida (teste feito em 30/11, parte 8.2) | CUT-001, 002, 003, 010, 011 | Roda no PC e no celular, e dá para pular | 0 |
| P5 | Um personagem que já está no site do Tripo, levado até o Studio | PER-004 | Fica animado no Studio, no tamanho certo, sem gerar de novo | 0 |
| P6 | Relevo: GeoGen (teste, só avaliação) × heightmap do Blender | MUN-009, MUN-010 | O relevo fica bom no Terrain do Roblox, feito com ferramenta liberada | 0 (só avaliação; nada de compra) |

**Autorizado em 30/11:** o P3 e o P6 podem usar o teste do JangaFX (EmberGen, LiquiGen, IlluGen e GeoGen) quando ajudar de verdade, só para avaliar. O que sair dele fica na pasta de avaliação e nunca vai para o jogo publicado (parte 4.3).

### Etapa 2: fatia vertical (Marco 2)

Juntar os pilotos numa área pequena: um inimigo com IA, o 1º chefe com 2 fases, Âncora e Elo, e o salvamento. (Na planilha, o Marco 2 ainda usa o nome antigo "Soldado Oco".)

### Etapa 3: Reino Cinzento Alfa, em lotes

- **Mundo, nesta ordem:**
  1. MUN-009/010: terreno e limites.
  2. MUN-025: Aldeia inicial.
  3. MUN-029: Estrada do Rei e ponte quebrada.
  4. MUN-026: Floresta Podre.
  5. MUN-028: Cemitério e Catacumbas.
  6. MUN-027: Castelo em Ruínas.
  7. MUN-030 a 034: rio, cais, torre de vigia, moinho, covil da aranha e rota de barco.
- **Personagens:** em lotes por tamanho, só depois do mapa dos 94. Os chefes só ganham nome novo depois do mapa.
- **Cada lote:** dry-run → seu OK → gerar → revisar → integrar → testar no DEV.

### Eventos (modelo aprovado em 30/11)

- **No lançamento:** Lua Vermelha (já está no GDD) + 1 atividade rotativa.
- **Depois:** 1 evento principal por mês + 2 ou 3 atividades menores em rotação.
- **Reaproveitáveis:** os eventos voltam em outros meses, com ajustes.
- **Lua Vermelha:** evento especial.
- **Recompensas equilibradas:** nada de poder que desequilibre o jogo, e o que for exclusivo volta depois (na rotação ou por outro caminho), para quem chegar tarde.
- O evento é sempre opcional e nunca trava a história.
- **Ligar e desligar sem atualizar o jogo:** ConfigService (skill `rbx-configs-experimentation` do Studio).
- **Ainda aberto:** o calendário (quais eventos e em que meses), que está nas decisões do GDD §13.

### Estrutura do mundo (decidido em 30/11: opção C)

- Fica a estrutura aprovada no GDD: as 5 dimensões, com o escopo da 1.0 sem mudança (Reino Cinzento e Terras Congeladas).
- A ideia de "4 mundos básicos + 1 central" **não** altera essa estrutura.
- Qualquer ideia diferente fica como proposta separada, em `docs/propostas/`.

---

## 15. Perguntas (só o que depende de você)

> **Todas respondidas em 30/11/2026.** As respostas e o que foi feito estão na parte 16.

1. **Urgente, porque a Black Friday acaba em 30/11:** você ativou o teste do JangaFX? Posso usá-lo no P3 e no P6, só para avaliação?
2. Quer comprar algo na Black Friday? Recomendo que não.
3. Estrutura do mundo: A, B ou C?
4. Os "3 finais" são uma ideia nova? Se forem, entram na 1.0 ou na Atualização 3?
5. Eventos: o modelo da parte 14 serve?
6. Posso criar os 2 agentes narrativos (na biblioteca, instalados só no DARK) e fazer o mapa dos 94?
7. Blender: quais add-ons grátis instalo (parte 5)? Ligo o Rigify e o Node Wrangler?
8. Posso avaliar a vfxskill na quarentena, sem rodar o `upload.mjs`?
9. Teste de voz: Piper, Chatterbox ou os dois?
10. Posso fazer as correções C1 a C5, atualizar os registros desatualizados e sincronizar o Drive (parte 13.1)?
11. Com o que refazer a arte orgânica dos monstros?
    - Krita, à mão.
    - Higgsfield: o saldo e a licença ainda não foram conferidos, e ele treina com o que você gera.
    - Outra ferramenta.

As perguntas antigas continuam no PIPELINE §16.

---

## 16. Respostas de 30/11/2026 e o que foi feito

Suas respostas valem como decisão e estão em `docs/decisoes.md`. Nada foi comprado, publicado ou gerado com crédito, e nenhum DataStore foi tocado. O trabalho do Reino Cinzento ficou como estava.

| # | Assunto | Sua resposta | O que foi feito | Situação |
| --- | --- | --- | --- | --- |
| 1 | JangaFX | O teste foi ativado no download. Usar no P3 e no P6 quando ajudar, só para avaliar | Regra registrada (parte 4.3): pasta de avaliação, nunca no jogo publicado, e a troca anotada antes de publicar | Pronto para o P3 e o P6. Vence por volta de 29/12/2026 |
| 2 | Compras | Nada, em nenhuma promoção. Nenhuma assinatura e nenhum crédito | Registrado nas partes 4.5 e 11. Ferramenta paga só aparece como alternativa futura | Decidido |
| 3 | Estrutura do mundo | Opção C: fica a estrutura do GDD, e o escopo da 1.0 não muda | Registrado na parte 14. O GDD não foi mexido | Decidido |
| 4 | Três finais | Ideia nova: proposta pendente, fora do canon | `docs/propostas/tres-finais.md`: 4 formas de fazer e 3 momentos possíveis, com o impacto de cada um | Espera a sua escolha |
| 5 | Eventos | Modelo aprovado | Registrado na parte 14 | Decidido. Falta o calendário |
| 6 | Agentes narrativos | Criar os 2, sem poder mudar o canon | Criados na biblioteca e instalados só no DARK (parte 10) | Feito. Reinicie a sessão para carregar |
| 7 | Blender | Ligar Rigify e Node Wrangler; nada externo | Os 2 ligados e salvos nas preferências. Nada foi baixado | Feito |
| 8 | vfxskill | Avaliar isolado, sem enviar nada | Teste com 4 texturas do Reino Cinzento (parte 7.1) | Feito. A troca é decisão sua |
| 9 | Voz | Testar Piper e Chatterbox, sem serviço pago e sem clonar voz | Teste com 5 falas e 5 vozes (parte 8.2) | Feito. A escolha é sua |
| 10 | C1 a C5, planilha e Drive | Só as correções autorizadas; planilha com backup e mescla; depois, sincronizar | C1 a C5 feitas (PIPELINE §2.3); ESTADO e PIPELINE atualizados; planilha com backup e mescla, sem conflito; Drive sincronizado sem apagar nada (parte 13.1) | Feito |
| 11 | Arte dos monstros | ChatGPT → Tripo; Krita e Higgsfield opcionais | Passo a passo em `docs/pipeline-3d.md`: análise da imagem, preparo e dry-run antes de gastar crédito | Espera a 1ª imagem |

### Como usar o Rigify e o Node Wrangler

- **Rigify** (esqueleto dos monstros e chefes orgânicos; jogador e humanos continuam no R15):
  1. Add → Armature → escolher um metarig (humano, quadrúpede, lobo, pássaro e outros).
  2. Encaixar os ossos no corpo do modelo.
  3. Na aba da Armature, clicar em Generate Rig.
  4. Exportar só os ossos DEF, com no máximo 4 ossos por vértice (`docs/pipeline-3d.md`).
- **Node Wrangler** (materiais):
  - Ctrl+Shift+T no Principled BSDF: escolhe os mapas PBR (cor, normal, aspereza, metal) e liga tudo de uma vez.
  - Ctrl+Shift+clique num nó: mostra só aquele nó na tela, para conferir um mapa.

### O que ainda depende de você

1. **vfxskill:** instalar no DARK (sem o `upload.mjs`) e tirar a `roblox-vfx`, que continua guardada na biblioteca?
2. **Os 5 agentes `roblox-asset-*`:** manter ou tirar do projeto? Eles esperam um "orquestrador" que não existe aqui.
3. **Voz:** qual voz (parte 8.2), e de onde vem a voz feminina: o Kokoro (grátis, ainda não testado) ou um áudio de referência de alguém que autorize?
4. **Três finais:** manter a ideia? Qual forma e em que momento?
5. **`scenario-blender-expert`:** trocar a cópia do projeto (18/11) pela da biblioteca (29/11)?
6. **Mapa dos 94:** posso pedir a proposta ao Arquiteto de Personagens?
7. **1ª imagem de monstro do ChatGPT:** quando chegar, faço a análise, o preparo e o dry-run, e mostro os créditos antes de gerar.
8. **As antigas:** datas do GDD × sem prazo, NG+ no lançamento × Atualização 3, EULA do Fab, `Maw J Laygo.fbx`, conector órfão e o resto da parte 13.4 e do PIPELINE §16.

---

## Fontes (lidas em 29/11/2026)

- **JangaFX:** página de preços, EULA (versão de 19/07/2025) e páginas do EmberGen, LiquiGen, IlluGen e GeoGen.
- **Wally 0.3.2:** código no docs.rs (`lockfile.rs`, `installation.rs`).
- **Piper:** GitHub rhasspy/piper (arquivado) e OHF-Voice/piper1-gpl; Hugging Face piper-voices.
- **Chatterbox:** GitHub e Hugging Face da Resemble AI.
- **Roblox:** documentação da Open Cloud (assets), `AudioTextToSpeech`, envio de áudio, Creator Store e envio de vídeo.
- **Música:** REAPER, Waveform, LMMS, Splice, Suno (preços e termos), ElevenLabs (preços e termos de música), Incompetech e Free Music Archive.
- **Não consegui ler:** OpenGameArt (erro 403), a página de licença de áudio do Roblox (erro 403) e o Udio.
