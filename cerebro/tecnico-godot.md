# Técnico: Godot

## Instalação

- **Versão:** Godot 4.7.2 stable, padrão, sem .NET.
- **Abrir:** atalho "Godot Engine" no Menu Iniciar.
- **Pasta:** `%LOCALAPPDATA%\Microsoft\WinGet\Packages\GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe`
- **Linha de comando:** use `Godot_v4.7.2-stable_win64_console.exe` dessa pasta. O comando `godot` não ficou disponível.

Execução sem janela:

```powershell
& "$env:LOCALAPPDATA\Microsoft\WinGet\Packages\GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe\Godot_v4.7.2-stable_win64_console.exe" --headless --script caminho\script.gd
```

## Fatos testados nesta instalação

- `CharacterBody3D` aceita `axis_lock_linear_z`, herdado de `PhysicsBody3D`.
- Com a trava e velocidade `(1, 0, 5)` por 60 quadros de física em `move_and_slide()`, o corpo terminou com `z = 0`. Sem a trava, terminou com `z ≈ 4,92`.
- `Sprite3D` e `AnimatedSprite3D` existem nesta versão.

Uma fonte externa dizia que `CharacterBody3D` não tem trava de eixo. O teste acima mostra o contrário.

## Estrutura do protótipo

- **Cena principal:** `jogo/main.tscn`. Pista e fundo usam `CSGBox3D`, editáveis no editor.
- **Gari:** `jogo/gari.gd`, com movimento, golpe, tiro, bolsa e inventário.
- **Inimigos:** `jogo/notebook.*`, `jogo/microondas.*` e `jogo/fio.*`.
- **Materiais:** `jogo/celula.*`, `jogo/motor.*` e `jogo/cobre.*`. Chão eletrificado em `jogo/chao_eletrico.*`, gerador em `jogo/gerador.*` e portão em `jogo/portao.gd`. Apresentações dos itens em `jogo/cutscene.*`, que pausa o jogo e roda com `process_mode` sempre ativo.
- **Faíscas:** `jogo/faisca.gd`, `jogo/faisca_inimiga.tscn` e `jogo/faisca_gari.tscn`.
- **Tela:** `jogo/hud.gd`.
- **Câmera:** `jogo/camera.gd`.
- **Camadas de colisão:** 1 cenário, 2 gari, 3 (valor 4) inimigos.
- A interpolação de física está ligada para suavizar o movimento em monitores acima de 60 Hz.
- `derrotar()` é adiada quando chamada por sinal de colisão, porque criar áreas durante esse sinal não é permitido.
- A cerca é removida pelo sinal `derrotado` de `MicroondasFinal`, ligado em `main.tscn`.

- **Telas:** `jogo/tela.gd` controla início, vitória e reinício. O jogo fica pausado nessas telas.
- **Sons:** nó `Sons` em `main.tscn`, com um `AudioStreamPlayer` por efeito. Ele continua ativo durante a pausa.
- **Arte e áudio:** `arte/` e `som/`, gerados por `ferramentas/gerar_assets.gd`. Depois de gerar, rode a importação com `--headless --import`.
- **Sprites:** usam `pixel_size = 0.053`. Com isso, 32 pixels equivalem à altura do gari.

## Controles

A/D ou setas: andar. Espaço, W ou seta para cima: pular. J ou X: vassourada. R: pistola-dínamo. F: malha de aterramento. K ou C: atirar. Q: powerbank.

## Último teste automático (2026-11-19)

- Antes da bolsa cabem 3 componentes. O quarto é recusado.
- As duas bolsas consumiram 6 PET e levaram a capacidade a 6 e depois a 9.
- O gari chegou à cerca com 4 componentes. A pistola consumiu 3 e sobrou 1 bala.
- A vassourada não alcançou o monitor atrás da cerca. O tiro o derrotou, a cerca sumiu e o gari chegou ao fim.
- Sem balas, atirar não cria faísca. Uma bala voltou após a espera.
- Sem proteção após o empurrão, faíscas de vários monitores prendiam o gari no lugar. A proteção de 1 segundo resolveu.

