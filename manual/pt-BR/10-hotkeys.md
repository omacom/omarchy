# Atalhos de teclado

Esta é a referência para todos os atalhos de teclado que o Omarchy configura. Você não precisa decorar tudo: `Super + K` mostra todos os atalhos principais na tela (`Super + Alt + K` para os do Tmux e `Super + Ctrl + K` para os do Herdr). Se você está apenas começando, leia primeiro [janelas e áreas de trabalho](08-navigation.md).

Super é a tecla Windows em um teclado de PC e Command em um teclado Mac.

## Como os atalhos de teclado são organizados

Todo atalho de teclado fica em um plano, definido por seus modificadores, e cada plano tem uma função. É isso que impede que os atalhos se misturem, e significa que você geralmente consegue adivinhar onde algo fica.

| Plano | O que fica ali | Exemplos |
| --- | --- | --- |
| `Super + key` | O sistema: janelas, áreas de trabalho, layouts e menus principais | `Super + Space` menu do Omarchy, `Super + W` fechar janela, `Super + F` tela cheia |
| `Super + Shift + key` | Apps | `Super + Shift + B` navegador, `Super + Shift + E` e-mail, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Painéis e menus do sistema | `Super + Ctrl + A` áudio, `Super + Ctrl + N` rede, `Super + Ctrl + C` menu de captura |
| `Super + Ctrl + Alt + key` | Ações rápidas e avisos | `Super + Ctrl + Alt + T` mostrar a hora, `Super + Ctrl + Alt + B` bateria, `Super + Ctrl + Alt + C` captura de tela |

Adicionar `Alt` a um atalho oferece uma variante da mesma coisa, nunca algo sem relação:

- `Super + Shift + B` abre o navegador; `Super + Shift + Alt + B` abre uma janela privativa
- `Super + Shift + E` abre o e-mail; `Super + Shift + Alt + E` inicia um novo e-mail
- `Super + F` entra em tela cheia; `Super + Alt + F` entra em largura total
- `Super + Ctrl + C` abre o menu de captura; `Super + Ctrl + Alt + C` pula o menu e faz uma captura de tela

Ao adicionar um atalho de teclado:

1. Escolha o plano de acordo com o que ele faz, depois escolha a tecla.
2. Não mova um atalho existente para abrir espaço. Encontre uma tecla livre no plano certo.
3. Use `Alt` apenas para uma variante do atalho sem ele.

Alguns atalhos quebram essas regras porque são convenientes. `Shift` com uma seta ou `Tab` move ou inverte em vez de abrir um app, e `Print`, as teclas de mídia, `Alt + Tab` e `Ctrl + Alt + Del` funcionam do mesmo jeito que em qualquer outro lugar. Elas são exceções, não padrões para copiar.

Se um padrão não lhe agradar (digamos, você quer `Super + Shift + S` para capturas de tela, como no Windows), vincule-o novamente em _Setup > Keyboard > Keybindings_ no menu do Omarchy.

## Navegação

Veja [janelas e áreas de trabalho](08-navigation.md) para um passo a passo sobre isso.

### Menus e ajuda

| Atalho | Função |
| --- | --- |
| `Super + Space` | Menu do Omarchy (apps e todo o resto) |
| `Super + Alt + Space` | Grade de apps |
| `Super + D` | Iniciar ou parar de falar com o Omi (diga "stop" para encerrar) |
| `Super + Escape` | Menu do sistema (suspender, reiniciar etc.) |
| `Super + Ctrl + L` | Bloquear o computador |
| `Super + K` | Mostrar todos os atalhos de teclado |
| `Super + Alt + K` | Mostrar os atalhos do tmux |
| `Super + Ctrl + K` | Mostrar os atalhos do herdr |
| `Super + I` | Alternar o idioma de entrada (com mais de um layout ou método de entrada) |
| `Super + Shift + I` | Voltar o idioma de entrada |

### Janelas e foco

