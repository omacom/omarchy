# A Barra Superior

A faixa ao longo do topo do ecrã é a barra superior. Mostra os espaços de trabalho, o relógio e o estado do som, da rede, da bateria e do resto, e cada ícone nela abre um painel onde altera essas coisas. É a única parte do ambiente de trabalho que está sempre no ecrã, por isso vale a pena saber o que fazem todos aqueles pequenos glifos.

A barra superior faz parte da shell do Omarchy, o programa único que também desenha o menu, as notificações, os popups de volume e brilho e o ecrã de bloqueio. É por isso que combina na perfeição com tudo o resto e que um painel abre instantaneamente em vez de iniciar uma nova aplicação.

## O que tem por predefinição

A barra superior tem três secções:

- **Esquerda:** o logótipo do Omarchy (que abre o menu do Omarchy) e os indicadores de espaço de trabalho.
- **Centro:** os [indicadores](#indicators) de estado, o relógio, o Elsewhen (um relógio mundial), o tempo e um distintivo de atualização do Omarchy.
- **Direita:** a bandeja do sistema (ícones das aplicações em execução), a disposição do teclado, os agentes, o bluetooth, o áudio, a rede, o ecrã e a energia.

![A esquerda da barra superior: o logótipo do Omarchy e os números dos espaços de trabalho](images/top-bar-left.webp)
![O centro da barra superior: os indicadores de estado, o relógio, o relógio mundial e o tempo](images/top-bar-center.webp)

![A direita da barra superior: a bandeja, depois os agentes, o bluetooth, o áudio, o ecrã, a rede e a energia](images/top-bar-right.webp)

Alguns deles só aparecem quando têm alguma coisa a dizer:

- A disposição do teclado aparece apenas se tiver configurado mais do que uma disposição ou método de entrada.
- O distintivo de atualização aparece apenas quando há uma atualização do Omarchy à espera.
- Um widget de câmara aparece à direita enquanto a webcam está a ser utilizada, com gama, contraste e saturação para a imagem da mesma.
- Um widget Shure MV7+ aparece à direita enquanto esse microfone estiver ligado.

## Clicar por aí

Quase todos os widgets fazem alguma coisa com o clique esquerdo, direito e do meio, e vários respondem à deslocação. É esta a parte que escapa às pessoas: é nos botões direito e do meio que se esconde muita da parte boa.

| Widget | Esquerdo | Direito | Meio / deslocação |
| --- | --- | --- | --- |
| Menu | Menu do Omarchy | Novo terminal | — |
| Espaços de trabalho | Colocar o foco nesse espaço de trabalho neste monitor | — | Deslocação: espaço de trabalho seguinte/anterior |
| Relógio | Popup do calendário | Percorrer os formatos da etiqueta | Meio: seletor de fuso horário |
| Relógio mundial | Painel do relógio mundial | Atualizar | Meio: atualizar |
| Tempo | Popup da previsão | Tempo completo como notificação | Meio: atualizar |
| Áudio | Painel de áudio | Silenciar | Meio: painel · deslocação: volume |
| Microfone | Silenciar o microfone | — | Meio: painel de áudio · deslocação: volume de entrada |
| Rede | Painel de rede | — | — |
| Bluetooth | Painel Bluetooth | Ligar/desligar o rádio | — |
| Ecrã | Painel de ecrã | — | Deslocação: brilho |
| Energia | Painel de energia | Mostrar/ocultar a percentagem da bateria | — |
| Multimédia | Reproduzir/pausa | Popup da capa | Meio: seguinte · deslocação: anterior/seguinte |
| Agentes | Painel de agentes | Iniciar o seu agente | Meio: atualizar a utilização |
| Bandeja | Passar o rato por cima para revelar a gaveta | Clique direito na divisa para gerir | — |
| Atualização do Omarchy | Executar a atualização | — | — |

Nem tudo o que está nessa tabela está na sua barra superior de origem. O widget de multimédia (o que está a tocar agora, com a faixa e o artista em deslocação) e o widget de microfone estão ambos integrados, mas desligados por predefinição. Adicione-os se os quiser, como descrito em [reorganizar a barra](#rearranging-the-bar).

## Os painéis

Clicar num ícone na barra superior abre um painel, que é um popup a sério com controlos deslizantes, listas e navegação por teclado, e não uma simples dica. Cada um também tem uma tecla de atalho, para nunca ter de apontar a um glifo de 16 píxeis:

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
| `Super + Ctrl + 1-9` | Alternar o enésimo painel na secção da direita |

O Bluetooth, o Áudio, o Ecrã e a Energia também estão no menu do Omarchy em _Setup > Hardware_, e o Wi-Fi em _Setup > Network_, cada um enquanto o respetivo ícone estiver na barra.

Os painéis não são meros mostradores. É neles que faz realmente a coisa:

- **Áudio** tem um controlo deslizante para o volume principal, um seletor de dispositivo de saída e um misturador por aplicação, para poder baixar só aquele separador do navegador sem mexer em tudo o resto.
- **Rede** procura redes Wi-Fi, mostra a intensidade do sinal, estabelece a ligação e permite-lhe escolher um fornecedor de DNS.
- **Bluetooth** lista os seus dispositivos com ligar/desligar e níveis de bateria. Emparelhar um novo está explicado em [som e Bluetooth](#sound-and-bluetooth).
- **Energia** mostra a carga, a capacidade e a saúde da bateria, e quanta bateria a última suspensão gastou. Traça um gráfico das últimas 24 horas do nível da bateria e do tempo ligado à corrente (passe o rato por cima de uma hora para ver o que gastou) juntamente com o tempo de ecrã ligado. Também limita o carregamento para poupar a bateria (com um carregamento pontual até 100% para quando viaja) e muda os perfis de energia (guarda uma escolha separada para bateria e para AC).
- **Ecrã** mostra um ecrã de cada vez, com o respetivo brilho, tamanho do texto, escala, resolução e taxa de atualização. Com mais do que um ecrã, um mapa em baixo mostra-os todos nos seus tamanhos relativos: arraste um para junto de outro para os organizar, clique com o botão direito num para o rodar, ou mude toda a configuração entre Extend e Mirror. Consulte [monitores](34-monitors.md) para mais informações.
- **Relógio** abre uma grelha mensal com números de semana ISO e navegação por meses.
- **Relógio mundial** mantém uma linha por cidade, com o tempo respetivo e a forma como o dia está a correr por lá. A pesquisa encontra localidades, bem como fusos horários, por isso Fort Lauderdale é Fort Lauderdale e não New York. Se a linha no topo indicar a cidade errada, clique nela e diga onde está. Escolha um local noutro fuso horário e o relógio do sistema também se muda para lá, o que é útil quando viaja. Passe o rato por cima de uma cidade e clique no botão de pessoa para dizer quem vive lá: nomes simples, ou identificadores do GitHub com `@` para trazer também os rostos dessas pessoas.

Todos os painéis aceitam o teclado, bem como o rato: as setas movem, `Return` ativa, `Tab` passa para o painel vizinho e `Esc` fecha.

`Super + Ctrl + 1-9` conta os painéis da esquerda para a direita na secção da direita, saltando a bandeja, uma vez que esta não tem um painel próprio. Assim, o número corresponde ao ícone para o qual apontaria.

### Tailscale e Dropbox

Mais dois widgets aparecem na barra superior apenas depois de instalar o serviço correspondente em _Install > Service_, e ambos fazem mais do que indicar o estado. Consulte [aplicações e serviços comerciais](22-commercial-apps-services.md) para os serviços em si.

O painel **Tailscale** liga e desliga a sua tailnet (a rede privada que o Tailscale cria a partir das suas máquinas), muda entre contas e escolhe um nó de saída, uma máquina por onde o seu tráfego de internet sai (tanto as suas próprias máquinas como as regiões Mullvad aparecem nessa lista).

Também permite percorrer as suas máquinas. Com uma selecionada, `s` envia-lhe ficheiros através do Taildrop, a transferência de ficheiros do Tailscale, que é a forma mais rápida de mover um ficheiro para o seu telemóvel ou para outro portátil. `c` copia o IP da máquina, `n` copia o nome e `d` copia o nome DNS completo. Há também um botão de envio em cada linha de máquina, se preferir clicar. O mesmo a partir do terminal é `omarchy tailscale send <machine> [file...]`. Consulte [redes](36-networking.md) para mais informações.

O painel **Dropbox** trata do início de sessão, mostra quanto armazenamento já utilizou e lista os ficheiros sincronizados recentemente.

Remover qualquer um dos serviços volta a tirar o respetivo widget da barra superior.

## Som e Bluetooth

Dois painéis cobrem tudo sobre o que ouve e o que o ouve a si: o Áudio com `Super + Ctrl + A` e o Bluetooth com `Super + Ctrl + B`. Ambos também se abrem a partir dos respetivos ícones na barra superior.

### Ligar auscultadores, colunas, ratos e teclados Bluetooth

1. Coloque o dispositivo em modo de emparelhamento. Normalmente, isso é uma pressão longa no botão de alimentação ou de Bluetooth até uma luz piscar.
2. Abra o painel Bluetooth com `Super + Ctrl + B`. Ele faz uma procura assim que abre. Se o Bluetooth estiver desligado, ligue-o primeiro no painel.
3. Encontre o dispositivo em _AVAILABLE_ e carregue em _Pair_.

É isso. O dispositivo sobe para _CONNECTED_ e, a partir daí, volta a ligar-se sozinho quando é ligado por perto. Enquanto está longe, permanece no painel em _PAIRED_, onde pode _Connect_ manualmente, _Disconnect_ ou _Forget_ para começar de novo.

Se o som continuar a sair do portátil depois de os auscultadores se ligarem, escolha-os como saída no painel de Áudio.

### Escolher por onde o som sai e entra

O painel de Áudio tem três partes:

- _OUTPUT_ tem o volume e todos os destinos para onde o som pode ir: colunas do portátil, auscultadores, um monitor por HDMI ou uma coluna Bluetooth. Clique num para enviar tudo para lá, incluindo o que já está a tocar. Os AirPods com cancelamento de ruído também mostram aqui a bateria e três modos de audição: _Noiseless_ bloqueia o mundo, _Adaptive_ ajusta-se a ele e _Transparent_ deixa-o entrar.
- _INPUT_ faz o mesmo para os microfones.
- _SOURCES_ lista cada aplicação que está a produzir som neste momento, com um volume próprio, para poder baixar um separador do navegador ou um jogo sem mexer no resto. Só aparece enquanto algo estiver a tocar.

No teclado, as teclas de volume e de silêncio fazem o que seria de esperar, e `Alt` com volume para cima ou para baixo avança em passos mais finos. `Shift + Mute` salta para a saída seguinte, que é a forma rápida de alternar entre colunas e auscultadores. A tecla de silenciar o microfone silencia o microfone.

### A partir do terminal

| Comando | O que faz |
| --- | --- |
| `omarchy bluetooth status` | Se o Bluetooth está ligado e o que está ligado |
| `omarchy bluetooth on`, `off`, `toggle` | O rádio Bluetooth, guardado entre reinicializações |
| `omarchy bluetooth scan` | Procurar dispositivos próximos |
| `omarchy bluetooth pair "AirPods Pro"` | Emparelhar, confiar e ligar um dispositivo, por nome ou endereço |
| `omarchy bluetooth connect`, `disconnect`, `forget` | O mesmo que os botões do painel |
| `omarchy audio output switch` | Saltar para a saída seguinte |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, ou `+1` e `-1` para passos finos |
| `omarchy audio input mute` | Silenciar ou deixar de silenciar o microfone |

Se o som ou o Bluetooth deixarem de funcionar por completo, consulte [resolução de problemas](50-troubleshooting.md).

## Indicadores

O pequeno conjunto no centro é o widget de indicadores. São glifos de estado para modos que ativou: não incomodar, luz noturna, um [lembrete](13-reminders.md) em fila, uma gravação de ecrã ativa e manter acordado, além de avisos vermelhos enquanto o sudo sem palavra-passe ou o [início de sessão sem palavra-passe](49-security.md#passwordless-login) estiverem ativos. Acendem quando o modo está ativo e, caso contrário, mantêm-se discretos. Passe o rato mesmo ao lado deles, onde ficariam os inativos, e esses surgem esbatidos, para poder clicar num e ativá-lo sem saber a tecla de atalho. Clicar num ativo volta a desligá-lo. Há mais um que é apenas de estado: uma sessão remota acende a vermelho enquanto alguém estiver ligado a esta máquina através do gliff. Os modos em si estão explicados em [alternâncias](16-toggles-idle-screensaver.md).

Se preferir que estejam sempre visíveis, defina `alwaysShow` como `true` na entrada `omarchy.indicators` em [o ficheiro de configuração](#the-config-file). E se só lhe interessarem alguns deles, liste os que quer em `items`: `["Dnd", "Reminder", "NightLight"]`. Pode ter mais do que um widget de indicadores, para que secções diferentes mostrem subconjuntos diferentes.

## Reorganizar a barra

Não tem de abrir um ficheiro de configuração para mover coisas. Faz isso com o rato:

- **Mover a barra.** Agarre um pedaço vazio da barra à volta do centro e arraste-o para outra extremidade do ecrã, e a barra muda-se para lá. Esquerda, direita, topo ou fundo, tudo funciona, e cada widget adapta-se (as barras verticais recorrem a formas compactas só com ícones). Um clique sem largar inicia o mesmo arrasto.
- **Alterar o fundo.** Faça duplo clique com o botão esquerdo nesse mesmo espaço vazio para percorrer o fundo da barra de transparente para vidrado para opaco.
- **Mover um widget.** Arraste qualquer widget para o reordenar ou para o atirar para outra secção. Os outros widgets afastam-se para abrir espaço onde ele vai ficar.

O meio da barra é uma caixa: o que estiver nela fica centrado como um grupo, e os widgets de cada lado ficam encostados às suas extremidades. Enquanto arrasta um widget, a caixa aparece como um contorno, ou como uma linha ao longo da barra quando está vazia, e pode largar dentro dela ou ao lado dela. Quando uma largada calharia na caixa, a caixa cresce para acolher o widget.

Um widget que quer ter à mão, mas nem sempre à vista, pode ir para a gaveta da bandeja: arraste-o para a bandeja e a gaveta abre-se para o receber. Fica lá depois dos ícones das aplicações, aparece sempre que a gaveta aparece e mantém a sua gaveta aberta enquanto o seu painel estiver aberto. Arraste-o de volta para a barra para o repor.

Se preferir escolher a partir de um menu, _Appearance > Menu Bar_ tem a posição, e _Background_ escolhe a forma como a barra é desenhada: _Opaque_, _Glassy_ (transparente, com o que está por trás desfocado) ou _Clear_.

As mesmas coisas têm comandos, que é o que quer para uma configuração de [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Para adicionar ou remover um widget por completo, utilize os comandos de plugin. `omarchy plugin list` imprime todos os widgets que a shell conhece, com o respetivo id, e depois:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Uma barra de tarefas ou uma barra de menus

Há mais três widgets integrados e desligados por predefinição, para uma barra que funciona como a do computador de onde veio. Aparecem numa barra ao longo do topo ou do fundo.

| Widget | O que é | Como ativar |
| --- | --- | --- |
| Lista de janelas | As janelas do espaço de trabalho por ícone e título. Clique numa para lhe dar o foco, ou para minimizar aquela em que está; o clique do meio fecha-a | `omarchy plugin enable omarchy.window-list` |
| Barra de menus | Menus para a aplicação em que está e para as suas janelas, e um para o sistema quando o menu do Omarchy não está na barra | `omarchy plugin enable omarchy.menu-bar` |
| Título do ecrã | A versão do Omarchy e a memória livre | `omarchy plugin enable omarchy.screen-title` |

A lista de janelas e a barra de menus também trazem de volta as janelas minimizadas, por isso, com qualquer uma delas ativa, pode desligar a dock e continuar a minimizar.

O menu do Omarchy pode ter uma palavra ao lado do logótipo, como Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Ocultar a barra

`Super + Shift + Space` desliga a barra e volta a ligá-la. Os painéis e as teclas de atalho continuam a funcionar, simplesmente recupera os píxeis. Também está no menu em _Appearance > Menu Bar > Hide_.

## O ficheiro de configuração

Tudo isto está guardado em `~/.config/omarchy/shell.json`, na chave `bar`. Aqui está uma versão resumida:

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

Cada widget é uma entrada num dos cinco arrays de disposição, e as suas definições ficam inline nessa entrada. Não há um ficheiro de definições separado nem um subobjeto `config`. O `format`, o `formatAlt` (para o qual o clique direito avança) e o `verticalFormat` do relógio vivem todos ali mesmo em `{ "id": "omarchy.clock" }`.

`center` é a caixa no meio da barra: tudo o que nela está fica centrado no ecrã como um grupo. `centerBegin` e `centerEnd` ficam de cada lado da caixa, e é assim que o relógio se mantém mesmo no centro, mesmo quando o tempo e o distintivo de atualização aparecem e desaparecem. Coloque mais do que um widget em `center` e eles ficam centrados juntos; deixe-a vazia e `centerBegin` e `centerEnd` encontram-se no meio da barra.

Uma regra que vale a pena interiorizar: **a partir do momento em que tem o seu próprio `shell.json`, é esse que conta**. Até personalizar alguma coisa, a shell lê o ficheiro predefinido do Omarchy. No momento em que arrasta um widget, executa `omarchy bar` ou edita o ficheiro você mesmo, ele passa a ser seu. O Omarchy não funde as suas predefinições no seu ficheiro, por isso os novos widgets predefinidos em futuras versões do Omarchy não aparecerão automaticamente na sua barra. `omarchy bar defaults` repõe a disposição de origem sempre que quiser partir de uma folha em branco.

O mesmo ficheiro também guarda os seus tempos de inatividade ao nível superior, fora da chave `bar`. Consulte [inatividade](16-toggles-idle-screensaver.md#idle).