## Teste da fatia vertical (2026-11-19)

Um jogador automático foi do título à vitória e reiniciou a fase, que voltou ao estado inicial. A imagem foi conferida em capturas de tela. O áudio foi gerado e a música iniciou, mas ninguém o ouviu ainda.

## Teste do solado (2026-11-19)

Sem solado, o pulo chegou a 2,35 e não passou do muro. Com solado, chegou a 3,64, passou do muro e alcançou o caminhão. O sprite do gari tem uma segunda linha com o solado.

## Teste de vida (2026-11-19)

O ecoponto marcou o retorno e recuperou a vida. O dano tirou 1 ponto e foi ignorado durante a proteção. Na terceira perda, o gari voltou ao ecoponto com vida cheia e manteve o PET. A queda no vão tirou 1 ponto e o levou ao ecoponto. A fase completa continuou vencível.

A sensação de jogo só pode ser avaliada jogando.

## Teste do notebook (2026-11-20)

O powerbank foi recusado antes da pistola. A pistola consumiu 3 células e começou com 3 de energia. O powerbank consumiu outras 3 e levou a energia a 6 de 6. O tiro na cerca gastou 1 de energia e abriu o caminho. Com a energia em zero, uma célula recarregou a pistola por completo. Sem células, 1 tiro voltou após a espera. A fase completa continuou vencível. No teste, o jogador automático chegou à cerca com 1 de vida, porque seis notebooks atiram faíscas em sequência.

## Teste do micro-ondas (2026-11-20)

Os 6 notebooks deram 6 células, e os 2 powerbanks levaram a carga máxima a 9 antes da pistola. Os 3 micro-ondas deram 3 motores, e a pistola-dínamo começou com 9 de 9. Com a carga zerada, o dínamo gerou 1 em cerca de 1,3 segundo. O tiro atravessou a cerca e abriu o caminho, e a fase completa continuou vencível. Parado em frente à cerca, o jogador automático perdeu toda a vida para o micro-ondas do outro lado e voltou ao ecoponto.

## Teste dos fios e do chão eletrificado (2026-11-20)

Os 3 fios deram 3 cobres. Sem a malha, o chão eletrificado empurrou o gari de volta a cada contato e tirou a vida até devolvê-lo ao ecoponto, sem que ele atravessasse. Com a malha, ele atravessou com as faíscas de aterramento ativas e chegou ao caminhão. A textura de brilho do chão com mapeamento `triplanar` deixava a placa toda branca, e o brilho foi trocado pela grade azul da própria textura, partículas e luz piscando.

Com a malha, o gari ficou carregado ao sair do chão, ligou o gerador e o portão subiu antes de ele chegar ao caminhão. Sem carga, o gerador não liga.

Os raios do chão são desenhados a cada quadro com `ImmediateMesh` em `jogo/chao_eletrico.gd`. A mistura aditiva sumia contra o céu claro, então o material usa transparência comum.

## Teste das apresentações (2026-11-20)

A primeira montagem do powerbank pausou o jogo e mostrou a apresentação. O primeiro Espaço completou a animação, e o segundo fechou e despausou. O segundo powerbank não repetiu a apresentação. Pistola e malha mostraram as suas, e a fase completa continuou vencível.

## Teste da fase ampliada (2026-11-21)

O jogador automático completou a fase de 118 unidades em 27,5 segundos, sem quedas: pulou a faixa curta, derrubou os micro-ondas do abismo de longe, abriu a cerca, montou a malha e abriu o portão. O chão eletrificado tem `largura` exportada. Cada instância duplica a forma da zona, os materiais de partícula e a malha dos raios, porque recursos de cena são compartilhados entre instâncias. O alvo dos raios é limitado à largura do chão, para não desenhar um raio até o ecoponto quando o gari volta.

## Teste da versão 3 da fase (2026-11-21)

