# Interruptores, Inatividade e a Proteção de Ecrã

Muito do que muda no dia a dia não é bem uma definição. É um modo que ativa durante uma hora e desativa a seguir: luz noturna enquanto está a trabalhar até tarde, não incomodar enquanto está a fazer uma apresentação, manter acordado enquanto está a ver alguma coisa. O Omarchy chama-lhes interruptores, e todos funcionam da mesma forma: um atalho de teclado, uma entrada de menu e um comando, todos a atuar sobre o mesmo interruptor.

Este capítulo também abrange o que acontece quando se afasta: a proteção de ecrã, o bloqueio por inatividade e o ecrã de bloqueio.

### O menu de interruptores

`Super + Ctrl + O` abre diretamente _Acionador > Interruptores_, ou pode chegar lá a partir do menu do Omarchy (`Super + Space`). Os interruptores relativos ao aspeto do ambiente de trabalho estão ao lado, em _Aspeto_.

A partir do terminal, os mesmos interruptores são `omarchy toggle <thing>`. Execute `omarchy toggle` por si só para ver o grupo inteiro.

| Interruptor | Atalho de teclado | Comando |
| ------ | ------ | ------- |
| Luz noturna | — | `omarchy toggle nightlight` |
| Silenciar notificações | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Manter acordado (sem bloqueio por inatividade) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Captura de falhas | — | `omarchy toggle crash-capture` |
| Proteção de ecrã | — | `omarchy toggle screensaver` |
| Sincronização de tema do [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Barra superior | `Super + Shift + Space` | `omarchy toggle bar` |
| Ambiente de trabalho em ecrã inteiro (sem barra, sem intervalos) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animações, desfocagem e sombras | — | `omarchy toggle animations` |
| Painel tátil | tecla `Touchpad Toggle` | `omarchy device touchpad` |
| Ecrã tátil | — | `omarchy device touchscreen` |
| Suspensão | — | `omarchy toggle suspend` |
| GPU híbrida | — | `omarchy device gpu hybrid` |

Os interruptores do painel tátil, do ecrã tátil e da GPU híbrida encontram-se em _Acionador > Hardware_ (`Super + Ctrl + H`) e não em Interruptores, uma vez que só aparecem quando realmente tem esse hardware. Um painel tátil ou um ecrã tátil que desative mantém-se desativado após um reinício.

_Aspeto_ contém a barra superior (em _Barra de Menu_) e as animações, além de algumas coisas que não são comandos `omarchy toggle`, mas que se comportam da mesma forma: a percentagem da bateria na barra superior, a disposição predefinida das áreas de trabalho e, em _Janelas_, os intervalos entre janelas (`Super + Shift + Backspace`) e a proporção quadrada de 1 janela (`Super + Ctrl + Backspace`).

Quando o ambiente de trabalho não tem GPU para desenhar e tem de desenhar com a CPU, como acontece em Macs cuja GPU ainda não é suportada, na maioria das máquinas virtuais, ou quando um controlador gráfico não consegue carregar, o Omarchy desativa as animações, a desfocagem e as sombras durante essa sessão e avisa-o uma vez com uma notificação. _Aspeto > Animações Ativadas_ repõe-nas, e o Omarchy também se lembra disso para sessões posteriores.

Para verificar um interruptor a partir de um script, utilize `omarchy toggle enabled`, que responde com o seu código de saída:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

A maioria dos interruptores é um ficheiro de sinalização em `~/.local/state/omarchy/toggles/`. Os sinalizadores têm nomes correspondentes ao estado desativado (`screensaver-off`, `suspend-off`, `bar-off`), pelo que a sua presença significa que a funcionalidade está desativada.

### Indicadores na barra superior

Quando um modo está ativo, aparece um pequeno glifo no meio da barra superior, junto ao relógio. Clique nele para voltar a desativar o modo. Consulte [indicadores](09-the-top-bar.md#indicators) para saber o que cada um significa e como mantê-los sempre visíveis.

### Luz noturna

A luz noturna aquece o ecrã para 4000K, e ativá-la novamente repõe os 6500K. Ative-a a partir do menu de interruptores (`Super + Ctrl + O`) ou com `omarchy toggle nightlight`. É controlada por um programa chamado hyprsunset, que o interruptor inicia por si se ainda não estiver em execução.

Por predefinição, o ecrã mantém-se intocado até pedir o aquecimento. Se preferir que mude de acordo com o relógio, abra _Configuração > Config > Hyprsunset_ e substitua o perfil por um perfil de horário:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Em seguida, inicie o hyprsunset ao iniciar sessão, adicionando `o.launch_on_start("hyprsunset")` a `~/.config/hypr/autostart.lua`. O par 4000K/6500K utilizado pelo interruptor é fixo, pelo que _Configuração > Config > Hyprsunset_ é também onde vai se quiser uma temperatura diferente.

### Não incomodar

`Super + Ctrl + Alt + ,` silencia as notificações, e o indicador do sino riscado fica na barra superior enquanto estiver ativo. Nada se perde: as notificações silenciadas ficam retidas, e `Super + Shift + Alt + ,` volta a colocar as últimas no ecrã. Consulte [silenciar notificações](12-notices.md#silencing-notifications) para saber o que continua a passar.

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

Ambos os números são segundos contados a partir do momento em que ficou inativo, e não um a partir do outro. Assim, com as predefinições, o ecrã de bloqueio assume o controlo aos cinco minutos, quer a proteção de ecrã tenha sido executada ou não. Guarde o ficheiro e a shell capta os novos tempos de imediato.

Se dispensar a proteção de ecrã antes do prazo de bloqueio, isso conta como atividade e o bloqueio pendente é cancelado. Não fica bloqueado só por espreitar a sua máquina.

Para deixar de bloquear por inatividade por completo, `Super + Ctrl + I` (ou `omarchy toggle idle`) ativa a opção de manter acordado, e o indicador da chávena de café aparece na barra superior. É esse que deve acionar antes de uma apresentação longa ou de uma compilação que quer acompanhar. Acione-o novamente para voltar ao normal. `omarchy toggle idle status` imprime o estado atual em JSON, caso precise dele a partir de um script.

Isto diz respeito ao bloqueio e à proteção de ecrã, não à energia. A suspensão e a hibernação têm a sua própria configuração em [suspensão do sistema](37-system-sleep.md).

### A proteção de ecrã

A proteção de ecrã do Omarchy é arte ASCII a passar por efeitos de texto aleatórios, uma instância por monitor. Qualquer tecla, clique, rolagem ou movimento do rato fecha-a.

Pode iniciá-la a pedido a partir de _Sistema > Proteção de Ecrã_ (`Super + Esc` abre o menu Sistema), o que a força a aparecer mesmo que tenha desativado a proteção de ecrã por inatividade. Por predefinição, não tem um atalho de teclado próprio.

`omarchy toggle screensaver` é o que desativa a de inatividade, caso prefira ir diretamente do trabalho para o bloqueio.

O logótipo que desenha pode ser alterado por si, em _Aspeto > Imagem de Marca > Proteção de Ecrã_. Carregue um png ou svg e o Omarchy converte-o em ASCII. Consulte [imagem de marca](42-branding.md).

Essa chama-se Terminal Effects, e é a predefinida, mas não é a única. Escolha _Medusa_ em _Aspeto > Proteção de Ecrã_ para medusas translúcidas a nadar em direção à luz, nas cores do seu tema. Escolher uma mostra-a de imediato.

_Instalar_ abaixo da lista adiciona uma a partir de um repositório git (`omarchy screensaver install <url>`), e _Atualizar_ e _Remover_ aparecem assim que tiver algumas suas. Ou peça ao seu agente para criar uma de raiz: peça torradeiras voadoras, um campo de estrelas, ou o que quer que recorde com carinho, e a skill omarchy-make-screensaver trata do resto. Uma proteção de ecrã feita por outra pessoa é código a ser executado na sua máquina, tal como um [plugin](46-shell-plugins.md), por isso instale apenas de pessoas em quem confia. Numa máquina sem GPU para desenhar, como a maioria das máquinas virtuais, o Omarchy mostra Terminal Effects, seja qual for a sua escolha.

### O ecrã de bloqueio

`Super + Ctrl + L` bloqueia a máquina. Isso executa o ecrã de bloqueio a partir da shell do Omarchy, apaga o ecrã, repõe a disposição do teclado para a primeira, para não estar a escrever a sua palavra-passe no alfabeto errado, e, se o tiver em execução, bloqueia o 1Password ao sair.

O ecrã de bloqueio aceita uma palavra-passe, e também aceita uma impressão digital assim que tiver configurado uma. Isso, e as outras formas de autenticação, são abordados em [autenticação de hardware](38-hardware-authentication.md).
