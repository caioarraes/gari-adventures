# Diário

## Estado atual

- **Fase:** 1 a 3 aprovadas. Fase 4 elogiada pelo usuário, ainda sem teste com outra pessoa. Fase 5 em andamento, com a segunda fase do jogo aguardando avaliação.
- **Projeto Godot:** criado na raiz, com cena principal em `jogo/main.tscn`.
- **Repositório:** público em https://github.com/caioarraes/gari-adventures, com tudo enviado, incluindo a pasta `entrega/` e a release com o jogo para Windows.
- **Próximo passo:** conferir fontes e telas finais, corrigir a ressalva do guincho, cronometrar uma partida, incluir avisos de licença e exportar/testar a versão definitiva. Entrega em 10/12/2026.

## Registro

### 2026-11-18

- Godot 4.7.2 instalada e testada. Detalhes em [tecnico-godot.md](tecnico-godot.md).
- Segundo cérebro, regras e agentes criados.
- Primeira pesquisa de precedentes registrada em [precedentes.md](precedentes.md).
- Usuário escolheu sprites em cenário 3D (D-005).
- Pista da Fase 1 criada e percorrida por jogador automático.
- Usuário aprovou o movimento.
- Ciclo da Fase 2 criado com regras provisórias, descritas em [mecanicas.md](mecanicas.md).
- Usuário aprovou a Fase 2.
- Ciclo da Fase 3 criado. O teste revelou faíscas derrubando o gari no vão, e o alcance dos monitores foi reduzido.

### 2026-11-19

- Usuário achou o sistema confuso: não sabia quanto PET faltava, não via sentido em caçar mais monitores e estranhou o inventário.
- Sistema refeito conforme D-006 e D-007, com contadores separados, dois níveis de bolsa e componentes que viram pistola e depois balas.
- Usuário aprovou o sistema refeito.
- Fatia vertical criada: arte em pixel, animações, efeitos sonoros, música, placas e telas de início e fim.
- Projeto publicado no GitHub, primeiro privado e depois público a pedido do usuário.
- Pneu, borracha, solado e muro final criados. O teste mostrou garrafas empurrando o gari de volta ao vão, e elas foram afastadas da borda.
- Usuário aprovou o solado.
- Vida, derrota e ecopontos criados, sem perda de materiais.
- Usuário removeu a coautoria do Claude dos commits, e o repositório foi recriado para limpar a lista de contribuidores.
- Jogo, repositório e pasta renomeados para Gari Adventures (D-010).

### 2026-11-20

- Monitor substituído por notebook, com células 18650, recarga da pistola e powerbank (D-011).
- Criado [reciclagem.md](reciclagem.md) com o reaproveitamento real de cada inimigo.
- Garrafa PET e bolsa retiradas. Notebook virou o inimigo básico e o micro-ondas, o atirador, com motor para a pistola-dínamo (D-012).
- A pedido do usuário, a linha de motores some da tela depois da pistola. As linhas do canto superior agora ficam empilhadas.
- Pneu, borracha, solado e muro substituídos por fios usados, cobre, malha de aterramento e chão eletrificado com partículas e zumbido (D-013).
- Gerador e portão adicionados: o gari aterrado leva a corrente do chão até o gerador, que abre o caminho (D-014).
- Usuário achou que o chão não parecia ter raios. Foram criados raios desenhados em zigue-zague, com clarão e estalo de raio.
- Raios do chão aprovados.
- Apresentação animada do uso real criada para a primeira montagem de cada item (D-015).
- A pedido do usuário, o nome provisório anterior foi retirado dos arquivos.

### 2026-11-21

