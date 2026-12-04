# Interruptores, Inatividade e a Proteção de Ecrã

Muito do que mudas no dia a dia não é bem uma definição. É um modo que ligas durante uma hora e desligas outra vez: luz noturna enquanto estás a trabalhar até tarde, não incomodar enquanto estás a fazer uma apresentação, manter acordado enquanto estás a ver alguma coisa. O Omarchy chama-lhes interruptores, e todos funcionam da mesma maneira — uma tecla de atalho, uma entrada de menu e um comando, todos a atuar sobre o mesmo interruptor.

### O menu de interruptores

`Super + Ctrl + O` abre diretamente _Trigger > Toggle_, ou podes ir lá ter a partir do menu do Omarchy (`Super + Space`). Tudo nessa lista é um interruptor que podes ligar e desligar sem pensar onde vive o estado. Os interruptores para o aspeto do ambiente de trabalho ficam ao lado, em _Appearance_.

A partir do terminal, os mesmos interruptores são `omarchy toggle <thing>`. Executa `omarchy toggle` sozinho para veres o grupo todo.

| Interruptor | Tecla de atalho | Comando |
| ------ | ------ | ------- |
| Luz noturna | — | `omarchy toggle nightlight` |
| Silenciar notificações | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Manter acordado (sem bloqueio por inatividade) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Captura de falhas | — | `omarchy toggle crash-capture` |
| Proteção de ecrã | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) sincronização do tema | — | `omarchy toggle theme sync` |
| Barra de menus | `Super + Shift + Space` | `omarchy toggle bar` |
| Ambiente de trabalho em ecrã inteiro (sem barra, sem intervalos) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animações, desfocagem e sombras | — | `omarchy toggle animations` |
| Painel tátil | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Ecrã tátil | — | `omarchy device touchscreen` |
| Suspender | — | `omarchy toggle suspend` |
| GPU híbrida | — | `omarchy device gpu hybrid` |

Os interruptores do painel tátil, do ecrã tátil e da GPU híbrida vivem em _Trigger > Hardware_ (`Super + Ctrl + H`) e não em Toggle, porque só aparecem quando tens mesmo esse hardware. Os do painel tátil e do ecrã tátil sobrevivem a um recarregamento do Hyprland — o nome do dispositivo desativado é guardado num pequeno ficheiro de estado que o Hyprland lê no arranque para o desativar outra vez.

_Appearance_ guarda a barra de menus e as animações, mais algumas coisas que não são comandos `omarchy toggle` mas se comportam da mesma maneira: a percentagem da bateria na barra, a disposição predefinida das áreas de trabalho e, em _Windows_, os intervalos entre janelas (`Super + Shift + Backspace`) e o aspeto quadrado de 1 janela (`Super + Ctrl + Backspace`).

Quando o Hyprland não tem nenhuma GPU com que desenhar e renderiza no CPU em vez disso (llvmpipe), como nos Macs cuja GPU ainda não é suportada, na maioria das máquinas virtuais, ou quando um controlador gráfico não consegue carregar, o Omarchy desliga as animações, a desfocagem e as sombras durante essa sessão e avisa-te disso uma vez com uma notificação. _Appearance > Animations On_ volta a ligá-las, e o Omarchy lembra-se disso também para sessões posteriores.

A maioria destes é apenas um ficheiro de sinalização em `~/.local/state/omarchy/toggles/`. Se quiseres ramificar com base num deles num script, `omarchy-toggle-enabled` dá-te um código de saída em vez de te obrigar a ir procurar:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

As sinalizações têm o nome do estado desligado — `screensaver-off`, `suspend-off`, `bar-off` — por isso a presença delas significa que a funcionalidade está desativada.

### Indicadores na barra

Quando um modo está ligado, aparece um pequeno glifo no meio da barra superior, ao lado do relógio. É o widget de indicadores, e inclui gravação de ecrã, lembretes pendentes, luz noturna, não incomodar e manter acordado, mais avisos enquanto o sudo sem palavra-passe ou o início de sessão sem palavra-passe estiverem ligados, ou alguém estiver ligado a uma sessão remota.

Os indicadores inativos ficam ocultos. Passa o cursor mesmo ao lado dos ativos, onde ficariam os ocultos, e eles surgem esbatidos, para poderes clicar num para o ligar sem conheceres a tecla de atalho. Clicar num ativo volta a desligá-lo. Se preferires vê-los todos sempre, define `alwaysShow` como `true` na entrada `omarchy.indicators` em `~/.config/omarchy/shell.json` — vê [a barra superior](05-the-top-bar.md) para saberes como se configuram os widgets da barra.

