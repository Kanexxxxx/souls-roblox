# Decisões de design do DARK

> Leia antes de decidir qualquer coisa de design. Fonte completa: Pilares e GDD (cópias em `Drive-DARK/_Docs online (cópia de leitura)`).

- Personagem **híbrido**: esqueleto R15 (animações compartilhadas) + malhas/armaduras próprias.
- 4 classes no lançamento: Cavaleiro, Shinobi, Feiticeiro, Berserker.
- Escopo 1.0: Reino Cinzento + Terras Congeladas; as dimensões 3–5 entram em atualizações.
- **Mundo grande:** o jogo completo terá ≈ 50% do mapa do Elden Ring (~40 km²). Cada dimensão tem ≈ 3×3 km (~10.000×10.000 studs, centralizada na origem). O lançamento sai com ≈ 16 km².
- **Um place por dimensão** no mesmo universo (os saves são os mesmos), ligados por portais com TeleportService. O grupo do co-op viaja junto. Cada place usa StreamingEnabled. Motivo: acima de ~20 mil studs do centro, a precisão do Roblox começa a falhar.
- **Montaria no lançamento, só para viajar:** não luta montado e não entra em masmorras nem arenas. Soma-se à viagem rápida entre Âncoras e aos portais.
- **Ponto de descanso = Âncora**, nunca "fogueira", que é do Dark Souls. A Âncora é um pilar de pedra com correntes que prende a alma ao mundo para o Vazio não levá-la; nela o jogador cura, reabastece os frascos, salva, sobe de nível e viaja. Ao lado da porta de cada chefe há um **Elo**, o ponto de retorno: no máximo ~30 s de caminhada, sem inimigos no caminho. Quem morre na luta volta no Elo.
- **Mundo grande precisa ser cheio:** algo interessante a cada 30–60 s de caminhada, peças modulares reaproveitadas e geração de terreno.
- **Pilares e GDD** (29/10/2026): os documentos `Pilares do Jogo — DARK` (aprovado) e `GDD vivo — DARK (v0.2)` ficam em `01_Design_e_História`. Antes de decidir qualquer coisa de design, consulte os dois. Resumo:
  - **Dificuldade única**, sem modo fácil, mas justa: todo ataque tem aviso e o chefe nunca reage ao botão apertado. Todo inimigo tem ponto fraco, e alguns chefes têm imunidades. A IA adaptativa é só nos chefes principais.
  - **Co-op de até 4 jogadores**, com jogo cruzado entre as plataformas do Roblox. Em grupo, o dano de cada jogador cai e o chefe resiste mais. A ajuda de NPC existe em só metade dos chefes, e os 2 chefes finais são sem ajuda.
  - **Itens únicos de chefe** só melhoram derrotando o mesmo chefe de novo. Os chefes principais não voltam; para enfrentá-los de novo existe a **Nova Jornada (NG+)**, que entra no lançamento.
  - **Raças:** Humano, Elfo e 1 monstro, todas no mesmo corpo R15. **Montarias:** 2–3 de chão no lançamento; o dragão chega na Atualização 2. A árvore de habilidades fica fora do lançamento.
  - **Vendas:** visual, passes e materiais de melhoria só até +5. Nunca poder direto nem caixinhas aleatórias pagas.
  - **Salvamento:** salva sozinho com frequência, nunca no meio de luta de chefe.
  - **Classificação no Roblox:** lança na **Moderada** (sangue leve ou estilizado, sem romance, sem conteúdo sexual) e sobe para **+18 só no futuro** (POS-027). Essa subida não tem volta e exige refazer o questionário de maturidade antes de qualquer conteúdo +18.
  - **Propriedade intelectual:** as mecânicas podem ser usadas à vontade; nomes, personagens, arte, música e textos são sempre próprios. Nunca copie Torrent, "YOU DIED", Estus, Malenia ou "fogueira". O termo "Oco", que vem da premissa, deve ser revisto na GD-013.
- Nome do jogo ainda em aberto (provisório "DARK").
- **Mundo (cenário) dark fantasy realista, nunca em blocos.** A referência oficial são as 20 imagens de `02_Arte_Conceitual\Ambientes`. As versões quadradas estão em `99_Arquivo (versões antigas)\Ambientes quadrados (estilo bloco - NÃO USAR)`. Em pedidos de imagem ou 3D para IA, **nunca** escreva "Roblox", "blocky", "voxel" ou "Minecraft".
- **Estilo dos personagens: EM ABERTO (28/11/2026).** O Kainã acha que nem tudo precisa ser realista: no Roblox a graça é o boneco quadradinho.
  - Contagem da arte atual (Redesign v3, 94 personagens; os números 12, 15, 30, 37, 40 e 41 não existem): **92 em blocos** (corpo de cubos com textura realista), **1 misto** (059, cabeça de cão realista e corpo em bloco) e **1 orgânico** (051 Rato dos Lacres).
  - Opções:
    - **A.** Tudo em bloco com material realista: coerente e com cara de Roblox.
    - **B.** Jogador e NPCs humanos em bloco (R15); monstros e chefes orgânicos e realistas, para dar contraste e ameaça. É a recomendação do Claude.
  - Regra: misturar só seguindo um critério fixo (ex.: B), nunca personagem a personagem.
  - Decidir **antes** de gastar créditos do Tripo com personagens.
- **Tripo:** o site está no plano **Pro** do Kainã. Os modelos gerados são dele e podem ter uso comercial; não precisa conferir licença a cada modelo.
- **Testes grátis** de ferramentas pagas: podem ser usados se a ferramenta for realmente boa. Antes de assinar:
  - confirmar com o Kainã qual teste;
  - conferir que o que foi baixado no teste continua liberado depois de cancelar;
  - cancelar antes da cobrança.
- **`.env` no Drive** ("Código DARK (do PC)"): fica lá por decisão do Kainã (o Drive é só dele). Não sugerir apagar de novo.
