# A Barra Superior

A faixa ao longo do topo do seu ecrã é a barra superior. Mostra as suas áreas de trabalho, o relógio e o estado do som, da rede, da bateria e do resto, e cada ícone nela abre um painel onde altera essas coisas. É a única parte do ambiente de trabalho que está sempre no ecrã, por isso vale a pena saber o que fazem todos aqueles pequenos glifos.

A barra superior faz parte da shell do Omarchy, o único programa que também desenha o menu, as notificações, as janelas instantâneas de volume e brilho, e o ecrã de bloqueio. É por isso que combina perfeitamente com tudo o resto e que um painel abre instantaneamente em vez de iniciar uma nova aplicação.

## O que tem por predefinição

A barra superior tem três secções:

- **Esquerda:** o logótipo do Omarchy (que abre o menu do Omarchy) e os indicadores das áreas de trabalho.
- **Centro:** os [indicadores](#indicators) de estado, o relógio, Elsewhen (um relógio mundial), a meteorologia e um distintivo de atualização do Omarchy.
- **Direita:** o tabuleiro do sistema (ícones de aplicações em execução), o esquema de teclado, agentes, bluetooth, áudio, rede, ecrã e energia.

![A esquerda da barra superior: o logótipo do Omarchy e os números das áreas de trabalho](images/top-bar-left.webp)
![O centro da barra superior: indicadores de estado, o relógio, o relógio mundial e a meteorologia](images/top-bar-center.webp)

![A direita da barra superior: o tabuleiro, depois agentes, bluetooth, áudio, ecrã, rede e energia](images/top-bar-right.webp)

Alguns deles só aparecem quando têm algo para dizer:

- O esquema de teclado aparece apenas se tiver configurado mais do que um esquema ou método de introdução.
- O distintivo de atualização aparece apenas quando há uma atualização do Omarchy à espera.
- Um widget de câmara aparece à direita enquanto a sua webcam estiver a ser utilizada, com gama, contraste e saturação para a imagem dela.
- Um widget Shure MV7+ aparece à direita enquanto esse microfone estiver ligado.

## Clicar aqui e ali

Quase todos os widgets fazem algo com o clique esquerdo, direito e do meio, e vários respondem à roda do rato. É esta a parte que as pessoas não percebem: os botões direito e do meio são onde se esconde muita coisa boa.

| Widget | Esquerdo | Direito | Médio / roda do rato |
| --- | --- | --- | --- |
| Menu | Menu do Omarchy | Novo terminal | — |
| Áreas de trabalho | Colocar o foco nessa área de trabalho neste monitor | — | Roda do rato: área de trabalho seguinte/anterior |
| Relógio | Janela instantânea do calendário | Percorrer o formato da etiqueta | Botão do meio: seletor de fuso horário |
| Relógio mundial | Painel do relógio mundial | Atualizar | Botão do meio: atualizar |
| Meteorologia | Janela instantânea da previsão | Meteorologia completa como notificação | Botão do meio: atualizar |
| Áudio | Painel de áudio | Silenciar | Botão do meio: painel · roda do rato: volume |
| Microfone | Silenciar o microfone | — | Botão do meio: painel de áudio · roda do rato: volume de entrada |
| Rede | Painel de rede | — | — |
| Bluetooth | Painel Bluetooth | Ligar/desligar o rádio | — |
| Ecrã | Painel de Ecrã | — | Roda do rato: brilho |
| Energia | Painel de Energia | Mostrar/ocultar a percentagem da bateria | — |
| Multimédia | Reproduzir/pausar | Janela instantânea da capa do álbum | Botão do meio: seguinte · roda do rato: anterior/seguinte |
| Agentes | Painel de Agentes | Iniciar o seu agente | Botão do meio: atualizar a utilização |
| Tabuleiro | Passar o rato para revelar a gaveta | Clique direito no chevron para gerir | — |
| Atualização do Omarchy | Executar a atualização | — | — |

Nem tudo nessa tabela está na sua barra superior logo de início. O widget de multimédia (o que está a tocar agora, com a faixa e o artista a deslocarem-se) e o widget do microfone estão ambos integrados, mas desativados por predefinição. Adicione-os se os quiser, como descrito em [reorganizar a barra](#rearranging-the-bar).

## Os painéis

Clicar num ícone da barra superior abre um painel, que é uma janela instantânea a sério com controlos deslizantes, listas e navegação por teclado, em vez de uma dica. Cada um também tem uma tecla de atalho, para nunca ter de apontar para um glifo de 16 píxeis:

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

Bluetooth, Áudio, Ecrã e Energia também estão no menu do Omarchy em _Setup > Hardware_, e o Wi-Fi em _Setup > Network_, cada um enquanto o seu ícone estiver na barra.

Os painéis não são apenas leituras. É neles que faz realmente a coisa:

- **Áudio** tem um controlo deslizante de volume principal, um seletor de dispositivo de saída e um misturador por aplicação, para poder baixar o volume daquele separador do browser sem mexer em tudo o resto.
- **Rede** procura redes Wi-Fi, mostra a intensidade do sinal, liga-se e permite-lhe escolher um fornecedor de DNS.
- **Bluetooth** lista os seus dispositivos com ligar/desligar e níveis de bateria. Emparelhar um novo é abordado em [som e Bluetooth](#sound-and-bluetooth).
- **Energia** mostra a carga, o tamanho e a saúde da sua bateria, e quanta bateria o último modo de suspensão consumiu. Representa graficamente as últimas 24 horas de nível da bateria e tempo ligado à corrente (passe o rato sobre uma hora para ver o que consumiu) juntamente com o seu tempo de ecrã ligado. Também limita o carregamento para poupar a bateria (com um carregamento único até 100% para quando viaja), e muda perfis de energia (memoriza uma escolha separada para bateria e AC).
- **Ecrã** mostra um ecrã de cada vez, com o seu brilho, tamanho do texto, escala, resolução e taxa de atualização. Com mais do que um ecrã, um mapa abaixo mostra-os todos com os seus tamanhos relativos: arraste um para junto de outro para os organizar, clique com o botão direito num para o rodar, ou mude toda a configuração entre Extend e Mirror. Consulte [monitores](34-monitors.md) para saber mais.
- **Relógio** abre uma grelha mensal com números de semana ISO e navegação por meses.
- **Relógio mundial** mantém uma linha por cidade, com a sua meteorologia e como está a correr o dia lá. A pesquisa encontra localidades além de fusos horários, por isso Fort Lauderdale é Fort Lauderdale e não Nova Iorque. Se a linha no topo indicar a cidade errada, clique nela e diga onde está. Escolha algum lugar noutro fuso horário e o relógio do sistema também se move para lá, o que é útil quando viaja. Passe o rato sobre uma cidade e clique no botão da pessoa para dizer quem vive lá: nomes simples, ou identificadores do GitHub com `@` para trazer também as caras deles.

Todos os painéis aceitam tanto o teclado como o rato: as setas movem, `Return` ativa, `Tab` passa para o painel vizinho e `Esc` fecha.

`Super + Ctrl + 1-9` conta os painéis da esquerda para a direita na secção da direita, ignorando o tabuleiro, uma vez que não tem um painel próprio. Assim, o número corresponde ao ícone para o qual apontaria.

### Tailscale e Dropbox

Dois widgets adicionais aparecem na barra superior apenas depois de instalar o serviço correspondente a partir de _Install > Service_, e ambos fazem mais do que reportar o estado. Consulte [aplicações e serviços comerciais](22-commercial-apps-services.md) para os próprios serviços.

O painel **Tailscale** liga e desliga a sua tailnet (a rede privada que o Tailscale cria com as suas máquinas), alterna entre contas e escolhe um nó de saída, uma máquina através da qual o seu tráfego da Internet sai (tanto as suas próprias máquinas como as regiões Mullvad aparecem nessa lista).

Também navega pelas suas máquinas. Com uma selecionada, `s` envia ficheiros para ela através do Taildrop, a transferência de ficheiros do Tailscale, que é a forma mais rápida de mover um ficheiro para o seu telemóvel ou outro portátil. `c` copia o IP da máquina, `n` o seu nome e `d` o seu nome DNS completo. Há também um botão de envio em cada linha de máquina, se preferir clicar. A mesma coisa a partir do terminal é `omarchy tailscale send <machine> [file...]`. Consulte [redes](36-networking.md) para saber mais.

O painel **Dropbox** trata do início de sessão, mostra quanto armazenamento já utilizou e lista os ficheiros sincronizados recentemente.

Remover qualquer um dos serviços retira novamente o seu widget da barra superior.

## Som e Bluetooth

Dois painéis cobrem tudo sobre o que ouve e o que o ouve a si: Áudio em `Super + Ctrl + A` e Bluetooth em `Super + Ctrl + B`. Ambos também abrem a partir dos seus ícones na barra superior.

### Ligar auscultadores, colunas, ratos e teclados Bluetooth

1. Coloque o dispositivo em modo de emparelhamento. Isso é normalmente uma pressão longa no seu botão de alimentação ou Bluetooth até uma luz piscar.
2. Abra o painel Bluetooth com `Super + Ctrl + B`. Ele faz a procura assim que abre. Se o Bluetooth estiver desligado, ligue-o primeiro no painel.
3. Encontre o dispositivo em _AVAILABLE_ e carregue em _Pair_.

É só isso. O dispositivo move-se para _CONNECTED_, e a partir daí volta a ligar-se sozinho quando é ligado por perto. Permanece no painel em _PAIRED_ enquanto está ausente, onde pode _Connect_ manualmente, _Disconnect_, ou _Forget_ para começar de novo.

Se o som continuar a sair do portátil depois de os auscultadores ligarem, escolha-os como saída no painel de Áudio.

### Escolher por onde o som sai e entra

O painel de Áudio tem três partes:

- _OUTPUT_ tem o volume, e todos os locais para onde o som pode ir: colunas do portátil, auscultadores, um monitor por HDMI, uma coluna Bluetooth. Clique num para enviar tudo para lá, incluindo o que já está a tocar. Os AirPods com cancelamento de ruído também mostram aqui a sua bateria e três modos de audição: _Noiseless_ bloqueia o mundo, _Adaptive_ adapta-se a ele e _Transparent_ deixa-o entrar.
- _INPUT_ faz o mesmo para microfones.
- _SOURCES_ lista cada aplicação que está a produzir som neste momento com um volume próprio, para poder baixar um separador do browser ou um jogo sem mexer no resto. Só aparece enquanto algo está a tocar.

No teclado, as teclas de volume e silenciar fazem o que esperaria, e `Alt` com volume para cima ou para baixo move em passos mais finos. `Shift + Mute` salta para a saída seguinte, que é a forma rápida de alternar entre colunas e auscultadores. A tecla de silenciar o microfone silencia o microfone.

### A partir do terminal

| Comando | O que faz |
| --- | --- |
| `omarchy bluetooth status` | Se o Bluetooth está ligado e o que está ligado |
| `omarchy bluetooth on`, `off`, `toggle` | O rádio Bluetooth, memorizado entre reinícios |
| `omarchy bluetooth scan` | Procurar dispositivos próximos |
| `omarchy bluetooth pair "AirPods Pro"` | Emparelhar, confiar e ligar um dispositivo, por nome ou endereço |
| `omarchy bluetooth connect`, `disconnect`, `forget` | O mesmo que os botões do painel |
| `omarchy audio output switch` | Saltar para a saída seguinte |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, ou `+1` e `-1` para passos finos |
| `omarchy audio input mute` | Silenciar ou reativar o som do microfone |

Se o som ou o Bluetooth deixarem de funcionar por completo, consulte [resolução de problemas](50-troubleshooting.md).

## Indicadores

O pequeno conjunto no centro é o widget de indicadores. São glifos de estado para modos que ativou: não incomodar, luz noturna, um [lembrete](13-reminders.md) em fila, uma gravação de ecrã ativa e manter acordado, além de avisos, a vermelho na maioria dos temas, enquanto o sudo sem palavra-passe ou o [início de sessão sem palavra-passe](49-security.md#passwordless-login) estiverem ativados. Acendem quando o modo está ativo e, caso contrário, mantêm-se fora do caminho. Passe o rato mesmo ao lado deles, onde ficariam os inativos, e esses aparecem esbatidos, para poder clicar num para o ativar sem conhecer a sua tecla de atalho. Clicar num ativo desativa-o novamente. Mais um é apenas de estado: uma sessão remota acende a vermelho enquanto alguém está ligado a esta máquina através do gliff. Os próprios modos são abordados em [alternâncias](16-toggles-idle-screensaver.md).

Enquanto o [Omarchy Dictation](15-text-extraction-dictation.md) estiver a ouvir, aparece um microfone na barra. Clique nele para parar a gravação e colar o texto.

Se preferir que estejam sempre visíveis, defina `alwaysShow` como `true` na entrada `omarchy.indicators` no [ficheiro de configuração](#the-config-file). E se só se importar com alguns deles, liste os que quer em `items`: `["Dnd", "Reminder", "NightLight"]`. Pode ter mais do que um widget de indicadores, para que secções diferentes possam mostrar subconjuntos diferentes.

## Reorganizar a barra

Não tem de abrir um ficheiro de configuração para mover coisas. Faz isso com o rato:

- **Mover a barra.** Agarre um pedaço vazio da barra à volta do centro e arraste-o para outra extremidade do ecrã, e a barra move-se para lá. Esquerda, direita, topo ou fundo funcionam todos, e cada widget adapta-se (as barras verticais recorrem a formas compactas só com ícones). Um clique sem largar inicia o mesmo arrasto.
- **Alterar o seu fundo.** Faça duplo clique com o botão esquerdo nesse mesmo espaço vazio para percorrer o fundo da barra de transparente para vítreo para opaco.
- **Mover um widget.** Arraste qualquer widget para o reordenar ou atirá-lo para outra secção. Os outros widgets afastam-se para abrir espaço onde ele vai ficar.

O meio da barra é uma caixa: tudo o que está nela permanece centrado como um grupo, e os widgets de cada lado dela pendem das suas extremidades. Enquanto arrasta um widget, a caixa aparece como um contorno, ou uma linha através da barra quando está vazia, e pode soltá-lo dentro dela ou ao lado dela. Quando uma soltura iria parar à caixa, a caixa cresce para acolher o widget.

Um widget que quer por perto, mas nem sempre visível, pode ir para a gaveta do tabuleiro: arraste-o para o tabuleiro, e a gaveta abre-se para o receber. Fica lá depois dos ícones das aplicações, aparece sempre que a gaveta aparece, e mantém a sua gaveta aberta enquanto o seu painel estiver aberto. Arraste-o de volta para a barra para o repor.

Se preferir escolher a partir de um menu, _Appearance > Menu Bar_ tem a posição, e _Background_ escolhe como a barra é desenhada: _Opaque_, _Glassy_ (transparente, com o que está atrás desfocado), ou _Clear_.

As mesmas coisas têm comandos, que é o que quer para uma configuração de [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Para adicionar ou remover um widget por completo, use os comandos de plugin. `omarchy plugin list` imprime todos os widgets que a shell conhece com o seu id, e depois:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Uma barra de tarefas ou uma barra de menus

Três widgets adicionais estão integrados e desativados por predefinição, para uma barra que funciona como a do computador de onde veio. Aparecem numa barra ao longo do topo ou do fundo.

| Widget | O que é | Como ativar |
| --- | --- | --- |
| Lista de janelas | As janelas da área de trabalho por ícone e título. Clique numa para lhe dar foco, ou para minimizar aquela em que está; clique do meio fecha-a | `omarchy plugin enable omarchy.window-list` |
| Barra de menus | Menus para a aplicação em que está e as suas janelas, e um para o sistema quando o menu do Omarchy não está na barra | `omarchy plugin enable omarchy.menu-bar` |
| Título do ecrã | A versão do Omarchy e a memória livre | `omarchy plugin enable omarchy.screen-title` |

A lista de janelas e a barra de menus também trazem de volta janelas minimizadas. Sem nenhuma das duas, uma dock que está desativada surge enquanto uma janela está minimizada.

O menu do Omarchy pode ter uma palavra ao lado do seu logótipo, como Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Esconder a barra

`Super + Shift + Space` alterna a barra entre desligada e ligada. Os painéis e as teclas de atalho continuam a funcionar, apenas recupera os píxeis. Também está no menu em _Appearance > Menu Bar > Hide_.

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

Cada widget é uma entrada num dos cinco arrays de esquema, e as suas definições ficam inline nessa entrada. Não há um ficheiro de definições separado nem um subobjeto `config`. O `format`, `formatAlt` (para o qual o clique direito percorre) e `verticalFormat` do relógio vivem todos ali mesmo em `{ "id": "omarchy.clock" }`.

`center` é a caixa no meio da barra: tudo nela está centrado no ecrã como um grupo. `centerBegin` e `centerEnd` pendem de cada lado da caixa, que é como o relógio se mantém bem no centro mesmo quando a meteorologia e o distintivo de atualização vão e vêm. Coloque mais do que um widget em `center` e eles ficam centrados juntos; deixe-o vazio e `centerBegin` e `centerEnd` encontram-se no meio da barra.

Uma regra que vale a pena interiorizar: **assim que tiver o seu próprio `shell.json`, é esse que conta**. Até personalizar alguma coisa, a shell lê o ficheiro predefinido do Omarchy. No momento em que arrasta um widget, executa `omarchy bar`, ou edita o ficheiro você mesmo, ele é seu. O Omarchy não funde as suas predefinições no seu ficheiro, por isso novos widgets predefinidos em futuras versões do Omarchy não aparecerão automaticamente na sua barra. `omarchy bar defaults` repõe o esquema fornecido sempre que quiser começar de novo.

O mesmo ficheiro também guarda os seus tempos de inatividade ao nível superior, fora da chave `bar`. Consulte [inatividade](16-toggles-idle-screensaver.md#idle).
