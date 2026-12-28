# Interruptores, Inatividade & a Proteção de Ecrã

Muito do que mudas no dia a dia não é realmente uma definição. É um modo que ligas durante uma hora e voltas a desligar: luz noturna enquanto estás a trabalhar até tarde, não incomodar enquanto estás a fazer uma apresentação, manter acordado enquanto estás a ver alguma coisa. O Omarchy chama-lhes interruptores, e todos funcionam da mesma maneira: uma tecla de atalho, uma entrada de menu e um comando, todos a apontar para o mesmo interruptor.

Este capítulo também cobre o que acontece quando te afastas: a proteção de ecrã, o bloqueio por inatividade e o ecrã de bloqueio.

### O menu de interruptores

`Super + Ctrl + O` abre diretamente _Acionador > Alternar_, ou podes lá chegar a partir do menu do Omarchy (`Super + Space`). Os interruptores para o aspeto do ambiente de trabalho ficam ao lado, em _Aparência_.

A partir do terminal, os mesmos interruptores são `omarchy toggle <thing>`. Executa `omarchy toggle` sozinho para veres o grupo inteiro.

| Interruptor | Tecla de atalho | Comando |
| ------ | ------ | ------- |
| Luz noturna | — | `omarchy toggle nightlight` |
| Silenciar notificações | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Manter acordado (sem bloqueio por inatividade) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Captura de crashes | — | `omarchy toggle crash-capture` |
| Proteção de ecrã | — | `omarchy toggle screensaver` |
| Sincronização de tema do [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Barra superior | `Super + Shift + Space` | `omarchy toggle bar` |
| Ambiente de trabalho em ecrã inteiro (sem barra, sem intervalos) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animações, desfocagem e sombras | — | `omarchy toggle animations` |
| Painel tátil | tecla `Touchpad Toggle` | `omarchy device touchpad` |
| Ecrã tátil | — | `omarchy device touchscreen` |
| Suspender | — | `omarchy toggle suspend` |
| GPU híbrida | — | `omarchy device gpu hybrid` |

Os interruptores do painel tátil, do ecrã tátil e da GPU híbrida ficam em _Acionador > Hardware_ (`Super + Ctrl + H`) em vez de em Alternar, porque só aparecem quando tens realmente esse hardware. Um painel tátil ou um ecrã tátil que desligues continua desligado após um reinício.

_Aparência_ reúne a barra superior (em _Barra de Menus_) e as animações, além de algumas coisas que não são comandos `omarchy toggle`, mas comportam-se da mesma forma: a percentagem da bateria na barra superior, a disposição predefinida das áreas de trabalho e, em _Janelas_, os intervalos entre janelas (`Super + Shift + Backspace`) e o formato quadrado de 1 janela (`Super + Ctrl + Backspace`).

Quando o ambiente de trabalho não tem uma GPU para desenhar e tem de desenhar no CPU, como nos Macs cuja GPU ainda não é suportada, na maioria das máquinas virtuais ou quando um controlador gráfico não carrega, o Omarchy desliga as animações, a desfocagem e as sombras para essa sessão e avisa-te uma vez com uma notificação. _Aparência > Ativar Animações_ repõe-nas, e o Omarchy lembra-se disso também para sessões posteriores.

Para verificar um interruptor a partir de um script, usa `omarchy toggle enabled`, que responde com o seu código de saída:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

A maioria dos interruptores é um ficheiro de sinalização em `~/.local/state/omarchy/toggles/`. Os sinalizadores têm o nome do estado desligado (`screensaver-off`, `suspend-off`, `bar-off`), por isso a sua presença significa que a funcionalidade está desativada.

### Indicadores na barra superior

Quando um modo está ligado, aparece um pequeno glifo no meio da barra superior, ao lado do relógio. Clica nele para voltares a desligar o modo. Consulta [indicadores](09-the-top-bar.md#indicators) para saberes o que significa cada um e como mantê-los sempre visíveis.

### Luz noturna

A luz noturna aquece o ecrã para 4000K, e alterná-la outra vez repõe 6500K. Liga-a ou desliga-a a partir do menu de interruptores (`Super + Ctrl + O`) ou com `omarchy toggle nightlight`. É controlada por um programa chamado hyprsunset, que o interruptor arranca por ti se ainda não estiver em execução.

Por predefinição, o ecrã fica intocado até pedires o tom quente. Se preferires que mude de acordo com o relógio, abre _Definições > Config > Hyprsunset_ e substitui o perfil por um perfil de horas:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Depois, arranca o hyprsunset ao iniciar sessão adicionando `o.launch_on_start("hyprsunset")` a `~/.config/hypr/autostart.lua`. O par 4000K/6500K usado pelo interruptor é fixo, por isso _Definições > Config > Hyprsunset_ é também onde vais se quiseres uma temperatura diferente.

### Não incomodar

`Super + Ctrl + Alt + ,` silencia as notificações, e o indicador do sino riscado fica na barra superior enquanto está ativo. Nada se perde: as notificações silenciadas ficam retidas, e `Super + Shift + Alt + ,` volta a pôr as últimas no ecrã. Consulta [silenciar notificações](12-notices.md#silencing-notifications) para saberes o que continua a passar.

### Inatividade

Quando paras de usar a máquina, a proteção de ecrã arranca passados dois minutos e meio e o ecrã bloqueia passados cinco. Os tempos estão num bloco `idle` de nível superior em `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Ambos os números são segundos contados a partir do momento em que entraste em inatividade, não a partir um do outro. Por isso, com as predefinições, o ecrã de bloqueio assume ao fim de cinco minutos, tenha ou não a proteção de ecrã funcionado. Guarda o ficheiro e a shell capta os novos tempos de imediato.

Se dispensares a proteção de ecrã antes do prazo de bloqueio, isso conta como atividade e o bloqueio pendente é cancelado. Não ficas com a sessão bloqueada por teres espreitado a máquina.

Para deixares de bloquear por inatividade de vez, `Super + Ctrl + I` (ou `omarchy toggle idle`) liga o manter acordado, e o indicador da chávena de café aparece na barra superior. É esse que deves carregar antes de uma apresentação longa ou de uma compilação que queiras acompanhar. Carrega outra vez para voltares ao normal. `omarchy toggle idle status` imprime o estado atual como JSON, se precisares dele a partir de um script.

Isto trata do bloqueio e da proteção de ecrã, não da energia. A suspensão e a hibernação têm a sua própria configuração em [suspensão do sistema](37-system-sleep.md).

### A proteção de ecrã

A proteção de ecrã do Omarchy é arte ASCII a passar por efeitos de texto aleatórios, uma instância por monitor. Qualquer tecla, clique, rolagem ou movimento do rato fecha-a.

Podes arrancá-la a pedido a partir de _Sistema > Proteção de Ecrã_ (`Super + Esc` abre o menu Sistema), o que a força a aparecer mesmo que tenhas desligado a proteção de ecrã por inatividade. Por predefinição, não tem tecla de atalho própria.

`omarchy toggle screensaver` é o que desliga a de inatividade, se preferires passar diretamente do trabalho para o bloqueio.

O logótipo que desenha é teu para mudar, em _Aparência > Identidade Visual > Proteção de Ecrã_. Carrega um png ou svg e o Omarchy converte-o em ASCII. Consulta [identidade visual](42-branding.md).

Esse chama-se Terminal Effects, e é o predefinido, mas não é o único. Escolhe _Medusa_ em _Aparência > Proteção de Ecrã_ para medusas translúcidas a nadar em direção à luz, nas cores do teu tema. Escolher um mostra-o de imediato.

_Instalar_ abaixo da lista adiciona um a partir de um repositório git (`omarchy screensaver install <url>`), e _Atualizar_ e _Remover_ aparecem quando já tiveres alguns teus. Ou pede ao teu agente que faça um de raiz: pede torradeiras voadoras, um campo de estrelas ou o que quer que recordes com carinho, e a skill omarchy-make-screensaver trata do resto. Uma proteção de ecrã feita por outra pessoa é código a correr na tua máquina, como um [plugin](46-shell-plugins.md), por isso instala apenas de pessoas em quem confias. Numa máquina sem GPU para desenhar, como a maioria das máquinas virtuais, o Omarchy mostra o Terminal Effects seja o que for que tenhas escolhido.

### O ecrã de bloqueio

`Super + Ctrl + L` bloqueia a máquina. Isso executa o ecrã de bloqueio da shell do Omarchy, apaga o ecrã, repõe a disposição do teclado na primeira para não escreveres a palavra-passe no alfabeto errado e, se o tiveres em execução, bloqueia o 1Password ao sair.

O ecrã de bloqueio aceita uma palavra-passe, e também aceita uma impressão digital quando tiveres configurado uma. Isso, e as outras formas de autenticação, estão cobertos em [autenticação por hardware](38-hardware-authentication.md).

`omarchy lock screen layout` escolhe o seu aspeto: `field` só para o campo da palavra-passe, `clock` para um relógio grande sobre ele, `corner` para um relógio pequeno no canto, ou `splash` para o mesmo ecrã que desbloqueia a tua unidade. `omarchy lock screen blur off` mantém o papel de parede nítido, e `omarchy-shell lock preview` mostra o resultado sem bloquear. Alguns temas trazem um ecrã de bloqueio próprio, e o teu volta quando mudas para o tema seguinte.
