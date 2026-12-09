# Decisões

Mais recentes no final. Para mudar uma decisão, acrescente outra que a substitua.

## D-001: Godot 4.7.2 padrão com GDScript (2026-11-18)

A versão padrão era a estável atual no winget e dispensa o .NET. O usuário pediu Godot, sem exigir C#.

## D-002: PET aumenta o inventário (2026-11-18)

Definido pelo usuário, inspirado no reaproveitamento de PET em fio para bolsas.

## D-003: Lixo eletrônico fabrica armas (2026-11-18)

Definido pelo usuário.

## D-004: Regras em `AGENTS.md`, agentes em `.claude/agents/` (2026-11-18)

`CLAUDE.md` importa `AGENTS.md`, então as regras carregam automaticamente. `.claude/agents/` é a pasta que o Claude Code reconhece para subagentes.

## D-005: Personagens em sprites sobre cenário 3D (2026-11-18)

Definido pelo usuário. Personagens usam `Sprite3D`, e o cenário usa geometria 3D.

## D-006: Componentes viram pistola e depois balas (2026-11-19)

Definido pelo usuário após jogar. Substitui a sucata usada só para fabricar a arma, porque derrotar monitores precisa continuar útil depois da pistola.

## D-007: Inventário separado e progresso sempre visível (2026-11-19)

O espaço compartilhado entre materiais confundiu o usuário. A tela agora mostra PET e componentes em linhas separadas, com quanto falta e a tecla de cada ação.

## D-008: Arte e áudio da fatia vertical gerados por código (2026-11-19)

`ferramentas/gerar_assets.gd` cria tudo em `arte/` e `som/`. Assim a fatia vertical não depende de material de terceiros. Os arquivos podem ser substituídos por arte final mantendo nome e tamanho.

## D-009: Pneu vira solado de pulo alto (2026-11-19)

Escolhido pelo usuário como início da Fase 5. É o primeiro reaproveitamento que muda o movimento.

## D-010: Nome do jogo é Gari Adventures (2026-11-19)

Definido pelo usuário. Substitui o nome provisório no jogo, no repositório `caioarraes/gari-adventures` e na pasta do projeto.

## D-011: Notebook substitui o monitor (2026-11-20)

Definido pelo usuário para aproximar o jogo da reciclagem real. O notebook deixa células 18650. As células montam e recarregam a pistola e montam um powerbank que aumenta a energia máxima. A bolsa de PET passa a definir quantas células o gari carrega. A lanterna foi descartada pelo usuário. Substitui D-003 e D-006. A reciclagem real está em [reciclagem.md](reciclagem.md).

## D-012: Sai o PET, notebook vira básico e micro-ondas atira (2026-11-20)

Definido pelo usuário. A garrafa PET e a bolsa saem do jogo. O notebook passa a ser o inimigo básico, sem tiro, e suas células só montam powerbanks. O micro-ondas é o inimigo que atira, e seu motor monta uma pistola-dínamo, inspirada no uso real do motor do prato como gerador de manivela. Substitui D-002 e a parte da pistola em D-011.

## D-013: Fios no lugar do pneu e chão eletrificado no lugar do muro (2026-11-20)

Definido pelo usuário. O inimigo de fios usados deixa cobre, que vira a malha de aterramento, inspirada na extração real de cobre de cabos. O muro sai e entra um chão eletrificado, que só pode ser atravessado com a malha. O solado sai junto com o pneu. Substitui D-009.

## D-014: A malha leva a corrente do chão até um gerador (2026-11-20)

Definido pelo usuário. O gari aterrado absorve a corrente do chão eletrificado e a usa para ligar um gerador, que abre o portão antes do caminhão.

## D-015: Apresentação do uso real na primeira montagem de cada item (2026-11-20)

Definido pelo usuário. Os textos seguem só o que está confirmado em [reciclagem.md](reciclagem.md) e incluem um cuidado real, como o risco das células de lítio, do capacitor do micro-ondas e da queima de fios.

## D-016: Primeira fase ampliada sem mecânicas novas (2026-11-21)

Pedido do usuário. A fase passou de cerca de 76 para 118 unidades, seguindo o padrão de apresentar cada mecânica em segurança e depois testá-la. O chão eletrificado ganhou largura ajustável para a faixa curta, e motores extras passaram a recarregar a pistola.

## D-017: Fase 1 em 172 unidades e micro-ondas reposicionados (2026-11-21)

