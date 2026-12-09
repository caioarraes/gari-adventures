# Mecânicas

## Ciclo central

Enfrentar inimigo → obter material → transformar material → ficar mais capaz → enfrentar novos inimigos.

## Definido

| Inimigo | Ataque | Material | Uso |
|---|---|---|---|
| Notebook | Só contato | Célula 18650 | Powerbanks, os únicos que guardam a carga da pistola |
| Micro-ondas | Atira ondas | Motor | Pistola-dínamo |
| Fios usados | Contato e chicotada elétrica, que tira aterramento | Cobre | Malha de aterramento e reposição dos pontos dela |

A garrafa PET, a bolsa, o pneu e o solado saíram do jogo em 2026-11-20. O uso real de cada material está em [reciclagem.md](reciclagem.md).

**Clareza é requisito:** o jogador precisa ver quanto tem, quanto falta e para que serve cada material. Veio do teste do usuário em 2026-11-19.

## Provisório no protótipo

Valores e detalhes para teste. Não são decisões finais.

- A vassourada derrota inimigos, que deixam o material no chão. Encostar o recolhe.
- **Apresentação do item:** na primeira montagem de cada um dos oito itens, o jogo pausa e apresenta a cadeia inimigo → material → item, uso real, cuidado e efeito fictício, identificado por "No jogo:". A linha "Saiba mais (links nos créditos)" mostra os títulos completos das fontes em texto simples, sem links. Espaço ou A completa a animação e depois fecha.
- **Notebook:** inimigo básico. Anda de um lado para o outro e machuca no contato. Deixa uma célula.
- **Powerbank:** cada 3 células montam um powerbank com a tecla Q, até 3. A pistola só guarda carga neles: 0 sem nenhum, depois 3, 6 e 9. Pode ser montado antes da pistola. Com os 3 montados, cada célula nova recarrega a pistola (D-021).
- **Micro-ondas:** atira ondas na direção do gari quando ele está perto. Deixa um motor.
- **Pistola-dínamo:** 3 motores montam a pistola com a tecla R. Ela começa com a carga cheia, cada tiro gasta 1, e o dínamo gera 1 de carga a cada 1,2 segundo. Depois de montada, a linha de motores some da tela e as linhas de baixo sobem.
- Os materiais não têm limite de quantidade. O limite que importa é a carga da pistola.
- As faíscas atravessam a cerca, o gari não. Derrotar o micro-ondas atrás dela abre o caminho.
- **Fase 1 (versão 3, 2026-11-21):** cerca de 172 unidades e 6 ecopontos. Sequência: notebooks e plataformas, faixa eletrificada curta, primeiro micro-ondas com uma caixa de escudo, torre com micro-ondas no alto, terceiro micro-ondas atrás de uma caixa, abismo com plataformas e 2 micro-ondas para derrubar de longe, cerca, fios com uma faixa eletrificada no meio, chão eletrificado grande, gerador e portão.
- **Regras de posicionamento dos micro-ondas:** um atirando por vez, com mais de 6 unidades entre eles. Nenhum a menos de 6 unidades de um ecoponto ou de um ponto de pouso. Pousos sobre plataformas e torre com pelo menos 3 unidades livres.
- **Escudo:** ondas e faíscas param em caixas, paredes e plataformas. A cerca fica numa camada de colisão própria, então as faíscas ainda a atravessam.
- Cada mecânica aparece primeiro num lugar seguro e depois num desafio.
- **Motor extra:** depois da pistola, cada motor recolhido recarrega a energia por completo.
- Não há lanterna, por decisão do usuário.
- **Vida:** o gari tem 3 pontos. Ser atingido tira 1, empurra e dá 1 segundo de proteção.
- **Queda:** tira 1 ponto e leva ao último ecoponto.
- **Derrota:** com a vida em zero, o gari volta ao último ecoponto com a vida cheia. Materiais, melhorias e inimigos derrotados são mantidos.
- **Ecopontos:** encostar ativa o ponto de retorno e recupera a vida. Há 6 na fase 1 e 4 na fase 2.
- **Fios usados:** andam e, quando o gari chega perto, dão uma chicotada elétrica a cada 2 segundos. Deixam cobre.
- **Malha de aterramento:** 3 cobres fazem a malha com a tecla F. Ela aparece como solas de cobre nas botas e tem 3 pontos de aterramento. Cada 1,5 s de pé no chão eletrificado e cada chicotada de fio tiram 1 ponto. A tecla F gasta 1 cobre por ponto que falta. Sem pontos, as solas somem e o chão volta a dar choque. Na derrota, a malha volta com pelo menos 1 ponto (D-020).
- **Chão eletrificado:** fica antes do caminhão e é visível desde o começo do trecho. Só dá choque quando o gari está de pé sobre ele: pular por cima não machuca. Sem a malha, cada choque tira 1 de vida e joga o gari de volta. Com a malha, ele atravessa e solta faíscas de aterramento pelos pés.
- O chão dispara raios em zigue-zague entre pontos da placa, às vezes dois de uma vez, com clarão na luz e estalo de raio em tom variado. Quando o gari está em cima, metade dos raios vai até ele. Há também faíscas, brilhos azuis subindo e zumbido que aumenta com a proximidade.
- **Corrente redirecionada:** com a malha, pisar no chão eletrificado deixa o gari carregado por 4 segundos, com faíscas cor de cobre nos pés. Encostar carregado no gerador o liga, e o gerador abre o portão que bloqueia o caminhão.

## Observado no teste

- O micro-ondas atrás da cerca acerta quem fica parado em frente a ela.
- Resolvido em 2026-11-21: motores recolhidos depois da pistola recarregam a energia.

## Hipóteses