| Atalho | Função |
| --- | --- |
| `Super + W` or `Super + Q` | Fechar a janela |
| `Ctrl + Alt + Del` | Fechar todas as janelas |
| `Super + M` | Minimizar a janela para o dock |
| `Super + T` | Alternar a janela entre tiling/flutuante |
| `Super + J` | Alternar a posição da janela (horizontal/vertical) |
| `Super + O` | Alternar a janela suspensa para sticky'n'floating |
| `Super + F` | Entrar em tela cheia |
| `Super + Alt + F` | Entrar em largura total |
| `Super + Ctrl + F` | Entrar em tela cheia dentro da janela |
| `Super + Arrow` | Mover o foco para a janela na direção da seta, cruzando para o monitor daquele lado na borda da tela |
| `Super + Shift + Arrow` | Trocar a janela com outra na direção da seta, incluindo uma no monitor daquele lado |
| `Super + Left Mouse` | Arrastar a janela |
| `Super + Right Mouse` | Redimensionar a janela |
| `Alt + Tab` | Avançar pelas janelas na área de trabalho ativa |
| `Alt + Shift + Tab` | Retroceder pelas janelas na área de trabalho ativa |

### Layouts

| Atalho | Função |
| --- | --- |
| `Super + L` | Alternar entre os layouts dwindle, floating e scrolling |
| `Super + Alt + L` | Alternar entre os layouts na ordem inversa |

### Áreas de trabalho

| Atalho | Função |
| --- | --- |
| `Super + 1…9/0` | Ir para a área de trabalho específica (0 é 10) no monitor em foco |
| `Super + Tab` | Ir para a próxima área de trabalho no monitor em foco |
| `Super + Shift + Tab` | Ir para a área de trabalho anterior no monitor em foco |
| `Super + Ctrl + Tab` | Ir para a área de trabalho anterior no monitor em foco |
| `Super + Shift + 1…9/0` | Mover a janela para a área de trabalho no monitor em foco |
| `Super + Shift + Alt + 1…9/0` | Mover a janela para a área de trabalho no monitor em foco sem segui-la |
| `Super + Scroll Wheel` | Percorrer as áreas de trabalho no monitor em foco |
| `Super + S` | Alternar o scratchpad completo |
| `Super + Alt + S` | Mover a janela para o scratchpad completo |
| `Super + U` | Mostrar ou ocultar a área de trabalho do agente, onde os agentes trabalham sem atrapalhar você |
| `Super + the key above Tab` (grave on US layouts) | Alternar o console Quake |
| `Super + Shift + the key above Tab` (grave on US layouts) | Mover a janela para o console Quake |

Em um touchpad, deslizar com três e quatro dedos alterna áreas de trabalho, move janelas e abre o menu e o console Quake; veja [teclado, mouse e trackpad](35-keyboard-mouse-trackpad.md) para os gestos.

### Monitores e zoom

| Atalho | Função |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Mover a janela para o monitor naquela direção |
| `Super + Shift + Alt + Arrows` | Mover a área de trabalho para o monitor naquela direção |
| `Ctrl + Alt + Tab`| Alternar o foco para a frente entre monitores |
| `Ctrl + Alt + Shift + Tab`| Alternar o foco para trás entre monitores |
| `Super + /` | Avançar pelas opções de dimensionamento do monitor |
| `Super + Alt + /` | Retroceder pelas opções de dimensionamento do monitor |
| `Super + Ctrl + Z` | Ampliar a tela (repita para ampliar mais) |
| `Super + Ctrl + Alt + Z` | Reduzir totalmente o zoom da tela |

### Redimensionamento de janelas

| Atalho | Função |
| --- | --- |
| `Super + Minus` | Expandir a janela para a esquerda |
| `Super + Equal` | Encolher a janela para a esquerda |
| `Super + Shift + Minus` | Encolher a janela para cima |
| `Super + Shift + Equal` | Expandir a janela para baixo |
| `Super + Alt + Minus/Equal` | O mesmo redimensionamento em etapas menores |
| `Super + Ctrl + Minus/Equal` | O mesmo redimensionamento em etapas maiores |
| `Super + Alt + Home` | Salvar a largura da janela |
| `Super + Home` | Restaurar a largura da janela salva |

