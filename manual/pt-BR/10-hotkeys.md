# Atalhos de teclado

Esta é a referência para todos os atalhos de teclado que o Omarchy configura. Você não precisa decorar tudo: `Super + K` mostra todos os principais atalhos de teclado na tela (`Super + Alt + K` para os do Tmux e `Super + Ctrl + K` para os do Herdr). Se você está apenas começando, leia primeiro [janelas e áreas de trabalho](08-navigation.md).

Super é a tecla Windows em um teclado de PC e Command em um teclado Mac.

## Como os atalhos de teclado são organizados

Todo atalho de teclado fica em um plano, definido pelos seus modificadores, e cada plano tem uma função. É isso que impede os atalhos de se misturarem, e significa que você geralmente consegue adivinhar onde algo fica.

| Plano | O que fica lá | Exemplos |
| --- | --- | --- |
| `Super + key` | O sistema: janelas, áreas de trabalho, layouts e menus principais | `Super + Space` menu do Omarchy, `Super + W` fechar janela, `Super + F` tela cheia |
| `Super + Shift + key` | Aplicativos | `Super + Shift + B` navegador, `Super + Shift + E` e-mail, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Painéis e menus do sistema | `Super + Ctrl + A` áudio, `Super + Ctrl + N` rede, `Super + Ctrl + C` menu de captura |
| `Super + Ctrl + Alt + key` | Ações rápidas e avisos | `Super + Ctrl + Alt + T` mostrar hora, `Super + Ctrl + Alt + B` bateria, `Super + Ctrl + Alt + C` captura de tela |

Adicionar `Alt` a um atalho de teclado oferece uma variante da mesma coisa, nunca algo sem relação:

- `Super + Shift + B` abre o navegador; `Super + Shift + Alt + B` abre uma janela privativa
- `Super + Shift + E` abre o e-mail; `Super + Shift + Alt + E` inicia um novo
- `Super + F` entra em tela cheia; `Super + Alt + F` ocupa toda a largura
- `Super + Ctrl + C` abre o menu de captura; `Super + Ctrl + Alt + C` pula o menu e faz uma captura de tela

Ao adicionar um atalho de teclado:

1. Escolha o plano pelo que ele faz, depois escolha a tecla.
2. Não mova um atalho de teclado existente para abrir espaço. Encontre uma tecla livre no plano certo.
3. Use `Alt` apenas para uma variante do atalho de teclado sem ele.

Alguns atalhos de teclado quebram essas regras porque são convenientes. `Shift` com uma seta ou `Tab` move ou inverte em vez de abrir um aplicativo, e `Print`, as teclas de mídia, `Alt + Tab` e `Ctrl + Alt + Del` funcionam como em qualquer outro lugar. São exceções, não padrões para copiar.

Se um padrão não servir para você (digamos que você queira `Super + Shift + S` para capturas de tela como no Windows), reatribua em _Setup > Keyboard > Keybindings_ no menu do Omarchy.

## Navegação

Veja [janelas e áreas de trabalho](08-navigation.md) para um passo a passo disso.

### Menus e ajuda

| Atalho de teclado | Função |
| --- | --- |
| `Super + Space` | Menu do Omarchy (aplicativos e todo o resto) |
| `Super + Alt + Space` | Grade de aplicativos |
| `Super + D` | Começar ou parar de falar com a Omi (diga "stop" para encerrar) |
| `Super + Escape` | Menu do sistema (suspender, reiniciar etc.) |
| `Super + Ctrl + L` | Bloquear o computador |
| `Super + K` | Mostrar todos os atalhos de teclado |
| `Super + Alt + K` | Mostrar atalhos de teclado do tmux |
| `Super + Ctrl + K` | Mostrar atalhos de teclado do herdr |
| `Super + I` | Alternar idioma de entrada (com mais de um layout ou método de entrada) |
| `Super + Shift + I` | Voltar o idioma de entrada |

### Janelas e foco

