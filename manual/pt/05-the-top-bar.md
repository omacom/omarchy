# A Barra Superior

A faixa ao longo do topo do teu ecrã é a barra do Omarchy. Não é uma barra de estado aparafusada por cima, mas parte da shell do Omarchy, o único processo Quickshell de longa duração que também desenha o menu, as notificações, os popups OSD e o ecrã de bloqueio. É por isso que o tema combina na perfeição com tudo o resto e que um painel abre instantaneamente em vez de lançar uma nova aplicação.

É também a única peça do ambiente de trabalho que está sempre no ecrã, por isso vale a pena saber o que fazem todos aqueles glifos pequeninos.

## O que traz por predefinição

A barra tem três secções. À esquerda fica o logótipo do Omarchy (o lançador do menu) e os indicadores de áreas de trabalho. Ao centro tens os indicadores de estado, o relógio, o Elsewhen (um relógio mundial), o tempo e um distintivo de atualização do Omarchy. À direita: a área de notificação do sistema, a disposição do teclado (quando está configurada mais do que uma disposição ou método de introdução), agentes, bluetooth, áudio, rede, ecrã e energia.

Alguns deles só aparecem quando têm alguma coisa a dizer. A disposição do teclado só aparece se tiveres configurado mais do que uma disposição ou método de introdução. O distintivo de atualização só aparece quando há uma atualização do Omarchy à espera. Mais dois widgets ficam à direita e só aparecem quando se aplicam: um widget de câmara enquanto a tua webcam estiver a ser utilizada, com gama, contraste e saturação para a imagem dela, e um widget Shure MV7+ enquanto esse microfone estiver ligado.

## Clicar por aí

Quase todos os widgets fazem alguma coisa com o clique esquerdo, direito e do meio, e vários respondem ao deslocamento. Esta é a parte que escapa às pessoas — é nos botões direito e do meio que se esconde muita da parte boa.

| Widget | Esquerdo | Direito | Meio / deslocamento |
| --- | --- | --- | --- |
| Menu | Menu do Omarchy | Novo terminal | — |
| Áreas de trabalho | Focar essa área de trabalho neste monitor | — | Deslocamento: área de trabalho seguinte/anterior |
| Relógio | Popup de calendário | Alternar o formato da etiqueta | Meio: seletor de fuso horário |
| Relógio mundial | Painel do relógio mundial | Atualizar | Meio: atualizar |
| Tempo | Popup de previsão | Tempo completo como notificação | Meio: atualizar |
| Áudio | Painel de áudio | Silenciar | Meio: painel · deslocamento: volume |
| Microfone | Silenciar o microfone | — | Meio: painel de áudio · deslocamento: volume de entrada |
| Rede | Painel de rede | — | — |
| Bluetooth | Painel Bluetooth | Ligar/desligar o rádio | — |
| Ecrã | Painel de ecrã | — | Deslocamento: brilho |
| Energia | Painel de energia | Mostrar/ocultar a percentagem da bateria | — |
| Multimédia | Reproduzir/pausar | Popup da capa | Meio: seguinte · deslocamento: anterior/seguinte |
| Agentes | Painel de agentes | Lançar o teu agente | Meio: atualizar a utilização |
| Área de notificação | Passar o cursor para revelar a gaveta | Clique direito no chevron para gerir | — |
| Atualização do Omarchy | Executar a atualização | — | — |

Nem tudo o que está nessa tabela está na tua barra de origem. O widget de multimédia (MPRIS a reproduzir agora, com faixa e artista em deslocamento) e o widget de microfone estão ambos integrados, mas desligados por predefinição — adiciona-os se os quiseres, como descrito abaixo.

## Os painéis

Clicar num ícone da barra abre um painel, que é um popup a sério com controlos deslizantes, listas e navegação por teclado, e não uma simples dica. Cada um também tem uma tecla de atalho, para nunca teres de acertar num glifo de 16 píxeis:

| Hotkey | Painel |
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

Os painéis não são meros mostradores. É neles que fazes realmente as coisas:

