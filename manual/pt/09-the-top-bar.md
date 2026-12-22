# A Barra Superior

A faixa ao longo do topo do teu ecrã é a barra superior. Mostra os teus espaços de trabalho, o relógio e o estado do som, da rede, da bateria e do resto, e cada ícone nela abre um painel onde alteras essas coisas. É a única parte do ambiente de trabalho que está sempre no ecrã, por isso vale a pena saber o que fazem todos aqueles glifos pequeninos.

A barra superior faz parte da shell do Omarchy, o programa único que também desenha o menu, as notificações, os popups de volume e de brilho e o ecrã de bloqueio. É por isso que combina na perfeição com tudo o resto e que um painel abre instantaneamente em vez de iniciar uma nova app.

## O que tem por predefinição

A barra superior tem três secções:

- **Esquerda:** o logótipo do Omarchy (que abre o menu do Omarchy) e os indicadores dos espaços de trabalho.
- **Centro:** os [indicadores](#indicators) de estado, o relógio, o Elsewhen (um relógio mundial), a meteorologia e um emblema de atualização do Omarchy.
- **Direita:** o tabuleiro do sistema (ícones das apps em execução), a disposição do teclado, os agentes, o Bluetooth, o áudio, a rede, o ecrã e a energia.

![A esquerda da barra superior: o logótipo do Omarchy e os números dos espaços de trabalho](images/top-bar-left.webp)
![O centro da barra superior: os indicadores de estado, o relógio, o relógio mundial e a meteorologia](images/top-bar-center.webp)

![A direita da barra superior: o tabuleiro, depois os agentes, o Bluetooth, o áudio, o ecrã, a rede e a energia](images/top-bar-right.webp)

Alguns deles só aparecem quando têm alguma coisa a dizer:

- A disposição do teclado só aparece se tiveres configurado mais do que uma disposição ou método de introdução.
- O emblema de atualização só aparece quando há uma atualização do Omarchy à espera.
- Um widget de câmara aparece à direita enquanto a tua webcam estiver em uso, com gama, contraste e saturação para a imagem dela.
- Um widget Shure MV7+ aparece à direita enquanto esse microfone estiver ligado.

## Clicar por aí

Quase todos os widgets fazem alguma coisa com o clique esquerdo, direito e do meio, e vários respondem ao scroll. É aqui que muita gente falha: é nos botões direito e do meio que se esconde muita da parte boa.

| Widget | Esquerdo | Direito | Meio / scroll |
| --- | --- | --- | --- |
| Menu | Menu do Omarchy | Novo terminal | — |
| Espaços de trabalho | Focar esse espaço de trabalho neste monitor | — | Scroll: espaço de trabalho seguinte/anterior |
| Relógio | Popup do calendário | Percorrer o formato da etiqueta | Meio: seletor de fuso horário |
| Relógio mundial | Painel do relógio mundial | Atualizar | Meio: atualizar |
| Meteorologia | Popup da previsão | Meteorologia completa como notificação | Meio: atualizar |
| Áudio | Painel de áudio | Silenciar | Meio: painel · scroll: volume |
| Microfone | Silenciar o microfone | — | Meio: painel de áudio · scroll: volume de entrada |
| Rede | Painel de rede | — | — |
| Bluetooth | Painel Bluetooth | Ligar/desligar o rádio | — |
| Ecrã | Painel de ecrã | — | Scroll: brilho |
| Energia | Painel de energia | Mostrar/ocultar a percentagem da bateria | — |
| Multimédia | Reproduzir/pausar | Popup da capa | Meio: seguinte · scroll: anterior/seguinte |
| Agentes | Painel de agentes | Iniciar o teu agente | Meio: atualizar a utilização |
| Tabuleiro | Passar o rato por cima para revelar a gaveta | Clique direito no chevron para o gerir | — |
| Atualização do Omarchy | Executar a atualização | — | — |

Nem tudo o que está nessa tabela está na tua barra superior de origem. O widget de multimédia (o que está a tocar agora, com a faixa e o artista em scroll) e o widget de microfone estão ambos integrados, mas desligados por predefinição. Adiciona-os se os quiseres, como descrito em [reorganizar a barra](#rearranging-the-bar).

## Os painéis

Clicar num ícone na barra superior abre um painel, que é um popup a sério com controlos deslizantes, listas e navegação por teclado, e não uma simples dica. Cada um também tem uma tecla de atalho, por isso nunca tens de apontar para um glifo de 16 píxeis:

| Tecla de atalho | Painel |
| --- | --- |
| `Super + Ctrl + A` | Áudio |
| `Super + Ctrl + N` | Rede |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Ecrã |
| `Super + Ctrl + P` | Energia |
| `Super + Ctrl + Alt + D` | Calendário |
| `Super + Ctrl + Alt + E` | Relógio mundial |
| `Super + Ctrl + X` | Agentes |
| `Super + Ctrl + 1-9` | Mostrar/ocultar o enésimo painel na secção da direita |

Os painéis não são só para leitura. É neles que fazes mesmo a coisa:

- **Áudio** tem um controlo deslizante de volume principal, um seletor de dispositivo de saída e um misturador por app, por isso consegues baixar só aquele separador do browser sem mexer em tudo o resto.
- **Rede** procura redes Wi-Fi, mostra a intensidade do sinal, estabelece a ligação e deixa-te escolher um fornecedor de DNS.
- **Bluetooth** lista os teus dispositivos com ligar/desligar e níveis de bateria. Emparelhar um novo está explicado em [som e Bluetooth](#sound-and-bluetooth).
- **Energia** mostra a carga, a capacidade e a saúde da tua bateria, e quanta bateria a última suspensão consumiu. Apresenta um gráfico das últimas 24 horas de nível da bateria e de tempo ligado à corrente (passa o rato sobre uma hora para veres o que ela consumiu), juntamente com o teu tempo de ecrã ligado. Também limita o carregamento para poupar a bateria (com um carregamento único até aos 100% para quando viajas) e muda perfis de energia (memoriza uma escolha separada para bateria e para AC).
- **Ecrã** mostra um ecrã de cada vez, com o brilho, o tamanho do texto, a escala, a resolução e a taxa de atualização dele. Com mais do que um ecrã, um mapa por baixo mostra-os todos com os tamanhos relativos deles: arrasta um para ao lado de outro para os organizares, clica com o botão direito num para o rodares, ou muda toda a configuração entre Extend e Mirror. Vê [monitores](34-monitors.md) para saberes mais.
- **Relógio** abre uma grelha mensal com números de semana ISO e navegação entre meses.
- **Relógio mundial** mantém uma linha por cidade, com a meteorologia dela e o ponto em que vai o dia dela. A pesquisa encontra localidades, e não apenas fusos horários, por isso Fort Lauderdale é Fort Lauderdale e não New York. Se a linha no topo indicar a cidade errada, clica nela e diz onde estás. Escolhe um sítio noutro fuso horário e o relógio do sistema também se muda para lá, o que dá jeito quando viajas. Passa o rato sobre uma cidade e clica no botão da pessoa para dizeres quem vive lá: nomes simples, ou identificadores `@` do GitHub para trazeres as caras deles também.

Todos os painéis também aceitam o teclado, além do rato: as setas movem, `Return` ativa, `Tab` passa para o painel vizinho e `Esc` fecha.

`Super + Ctrl + 1-9` conta os painéis da esquerda para a direita na secção da direita, e salta o tabuleiro, porque ele não tem um painel próprio. Por isso, o número corresponde ao ícone para o qual apontarias.

### Tailscale e Dropbox

Mais dois widgets aparecem na barra superior só depois de instalares o serviço correspondente em _Install > Service_, e ambos fazem mais do que indicar o estado. Vê [apps e serviços comerciais](22-commercial-apps-services.md) para os serviços em si.

O painel **Tailscale** liga e desliga a tua tailnet (a rede privada que o Tailscale cria a partir das tuas máquinas), muda de conta e escolhe um nó de saída, uma máquina por onde o teu tráfego de internet sai (as tuas próprias máquinas e as regiões Mullvad aparecem nessa lista).

Também te deixa navegar pelas tuas máquinas. Com uma selecionada, `s` envia ficheiros para ela através do Taildrop, a transferência de ficheiros do Tailscale, que é a forma mais rápida de moveres um ficheiro para o teu telemóvel ou para outro portátil. `c` copia o IP da máquina, `n` o nome dela e `d` o nome DNS completo dela. Também há um botão de envio em cada linha de máquina, se preferires clicar. A mesma coisa a partir do terminal é `omarchy tailscale send <machine> [file...]`. Vê [rede](36-networking.md) para saberes mais.

O painel **Dropbox** trata do início de sessão, mostra quanto armazenamento já usaste e lista os ficheiros com sincronização recente.

Remover qualquer um dos serviços tira outra vez o widget dele da barra superior.

## Som e Bluetooth

Dois painéis tratam de tudo o que tem a ver com o que ouves e com o que te ouve: Áudio em `Super + Ctrl + A` e Bluetooth em `Super + Ctrl + B`. Ambos também abrem a partir dos ícones deles na barra superior.

### Ligar auscultadores, colunas, ratos e teclados Bluetooth

1. Põe o dispositivo em modo de emparelhamento. Normalmente, é uma pressão longa no botão de ligar/desligar ou no botão Bluetooth dele, até uma luz começar a piscar.
2. Abre o painel Bluetooth com `Super + Ctrl + B`. Ele faz uma procura assim que abre. Se o Bluetooth estiver desligado, liga-o primeiro no painel.
3. Encontra o dispositivo em _AVAILABLE_ e carrega em _Pair_.

E é isso. O dispositivo sobe para _CONNECTED_ e, a partir daí, volta a ligar-se sozinho quando estiver ligado perto de ti. Fica no painel em _PAIRED_ enquanto estiver longe, onde podes carregar em _Connect_ à mão, em _Disconnect_ ou em _Forget_ para começar de novo.

Se o som continuar a sair do portátil depois de ligares os auscultadores, escolhe-os como saída no painel de Áudio.

### Escolher de onde sai e por onde entra o som

O painel de Áudio tem três partes:

- _OUTPUT_ tem o volume e todos os sítios para onde o som pode ir: as colunas do portátil, os auscultadores, um monitor por HDMI, uma coluna Bluetooth. Clica num para enviares tudo para lá, mesmo o que já estiver a tocar.
- _INPUT_ faz o mesmo para os microfones.
- _SOURCES_ lista cada app a fazer som neste momento, com um volume próprio, por isso consegues baixar um separador do browser ou um jogo sem mexer no resto. Só aparece enquanto houver alguma coisa a tocar.

No teclado, as teclas de volume e de silenciar fazem o que esperas, e `Alt` com volume para cima ou para baixo anda em passos mais finos. `Shift + Mute` salta para a saída seguinte, que é a forma rápida de alternar entre as colunas e os auscultadores. A tecla de silenciar o microfone silencia o microfone.

### A partir do terminal

| Comando | O que faz |
| --- | --- |
| `omarchy bluetooth status` | Se o Bluetooth está ligado e o que está ligado |
| `omarchy bluetooth on`, `off`, `toggle` | O rádio Bluetooth, com a escolha memorizada entre reinícios |
| `omarchy bluetooth scan` | Procurar dispositivos por perto |
| `omarchy bluetooth pair "AirPods Pro"` | Emparelhar, confiar e ligar um dispositivo, pelo nome ou pelo endereço |
| `omarchy bluetooth connect`, `disconnect`, `forget` | O mesmo que os botões do painel |
| `omarchy audio output switch` | Saltar para a saída seguinte |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, ou `+1` e `-1` para passos finos |
| `omarchy audio input mute` | Silenciar ou repor o som do microfone |

Se o som ou o Bluetooth pararem de funcionar de todo, vê [resolução de problemas](50-troubleshooting.md).

## Indicadores

O pequeno grupo no centro é o widget de indicadores. São glifos de estado para modos que ligaste: não incomodar, luz noturna, um [lembrete](13-reminders.md) na fila, uma gravação de ecrã ativa e manter acordado, além de avisos a vermelho enquanto o sudo sem palavra-passe ou o [início de sessão sem palavra-passe](49-security.md#passwordless-login) estiverem ligados. Eles acendem quando o modo está ativo e, no resto do tempo, ficam fora do caminho. Passa o rato mesmo ao lado deles, onde ficariam os inativos, e esses aparecem esbatidos, para poderes clicar num para o ligar sem saberes a tecla de atalho dele. Clicar num ativo volta a desligá-lo. Há mais um, só de estado: uma sessão remota acende a vermelho enquanto alguém estiver ligado a esta máquina através do gliff. Os modos em si estão explicados em [interruptores](16-toggles-idle-screensaver.md).

Se preferires que eles estejam sempre visíveis, define `alwaysShow` como `true` na entrada `omarchy.indicators` no [ficheiro de configuração](#the-config-file). E se só te interessarem alguns deles, lista os que queres em `items`: `["Dnd", "Reminder", "NightLight"]`. Podes ter mais do que um widget de indicadores, por isso secções diferentes podem mostrar subconjuntos diferentes.

## Reorganizar a barra

Não tens de abrir um ficheiro de configuração para moveres as coisas. Fazes isso com o rato:

- **Mover a barra.** Agarra um pedaço vazio da barra à volta do centro e arrasta-o na direção de outra margem do ecrã, e a barra muda-se para lá. Esquerda, direita, topo ou fundo, tudo funciona, e todos os widgets se adaptam (as barras verticais recorrem a formas compactas, só com ícones). Um clique sem largar inicia o mesmo arrasto.
- **Mudar o fundo dela.** Faz duplo clique com o botão esquerdo nesse mesmo espaço vazio para percorreres o fundo da barra de transparente para vítreo e para opaco.
- **Mover um widget.** Arrasta qualquer widget para o reordenares ou para o atirares para outra secção. Os outros widgets afastam-se para abrir espaço no sítio onde ele vai ficar.

O meio da barra é uma caixa: tudo o que estiver nela fica centrado como um único grupo, e os widgets de cada lado dela ficam presos às margens dela. Enquanto arrastas um widget, a caixa aparece como um contorno, ou como uma linha a atravessar a barra quando está vazia, e podes largar dentro dela ou ao lado dela. Quando uma largada ficaria dentro da caixa, a caixa cresce para acolher o widget.

Um widget que queres por perto, mas nem sempre à vista, pode ir para a gaveta do tabuleiro: arrasta-o para cima do tabuleiro, e a gaveta abre-se para o receber. Ele fica lá, depois dos ícones das apps, aparece sempre que a gaveta aparecer e mantém a gaveta dele aberta enquanto o painel dele estiver aberto. Arrasta-o outra vez para fora, para a barra, para o repores.

Se preferires escolher a partir de um menu, _Appearance > Menu Bar_ tem a posição, e _Bar Background_ escolhe como a barra é desenhada: _Opaque Bar_, _Glassy Bar_ (transparente, com o que está atrás dela desfocado) ou _Clear Bar_.

As mesmas coisas têm comandos, que é o que tu queres para uma configuração com [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Para adicionares ou removeres um widget por completo, usa os comandos de plugin. `omarchy plugin list` imprime todos os widgets que a shell conhece, com o id deles, e depois:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Ocultar a barra

`Super + Shift + Space` mostra e oculta a barra. Os painéis e as teclas de atalho continuam a funcionar; só recuperas os píxeis. Também está no menu em _Appearance > Menu Bar > Hide Bar_.

## O ficheiro de configuração

Tudo isto fica guardado em `~/.config/omarchy/shell.json`, na chave `bar`. Aqui está uma versão resumida:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Cada widget é uma entrada num dos cinco arrays de disposição, e as definições dele ficam na própria entrada. Não há um ficheiro de definições separado nem um subobjeto `config`. O `format`, o `formatAlt` (aquilo para que o clique direito percorre) e o `verticalFormat` do relógio vivem todos mesmo ali, em `{ "id": "omarchy.clock" }`.

`center` é a caixa no meio da barra: tudo o que estiver nela fica centrado no ecrã como um único grupo. `centerBegin` e `centerEnd` ficam presos a cada lado da caixa, e é assim que o relógio fica mesmo ao centro, mesmo com a meteorologia e o emblema de atualização a ir e vir. Põe mais do que um widget em `center` e eles ficam centrados juntos; deixa-o vazio e `centerBegin` e `centerEnd` encontram-se no meio da barra.

Uma regra que vale a pena interiorizar: **a partir do momento em que tens o teu próprio `shell.json`, é ele que conta**. Até personalizares alguma coisa, a shell lê o ficheiro predefinido do Omarchy. No instante em que arrastas um widget, executas `omarchy bar` ou editas o ficheiro tu mesmo, ele passa a ser teu. O Omarchy não funde as predefinições dele no teu ficheiro, por isso os novos widgets predefinidos em futuras versões do Omarchy não vão aparecer na tua barra de forma automática. `omarchy bar defaults` repõe a disposição de origem sempre que quiseres começar do zero.

O mesmo ficheiro também guarda os teus tempos de inatividade ao nível superior, fora da chave `bar`. Vê [inatividade](16-toggles-idle-screensaver.md#idle).
