# A Barra Superior

A faixa ao longo do topo do ecrã é a barra Omarchy. Não é uma barra de estado acrescentada à pressa, mas parte da shell Omarchy, o único processo Quickshell de longa duração que também desenha o menu, as notificações, as janelas emergentes OSD e o ecrã de bloqueio. É por isso que combina na perfeição com o tema de tudo o resto e que um painel abre instantaneamente em vez de lançar uma nova aplicação.

É também a única parte do ambiente de trabalho que está sempre no ecrã, por isso vale a pena saber o que fazem todos aqueles pequenos glifos.

## O que contém por predefinição

A barra tem três secções. À esquerda fica o logótipo Omarchy (o lançador do menu) e os indicadores das áreas de trabalho. Ao centro tem os indicadores de estado, o relógio, o Elsewhen (um relógio mundial), a meteorologia e o distintivo de atualização do Omarchy. À direita: a área de notificação do sistema, a disposição do teclado (quando está configurada mais do que uma disposição ou método de entrada), os agentes, o bluetooth, a rede, o áudio, o ecrã e a energia.

Alguns deles só aparecem quando têm algo a dizer. A disposição do teclado aparece apenas se tiver configurado mais do que uma disposição ou método de entrada. O distintivo de atualização aparece apenas quando há uma atualização do Omarchy à espera.

## Clicar por aí

Quase todos os widgets fazem algo com o clique esquerdo, direito e do meio, e vários respondem à deslocação. É esta a parte que escapa a muita gente — é nos botões direito e do meio que se esconde muita da parte boa.

| Widget | Esquerdo | Direito | Meio / deslocação |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Novo terminal | — |
| Áreas de trabalho | Focar essa área de trabalho neste monitor | — | Deslocação: área de trabalho seguinte/anterior |
| Relógio | Janela emergente do calendário | Alternar ciclicamente o formato da etiqueta | Meio: seletor de fuso horário |
| Relógio mundial | Painel do relógio mundial | Atualizar | Meio: atualizar |
| Meteorologia | Janela emergente da previsão | Meteorologia completa como notificação | Meio: atualizar |
| Áudio | Painel de áudio | Silenciar | Meio: painel · deslocação: volume |
| Microfone | Silenciar o microfone | — | Meio: painel de áudio · deslocação: volume de entrada |
| Rede | Painel de rede | — | — |
| Bluetooth | Painel Bluetooth | Ligar/desligar o rádio | — |
| Ecrã | Painel de ecrã | — | Deslocação: brilho |
| Energia | Painel de energia | Alternar a percentagem da bateria | — |
| Multimédia | Reproduzir/pausa | Janela emergente da capa do álbum | Meio: seguinte · deslocação: anterior/seguinte |
| Agentes | Painel de agentes | Lançar o seu agente | Meio: atualizar a utilização |
| Área de notificação | Passar o cursor para revelar a gaveta | Clicar com o botão direito na seta para gerir | — |
| Atualização Omarchy | Executar a atualização | — | — |

Nem tudo o que está nessa tabela vem na barra de origem. O widget de multimédia (MPRIS a reproduzir agora, com a faixa e o artista em texto deslizante) e o widget de microfone estão ambos integrados, mas desativados por predefinição — adicione-os se os quiser, como descrito abaixo.

## Os painéis

Clicar num ícone da barra abre um painel, que é uma janela emergente a sério, com controlos deslizantes, listas e navegação por teclado, e não uma simples dica. Cada um tem também uma tecla de atalho, para nunca ter de apontar a um glifo de 16 pixels:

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

Os painéis não são meros mostradores. É neles que faz realmente as coisas:

- **Áudio** tem um controlo deslizante do volume principal, um seletor do dispositivo de saída e um misturador por aplicação, para poder baixar o volume daquele separador do browser sem tocar em tudo o resto.
- **Rede** procura redes Wi-Fi, mostra a intensidade do sinal, estabelece a ligação e permite escolher um fornecedor de DNS.
- **Bluetooth** lista os seus dispositivos com ligar/desligar e níveis de bateria.
- **Energia** mostra estatísticas da bateria, representa em gráfico as últimas 24 horas do nível da bateria e do tempo ligado à corrente (passe o cursor sobre uma hora para ver o que consumiu) juntamente com o tempo de ecrã ligado, limita o carregamento para poupar a bateria, muda os perfis de energia (recorda uma escolha separada para bateria e para AC) e apresenta algumas informações do sistema.
- **Ecrã** inclui um controlo deslizante do brilho, o tamanho do texto, predefinições de escala dos monitores e — quando tem mais do que um ecrã — controlos por monitor. Consulte [monitores](33-monitors.md) para a história mais aprofundada.
- **Relógio** abre uma grelha mensal com os números das semanas ISO e navegação entre meses.
- **Relógio mundial** mantém uma linha por cidade, com a meteorologia respetiva e como lhe está a correr o dia. A pesquisa encontra localidades, bem como fusos horários, por isso Fort Lauderdale é Fort Lauderdale e não Nova Iorque. Se a linha no topo indicar a cidade errada, clique nela e diga onde está; escolha um local noutro fuso horário e o relógio do sistema também se muda para lá, o que dá jeito quando viaja. Passe o cursor sobre uma cidade e clique no botão da pessoa para dizer quem vive lá — nomes simples, ou identificadores do GitHub com `@` para trazer também as caras deles.

Todos os painéis aceitam o teclado, bem como o rato: as setas movem, Return ativa, Tab passa para o painel vizinho e Escape fecha.

`Super + Ctrl + 1-9` conta os painéis da esquerda para a direita na secção da direita, ignorando a área de notificação, já que esta não tem um painel próprio. Assim, o número corresponde ao ícone para o qual apontaria.

### Tailscale e Dropbox

Surgem mais dois widgets na barra apenas depois de instalar o serviço correspondente em **Instalar → Serviço**, e vale a pena conhecer ambos, porque fazem mais do que indicar o estado.

O painel **Tailscale** liga e desliga a tailnet, alterna entre contas e escolhe um nó de saída (tanto as suas próprias máquinas como as regiões Mullvad aparecem nessa lista). Também permite percorrer as suas máquinas — e, com uma selecionada, `s` envia-lhe ficheiros através do Taildrop, que é a forma mais rápida de mover um ficheiro para o telemóvel ou para outro portátil. `c` copia o IP da máquina, `n` o seu nome e `d` o seu nome DNS completo. Há também um botão de envio em cada linha de máquina, se preferir clicar. A mesma coisa a partir do terminal é `omarchy tailscale send <machine> [file...]`.

O painel **Dropbox** trata do início de sessão, mostra quanto armazenamento já utilizou e lista os ficheiros sincronizados recentemente.

Remover qualquer um dos serviços volta a retirar o respetivo widget da barra.

## Indicadores

O pequeno grupo ao centro é o widget de indicadores. São glifos de estado para os modos que ativou: não incomodar, luz noturna, um [lembrete](09-reminders.md) em fila, uma gravação de ecrã ativa e manter acordado, além de avisos enquanto o sudo sem palavra-passe estiver ativo ou alguém estiver ligado a uma sessão remota. Acendem-se quando o modo está ativo e, caso contrário, mantêm-se discretos — passe o cursor mesmo ao lado deles, onde estariam os inativos, para espreitar esses. Clicar num indicador alterna esse modo. Há mais um que é apenas de estado: uma sessão remota acende-se a vermelho enquanto alguém estiver ligado a esta máquina através do gliff.

Se preferir que estejam sempre visíveis, defina `alwaysShow` como `true` no widget. E se só lhe interessarem alguns, liste os que quer em `items`: `["Dnd", "Reminder", "NightLight"]`. Pode ter mais do que um widget de indicadores, para que secções diferentes mostrem subconjuntos diferentes.

## Reorganizar a barra

A barra configura-se a si própria. Não tem de abrir um ficheiro de configuração para mover coisas.