- **Áudio** tem um controlo deslizante de volume principal, um seletor de dispositivo de saída e um misturador por aplicação, para poderes baixar só aquele separador do browser sem mexer em tudo o resto.
- **Rede** procura redes Wi-Fi, mostra a intensidade do sinal, estabelece a ligação e permite-te escolher um fornecedor de DNS.
- **Bluetooth** lista os teus dispositivos, com ligar/desligar e níveis de bateria.
- **Energia** mostra a carga, a capacidade e a saúde da tua bateria, traça gráficos das últimas 24 horas do nível da bateria e do tempo ligado à corrente (passa o cursor sobre uma hora para veres o que ela consumiu), juntamente com o teu tempo de ecrã ligado, mostra quanta bateria a última suspensão consumiu, limita o carregamento para poupar a bateria (com um carregamento pontual até aos 100% para quando viajas) e muda os perfis de energia (memoriza uma escolha separada para bateria e para AC).
- **Ecrã** mostra um monitor de cada vez, com o respetivo brilho, tamanho do texto, escala, resolução e taxa de atualização. Com mais do que um ecrã, um mapa abaixo mostra-os todos com os tamanhos relativos de cada um: arrasta um para junto de outro para os dispores, clica com o botão direito num para o rodares, ou muda toda a configuração entre Estender e Espelhar. Consulta [monitores](33-monitors.md) para conheceres a história mais a fundo.
- **Relógio** abre uma grelha mensal com números de semana ISO e navegação entre meses.
- **Relógio mundial** mantém uma linha por cidade, com o tempo dela e a forma como o dia dela está a correr. A pesquisa encontra localidades, além de fusos horários, por isso Fort Lauderdale é Fort Lauderdale e não Nova Iorque. Se a linha no topo indicar a cidade errada, clica nela e diz onde estás; escolhe um sítio noutro fuso horário e o relógio do sistema também se muda para lá, o que dá jeito quando viajas. Passa o cursor sobre uma cidade e clica no botão da pessoa para dizeres quem vive lá — nomes simples, ou identificadores do GitHub com `@` para trazeres também as caras deles.

Todos os painéis aceitam tanto o teclado como o rato: as setas movem, Return ativa, Tab passa para o painel vizinho e Escape fecha.

`Super + Ctrl + 1-9` conta os painéis da esquerda para a direita na secção da direita, e salta a área de notificação, uma vez que ela não tem painel próprio. Assim, o número corresponde ao ícone para o qual apontarias.

### Tailscale e Dropbox

Mais dois widgets aparecem na barra só depois de instalares o serviço correspondente em **Instalar → Serviço**, e vale a pena conheceres os dois, porque fazem mais do que reportar o estado.

O painel **Tailscale** liga e desliga a tailnet, muda de conta e escolhe um nó de saída (as tuas próprias máquinas e as regiões Mullvad aparecem ambas nessa lista). Também explora as tuas máquinas — e, com uma selecionada, `s` envia-lhe ficheiros através do Taildrop, que é a forma mais rápida de passares um ficheiro para o teu telemóvel ou para outro portátil. `c` copia o IP da máquina, `n` o nome dela e `d` o nome DNS completo dela. Também há um botão de envio em cada linha de máquina, se preferires clicar. A mesma coisa a partir do terminal é `omarchy tailscale send <machine> [file...]`.

O painel **Dropbox** trata do início de sessão, mostra quanto armazenamento já utilizaste e lista os ficheiros sincronizados recentemente.

Ao removeres qualquer um dos serviços, o widget correspondente sai outra vez da barra.

## Indicadores