O redimensionamento usa as duas teclas à direita do 0, seja o que for que seu teclado imprima nelas: `-` e `=` em teclados dos EUA, `+` e `´` em teclados dinamarqueses e suecos, `+` e `\` em noruegueses, `ß` e `´` em alemães, `'` e `¡` em espanhóis e `-` e `^` em japoneses (JIS). `Super + K` lista-as como seu teclado as imprime. No JIS, `Super + ^` é `Super + Equal`, enquanto `Super + Shift + -` (que digita `=`) é `Super + Shift + Minus`. O dimensionamento do monitor e o gerenciador de senhas usam `/`; em layouts que digitam `/` apenas com Shift, como a maioria dos europeus, eles usam a tecla à esquerda do Shift direito (`-` em dinamarquês e alemão).

### Grupos de janelas

| Atalho | Função |
| --- | --- |
| `Super + G` | Alternar o agrupamento de janelas |
| `Super + Alt + G` | Mover a janela para fora do agrupamento |
| `Super + Alt + Tab` | Alternar entre janelas no agrupamento |
| `Super + Alt + Shift + Tab` | Alternar para trás entre janelas no agrupamento |
| `Super + Alt + Scroll Wheel` | Alternar entre janelas no agrupamento |
| `Super + Alt + 1/2/3/4/5` | Ir para a janela específica no agrupamento |
| `Super + Alt + Arrow` | Mover a janela para o agrupamento na direção da seta, incluindo uma no monitor daquele lado |
| `Super + Ctrl + Left/Right` | Mover-se entre janelas dentro de um grupo em tiling |

## Controles do sistema

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Painel de áudio    |
| `Super + Ctrl + B`           | Painel Bluetooth    |
| `Super + Ctrl + N`           | Painel de Wi-Fi/rede    |
| `Super + Ctrl + D`           | Painel de exibição    |
| `Super + Ctrl + P`           | Painel de energia    |
| `Super + Ctrl + X`           | Painel de agentes    |
| `Super + Ctrl + Alt + D`           | Painel de calendário    |
| `Super + Ctrl + Alt + E`           | Painel de relógio mundial    |
| `Super + Ctrl + 1-9`           | Alternar o painel da barra por posição    |
| `Super + Ctrl + S` | Menu de compartilhamento (via LocalSend) |
| `Super + Ctrl + C` | Menu de captura (captura de tela, gravação, seletor de cores) |
| `Super + Ctrl + O` | Menu de alternâncias |
| `Super + Ctrl + H` | Menu de hardware |
| `Super + Ctrl + E` | Seletor de emojis |
| `Super + Ctrl + .` | Transcodificar mídia |
| `Super + Shift + Ctrl + A` | Iniciar seu agente padrão |
| `Power` key | Menu do sistema |
| `Super + Shift + Copilot` key | Menu do Omarchy |

## Ajustes

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Brilho máximo da tela |
| `Shift + Brightness Down` | Brilho mínimo da tela |
| `Alt + Brightness Up/Down` | Alterações precisas de brilho de 1% |
| `Alt + Volume Up/Down` | Alterações precisas de volume de 1% |
| `Keyboard Brightness Up/Down` | Luz de fundo do teclado mais brilhante/mais escura |
| `Keyboard Backlight` | Alternar os níveis de luz de fundo do teclado |
| `Ctrl + Brightness Up/Down` | Luz de fundo do teclado mais brilhante/mais escura, em teclados sem teclas próprias |
| `Mic Mute` | Silenciar o microfone |
| `Shift + Mute` | Alternar a saída de áudio |
| `Touchpad Toggle` | Ligar ou desligar o touchpad |
| `Display` key | Alternar o layout da área de trabalho |
| `Alt + Play` | Próxima faixa |
| `Alt + Shift + Play` | Faixa anterior |

