# Atalhos de Teclado

Esta é a referência para todos os atalhos que o Omarchy configura. Não precisa de os decorar: `Super + K` mostra todos os atalhos principais no ecrã (`Super + Alt + K` para os do Tmux e `Super + Ctrl + K` para os do Herdr). Se está a começar, leia primeiro [janelas e áreas de trabalho](08-navigation.md).

Super é a tecla Windows num teclado de PC e Command num teclado Mac.

## Como estão organizados os atalhos

Cada atalho está num plano, definido pelos seus modificadores, e cada plano tem uma função. É isso que impede os atalhos de se confundirem e significa que normalmente consegue adivinhar onde está cada coisa.

| Plano | O que vive ali | Exemplos |
| --- | --- | --- |
| `Super + key` | O sistema: janelas, áreas de trabalho, esquemas e menus principais | `Super + Space` Omarchy menu, `Super + W` close window, `Super + F` full screen |
| `Super + Shift + key` | Aplicações | `Super + Shift + B` browser, `Super + Shift + E` email, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Painéis e menus do sistema | `Super + Ctrl + A` audio, `Super + Ctrl + N` network, `Super + Ctrl + C` capture menu |
| `Super + Ctrl + Alt + key` | Ações rápidas e avisos | `Super + Ctrl + Alt + T` show time, `Super + Ctrl + Alt + B` battery, `Super + Ctrl + Alt + C` screenshot |

Adicionar `Alt` a um atalho dá-lhe uma variante da mesma coisa, nunca algo sem relação:

- `Super + Shift + B` abre o navegador; `Super + Shift + Alt + B` abre uma janela privada
- `Super + Shift + E` abre o e-mail; `Super + Shift + Alt + E` começa um novo
- `Super + F` passa a ecrã completo; `Super + Alt + F` passa a largura completa
- `Super + Ctrl + C` abre o menu de captura; `Super + Ctrl + Alt + C` ignora o menu e tira uma captura de ecrã

Ao adicionar um atalho:

1. Escolha o plano a partir do que ele faz, depois escolha a tecla.
2. Não desloque um atalho existente para arranjar espaço. Encontre uma tecla livre no plano certo.
3. Use `Alt` só para uma variante do atalho sem ele.

Alguns atalhos quebram estas regras porque são convenientes. `Shift` com uma seta ou `Tab` move ou inverte em vez de abrir uma aplicação, e `Print`, as teclas multimédia, `Alt + Tab` e `Ctrl + Alt + Del` funcionam como em todo o lado. São exceções, não padrões para copiar.

Se uma predefinição não lhe convier (por exemplo, se quer `Super + Shift + S` para capturas de ecrã como no Windows), reatribua-a em _Setup > Keyboard > Keybindings_ no menu Omarchy.

## Navegação

Consulte [janelas e áreas de trabalho](08-navigation.md) para um percurso por estes atalhos.

### Menus e ajuda

| Atalho | Função |
| --- | --- |
| `Super + Space` | Menu Omarchy (aplicações e tudo o resto) |
| `Super + Alt + Space` | Grelha de aplicações |
| `Super + D` | Começar ou parar de falar com o Omi (diga "stop" para terminar) |
| `Super + Escape` | Menu do sistema (suspender, reiniciar, etc.) |
| `Super + Ctrl + L` | Bloquear o computador |
| `Super + K` | Mostrar todos os atalhos |
| `Super + Alt + K` | Mostrar os atalhos do tmux |
| `Super + Ctrl + K` | Mostrar os atalhos do herdr |
| `Super + I` | Alternar o idioma de introdução (com mais de um esquema ou método de introdução) |
| `Super + Shift + I` | Voltar ao idioma de introdução anterior |

### Janelas e foco

| Atalho | Função |
| --- | --- |
| `Super + W` or `Super + Q` | Fechar a janela |
| `Ctrl + Alt + Del` | Fechar todas as janelas |
| `Super + M` | Minimizar a janela para a dock |
| `Super + T` | Alternar a janela entre mosaico/flutuante |
| `Super + J` | Alternar a posição da janela (horizontal/vertical) |
| `Super + O` | Alternar a passagem da janela para fixa e flutuante |
| `Super + F` | Passar a ecrã completo |
| `Super + Alt + F` | Passar a largura completa |
| `Super + Ctrl + F` | Passar a ecrã completo dentro da janela |
| `Super + Arrow` | Mover o foco para a janela na direção da seta, passando para o monitor desse lado no limite do ecrã |
| `Super + Shift + Arrow` | Trocar a janela com outra na direção da seta, incluindo uma no monitor desse lado |
| `Super + Left Mouse` | Arrastar a janela |
| `Super + Right Mouse` | Redimensionar a janela |
| `Alt + Tab` | Percorrer para a frente as janelas na área de trabalho ativa |
| `Alt + Shift + Tab` | Percorrer para trás as janelas na área de trabalho ativa |