Nada aqui foi aprovado. As evidências dos itens implementados estão em [reciclagem.md](reciclagem.md).

| Inimigo | Possível resultado | Ideia |
|---|---|---|
| Lata de alumínio | Proteção | Metal reaproveitado em placas |
| Papelão | Item leve ou plataforma | Material moldável |

## Ainda não definido

As perguntas abertas estão em [duvidas.md](duvidas.md).

## Fase 2: rua da subestação (2026-12-02, refeita em 2026-12-06)

Cerca de 180 unidades, 4 ecopontos e foco em combate (D-022). Nenhum inimigo nem item da fase 1 (D-027): o gari começa só com a vassoura. Cada aparelho novo deixa uma peça, e 3 peças iguais montam um item, com tela de uso real na primeira montagem. Peças a mais, depois do item montado, não têm efeito. O HUD mostra uma linha por material.

| Inimigo | Comportamento | Peça | Item | Efeito no jogo |
|---|---|---|---|---|
| Parafusadeira | Patrulha devagar e avança girando quando o gari chega perto, depois descansa | Redutor | Guincho | R ou RB lança o cabo no gancho aceso mais próximo, até 7,5 de distância, e o motor puxa o gari. Soltar a tecla lança o gari para frente |
| Impressora | Parada, atira folhas em arco a cada 2,6 s | Trilho | Impressora de plataformas | K ou B cria uma plataforma que dura 2 s, com recarga de 4 s contada da criação (D-031). No ar, ela sai embaixo dos pés |
| HD | Liga um ímã por 2 s que puxa o gari, sem dano de contato (D-028) | Ímã | Varredor magnético | Sempre ligado: puxa as peças de longe e limpa os pregos |
| Ventilador | Sopra para um lado por 1,8 s, empurrando o gari | Ventoinha | Purificador de ar | Sempre ligado: abre uma bolha de ar limpo na fumaça |
| Fonte de computador | Patrulha, pisca e solta uma descarga em volta de si a cada 3 s | Placa | Fonte de bancada | F ou Y, encostado no gerador, liga a subestação e abre o portão |

Sequência:

1. **Entrada:** 3 parafusadeiras, a última antes de um gancho seguro para aprender o guincho.
2. **Pátio (arena 1):** onda 1 com 2 impressoras e uma parafusadeira na plataforma; onda 2 com 2 fontes e uma impressora na plataforma. Um gancho no alto.
3. **Campo elétrico:** três faixas de chão eletrificado, 2 HDs e um ventilador. Atravessa com plataformas impressas ou pelos 2 ganchos. Sem malha, pisar o chão dá choque.
4. **Subida:** HD, ventilador e uma fonte no alto. Gancho sobre o muro.
5. **Pregos:** 6 unidades depois do muro. Machucam sem o varredor, que os puxa e limpa.
6. **Subestação (arena 2):** fumaça de cabos queimados que tira vida a cada 1,5 s sem o purificador. Três ondas misturam todos os aparelhos. Depois, a fonte de bancada liga o gerador.

- **Arenas:** a grade fecha quando o gari entra na zona e abre quando a última onda acaba. Aberta, a grade fica suspensa no alto, à vista, e desce ou sobe deslizando com o som do portão. Se o gari sair de entre as grades, por exemplo ao voltar a um ecoponto, a grade abre e a onda continua de onde parou. Encostar na grade não abre.
- **Chegada das ondas (D-032):** cada inimigo de onda nova pisca 1,2 s, desligado, sem tocar nem ser tocado. Depois disso, só passa a agir com o gari a mais de 2,5 dele, ou aos 3 s de aviso.
- **Choque do chão e dos pregos (D-030):** tira 1 de vida e joga o gari de volta para o lado de onde ele veio.
- **Entre fases:** a tela "Rua limpa!" aparece ao chegar ao caminhão da fase 1 e diz que os itens ficam no caminhão. Espaço leva o gari ao começo da fase 2, com vida cheia e só a vassoura.

## Menu, pausa e créditos (2026-12-04)

- **Menu inicial:** o jogo abre pausado num menu com Jogar, Controles, Créditos e Sair. Setas escolhem, Espaço ou Enter confirmam (D-024). O fundo é uma rua em pixel feita com as texturas do cenário, com o gari andando no lugar e um notebook, um micro-ondas e um fio animados como na fase. O HUD fica escondido no menu e nos créditos.
- **Seletor de fases (D-029):** Jogar fase 1 e Jogar fase 2. A fase 2 fica trancada até vencer a fase 1 uma vez, e a liberação fica salva.
- **Pausa:** Esc durante a partida pausa o jogo, com Continuar, Controles e Voltar ao menu principal. Esc de novo volta ao jogo. Voltar ao menu recarrega a cena e perde o progresso.
- **Configurações:** pelo menu inicial ou pela pausa. Três barras ajustam o volume geral, da música e dos efeitos, de 5 em 5%, com as setas ou o direcional. Zero deixa o canal mudo. Um botão liga e desliga a tela cheia. As escolhas ficam salvas para a próxima vez (D-026).
- **Créditos:** abrem pelo menu ou depois da tela "Subestação religada!". Sobem sozinhos, e Espaço pula. Os do fim voltam ao menu. Os nomes do Grupo 3 ficam na constante `INTEGRANTES` de `jogo/tela.gd`. As referências completas são agrupadas por item, incluindo a ITU/UNITAR, com links clicáveis em azul. Passar o mouse sobre um link pausa a rolagem; clicar abre o navegador. Espaço ou A pula os créditos. O nome do jogo e os integrantes recebem maior destaque que as fontes. Os dados ficam em `jogo/cutscene.gd`, sem arquivo de dados separado.
