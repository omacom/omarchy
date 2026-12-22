# Interruptores, Inatividade e a Proteção de Ecrã

Muito do que muda no dia a dia não é bem uma definição. É um modo que ativa durante uma hora e volta a desativar: luz noturna enquanto está a trabalhar até tarde, não incomodar enquanto está a fazer uma apresentação, manter-se acordado enquanto está a ver alguma coisa. O Omarchy chama-lhes interruptores, e todos funcionam da mesma forma: uma tecla de atalho, uma entrada de menu e um comando, todos a apontar para o mesmo interruptor.

Este capítulo também abrange o que acontece quando se afasta: a proteção de ecrã, o bloqueio por inatividade e o ecrã de bloqueio.

### O menu de interruptores

`Super + Ctrl + O` abre diretamente _Acionar > Alternar_, ou pode ir até lá a partir do menu do Omarchy (`Super + Space`). Os interruptores relativos ao aspeto do ambiente de trabalho ficam ao lado, em _Aspeto_.

A partir do terminal, os mesmos interruptores são `omarchy toggle <thing>`. Execute `omarchy toggle` por si só para ver todo o grupo.

| Interruptor | Tecla de atalho | Comando |
| ------ | ------ | ------- |
| Luz noturna | — | `omarchy toggle nightlight` |
| Silenciar notificações | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Manter acordado (sem bloqueio por inatividade) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Captura de falhas | — | `omarchy toggle crash-capture` |
| Proteção de ecrã | — | `omarchy toggle screensaver` |
| Sincronização do tema do [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Barra superior | `Super + Shift + Space` | `omarchy toggle bar` |
| Ambiente de trabalho em ecrã inteiro (sem barra, sem espaços) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animações, desfocagem e sombras | — | `omarchy toggle animations` |
| Touchpad | `Touchpad Toggle` key | `omarchy device touchpad` |
| Ecrã tátil | — | `omarchy device touchscreen` |
| Suspender | — | `omarchy toggle suspend` |
| GPU híbrida | — | `omarchy device gpu hybrid` |

Os interruptores do touchpad, do ecrã tátil e da GPU híbrida ficam em _Acionar > Hardware_ (`Super + Ctrl + H`) e não em Alternar, porque só aparecem quando realmente tem esse hardware. Um touchpad ou um ecrã tátil que desligue mantém-se desligado depois de um reinício.

_Aspeto_ reúne a barra superior (em _Barra de Menus_) e as animações, mais algumas coisas que não são comandos `omarchy toggle`, mas que se comportam da mesma forma: a percentagem da bateria na barra superior, o esquema predefinido da área de trabalho e, em _Janelas_, os espaços entre janelas (`Super + Shift + Backspace`) e o aspeto quadrado de 1 janela (`Super + Ctrl + Backspace`).

Quando o ambiente de trabalho não tem GPU com que desenhar e tem de desenhar com o CPU, como acontece em Macs cuja GPU ainda não é suportada, na maioria das máquinas virtuais, ou quando um controlador gráfico não consegue carregar, o Omarchy desliga as animações, a desfocagem e as sombras durante essa sessão e avisa-o uma vez com uma notificação. _Aspeto > Animações Ativadas_ repõe-nas, e o Omarchy também se lembra disso para sessões posteriores.

Para verificar um interruptor a partir de um script, utilize `omarchy toggle enabled`, que responde com o respetivo código de saída:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

A maioria dos interruptores é um ficheiro de sinalização em `~/.local/state/omarchy/toggles/`. Os ficheiros têm o nome do estado desligado (`screensaver-off`, `suspend-off`, `bar-off`), por isso a sua presença significa que a funcionalidade está desativada.

### Indicadores na barra superior

Quando um modo está ativado, aparece um pequeno glifo no meio da barra superior, ao lado do relógio. Clique nele para voltar a desativar o modo. Consulte [indicadores](09-the-top-bar.md#indicators) para saber o que significa cada um e como mantê-los sempre visíveis.

### Luz noturna

A luz noturna aquece o ecrã para 4000K, e voltar a alterná-la repõe-no nos 6500K. Ative-a a partir do menu de interruptores (`Super + Ctrl + O`) ou com `omarchy toggle nightlight`. É controlada por um programa chamado hyprsunset, que o interruptor inicia por si se ainda não estiver a ser executado.

Por predefinição, o ecrã mantém-se intocado até pedir o tom quente. Se preferir que mude de acordo com o relógio, abra _Configuração > Config > Hyprsunset_ e substitua o perfil por um perfil temporal:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Depois, inicie o hyprsunset no início de sessão ao adicionar `o.launch_on_start("hyprsunset")` a `~/.config/hypr/autostart.lua`. O par 4000K/6500K utilizado pelo interruptor é fixo, por isso _Configuração > Config > Hyprsunset_ é também o sítio a que deve ir se quiser uma temperatura diferente.

### Não incomodar

`Super + Ctrl + Alt + ,` silencia as notificações, e o indicador do sino riscado fica na barra superior enquanto estiver ativado. Nada se perde: as notificações silenciadas ficam retidas, e `Super + Shift + Alt + ,` volta a colocar as últimas no ecrã. Consulte [silenciar notificações](12-notices.md#silencing-notifications) para saber o que continua a passar.

### Inatividade

Quando deixa de utilizar a máquina, a proteção de ecrã começa ao fim de dois minutos e meio e o ecrã bloqueia ao fim de cinco. Os tempos são um bloco `idle` de nível superior em `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Ambos os números são segundos contados a partir do momento em que ficou inativo, e não um a partir do outro. Por isso, com as predefinições, o ecrã de bloqueio assume o controlo aos cinco minutos, quer a proteção de ecrã tenha sido executada ou não. Guarde o ficheiro e a shell adota os novos tempos de imediato.

Se dispensar a proteção de ecrã antes do prazo de bloqueio, isso conta como atividade e o bloqueio pendente é cancelado. Não fica bloqueado só por espreitar a máquina.

Para deixar de bloquear por inatividade por completo, `Super + Ctrl + I` (ou `omarchy toggle idle`) ativa o manter acordado, e o indicador da chávena de café aparece na barra superior. É esse que deve acionar antes de uma apresentação longa ou de uma compilação que quer acompanhar. Carregue novamente para voltar ao normal. `omarchy toggle idle status` imprime o estado atual como JSON, se precisar dele a partir de um script.

Isto diz respeito ao bloqueio e à proteção de ecrã, não à energia. A suspensão e a hibernação têm a sua própria configuração em [suspensão do sistema](37-system-sleep.md).

### A proteção de ecrã

A proteção de ecrã do Omarchy é arte ASCII a passar por efeitos de texto aleatórios, uma instância por monitor. Qualquer tecla, clique, rodar da roda do rato ou movimento do rato fecha-a.

Pode iniciá-la a pedido a partir de _Sistema > Proteção de Ecrã_ (`Super + Esc` abre o menu Sistema), o que a força a aparecer mesmo que tenha desligado a proteção de ecrã por inatividade. Por predefinição, não tem tecla de atalho própria.

`omarchy toggle screensaver` é o que desliga a de inatividade, se preferir passar diretamente do trabalho para o bloqueado.

O logótipo que desenha pode ser alterado por si, em _Aspeto > Marca > Proteção de Ecrã_. Carregue um png ou svg e o Omarchy converte-o em ASCII. Consulte [marca](42-branding.md).

### O ecrã de bloqueio

`Super + Ctrl + L` bloqueia a máquina. Isso executa o ecrã de bloqueio a partir da shell do Omarchy, apaga o ecrã, repõe a disposição do teclado na primeira, para não estar a escrever a palavra-passe no alfabeto errado, e, se o tiver em execução, bloqueia o 1Password à saída.

O ecrã de bloqueio aceita uma palavra-passe, e também aceita uma impressão digital depois de a ter configurado. Isso, e as outras formas de autenticação, estão abrangidos em [autenticação de hardware](38-hardware-authentication.md).