### Esquemas

| Atalho | Função |
| --- | --- |
| `Super + L` | Percorrer os esquemas dwindle, floating e scrolling |
| `Super + Alt + L` | Percorrer os esquemas pela ordem inversa |

### Áreas de trabalho

| Atalho | Função |
| --- | --- |
| `Super + 1…9/0` | Saltar para uma área de trabalho específica (0 é 10) no monitor focado |
| `Super + Tab` | Saltar para a área de trabalho seguinte no monitor focado |
| `Super + Shift + Tab` | Saltar para a área de trabalho anterior no monitor focado |
| `Super + Ctrl + Tab` | Saltar para a área de trabalho onde estava antes no monitor focado |
| `Super + Shift + 1…9/0` | Mover a janela para uma área de trabalho no monitor focado |
| `Super + Shift + Alt + 1…9/0` | Mover a janela para uma área de trabalho no monitor focado sem a acompanhar |
| `Super + Scroll Wheel` | Percorrer as áreas de trabalho no monitor focado |
| `Super + S` | Alternar o scratchpad completo |
| `Super + Alt + S` | Mover a janela para o scratchpad completo |
| `Super + U` | Mostrar ou ocultar a área de trabalho dos agentes, onde os agentes trabalham fora do seu caminho |
| `Super + the key above Tab` (grave on US layouts) | Alternar a consola Quake |
| `Super + Shift + the key above Tab` (grave on US layouts) | Mover a janela para a consola Quake |

Num touchpad, os gestos de deslize com três e quatro dedos alternam áreas de trabalho, movem janelas e abrem o menu e a consola Quake; consulte [teclado, rato e trackpad](35-keyboard-mouse-trackpad.md) para os gestos.

### Monitores e zoom

| Atalho | Função |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Mover a janela para o monitor nessa direção |
| `Super + Shift + Alt + Arrows` | Mover a área de trabalho para o monitor nessa direção |
| `Ctrl + Alt + Tab` | Percorrer o foco para a frente pelos monitores |
| `Ctrl + Alt + Shift + Tab` | Percorrer o foco para trás pelos monitores |
| `Super + /` | Avançar pelas opções de escala do monitor |
| `Super + Alt + /` | Recuar pelas opções de escala do monitor |
| `Super + Ctrl + Z` | Ampliar o ecrã (repita para ampliar mais) |
| `Super + Ctrl + Alt + Z` | Reduzir totalmente o zoom do ecrã |

### Redimensionar janelas

| Atalho | Função |
| --- | --- |
| `Super + Minus` | Expandir a janela para a esquerda |
| `Super + Equal` | Encolher a janela para a esquerda |
| `Super + Shift + Minus` | Encolher a janela para cima |
| `Super + Shift + Equal` | Expandir a janela para baixo |
| `Super + Alt + Minus/Equal` | O mesmo redimensionamento em passos mais pequenos |
| `Super + Ctrl + Minus/Equal` | O mesmo redimensionamento em passos maiores |
| `Super + Alt + Home` | Guardar a largura da janela |
| `Super + Home` | Repor a largura guardada da janela |

O redimensionamento usa as duas teclas à direita do 0, seja o que for que o seu teclado imprima nelas: `-` e `=` em teclados dos EUA, `+` e `´` em dinamarquês e sueco, `+` e `\` em norueguês, `ß` e `´` em alemão, `'` e `¡` em espanhol e `-` e `^` em japonês (JIS). `Super + K` apresenta-as tal como o seu teclado as imprime. Em JIS, `Super + ^` é `Super + Equal`, ao passo que `Super + Shift + -` (que escreve `=`) é `Super + Shift + Minus`. A escala do monitor e o gestor de palavras-passe usam `/`; em esquemas que só escrevem `/` com Shift, como a maioria dos europeus, usam antes a tecla à esquerda do Shift direito (`-` em dinamarquês e alemão).

