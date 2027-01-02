# A barra superior

A faixa ao longo do topo do ecrã é a barra superior. Mostra os espaços de trabalho, o relógio e o estado do som, da rede, da bateria e do resto, e cada ícone nela abre um painel onde alteras essas coisas. É a única parte do ambiente de trabalho que está sempre no ecrã, por isso vale a pena saber o que fazem todos aqueles glifos pequeninos.

A barra superior faz parte da shell do Omarchy, o programa único que também desenha o menu, as notificações, as janelas flutuantes de volume e brilho e o ecrã de bloqueio. É por isso que combina na perfeição com tudo o resto e que um painel abre instantaneamente em vez de iniciar uma nova aplicação.

## O que tem por predefinição

A barra superior tem três secções:

- **Esquerda:** o logótipo do Omarchy (que abre o menu do Omarchy) e os indicadores de espaços de trabalho.
- **Centro:** os [indicadores](#indicators) de estado, o relógio, o Elsewhen (um relógio mundial), a meteorologia e um distintivo de atualização do Omarchy.
- **Direita:** a área de notificação (ícones das aplicações em execução), o esquema de teclado, os agentes, o bluetooth, o áudio, a rede, o ecrã e a energia. Quando várias pessoas [partilham o computador](49-security.md#sharing-a-computer), há um ícone no fim para alternar entre elas.

![A parte esquerda da barra superior: o logótipo do Omarchy e os números dos espaços de trabalho](images/top-bar-left.webp)
![A parte central da barra superior: os indicadores de estado, o relógio, o relógio mundial e a meteorologia](images/top-bar-center.webp)

![A parte direita da barra superior: a área de notificação, depois os agentes, o bluetooth, o áudio, o ecrã, a rede e a energia](images/top-bar-right.webp)

Alguns deles só aparecem quando têm alguma coisa para dizer:

- O esquema de teclado só aparece se tiveres configurado mais do que um esquema ou método de introdução.
- O distintivo de atualização só aparece quando há uma atualização do Omarchy à espera.
- Um widget de câmara aparece à direita enquanto a tua webcam estiver a ser utilizada, com gama, contraste e saturação para a imagem dela.
- Um widget Shure MV7+ aparece à direita enquanto esse microfone estiver ligado.

## Os cliques

Quase todos os widgets fazem alguma coisa com o clique esquerdo, direito e do meio, e vários respondem à roda do rato. É esta a parte que escapa às pessoas: é nos botões direito e do meio que se esconde muita da coisa boa.

| Widget | Esquerdo | Direito | Meio / roda |
| --- | --- | --- | --- |
| Menu | Menu do Omarchy | Novo terminal | — |
| Espaços de trabalho | Dar foco a esse espaço de trabalho neste monitor | — | Roda: espaço de trabalho seguinte/anterior |
| Relógio | Janela flutuante do calendário | Percorrer ciclicamente o formato da etiqueta | Meio: seletor de fuso horário |
| Relógio mundial | Painel do relógio mundial | Atualizar | Meio: atualizar |
| Meteorologia | Janela flutuante da previsão | Meteorologia completa como notificação | Meio: atualizar |
| Áudio | Painel de áudio | Silenciar | Meio: painel · roda: volume |
| Microfone | Silenciar o microfone | — | Meio: painel de áudio · roda: volume de entrada |
| Rede | Painel de rede | — | — |
| Bluetooth | Painel de Bluetooth | Ligar/desligar o rádio | — |
| Ecrã | Painel de ecrã | — | Roda: brilho |
| Energia | Painel de energia | Mostrar/ocultar a percentagem da bateria | — |
| Multimédia | Reproduzir/pausar | Janela flutuante da capa | Meio: seguinte · roda: anterior/seguinte |
| Agentes | Painel de agentes | Iniciar o teu agente | Meio: atualizar a utilização |
| Área de notificação | Passar o rato por cima para revelar a gaveta | Clique direito no chevron para gerir | — |
| Atualização do Omarchy | Executar a atualização | — | — |

Nem tudo o que está nessa tabela está na tua barra superior de origem. O widget de multimédia (o que está a tocar agora, com a faixa e o artista a desfilar) e o widget de microfone estão ambos integrados, mas desligados por predefinição. Adiciona-os se os quiseres, como descrito em [reorganizar a barra](#rearranging-the-bar).

## Os painéis

Clicar num ícone na barra superior abre um painel, que é uma janela flutuante a sério, com controlos deslizantes, listas e navegação por teclado, e não uma simples dica. Cada um também tem uma tecla de atalho, por isso nunca tens de acertar num glifo de 16 píxeis:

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
| `Super + Ctrl + 1-9` | Alternar o painel número n na secção da direita |

O Bluetooth, o Áudio, o Ecrã e a Energia também estão no menu do Omarchy em _Configuração > Hardware_, e o Wi-Fi em _Configuração > Rede_, cada um enquanto o respetivo ícone estiver na barra.

Os painéis não são meros mostradores. É neles que fazes mesmo a coisa:

- **Áudio** tem um controlo deslizante para o volume principal, um seletor de dispositivo de saída e um misturador por aplicação, para poderes baixar o volume daquele separador do browser sem mexeres em tudo o resto.
- **Rede** procura redes Wi-Fi, mostra a intensidade do sinal, liga-se e permite-te escolher um fornecedor de DNS.
- **Bluetooth** lista os teus dispositivos com ligar/desligar e níveis de bateria. Emparelhar um dispositivo novo está explicado em [som e Bluetooth](#sound-and-bluetooth).
- **Energia** mostra a carga, a capacidade e a saúde da tua bateria, e quanta bateria a última suspensão gastou. Apresenta um gráfico das últimas 24 horas do nível da bateria e do tempo ligado à alimentação (passa o rato por cima de uma hora para veres o que ela gastou), juntamente com o tempo em que o ecrã esteve ligado. Também limita o carregamento para poupar a bateria (com um carregamento pontual até aos 100% para quando viajas) e alterna entre perfis de energia (lembra-se de uma escolha separada para bateria e para AC).
- **Ecrã** mostra um ecrã de cada vez, com o brilho, o tamanho do texto, a escala, a resolução e a taxa de atualização dele. Com mais do que um ecrã, um mapa por baixo mostra-os todos com os respetivos tamanhos relativos: arrasta um para ao lado de outro para os organizares, clica com o botão direito num para o rodares, ou alterna toda a configuração entre Estender e Espelhar. Vê [monitores](34-monitors.md) para saberes mais.
- **Relógio** abre uma grelha mensal com os números das semanas ISO e navegação mês a mês.
- **Relógio mundial** mantém uma linha por cidade, com a meteorologia dela e como lhe está a correr o dia. A pesquisa encontra vilas e cidades, bem como fusos horários, por isso Fort Lauderdale é Fort Lauderdale e não Nova Iorque. Se a linha no topo indicar a cidade errada, clica nela e diz onde estás. Escolhe um sítio noutro fuso horário e o relógio do sistema também se muda para lá, o que dá jeito quando viajas. Passa o rato por cima de uma cidade e clica no botão de pessoa para dizeres quem vive lá: nomes simples, ou identificadores do GitHub com `@` para trazeres também as caras deles.

Todos os painéis aceitam o teclado, bem como o rato: as setas movem, `Return` ativa, `Tab` passa para o painel vizinho e `Esc` fecha.

`Super + Ctrl + 1-9` conta os painéis da esquerda para a direita na secção da direita, saltando a área de notificação, já que esta não tem um painel próprio. Assim, o número corresponde ao ícone para o qual apontarias.

### Tailscale e Dropbox

Mais dois widgets aparecem na barra superior apenas quando instalas o serviço correspondente a partir de _Instalar > Serviço_, e ambos fazem mais do que mostrar o estado. Vê [aplicações e serviços comerciais](22-commercial-apps-services.md) para os serviços em si.

O painel **Tailscale** liga e desliga a tua tailnet (a rede privada que o Tailscale cria com as tuas máquinas), alterna entre contas e escolhe um nó de saída, uma máquina por onde o teu tráfego de internet sai (tanto as tuas próprias máquinas como as regiões da Mullvad aparecem nessa lista).

Também navega pelas tuas máquinas. Com uma selecionada, `s` envia-lhe ficheiros através do Taildrop, a transferência de ficheiros do Tailscale, que é a forma mais rápida de mover um ficheiro para o teu telemóvel ou para outro portátil. `c` copia o IP da máquina, `n` o nome dela e `d` o nome DNS completo dela. Também há um botão de envio em cada linha de máquina, se preferires clicar. A mesma coisa a partir do terminal é `omarchy tailscale send <machine> [file...]`. Vê [rede](36-networking.md) para saberes mais.

O painel **Dropbox** trata do início de sessão, mostra quanto armazenamento já utilizaste e lista os ficheiros sincronizados recentemente.

Remover qualquer um dos serviços volta a tirar o respetivo widget da barra superior.

## Som e Bluetooth

Dois painéis tratam de tudo o que diz respeito ao que ouves e ao que te ouve: o Áudio com `Super + Ctrl + A` e o Bluetooth com `Super + Ctrl + B`. Ambos também se abrem a partir dos respetivos ícones na barra superior.

### Ligar auscultadores, colunas, ratos e teclados Bluetooth

1. Coloca o dispositivo em modo de emparelhamento. Normalmente, isso é uma pressão longa no botão de alimentação ou de Bluetooth dele até uma luz começar a piscar.
2. Abre o painel de Bluetooth com `Super + Ctrl + B`. Ele faz uma procura assim que abre. Se o Bluetooth estiver desligado, liga-o primeiro no painel.
3. Encontra o dispositivo em _DISPONÍVEIS_ e carrega em _Emparelhar_.

É isso. O dispositivo sobe para _LIGADOS_, e a partir daí volta a ligar-se sozinho quando é ligado por perto. Enquanto está longe, fica no painel em _EMPARELHADOS_, onde podes _Ligar_ manualmente, _Desligar_ ou _Esquecer_ para começares de novo.

Se o som continuar a sair do portátil depois de os auscultadores se ligarem, escolhe-os como saída no painel de Áudio.

### Escolher por onde o som sai e por onde entra

O painel de Áudio tem três partes:

- _SAÍDA_ tem o volume e todos os sítios por onde o som pode sair: as colunas do portátil, auscultadores, um monitor por HDMI, uma coluna Bluetooth. Clica num para enviares tudo para lá, incluindo o que já está a tocar. Os AirPods com cancelamento de ruído também mostram aqui a bateria deles e três modos de audição: _Noiseless_ bloqueia o mundo exterior, _Adaptive_ adapta-se a ele e _Transparent_ deixa-o entrar.
- _ENTRADA_ faz o mesmo para os microfones.
- _FONTES_ lista cada aplicação que está a fazer som neste momento, com um volume próprio, para poderes baixar um separador do browser ou um jogo sem mexeres no resto. Só aparece enquanto alguma coisa estiver a tocar.

No teclado, as teclas de volume e de silêncio fazem o que seria de esperar, e `Alt` com o volume para cima ou para baixo avança em passos mais pequenos. `Shift + Mute` salta para a saída seguinte, que é a forma rápida de alternar entre as colunas e os auscultadores. A tecla de silêncio do microfone silencia o microfone.

### A partir do terminal

| Comando | O que faz |
| --- | --- |
| `omarchy bluetooth status` | Se o Bluetooth está ligado e o que está ligado |
| `omarchy bluetooth on`, `off`, `toggle` | O rádio Bluetooth, com a escolha memorizada entre reinícios |
| `omarchy bluetooth scan` | Procurar dispositivos por perto |
| `omarchy bluetooth pair "AirPods Pro"` | Emparelhar, confiar num dispositivo e ligar a ele, por nome ou endereço |
| `omarchy bluetooth connect`, `disconnect`, `forget` | O mesmo que os botões do painel |
| `omarchy audio output switch` | Saltar para a saída seguinte |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, ou `+1` e `-1` para passos mais pequenos |
| `omarchy audio input mute` | Silenciar ou reativar o microfone |

Se o som ou o Bluetooth deixarem de funcionar por completo, vê [resolução de problemas](50-troubleshooting.md).

## Indicadores

O pequeno grupo no centro é o widget de indicadores. São glifos de estado para os modos que ativaste: não incomodar, luz noturna, um [lembrete](13-reminders.md) em espera, uma gravação de ecrã ativa e manter acordado, além de avisos, a vermelho na maioria dos temas, enquanto o sudo sem palavra-passe ou o [início de sessão sem palavra-passe](49-security.md#passwordless-login) estiverem ligados. Acendem-se quando o modo está ativo e, caso contrário, ficam fora do caminho. Passa o rato mesmo ao lado deles, onde estariam os inativos, e esses aparecem esbatidos, para poderes clicar num para o ligares sem saberes a tecla de atalho dele. Clicar num ativo volta a desligá-lo. Há mais um que é só de estado: uma sessão remota acende-se a vermelho enquanto alguém estiver ligado a esta máquina através do gliff. Os modos em si estão explicados em [alternâncias](16-toggles-idle-screensaver.md).

Enquanto o [Omarchy Dictation](15-text-extraction-dictation.md) estiver à escuta, aparece um microfone na barra. Clica nele para parar a gravação e colar o texto.

Se preferires que estejam sempre visíveis, define `alwaysShow` como `true` na entrada `omarchy.indicators` em [o ficheiro de configuração](#the-config-file). E se só te interessarem alguns deles, lista os que queres em `items`: `["Dnd", "Reminder", "NightLight"]`. Podes ter mais do que um widget de indicadores, para que secções diferentes mostrem subconjuntos diferentes.

## Reorganizar a barra

Não tens de abrir um ficheiro de configuração para moveres coisas. Fazes isso com o rato:

- **Mover a barra.** Agarra um pedaço vazio da barra à volta do centro e arrasta-o em direção a outro bordo do ecrã, e a barra muda-se para lá. Esquerda, direita, topo ou fundo, tudo funciona, e todos os widgets se adaptam (as barras verticais recorrem a formas compactas, só com ícones). Um clique sem largar inicia o mesmo arrastamento.
- **Alterar o fundo dela.** Faz duplo clique com o botão esquerdo nesse mesmo espaço vazio para percorreres ciclicamente o fundo da barra, de transparente a vidrado e a opaco.
- **Mover um widget.** Arrasta qualquer widget para o reordenares ou para o atirares para outra secção. Os outros widgets afastam-se a deslizar para abrirem espaço onde ele vai ficar.

O meio da barra é uma caixa: o que estiver dentro dela fica centrado como um único grupo, e os widgets de cada lado dela ficam pendurados nas extremidades dela. Enquanto arrastas um widget, a caixa aparece como um contorno, ou como uma linha ao longo da barra quando está vazia, e podes largar dentro dela ou ao lado dela. Quando uma largada calha dentro da caixa, a caixa cresce para acolher o widget.

Um widget que queiras ter por perto, mas nem sempre à vista, pode ir para a gaveta da área de notificação: arrasta-o para cima da área de notificação e a gaveta abre-se para o receber. Fica lá depois dos ícones das aplicações, aparece sempre que a gaveta aparece e mantém a gaveta aberta enquanto o painel dele estiver aberto. Arrasta-o de volta para a barra para o repores.

Se preferires escolher a partir de um menu, _Aparência > Barra de Menus_ tem a posição, e _Fundo_ escolhe como a barra é desenhada: _Opaco_, _Vidrado_ (transparente, com o que está atrás desfocado) ou _Transparente_.

As mesmas coisas têm comandos, que é o que queres para uma configuração de [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Para adicionares ou removeres um widget por completo, usa os comandos de plugin. `omarchy plugin list` imprime todos os widgets que a shell conhece, com o respetivo id, e depois:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Uma barra de tarefas ou uma barra de menus

Há mais três widgets integrados e desligados por predefinição, para uma barra que funciona como a do computador de onde vieste. Aparecem numa barra ao longo do topo ou do fundo.

| Widget | O que é | Como ligar |
| --- | --- | --- |
| Lista de janelas | As janelas do espaço de trabalho por ícone e título. Clica numa para lhe dares foco, ou para minimizares aquela em que estás; o clique do meio fecha-a | `omarchy plugin enable omarchy.window-list` |
| Barra de menus | Menus para a aplicação em que estás e para as janelas dela, e um para o sistema quando o menu do Omarchy não está na barra | `omarchy plugin enable omarchy.menu-bar` |
| Título do ecrã | A versão do Omarchy e a memória livre | `omarchy plugin enable omarchy.screen-title` |

A lista de janelas e a barra de menus também trazem de volta as janelas minimizadas. Sem nenhuma das duas, uma dock que esteja desligada aparece enquanto uma janela estiver minimizada.

O menu do Omarchy pode ter uma palavra ao lado do logótipo, como Start:

```bash
omarchy bar set omarchy.menu label Start
```

O menu abre no meio do ecrã. Para que, em vez disso, abra encostado ao botão dele, como faz um menu de início:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Esconder a barra

`Super + Shift + Space` desliga a barra e volta a ligá-la. Os painéis e as teclas de atalho continuam a funcionar; só recuperas os píxeis. Também está no menu em _Aparência > Barra de Menus > Esconder_.

## O ficheiro de configuração

Tudo isto está guardado em `~/.config/omarchy/shell.json`, na chave `bar`. Aqui está uma versão reduzida:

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

Cada widget é uma entrada num dos cinco arrays de disposição, e as definições dele ficam inline nessa entrada. Não há um ficheiro de definições separado nem um subobjeto `config`. O `format`, o `formatAlt` (aquilo para que o clique direito alterna ciclicamente) e o `verticalFormat` do relógio vivem todos ali mesmo em `{ "id": "omarchy.clock" }`.

`center` é a caixa no meio da barra: tudo o que está dentro dela fica centrado no ecrã como um único grupo. `centerBegin` e `centerEnd` ficam pendurados de cada lado da caixa, e é assim que o relógio se mantém mesmo no centro, mesmo quando a meteorologia e o distintivo de atualização aparecem e desaparecem. Coloca mais do que um widget em `center` e eles ficam centrados juntos; deixa-o vazio e `centerBegin` e `centerEnd` encontram-se no meio da barra.

Há uma regra que vale a pena interiorizar: **quando tiveres o teu próprio `shell.json`, é esse que conta**. Até personalizares alguma coisa, a shell lê o ficheiro predefinido do Omarchy. No momento em que arrastas um widget, executas `omarchy bar` ou editas o ficheiro tu mesmo, ele passa a ser teu. O Omarchy não funde as predefinições dele com o teu ficheiro, por isso os novos widgets predefinidos em futuras versões do Omarchy não vão aparecer automaticamente na tua barra. `omarchy bar defaults` repõe a disposição de origem sempre que quiseres começar com uma folha em branco.

O mesmo ficheiro também guarda os teus tempos de inatividade ao nível superior, fora da chave `bar`. Vê [inatividade](16-toggles-idle-screensaver.md#idle).
