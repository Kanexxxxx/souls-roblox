# Passagem — 28/11/2026 (sessão 2)

## Feito
- Estilo B decidido. Pesquisa de assets completa em `docs/biblioteca-de-assets/` (00 a 08).
- Baixado para `Drive-DARK`, tudo com `LICENCA.txt` e linha na aba Licenças: VFX (Unity Labs, Kenney, RPicster, Screaming Brain), áudio (Kenney ×4, Leohpaz), UI (Classic Dark Fantasy, Cinder), animações (Quaternius UAL 1 e 2, **13 pacotes do Mixamo**).
- **Mundo (o foco pedido pelo Kainã):** 150 modelos do Poly Haven em `03_Modelos_3D\_Biblioteca\PolyHaven Modelos\<tema>\`, mais texturas e céus das 5 dimensões (tabela "Já baixado" em `04-kits-e-texturas.md`).
- **Decisão (28/11):** nenhum personagem vem da internet. Os ~94 do Redesign saem do Tripo e depois são animados (registrado em `decisoes.md`). Os FBX de personagem do Mixamo foram para a Lixeira.
- **Raio-X do mundo de teste (`ReinoCinzento`):**
  - props do Tripo repetidos (50 pilares, 26 muros, 22 árvores), postos em simetria por código;
  - terreno 62% Rock e 31% vazio, com Neon e Plastic fazendo papel de luz;
  - nomes antigos do GDD e o nome de outro jogo.
  - Dá para aproveitar a iluminação, e o código não depende do Workspace.

## Próximo passo
1. **Apagar e refazer o mundo**, numa sessão própria e com o Studio aberto em modo edição (hoje só o Player estava aberto).
   - Antes de apagar: exportar o `.rbxm` para `Drive-DARK\99_Arquivo`.
   - Depois: terreno esculpido, MaterialVariant com as texturas baixadas, céu HDRI, props do Poly Haven reduzidos no Blender e peças do Tripo a partir da arte de `Ambientes`.
2. **Megascans no Fab** (precisa do OK do Kainã para aceitar o EULA): ruínas, muros, lápides, ossos, caixões, peças góticas, Ice Cliff, pântano e rocha de caverna. No Fab também ficam o Motifect Combat e o Injured.
3. Opcional:
   - Mixamo de cena (rugidos e mortes, em `07-cutscenes.md`);
   - Sonniss GDC 2026: 7,47 GB em `C:\Users\Kanex\DARK-brutos`, copiar só uns 70.

## Notas técnicas
- **Scripts reaproveitáveis** em `Drive-DARK\00_Gestão\_scripts do Claude\`:
  - `registrar_licencas.py lote.json`;
  - `baixar_ph_modelos.py`;
  - `baixar_texturas_mundos.py` (sempre com `--simular` primeiro);
  - rodar com `py -I -X utf8`.
- **Poly Haven:** `api.polyhaven.com/files/<id>` (o FBX 1k vem com `include` das texturas). **ambientCG:** `/api/v2/full_json?id=X&include=downloadData` devolve o ZIP 1K-PNG.
- **Mixamo:** o clique confiável é JS `focus()` no botão Download do modal mais a tecla Enter. A URL aceita `&query=`, e o Chrome traduz a página (Download vira Baixar). Nunca marcar "Do not show this warning".
- **Fab:** `/i/listings/<uid>` e `/i/listings/search?is_free=1&q=...` pelo Chrome logado. Da Creator Store, nada com script.
- **Tripo:** `anim rig` custa 25 créditos e `retarget` 10 por animação. Sempre `--dry-run` e OK do Kainã.
- `list_roblox_studios` vazio quer dizer Studio fechado ou só o Player aberto.

## Decisões pendentes do Kainã
- Aceitar o EULA do Fab (licença Individual grátis) para o Megascans e o Motifect.