| Atalho de teclado | Função |
| --- | --- |
| `Super + W` or `Super + Q` | Fechar janela |
| `Ctrl + Alt + Del` | Fechar todas as janelas |
| `Super + M` | Minimizar janela para o dock |
| `Super + T` | Alternar janela entre mosaico/flutuante |
| `Super + J` | Alternar posição da janela (horizontal/vertical) |
| `Super + O` | Alternar janela destacada para sticky'n'floating |
| `Super + F` | Entrar em tela cheia |
| `Super + Alt + F` | Ocupar toda a largura |
| `Super + Ctrl + F` | Entrar em tela cheia dentro da janela |
| `Super + Arrow` | Mover o foco para a janela na direção da seta, cruzando para o monitor daquele lado na borda da tela |
| `Super + Shift + Arrow` | Trocar janela com outra na direção da seta, incluindo uma no monitor daquele lado |
| `Super + Left Mouse` | Arrastar a janela |
| `Super + Right Mouse` | Redimensionar janela |
| `Alt + Tab` | Avançar entre as janelas na área de trabalho ativa |
| `Alt + Shift + Tab` | Voltar entre as janelas na área de trabalho ativa |

### Layouts

| Atalho de teclado | Função |
| --- | --- |
| `Super + L` | Percorrer os layouts dwindle, floating e scrolling |
| `Super + Alt + L` | Percorrer os layouts na ordem inversa |

### Áreas de trabalho

| Atalho de teclado | Função |
| --- | --- |
| `Super + 1…9/0` | Ir para uma área de trabalho específica (0 é 10) no monitor em foco |
| `Super + Tab` | Ir para a próxima área de trabalho no monitor em foco |
| `Super + Shift + Tab` | Ir para a área de trabalho anterior no monitor em foco |
| `Super + Ctrl + Tab` | Ir para a área de trabalho usada anteriormente no monitor em foco |
| `Super + Shift + 1…9/0` | Mover janela para a área de trabalho no monitor em foco |
| `Super + Shift + Alt + 1…9/0` | Mover janela para a área de trabalho no monitor em foco sem acompanhar |
| `Super + Scroll Wheel` | Rolar pelas áreas de trabalho no monitor em foco |
| `Super + S` | Alternar o scratchpad completo |
| `Super + Alt + S` | Mover janela para o scratchpad completo |
| `Super + U` | Mostrar ou ocultar a área de trabalho dos agentes, onde os agentes trabalham sem atrapalhar você |
| `Super + the key above Tab` (acento grave em layouts dos EUA) | Alternar o console Quake |
| `Super + Shift + the key above Tab` (acento grave em layouts dos EUA) | Mover janela para o console Quake |

Em um touchpad, gestos com três e quatro dedos alternam áreas de trabalho, movem janelas e abrem o menu e o console Quake; veja [teclado, mouse e trackpad](35-keyboard-mouse-trackpad.md) para os gestos.

### Monitores e zoom

| Atalho de teclado | Função |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Mover janela para o monitor naquela direção |
| `Super + Shift + Alt + Arrows` | Mover área de trabalho para o monitor naquela direção |
| `Ctrl + Alt + Tab`| Avançar o foco entre os monitores |
| `Ctrl + Alt + Shift + Tab`| Voltar o foco entre os monitores |
| `Super + /` | Avançar pelas opções de escala do monitor |
| `Super + Alt + /` | Voltar pelas opções de escala do monitor |
| `Super + Ctrl + Z` | Ampliar a tela (repita para ampliar mais) |
| `Super + Ctrl + Alt + Z` | Reduzir totalmente o zoom da tela |

### Redimensionar janelas

| Atalho de teclado | Função |
| --- | --- |
| `Super + Minus` | Expandir janela para a esquerda |
| `Super + Equal` | Encolher janela para a esquerda |
| `Super + Shift + Minus` | Encolher janela para cima |
| `Super + Shift + Equal` | Expandir janela para baixo |
| `Super + Alt + Minus/Equal` | O mesmo redimensionamento em passos menores |
| `Super + Ctrl + Minus/Equal` | O mesmo redimensionamento em passos maiores |
| `Super + Alt + Home` | Salvar largura da janela |
| `Super + Home` | Restaurar largura salva da janela |