- Primeira fase ampliada para cerca de 118 unidades, com faixa eletrificada curta, corredor de micro-ondas com caixas, abismo com plataformas e 5 ecopontos (D-016).
- Motores extras passaram a recarregar a pistola.
- Usuário achou a fase curta e os micro-ondas mal posicionados. Fase refeita com cerca de 172 unidades, caixa-escudo, torre e micro-ondas espaçados (D-017).
- Chão eletrificado passou a dar choque só quando o gari pisa nele, e não mais ao passar por cima (D-018).
- Usuário aprovou a fase refeita e a nova regra do chão eletrificado.
- Cenário refeito em camadas com tema de rua brasileira por trecho, a partir de referências (D-019).
- Muro do ferro-velho, pilhas de sucata encostadas nele e tapume da obra retirados a pedido do usuário.

### 2026-11-24

- Manual de regras e relatório do projeto criados como documentos para a entrega do trabalho.
- Executável de Windows gerado em `export/GariAdventures.exe`, com pacote `export/GariAdventures-Windows.zip` e código em `export/GariAdventures-codigo-fonte.zip`. A pasta `export/` fica fora do git.
- Usuário pediu para manter o manual e o relatório atualizados conforme o projeto mudar, e para não gerar executável sem pedido. Regras em AGENTS.md e links em [entrega.md](entrega.md).
- Manual e relatório exportados para `entrega/` e pacotes de Windows publicados como release no GitHub.

### 2026-12-02

- A pedido do usuário, a malha passou a se gastar e o cobre virou consumível (D-020). As células passaram a ser necessárias, porque a pistola só guarda carga nos powerbanks (D-021).
- Fase 2, rua da subestação, criada com duas arenas em ondas, campo elétrico, subida e subestação (D-022). Ela fica mais adiante na mesma cena, e o gari chega com o que montou.
- Chão, rua e fachadas estendidos nas duas fases para não aparecer vazio (D-023).
- Teste das regras novas e jogador automático da fase 2 aprovados. Detalhes em [tecnico-godot.md](tecnico-godot.md).

### 2026-12-04

- A pedido do usuário, o jogo ganhou menu inicial, pausa com Esc, tela de controles e créditos que sobem depois da vitória e voltam ao menu (D-024).
- Créditos com os nomes do Grupo 3, também preenchidos no relatório. A pedido do usuário, a linha sobre o Claude Code saiu dos créditos do jogo. O uso de IA continua registrado no relatório.
- Menu inicial refeito com as artes do jogo: prédios, lojas, toldos e calçada em pixel, o gari andando e um notebook, um micro-ondas e um fio animados. Botões com destaque laranja e o HUD escondido no menu.
- Teste do fluxo de menu, pausa e créditos com 13 verificações aprovado.
- A pedido do usuário, cada apresentação de item ganhou a linha "Saiba mais em", com o nome de duas fontes reais. O texto "No jogo" da malha passava da tela e agora quebra linha.
- A pedido do usuário, o jogo passou a aceitar controle de videogame no padrão Xbox, nos menus e na partida (D-025). Teste com eventos de botão e analógico aprovado em 18 verificações.
- Tela de controles refeita com artes em pixel de um teclado e de um controle genérico no padrão Xbox, geradas por `ferramentas/gerar_controles.gd`. Cada ação tem uma cor, igual na tecla, no botão e na legenda.
- A pedido do usuário, o menu e a pausa ganharam Configurações, com volumes de geral, música e efeitos e tela cheia, salvos entre partidas (D-026).

### 2026-12-06

