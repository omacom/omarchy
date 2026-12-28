# A barra superior

A faixa ao longo da parte superior da sua tela é a barra superior. Ela mostra seus espaços de trabalho, o relógio e o estado do som, da rede, da bateria e do resto, e cada ícone nela abre um painel onde você altera essas coisas. É o único pedaço da área de trabalho que está sempre na tela, então vale a pena saber o que todos aqueles glifinhos fazem.

A barra superior faz parte do shell do Omarchy, o único programa que também desenha o menu, as notificações, os pop-ups de volume e brilho e a tela de bloqueio. É por isso que ela combina perfeitamente com todo o resto e por que um painel abre instantaneamente em vez de iniciar um novo aplicativo.

## O que há nela por padrão

A barra superior tem três seções:

- **Esquerda:** o logotipo do Omarchy (que abre o menu do Omarchy) e os indicadores de espaço de trabalho.
- **Centro:** os [indicadores](#indicators) de status, o relógio, o Elsewhen (um relógio mundial), o clima e um selo de atualização do Omarchy.
- **Direita:** a bandeja do sistema (ícones de aplicativos em execução), o layout do teclado, agentes, bluetooth, áudio, rede, tela e energia.

![A esquerda da barra superior: o logotipo do Omarchy e os números dos espaços de trabalho](images/top-bar-left.webp)
![O centro da barra superior: indicadores de status, o relógio, o relógio mundial e o clima](images/top-bar-center.webp)

![A direita da barra superior: a bandeja, depois agentes, bluetooth, áudio, tela, rede e energia](images/top-bar-right.webp)

Alguns deles só aparecem quando têm algo a dizer:

- O layout do teclado aparece apenas se você configurou mais de um layout ou método de entrada.
- O selo de atualização aparece apenas quando há uma atualização do Omarchy aguardando.
- Um widget de câmera aparece à direita enquanto sua webcam estiver em uso, com gama, contraste e saturação para a imagem dela.
- Um widget Shure MV7+ aparece à direita enquanto esse microfone estiver conectado.

## Clicando por aí

Quase todo widget faz algo com clique esquerdo, direito e do meio, e vários respondem à rolagem. Essa é a parte que as pessoas perdem: é nos botões direito e do meio que boa parte das coisas boas se esconde.

| Widget | Esquerdo | Direito | Meio / rolagem |
| --- | --- | --- | --- |
| Menu | Menu do Omarchy | Novo terminal | — |
| Espaços de trabalho | Focar aquele espaço de trabalho neste monitor | — | Rolagem: espaço de trabalho seguinte/anterior |
| Relógio | Pop-up do calendário | Alternar o formato do rótulo | Meio: seletor de fuso horário |
| Relógio mundial | Painel do relógio mundial | Atualizar | Meio: atualizar |
| Clima | Pop-up da previsão | Clima completo como notificação | Meio: atualizar |
| Áudio | Painel de áudio | Silenciar | Meio: painel · rolagem: volume |
| Microfone | Silenciar o microfone | — | Meio: painel de áudio · rolagem: volume de entrada |
| Rede | Painel de rede | — | — |
| Bluetooth | Painel Bluetooth | Alternar o rádio | — |
| Tela | Painel de tela | — | Rolagem: brilho |
| Energia | Painel de energia | Alternar a porcentagem da bateria | — |
| Mídia | Reproduzir/pausar | Pop-up da arte da capa | Meio: seguinte · rolagem: anterior/seguinte |
| Agentes | Painel de agentes | Iniciar seu agente | Meio: atualizar o uso |
| Bandeja | Passar o mouse para revelar a gaveta | Clique direito no chevron para gerenciar | — |
| Atualização do Omarchy | Executar a atualização | — | — |

Nem tudo nessa tabela está na sua barra superior de fábrica. O widget de mídia (o que está tocando agora, com faixa e artista em rolagem) e o widget de microfone já vêm integrados, mas desativados por padrão. Adicione-os se quiser, como descrito em [reorganizar a barra](#rearranging-the-bar).

## Os painéis

Clicar em um ícone na barra superior abre um painel, que é um pop-up de verdade, com controles deslizantes, listas e navegação pelo teclado, e não uma dica de ferramenta. Cada um também tem uma tecla de atalho, então você nunca precisa mirar em um glifo de 16 pixels:

| Tecla de atalho | Painel |
| --- | --- |
| `Super + Ctrl + A` | Áudio |
| `Super + Ctrl + N` | Rede |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Tela |
| `Super + Ctrl + P` | Energia |
| `Super + Ctrl + Alt + D` | Calendário |
| `Super + Ctrl + Alt + E` | Relógio mundial |
| `Super + Ctrl + X` | Agentes |
| `Super + Ctrl + 1-9` | Alternar o enésimo painel na seção da direita |

Bluetooth, Áudio, Tela e Energia também estão no menu do Omarchy em _Configuração > Hardware_, e o Wi-Fi em _Configuração > Rede_, cada um enquanto seu ícone estiver na barra.

Os painéis não são só leituras. É neles que você realmente faz a coisa:

- **Áudio** tem um controle deslizante de volume principal, um seletor de dispositivo de saída e um mixer por aplicativo, para você abaixar aquela única aba do navegador sem mexer em todo o resto.
- **Rede** faz varredura por Wi-Fi, mostra a intensidade do sinal, conecta e permite escolher um provedor de DNS.
- **Bluetooth** lista seus dispositivos com conectar/desconectar e níveis de bateria. Parear um novo é tratado em [som e Bluetooth](#sound-and-bluetooth).
- **Energia** mostra a carga, o tamanho e a saúde da sua bateria, e quanto de bateria a última suspensão usou. Ele registra em gráfico as últimas 24 horas de nível de bateria e tempo ligado à energia (passe o mouse sobre uma hora para ver o que ela usou) junto com seu tempo de tela ligada. Ele também limita o carregamento para poupar a bateria (com uma carga completa única até 100% para quando você viaja) e alterna perfis de energia (ele lembra uma escolha separada para bateria e AC).
- **Tela** mostra uma tela por vez, com seu brilho, tamanho do texto, escala, resolução e taxa de atualização. Com mais de uma tela, um mapa abaixo mostra todas em seus tamanhos relativos: arraste uma para perto de outra para organizá-las, clique com o botão direito em uma para girá-la, ou alterne toda a configuração entre Estender e Espelhar. Consulte [monitores](34-monitors.md) para mais informações.
- **Relógio** abre uma grade mensal com números de semana ISO e navegação entre meses.
- **Relógio mundial** mantém uma linha por cidade, com seu clima e como seu dia está indo. A busca encontra localidades além de fusos horários, então Fort Lauderdale é Fort Lauderdale e não Nova York. Se a linha no topo indicar a cidade errada, clique nela e diga onde você está. Escolha algum lugar em outro fuso horário e o relógio do sistema se move para lá também, o que é útil quando você viaja. Passe o mouse sobre uma cidade e clique no botão de pessoa para dizer quem mora lá: nomes simples, ou identificadores do GitHub com `@` para trazer os rostos deles junto.

Todo painel aceita o teclado além do mouse: as setas movem, `Return` ativa, `Tab` passa para o painel vizinho e `Esc` fecha.

`Super + Ctrl + 1-9` conta os painéis da esquerda para a direita na seção da direita, pulando a bandeja, já que ela não tem um painel próprio. Então o número corresponde ao ícone para o qual você apontaria.

### Tailscale e Dropbox

Mais dois widgets aparecem na barra superior somente depois que você instala o serviço correspondente em _Instalar > Serviço_, e ambos fazem mais do que informar o status. Consulte [aplicativos e serviços comerciais](22-commercial-apps-services.md) para os serviços em si.

O painel do **Tailscale** conecta e desconecta sua tailnet (a rede privada que o Tailscale cria com suas máquinas), alterna entre contas e escolhe um nó de saída, uma máquina por onde seu tráfego de internet sai (suas próprias máquinas e regiões do Mullvad aparecem nessa lista).

Ele também navega pelas suas máquinas. Com uma selecionada, `s` envia arquivos para ela pelo Taildrop, a transferência de arquivos do Tailscale, que é a maneira mais rápida de mover um arquivo para seu telefone ou outro laptop. `c` copia o IP da máquina, `n` seu nome e `d` seu nome DNS completo. Há também um botão de envio em cada linha de máquina, se você preferir clicar. A mesma coisa pelo terminal é `omarchy tailscale send <machine> [file...]`. Consulte [rede](36-networking.md) para mais informações.

O painel do **Dropbox** cuida do login, mostra quanto armazenamento você usou e lista arquivos sincronizados recentemente.

Remover qualquer um dos serviços tira seu widget de volta da barra superior.

## Som e Bluetooth

Dois painéis cobrem tudo sobre o que você ouve e o que ouve você: Áudio em `Super + Ctrl + A` e Bluetooth em `Super + Ctrl + B`. Ambos também abrem a partir de seus ícones na barra superior.

### Conectar fones de ouvido, alto-falantes, mouses e teclados Bluetooth

1. Coloque o dispositivo em modo de pareamento. Isso geralmente é um pressionamento longo no botão de ligar ou Bluetooth até uma luz piscar.
2. Abra o painel Bluetooth com `Super + Ctrl + B`. Ele faz a varredura assim que abre. Se o Bluetooth estiver desligado, ligue-o primeiro no painel.
3. Encontre o dispositivo em _DISPONÍVEIS_ e toque em _Parear_.

É isso. O dispositivo sobe para _CONECTADO_ e, a partir daí, reconecta sozinho quando é ligado por perto. Ele permanece no painel em _PAREADOS_ enquanto está longe, onde você pode _Conectar_ manualmente, _Desconectar_ ou _Esquecer_ para começar de novo.

Se o som continuar saindo do laptop depois que os fones conectarem, escolha-os como saída no painel de Áudio.

### Escolher por onde o som sai e entra

O painel de Áudio tem três partes:

- _SAÍDA_ tem o volume e todos os lugares para onde o som pode ir: alto-falantes do laptop, fones de ouvido, um monitor via HDMI, um alto-falante Bluetooth. Clique em um para enviar tudo para lá, incluindo o que já está tocando. AirPods com cancelamento de ruído também mostram aqui sua bateria e três modos de escuta: _Sem ruído_ bloqueia o mundo, _Adaptativo_ se ajusta a ele e _Transparente_ o deixa entrar.
- _ENTRADA_ faz o mesmo para microfones.
- _FONTES_ lista cada aplicativo que está emitindo som agora, com um volume próprio, para você abaixar uma aba do navegador ou um jogo sem mexer no resto. Ela só aparece enquanto algo está tocando.

No teclado, as teclas de volume e mudo fazem o que você espera, e `Alt` com aumentar ou diminuir o volume move em passos mais finos. `Shift + Mute` pula para a próxima saída, que é a maneira rápida de alternar entre alto-falantes e fones de ouvido. A tecla de silenciar o microfone silencia o microfone.

### Pelo terminal

| Comando | O que faz |
| --- | --- |
| `omarchy bluetooth status` | Se o Bluetooth está ligado e o que está conectado |
| `omarchy bluetooth on`, `off`, `toggle` | O rádio Bluetooth, lembrado entre reinicializações |
| `omarchy bluetooth scan` | Procurar dispositivos próximos |
| `omarchy bluetooth pair "AirPods Pro"` | Parear, confiar e conectar um dispositivo, por nome ou endereço |
| `omarchy bluetooth connect`, `disconnect`, `forget` | O mesmo que os botões do painel |
| `omarchy audio output switch` | Pular para a próxima saída |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, ou `+1` e `-1` para passos finos |
| `omarchy audio input mute` | Silenciar ou reativar o microfone |

Se o som ou o Bluetooth pararem de funcionar de vez, consulte [solução de problemas](50-troubleshooting.md).

## Indicadores

O pequeno agrupamento no centro é o widget de indicadores. Eles são glifos de status para modos que você ativou: não perturbe, luz noturna, um [lembrete](13-reminders.md) na fila, uma gravação de tela ativa e manter acordado, além de avisos, vermelhos na maioria dos temas, enquanto o sudo sem senha ou o [login sem senha](49-security.md#passwordless-login) estiver ativado. Eles acendem quando o modo está ativo e, caso contrário, ficam fora do caminho. Passe o mouse logo ao lado deles, onde ficariam os inativos, e aqueles aparecem esmaecidos, para você clicar em um para ativá-lo sem saber sua tecla de atalho. Clicar em um ativo o desativa de novo. Mais um é só de status: uma sessão remota acende em vermelho enquanto alguém estiver conectado a esta máquina pelo gliff. Os modos em si são tratados em [alternâncias](16-toggles-idle-screensaver.md).

Enquanto o [Omarchy Dictation](15-text-extraction-dictation.md) está ouvindo, um microfone aparece na barra. Clique nele para parar a gravação e colar o texto.

Se você preferir que eles estejam sempre visíveis, defina `alwaysShow` como `true` na entrada `omarchy.indicators` em [o arquivo de configuração](#the-config-file). E se você só se importa com alguns deles, liste os que deseja em `items`: `["Dnd", "Reminder", "NightLight"]`. Você pode ter mais de um widget de indicadores, para que seções diferentes mostrem subconjuntos diferentes.

## Reorganizar a barra

Você não precisa abrir um arquivo de configuração para mover as coisas. Você faz isso com o mouse:

- **Mover a barra.** Pegue um trecho vazio da barra ao redor do centro e arraste-o em direção a outra borda da tela, e a barra se move para lá. Esquerda, direita, topo ou parte inferior, tudo funciona, e cada widget se adapta (barras verticais voltam para formas compactas só com ícones). Clicar e segurar inicia o mesmo arrasto.
- **Alterar seu fundo.** Clique duas vezes com o botão esquerdo nesse mesmo espaço vazio para alternar o fundo da barra de transparente para vítreo para opaco.
- **Mover um widget.** Arraste qualquer widget para reordená-lo ou jogá-lo em outra seção. Os outros widgets se afastam para abrir espaço onde ele vai pousar.

O meio da barra é uma caixa: o que estiver nela permanece centralizado como um grupo, e os widgets de cada lado dela pendem de suas bordas. Enquanto você arrasta um widget, a caixa aparece como um contorno, ou uma linha atravessando a barra quando está vazia, e você pode soltá-lo dentro dela ou ao lado dela. Quando um soltar pousaria na caixa, a caixa cresce para receber o widget.

Um widget que você quer por perto, mas nem sempre à vista, pode ir para a gaveta da bandeja: arraste-o para a bandeja, e a gaveta se abre para recebê-lo. Ele fica ali depois dos ícones dos aplicativos, aparece sempre que a gaveta aparece e mantém sua gaveta aberta enquanto seu painel estiver aberto. Arraste-o de volta para a barra para colocá-lo de volta.

Se você preferir escolher em um menu, _Aparência > Barra de menu_ tem a posição, e _Fundo_ escolhe como a barra é desenhada: _Opaco_, _Vítreo_ (transparente, com o que está atrás desfocado) ou _Transparente_.

As mesmas coisas têm comandos, que é o que você quer para uma configuração de [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Para adicionar ou remover um widget por completo, use os comandos de plugin. `omarchy plugin list` imprime todos os widgets que o shell conhece, com seu id, e então:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Uma barra de tarefas ou uma barra de menu

Mais três widgets vêm integrados e desativados por padrão, para uma barra que funciona como a do computador de onde você veio. Eles aparecem em uma barra ao longo do topo ou da parte inferior.

| Widget | O que é | Como ativar |
| --- | --- | --- |
| Lista de janelas | As janelas do espaço de trabalho por ícone e título. Clique em uma para focá-la, ou para minimizar aquela em que você está; clique do meio a fecha | `omarchy plugin enable omarchy.window-list` |
| Barra de menu | Menus para o aplicativo em que você está e suas janelas, e um para o sistema quando o menu do Omarchy não está na barra | `omarchy plugin enable omarchy.menu-bar` |
| Título da tela | A versão do Omarchy e a memória livre | `omarchy plugin enable omarchy.screen-title` |

A lista de janelas e a barra de menu também trazem de volta janelas minimizadas. Sem nenhuma das duas, um dock desativado aparece enquanto uma janela está minimizada.

O menu do Omarchy pode trazer uma palavra ao lado de seu logotipo, como Start:

```bash
omarchy bar set omarchy.menu label Start
```

O menu abre no meio da tela. Para fazê-lo abrir encostado em seu botão, como um menu iniciar faz:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Ocultar a barra

`Super + Shift + Space` desliga a barra e a liga de volta. Os painéis e as teclas de atalho continuam funcionando, você só recupera os pixels. Isso também está no menu em _Aparência > Barra de menu > Ocultar_.

## O arquivo de configuração

Tudo isso fica armazenado em `~/.config/omarchy/shell.json`, na chave `bar`. Aqui está uma versão reduzida:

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

Cada widget é uma entrada em um dos cinco arrays de layout, e suas configurações ficam inline nessa entrada. Não há um arquivo de configurações separado nem um subobjeto `config`. O `format`, o `formatAlt` (para onde o clique direito alterna) e o `verticalFormat` do relógio vivem todos ali em `{ "id": "omarchy.clock" }`.

`center` é a caixa no meio da barra: tudo nela fica centralizado na tela como um grupo. `centerBegin` e `centerEnd` pendem de cada lado da caixa, que é como o relógio permanece bem no centro mesmo quando o clima e o selo de atualização vêm e vão. Coloque mais de um widget em `center` e eles ficam centralizados juntos; deixe-o vazio e `centerBegin` e `centerEnd` se encontram no meio da barra.

Uma regra que vale internalizar: **depois que você tem seu próprio `shell.json`, é ele que conta**. Até você personalizar qualquer coisa, o shell lê o arquivo padrão do Omarchy. No momento em que você arrasta um widget, executa `omarchy bar` ou edita o arquivo por conta própria, ele é seu. O Omarchy não mescla seus padrões no seu arquivo, então novos widgets padrão em versões futuras do Omarchy não aparecerão automaticamente na sua barra. `omarchy bar defaults` restaura o layout de fábrica sempre que você quiser começar do zero.

O mesmo arquivo também guarda seus tempos de ociosidade no nível superior, fora da chave `bar`. Consulte [ociosidade](16-toggles-idle-screensaver.md#idle).