O pequeno grupo ao centro é o widget de indicadores. São glifos de estado para modos que ativaste: não incomodar, luz noturna, um [lembrete](09-reminders.md) em fila, uma gravação de ecrã ativa e manter acordado, além de avisos vermelhos enquanto o sudo sem palavra-passe ou o [início de sessão sem palavra-passe](48-security.md#passwordless-login) estiverem ligados. Acendem quando o modo está ativo e, de resto, mantêm-se fora do caminho — passa o cursor mesmo ao lado deles, onde ficariam os inativos, para espreitares esses. Clicar num indicador liga ou desliga esse modo. Há mais um que é só de estado: uma sessão remota acende a vermelho enquanto alguém estiver ligado a esta máquina através do gliff.

Se preferires que estejam sempre visíveis, define `alwaysShow` como `true` no widget. E se só te interessarem alguns deles, lista os que queres em `items`: `["Dnd", "Reminder", "NightLight"]`. Podes ter mais do que um widget de indicadores, para secções diferentes mostrarem subconjuntos diferentes.

## Reorganizar a barra

A barra configura-se a si própria. Não tens de abrir um ficheiro de configuração para moveres coisas.

Agarra num pedaço vazio da barra à volta do centro e arrasta-o em direção a outra extremidade do ecrã, e a barra muda-se para lá — esquerda, direita, topo ou fundo funcionam todos, e todos os widgets se adaptam (as barras verticais recorrem a formas compactas, só com ícones). Um clique sem largar inicia o mesmo arrasto. Faz duplo clique com o botão esquerdo nesse mesmo espaço vazio para fazeres o fundo da barra passar de transparente para vítreo e para opaco. E arrasta qualquer widget para o reordenares ou para o atirares para outra secção; os outros widgets afastam-se para abrirem espaço onde ele vai ficar.

O meio da barra é uma caixa: tudo o que está nela fica centrado como um único grupo, e os widgets de um lado e do outro pendem das extremidades dela. Enquanto arrastas um widget, a caixa aparece como um contorno, ou como uma linha ao longo da barra quando está vazia, e podes largar dentro dela ou ao lado dela. Quando uma largada ficaria dentro da caixa, a caixa cresce para acolher o widget.

Um widget que queres ter por perto, mas nem sempre à vista, pode ir para a gaveta da área de notificação: arrasta-o para cima da área de notificação e a gaveta abre-se para o receber. Ele fica lá, depois dos ícones das aplicações, aparece sempre que a gaveta aparece e mantém a gaveta aberta enquanto o painel dele estiver aberto. Arrasta-o de volta para a barra para o repores.

Se preferires escolher a partir de um menu, **Aparência → Barra de Menu** tem a posição, e **Fundo da Barra** escolhe a forma como a barra é desenhada: **Barra Opaca**, **Barra Vítrea** (transparente, com o que está atrás desfocado) ou **Barra Transparente**.

As mesmas coisas têm comandos, que é o que queres para uma configuração de [dotfiles](31-dotfiles.md):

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

## Ocultar a barra

`Super + Shift + Space` oculta a barra e volta a mostrá-la sem matar a shell — os painéis e as teclas de atalho continuam a funcionar, só recuperas os píxeis. Também está no menu, em **Aparência → Barra de Menu → Ocultar Barra**.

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

Cada widget é uma entrada num dos cinco arrays de disposição, e as definições dele ficam inline nessa entrada — não há um ficheiro de definições separado nem um subobjeto `config`. O `format`, o `formatAlt` (para onde o clique direito alterna) e o `verticalFormat` do relógio vivem todos ali mesmo, em `{ "id": "omarchy.clock" }`.

`center` é a caixa no meio da barra: tudo o que está nela fica centrado no ecrã como um único grupo. `centerBegin` e `centerEnd` pendem de cada lado da caixa, e é assim que o relógio fica mesmo ao centro, mesmo com o tempo e o distintivo de atualização a irem e virem. Coloca mais do que um widget em `center` e eles ficam centrados em conjunto; deixa-o vazio e `centerBegin` e `centerEnd` encontram-se no meio da barra.

Uma regra que vale a pena interiorizares: **a partir do momento em que tens o teu próprio `shell.json`, ele é canónico**. Até personalizares alguma coisa, a shell lê o ficheiro predefinido do Omarchy. No momento em que arrastas um widget, executas `omarchy bar` ou editas tu o ficheiro, ele passa a ser teu — não há fusão profunda, por isso os novos widgets predefinidos em futuras versões do Omarchy não vão aparecer automaticamente na tua barra. `omarchy bar defaults` repõe a disposição de origem sempre que quiseres começar do zero.

O mesmo ficheiro também guarda os teus tempos de inatividade ao nível superior, fora da chave `bar`: `idle.screensaver` e `idle.lock`, ambos em segundos desde que ficaste inativo. Assim, a proteção de ecrã predefinida entra aos 150 segundos e o bloqueio aos 300.