O jogador automático completou as 172 unidades sem quedas. Atrás da caixa-escudo, nenhuma onda passou e o gari não perdeu vida. Ondas e faíscas têm máscara de colisão com a camada 1, do cenário. A cerca usa a camada 16, e o gari colide com as camadas 1 e 16, então ela bloqueia o gari mas não as faíscas. O layout da fase é gerado por `ferramentas/montar_fase1.pl`, que reescreve os nós de `Pista`, `Inimigos`, `Ecopontos` e `Placas` em `main.tscn`.

O chão eletrificado usa uma zona de 0,3 de altura e filtra os corpos com `is_on_floor()`. No teste, pular por cima da faixa curta não tirou vida, e cair ou ficar de pé nela tirou.

## Cenário (2026-11-21)

`ferramentas/montar_cenario.pl` gera todos os nós de `Fundo`: rua, calçada de trás, fachada contínua, toldos, letreiros, objetos por trecho, morros e horizonte. `ferramentas/montar_fase1.pl` também cria a frente de concreto de cada trecho de chão. As texturas novas vêm de `_cenario_rua()` em `gerar_assets.gd`. Materiais de fachada usam escala vertical negativa no mapeamento `triplanar` para a imagem não ficar de cabeça para baixo, exceto o concreto. Nada do cenário tem colisão, e a fase continuou vencível no teste automático.

## Exportação para Windows (2026-11-24)

Modelos oficiais 4.7.2 conferidos pelo SHA-512 publicado e instalados só com os arquivos de Windows em `%APPDATA%\Godot\export_templates\4.7.2.stable`. A predefinição `Windows Desktop` em `export_presets.cfg` embute o pacote no executável e exclui notas e ferramentas. Para gerar de novo: `--headless --export-release "Windows Desktop" export/GariAdventures.exe`. O executável abriu sozinho, iniciou sem erros e mostrou a janela. A versão de exportação não aceitou rodar o jogador automático por `--script`, então esse teste continua sendo feito no projeto.

## Fase 2 e novas regras (2026-12-02)

- **Cena:** `jogo/fase2.tscn` é gerada por `ferramentas/montar_fase2.pl` e instanciada em `main.tscn` em x = 320, longe da câmera da fase 1. Assim o gari passa de fase sem trocar de cena e mantém o que montou, sem autoload.
- **Grupos:** o gari está no grupo `gari` e o nó `Sons` no grupo `sons`. Inimigos, gerador, portão e arenas os acham com `get_tree().get_first_node_in_group()`, porque os caminhos `../../Gari` só funcionavam com os inimigos direto em `Inimigos`.
- **Ids no gerador da cena:** script e textura com o mesmo nome, como `portao`, geravam o mesmo id e a Godot acusava "Cannot set object script". Os scripts usam a chave `script_<nome>`.
- **Arenas:** `jogo/arena.gd` desliga as ondas futuras com `process_mode` desativado e `visible` falso. Desativada, a `Area3D` sai da física, então o inimigo não anda, não atira e não pode ser atingido. Barreiras usam a camada 16, como a cerca.
- **Sem vazio:** chãos com 6 (fase 2) e 14 (fase 1) de altura, concreto embaixo do chão eletrificado, da rua e no fundo das valas. Fachada e rua vão de -40 a 215 na fase 1 e de -45 a 225 na fase 2. Na fase 1, os prédios novos das pontas são sorteados por último para não mudar o resto do cenário aprovado.
- **Teste das regras:** 16 verificações passaram: pistola sem powerbank sem carga, terceiro powerbank em 9, célula extra recarregando, malha com 3 pontos, chicotada tirando 1, tecla F repondo 1 cobre por ponto, gerador da fase 1 aberto, chão de 8 unidades sem gasto de ponto, transição com itens mantidos, 1,5 s no chão gastando 1 ponto, choque sem aterramento e derrota devolvendo 1 ponto.
- **Jogador automático da fase 2:** venceu em cerca de 76 s, começando com 2 powerbanks e a malha com 2 pontos. Venceu as duas arenas, inclusive voltando à arena final depois de perder a vida, subiu o muro pelas plataformas e voltou ao chão para levar a corrente ao gerador. Levou 16 danos, por jogar sem cuidado.
- **Não testado:** a fase 1 inteira com o jogador automático depois das regras novas. O layout jogável dela não mudou.

