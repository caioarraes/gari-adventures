# Gari Adventures

Plataforma 2.5D feito na Godot, em que um gari reaproveita os próprios inimigos para ficar mais forte. Baterias de notebook viram powerbanks. Motores de micro-ondas viram uma pistola-dínamo. Fios usados viram cobre para uma malha de aterramento. Na segunda fase, parafusadeiras, impressoras, HDs, ventiladores e fontes de computador viram guincho, impressora de plataformas, varredor magnético, purificador de ar e fonte de bancada.

> Protótipo jogável com duas fases: a rua do começo e a rua da subestação, focada em combate.

![Gari com a malha de aterramento atravessando o chão eletrificado, cercado de raios, com o gerador, o portão e o caminhão de lixo ao fundo](docs/captura.png)

## Baixar e jogar no Windows

Baixe `GariAdventures-Windows.zip` na [página de downloads](https://github.com/caioarraes/gari-adventures/releases/latest), extraia a pasta e abra `GariAdventures.exe`. Não é preciso instalar a Godot.

Se o Windows mostrar "O Windows protegeu o computador", clique em **Mais informações** e depois em **Executar assim mesmo**. O aviso aparece porque o jogo não tem assinatura digital.

## Documentos do trabalho

Este jogo foi feito para o Trabalho Prático de Computação e Sustentabilidade. Os documentos de entrega estão na pasta [`entrega/`](entrega/):

- Manual de Regras, em PDF
- Relatório do Projeto, em PDF e em Word

## Como rodar pelo código-fonte

Você precisa da **Godot 4.7, versão padrão**. A versão .NET não é necessária.

1. Instale a Godot pela [página oficial](https://godotengine.org/download/archive/4.7.2-stable/). No Windows, também dá para usar:

   ```powershell
   winget install --id GodotEngine.GodotEngine --exact
   ```

2. Baixe este repositório com `git clone` ou em **Code > Download ZIP**. Se baixar o ZIP, extraia a pasta.
3. Abra a Godot e clique em **Importar**.
4. Selecione o arquivo `project.godot` e confirme em **Importar e Editar**.
5. Espere a primeira importação terminar.
6. Aperte **F5** para jogar.

Na primeira abertura, é normal a Godot levar alguns instantes importando imagens e sons.

### Pela linha de comando

Com o executável da Godot disponível como `godot`, rode na pasta do projeto:

```bash
godot --headless --import
godot --path .
```

O primeiro comando só é necessário depois de baixar o projeto ou quando a arte e os sons mudarem.

## Controles

| Ação | Teclas |
|---|---|
| Andar | A/D ou setas |
| Pular | Espaço, W ou seta para cima |
| Vassourada | J ou X |
| Montar pistola-dínamo (fase 1) ou montar e usar o guincho (fase 2) | R |
| Montar powerbank (fase 1) | Q |
| Fazer a malha e repor o aterramento (fase 1) ou montar e ligar a fonte de bancada (fase 2) | F |
| Atirar (fase 1) ou montar e usar a impressora de plataformas (fase 2) | K ou C |
| Pausar | Esc |

Também dá para jogar com controle de videogame no padrão Xbox: direcional ou analógico esquerdo para andar, A para pular, X para a vassourada, B para atirar, LB para o powerbank, RB para a pistola-dínamo ou o guincho, Y para a malha ou a fonte de bancada e Start para pausar. Na fase 2, B imprime plataformas. Nos menus, A confirma e B volta. As dicas do HUD mudam para os botões do controle quando ele é usado.

O jogo abre num menu com Jogar fase 1, Jogar fase 2, Controles, Configurações, Créditos e Sair. A fase 2 fica trancada até o jogador vencer a fase 1 uma vez, e a liberação fica salva. Em Configurações dá para ajustar o volume geral, da música e dos efeitos, e ligar a tela cheia. As escolhas ficam salvas. Esc pausa a partida, com opções de continuar, ver os controles ou voltar ao menu. Depois da vitória na fase 2, os créditos sobem na tela e o jogo volta ao menu.

## Como jogar

### Fase 1: a rua

1. Derrote os notebooks com a vassoura e recolha as células de bateria.
2. Com 3 células, monte um powerbank. A pistola só guarda carga nos powerbanks, então sem nenhum ela não atira. Você pode montar até 3, e cada um guarda mais 3 de carga.
3. Pule a faixa eletrificada. Derrote os micro-ondas usando caixas como escudo e suba a torre entre as ondas. Com 3 motores, monte a pistola-dínamo, que gera carga aos poucos.
4. No abismo, derrube os micro-ondas de longe antes de pular pelas plataformas. Motores extras recarregam a pistola.
5. Atire através da cerca para derrotar o micro-ondas do outro lado.
6. Derrote os fios usados e, com 3 cobres, faça a malha de aterramento.
7. Atravesse o chão eletrificado com a malha. Ela leva a corrente até o gerador, que abre o portão do caminhão de lixo.

### Fase 2: a rua da subestação

Powerbank, pistola e malha ficam no caminhão. O gari começa a rua da subestação só com a vassoura, e os inimigos são outros aparelhos. Cada um deixa uma peça, e 3 peças iguais montam um item novo. Depois do item montado, as peças desse tipo não têm mais efeito.

- **Guincho (3 redutores das parafusadeiras):** R lança um cabo até o gancho aceso, e o motor puxa o gari até lá.
- **Impressora de plataformas (3 trilhos das impressoras):** K cria uma plataforma que dura 2 segundos. A próxima só sai 4 segundos depois, então nunca há duas. No ar, ela sai embaixo dos pés. Serve para atravessar o chão eletrificado.
- **Varredor magnético (3 ímãs dos HDs):** sempre ligado. Puxa as peças de longe e limpa os pregos do chão, que machucam.
- **Purificador de ar (3 ventoinhas dos ventiladores):** sempre ligado. Abre uma bolha de ar limpo na fumaça da subestação, que tira vida sem ele.
- **Fonte de bancada (3 placas das fontes de computador):** encostado no gerador, F liga a subestação e abre o portão do caminhão.
- **Arenas:** no pátio e na subestação, grades fecham e os inimigos vêm em ondas. Cada inimigo novo pisca no lugar onde vai aparecer antes de agir, e espera o gari sair de cima dele. As grades só abrem quando o último cai.

## Inimigos e reciclagem real

Cada inimigo é um tipo de lixo, e cada item segue um reaproveitamento que existe de verdade.

| Inimigo | Ataque | Deixa | Vira | Na vida real |
|---|---|---|---|---|
| Notebook | Contato | Célula 18650 | Powerbank | Células boas de baterias descartadas são testadas e reaproveitadas em powerbanks e lanternas |
| Micro-ondas | Atira ondas | Motor | Pistola-dínamo | O motor do prato funciona como gerador de manivela |
| Fios usados | Chicotada elétrica, que gasta o aterramento | Cobre | Malha de aterramento e reposição dela | O cobre é desencapado e reciclado muitas vezes sem perder qualidade |
| Parafusadeira | Avança girando | Motor com redução | Guincho | Parafusadeiras giram guinchos manuais para puxar barcos e cargas |
| Impressora | Atira folhas em arco | Trilho com motor | Impressora de plataformas | No Togo, uma impressora 3D foi montada com peças de lixo eletrônico |
| HD | Ímã que puxa o gari, sem dano | Ímã de neodímio | Varredor magnético | Varredores magnéticos tiram pregos das ruas, e ímãs de HD montam um caseiro |
| Ventilador | Vento que empurra o gari, sem dano | Ventoinha | Purificador de ar | A caixa Corsi-Rosenthal junta ventilador e filtros num purificador barato |
| Fonte de computador | Descarga em volta de si | Placa da fonte | Fonte de bancada | Fontes de computador viram fontes de bancada para eletrônica |

Na primeira vez que você monta cada item, o jogo pausa e mostra como aquele material é reciclado de verdade, com um cuidado de segurança real.

![Apresentação do powerbank: notebook, célula 18650 e powerbank, com o uso real e um aviso sobre células de lítio](docs/apresentacao.png)

As fontes de cada informação estão em [`cerebro/reciclagem.md`](cerebro/reciclagem.md).

## Organização

| Pasta | Conteúdo |
|---|---|
| `jogo/` | Cenas e scripts |
| `arte/` e `som/` | Arte e áudio gerados para o protótipo |
| `ferramentas/` | Gerador da arte e do áudio e scripts que montam a fase e o cenário |
| `cerebro/` | Decisões, roadmap, notas do desenvolvimento e a reciclagem real de cada inimigo |
| `.claude/agents/` e `AGENTS.md` | Regras e agentes usados no desenvolvimento com Claude Code |