- Guia para o grupo criar inimigos em [Como criar um inimigo](https://claude.ai/artifact/EkjsCPtZTDKEX7zdwj3pNT).
- Plano de novos inimigos na fase 2 em [Plano: novos inimigos na fase 2](https://claude.ai/artifact/QeRERr89hrHcrHDxbLzHwJ). Aguarda a escolha do grupo, registrada em [duvidas.md](duvidas.md).
- O usuário definiu que a fase 2 não terá nenhum inimigo da fase 1. O plano passou a trocar os 28 inimigos por 5 aparelhos novos, mantendo cobre, células e motores.
- O usuário definiu que os itens da fase 1 não vão para a fase 2 e que cada material novo vira um item novo, com arte, história e função diferentes. O plano ganhou 5 itens (guincho, impressora de plataformas, varredor magnético, purificador de ar e fonte de bancada), a arte e a história de cada um, novas posições para os 28 inimigos e os elementos de fase que eles exigem. Nada foi implementado.
- O usuário escolheu que os itens da fase 1 ficam no caminhão no fim da fase 1 (D-027).
- O usuário escolheu que, na fase 2, material recolhido depois do item montado não tem efeito.
- Plano implementado: 5 inimigos, 5 peças, 5 itens com tela de uso real, ganchos, pregos, fumaça e plataformas impressas, fase 2 remontada sem inimigos da fase 1. HD sem dano de contato (D-028). Teste da fase 2 com 32 verificações aprovado. Detalhes em [tecnico-godot.md](tecnico-godot.md) e [mecanicas.md](mecanicas.md).
- README, manual e relatório atualizados com os itens, inimigos, controles, fontes e decisões da fase 2. Os PDFs em `entrega/` ficaram desatualizados.
- A pedido do usuário, o menu ganhou seletor de fases, com a fase 2 liberada só depois de vencer a fase 1 (D-029).
- A pedido do usuário, testes de jogabilidade com um jogador automático em 6 estilos. Acharam e corrigiram a fuga da arena pela grade e o choque em sequência na subestação (D-030). Sem os ventiladores soltos, a subestação não foi vencida. Detalhes em [tecnico-godot.md](tecnico-godot.md).
- A pedido do usuário, o texto das telas "Rua limpa!" e "Subestação religada!" passou a quebrar linha, porque saía da tela. A impressora passou a manter uma plataforma de cada vez. Teste da fase 2 e jogadores automáticos completo e sem guincho continuaram vencendo.
- A pedido do usuário, a impressora passou a ter uma plataforma de 2 s com recarga de 4 s (D-031), e os inimigos das ondas passaram a piscar antes de agir e a esperar o gari sair de cima (D-032). O HD da primeira ilha voltou para x = 72. Testes: fase 2 (32), aviso e impressora (11) e regras (14) passaram. Jogadores automáticos completo, sem guincho, sem impressora e sem HD venceram. Corredor e sem ventilador não terminaram a subestação, sem o purificador.
- A pedido do usuário, entregáveis atualizados: manual e relatório exportados de novo para `entrega/`, executável e zips refeitos em `export/`, com o LEIA-ME de controles das duas fases, e release v2.0 publicada no GitHub. O executável abriu e rodou sem erros.

### 2026-12-08 — finalização com ChatGPT

- Revisão das fontes e dos textos educativos dos oito itens; referências e limites registrados em `reciclagem.md`. As fontes antigas foram preservadas como histórico.
- O grupo escolheu títulos completos sem links nas telas de aprendizado e links clicáveis somente nos créditos. O código mantém `ITENS` e `FONTE_GLOBAL` no `cutscene.gd`, sem `dados_educativos.gd`.
- Durante os testes locais apareceram incompatibilidade entre Label e RichTextLabel e BBCode exibido literalmente. A versão atual usa RichTextLabel nos créditos e ativa BBCode em `_ready()`. O usuário confirmou visualmente a formatação final e aprovou os tamanhos.
- Os links de Hartono, UNESP e purificador foram alinhados à versão testada; a CARB foi substituída pela EPA após erro 403. A abertura de todos os links não foi comprovada.
- Comparação dos dois ZIPs: somente quatro arquivos de jogo e 35 arquivos `.png.import` diferem; os arquivos de documentação ainda eram os da versão inicial. A documentação foi sincronizada sem alterar o código nem as texturas.
- Manual e relatório atualizados, preservando regras e estimativa de duração (não cronometrada). Pendente: teste completo da versão final, aviso de licença na distribuição, nova exportação e teste nas duas bancadas.