Pedido do usuário, que achou a fase curta e os micro-ondas mal posicionados. O posicionamento segue precedentes de Mega Man 8 e Shovel Knight: um atirador por vez, nenhum perto de ecoponto ou pouso, apresentação em chão plano e cobertura com caixas. Ondas e faíscas passaram a parar em caixas, paredes e plataformas. Substitui o layout de D-016.

## D-018: Chão eletrificado só dá choque ao ser pisado (2026-11-21)

Pedido do usuário para melhorar a experiência. A área de dano virou uma camada fina na superfície e só afeta o gari quando ele está no chão. Os raios só miram no gari nessas condições.

## D-019: Cenário de rua brasileira em camadas, com tema por trecho (2026-11-21)

Pedido do usuário para um cenário mais rico e coeso, com referências. Cada trecho ganhou um tema ligado ao inimigo, e o cenário inteiro segue uma paleta e luz únicas. A direção visual está em [visao.md](visao.md).

## D-020: Cobre consumível e aterramento que se gasta (2026-12-02)

Pedido do usuário. A malha passou a ter 3 pontos de aterramento. Cada 1,5 segundo de pé no chão eletrificado tira 1 ponto, e cada chicotada de fio tira 1. A tecla F gasta 1 cobre por ponto que falta. Sem pontos, o chão volta a dar choque. Para não travar o jogo sem cobre, a derrota devolve a malha com 1 ponto. Substitui a malha permanente de D-013.

## D-021: Células necessárias para a pistola (2026-12-02)

Pedido do usuário para que as células não possam ser ignoradas. A pistola só guarda carga nos powerbanks: sem nenhum, ela não atira. O máximo passou de 2 para 3 powerbanks, ainda com 9 de carga no total, e cada célula recolhida com os 3 montados recarrega a pistola. Na fase 1, atirar é obrigatório para abrir a cerca, então ao menos 3 células são obrigatórias.

## D-022: Fase 2 focada em combate, na mesma cena da fase 1 (2026-12-02)

Pedido do usuário. A fase 2, rua da subestação, é a cena `jogo/fase2.tscn`, instanciada em `main.tscn` mais adiante na rua. Ao chegar ao caminhão da fase 1, uma tela leva o gari ao começo da fase 2 com tudo o que ele montou, sem autoload nem troca de cena. A fase tem duas arenas, em que grades fecham e os inimigos vêm em ondas, além de campo elétrico com ilhas, subida por caixas até um muro e subestação com três ondas, gerador e portão. Inimigo novo entra numa arena só sendo instanciado numa onda: conta todo filho com o método `derrotar()`, o mesmo contrato da vassourada e das faíscas. `arena.gd` é um script concreto, usado só pelas duas arenas, e não um sistema genérico de spawn.

## D-023: Nada de vazio atrás ou embaixo do cenário (2026-12-02)

Pedido do usuário. Chãos mais fundos, concreto embaixo do chão eletrificado, da rua e nas valas, e fachada e rua estendidas além das pontas das duas fases.

## D-024: Menu inicial, pausa e créditos finais (2026-12-04)

Pedido do usuário. O jogo abre num menu, Esc pausa e a vitória leva a créditos que sobem e voltam ao menu. Tudo fica em `jogo/tela.gd`, no mesmo CanvasLayer das telas de fase, com estados em texto e botões simples da Godot, sem cena nova nem gerenciador de telas. Voltar ao menu recarrega a cena, que é o jeito mais direto de zerar as duas fases.

## D-025: Suporte a controle de videogame (2026-12-04)

Pedido do usuário. Os botões seguem o padrão Xbox, que a Godot reconhece em controles compatíveis: direcional ou analógico esquerdo para andar, A para pular, X para a vassourada, B para atirar, LB para o powerbank, RB para a pistola, Y para a malha e Start para pausar. A pausa ganhou a ação própria `pausar` (Esc e Start), porque B, que atira, também é o "voltar" dos menus. `ui_accept` e `ui_cancel` foram redefinidos em `project.godot` para incluir A e B, que a Godot não traz por padrão. O HUD troca as dicas de tecla pelas de botão conforme o último aparelho usado.

## D-026: Tela de configurações com volume e tela cheia (2026-12-04)