Agarre um pedaço vazio da barra à volta do centro e arraste-o na direção de outra extremidade do ecrã, e a barra muda-se para lá — esquerda, direita, topo ou fundo, tudo funciona, e todos os widgets se adaptam (as barras verticais recorrem a formas compactas, só com ícones). Clicar e manter premido inicia o mesmo arrastamento. Faça duplo clique com o botão esquerdo nesse mesmo espaço vazio para alternar ciclicamente o fundo da barra entre transparente, vítreo e opaco. E arraste qualquer widget para o reordenar ou para o atirar para outra secção; os outros widgets afastam-se para abrir espaço onde ele vai ficar.

O meio da barra é uma caixa: o que estiver dentro dela fica centrado como um único grupo, e os widgets de cada lado ficam encostados às suas extremidades. Enquanto arrasta um widget, a caixa aparece como um contorno, ou como uma linha ao longo da barra quando está vazia, e pode largar dentro dela ou ao lado dela. Quando a largada for cair na caixa, esta cresce para acolher o widget.

Um widget que queira por perto, mas nem sempre visível, pode ir para a gaveta da área de notificação: arraste-o para cima da área de notificação e a gaveta abre-se para o receber. Fica lá, depois dos ícones das aplicações, aparece sempre que a gaveta aparece e mantém a gaveta aberta enquanto o seu painel estiver aberto. Arraste-o de volta para a barra para o repor.

Se preferir escolher a partir de um menu, **Aparência → Barra de Menu** tem a posição, e **Fundo da Barra** escolhe como a barra é desenhada: **Barra Opaca**, **Barra Vítrea** (transparente, com o que está atrás desfocado) ou **Barra Transparente**.

As mesmas coisas têm comandos, que é o que quer para uma configuração com [dotfiles](31-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Para adicionar ou remover um widget por completo, utilize os comandos de plugins. `omarchy plugin list` imprime todos os widgets que a shell conhece, com o respetivo id, e depois:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Esconder a barra

`Super + Shift + Space` desliga e volta a ligar a barra sem terminar a shell — os painéis e as teclas de atalho continuam a funcionar, só recupera os pixels. Também está no menu em **Aparência → Barra de Menu → Esconder Barra**.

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

Cada widget é uma entrada num dos cinco arrays da disposição, e as suas definições ficam incorporadas nessa entrada — não há um ficheiro de definições separado nem um subobjeto `config`. O `format`, o `formatAlt` (para o qual o clique com o botão direito alterna ciclicamente) e o `verticalFormat` do relógio vivem todos ali mesmo, em `{ "id": "omarchy.clock" }`.

`center` é a caixa no meio da barra: tudo o que lá está fica centrado no ecrã como um único grupo. `centerBegin` e `centerEnd` ficam de cada lado da caixa, e é assim que o relógio se mantém mesmo ao centro, mesmo quando a meteorologia e o distintivo de atualização aparecem e desaparecem. Coloque mais do que um widget em `center` e eles ficam centrados em conjunto; deixe-o vazio e `centerBegin` e `centerEnd` encontram-se no meio da barra.

Há uma regra que vale a pena interiorizar: **a partir do momento em que tem o seu próprio `shell.json`, ele é canónico**. Até personalizar alguma coisa, a shell lê o ficheiro predefinido do Omarchy. No instante em que arrasta um widget, executa `omarchy bar` ou edita o ficheiro por si próprio, ele é seu — não há fusão profunda, por isso os novos widgets predefinidos em futuras versões do Omarchy não aparecerão automaticamente na sua barra. `omarchy bar defaults` repõe a disposição de origem sempre que quiser recomeçar do zero.

O mesmo ficheiro também guarda os tempos de inatividade ao nível superior, fora da chave `bar`: `idle.screensaver` e `idle.lock`, ambos em segundos desde que entrou em inatividade. Assim, a proteção de ecrã predefinida entra em ação aos 150 segundos e o bloqueio aos 300.