## Fase 2 com aparelhos e itens próprios (2026-12-06)

- **Arte:** `ferramentas/gerar_fase2.gd` gera os 5 inimigos, as 5 peças, os 7 sprites de item (guincho, carretel, impressora 3D, varredor, vassoura com ímã, purificador, fonte de bancada) e os elementos papel, vento, descarga, plataforma impressa, gancho, pregos e fumaça. PNG novo precisa de `--headless --import` antes de rodar.
- **Cenas novas em `jogo/`:** `parafusadeira`, `impressora`, `hd`, `ventilador`, `fonte`, `papel`, `peca.gd` com uma cena por peça, `gancho`, `pregos`, `fumaca` e `plataforma_impressa`. O papel reusa `faisca.gd`, que ganhou `gravidade`.
- **Gari:** `fase`, `pecas` e os `tem_*` dos itens novos. `puxao` soma ao andar e é zerado depois do `move_and_slide()`; HD e ventilador o preenchem no mesmo quadro, porque o gari processa antes da fase 2 na árvore. O mesmo vale para `perto_do_gerador`. `deixar_itens_no_caminhao()` zera os itens da fase 1 na transição.
- **Guincho:** o cabo é um `MeshInstance3D` esticado entre o gari e o gancho. Ao soltar, o gari é lançado com (8, 8) e `tempo_empurrao` impede que o andar freie o lançamento.
- **Ajustes achados no teste:** o lançamento do guincho caía em cima do HD em x = 72; o HD foi para 73,3 e o gancho para 66,5. O ímã arrastava o gari até o dano de contato, que saiu (D-028). A placa dos pregos ficava atrás do muro e foi para (123, 2,4). O HUD duplicava as linhas com as bolinhas brancas da linha das células; as bolinhas copiadas são apagadas.
- **Teste da fase 2:** 32 verificações passaram: transição sem itens, peças e montagem de cada item, peça a mais sem efeito, varredor puxando peças e limpando pregos, pregos ferindo sem varredor, travessia com o guincho e com plataformas impressas, fumaça ferindo e bolha do purificador, puxão do HD, empurrão do ventilador, folha da impressora, descarga da fonte, investida da parafusadeira, gerador com a fonte de bancada e vitória. Os testes de menu (13), configurações (15) e controle (18) continuam passando, rodados com janela porque salvam capturas.
- **Não testado:** uma partida inteira da fase 2 jogada à mão.

## Testes de jogabilidade da fase 2 (2026-12-06)

