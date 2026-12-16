# Atalhos de teclado

Isto é a referência para todos os atalhos que o Omarchy configura. Não precisa de os decorar: `Super + K` mostra todos os atalhos principais no ecrã (`Super + Alt + K` para os do Tmux e `Super + Ctrl + K` para os do Herdr). Se está a começar, leia primeiro [janelas e áreas de trabalho](08-navigation.md).

Super é a tecla Windows num teclado de PC e Command num teclado Mac.

## Como os atalhos estão organizados

Todos os atalhos estão num plano, definido pelos seus modificadores, e cada plano tem uma função. É isso que impede os atalhos de se misturarem, e significa que normalmente consegue adivinhar onde está cada coisa.

| Plano | O que vive ali | Exemplos |
| --- | --- | --- |
| `Super + key` | O sistema: janelas, áreas de trabalho, esquemas e menus principais | `Super + Space` menu Omarchy, `Super + W` fechar a janela, `Super + F` ecrã inteiro |
| `Super + Shift + key` | Aplicações | `Super + Shift + B` navegador, `Super + Shift + E` email, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Painéis e menus do sistema | `Super + Ctrl + A` áudio, `Super + Ctrl + N` rede, `Super + Ctrl + C` menu de captura |
| `Super + Ctrl + Alt + key` | Ações rápidas e avisos | `Super + Ctrl + Alt + T` mostrar a hora, `Super + Ctrl + Alt + B` bateria, `Super + Ctrl + Alt + C` captura de ecrã |

Adicionar `Alt` a um atalho dá-lhe uma variante da mesma coisa, nunca algo sem relação:

- `Super + Shift + B` abre o navegador; `Super + Shift + Alt + B` abre uma janela privada
- `Super + Shift + E` abre o email; `Super + Shift + Alt + E` começa um novo
- `Super + F` entra em ecrã inteiro; `Super + Alt + F` ocupa toda a largura
- `Super + Ctrl + C` abre o menu de captura; `Super + Ctrl + Alt + C` salta o menu e faz uma captura de ecrã

Ao adicionar um atalho:

1. Escolha o plano a partir do que ele faz, e depois escolha a tecla.
2. Não mova um atalho existente para arranjar espaço. Encontre uma tecla livre no plano certo.
3. Use `Alt` só para uma variante do atalho sem ele.

Alguns atalhos quebram estas regras porque são convenientes. `Shift` com uma seta ou com `Tab` move ou inverte em vez de abrir uma aplicação, e `Print`, as teclas multimédia, `Alt + Tab` e `Ctrl + Alt + Del` funcionam como em todo o lado. São exceções, não padrões para copiar.

Se uma predefinição não lhe servir (por exemplo, quer `Super + Shift + S` para capturas de ecrã como no Windows), reatribua-a em _Setup > Keyboard > Keybindings_ no menu Omarchy.

## Navegação

Veja [janelas e áreas de trabalho](08-navigation.md) para uma explicação destes atalhos.

### Menus e ajuda

| Atalho | Função |
| --- | --- |
| `Super + Space` | Menu Omarchy (aplicações e tudo o resto) |
| `Super + Alt + Space` | Grelha de aplicações |
| `Super + D` | Iniciar ou parar o diálogo com o agente (diga "stop" para terminar) |
| `Super + Escape` | Menu do sistema (suspender, reiniciar, etc.) |
| `Super + Ctrl + L` | Bloquear o computador |
| `Super + K` | Mostrar todos os atalhos |
| `Super + Alt + K` | Mostrar os atalhos do tmux |
| `Super + Ctrl + K` | Mostrar os atalhos do herdr |
| `Super + I` | Mudar o idioma de entrada (com mais de um esquema ou método de entrada) |
| `Super + Shift + I` | Voltar ao idioma de entrada anterior |

### Janelas e foco