### Grupos de janelas

| Atalho | Função |
| --- | --- |
| `Super + G` | Alternar o agrupamento de janelas |
| `Super + Alt + G` | Retirar a janela do agrupamento |
| `Super + Alt + Tab` | Percorrer as janelas do agrupamento |
| `Super + Alt + Shift + Tab` | Percorrer para trás as janelas do agrupamento |
| `Super + Alt + Scroll Wheel` | Percorrer as janelas do agrupamento |
| `Super + Alt + 1/2/3/4/5` | Saltar para uma janela específica do agrupamento |
| `Super + Alt + Arrow` | Mover a janela para o agrupamento na direção da seta, incluindo uma no monitor desse lado |
| `Super + Ctrl + Left/Right` | Mover-se entre janelas dentro de um grupo em mosaico |

## Controlos do sistema

| Atalho | Função |
| --- | --- |
| `Super + Ctrl + A` | Painel de áudio |
| `Super + Ctrl + B` | Painel Bluetooth |
| `Super + Ctrl + N` | Painel Wi-Fi/rede |
| `Super + Ctrl + D` | Painel do ecrã |
| `Super + Ctrl + P` | Painel de energia |
| `Super + Ctrl + X` | Painel de agentes |
| `Super + Ctrl + Alt + D` | Painel do calendário |
| `Super + Ctrl + Alt + E` | Painel do relógio mundial |
| `Super + Ctrl + 1-9` | Alternar o painel da barra por posição |
| `Super + Ctrl + S` | Menu de partilha (via LocalSend) |
| `Super + Ctrl + C` | Menu de captura (captura de ecrã, gravação, seletor de cor) |
| `Super + Ctrl + O` | Menu de alternâncias |
| `Super + Ctrl + H` | Menu de hardware |
| `Super + Ctrl + E` | Seletor de emojis |
| `Super + Ctrl + .` | Transcodificar multimédia |
| `Super + Shift + Ctrl + A` | Iniciar o seu agente predefinido |
| `Power` key | Menu do sistema |
| `Copilot` key | Começar ou parar de falar com o Omi |

## Ajustes

| Atalho | Função |
| --- | --- |
| `Shift + Brightness Up` | Brilho máximo do ecrã |
| `Shift + Brightness Down` | Brilho mínimo do ecrã |
| `Alt + Brightness Up/Down` | Alterações precisas de 1% no brilho |
| `Alt + Volume Up/Down` | Alterações precisas de 1% no volume |
| `Keyboard Brightness Up/Down` | Retroiluminação do teclado mais forte/mais fraca |
| `Keyboard Backlight` | Percorrer os níveis de retroiluminação do teclado |
| `Ctrl + Brightness Up/Down` | Retroiluminação do teclado mais forte/mais fraca, em teclados sem teclas próprias |
| `Mic Mute` | Silenciar o microfone |
| `Shift + Mute` | Alternar a saída de áudio |
| `Touchpad Toggle` | Ligar ou desligar o touchpad |
| `Display` key | Percorrer o esquema da área de trabalho |
| `Alt + Play` | Faixa seguinte |
| `Alt + Shift + Play` | Faixa anterior |

## Iniciar aplicações

