# Diário

## Estado atual

- **Fase:** 1 a 3 aprovadas. Fase 4 elogiada pelo usuário, ainda sem teste com outra pessoa. Fase 5 em andamento, com a segunda fase do jogo aguardando avaliação.
- **Projeto Godot:** criado na raiz, com cena principal em `jogo/main.tscn`.
- **Repositório:** público em https://github.com/caioarraes/gari-adventures, com tudo enviado, incluindo a pasta `entrega/` e a release com o jogo para Windows.
- **Próximo passo:** o usuário joga e avalia a fase 2 e as regras novas de cobre e células. Cada mudança atualiza [reciclagem.md](reciclagem.md) e, quando afetar o jogador, o manual e o relatório de [entrega.md](entrega.md). Entrega em 10/12/2026.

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