| Atalho | Função |
| --- | --- |
| `Super + W` or `Super + Q` | Fechar a janela |
| `Ctrl + Alt + Del` | Fechar todas as janelas |
| `Super + M` | Minimizar a janela para a dock |
| `Super + T` | Alternar a janela entre mosaico e flutuante |
| `Super + J` | Alternar a posição da janela (horizontal/vertical) |
| `Super + O` | Alternar a janela emergente para sticky'n'floating |
| `Super + F` | Entrar em ecrã inteiro |
| `Super + Alt + F` | Ocupar toda a largura |
| `Super + Ctrl + F` | Entrar em ecrã inteiro dentro da janela |
| `Super + Arrow` | Mover o foco para a janela na direção da seta, passando para o monitor desse lado no limite do ecrã |
| `Super + Shift + Arrow` | Trocar a janela com outra na direção da seta, incluindo uma no monitor desse lado |
| `Super + Left Mouse` | Arrastar a janela |
| `Super + Right Mouse` | Redimensionar a janela |
| `Alt + Tab` | Avançar pelas janelas na área de trabalho ativa |
| `Alt + Shift + Tab` | Recuar pelas janelas na área de trabalho ativa |

### Esquemas

| Atalho | Função |
| --- | --- |
| `Super + L` | Percorrer os esquemas dwindle, floating e scrolling |
| `Super + Alt + L` | Percorrer os esquemas no sentido inverso |

### Áreas de trabalho

| Atalho | Função |
| --- | --- |
| `Super + 1…9/0` | Saltar para uma área de trabalho específica (0 é 10) no monitor com foco |
| `Super + Tab` | Saltar para a área de trabalho seguinte no monitor com foco |
| `Super + Shift + Tab` | Saltar para a área de trabalho anterior no monitor com foco |
| `Super + Ctrl + Tab` | Saltar para a área de trabalho onde estava antes no monitor com foco |
| `Super + Shift + 1…9/0` | Mover a janela para uma área de trabalho no monitor com foco |
| `Super + Shift + Alt + 1…9/0` | Mover a janela para uma área de trabalho no monitor com foco sem a acompanhar |
| `Super + Scroll Wheel` | Percorrer as áreas de trabalho no monitor com foco |
| `Super + S` | Alternar o scratchpad completo |
| `Super + Alt + S` | Mover a janela para o scratchpad completo |
| `Super + U` | Mostrar ou ocultar a área de trabalho dos agentes, onde os agentes trabalham sem o incomodar |
| `Super + the key above Tab` (grave on US layouts) | Alternar a consola Quake |
| `Super + Shift + the key above Tab` (grave on US layouts) | Mover a janela para a consola Quake |

Num touchpad, os gestos de três e quatro dedos mudam de área de trabalho, movem janelas e abrem o menu e a consola Quake; veja [teclado, rato e trackpad](35-keyboard-mouse-trackpad.md) para os gestos.

### Monitores e zoom

| Atalho | Função |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Mover a janela para o monitor nessa direção |
| `Super + Shift + Alt + Arrows` | Mover a área de trabalho para o monitor nessa direção |
| `Ctrl + Alt + Tab`| Avançar o foco pelos monitores |
| `Ctrl + Alt + Shift + Tab`| Recuar o foco pelos monitores |
| `Super + /` | Avançar pelas opções de escala do monitor |
| `Super + Alt + /` | Recuar pelas opções de escala do monitor |
| `Super + Ctrl + Z` | Ampliar o ecrã (repetir para ampliar mais) |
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
| `Super + Home` | Repor a largura da janela guardada |

O redimensionamento usa as duas teclas à direita de 0, seja o que for que o seu teclado tenha impresso nelas: `-` e `=` nos teclados dos EUA, `+` e `´` nos dinamarqueses e suecos, `+` e `\` nos noruegueses, `ß` e `´` nos alemães, `'` e `¡` nos espanhóis e `-` e `^` nos japoneses (JIS). `Super + K` apresenta-as como o seu teclado as imprime. No JIS, `Super + ^` é `Super + Equal`, enquanto `Super + Shift + -` (que escreve `=`) é `Super + Shift + Minus`. A escala do monitor e o gestor de palavras-passe usam `/`; nos esquemas que só escrevem `/` com Shift, como a maioria dos europeus, usam antes a tecla à esquerda de Shift direito (`-` nos dinamarqueses e alemães).