O redimensionamento usa as duas teclas à direita do 0, independentemente do que seu teclado imprime nelas: `-` e `=` em teclados dos EUA, `+` e `´` em dinamarquês e sueco, `+` e `\` em norueguês, `ß` e `´` em alemão, `'` e `¡` em espanhol e `-` e `^` em japonês (JIS). `Super + K` lista como seu teclado imprime. No JIS, `Super + ^` é `Super + Equal`, enquanto `Super + Shift + -` (que digita `=`) é `Super + Shift + Minus`. A escala do monitor e o gerenciador de senhas usam `/`; em layouts que digitam `/` apenas com Shift, como a maioria dos europeus, eles usam a tecla à esquerda do Shift direito (`-` em dinamarquês e alemão).

### Grupos de janelas

| Atalho de teclado | Função |
| --- | --- |
| `Super + G` | Alternar agrupamento de janelas |
| `Super + Alt + G` | Tirar janela do agrupamento |
| `Super + Alt + Tab` | Percorrer janelas no agrupamento |
| `Super + Alt + Shift + Tab` | Percorrer para trás janelas no agrupamento |
| `Super + Alt + Scroll Wheel` | Percorrer janelas no agrupamento |
| `Super + Alt + 1/2/3/4/5` | Ir para uma janela específica no agrupamento |
| `Super + Alt + Arrow` | Mover janela para o agrupamento na direção da seta, incluindo uma no monitor daquele lado |
| `Super + Ctrl + Left/Right` | Mover-se entre janelas dentro de um grupo em mosaico |

## Controles do sistema

| Atalho de teclado                  | Função              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Painel de áudio    |
| `Super + Ctrl + B`           | Painel Bluetooth    |
| `Super + Ctrl + N`           | Painel Wi-Fi/rede    |
| `Super + Ctrl + D`           | Painel de exibição    |
| `Super + Ctrl + P`           | Painel de energia    |
| `Super + Ctrl + X`           | Painel de agentes    |
| `Super + Ctrl + Alt + D`           | Painel de calendário    |
| `Super + Ctrl + Alt + E`           | Painel de relógio mundial    |
| `Super + Ctrl + 1-9`           | Alternar painel da barra por posição    |
| `Super + Ctrl + S` | Menu de compartilhamento (via LocalSend) |
| `Super + Ctrl + C` | Menu de captura (captura de tela, gravação, seletor de cores) |
| `Super + Ctrl + O` | Menu de alternâncias |
| `Super + Ctrl + H` | Menu de hardware |
| `Super + Ctrl + E` | Seletor de emojis |
| `Super + Ctrl + .` | Transcodificar mídia |
| `Super + Shift + Ctrl + A` | Iniciar seu agente padrão |
| `Power` key | Menu do sistema |
| `Copilot` key | Começar ou parar de falar com a Omi |

## Ajustes

| Atalho de teclado                  | Função              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Brilho máximo da tela |
| `Shift + Brightness Down` | Brilho mínimo da tela |
| `Alt + Brightness Up/Down` | Ajustes precisos de brilho de 1% |
| `Alt + Volume Up/Down` | Ajustes precisos de volume de 1% |
| `Keyboard Brightness Up/Down` | Luz de fundo do teclado mais forte/mais fraca |
| `Keyboard Backlight` | Percorrer os níveis de luz de fundo do teclado |
| `Ctrl + Brightness Up/Down` | Luz de fundo do teclado mais forte/mais fraca, em teclados sem teclas próprias |
| `Mic Mute` | Silenciar o microfone |
| `Shift + Mute` | Alternar saída de áudio |
| `Touchpad Toggle` | Ligar ou desligar o touchpad |
| `Display` key | Percorrer o layout da área de trabalho |
| `Alt + Play` | Próxima faixa |
| `Alt + Shift + Play` | Faixa anterior |

## Abrir aplicativos

| Atalho de teclado                  | Função              |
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
| `Super + Shift + D`           | Docker (lazydocker, depois de instalado)    |
| `Super + Shift + T`           | Atividade (btop)    |
| `Super + Shift + N`           | Editor (Plain, ou seu padrão escolhido)  |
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
| `Super + Shift + Alt + X`           | X (nova publicação) |
| `Super + Shift + Y`           | YouTube |

