# Alternâncias, Inatividade e a Proteção de Ecrã

Muitas das coisas que muda no dia a dia não são bem uma definição. É um modo que ativa durante uma hora e volta a desligar: luz noturna enquanto está a trabalhar até tarde, não incomodar enquanto está a apresentar, manter acordado enquanto está a ver alguma coisa. O Omarchy chama-lhes alternâncias, e funcionam todas da mesma forma: uma tecla de atalho, uma entrada de menu e um comando, todos a acionar o mesmo interruptor.

Este capítulo também abrange o que acontece quando se afasta: a proteção de ecrã, o bloqueio por inatividade e o ecrã de bloqueio.

### O menu de alternâncias

`Super + Ctrl + O` abre diretamente _Trigger > Toggle_, ou pode ir até lá a partir do menu Omarchy (`Super + Space`). Os interruptores para o aspeto do ambiente de trabalho ficam ao lado, em _Appearance_.

A partir do terminal, os mesmos interruptores são `omarchy toggle <thing>`. Execute `omarchy toggle` sozinho para ver o grupo todo.

| Alternância | Tecla de atalho | Comando |
| ------ | ------ | ------- |
| Luz noturna | — | `omarchy toggle nightlight` |
| Silenciar notificações | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Manter acordado (sem bloqueio por inatividade) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Captura de falhas | — | `omarchy toggle crash-capture` |
| Proteção de ecrã | — | `omarchy toggle screensaver` |
| Sincronização do tema do [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Barra superior | `Super + Shift + Space` | `omarchy toggle bar` |
| Ambiente de trabalho em ecrã inteiro (sem barra, sem intervalos) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animações, desfocagem e sombras | — | `omarchy toggle animations` |
| Touchpad | tecla `Touchpad Toggle` | `omarchy device touchpad` |
| Ecrã tátil | — | `omarchy device touchscreen` |
| Suspender | — | `omarchy toggle suspend` |
| GPU híbrida | — | `omarchy device gpu hybrid` |

Os interruptores do touchpad, do ecrã tátil e da GPU híbrida ficam em _Trigger > Hardware_ (`Super + Ctrl + H`) e não em Toggle, porque só aparecem quando tem mesmo esse hardware. Um touchpad ou um ecrã tátil que desligue mantém-se desligado depois de um reinício.

_Appearance_ reúne a barra superior (em _Menu Bar_) e as animações, além de algumas coisas que não são comandos `omarchy toggle`, mas que se comportam da mesma forma: a percentagem da bateria na barra superior, o esquema predefinido da área de trabalho e, em _Windows_, os intervalos entre janelas (`Super + Shift + Backspace`) e o aspeto quadrado de 1 janela (`Super + Ctrl + Backspace`).

Quando o ambiente de trabalho não tem uma GPU com que desenhar e tem de desenhar com o CPU, como nos Macs cuja GPU ainda não é suportada, na maioria das máquinas virtuais ou quando um controlador gráfico não consegue carregar, o Omarchy desliga as animações, a desfocagem e as sombras durante essa sessão e avisa-o uma vez com uma notificação. _Appearance > Animations On_ traz tudo de volta, e o Omarchy lembra-se disso também para sessões posteriores.

Para verificar uma alternância a partir de um script, use `omarchy toggle enabled`, que responde com o seu código de saída:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

A maioria das alternâncias é um ficheiro sinalizador em `~/.local/state/omarchy/toggles/`. Os sinalizadores têm o nome do estado desligado (`screensaver-off`, `suspend-off`, `bar-off`), por isso a sua presença significa que a funcionalidade está desativada.

### Indicadores na barra superior

Quando um modo está ativo, aparece um pequeno glifo no meio da barra superior, ao lado do relógio. Clique nele para voltar a desligar o modo. Consulte [indicadores](09-the-top-bar.md#indicators) para saber o que cada um significa e como mantê-los sempre visíveis.

### Luz noturna

A luz noturna aquece o ecrã para 4000K, e voltar a alterná-la repõe-no nos 6500K. Ative-a a partir do menu de alternâncias (`Super + Ctrl + O`) ou com `omarchy toggle nightlight`. É acionada por um programa chamado hyprsunset, que a alternância arranca por si se ainda não estiver a correr.

Por predefinição, o ecrã mantém-se intocado até pedir o calor. Se preferir que mude de acordo com o relógio, abra _Setup > Config > Hyprsunset_ e substitua o perfil por um perfil de horas:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Depois, arranque o hyprsunset no início de sessão, adicionando `o.launch_on_start("hyprsunset")` a `~/.config/hypr/autostart.lua`. O par 4000K/6500K usado pela alternância é fixo, por isso _Setup > Config > Hyprsunset_ é também onde vai se quiser uma temperatura diferente.

### Não incomodar

`Super + Ctrl + Alt + ,` silencia as notificações, e o indicador da campainha riscada fica na barra superior enquanto estiver ativo. Nada se perde: as notificações silenciadas são retidas, e `Super + Shift + Alt + ,` volta a pôr as últimas no ecrã. Consulte [silenciar notificações](12-notices.md#silencing-notifications) para saber o que ainda passa.

### Inatividade

Quando deixa de usar a máquina, a proteção de ecrã arranca ao fim de dois minutos e meio e o ecrã bloqueia ao fim de cinco. Os tempos são um bloco `idle` de nível superior em `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Ambos os números são segundos contados a partir do momento em que ficou inativo, e não um a partir do outro. Por isso, com as predefinições, o ecrã de bloqueio assume ao fim de cinco minutos, quer a proteção de ecrã tenha corrido ou não. Guarde o ficheiro e a shell adota os novos tempos de imediato.

Se dispensar a proteção de ecrã antes do prazo de bloqueio, isso conta como atividade e o bloqueio pendente é cancelado. Não fica bloqueado por dar uma espreitadela à sua máquina.

Para deixar de bloquear por inatividade por completo, `Super + Ctrl + I` (ou `omarchy toggle idle`) ativa o manter acordado, e o indicador da chávena de café aparece na barra superior. É esse que deve acionar antes de uma apresentação longa ou de uma compilação que quer acompanhar. Acione-o outra vez para voltar ao normal. `omarchy toggle idle status` imprime o estado atual como JSON, se precisar dele a partir de um script.

Isto trata do bloqueio e da proteção de ecrã, não da energia. A suspensão e a hibernação têm a sua própria configuração em [suspensão do sistema](37-system-sleep.md).

### A proteção de ecrã

A proteção de ecrã do Omarchy é arte ASCII a correr através de efeitos de texto aleatórios, uma instância por monitor. Qualquer tecla, clique, deslocamento ou movimento do rato fecha-a.

Pode arrancá-la a pedido a partir de _System > Screensaver_ (`Super + Esc` abre o menu System), o que a força a aparecer mesmo que tenha desligado a proteção de ecrã por inatividade. Por predefinição, não tem tecla de atalho própria.

`omarchy toggle screensaver` é o que desliga a de inatividade, se preferir ir diretamente do trabalho para o bloqueio.

O logótipo que desenha é seu para mudar, em _Appearance > Branding > Screensaver_. Carregue um png ou um svg e o Omarchy converte-o em ASCII. Consulte [branding](42-branding.md).

Esse chama-se Terminal Effects, e é o predefinido, mas não é o único. Escolha _Medusa_ em _Appearance > Screensaver_ para medusas translúcidas a nadar em direção à luz, nas cores do seu tema. Escolher um mostra-o de imediato.

_Install_ abaixo da lista adiciona um a partir de um repositório git (`omarchy screensaver install <url>`), e _Update_ e _Remove_ aparecem quando já tiver alguns seus. Ou peça ao seu agente para fazer um de raiz: peça torradeiras voadoras, um campo de estrelas, ou o que quer que recorde com carinho, e a skill omarchy-make-screensaver trata do resto a partir daí. Uma proteção de ecrã feita por outra pessoa é código a correr na sua máquina, como um [plugin](46-shell-plugins.md), por isso instale apenas de pessoas em quem confia. Numa máquina sem GPU com que desenhar, como a maioria das máquinas virtuais, o Omarchy mostra o Terminal Effects, escolha o que escolher.

### O ecrã de bloqueio

`Super + Ctrl + L` bloqueia a máquina. Isso corre o ecrã de bloqueio da shell do Omarchy, apaga o ecrã, repõe o esquema do teclado no primeiro, para não estar a escrever a sua palavra-passe no alfabeto errado e, se o tiver a correr, bloqueia o 1Password ao sair.

O ecrã de bloqueio aceita uma palavra-passe, e também aceita uma impressão digital depois de a ter configurado. Isso, e as outras formas de autenticação, estão abrangidos em [autenticação de hardware](38-hardware-authentication.md).

`omarchy lock screen layout` escolhe o seu aspeto: `field` para apenas o campo da palavra-passe, `clock` para um relógio grande sobre ele, `corner` para um relógio pequeno no canto, ou `splash` para o mesmo ecrã que desbloqueia a sua unidade. `omarchy lock screen blur off` deixa a imagem de fundo nítida, e `omarchy-shell lock preview` mostra o resultado sem bloquear. Alguns temas trazem um ecrã de bloqueio próprio, e o seu volta quando muda para o tema seguinte. Se escolher outro aspeto sobre ele, `omarchy lock screen layout theme` volta ao do tema.
