# A barra superior

A faixa ao longo do topo do seu ecrã é a barra superior. Mostra os seus espaços de trabalho, o relógio e o estado do som, da rede, da bateria e do resto, e cada ícone nela abre um painel onde altera essas coisas. É a única parte do ambiente de trabalho que está sempre no ecrã, por isso vale a pena saber o que fazem todos aqueles pequenos glifos.

A barra superior faz parte da shell do Omarchy, o único programa que também desenha o menu, as notificações, as janelas flutuantes de volume e brilho e o ecrã de bloqueio. É por isso que combina na perfeição com tudo o resto e que um painel abre instantaneamente em vez de iniciar uma nova aplicação.

## O que tem por predefinição

A barra superior tem três secções:

- **Esquerda:** o logótipo do Omarchy (que abre o menu do Omarchy) e os indicadores de espaços de trabalho.
- **Centro:** os [indicadores](#indicators) de estado, o relógio, o Elsewhen (um relógio mundial), o tempo e um indicador de atualização do Omarchy.
- **Direita:** a área de notificação (ícones das aplicações em execução), o esquema de teclado, os agentes, o Bluetooth, o áudio, a rede, o ecrã e a energia.

![A esquerda da barra superior: o logótipo do Omarchy e os números dos espaços de trabalho](images/top-bar-left.webp)
![O centro da barra superior: os indicadores de estado, o relógio, o relógio mundial e o tempo](images/top-bar-center.webp)

![A direita da barra superior: a área de notificação, depois os agentes, o Bluetooth, o áudio, o ecrã, a rede e a energia](images/top-bar-right.webp)

Alguns deles só aparecem quando têm alguma coisa para dizer:

- O esquema de teclado só aparece se tiver configurado mais do que um esquema ou método de entrada.
- O indicador de atualização só aparece quando há uma atualização do Omarchy à espera.
- Um widget de câmara aparece à direita enquanto a sua webcam estiver a ser utilizada, com gama, contraste e saturação para a imagem da mesma.
- Um widget Shure MV7+ aparece à direita enquanto esse microfone estiver ligado.

## Clicar por aí

Quase todos os widgets fazem alguma coisa com o clique esquerdo, direito e do meio, e vários respondem à roda do rato. É aqui que muita gente falha: é nos botões direito e do meio que se esconde grande parte do que é bom.

| Widget | Esquerdo | Direito | Meio / roda |
| --- | --- | --- | --- |
| Menu | Menu do Omarchy | Novo terminal | — |
| Espaços de trabalho | Focar esse espaço de trabalho neste monitor | — | Roda: espaço de trabalho seguinte/anterior |
| Relógio | Janela flutuante do calendário | Alternar o formato do rótulo | Meio: seletor de fuso horário |
| Relógio mundial | Painel do relógio mundial | Atualizar | Meio: atualizar |
| Tempo | Janela flutuante da previsão | Previsão completa como notificação | Meio: atualizar |
| Áudio | Painel de áudio | Silenciar | Meio: painel · roda: volume |
| Microfone | Silenciar o microfone | — | Meio: painel de áudio · roda: volume de entrada |
| Rede | Painel de rede | — | — |
| Bluetooth | Painel Bluetooth | Alternar o rádio | — |
| Ecrã | Painel de ecrã | — | Roda: brilho |
| Energia | Painel de energia | Alternar a percentagem da bateria | — |
| Multimédia | Reproduzir/pausar | Janela flutuante da capa | Meio: seguinte · roda: anterior/seguinte |
| Agentes | Painel de agentes | Iniciar o seu agente | Meio: atualizar a utilização |
| Área de notificação | Passar o rato por cima para revelar a gaveta | Clique direito na seta para gerir | — |
| Atualização do Omarchy | Executar a atualização | — | — |

Nem tudo o que está nessa tabela está na sua barra superior de origem. O widget de multimédia (o que está a tocar agora, com a faixa e o artista a deslocarem-se) e o widget de microfone estão ambos integrados, mas desativados por predefinição. Adicione-os se os quiser, como descrito em [reorganizar a barra](#rearranging-the-bar).

## Os painéis

Clicar num ícone na barra superior abre um painel, que é uma janela flutuante a sério, com cursores, listas e navegação por teclado, e não uma simples dica. Cada um também tem uma tecla de atalho, para nunca ter de apontar para um glifo de 16 píxeis:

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
| `Super + Ctrl + 1-9` | Alternar o painel n.º na secção da direita |

Os painéis não são só leituras. É neles que faz realmente as coisas:

- **Áudio** tem um cursor principal de volume, um seletor de dispositivo de saída e um misturador por aplicação, para poder baixar só aquele separador do navegador sem tocar em tudo o resto.
- **Rede** procura redes Wi-Fi, mostra a intensidade do sinal, estabelece a ligação e permite-lhe escolher um fornecedor de DNS.
- **Bluetooth** lista os seus dispositivos, com ligar/desligar e níveis de bateria. Emparelhar um novo é tratado em [som e Bluetooth](#sound-and-bluetooth).
- **Energia** mostra a carga, o tamanho e a saúde da sua bateria, e quanta bateria a última suspensão consumiu. Regista num gráfico as últimas 24 horas de nível da bateria e de tempo ligado à corrente (passe o rato sobre uma hora para ver o que consumiu), juntamente com o seu tempo de ecrã ligado. Também limita o carregamento para poupar a bateria (com um carregamento único até 100% para quando viaja) e alterna os perfis de energia (memoriza uma escolha separada para bateria e para AC).
- **Ecrã** mostra um ecrã de cada vez, com o seu brilho, tamanho do texto, escala, resolução e taxa de atualização. Com mais do que um ecrã, um mapa abaixo mostra-os todos com os seus tamanhos relativos: arraste um para ao lado de outro para os organizar, clique com o botão direito num para o rodar, ou alterne toda a configuração entre Extend e Mirror. Consulte [monitores](34-monitors.md) para saber mais.
- **Relógio** abre uma grelha mensal com números de semana ISO e navegação por meses.
- **Relógio mundial** mantém uma linha por cidade, com o tempo nessa cidade e como está a correr o dia lá. A pesquisa encontra localidades além de fusos horários, por isso Fort Lauderdale é Fort Lauderdale e não Nova Iorque. Se a linha no topo indicar a cidade errada, clique nela e diga onde está. Escolha um local noutro fuso horário e o relógio do sistema também se muda para lá, o que é útil quando viaja. Passe o rato sobre uma cidade e clique no botão da pessoa para dizer quem vive lá: nomes simples, ou nomes de utilizador do GitHub com `@` para trazer também as caras dessas pessoas.

Todos os painéis aceitam tanto o teclado como o rato: as setas movem, `Return` ativa, `Tab` passa para o painel vizinho e `Esc` fecha.

`Super + Ctrl + 1-9` conta os painéis da esquerda para a direita na secção da direita, ignorando a área de notificação, porque esta não tem um painel próprio. Assim, o número corresponde ao ícone para o qual apontaria.

### Tailscale e Dropbox

Aparecem mais dois widgets na barra superior só depois de instalar o serviço correspondente a partir de _Install > Service_, e ambos fazem mais do que mostrar o estado. Consulte [aplicações e serviços comerciais](22-commercial-apps-services.md) para saber mais sobre os serviços em si.

O painel **Tailscale** liga e desliga a sua tailnet (a rede privada que o Tailscale cria com as suas máquinas), alterna entre contas e escolhe um nó de saída, uma máquina por onde o seu tráfego de internet sai (tanto as suas máquinas como as regiões Mullvad aparecem nessa lista).

Também permite explorar as suas máquinas. Com uma selecionada, `s` envia-lhe ficheiros através do Taildrop, a transferência de ficheiros do Tailscale, que é a forma mais rápida de mover um ficheiro para o seu telemóvel ou para outro portátil. `c` copia o IP da máquina, `n` o seu nome e `d` o seu nome DNS completo. Também há um botão de envio em cada linha de máquina, se preferir clicar. O equivalente no terminal é `omarchy tailscale send <machine> [file...]`. Consulte [redes](36-networking.md) para saber mais.

O painel **Dropbox** trata do início de sessão, mostra quanto espaço de armazenamento já utilizou e lista os ficheiros sincronizados recentemente.

Remover qualquer um dos serviços retira o respetivo widget da barra superior.

## Som e Bluetooth

Dois painéis tratam de tudo o que ouve e do que o ouve a si: Áudio com `Super + Ctrl + A` e Bluetooth com `Super + Ctrl + B`. Ambos também abrem a partir dos seus ícones na barra superior.

### Ligar auscultadores, colunas, ratos e teclados Bluetooth

1. Coloque o dispositivo em modo de emparelhamento. Normalmente, isso é uma pressão longa no botão de alimentação ou Bluetooth até uma luz piscar.
2. Abra o painel Bluetooth com `Super + Ctrl + B`. Ele começa a procurar assim que abre. Se o Bluetooth estiver desligado, ligue-o primeiro no painel.
3. Encontre o dispositivo em _AVAILABLE_ e carregue em _Pair_.

É só isso. O dispositivo sobe para _CONNECTED_ e, a partir daí, volta a ligar-se sozinho quando é ligado por perto. Fica no painel em _PAIRED_ enquanto está afastado, onde pode _Connect_ manualmente, _Disconnect_ ou _Forget_ para começar de novo.

Se o som continuar a sair do portátil depois de os auscultadores se ligarem, escolha-os como saída no painel de Áudio.

### Escolher por onde o som sai e entra

O painel de Áudio tem três partes:

- _OUTPUT_ tem o volume e todos os sítios por onde o som pode sair: colunas do portátil, auscultadores, um monitor por HDMI, uma coluna Bluetooth. Clique num para enviar tudo para lá, incluindo o que já está a tocar.
- _INPUT_ faz o mesmo para microfones.
- _SOURCES_ lista cada aplicação que está a fazer som neste momento, com um volume próprio, para poder baixar um separador do navegador ou um jogo sem tocar no resto. Só aparece enquanto alguma coisa está a tocar.

No teclado, as teclas de volume e de silenciar fazem o que seria de esperar, e `Alt` com volume para cima ou para baixo move em passos mais finos. `Shift + Mute` salta para a saída seguinte, que é a forma rápida de alternar entre colunas e auscultadores. A tecla de silenciar o microfone silencia o microfone.

### A partir do terminal

| Comando | O que faz |
| --- | --- |
| `omarchy bluetooth status` | Se o Bluetooth está ligado e o que está ligado |
| `omarchy bluetooth on`, `off`, `toggle` | O rádio Bluetooth, memorizado entre reinicializações |
| `omarchy bluetooth scan` | Procurar dispositivos próximos |
| `omarchy bluetooth pair "AirPods Pro"` | Emparelhar, confiar e ligar um dispositivo, por nome ou endereço |
| `omarchy bluetooth connect`, `disconnect`, `forget` | O mesmo que os botões do painel |
| `omarchy audio output switch` | Saltar para a saída seguinte |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, ou `+1` e `-1` para passos finos |
| `omarchy audio input mute` | Silenciar ou reativar o microfone |

Se o som ou o Bluetooth deixarem de funcionar por completo, consulte [resolução de problemas](50-troubleshooting.md).

## Indicadores

O pequeno grupo no centro é o widget de indicadores. São glifos de estado para modos que ativou: não incomodar, luz noturna, um [lembrete](13-reminders.md) em fila, uma gravação de ecrã ativa e manter acordado, além de avisos vermelhos enquanto o sudo sem palavra-passe ou o [início de sessão sem palavra-passe](49-security.md#passwordless-login) estiverem ativos. Acendem quando o modo está ativo e, caso contrário, mantêm-se discretos. Passe o rato mesmo ao lado deles, onde ficariam os inativos, e esses aparecem esbatidos, para poder clicar num para o ativar sem saber a sua tecla de atalho. Clicar num ativo desativa-o novamente. Há mais um que é só de estado: uma sessão remota acende a vermelho enquanto alguém estiver ligado a esta máquina através do gliff. Os modos em si são tratados em [alternâncias](16-toggles-idle-screensaver.md).

Se preferir que estejam sempre visíveis, defina `alwaysShow` como `true` na entrada `omarchy.indicators` no [ficheiro de configuração](#the-config-file). E se só lhe interessarem alguns, liste os que quer em `items`: `["Dnd", "Reminder", "NightLight"]`. Pode ter mais do que um widget de indicadores, para secções diferentes poderem mostrar subconjuntos diferentes.

## Reorganizar a barra

Não tem de abrir um ficheiro de configuração para mover coisas. Faz isso com o rato:

- **Mover a barra.** Agarre numa zona vazia da barra à volta do centro e arraste-a para outra extremidade do ecrã, e a barra muda-se para lá. Esquerda, direita, topo ou fundo funcionam todos, e cada widget adapta-se (as barras verticais recorrem a formas compactas só com ícones). Manter o clique pressionado inicia o mesmo arrasto.
- **Alterar o fundo.** Faça duplo clique esquerdo nessa mesma zona vazia para percorrer ciclicamente o fundo da barra, de transparente para vítreo e para opaco.
- **Mover um widget.** Arraste qualquer widget para o reordenar ou para o atirar para outra secção. Os outros widgets afastam-se para abrir espaço onde ele vai ficar.

O meio da barra é uma caixa: tudo o que está nela mantém-se centrado como um grupo, e os widgets de cada lado pendem das suas extremidades. Enquanto arrasta um widget, a caixa aparece como um contorno, ou como uma linha através da barra quando está vazia, e pode largar dentro dela ou ao lado dela. Quando uma largada ficaria dentro da caixa, a caixa cresce para acolher o widget.

Um widget que quer por perto, mas nem sempre visível, pode ir para a gaveta da área de notificação: arraste-o para a área de notificação e a gaveta abre-se para o receber. Fica lá depois dos ícones das aplicações, aparece sempre que a gaveta aparece e mantém a gaveta aberta enquanto o seu painel estiver aberto. Arraste-o de volta para a barra para o repor.

Se preferir escolher a partir de um menu, _Appearance > Menu Bar_ tem a posição e _Background_ escolhe como a barra é desenhada: _Opaque_, _Glassy_ (transparente, com o que está atrás desfocado) ou _Clear_.

As mesmas coisas têm comandos, que é o que quer para uma configuração com [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Para adicionar ou remover um widget por completo, use os comandos de plugin. `omarchy plugin list` imprime todos os widgets que a shell conhece, com o seu id, e depois:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Ocultar a barra

`Super + Shift + Space` desliga a barra e volta a ligá-la. Os painéis e as teclas de atalho continuam a funcionar; só recupera os píxeis. Também está no menu em _Appearance > Menu Bar > Hide_.

## O ficheiro de configuração

Tudo fica guardado em `~/.config/omarchy/shell.json`, na chave `bar`. Aqui está uma versão reduzida:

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

Cada widget é uma entrada num dos cinco arrays de esquema e as suas definições ficam inline nessa entrada. Não há um ficheiro de definições separado nem um subobjeto `config`. O `format`, o `formatAlt` (para o qual o clique direito alterna) e o `verticalFormat` do relógio vivem todos ali mesmo em `{ "id": "omarchy.clock" }`.

`center` é a caixa no meio da barra: tudo o que está nela fica centrado no ecrã como um grupo. `centerBegin` e `centerEnd` pendem de cada lado da caixa, e é assim que o relógio fica mesmo no centro, mesmo quando o tempo e o indicador de atualização vêm e vão. Coloque mais do que um widget em `center` e eles ficam centrados juntos; deixe-o vazio e `centerBegin` e `centerEnd` encontram-se no meio da barra.

Uma regra que vale a pena interiorizar: **a partir do momento em que tem o seu próprio `shell.json`, é esse que conta**. Até personalizar alguma coisa, a shell lê o ficheiro predefinido do Omarchy. No momento em que arrasta um widget, executa `omarchy bar` ou edita o ficheiro você mesmo, ele passa a ser seu. O Omarchy não funde as suas predefinições no seu ficheiro, por isso os novos widgets predefinidos em futuras versões do Omarchy não aparecerão automaticamente na sua barra. `omarchy bar defaults` repõe o esquema fornecido sempre que quiser começar do zero.

O mesmo ficheiro também guarda os seus tempos de inatividade ao nível superior, fora da chave `bar`. Consulte [inatividade](16-toggles-idle-screensaver.md#idle).
