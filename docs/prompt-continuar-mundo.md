```text
Continue a construção do primeiro mundo do DARK, o Reino Cinzento, do ponto onde parou. A construção começou em 29/11. Desde então entraram decisões, documentação e ferramentas novas que você ainda não usou. O mundo precisa ficar bom de verdade: bem modelado, com texturas boas, grama e vegetação, construções caprichadas, fácil de entender e com sensação de mapa grande.

1. ANTES DE MEXER EM QUALQUER COISA, entenda onde parou:
   - Leia PASSAGEM.md, docs/ESTADO.md, docs/decisoes.md e a parte 14 do docs/PLANO_DE_PRODUCAO_DARK.md (Etapa 0, pilotos P1 e P6, Etapa 3 com a ordem das áreas).
   - Leia também docs/pipeline-3d.md, docs/fontes-de-assets.md, docs/biblioteca-de-assets/00-resumo.md e 04-kits-e-texturas.md, e o PIPELINE_ARTE_E_MODELAGEM_DARK.md. Para achar o resto, use obsidian search em vez de abrir arquivo por arquivo.
   - Veja o git log desde 29/11.
   - Deixei estudos abertos. Rode list_roblox_studios e get_studio_state, e no Blender get_addon_status e get_scene_info. Diga em poucas linhas o que está aberto. Se não der para saber o que é, me pergunte.
   - Faça o inventário do que já existe:
     - o mundo atual no Studio;
     - Drive-DARK\03_Modelos_3D\Cenario_ReinoCinzento (10 peças feitas no Blender e as conversões Megascans/Poly Haven);
     - a pasta _Biblioteca;
     - os 20 ambientes de referência em 02_Arte_Conceitual\Ambientes.
   - Me mostre um resumo curto: o que existe, o que presta e o que deve ser refeito.

2. USE AS FERRAMENTAS NOVAS. Carregue as skills que servem para cada passo antes de fazer:
   - Direção de arte e mundo: bx-genre-soulslike, bx-dark-gritty-mood, bx-fantasy-worlds, bx-environment-artist, ash-roblox-world-level-design, scenario-roblox-environment.
   - Modelagem e textura: bx-blender-director, scenario-blender-expert (versão de 29/11), bx-materials, bx-texture-workflow, bx-vegetation-artist, bx-set-dressing, bx-scene-assembly.
   - Para o Roblox: scenario-blender-export, bx-lod-pipeline, bx-collision-proxy, ash-roblox-asset-pipeline.
   - Qualidade e desempenho: bx-qa-review, ash-roblox-performance-optimization, scenario-roblox-performance, roblox-dev-skill.
   - Skills do próprio Studio (list_roblox_skills): rbx-convert-to-streaming, rbx-scene-analysis e rbx-perf-profiling.
   - Blender: Rigify e Node Wrangler estão ligados.
   - JangaFX (GeoGen para o relevo, piloto P6): só para avaliar. O que sair dele nunca vai para o jogo publicado.
   - Agentes (só fazem propostas, eu aprovo):
     - diretor-narrativo, para a história de cada área: por que aquele lugar existe e o que aconteceu ali;
     - arquiteto-de-personagens, para dizer quais monstros e NPCs vivem em cada área.

3. TAMANHO DO MAPA (decidido em 30/11, está em docs/decisoes.md):
   - Atravessar o Reino Cinzento em linha reta, andando, leva no mínimo 20 a 25 minutos: ≈ 19.000 a 24.000 studs de lado (≈ 6 a 7 km), centralizado na origem.
   - Hoje o mapa tem uns 5 a 10 minutos de travessia. Meça o atual e planeje o novo neste tamanho.
   - Desenho souls-like:
     - o caminho nunca é reto: tem subidas, desvios, neblina e inimigos;
     - portões trancados e chaves (a porta fechada obriga a seguir outro caminho);
     - atalhos que só abrem depois;
     - marcos visíveis de longe.
   - Mapa cheio, nunca vazio: vilas, casas, NPCs, missões e tarefas secundárias e segredos, para desviar da história principal. Meta: algo interessante a cada 30 a 60 segundos de caminhada.
   - Peça ao diretor-narrativo e ao arquiteto-de-personagens as propostas das missões secundárias e de quem vive em cada lugar.
   - StreamingEnabled é obrigatório, para o celular carregar só o que está perto do jogador.

4. ORDEM DO TRABALHO (cada etapa só depois do meu OK):
   1. Etapa 0: backup .rbxm do mundo atual em 99_Arquivo antes de apagar qualquer coisa. Apagar e refazer já está autorizado.
   2. Planta do mundo vista de cima, no tamanho novo, com as áreas da Etapa 3, as vilas e as missões secundárias (Aldeia inicial, Estrada do Rei e ponte quebrada, Floresta Podre, Cemitério e Catacumbas…), o caminho principal, os marcos e os atalhos. Me mostre antes de construir.
   3. Relevo esculpido (P6) e limites do mapa.
   4. Piloto P1 (arco gótico + muralha com MAT_PedraAntiga) no padrão de qualidade.
   5. Depois, área por área, com terreno, materiais PBR, grama, vegetação, construções e iluminação.
   - A cada etapa, tire screenshot no Studio (screen_capture) e me mostre antes de seguir.

5. PADRÃO DE QUALIDADE (CLAUDE.md, regra 9):
   - Dark fantasy realista, nunca em blocos, nunca formas geométricas feitas por código.
   - Use assets escaneados/PBR (Megascans, Poly Haven), modelos gerados a partir da arte e terreno esculpido.
   - O jogador deve entender o caminho sem placa: marcos visíveis e luz guiando.
   - Precisa rodar no celular: texturas até 1024, triângulos dentro do orçamento, LOD, StreamingEnabled.

6. REGRAS QUE CONTINUAM:
   - Nada de compras, assinaturas ou créditos.
   - Tripo só com estimativa de créditos e meu OK.
   - Todo asset é publicado no Grupo 563418151.
   - Código só em src/. O mundo fica no Studio.
   - Nunca mexa em DataStores de produção. Nunca mostre a chave do .env.

7. AO FECHAR CADA ETAPA:
   - Atualize a planilha (Status e "Concluído em"), a % no docs/ESTADO.md e o PASSAGEM.md.
   - Faça commit e push no GitHub.
   - No fim do dia, sincronize o Drive (primeiro com -Simular).

Fale comigo em português simples. Não sou programador nem modelador 3D.
```