- **Jogador automático por estilo:** `bot_estilos.gd`, na pasta de rascunho da sessão, joga a fase 2 sem teletransporte. O estilo vem depois de `--`: `completo`, `sem_guincho`, `sem_impressora`, `corredor` (só luta com o que está no caminho), `sem_hd` e `sem_ventilador` (pulam os HDs ou ventiladores soltos). Quando falta o varredor ou o purificador antes do trecho que o exige, ele volta para caçar o aparelho, como quem lê a placa. Para sozinho depois de 25 s sem avançar.
- **Resultado:** completo, sem guincho, sem impressora e corredor venceram em 57 a 69 s, com 3 ou 4 perdas de vida. Sem HD e sem ventilador não venceram.
- **Sem ventilador:** a fumaça tira 1 de vida a cada 1,5 s. Do ecoponto em x = 127, o gari chega às fontes e impressoras em x = 160 com 1 de vida e morre. Em 100 s, o bot perdeu 13 vidas e não terminou a subestação. Os 3 ventiladores soltos ficam antes dela (87, 108 e 120).
- **Sem HD:** o ventilador em x = 120 fica sobre os pregos, e a ventoinha dele cai nos pregos. O bot não a pegou. Um teste à parte mostrou que dá para pegá-la pulando da direita, ao custo de 1 ou 2 de vida.
- **Corredor:** os inimigos soltos da subida ficam no caminho, sobre as plataformas, então quem só luta com o que bloqueia acaba derrotando quase todos e montando todos os itens.
- **Mortes comuns a todos:** a descarga da fonte em x = 50, na onda 2 do pátio. A vassourada alcança cerca de 2,4 de distância e a descarga, cerca de 2,3.
- **Bugs achados e corrigidos:** a arena abria com o gari encostado na grade da direita, fora da zona mas entre as grades; o bot saiu da subestação no meio da onda 2 e venceu sem lutar as ondas 2 e 3. `arena.gd` agora só abre se o gari saiu de entre as grades. O choque do chão jogava o gari mais para dentro quando ele entrava pela direita (D-030).
- **Seletor de fases:** `teste_seletor.gd` passou nas 15 verificações, com clique de mouse no botão trancado, seta para baixo, liberação salva e partida na fase 2 só com a vassoura. Ele guarda e devolve `user://configuracoes.cfg`.
- **Cuidado com o arquivo do usuário:** vencer a fase 1 num teste grava a fase 2 liberada em `user://configuracoes.cfg`, o mesmo arquivo do jogo de verdade. Os testes de regras, menu, controle, configurações e o bot longo agora guardam o arquivo no começo e o devolvem em `_finalize()`.
- **Aviso e impressora (2026-12-06):** `teste_aviso.gd` passou nas 11 verificações: inimigo da onda desligado no aviso, esperando o gari sair de cima, sem dano ao gari, e impressora com uma plataforma, 2 s de duração e 4 s de recarga. O teste de travessia com a impressora em `teste_fase2.gd` passou a pular da beira e da ponta da plataforma. O bot ignora inimigos que ainda piscam e só desiste depois de 60 s sem avançar.
- **Testes antigos:** fase 2 (32), regras (14, com a verificação de itens trocada para D-027), menu (13), configurações (15) e controle (18) passaram depois das mudanças.

## Menu, pausa e créditos (2026-12-04)

- `jogo/tela.gd` guarda o estado da tela num texto: menu, controles, creditos, jogando, pausa, entre_fases, fim ou creditos_finais. O CanvasLayer `Telas` processa sempre, porque quase todas essas telas pausam a árvore.
- No quadro em que a tela troca, a entrada é ignorada. Sem isso, o mesmo Espaço que escolhe um botão fecharia a tela aberta por ele.
- Para testar botões por script, use `Input.parse_input_event` com `InputEventAction`. `Input.action_press` não move o foco da interface.
- Voltar ao menu usa `reload_current_scene`.

## Controle de videogame (2026-12-04)

- Os botões ficam no mapa de entradas de `project.godot`, ao lado das teclas. `ui_accept` e `ui_cancel` foram redefinidos ali porque a Godot 4.7 não liga A e B a eles por padrão. `ui_up` e `ui_down` já vêm com direcional e analógico.
- Para testar, crie `InputEventJoypadButton` e `InputEventJoypadMotion` e passe a `Input.parse_input_event`.
- Testes que contam quadros e dependem de física devem rodar com `--fixed-fps 60`. Sem isso, o número de passos de física por quadro varia e o resultado muda entre execuções.
- As artes `arte/teclado.png` e `arte/controle.png` saem de `ferramentas/gerar_controles.gd`, separado de `gerar_assets.gd` para não regerar o resto. O controle é genérico, sem logotipo. As cores das ações estão no script e na constante `LEGENDA` de `jogo/tela.gd`, e as duas precisam bater.

## Configurações (2026-12-04)

- Canais de áudio em `default_bus_layout.tres`: Master, Musica e Efeitos. Som novo precisa de `bus = &"Efeitos"`, ou de `&"Musica"` se for música, senão escapa do volume dos efeitos.
- `user://configuracoes.cfg` fica em `%APPDATA%\Godot\app_userdata\Gari Adventures`. Testes que mexem nas configurações devem guardar e devolver esse arquivo.
- A troca de tela cheia deixa a captura de tela daquele quadro preta. Tire a foto antes de trocar.