### Grupos de janelas

| Atalho | Função |
| --- | --- |
| `Super + G` | Alternar o agrupamento de janelas |
| `Super + Alt + G` | Retirar a janela do agrupamento |
| `Super + Alt + Tab` | Percorrer as janelas do agrupamento |
| `Super + Alt + Shift + Tab` | Percorrer as janelas do agrupamento no sentido inverso |
| `Super + Alt + Scroll Wheel` | Percorrer as janelas do agrupamento |
| `Super + Alt + 1/2/3/4/5` | Saltar para uma janela específica do agrupamento |
| `Super + Alt + Arrow` | Mover a janela para o agrupamento na direção da seta, incluindo uma no monitor desse lado |
| `Super + Ctrl + Left/Right` | Mover-se entre janelas dentro de um grupo em mosaico |

## Controlos do sistema

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Painel de áudio    |
| `Super + Ctrl + B`           | Painel Bluetooth    |
| `Super + Ctrl + N`           | Painel Wi-Fi/rede    |
| `Super + Ctrl + D`           | Painel de ecrã    |
| `Super + Ctrl + P`           | Painel de energia    |
| `Super + Ctrl + X`           | Painel de agentes    |
| `Super + Ctrl + Alt + D`           | Painel de calendário    |
| `Super + Ctrl + Alt + E`           | Painel de relógio mundial    |
| `Super + Ctrl + 1-9`           | Alternar o painel da barra por posição    |
| `Super + Ctrl + S` | Menu de partilha (via LocalSend) |
| `Super + Ctrl + C` | Menu de captura (captura de ecrã, gravação, seletor de cor) |
| `Super + Ctrl + O` | Menu de alternâncias |
| `Super + Ctrl + H` | Menu de hardware |
| `Super + Ctrl + E` | Seletor de emojis |
| `Super + Ctrl + .` | Transcodificar multimédia |
| `Super + Shift + Ctrl + A` | Iniciar o seu agente predefinido |
| `Power` key | Menu do sistema |
| `Super + Shift + Copilot` key | Menu Omarchy |

## Ajustes

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Brilho máximo do ecrã |
| `Shift + Brightness Down` | Brilho mínimo do ecrã |
| `Alt + Brightness Up/Down` | Alterações precisas de brilho de 1% |
| `Alt + Volume Up/Down` | Alterações precisas de volume de 1% |
| `Keyboard Brightness Up/Down` | Retroiluminação do teclado mais forte/mais fraca |
| `Keyboard Backlight` | Percorrer os níveis de retroiluminação do teclado |
| `Ctrl + Brightness Up/Down` | Retroiluminação do teclado mais forte/mais fraca, em teclados sem teclas próprias |
| `Mic Mute` | Silenciar o microfone |
| `Shift + Mute` | Mudar a saída de áudio |
| `Touchpad Toggle` | Ligar ou desligar o touchpad |
| `Display` key | Percorrer o esquema da área de trabalho |
| `Alt + Play` | Faixa seguinte |
| `Alt + Shift + Play` | Faixa anterior |

