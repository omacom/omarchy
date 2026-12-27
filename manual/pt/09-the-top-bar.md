# A barra superior

A faixa ao longo do topo do ecrã é a barra superior. Mostra as áreas de trabalho, o relógio e o estado do som, da rede, da bateria e do resto, e cada ícone nela abre um painel onde pode mudar essas coisas. É o único elemento do ambiente de trabalho que está sempre no ecrã, por isso vale a pena saber o que fazem todos aqueles pequenos glifos.

A barra superior faz parte da shell do Omarchy, o único programa que também desenha o menu, as notificações, as janelas instantâneas de volume e brilho e o ecrã de bloqueio. É por isso que combina na perfeição, em termos de tema, com tudo o resto, e que um painel abre instantaneamente em vez de iniciar uma nova aplicação.

## O que traz por predefinição

A barra superior tem três secções:

- **Esquerda:** o logótipo do Omarchy (que abre o menu Omarchy) e os indicadores das áreas de trabalho.
- **Centro:** os [indicadores](#indicators) de estado, o relógio, o Elsewhen (um relógio mundial), a meteorologia e um distintivo de atualização do Omarchy.
- **Direita:** a área de notificação (ícones das aplicações em execução), a disposição do teclado, os agentes, o Bluetooth, o áudio, a rede, o ecrã e a energia.

![A esquerda da barra superior: o logótipo do Omarchy e os números das áreas de trabalho](images/top-bar-left.webp)
![O centro da barra superior: os indicadores de estado, o relógio, o relógio mundial e a meteorologia](images/top-bar-center.webp)

![A direita da barra superior: a área de notificação, depois os agentes, o Bluetooth, o áudio, o ecrã, a rede e a energia](images/top-bar-right.webp)

Alguns só aparecem quando têm alguma coisa a dizer:

- A disposição do teclado só aparece se tiver configurado mais do que uma disposição ou método de entrada.
- O distintivo de atualização só aparece quando há uma atualização do Omarchy à espera.
- Um widget de câmara aparece à direita enquanto a webcam estiver a ser utilizada, com gama, contraste e saturação para a imagem.
- Um widget Shure MV7+ aparece à direita enquanto esse microfone estiver ligado.

## Os cliques

Quase todos os widgets fazem alguma coisa com o clique esquerdo, direito e do meio, e vários respondem ao deslocamento com a roda do rato. É esta a parte que escapa a muita gente: é nos botões direito e do meio que se esconde muita da parte boa.

| Widget | Esquerdo | Direito | Meio / deslocamento |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Novo terminal | — |
| Áreas de trabalho | Dar foco a essa área de trabalho neste monitor | — | Deslocamento: área de trabalho seguinte/anterior |
| Relógio | Janela do calendário | Percorrer os formatos da etiqueta | Meio: seletor de fuso horário |
| Relógio mundial | Painel do relógio mundial | Atualizar | Meio: atualizar |
| Meteorologia | Janela da previsão | Meteorologia completa como notificação | Meio: atualizar |
| Áudio | Painel de áudio | Silenciar | Meio: painel · deslocamento: volume |
| Microfone | Silenciar o microfone | — | Meio: painel de áudio · deslocamento: volume de entrada |
| Rede | Painel de rede | — | — |
| Bluetooth | Painel Bluetooth | Alternar o rádio | — |
| Ecrã | Painel de ecrã | — | Deslocamento: brilho |
| Energia | Painel de energia | Alternar a percentagem da bateria | — |
| Multimédia | Reproduzir/pausar | Janela da capa | Meio: seguinte · deslocamento: anterior/seguinte |
| Agentes | Painel de agentes | Iniciar o seu agente | Meio: atualizar a utilização |
| Área de notificação | Passar o rato por cima para revelar a gaveta | Clique direito na seta para gerir | — |
| Atualização do Omarchy | Executar a atualização | — | — |

Nem tudo o que está nessa tabela está na barra superior de origem. O widget de multimédia (o que está a tocar agora, com a faixa e o artista a deslocarem-se) e o widget de microfone estão ambos integrados, mas desligados por predefinição. Adicione-os se os quiser, conforme descrito em [reorganizar a barra](#rearranging-the-bar).

## Os painéis

Clicar num ícone da barra superior abre um painel, que é uma janela instantânea a sério, com cursores, listas e navegação por teclado, e não uma simples dica. Cada um também tem uma tecla de atalho, para nunca ter de apontar a um glifo de 16 píxeis:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Toggle the nth panel in the right section |

O Bluetooth, o Áudio, o Ecrã e a Energia também estão no menu Omarchy em _Configuração > Hardware_, e o Wi-Fi em _Configuração > Rede_, cada um enquanto o respetivo ícone estiver na barra.

Os painéis não são só para consulta. É neles que faz realmente as coisas:

- **Áudio** tem um cursor principal de volume, um seletor do dispositivo de saída e um misturador por aplicação, para poder baixar só aquele separador do navegador sem mexer em tudo o resto.
- **Rede** procura redes Wi-Fi, mostra a intensidade do sinal, estabelece a ligação e permite escolher um fornecedor de DNS.
- **Bluetooth** lista os dispositivos, com ligar/desligar e níveis de bateria. Emparelhar um novo está descrito em [som e Bluetooth](#sound-and-bluetooth).
- **Energia** mostra a carga, o tamanho e o estado da bateria, e quanta bateria a última suspensão consumiu. Regista em gráfico as últimas 24 horas de nível de bateria e de tempo ligado à corrente (passe o rato sobre uma hora para ver o que consumiu), juntamente com o tempo de ecrã ligado. Também limita o carregamento para poupar a bateria (com um carregamento único até 100% para quando viaja) e muda os perfis de energia (guarda uma escolha separada para bateria e para AC).
- **Ecrã** mostra um ecrã de cada vez, com o brilho, o tamanho do texto, a escala, a resolução e a taxa de atualização. Com mais do que um ecrã, um mapa abaixo mostra todos, com os tamanhos relativos: arraste um para junto de outro para os dispor, clique com o botão direito num para o rodar, ou mude toda a configuração entre Extend e Mirror. Consulte [monitores](34-monitors.md) para saber mais.
- **Relógio** abre uma grelha mensal com números de semana ISO e navegação por meses.
- **Relógio mundial** mantém uma linha por cidade, com a meteorologia e o modo como o dia está a correr. A pesquisa encontra localidades, além de fusos horários, por isso Fort Lauderdale é Fort Lauderdale e não Nova Iorque. Se a linha no topo indicar a cidade errada, clique nela e diga onde está. Escolha um local noutro fuso horário e o relógio do sistema também muda para lá, o que dá jeito quando viaja. Passe o rato sobre uma cidade e clique no botão de pessoa para dizer quem vive lá: nomes simples, ou identificadores do GitHub com `@` para trazer também os rostos.

Todos os painéis aceitam tanto o teclado como o rato: as setas movem, `Return` ativa, `Tab` passa para o painel vizinho e `Esc` fecha.

`Super + Ctrl + 1-9` conta os painéis da esquerda para a direita na secção direita, e salta a área de notificação porque esta não tem um painel próprio. Por isso, o número corresponde ao ícone para o qual apontaria.

### Tailscale e Dropbox

Dois widgets adicionais só aparecem na barra superior depois de instalar o serviço correspondente a partir de _Instalar > Serviço_, e ambos fazem mais do que mostrar o estado. Consulte [aplicações e serviços comerciais](22-commercial-apps-services.md) para conhecer os serviços.

O painel **Tailscale** liga e desliga a sua tailnet (a rede privada que o Tailscale cria a partir das suas máquinas), muda de conta e escolhe um nó de saída, uma máquina por onde o seu tráfego de internet sai (nessa lista aparecem tanto as suas máquinas como as regiões Mullvad).

Também permite percorrer as suas máquinas. Com uma selecionada, `s` envia-lhe ficheiros através do Taildrop, a transferência de ficheiros do Tailscale, que é a forma mais rápida de passar um ficheiro para o seu telemóvel ou para outro portátil. `c` copia o IP da máquina, `n` o nome e `d` o nome DNS completo. Também há um botão de envio em cada linha de máquina, se preferir clicar. A mesma operação a partir do terminal é `omarchy tailscale send <machine> [file...]`. Consulte [redes](36-networking.md) para saber mais.

O painel **Dropbox** trata do início de sessão, mostra quanto espaço de armazenamento já utilizou e lista os ficheiros sincronizados recentemente.

Remover qualquer um dos serviços volta a tirar o respetivo widget da barra superior.

## Som e Bluetooth

Dois painéis cobrem tudo o que diz respeito ao que ouve e ao que o ouve: Áudio em `Super + Ctrl + A` e Bluetooth em `Super + Ctrl + B`. Ambos também abrem a partir dos respetivos ícones na barra superior.

### Ligar auscultadores, colunas, ratos e teclados Bluetooth

1. Coloque o dispositivo em modo de emparelhamento. Normalmente, isso significa premir sem soltar o botão de energia ou de Bluetooth até uma luz começar a piscar.
2. Abra o painel Bluetooth com `Super + Ctrl + B`. Faz uma procura assim que abre. Se o Bluetooth estiver desligado, ligue-o primeiro no painel.
3. Encontre o dispositivo em _DISPONÍVEIS_ e carregue em _Emparelhar_.

E é só isso. O dispositivo sobe para _LIGADOS_ e, a partir daí, volta a ligar-se sozinho quando é ligado por perto. Enquanto está longe, fica no painel em _EMPARELHADOS_, onde pode _Ligar_ manualmente, _Desligar_ ou _Esquecer_ para começar de novo.

Se o som continuar a sair do portátil depois de os auscultadores ligarem, escolha-os como saída no painel Áudio.

### Escolher por onde o som sai e entra

O painel Áudio tem três partes:

- _SAÍDA_ tem o volume e todos os destinos possíveis para o som: colunas do portátil, auscultadores, um monitor através de HDMI, uma coluna Bluetooth. Clique num para enviar tudo para lá, incluindo o que já estiver a tocar. Os AirPods com cancelamento de ruído também mostram aqui a bateria e três modos de audição: _Sem ruído_ bloqueia o mundo lá fora, _Adaptativo_ ajusta-se a ele e _Transparente_ deixa-o entrar.
- _ENTRADA_ faz o mesmo para os microfones.
- _FONTES_ lista cada aplicação que está a produzir som neste momento, com um volume próprio, para poder baixar um separador do navegador ou um jogo sem mexer no resto. Só aparece enquanto alguma coisa estiver a tocar.

No teclado, as teclas de volume e de silêncio fazem o que seria de esperar, e `Alt` combinado com aumentar ou baixar o volume avança em passos mais finos. `Shift + Mute` salta para a saída seguinte, que é a forma rápida de alternar entre colunas e auscultadores. A tecla de silêncio do microfone silencia o microfone.

### A partir do terminal

| Command | What it does |
| --- | --- |
| `omarchy bluetooth status` | Se o Bluetooth está ligado e o que está ligado |
| `omarchy bluetooth on`, `off`, `toggle` | O rádio Bluetooth, memorizado entre reinicializações |
| `omarchy bluetooth scan` | Procurar dispositivos próximos |
| `omarchy bluetooth pair "AirPods Pro"` | Emparelhar, confiar e ligar um dispositivo, por nome ou endereço |
| `omarchy bluetooth connect`, `disconnect`, `forget` | O mesmo que os botões do painel |
| `omarchy audio output switch` | Saltar para a saída seguinte |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, ou `+1` e `-1` para passos finos |
| `omarchy audio input mute` | Silenciar o microfone ou voltar a ativá-lo |

Se o som ou o Bluetooth deixarem de funcionar por completo, consulte [resolução de problemas](50-troubleshooting.md).

## Indicadores

O pequeno conjunto no centro é o widget de indicadores. São glifos de estado para modos que ativou: não incomodar, luz noturna, um [lembrete](13-reminders.md) em fila, uma gravação de ecrã ativa e manter acordado, além de avisos vermelhos enquanto o sudo sem palavra-passe ou o [início de sessão sem palavra-passe](49-security.md#passwordless-login) estiverem ativos. Acendem quando o modo está ativo e, no resto do tempo, ficam fora do caminho. Passe o rato logo ao lado deles, onde ficariam os inativos, e estes surgem esbatidos, para poder clicar num e ativá-lo sem saber a tecla de atalho. Clicar num ativo volta a desligá-lo. Há mais um que é só de estado: uma sessão remota acende a vermelho enquanto alguém estiver ligado a esta máquina através do gliff. Os modos em si estão descritos em [alternâncias](16-toggles-idle-screensaver.md).

Se preferir que estejam sempre visíveis, defina `alwaysShow` como `true` na entrada `omarchy.indicators` em [o ficheiro de configuração](#the-config-file). E se só lhe interessarem alguns, liste os que quer em `items`: `["Dnd", "Reminder", "NightLight"]`. Pode ter mais do que um widget de indicadores, para secções diferentes mostrarem subconjuntos diferentes.

## Reorganizar a barra

Não tem de abrir um ficheiro de configuração para mover coisas. Faz isso com o rato:

- **Mover a barra.** Agarre um pedaço vazio da barra à volta do centro e arraste-o na direção de outra margem do ecrã, e a barra muda para lá. Esquerda, direita, topo ou fundo, tudo funciona, e todos os widgets se adaptam (as barras verticais recorrem a formas compactas, só com ícones). Clicar e manter premido inicia o mesmo arrastamento.
- **Mudar o fundo.** Faça duplo clique com o botão esquerdo nesse mesmo espaço vazio para percorrer o fundo da barra entre transparente, vidrado e opaco.
- **Mover um widget.** Arraste qualquer widget para o reordenar ou para o atirar para outra secção. Os outros widgets afastam-se a deslizar para abrir espaço onde ele vai ficar.

O meio da barra é uma caixa: tudo o que está nela fica centrado como um único grupo, e os widgets de cada lado ficam encostados às suas margens. Enquanto arrasta um widget, a caixa aparece como um contorno, ou como uma linha ao longo da barra quando está vazia, e pode largar dentro dela ou ao lado dela. Quando a largada seria dentro da caixa, a caixa cresce para receber o widget.

Um widget que quer ter à mão, mas nem sempre à vista, pode ir para a gaveta da área de notificação: arraste-o para cima da área de notificação e a gaveta abre-se para o receber. Fica lá depois dos ícones das aplicações, aparece sempre que a gaveta aparece e mantém a gaveta aberta enquanto o seu painel estiver aberto. Arraste-o de volta para a barra para o repor.

Se preferir escolher a partir de um menu, _Aspeto > Barra de menus_ tem a posição, e _Fundo_ escolhe como a barra é desenhada: _Opaco_, _Vidrado_ (translúcido, com o que está atrás desfocado) ou _Transparente_.

As mesmas coisas têm comandos, que é o que interessa para uma configuração com [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Para adicionar ou remover um widget por completo, use os comandos de plugin. `omarchy plugin list` imprime todos os widgets que a shell conhece, com o respetivo id, e depois:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Uma barra de tarefas ou uma barra de menus

Há mais três widgets integrados e desligados por predefinição, para uma barra que funciona como a do computador de onde veio. Aparecem numa barra ao longo do topo ou do fundo.

| Widget | What it is | Turn it on |
| --- | --- | --- |
| Window list | The workspace's windows by icon and title. Click one to focus it, or to minimize the one you're in; middle-click closes it | `omarchy plugin enable omarchy.window-list` |
| Menu bar | Menus for the app you're in and its windows, and one for the system when the Omarchy menu isn't on the bar | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | The Omarchy version and the memory that's free | `omarchy plugin enable omarchy.screen-title` |

A lista de janelas e a barra de menus também trazem de volta as janelas minimizadas. Sem nenhuma delas, uma dock desligada surge enquanto houver uma janela minimizada.

O menu Omarchy pode ter uma palavra ao lado do logótipo, como Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Ocultar a barra

`Super + Shift + Space` desliga a barra e volta a ligá-la. Os painéis e as teclas de atalho continuam a funcionar; só recupera os píxeis. Também está no menu em _Aspeto > Barra de menus > Ocultar_.

## O ficheiro de configuração

Tudo isso fica guardado em `~/.config/omarchy/shell.json`, na chave `bar`. Aqui está uma versão resumida:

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

Cada widget é uma entrada num dos cinco arrays de disposição, e as suas definições ficam incorporadas nessa entrada. Não há um ficheiro de definições separado nem um subobjeto `config`. O `format`, o `formatAlt` (para onde o clique direito avança em ciclo) e o `verticalFormat` do relógio vivem todos ali mesmo, em `{ "id": "omarchy.clock" }`.

`center` é a caixa no meio da barra: tudo o que está nela fica centrado no ecrã como um único grupo. `centerBegin` e `centerEnd` ficam encostados a cada lado da caixa, e é assim que o relógio permanece mesmo no centro, mesmo quando a meteorologia e o distintivo de atualização aparecem e desaparecem. Coloque mais do que um widget em `center` e eles ficam centrados em conjunto; deixe-o vazio e `centerBegin` e `centerEnd` encontram-se no meio da barra.

Vale a pena interiorizar uma regra: **quando tiver o seu próprio `shell.json`, é esse que conta**. Até personalizar alguma coisa, a shell lê o ficheiro predefinido do Omarchy. No momento em que arrasta um widget, executa `omarchy bar` ou edita o ficheiro, o ficheiro passa a ser seu. O Omarchy não funde as predefinições no seu ficheiro, por isso os novos widgets predefinidos de futuras versões do Omarchy não vão aparecer automaticamente na sua barra. `omarchy bar defaults` repõe a disposição de origem sempre que quiser começar do zero.

O mesmo ficheiro também guarda os seus tempos de inatividade ao nível superior, fora da chave `bar`. Consulte [inatividade](16-toggles-idle-screensaver.md#idle).