Altere ou adicione atalhos de teclado em _Setup > Keyboard > Keybindings_.

Na edição da China, os atalhos de teclado para serviços que não funcionam na China continental levam aos seus equivalentes locais: `Super + Shift + A` abre DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap e `Super + Shift + X` Weibo. Os atalhos de teclado de Spotify, Signal, HEY, WhatsApp, Google Messages e Google Photos ficam sem atribuição lá.

## Área de transferência universal

| Atalho de teclado                  | Função              |
| ----------------------- | --------------------- |
| `Super + A`           | Selecionar tudo em aplicativos que aceitam `Ctrl + A`    |
| `Super + C`           | Copiar    |
| `Super + X`           | Cortar (não no terminal)    |
| `Super + V`           | Colar    |
| `Super + Ctrl + V`           | Gerenciador da área de transferência    |

Isso funciona em todo lugar, inclusive no terminal. Veja [área de transferência](11-unified-clipboard-history.md).

## Captura

| Atalho de teclado              | Função                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Captura de tela                      |
| `Super + Ctrl + Alt + C`            | Captura de tela (a mesma captura, para teclados sem tecla Print Screen) |
| `Super + Ctrl + C` | Menu de captura |
| `Alt + Print Screen`            | Gravação de tela                     |
| `Super + Shift + Ctrl + Alt + C` | Gravação de tela sem áudio, pulando o menu (pressione de novo para parar) |
| `Super + Print Screen` | Seletor de cores |
| `Super + Ctrl + Print Screen` | Extração de texto para a área de transferência |
| `Super + Alt + [` | Diminuir a sobreposição da webcam durante a gravação |
| `Super + Alt + ]` | Aumentar a sobreposição da webcam durante a gravação |
| `Alt + Shift + L` | Copiar a URL atual do webapp ou navegador |
| `Alt + Shift + D` | Baixar o vídeo na página atual para `~/Videos` |
| `Alt + Space` | Iniciar/parar ditado (exige _Setup > Dictation > Engine_) |
| `Right Alt` | Segure para ditar (exige _Setup > Dictation > Engine_) |

Com gravações de tela, o atalho de teclado primeiro pergunta qual áudio você quer, depois começa a gravar. Pressione de novo para parar. Veja [capturas de tela e gravação](14-screenshots-recording.md) para os detalhes.

Todas as opções de captura também estão acessíveis em _Trigger > Capture_ no menu do Omarchy (`Super + Space`).

## Notificações

| Atalho de teclado                  | Função              |
| ----------------------- | --------------------- |
| `Super + ,` | Agir sobre a notificação mais recente: abri-la ou pressionar seu único botão, escolher entre suas opções ou dispensá-la quando não tiver nenhuma  |
| `Super + Shift + ,` | Dispensar todas as notificações |
| `Super + Ctrl + ,` | Controlar notificações com o teclado  |
| `Super + Alt + ,` | Dispensar a notificação mais recente  |
| `Super + Shift + Alt + ,` | Abrir histórico de notificações  |
| `Super + Ctrl + Alt + ,` | Alternar silenciamento de notificações  |

## Estilo