Pedido do usuário. O menu inicial e a pausa ganharam Configurações, com volume geral, da música e dos efeitos, e tela cheia. Para separar música e efeitos, `default_bus_layout.tres` criou os canais Musica e Efeitos, e cada AudioStreamPlayer aponta para um deles. As escolhas ficam em `user://configuracoes.cfg`, num ConfigFile salvo a cada mudança e lido ao abrir o jogo. Tudo fica em `jogo/tela.gd`, sem autoload.

## D-027: Itens da fase 1 ficam no caminhão (2026-12-06)

Escolha do usuário. No fim da fase 1, o gari deixa powerbank, pistola e malha no caminhão, e a tela "Rua limpa!" diz isso. A fase 2 começa só com a vassoura e usa itens próprios, listados no [Plano: novos inimigos na fase 2](https://claude.ai/artifact/QeRERr89hrHcrHDxbLzHwJ). Depois que um item da fase 2 está montado, os materiais dele recolhidos não têm efeito. Implementado em 2026-12-06, com as peças redutor, trilho, ímã, ventoinha e placa.

## D-028: HD sem dano de contato (2026-12-06)

No teste, o ímã do HD puxava o gari até encostar e tirar vida, sem chance de reagir. O HD passou a só puxar. O perigo dele é levar o gari para outro inimigo ou para o chão eletrificado.

## D-029: Seletor de fases no menu (2026-12-06)

Pedido do usuário. O menu inicial tem Jogar fase 1 e Jogar fase 2. A fase 2 fica trancada, cinza e fora da navegação por setas, até o jogador vencer a fase 1 uma vez. A liberação é salva em `user://configuracoes.cfg`, seção `progresso`, no mesmo arquivo das configurações. Jogar fase 2 chama o mesmo `ir_para_fase2()` da tela entre fases, então o gari começa só com a vassoura.

## D-030: Choque do chão devolve o gari por onde ele veio (2026-12-06)

Achado no teste com jogador automático. O chão eletrificado e os pregos jogavam o gari sempre para o começo do trecho, à esquerda. Na subestação, a descarga da fonte em x = 160 empurrava o gari para dentro do chão pela direita, e cada choque o jogava mais para dentro, até perder as 3 vidas. Agora o choque joga para o lado contrário ao movimento do gari e mantém esse lado nos choques seguidos dentro de 1 s. Empurrar para a ponta mais próxima foi descartado, porque deixaria atravessar um chão de 8 de largura tomando só 1 dano, sem malha nem item.

## D-031: Impressora com uma plataforma de 2 s e recarga de 4 s (2026-12-06)

Pedido do usuário, para evitar quebras no jogo. A plataforma dura 2 s, e a próxima só sai 4 s depois da anterior, então nunca há duas. O HUD mostra "Impressora pronta" ou a contagem da recarga. Ainda dá para atravessar o campo elétrico: pular da beira, imprimir no alto do pulo, andar até a ponta da plataforma e pular de novo. O HD da primeira ilha voltou para x = 72, no meio dela: em 73,3, o ímã fazia o gari oscilar em volta dele e encostar no chão eletrificado ao lado.

## D-032: Aviso antes dos inimigos das ondas (2026-12-06)

Pedido do usuário: inimigos surgiam em cima do gari, sem chance de defesa. Cada inimigo de onda nova pisca 1,2 s no lugar onde vai aparecer, desligado, sem tocar nem ser tocado. Depois só passa a agir com o gari a mais de 2,5 dele. Aos 3 s de aviso ele entra de qualquer jeito, porque no teste um jogador parado ao lado travava a onda para sempre.

## D-033: Revisão das evidências e segurança (2026-12-08)

Com apoio do ChatGPT, as afirmações sobre reaproveitamento foram restringidas às evidências consultadas, distinguindo práticas reais e efeitos fictícios. O registro anterior foi preservado em `reciclagem-historico.md`. A redação final é a do código atual; as limitações e pendências estão em `reciclagem.md`.

## D-034: Referências completas nas telas e links somente nos créditos (2026-12-08)

O grupo decidiu manter os títulos completos das fontes na tela de aprendizado, sem links, e oferecer os endereços clicáveis nos créditos. Os dados permanecem em `cutscene.gd` e são reutilizados por `tela.gd`. Os créditos usam `RichTextLabel`, BBCode habilitado antes da atribuição do texto, e pausam a rolagem ao passar o mouse sobre links. Foram adotados tamanhos de 36 para o jogo, 24 para integrantes, 20 para categorias de referências e 16 para links. O usuário aprovou o resultado visual dos créditos. Não houve alteração intencional nas mecânicas.
