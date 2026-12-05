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
- **Apresentação do item:** na primeira vez que o jogador monta o powerbank, a pistola-dínamo ou a malha, o jogo pausa e mostra uma tela animada com a cadeia inimigo → material → item, o uso real, um cuidado real, onde saber mais e o efeito no jogo. A linha "Saiba mais em" cita o nome de duas fontes de [reciclagem.md](reciclagem.md). Espaço completa a animação e depois fecha.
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
- **Ecopontos:** encostar ativa o ponto de retorno e recupera a vida. Há 3 na fase.
- **Fios usados:** andam e, quando o gari chega perto, dão uma chicotada elétrica a cada 2 segundos. Deixam cobre.
- **Malha de aterramento:** 3 cobres fazem a malha com a tecla F. Ela aparece como solas de cobre nas botas e tem 3 pontos de aterramento. Cada 1,5 s de pé no chão eletrificado e cada chicotada de fio tiram 1 ponto. A tecla F gasta 1 cobre por ponto que falta. Sem pontos, as solas somem e o chão volta a dar choque. Na derrota, a malha volta com pelo menos 1 ponto (D-020).
- **Chão eletrificado:** fica antes do caminhão e é visível desde o começo do trecho. Só dá choque quando o gari está de pé sobre ele: pular por cima não machuca. Sem a malha, cada choque tira 1 de vida e joga o gari de volta. Com a malha, ele atravessa e solta faíscas de aterramento pelos pés.
- O chão dispara raios em zigue-zague entre pontos da placa, às vezes dois de uma vez, com clarão na luz e estalo de raio em tom variado. Quando o gari está em cima, metade dos raios vai até ele. Há também faíscas, brilhos azuis subindo e zumbido que aumenta com a proximidade.
- **Corrente redirecionada:** com a malha, pisar no chão eletrificado deixa o gari carregado por 4 segundos, com faíscas cor de cobre nos pés. Encostar carregado no gerador o liga, e o gerador abre o portão que bloqueia o caminhão.

## Observado no teste

- O micro-ondas atrás da cerca acerta quem fica parado em frente a ela.
- Resolvido em 2026-11-21: motores recolhidos depois da pistola recarregam a energia.

## Hipóteses

Nada aqui foi aprovado. A lógica real de cada item ainda precisa ser conferida.

| Inimigo | Possível resultado | Ideia |
|---|---|---|
| Lata de alumínio | Proteção | Metal reaproveitado em placas |
| Papelão | Item leve ou plataforma | Material moldável |

## Ainda não definido

As perguntas abertas estão em [duvidas.md](duvidas.md).

## Fase 2: rua da subestação (2026-12-02)

Cerca de 180 unidades, 4 ecopontos e foco em combate (D-022). Sequência:

1. Entrada com 2 notebooks e 1 fio, e placas sobre o terceiro powerbank e o aterramento.
2. **Pátio (arena 1):** as grades fecham. Onda 1 com 3 notebooks, um deles na plataforma. Onda 2 com 2 fios e um micro-ondas na plataforma, que exige subir pelas caixas.
3. **Campo elétrico:** três faixas de chão eletrificado com duas ilhas, um fio na primeira ilha, um notebook numa plataforma sobre o chão e um micro-ondas na segunda ilha. Exige repor o aterramento no caminho.
4. **Subida:** caixa, duas plataformas e um muro de 4 de altura, com notebooks e um micro-ondas no alto.
5. **Subestação (arena 2):** chão eletrificado com três ilhas de caixas. Três ondas misturam fios, notebooks e micro-ondas. Depois, o gari pisa no chão para levar a corrente ao gerador, que abre o portão do caminhão.

- **Arenas:** a grade fecha quando o gari entra na zona e abre quando a última onda acaba. Aberta, a grade fica suspensa no alto, à vista, e desce ou sobe deslizando com o som do portão. Antes ela surgia e sumia de uma vez, o que o usuário achou estranho. Se ele sair, por exemplo ao voltar a um ecoponto, a grade abre e a onda continua de onde parou.
- **Entre fases:** a tela "Rua limpa!" aparece ao chegar ao caminhão da fase 1. Espaço leva o gari ao começo da fase 2, com vida cheia e todos os itens.

## Menu, pausa e créditos (2026-12-04)

- **Menu inicial:** o jogo abre pausado num menu com Jogar, Controles, Créditos e Sair. Setas escolhem, Espaço ou Enter confirmam (D-024). O fundo é uma rua em pixel feita com as texturas do cenário, com o gari andando no lugar e um notebook, um micro-ondas e um fio animados como na fase. O HUD fica escondido no menu e nos créditos.
- **Pausa:** Esc durante a partida pausa o jogo, com Continuar, Controles e Voltar ao menu principal. Esc de novo volta ao jogo. Voltar ao menu recarrega a cena e perde o progresso.
- **Configurações:** pelo menu inicial ou pela pausa. Três barras ajustam o volume geral, da música e dos efeitos, de 5 em 5%, com as setas ou o direcional. Zero deixa o canal mudo. Um botão liga e desliga a tela cheia. As escolhas ficam salvas para a próxima vez (D-026).
- **Créditos:** abrem pelo menu ou depois da tela "Subestação religada!". Sobem sozinhos, e Espaço pula. Os do fim voltam ao menu. Os nomes do Grupo 3 ficam na constante `INTEGRANTES` de `jogo/tela.gd`.