| Atalho | Função |
| --- | --- |
| `Super + Return` | Terminal |
| `Super + Alt + Return` | Terminal Tmux |
| `Super + Ctrl + Return` | Herdr (gestor de agentes) |
| `Super + Shift + Return` or `Super + Shift + B` | Navegador |
| `Super + Shift + Alt + B` | Navegador (privado/anónimo) |
| `Super + Shift + F` | Gestor de ficheiros |
| `Super + Shift + Alt + F` | Gestor de ficheiros no cwd do terminal |
| `Super + Shift + M` | Música (Spotify) |
| `Super + Shift + Alt + M` | Música (cliamp) |
| `Super + Shift + /` | Gestor de palavras-passe (1password) |
| `Super + Shift + Q` or `Calculator` key | Calculadora (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, depois de instalado) |
| `Super + Shift + T` | Atividade (btop) |
| `Super + Shift + N` | Editor (Plain, ou a sua predefinição escolhida) |
| `Super + Shift + C` | Calendário ([HEY](https://hey.com/)) |
| `Super + Shift + E` | E-mail ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | Novo e-mail ([HEY](https://hey.com/)) |
| `Super + Shift + A` | IA (ChatGPT) |
| `Super + Shift + Alt + A` | IA (Grok) |
| `Super + Shift + G` | Mensagens (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Mensagens (WhatsApp) |
| `Super + Shift + Ctrl + G` | Mensagens (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Escrita (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (nova publicação) |
| `Super + Shift + Y` | YouTube |

Altere ou adicione atalhos em _Setup > Keyboard > Keybindings_.

Na edição para a China, os atalhos para serviços que não funcionam na China continental apontam para os equivalentes locais: `Super + Shift + A` abre o DeepSeek, `Super + Shift + Alt + A` o Qwen, `Super + Shift + Y` o Bilibili, `Super + Shift + S` o Amap e `Super + Shift + X` o Weibo. Os atalhos de Spotify, Signal, HEY, WhatsApp, Google Messages e Google Photos ficam sem atribuição nessa edição.

## Área de transferência universal

| Atalho | Função |
| --- | --- |
| `Super + A` | Selecionar tudo em aplicações que suportam `Ctrl + A` |
| `Super + C` | Copiar |
| `Super + X` | Cortar (não no terminal) |
| `Super + V` | Colar |
| `Super + Ctrl + V` | Gestor da área de transferência |

Estes funcionam em todo o lado, incluindo no terminal. Consulte [área de transferência](11-unified-clipboard-history.md).

## Captura

| Atalho | Função |
| --- | --- |
| `Print Screen` | Captura de ecrã |
| `Super + Ctrl + Alt + C` | Captura de ecrã (a mesma captura, para teclados sem tecla Print Screen) |
| `Super + Ctrl + C` | Menu de captura |
| `Alt + Print Screen` | Gravação de ecrã |
| `Super + Shift + Ctrl + Alt + C` | Gravação de ecrã sem áudio, ignorando o menu (prima novamente para parar) |
| `Super + Print Screen` | Seletor de cor |
| `Super + Ctrl + Print Screen` | Extração de texto para a área de transferência |
| `Super + Alt + [` | Tornar a sobreposição da webcam mais pequena durante a gravação |
| `Super + Alt + ]` | Tornar a sobreposição da webcam maior durante a gravação |
| `Alt + Shift + L` | Copiar o URL atual da webapp ou do navegador |
| `Alt + Shift + D` | Transferir o vídeo da página atual para `~/Videos` |
| `Alt + Space` | Iniciar/parar o ditado (requer _Setup > Dictation > Engine_) |
| `Right Alt` | Manter premido para ditar (requer _Setup > Dictation > Engine_) |

Nas gravações de ecrã, o atalho pergunta primeiro que áudio pretende e depois começa a gravar. Prima-o novamente para parar. Consulte [capturas de ecrã e gravação](14-screenshots-recording.md) para os detalhes.

Todas as opções de captura também estão acessíveis em _Trigger > Capture_ no menu Omarchy (`Super + Space`).

## Notificações

| Atalho | Função |
| --- | --- |
| `Super + ,` | Atuar sobre a notificação mais recente: abri-la ou premir o seu único botão, escolher de entre as suas opções, ou ignorá-la quando não tem nenhuma |
| `Super + Shift + ,` | Ignorar todas as notificações |
| `Super + Ctrl + ,` | Controlar as notificações com o teclado |
| `Super + Alt + ,` | Ignorar a notificação mais recente |
| `Super + Shift + Alt + ,` | Abrir o histórico de notificações |
| `Super + Ctrl + Alt + ,` | Alternar o silenciamento das notificações |

## Estilo

| Atalho | Função |
| --- | --- |
| `Super + Ctrl + T` | Escolher um novo tema (também `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Escolher o fundo do tema (também `Super + Ctrl + Space`) |
| `Super + Backspace` | Alternar a transparência de uma janela |
| `Super + Ctrl + Backspace` | Alternar o formato quadrado de janela única |

Adicione as suas próprias imagens de fundo com _Appearance > Background > Install_ no menu Omarchy.

Todas as opções de estilo também estão acessíveis em _Appearance_ no menu Omarchy (`Super + Space`).

## Alternâncias

| Atalho | Função |
| --- | --- |
| `Super + Ctrl + I` | Alternar o bloqueio em inatividade |
| `Super + Ctrl + Delete` | Ligar/desligar o ecrã do portátil |
| `Super + Ctrl + Alt + Delete` | Alternar o espelhamento do ecrã do portátil |
| `Super + Shift + Space` | Alternar a barra superior |
| `Shift + Play` | Mudar para a fonte multimédia seguinte |
| `Super + Shift + Backspace` | Alternar os espaços entre janelas |
| `Super + Ctrl + Alt + F` | Alternar o ambiente de trabalho em ecrã completo (barra superior + espaços entre janelas) |

## Lembretes

| Atalho | Função |
| --- | --- |
| `Super + Ctrl + R` | Definir um lembrete |
| `Super + Ctrl + Alt + R` | Ver todos os lembretes |
| `Super + Ctrl + Shift + R` | Limpar todos os lembretes |

## Avisos

| Atalho | Função |
| --- | --- |
| `Super + Ctrl + Alt + T` | Mostrar a hora como notificação |
| `Super + Ctrl + Alt + B` | Mostrar a bateria como notificação |
| `Super + Ctrl + Alt + W` | Alternar o tempo como notificação |

## Tmux

A maioria dos atalhos do Tmux começa com a tecla de prefixo: prima-a, largue-a, depois prima a tecla seguinte. O prefixo é `Ctrl + Space` (`Ctrl + B` também funciona). Pode alterar estes atalhos em `~/.config/tmux/tmux.conf`. Consulte [terminal](25-terminal.md#tmux) para saber o que é o Tmux.

### Painéis

| Atalho | Função |
| --- | --- |
| `Prefix + v` | Dividir o painel ao lado (vertical) |
| `Prefix + h` | Dividir o painel abaixo (horizontal) |
| `Prefix + x` | Fechar o painel |
| `Prefix + z` | Alternar o zoom do painel (ecrã completo) |
| `Alt + Return` | Dividir o painel abaixo (sem prefixo) |
| `Alt + Shift + Return` | Dividir o painel ao lado (sem prefixo) |
| `Alt + Escape` | Fechar o painel (sem prefixo) |
| `Ctrl + Alt + Arrows` | Mover-se entre painéis |
| `Ctrl + Alt + Shift + Arrows` | Redimensionar painéis |

### Janelas

| Atalho | Função |
| --- | --- |
| `Prefix + c` | Nova janela |
| `Prefix + k` | Fechar a janela |
| `Prefix + r` | Renomear a janela |
| `Alt + 1-9` | Ir para uma janela específica |
| `Alt + Arrow Left/Right` | Mover-se entre janelas |
| `Alt + Shift + Arrow Left/Right` | Mover a janela para a esquerda/direita |

### Sessões

| Atalho | Função |
| --- | --- |
| `Prefix + C` | Nova sessão |
| `Prefix + K` | Terminar a sessão |
| `Prefix + R` | Renomear a sessão |
| `Prefix + N` | Sessão seguinte |
| `Prefix + P` | Sessão anterior |
| `Alt + Arrow Up/Down` | Mover-se entre sessões |
| `Prefix + s` | Listar sessões |
| `Prefix + d` | Desligar-se da sessão |

### Modo de cópia (estilo vi)

| Atalho | Função |
| --- | --- |
| `Prefix + [` | Entrar no modo de cópia |
| `v` | Iniciar a seleção (no modo de cópia) |
| `y` | Copiar a seleção (no modo de cópia) |

### Geral

| Atalho | Função |
| --- | --- |
| `Prefix + q` | Recarregar a configuração |
| `Prefix + ?` | Mostrar os atalhos do Tmux |
| `Prefix + :` | Linha de comandos |

### Funções de esquema do Tmux

Estas funções têm de ser executadas dentro de uma sessão Tmux. Consulte [funções de esquema do Tmux](25-terminal.md#tmux-layout-functions) para ver o aspeto de cada uma.

| Comando | Função |
| --- | --- |
| `tdl <ai> [<second_ai>]` | Criar um esquema de desenvolvimento com editor, IA e terminal |
| `tdlm <ai> [<second_ai>]` | Criar um esquema de desenvolvimento por subdiretório |
| `tds` | Criar um quadrado de desenvolvimento com editor, monitor de diff, terminal e opencode |
| `tsl <count> <command>` | Criar um esquema em enxame com vários painéis |

## Terminal Ghostty

O Ghostty é um dos [terminais](25-terminal.md) que pode instalar através de _Install > Terminal_ no menu Omarchy.

| Atalho | Função |
| --- | --- |
| `Ctrl + Shift + E` | Nova divisão abaixo |
| `Ctrl + Shift + O` | Nova divisão ao lado |
| `Ctrl + Alt + Arrows` | Mover-se entre divisões |
| `Super + Ctrl + Shift + Arrows` | Redimensionar a divisão em 10 linhas |
| `Super + Ctrl + Shift + Alt + Arrows` | Redimensionar a divisão em 100 linhas |
| `Ctrl + Shift + T` | Novo separador |
| `Ctrl + Shift + Arrows` | Mover-se entre separadores |
| `Alt + Numbers` | Ir para um separador específico |
| `Shift + Pg Up/Down` | Percorrer o histórico |
| `Ctrl + Left mouse` | Abrir a ligação no navegador |

## Gestor de Ficheiros

| Atalho | Função |
| --- | --- |
| `Ctrl + L` | Ir para o caminho |
| `Space` | Pré-visualizar o ficheiro (as setas navegam) |
| `Alt + Up` | Subir para a pasta superior |

## Neovim (com lazyvim)

### Navegação

| Atalho | Função |
| --- | --- |
| `Space` | Mostrar as opções de comando |
| `Space Space` | Abrir um ficheiro através de pesquisa difusa |
| `Space E` | Alternar a barra lateral |
| `Space G G` | Mostrar os controlos git |
| `Space S G` | Pesquisar o conteúdo dos ficheiros |
| `Ctrl + W W` | Saltar entre a barra lateral e o editor |
| `Ctrl + Left/right arrow` | Alterar o tamanho da barra lateral |
| `Shift + H` | Ir para o separador de ficheiro da esquerda |
| `Shift + L` | Ir para o separador de ficheiro da direita |
| `Space B D` | Fechar o separador de ficheiro |

### Enquanto estiver na barra lateral

| Atalho | Função |
| --- | --- |
| `A` | Adicionar um novo ficheiro no diretório superior |
| `Shift + A` | Adicionar um novo subdiretório no diretório superior |
| `D` | Eliminar o ficheiro/diretório destacado |
| `M` | Mover o ficheiro/diretório destacado |
| `R` | Renomear o ficheiro/diretório destacado |
| `?` | Mostrar a ajuda para todos os comandos |

[Veja todos os atalhos do Neovim configurados pelo LazyVim](https://www.lazyvim.org/keymaps).

## Emojis rápidos

Pode usar `Super + Ctrl + E` para mostrar um seletor de emojis completo que escreve a sua escolha diretamente na aplicação onde está, ou pode usar estas opções de acesso rápido. Prima `Shift + CapsLock`, largue-o, depois escreva as duas teclas seguintes.

| Atalho | EM | Pista |
| --- | --- | --- |
| `Shift + CapsLock M S` | 😄 | sorriso |
| `Shift + CapsLock M C` | 😂 | chorar |
| `Shift + CapsLock M L` | 😍 | amor |
| `Shift + CapsLock M V` | ✌️ | vitória |
| `Shift + CapsLock M H` | ❤️ | coração |
| `Shift + CapsLock M Y` | 👍 | sim |
| `Shift + CapsLock M N` | 👎 | não |
| `Shift + CapsLock M F` | 🖕 | foda |
| `Shift + CapsLock M W` | 🤞 | desejo |
| `Shift + CapsLock M R` | 🤘 | rock |
| `Shift + CapsLock M K` | 😘 | beijo |
| `Shift + CapsLock M E` | 🙄 | revirar os olhos |
| `Shift + CapsLock M I` | 😉 | piscar o olho |
| `Shift + CapsLock M P` | 🙏 | rezar |
| `Shift + CapsLock M D` | 🤤 | babar-se |
| `Shift + CapsLock M M` | 💰 | dinheiro |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | brinde |
| `Shift + CapsLock M O` | 👌 | ok |
| `Shift + CapsLock M G` | 👋 | saudação |
| `Shift + CapsLock M A` | 💪 | braço |
| `Shift + CapsLock M B` | 🤯 | a explodir |

## Preenchimentos rápidos

| Atalho | Preenchimento |
| --- | --- |
| `Shift + CapsLock Space Space` | — (mdash) |
| `Shift + CapsLock Space N` | O seu nome (tal como introduzido na configuração) |
| `Shift + CapsLock Space E` | O seu e-mail (tal como introduzido na configuração) |

Pode adicionar mais dos seus ao editar `~/.XCompose` e depois executar `omarchy restart xcompose` no terminal para que as alterações sejam aplicadas.