## Abertura de apps

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Terminal Tmux |
| `Super + Ctrl + Return` | Herdr (gerenciador de agentes) |
| `Super + Shift + Return` or `Super + Shift + B`  | Navegador    |
| `Super + Shift + Alt + B`           | Navegador (privativo/anônimo)    |
| `Super + Shift + F`           | Gerenciador de arquivos    |
| `Super + Shift + Alt + F`           | Gerenciador de arquivos no cwd do terminal    |
| `Super + Shift + M`           | Música (Spotify)    |
| `Super + Shift + Alt + M`           | Música (cliamp)    |
| `Super + Shift + /`           | Gerenciador de senhas (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Calculadora (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, após a instalação)    |
| `Super + Shift + T`           | Atividade (btop)    |
| `Super + Shift + N`           | Editor (Plain, ou o padrão de sua escolha)  |
| `Super + Shift + C`           | Calendário ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-mail ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Novo e-mail ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | IA (ChatGPT)  |
| `Super + Shift + Alt + A`           | IA (Grok)  |
| `Super + Shift + G`           | Mensageiro (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Mensageiro (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Mensageiro (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Escrita (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nova postagem) |
| `Super + Shift + Y`           | YouTube |

Altere ou adicione atalhos de teclado em _Setup > Keyboard > Keybindings_.

Na edição para a China, os atalhos de teclado para serviços que não funcionam na China continental vão para seus equivalentes locais: `Super + Shift + A` abre o DeepSeek, `Super + Shift + Alt + A` o Qwen, `Super + Shift + Y` o Bilibili, `Super + Shift + S` o Amap e `Super + Shift + X` o Weibo. Os atalhos de Spotify, Signal, HEY, WhatsApp, Google Messages e Google Photos ficam sem vínculo lá.

## Área de transferência universal

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Super + A`           | Selecionar tudo em apps que suportam `Ctrl + A`    |
| `Super + C`           | Copiar    |
| `Super + X`           | Recortar (não no terminal)    |
| `Super + V`           | Colar    |
| `Super + Ctrl + V`           | Gerenciador da área de transferência    |

Eles funcionam em todos os lugares, incluindo o terminal. Veja [área de transferência](11-unified-clipboard-history.md).

## Captura

| Atalho              | Função                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Captura de tela                      |
| `Super + Ctrl + Alt + C`            | Captura de tela (a mesma captura, para teclados sem tecla Print Screen) |
| `Super + Ctrl + C` | Menu de captura |
| `Alt + Print Screen`            | Gravação de tela                     |
| `Super + Shift + Ctrl + Alt + C` | Gravação de tela sem áudio, pulando o menu (pressione novamente para parar) |
| `Super + Print Screen` | Seletor de cores |
| `Super + Ctrl + Print Screen` | Extração de texto para a área de transferência |
| `Super + Alt + [` | Diminuir a sobreposição da webcam durante a gravação |
| `Super + Alt + ]` | Aumentar a sobreposição da webcam durante a gravação |
| `Alt + Shift + L` | Copiar a URL atual do webapp ou navegador |
| `Alt + Shift + D` | Baixar o vídeo na página atual para `~/Videos` |
| `Alt + Space` | Iniciar/parar o ditado (requer _Setup > Defaults > Dictation_) |
| `Right Alt` | Segurar para ditar (requer _Setup > Defaults > Dictation_) |

Com as gravações de tela, o atalho primeiro pergunta qual áudio você deseja e, em seguida, inicia a gravação. Pressione-o novamente para parar. Veja [capturas de tela e gravação](14-screenshots-recording.md) para os detalhes.

Todas as opções de captura também podem ser acessadas em _Trigger > Capture_ no menu do Omarchy (`Super + Space`).

## Notificações

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Super + ,` | Agir sobre a notificação mais recente: abri-la ou pressionar seu único botão, escolher entre suas opções ou dispensá-la quando ela não tiver nenhuma  |
| `Super + Shift + ,` | Dispensar todas as notificações |
| `Super + Ctrl + ,` | Controlar as notificações com o teclado  |
| `Super + Alt + ,` | Dispensar a notificação mais recente  |
| `Super + Shift + Alt + ,` | Abrir o histórico de notificações  |
| `Super + Ctrl + Alt + ,` | Alternar o silenciamento de notificações  |

## Estilo

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Escolher um novo tema (também `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Escolher o plano de fundo do tema (também `Super + Ctrl + Space`) |
| `Super + Backspace` | Alternar a transparência em uma janela |
| `Super + Ctrl + Backspace` | Alternar a proporção quadrada de janela única |

Adicione suas próprias imagens de plano de fundo com _Appearance > Background > Install_ no menu do Omarchy.

Todas as opções de estilo também podem ser acessadas em _Appearance_ no menu do Omarchy (`Super + Space`).

## Alternâncias

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Alternar o bloqueio quando ocioso |
| `Super + Ctrl + Delete` | Ligar/desligar a tela do laptop |
| `Super + Ctrl + Alt + Delete` | Alternar o espelhamento da tela do laptop |
| `Super + Shift + Space` | Alternar a barra superior  |
| `Shift + Play` | Mudar para a próxima fonte de mídia |
| `Super + Shift + Backspace` | Alternar os espaços entre janelas |
| `Super + Ctrl + Alt + F` | Alternar a área de trabalho em tela cheia (barra superior + espaços entre janelas) |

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
| `Super + Ctrl + Alt + W` | Alternar o clima como notificação  |

## Tmux

A maioria dos atalhos do Tmux começa com a tecla de prefixo: pressione-a, solte e depois pressione a próxima tecla. O prefixo é `Ctrl + Space` (`Ctrl + B` também funciona). Você pode alterar esses atalhos em `~/.config/tmux/tmux.conf`. Veja [terminal](25-terminal.md#tmux) para saber o que é o Tmux.

### Painéis

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Prefix + v` | Dividir o painel ao lado (vertical) |
| `Prefix + h` | Dividir o painel abaixo (horizontal) |
| `Prefix + x` | Encerrar o painel |
| `Prefix + z` | Alternar o zoom do painel (tela cheia) |
| `Alt + Return` | Dividir o painel abaixo (sem prefixo) |
| `Alt + Shift + Return` | Dividir o painel ao lado (sem prefixo) |
| `Alt + Escape` | Encerrar o painel (sem prefixo) |
| `Ctrl + Alt + Arrows` | Mover-se entre painéis |
| `Ctrl + Alt + Shift + Arrows` | Redimensionar painéis |

### Janelas

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nova janela |
| `Prefix + k` | Encerrar a janela |
| `Prefix + r` | Renomear a janela |
| `Alt + 1-9` | Ir para a janela específica |
| `Alt + Arrow Left/Right` | Mover-se entre janelas |
| `Alt + Shift + Arrow Left/Right` | Mover a janela para a esquerda/direita |

### Sessões

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nova sessão |
| `Prefix + K` | Encerrar a sessão |
| `Prefix + R` | Renomear a sessão |
| `Prefix + N` | Próxima sessão |
| `Prefix + P` | Sessão anterior |
| `Alt + Arrow Up/Down` | Mover-se entre sessões |
| `Prefix + s` | Listar sessões |
| `Prefix + d` | Desanexar da sessão |

### Modo de cópia (estilo vi)

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Prefix + [` | Entrar no modo de cópia |
| `v` | Iniciar a seleção (no modo de cópia) |
| `y` | Copiar a seleção (no modo de cópia) |

### Geral

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Prefix + q` | Recarregar a configuração |
| `Prefix + ?` | Mostrar os atalhos do Tmux |
| `Prefix + :` | Prompt de comando |

### Funções de layout do Tmux

Essas funções devem ser executadas dentro de uma sessão do Tmux. Veja [Funções de layout do Tmux](25-terminal.md#tmux-layout-functions) para saber como cada uma se parece.

| Comando | Função |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Criar layout de desenvolvimento com editor, IA e terminal |
| `tdlm <ai> [<second_ai>]` | Criar layout de desenvolvimento por subdiretório |
| `tds` | Criar quadrado de desenvolvimento com editor, observador de diff, terminal e opencode |
| `tsl <count> <command>` | Criar layout de enxame com vários painéis |

## Terminal Ghostty

O Ghostty é um dos [terminais](25-terminal.md) que você pode instalar usando _Install > Terminal_ no menu do Omarchy.

| Atalho                  | Função              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nova divisão abaixo |
| `Ctrl + Shift + O` | Nova divisão ao lado |
| `Ctrl + Alt + Arrows` | Mover-se entre divisões |
| `Super + Ctrl + Shift + Arrows` | Redimensionar a divisão em 10 linhas |
| `Super + Ctrl + Shift + Alt + Arrows` | Redimensionar a divisão em 100 linhas |
| `Ctrl + Shift + T` | Nova guia  |
| `Ctrl + Shift + Arrows` | Mover-se entre guias |
| `Alt + Numbers` | Ir para a guia específica |
| `Shift + Pg Up/Down` | Percorrer o histórico |
| `Ctrl + Left mouse` | Abrir o link no navegador |

## Gerenciador de arquivos

| Atalho              | Função                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Ir para o caminho                     |
| `Space`               | Pré-visualizar o arquivo (as setas navegam) |
| `Alt + Up`       | Subir para a pasta pai        |

## Neovim (c/ lazyvim)

### Navegação

| Atalho                   | Função                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Mostrar as opções de comando            |
| `Space Space`              | Abrir o arquivo por pesquisa difusa      |
| `Space E`                  | Alternar a barra lateral                  |
| `Space G G`                | Mostrar os controles do git               |
| `Space S G`                | Pesquisar o conteúdo do arquivo             |
| `Ctrl + W W`               | Alternar entre a barra lateral e o editor |
| `Ctrl + Left/right arrow`  | Alterar o tamanho da barra lateral          |
| `Shift + H`                      | Ir para a guia de arquivo à esquerda             |
| `Shift + L`                      | Ir para a guia de arquivo à direita            |
| `Space B D`                | Fechar a guia de arquivo                  |

### Na barra lateral

| Atalho                   | Função                        |
| ------------------------ | ------------------------------- |
| `A`                        | Adicionar novo arquivo no diretório pai      |
| `Shift + A`                | Adicionar novo subdiretório no diretório pai    |
| `D`                        | Excluir o arquivo/diretório destacado     |
| `M`                        | Mover o arquivo/diretório destacado       |
| `R`                        | Renomear o arquivo/diretório destacado     |
| `?`                        | Mostrar a ajuda para todos os comandos      |

[Veja todos os atalhos do Neovim configurados pelo LazyVim](https://www.lazyvim.org/keymaps).

## Emojis rápidos

Você pode usar `Super + Ctrl + E` para mostrar um seletor de emojis completo que digita sua escolha diretamente no app em que você está, ou pode usar estas opções de acesso rápido. Pressione `Shift + CapsLock`, solte e depois digite as duas teclas a seguir.

| Atalho       | EM | Dica       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | sorriso      |
| `Shift + CapsLock M C` | 😂 | choro        |
| `Shift + CapsLock M L` | 😍 | amor       |
| `Shift + CapsLock M V` | ✌️ | vitória    |
| `Shift + CapsLock M H` | ❤️ | coração      |
| `Shift + CapsLock M Y` | 👍 | sim        |
| `Shift + CapsLock M N` | 👎 | não         |
| `Shift + CapsLock M F` | 🖕 | foda-se       |
| `Shift + CapsLock M W` | 🤞 | desejo       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | beijo       |
| `Shift + CapsLock M E` | 🙄 | revirada de olhos    |
| `Shift + CapsLock M I` | 😉 | piscadela       |
| `Shift + CapsLock M P` | 🙏 | oração |
| `Shift + CapsLock M D` | 🤤 | baba      |
| `Shift + CapsLock M M` | 💰 | dinheiro      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | brinde      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | saudação |
| `Shift + CapsLock M A` |💪 | braço |
| `Shift + CapsLock M B` |🤯 | explosão |

## Completações rápidas

| Atalho       | Completação       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Seu nome (como inserido na configuração)  |
| `Shift + CapsLock Space E` | Seu e-mail (como inserido na configuração)  |

Você pode adicionar mais itens seus editando `~/.XCompose` e, em seguida, executando `omarchy restart xcompose` no terminal para que as alterações sejam aplicadas.