### Luz noturna

A luz noturna aquece o ecrã para 4000K, e voltar a alterná-la repõe-no nos 6500K. Liga-a e desliga-a a partir do menu de interruptores (`Super + Ctrl + O`) ou com `omarchy toggle nightlight`. É controlada pelo hyprsunset, que o interruptor arranca por ti se ainda não estiver a correr.

Por predefinição, o hyprsunset não faz absolutamente nada ao teu ecrã. `~/.config/hypr/hyprsunset.conf` vem com um perfil de identidade precisamente para que o ecrã fique intocado até pedires calor. Se preferires que mude pelo relógio, substitui isso por um perfil de tempo:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Depois arranca o hyprsunset no início de sessão ao adicionares `o.launch_on_start("hyprsunset")` a `~/.config/hypr/autostart.lua`. O par 4000K/6500K usado pelo interruptor é fixo, por isso o ficheiro de configuração é onde vais se quiseres uma temperatura diferente.

### Não incomodar

`Super + Ctrl + Alt + ,` silencia as notificações. Não surgem toasts enquanto estiver ligado, e o indicador do sino riscado fica na barra para te lembrar porque é que o ambiente de trabalho ficou silencioso.

Mas nada se perde. As notificações silenciadas ficam retidas: volta a pôr as últimas no ecrã com `Super + Shift + Alt + ,`. Vê [avisos](10-notices.md) para o resto.

Três tipos de mensagem continuam a passar: os toasts de confirmação do próprio Omarchy para alguma coisa que acabaste de fazer ("Theme changed", "Screenshot saved"), alertas críticos enviados a partir da linha de comandos e códigos de verificação. As aplicações de chat que marcam tudo como crítico para forçarem a passagem à tua frente não contam.

### Inatividade

A shell do Omarchy é dona do comportamento de inatividade, e os tempos são um bloco `idle` de nível superior em `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Ambos os números são segundos contados a partir do momento em que ficaste inativo — não um a partir do outro. Por isso, com as predefinições, a proteção de ecrã surge ao fim de dois minutos e meio e o ecrã de bloqueio assume ao fim de cinco minutos, quer a proteção de ecrã tenha corrido ou não. Guarda o ficheiro e a shell apanha os novos tempos de imediato.

Se dispensares a proteção de ecrã antes do prazo de bloqueio, isso conta como atividade e o bloqueio pendente é cancelado. Não ficas bloqueado por espreitares a tua máquina.

Para deixares de bloquear por inatividade de vez, `Super + Ctrl + I` — ou `omarchy toggle idle` — liga o manter acordado, e o indicador da chávena de café aparece na barra. É esse que deves carregar antes de uma apresentação longa ou de uma compilação que queres acompanhar. Carrega outra vez para voltares ao normal. `omarchy toggle idle status` imprime o estado atual como JSON se precisares dele a partir de um script.

Isto é sobre bloqueio e proteção de ecrã, não sobre energia. A suspensão e a hibernação têm a sua própria configuração em [suspensão do sistema](36-system-sleep.md).

### A proteção de ecrã

A proteção de ecrã do Omarchy é arte ASCII a passar por efeitos de texto aleatórios, uma instância por monitor. Qualquer tecla ou movimento do rato sai dela.

Podes arrancá-la a pedido a partir de _System > Screensaver_ (`Super + Esc`), o que a força a aparecer mesmo que tenhas desligado a proteção de ecrã por inatividade. Não há nenhuma tecla de atalho associada a ela por predefinição.

É `omarchy toggle screensaver` que desliga a de inatividade, se preferires passar diretamente do trabalho para o bloqueio. Qualquer tecla, clique, uso da roda ou movimento do rato fecha-a.

O logótipo que desenha é teu para mudares, em _Appearance > Branding > Screensaver_. Carrega um png ou svg e o Omarchy converte-o em ASCII. Vê [identidade visual](41-branding.md).

### O ecrã de bloqueio

`Super + Ctrl + L` bloqueia a máquina. Isso corre o ecrã de bloqueio da shell do Omarchy, apaga o ecrã, repõe a disposição do teu teclado na primeira para não estares a escrever a tua palavra-passe no alfabeto errado e — se o tiveres a correr — bloqueia o 1Password à saída.

O ecrã de bloqueio aceita uma palavra-passe, e também aceita uma impressão digital depois de a configurares. Isso, e as outras formas de autenticação, estão tratados em [autenticação por hardware](37-hardware-authentication.md).
