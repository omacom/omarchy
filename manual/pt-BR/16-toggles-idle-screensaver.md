# Alternâncias, inatividade e o protetor de tela

Muito do que você muda no dia a dia não é exatamente uma configuração. É um modo que você ativa por uma hora e depois desativa de novo: luz noturna enquanto você trabalha até tarde, não perturbe enquanto você está apresentando, manter acordado enquanto você está assistindo a alguma coisa. O Omarchy chama isso de alternâncias, e todas funcionam do mesmo jeito: uma tecla de atalho, uma entrada de menu e um comando, todos acionando o mesmo interruptor.

Este capítulo também aborda o que acontece quando você se afasta: o protetor de tela, o bloqueio por inatividade e a tela de bloqueio.

### O menu de alternâncias

`Super + Ctrl + O` abre _Acionamento > Alternância_ diretamente, ou você pode chegar lá a partir do menu do Omarchy (`Super + Space`). Os interruptores de como a área de trabalho se parece ficam ao lado dele, em _Aparência_.

A partir do terminal, os mesmos interruptores são `omarchy toggle <thing>`. Execute `omarchy toggle` sozinho para ver o grupo inteiro.

| Alternância | Atalho | Comando |
| ------ | ------ | ------- |
| Luz noturna | — | `omarchy toggle nightlight` |
| Silenciar notificações | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Manter acordado (sem bloqueio por inatividade) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Captura de falhas | — | `omarchy toggle crash-capture` |
| Protetor de tela | — | `omarchy toggle screensaver` |
| Sincronização de tema do [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Barra superior | `Super + Shift + Space` | `omarchy toggle bar` |
| Área de trabalho em tela cheia (sem barra, sem espaçamentos) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animações, desfoque e sombras | — | `omarchy toggle animations` |
| Touchpad | Tecla `Touchpad Toggle` | `omarchy device touchpad` |
| Tela sensível ao toque | — | `omarchy device touchscreen` |
| Suspender | — | `omarchy toggle suspend` |
| GPU híbrida | — | `omarchy device gpu hybrid` |

Os interruptores de touchpad, tela sensível ao toque e GPU híbrida ficam em _Acionamento > Hardware_ (`Super + Ctrl + H`) em vez de em Alternância, pois só aparecem quando você realmente tem esse hardware. Um touchpad ou uma tela sensível ao toque que você desliga permanece desligado após uma reinicialização.

_Aparência_ contém a barra superior (em _Barra de menu_) e as animações, além de algumas coisas que não são comandos `omarchy toggle`, mas se comportam da mesma forma: a porcentagem da bateria na barra superior, o layout padrão do espaço de trabalho e, em _Janelas_, os espaçamentos entre janelas (`Super + Shift + Backspace`) e o aspecto quadrado de 1 janela (`Super + Ctrl + Backspace`).

Quando a área de trabalho não tem uma GPU com a qual desenhar e precisa desenhar com a CPU, como em Macs cuja GPU ainda não é compatível, na maioria das máquinas virtuais ou quando um driver gráfico falha ao carregar, o Omarchy desativa animações, desfoque e sombras naquela sessão e avisa você uma única vez com uma notificação. _Aparência > Animações ativadas_ traz tudo de volta, e o Omarchy lembra disso também para sessões posteriores.

Para verificar uma alternância a partir de um script, use `omarchy toggle enabled`, que responde com seu código de saída:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

A maioria das alternâncias é um arquivo de sinalização em `~/.local/state/omarchy/toggles/`. Os sinalizadores têm nomes referentes ao estado desligado (`screensaver-off`, `suspend-off`, `bar-off`), então a presença deles significa que o recurso está desativado.

### Indicadores na barra superior

Quando um modo está ativado, você ganha um pequeno glifo no meio da barra superior, ao lado do relógio. Clique nele para desativar o modo de novo. Veja [indicadores](09-the-top-bar.md#indicators) para saber o que cada um significa e como mantê-los sempre visíveis.

### Luz noturna

A luz noturna aquece a tela para 4000K, e alterná-la de novo a coloca de volta em 6500K. Ative-a a partir do menu de alternâncias (`Super + Ctrl + O`) ou com `omarchy toggle nightlight`. Ela é controlada por um programa chamado hyprsunset, que a alternância inicia para você se ele ainda não estiver em execução.

Por padrão, a tela permanece intocada até você pedir o aquecimento. Se você preferir que ela mude conforme o relógio, abra _Configuração > Config > Hyprsunset_ e substitua o perfil por um perfil de horário:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Então inicie o hyprsunset no login adicionando `o.launch_on_start("hyprsunset")` a `~/.config/hypr/autostart.lua`. O par 4000K/6500K usado pela alternância é fixo, então _Configuração > Config > Hyprsunset_ também é onde você vai se quiser uma temperatura diferente.

### Não perturbe

`Super + Ctrl + Alt + ,` silencia as notificações, e o indicador de sino riscado fica na barra superior enquanto ela está ativada. Nada se perde: as notificações silenciadas ficam retidas, e `Super + Shift + Alt + ,` coloca as últimas de volta na tela. Veja [silenciar notificações](12-notices.md#silencing-notifications) para saber o que ainda consegue passar.

### Inatividade

Quando você para de usar a máquina, o protetor de tela começa após dois minutos e meio e a tela bloqueia após cinco. Os tempos ficam em um bloco `idle` de nível superior em `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Ambos os números são segundos contados a partir do momento em que você ficou inativo, não um a partir do outro. Então, com os padrões, a tela de bloqueio assume aos cinco minutos, tenha o protetor de tela sido executado ou não. Salve o arquivo e o shell adota os novos tempos na hora.

Se você dispensar o protetor de tela antes do prazo de bloqueio, isso conta como atividade e o bloqueio pendente é cancelado. Você não fica trancado para fora só por dar uma olhada na sua máquina.

Para parar totalmente o bloqueio por inatividade, `Super + Ctrl + I` (ou `omarchy toggle idle`) ativa o manter acordado, e o indicador de xícara de café aparece na barra superior. É esse que você deve acionar antes de uma apresentação longa ou de uma compilação que você quer acompanhar. Acione-o de novo para voltar ao normal. `omarchy toggle idle status` imprime o estado atual como JSON se você precisar dele a partir de um script.

Isso trata de bloqueio e do protetor de tela, não de energia. A suspensão e a hibernação têm sua própria configuração em [suspensão do sistema](37-system-sleep.md).

### O protetor de tela

O protetor de tela do Omarchy é arte ASCII passando por efeitos de texto aleatórios, uma instância por monitor. Qualquer tecla, clique, rolagem ou movimento do mouse o fecha.

Você pode iniciá-lo sob demanda a partir de _Sistema > Protetor de tela_ (`Super + Esc` abre o menu Sistema), o que o força a aparecer mesmo se você tiver desativado o protetor de tela por inatividade. Ele não tem uma tecla de atalho própria por padrão.

`omarchy toggle screensaver` é o que desativa o de inatividade, se você preferir ir direto do trabalho para o bloqueado.

O logo que ele desenha é seu para mudar, em _Aparência > Identidade visual > Protetor de tela_. Envie um png ou svg e o Omarchy o converte para ASCII. Veja [identidade visual](42-branding.md).

Esse se chama Terminal Effects, e é o padrão, mas não é o único. Escolha _Medusa_ em _Aparência > Protetor de tela_ para águas-vivas translúcidas nadando em direção à luz, nas cores do seu tema. Escolher um o mostra na hora.

_Instalar_ abaixo da lista adiciona um a partir de um repositório git (`omarchy screensaver install <url>`), e _Atualizar_ e _Remover_ aparecem quando você tem alguns dos seus. Ou peça ao seu agente para criar um do zero: peça tostadeiras voadoras, um campo de estrelas ou o que quer que você lembre com carinho, e a skill omarchy-make-screensaver cuida disso a partir daí. Um protetor de tela que outra pessoa fez é código em execução na sua máquina, como um [plugin](46-shell-plugins.md), então instale apenas de pessoas em quem você confia. Em uma máquina sem GPU com a qual desenhar, como a maioria das máquinas virtuais, o Omarchy mostra o Terminal Effects seja qual for o que você escolheu.

### A tela de bloqueio

`Super + Ctrl + L` bloqueia a máquina. Isso executa a tela de bloqueio do shell do Omarchy, apaga a tela, redefine o layout do seu teclado para o primeiro, para você não digitar sua senha no alfabeto errado, e, se você o tiver em execução, bloqueia o 1Password ao sair.

A tela de bloqueio aceita uma senha, e também aceitará uma impressão digital quando você tiver configurado uma. Isso, e as outras formas de autenticação, são abordados em [autenticação de hardware](38-hardware-authentication.md).

`omarchy lock screen layout` escolhe como ela se parece: `field` para apenas o campo de senha, `clock` para um relógio grande sobre ele, `corner` para um relógio pequeno no canto, ou `splash` para a mesma tela que desbloqueia sua unidade. `omarchy lock screen blur off` deixa o papel de parede nítido, e `omarchy-shell lock preview` mostra o resultado sem bloquear. Alguns temas trazem uma tela de bloqueio própria, e a sua volta quando você muda para o próximo tema. Se você escolher outro visual por cima dela, `omarchy lock screen layout theme` volta para o do tema.