| Atalho de teclado                  | Função              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Escolher um novo tema (também `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Escolher fundo do tema (também `Super + Ctrl + Space`) |
| `Super + Backspace` | Alternar transparência em uma janela |
| `Super + Ctrl + Backspace` | Alternar proporção quadrada de janela única |

Adicione suas próprias imagens de fundo com _Appearance > Background > Install_ no menu do Omarchy.

Todas as opções de estilo também estão acessíveis em _Appearance_ no menu do Omarchy (`Super + Space`).

## Alternâncias

| Atalho de teclado                  | Função              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Alternar bloqueio por inatividade |
| `Super + Ctrl + Delete` | Ligar/desligar a tela do laptop |
| `Super + Ctrl + Alt + Delete` | Alternar espelhamento da tela do laptop |
| `Super + Shift + Space` | Alternar a barra superior  |
| `Shift + Play` | Mudar para a próxima fonte de mídia |
| `Super + Shift + Backspace` | Alternar espaçamentos entre janelas |
| `Super + Ctrl + Alt + F` | Alternar área de trabalho em tela cheia (barra superior + espaçamentos entre janelas) |

## Lembretes

| Atalho de teclado                  | Função              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Definir um lembrete  |
| `Super + Ctrl + Alt + R` | Ver todos os lembretes  |
| `Super + Ctrl + Shift + R` | Limpar todos os lembretes  |

## Avisos

| Atalho de teclado                  | Função              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Mostrar a hora como notificação  |
| `Super + Ctrl + Alt + B` | Mostrar a bateria como notificação  |
| `Super + Ctrl + Alt + W` | Alternar o clima como notificação  |

## Tmux

A maioria dos atalhos de teclado do Tmux começa com a tecla de prefixo: pressione-a, solte e depois pressione a próxima tecla. O prefixo é `Ctrl + Space` (`Ctrl + B` também funciona). Você pode alterar esses atalhos de teclado em `~/.config/tmux/tmux.conf`. Veja [terminal](25-terminal.md#tmux) para saber o que é o Tmux.

### Painéis

| Atalho de teclado                  | Função              |
| ----------------------- | --------------------- |
| `Prefix + v` | Dividir painel ao lado (vertical) |
| `Prefix + h` | Dividir painel abaixo (horizontal) |
| `Prefix + x` | Encerrar painel |
| `Prefix + z` | Alternar zoom do painel (tela cheia) |
| `Alt + Return` | Dividir painel abaixo (sem prefixo) |
| `Alt + Shift + Return` | Dividir painel ao lado (sem prefixo) |
| `Alt + Escape` | Encerrar painel (sem prefixo) |
| `Ctrl + Alt + Arrows` | Mover-se entre painéis |
| `Ctrl + Alt + Shift + Arrows` | Redimensionar painéis |

### Janelas

| Atalho de teclado                  | Função              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nova janela |
| `Prefix + k` | Encerrar janela |
| `Prefix + r` | Renomear janela |
| `Alt + 1-9` | Ir para uma janela específica |
| `Alt + Arrow Left/Right` | Mover-se entre janelas |
| `Alt + Shift + Arrow Left/Right` | Mover janela para a esquerda/direita |

### Sessões

| Atalho de teclado                  | Função              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nova sessão |
| `Prefix + K` | Encerrar sessão |
| `Prefix + R` | Renomear sessão |
| `Prefix + N` | Próxima sessão |
| `Prefix + P` | Sessão anterior |
| `Alt + Arrow Up/Down` | Mover-se entre sessões |
| `Prefix + s` | Listar sessões |
| `Prefix + d` | Desconectar da sessão |

### Modo de cópia (estilo vi)

| Atalho de teclado                  | Função              |
| ----------------------- | --------------------- |
| `Prefix + [` | Entrar no modo de cópia |
| `v` | Iniciar seleção (no modo de cópia) |
| `y` | Copiar seleção (no modo de cópia) |

### Geral

| Atalho de teclado                  | Função              |
| ----------------------- | --------------------- |
| `Prefix + q` | Recarregar configuração |
| `Prefix + ?` | Mostrar atalhos de teclado do Tmux |
| `Prefix + :` | Prompt de comando |

### Funções de layout do Tmux

Essas funções precisam ser executadas dentro de uma sessão do Tmux. Veja [funções de layout do Tmux](25-terminal.md#tmux-layout-functions) para saber como cada uma é.

| Comando | Função |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Criar layout de desenvolvimento com editor, IA e terminal |
| `tdlm <ai> [<second_ai>]` | Criar layout de desenvolvimento por subdiretório |
| `tds` | Criar quadrado de desenvolvimento com editor, observador de diff, terminal e opencode |
| `tsl <count> <command>` | Criar layout em enxame com vários painéis |

## Terminal Ghostty

O Ghostty é um dos [terminais](25-terminal.md) que você pode instalar usando _Install > Terminal_ no menu do Omarchy.

| Atalho de teclado                  | Função              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nova divisão abaixo |
| `Ctrl + Shift + O` | Nova divisão ao lado |
| `Ctrl + Alt + Arrows` | Mover-se entre divisões |
| `Super + Ctrl + Shift + Arrows` | Redimensionar divisão em 10 linhas |
| `Super + Ctrl + Shift + Alt + Arrows` | Redimensionar divisão em 100 linhas |
| `Ctrl + Shift + T` | Nova aba  |
| `Ctrl + Shift + Arrows` | Mover-se entre abas |
| `Alt + Numbers` | Ir para uma aba específica |
| `Shift + Pg Up/Down` | Rolar o histórico |
| `Ctrl + Left mouse` | Abrir link no navegador |

## Gerenciador de arquivos

| Atalho de teclado              | Função                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Ir para o caminho                     |
| `Space`               | Visualizar arquivo (setas navegam) |
| `Alt + Up`       | Subir para a pasta pai        |

## Neovim (com lazyvim)

### Navegação

| Atalho de teclado                   | Função                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Mostrar opções de comando            |
| `Space Space`              | Abrir arquivo por busca aproximada      |
| `Space E`                  | Alternar barra lateral                  |
| `Space G G`                | Mostrar controles do git               |
| `Space S G`                | Pesquisar conteúdo do arquivo             |
| `Ctrl + W W`               | Alternar entre barra lateral e editor |
| `Ctrl + Left/right arrow`  | Alterar tamanho da barra lateral          |
| `Shift + H`                      | Ir para a aba de arquivo à esquerda             |
| `Shift + L`                      | Ir para a aba de arquivo à direita            |
| `Space B D`                | Fechar aba de arquivo                  |

### Na barra lateral

| Atalho de teclado                   | Função                        |
| ------------------------ | ------------------------------- |
| `A`                        | Adicionar novo arquivo no diretório pai      |
| `Shift + A`                | Adicionar novo subdiretório no diretório pai    |
| `D`                        | Excluir arquivo/diretório destacado     |
| `M`                        | Mover arquivo/diretório destacado       |
| `R`                        | Renomear arquivo/diretório destacado     |
| `?`                        | Mostrar ajuda para todos os comandos      |

[Veja todos os atalhos de teclado do Neovim configurados pelo LazyVim](https://www.lazyvim.org/keymaps).

## Emojis rápidos

Você pode usar `Super + Ctrl + E` para mostrar um seletor de emojis completo que digita sua escolha direto no aplicativo em que você está, ou pode usar estas opções de acesso rápido. Pressione `Shift + CapsLock`, solte e depois digite as duas teclas seguintes.

| Atalho de teclado       | EM | Dica       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | sorriso      |
| `Shift + CapsLock M C` | 😂 | choro        |
| `Shift + CapsLock M L` | 😍 | amor       |
| `Shift + CapsLock M V` | ✌️ | vitória    |
| `Shift + CapsLock M H` | ❤️ | coração      |
| `Shift + CapsLock M Y` | 👍 | sim        |
| `Shift + CapsLock M N` | 👎 | não         |
| `Shift + CapsLock M F` | 🖕 | foda       |
| `Shift + CapsLock M W` | 🤞 | desejo       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | beijo       |
| `Shift + CapsLock M E` | 🙄 | revirar os olhos    |
| `Shift + CapsLock M I` | 😉 | piscada       |
| `Shift + CapsLock M P` | 🙏 | rezar |
| `Shift + CapsLock M D` | 🤤 | babar      |
| `Shift + CapsLock M M` | 💰 | dinheiro      |
| `Shift + CapsLock M X` | 🎉 | comemorar |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | brinde      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | saudação |
| `Shift + CapsLock M A` |💪 | braço |
| `Shift + CapsLock M B` |🤯 | explodindo |

## Completações rápidas

| Atalho de teclado       | Completação       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (travessão)   |
| `Shift + CapsLock Space N` | Seu nome (como informado na configuração)  |
| `Shift + CapsLock Space E` | Seu e-mail (como informado na configuração)  |

Você pode adicionar mais dos seus editando `~/.XCompose` e depois executando `omarchy restart xcompose` no terminal para que as alterações sejam reconhecidas.
