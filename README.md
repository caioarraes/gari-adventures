# Gari Adventures

Plataforma 2.5D feito na Godot, em que um gari reaproveita os próprios inimigos para ficar mais forte. Baterias de notebook viram powerbanks. Motores de micro-ondas viram uma pistola-dínamo. Fios usados viram cobre para uma malha de aterramento.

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
| Montar pistola-dínamo | R |
| Montar powerbank | Q |
| Fazer a malha e repor o aterramento | F |
| Atirar | K ou C |
| Pausar | Esc |

Também dá para jogar com controle de videogame no padrão Xbox: direcional ou analógico esquerdo para andar, A para pular, X para a vassourada, B para atirar, LB para o powerbank, RB para a pistola-dínamo, Y para a malha e Start para pausar. Nos menus, A confirma e B volta. As dicas do HUD mudam para os botões do controle quando ele é usado.

O jogo abre num menu com Jogar, Controles, Configurações, Créditos e Sair. Em Configurações dá para ajustar o volume geral, da música e dos efeitos, e ligar a tela cheia. As escolhas ficam salvas. Esc pausa a partida, com opções de continuar, ver os controles ou voltar ao menu. Depois da vitória na fase 2, os créditos sobem na tela e o jogo volta ao menu.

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

O caminhão leva o gari, com tudo o que ele montou, para uma rua com mais combate.

- **Aterramento:** a malha tem 3 pontos. Ficar de pé no chão eletrificado e levar chicotadas de fio gasta os pontos. Aperte F para gastar 1 cobre por ponto que falta. Sem pontos, o chão volta a dar choque.
- **Arenas:** no pátio e na subestação, grades fecham e os inimigos vêm em ondas. Elas só abrem quando o último cai.
- **Células:** com 3 powerbanks montados, cada célula nova recarrega a pistola.
- No fim, pise no chão eletrificado e leve a corrente ao gerador para abrir o portão.

## Inimigos e reciclagem real

Cada inimigo é um tipo de lixo, e cada item segue um reaproveitamento que existe de verdade.

| Inimigo | Ataque | Deixa | Vira | Na vida real |
|---|---|---|---|---|
| Notebook | Contato | Célula 18650 | Powerbank | Células boas de baterias descartadas são testadas e reaproveitadas em powerbanks e lanternas |
| Micro-ondas | Atira ondas | Motor | Pistola-dínamo | O motor do prato funciona como gerador de manivela |
| Fios usados | Chicotada elétrica, que gasta o aterramento | Cobre | Malha de aterramento e reposição dela | O cobre é desencapado e reciclado muitas vezes sem perder qualidade |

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