## Abrir aplicações

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Terminal Tmux |
| `Super + Ctrl + Return` | Herdr (gestor de agentes) |
| `Super + Shift + Return` or `Super + Shift + B`  | Navegador    |
| `Super + Shift + Alt + B`           | Navegador (privado/anónimo)    |
| `Super + Shift + F`           | Gestor de ficheiros    |
| `Super + Shift + Alt + F`           | Gestor de ficheiros na cwd do terminal    |
| `Super + Shift + M`           | Música (Spotify)    |
| `Super + Shift + Alt + M`           | Música (cliamp)    |
| `Super + Shift + /`           | Gestor de palavras-passe (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Calculadora (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, depois de instalado)    |
| `Super + Shift + T`           | Atividade (btop)    |
| `Super + Shift + N`           | Editor (Plain, ou a sua predefinição escolhida)  |
| `Super + Shift + C`           | Calendário ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | Email ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Novo email ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | IA (ChatGPT)  |
| `Super + Shift + Alt + A`           | IA (Grok)  |
| `Super + Shift + G`           | Mensagens (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Mensagens (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Mensagens (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Escrita (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nova publicação) |
| `Super + Shift + Y`           | YouTube |

Altere ou adicione atalhos em _Setup > Keyboard > Keybindings_.

Na edição para a China, os atalhos para serviços que não funcionam na China continental levam aos equivalentes locais: `Super + Shift + A` abre o DeepSeek, `Super + Shift + Alt + A` o Qwen, `Super + Shift + Y` o Bilibili, `Super + Shift + S` o Amap e `Super + Shift + X` o Weibo. Os atalhos de Spotify, Signal, HEY, WhatsApp, Google Messages e Google Photos ficam sem atribuição nessa edição.

## Área de transferência universal

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Super + A`           | Selecionar tudo em aplicações que suportam `Ctrl + A`    |
| `Super + C`           | Copiar    |
| `Super + X`           | Cortar (não no terminal)    |
| `Super + V`           | Colar    |
| `Super + Ctrl + V`           | Gestor da área de transferência    |

Estes funcionam em todo o lado, incluindo no terminal. Veja [área de transferência](11-unified-clipboard-history.md).

## Captura

| Atalho              | Função                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Captura de ecrã                      |
| `Super + Ctrl + Alt + C`            | Captura de ecrã (a mesma captura, para teclados sem tecla Print Screen) |
| `Super + Ctrl + C` | Menu de captura |
| `Alt + Print Screen`            | Gravação de ecrã                     |
| `Super + Shift + Ctrl + Alt + C` | Gravação de ecrã sem áudio, sem passar pelo menu (prima outra vez para parar) |
| `Super + Print Screen` | Seletor de cor |
| `Super + Ctrl + Print Screen` | Extração de texto para a área de transferência |
| `Super + Alt + [` | Tornar a sobreposição da webcam mais pequena durante a gravação |
| `Super + Alt + ]` | Tornar a sobreposição da webcam maior durante a gravação |
| `Alt + Shift + L` | Copiar o URL atual da webapp ou do navegador |
| `Alt + Shift + D` | Transferir o vídeo da página atual para `~/Videos` |
| `Alt + Space` | Iniciar/parar o ditado (requer _Setup > Defaults > Dictation_) |
| `Right Alt` | Manter premido para ditar (requer _Setup > Defaults > Dictation_) |

Nas gravações de ecrã, o atalho pergunta primeiro que áudio quer, e depois começa a gravar. Prima outra vez para parar. Veja [capturas de ecrã e gravação](14-screenshots-recording.md) para os detalhes.

Todas as opções de captura também estão acessíveis em _Trigger > Capture_ no menu Omarchy (`Super + Space`).

## Notificações

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Super + ,` | Atuar sobre a notificação mais recente: abri-la ou premir o seu único botão, escolher uma das suas opções, ou dispensá-la quando não tem nenhuma  |
| `Super + Shift + ,` | Dispensar todas as notificações |
| `Super + Ctrl + ,` | Controlar as notificações com o teclado  |
| `Super + Alt + ,` | Dispensar a notificação mais recente  |
| `Super + Shift + Alt + ,` | Abrir o histórico de notificações  |
| `Super + Ctrl + Alt + ,` | Alternar o silenciamento das notificações  |

## Estilo

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Escolher um novo tema (também `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Escolher o fundo do tema (também `Super + Ctrl + Space`) |
| `Super + Backspace` | Alternar a transparência de uma janela |
| `Super + Ctrl + Backspace` | Alternar a proporção quadrada de uma única janela |

Adicione as suas próprias imagens de fundo com _Install > Style > Background_ no menu Omarchy.

Todas as opções de estilo também estão acessíveis em _Appearance_ no menu Omarchy (`Super + Space`).

## Alternâncias

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Alternar o bloqueio em inatividade |
| `Super + Ctrl + Delete` | Ligar/desligar o ecrã do portátil |
| `Super + Ctrl + Alt + Delete` | Alternar o espelhamento do ecrã do portátil |
| `Super + Shift + Space` | Alternar a barra superior  |
| `Shift + Play` | Mudar para a fonte multimédia seguinte |
| `Super + Shift + Backspace` | Alternar os espaços entre janelas |
| `Super + Ctrl + Alt + F` | Alternar a área de trabalho em ecrã inteiro (barra superior + espaços entre janelas) |

## Lembretes

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Definir um lembrete  |
| `Super + Ctrl + Alt + R` | Ver todos os lembretes  |
| `Super + Ctrl + Shift + R` | Limpar todos os lembretes  |

## Avisos

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Mostrar a hora como notificação  |
| `Super + Ctrl + Alt + B` | Mostrar a bateria como notificação  |
| `Super + Ctrl + Alt + W` | Alternar a meteorologia como notificação  |

## Tmux

A maioria dos atalhos do Tmux começa com a tecla de prefixo: prima-a, solte-a e depois prima a tecla seguinte. O prefixo é `Ctrl + Space` (`Ctrl + B` também funciona). Pode alterar estes atalhos em `~/.config/tmux/tmux.conf`. Veja [terminal](25-terminal.md#tmux) para saber o que é o Tmux.

### Painéis

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Prefix + v` | Dividir o painel ao lado (vertical) |
| `Prefix + h` | Dividir o painel abaixo (horizontal) |
| `Prefix + x` | Fechar o painel |
| `Prefix + z` | Alternar o zoom do painel (ecrã inteiro) |
| `Alt + Return` | Dividir o painel abaixo (sem prefixo) |
| `Alt + Shift + Return` | Dividir o painel ao lado (sem prefixo) |
| `Alt + Escape` | Fechar o painel (sem prefixo) |
| `Ctrl + Alt + Arrows` | Mover-se entre painéis |
| `Ctrl + Alt + Shift + Arrows` | Redimensionar os painéis |

### Janelas

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nova janela |
| `Prefix + k` | Fechar a janela |
| `Prefix + r` | Mudar o nome da janela |
| `Alt + 1-9` | Ir para uma janela específica |
| `Alt + Arrow Left/Right` | Mover-se entre janelas |
| `Alt + Shift + Arrow Left/Right` | Mover a janela para a esquerda/direita |

### Sessões

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nova sessão |
| `Prefix + K` | Fechar a sessão |
| `Prefix + R` | Mudar o nome da sessão |
| `Prefix + N` | Sessão seguinte |
| `Prefix + P` | Sessão anterior |
| `Alt + Arrow Up/Down` | Mover-se entre sessões |
| `Prefix + s` | Listar as sessões |
| `Prefix + d` | Desligar-se da sessão |

### Modo de cópia (estilo vi)

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Prefix + [` | Entrar no modo de cópia |
| `v` | Começar a seleção (no modo de cópia) |
| `y` | Copiar a seleção (no modo de cópia) |

### Geral

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Prefix + q` | Recarregar a configuração |
| `Prefix + ?` | Mostrar os atalhos do Tmux |
| `Prefix + :` | Linha de comandos |

### Funções de esquema do Tmux

Estas funções têm de ser executadas dentro de uma sessão Tmux. Veja [funções de esquema do Tmux](25-terminal.md#tmux-layout-functions) para ver como é cada uma.

| Comando | Função |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Criar um esquema de desenvolvimento com editor, IA e terminal |
| `tdlm <ai> [<second_ai>]` | Criar um esquema de desenvolvimento por subdiretório |
| `tds` | Criar um quadrado de desenvolvimento com editor, observador de diff, terminal e opencode |
| `tsl <count> <command>` | Criar um esquema swarm com vários painéis |

## Terminal Ghostty

O Ghostty é um dos [terminais](25-terminal.md) que pode instalar com _Install > Terminal_ no menu Omarchy.

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nova divisão abaixo |
| `Ctrl + Shift + O` | Nova divisão ao lado |
| `Ctrl + Alt + Arrows` | Mover-se entre divisões |
| `Super + Ctrl + Shift + Arrows` | Redimensionar a divisão em 10 linhas |
| `Super + Ctrl + Shift + Alt + Arrows` | Redimensionar a divisão em 100 linhas |
| `Ctrl + Shift + T` | Novo separador  |
| `Ctrl + Shift + Arrows` | Mover-se entre separadores |
| `Alt + Numbers` | Ir para um separador específico |
| `Shift + Pg Up/Down` | Percorrer o histórico |
| `Ctrl + Left mouse` | Abrir a ligação no navegador |

## Gestor de ficheiros

| Atalho              | Função                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Ir para o caminho                     |
| `Space`               | Pré-visualizar o ficheiro (as setas navegam) |
| `Alt + Up`       | Ir para a pasta acima        |

## Neovim (com lazyvim)

### Navegação

| Atalho                   | Função                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Mostrar as opções de comando            |
| `Space Space`              | Abrir um ficheiro por pesquisa aproximada      |
| `Space E`                  | Alternar a barra lateral                  |
| `Space G G`                | Mostrar os controlos git               |
| `Space S G`                | Pesquisar o conteúdo dos ficheiros             |
| `Ctrl + W W`               | Saltar entre a barra lateral e o editor |
| `Ctrl + Left/right arrow`  | Alterar o tamanho da barra lateral          |
| `Shift + H`                      | Ir para o separador de ficheiro da esquerda             |
| `Shift + L`                      | Ir para o separador de ficheiro da direita            |
| `Space B D`                | Fechar o separador de ficheiro                  |

### Na barra lateral

| Atalho                   | Função                        |
| ------------------------ | ------------------------------- |
| `A`                        | Adicionar um novo ficheiro no diretório pai      |
| `Shift + A`                | Adicionar um novo subdiretório no diretório pai    |
| `D`                        | Apagar o ficheiro/diretório destacado     |
| `M`                        | Mover o ficheiro/diretório destacado       |
| `R`                        | Mudar o nome do ficheiro/diretório destacado     |
| `?`                        | Mostrar a ajuda para todos os comandos      |

[Veja todos os atalhos do Neovim configurados pelo LazyVim](https://www.lazyvim.org/keymaps).

## Emojis rápidos

Pode usar `Super + Ctrl + E` para mostrar um seletor de emojis completo que escreve a sua escolha diretamente na aplicação onde está, ou pode usar estas opções de acesso rápido. Prima `Shift + CapsLock`, solte e depois escreva as duas teclas seguintes.

| Atalho       | EM | Pista       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | sorriso      |
| `Shift + CapsLock M C` | 😂 | chorar        |
| `Shift + CapsLock M L` | 😍 | amor       |
| `Shift + CapsLock M V` | ✌️ | vitória    |
| `Shift + CapsLock M H` | ❤️ | coração      |
| `Shift + CapsLock M Y` | 👍 | sim        |
| `Shift + CapsLock M N` | 👎 | não         |
| `Shift + CapsLock M F` | 🖕 | foda-se       |
| `Shift + CapsLock M W` | 🤞 | desejo       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | beijo       |
| `Shift + CapsLock M E` | 🙄 | revirar os olhos    |
| `Shift + CapsLock M I` | 😉 | piscar o olho       |
| `Shift + CapsLock M P` | 🙏 | rezar |
| `Shift + CapsLock M D` | 🤤 | babar      |
| `Shift + CapsLock M M` | 💰 | dinheiro      |
| `Shift + CapsLock M X` | 🎉 | celebrar |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | brinde      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | saudação |
| `Shift + CapsLock M A` |💪 | braço |
| `Shift + CapsLock M B` |🤯 | explodir |

## Expansões rápidas

| Atalho       | Expansão       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (travessão)   |
| `Shift + CapsLock Space N` | O seu nome (como foi introduzido na configuração)  |
| `Shift + CapsLock Space E` | O seu email (como foi introduzido na configuração)  |

Pode adicionar mais das suas ao editar `~/.XCompose` e depois executar `omarchy restart xcompose` no terminal para que as alterações sejam aplicadas.
