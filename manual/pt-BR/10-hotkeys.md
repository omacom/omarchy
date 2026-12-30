# Teclas de atalho

Esta é a referência para todas as teclas de atalho que o Omarchy configura. Você não precisa decorar tudo: `Super + K` mostra todas as principais teclas de atalho na tela (`Super + Alt + K` para as do Tmux e `Super + Ctrl + K` para as do Herdr). Se você está só começando, leia [janelas e áreas de trabalho](08-navigation.md) primeiro.

Super é a tecla Windows em um teclado de PC e Command em um teclado Mac.

## Como as teclas de atalho são organizadas

Toda tecla de atalho fica em um plano, definido pelos seus modificadores, e cada plano tem uma função. É isso que impede as teclas de atalho de se misturarem, e significa que você geralmente consegue adivinhar onde algo fica.

| Plano | O que fica lá | Exemplos |
| --- | --- | --- |
| `Super + key` | O sistema: janelas, áreas de trabalho, layouts e menus principais | `Super + Space` menu Omarchy, `Super + W` fechar janela, `Super + F` tela cheia |
| `Super + Shift + key` | Aplicativos | `Super + Shift + B` navegador, `Super + Shift + E` e-mail, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Painéis e menus do sistema | `Super + Ctrl + A` áudio, `Super + Ctrl + N` rede, `Super + Ctrl + C` menu de captura |
| `Super + Ctrl + Alt + key` | Ações rápidas e avisos | `Super + Ctrl + Alt + T` mostrar a hora, `Super + Ctrl + Alt + B` bateria, `Super + Ctrl + Alt + C` captura de tela |

Adicionar `Alt` a uma tecla de atalho oferece uma variante da mesma coisa, nunca algo sem relação:

- `Super + Shift + B` abre o navegador; `Super + Shift + Alt + B` abre uma janela privativa
- `Super + Shift + E` abre o e-mail; `Super + Shift + Alt + E` começa um novo
- `Super + F` entra em tela cheia; `Super + Alt + F` ocupa toda a largura
- `Super + Ctrl + C` abre o menu de captura; `Super + Ctrl + Alt + C` pula o menu e tira uma captura de tela

Ao adicionar uma tecla de atalho:

1. Escolha o plano pelo que ela faz, depois escolha a tecla.
2. Não mova uma tecla de atalho existente para abrir espaço. Encontre uma tecla livre no plano certo.
3. Só use `Alt` para uma variante da tecla de atalho sem ele.

Algumas teclas de atalho quebram essas regras porque são convenientes. `Shift` com uma seta ou `Tab` move ou inverte em vez de abrir um aplicativo, e `Print`, as teclas de mídia, `Alt + Tab` e `Ctrl + Alt + Del` funcionam do mesmo jeito que em qualquer outro lugar. São exceções, não padrões para copiar.

Se um padrão não combina com você (digamos que você queira `Super + Shift + S` para capturas de tela como no Windows), remapeie em _Configuração > Teclado > Teclas de atalho_ no menu Omarchy.

## Navegação

Veja [janelas e áreas de trabalho](08-navigation.md) para um passo a passo dessas teclas.

### Menus e ajuda

| Tecla de atalho | Função |
| --- | --- |
| `Super + Space` | Menu Omarchy (aplicativos e todo o resto) |
| `Super + Alt + Space` | Grade de aplicativos |
| `Super + D` | Começar ou parar de falar com Omi (diga "stop" para encerrar) |
| `Super + Escape` | Menu do sistema (suspender, reiniciar etc.) |
| `Super + Ctrl + L` | Bloquear o computador |
| `Super + K` | Mostrar todas as teclas de atalho |
| `Super + Alt + K` | Mostrar teclas de atalho do tmux |
| `Super + Ctrl + K` | Mostrar teclas de atalho do herdr |
| `Super + I` | Alternar idioma de entrada (com mais de um layout ou método de entrada) |
| `Super + Shift + I` | Voltar o idioma de entrada |

### Janelas e foco

| Tecla de atalho | Função |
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
| `Super + Shift + Arrow` | Trocar a janela com outra na direção da seta, incluindo uma no monitor daquele lado |
| `Super + Left Mouse` | Arrastar a janela |
| `Super + Right Mouse` | Redimensionar a janela |
| `Alt + Tab` | Avançar pelas janelas na área de trabalho ativa |
| `Alt + Shift + Tab` | Retroceder pelas janelas na área de trabalho ativa |

### Layouts

| Tecla de atalho | Função |
| --- | --- |
| `Super + L` | Percorrer os layouts dwindle, floating e scrolling |
| `Super + Alt + L` | Percorrer os layouts em ordem inversa |

### Áreas de trabalho

| Tecla de atalho | Função |
| --- | --- |
| `Super + 1…9/0` | Ir para uma área de trabalho específica (0 é 10) no monitor em foco |
| `Super + Tab` | Ir para a próxima área de trabalho no monitor em foco |
| `Super + Shift + Tab` | Ir para a área de trabalho anterior no monitor em foco |
| `Super + Ctrl + Tab` | Ir para a área de trabalho anterior à atual no monitor em foco |
| `Super + Shift + 1…9/0` | Mover a janela para uma área de trabalho no monitor em foco |
| `Super + Shift + Alt + 1…9/0` | Mover a janela para uma área de trabalho no monitor em foco sem acompanhar |
| `Super + Scroll Wheel` | Rolar pelas áreas de trabalho no monitor em foco |
| `Super + S` | Alternar o scratchpad completo |
| `Super + Alt + S` | Mover a janela para o scratchpad completo |
| `Super + U` | Mostrar ou ocultar a área de trabalho dos agentes, onde os agentes trabalham sem atrapalhar você |
| `Super + the key above Tab` (grave on US layouts) | Alternar o console Quake |
| `Super + Shift + the key above Tab` (grave on US layouts) | Mover a janela para o console Quake |

Em um touchpad, gestos com três e quatro dedos alternam áreas de trabalho, movem janelas e abrem o menu e o console Quake; veja [teclado, mouse e trackpad](35-keyboard-mouse-trackpad.md) para os gestos.

### Monitores e zoom

| Tecla de atalho | Função |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Mover a janela para o monitor naquela direção |
| `Super + Shift + Alt + Arrows` | Mover a área de trabalho para o monitor naquela direção |
| `Ctrl + Alt + Tab`| Avançar o foco pelos monitores |
| `Ctrl + Alt + Shift + Tab`| Retroceder o foco pelos monitores |
| `Super + /` | Avançar pelas opções de escala do monitor |
| `Super + Alt + /` | Retroceder pelas opções de escala do monitor |
| `Super + Ctrl + Z` | Ampliar na tela (repita para ampliar mais) |
| `Super + Ctrl + Alt + Z` | Reduzir totalmente o zoom da tela |

### Redimensionando janelas

| Tecla de atalho | Função |
| --- | --- |
| `Super + Minus` | Expandir a janela para a esquerda |
| `Super + Equal` | Encolher a janela pela esquerda |
| `Super + Shift + Minus` | Encolher a janela para cima |
| `Super + Shift + Equal` | Expandir a janela para baixo |
| `Super + Alt + Minus/Equal` | O mesmo redimensionamento em passos menores |
| `Super + Ctrl + Minus/Equal` | O mesmo redimensionamento em passos maiores |
| `Super + Alt + Home` | Salvar a largura da janela |
| `Super + Home` | Restaurar a largura salva da janela |

O redimensionamento usa as duas teclas à direita do 0, seja lá o que o seu teclado imprime nelas: `-` e `=` em teclados dos EUA, `+` e `´` em dinamarqueses e suecos, `+` e `\` em noruegueses, `ß` e `´` em alemães, `'` e `¡` em espanhóis e `-` e `^` em japoneses (JIS). `Super + K` as lista como o seu teclado as imprime. No JIS, `Super + ^` é `Super + Equal`, enquanto `Super + Shift + -` (que digita `=`) é `Super + Shift + Minus`. A escala do monitor e o gerenciador de senhas usam `/`; em layouts que só digitam `/` com Shift, como a maioria dos europeus, eles usam a tecla à esquerda do Shift direito (`-` em dinamarquês e alemão).

### Grupos de janelas

| Tecla de atalho | Função |
| --- | --- |
| `Super + G` | Alternar o agrupamento de janelas |
| `Super + Alt + G` | Tirar a janela do agrupamento |
| `Super + Alt + Tab` | Percorrer as janelas do agrupamento |
| `Super + Alt + Shift + Tab` | Retroceder pelas janelas do agrupamento |
| `Super + Alt + Scroll Wheel` | Percorrer as janelas do agrupamento |
| `Super + Alt + 1/2/3/4/5` | Ir para uma janela específica do agrupamento |
| `Super + Alt + Arrow` | Mover a janela para dentro do agrupamento na direção da seta, incluindo uma no monitor daquele lado |
| `Super + Ctrl + Left/Right` | Mover-se entre janelas dentro de um grupo em mosaico |

## Controles do sistema

| Tecla de atalho                  | Função              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Painel de áudio    |
| `Super + Ctrl + B`           | Painel de Bluetooth    |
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
| `Super + Shift + Copilot` key | Menu Omarchy |

## Ajustes

| Tecla de atalho                  | Função              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Brilho máximo da tela |
| `Shift + Brightness Down` | Brilho mínimo da tela |
| `Alt + Brightness Up/Down` | Alterações precisas de brilho de 1% |
| `Alt + Volume Up/Down` | Alterações precisas de volume de 1% |
| `Keyboard Brightness Up/Down` | Luz de fundo do teclado mais forte/mais fraca |
| `Keyboard Backlight` | Percorrer os níveis da luz de fundo do teclado |
| `Ctrl + Brightness Up/Down` | Luz de fundo do teclado mais forte/mais fraca, em teclados sem teclas próprias |
| `Mic Mute` | Silenciar o microfone |
| `Shift + Mute` | Trocar a saída de áudio |
| `Touchpad Toggle` | Ligar ou desligar o touchpad |
| `Display` key | Percorrer o layout da área de trabalho |
| `Alt + Play` | Próxima faixa |
| `Alt + Shift + Play` | Faixa anterior |

## Abrindo aplicativos

| Tecla de atalho                  | Função              |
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
| `Super + Shift + N`           | Editor (Plain, ou o padrão que você escolheu)  |
| `Super + Shift + C`           | Calendário ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-mail ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Novo e-mail ([HEY](https://hey.com/))  |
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

Altere ou adicione teclas de atalho em _Configuração > Teclado > Teclas de atalho_.

Na edição para a China, as teclas de atalho de serviços que não funcionam na China continental levam aos equivalentes locais: `Super + Shift + A` abre DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap e `Super + Shift + X` Weibo. As teclas de atalho de Spotify, Signal, HEY, WhatsApp, Google Messages e Google Photos ficam sem atribuição lá.

## Área de transferência universal

| Tecla de atalho                  | Função              |
| ----------------------- | --------------------- |
| `Super + A`           | Selecionar tudo em aplicativos que suportam `Ctrl + A`    |
| `Super + C`           | Copiar    |
| `Super + X`           | Cortar (não no terminal)    |
| `Super + V`           | Colar    |
| `Super + Ctrl + V`           | Gerenciador da área de transferência    |

Elas funcionam em todo lugar, inclusive no terminal. Veja [área de transferência](11-unified-clipboard-history.md).

## Captura

| Tecla de atalho              | Função                       |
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
| `Alt + Shift + L` | Copiar a URL atual do webapp ou do navegador |
| `Alt + Shift + D` | Baixar o vídeo da página atual para `~/Videos` |
| `Alt + Space` | Iniciar/parar o ditado (requer _Configuração > Ditado > Mecanismo_) |
| `Right Alt` | Segurar para ditar (requer _Configuração > Ditado > Mecanismo_) |

Com gravações de tela, a tecla de atalho primeiro pergunta qual áudio você quer, depois começa a gravar. Pressione de novo para parar. Veja [capturas de tela e gravação](14-screenshots-recording.md) para os detalhes.

Todas as opções de captura também estão acessíveis em _Acionador > Captura_ no menu Omarchy (`Super + Space`).

## Notificações

| Tecla de atalho                  | Função              |
| ----------------------- | --------------------- |
| `Super + ,` | Agir na notificação mais recente: abri-la ou pressionar seu único botão, escolher entre suas opções, ou dispensá-la quando ela não tiver nenhuma  |
| `Super + Shift + ,` | Dispensar todas as notificações |
| `Super + Ctrl + ,` | Controlar as notificações com o teclado  |
| `Super + Alt + ,` | Dispensar a notificação mais recente  |
| `Super + Shift + Alt + ,` | Abrir o histórico de notificações  |
| `Super + Ctrl + Alt + ,` | Alternar o silenciamento de notificações  |

## Estilo

| Tecla de atalho                  | Função              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Escolher um novo tema (também `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Escolher o fundo do tema (também `Super + Ctrl + Space`) |
| `Super + Backspace` | Alternar a transparência em uma janela |
| `Super + Ctrl + Backspace` | Alternar a proporção quadrada de janela única |

Adicione suas próprias imagens de fundo com _Aparência > Fundo > Instalar_ no menu Omarchy.

Todas as opções de estilo também estão acessíveis em _Aparência_ no menu Omarchy (`Super + Space`).

## Alternâncias

| Tecla de atalho                  | Função              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Alternar o bloqueio por inatividade |
| `Super + Ctrl + Delete` | Ligar/desligar a tela do laptop |
| `Super + Ctrl + Alt + Delete` | Alternar o espelhamento da tela do laptop |
| `Super + Shift + Space` | Alternar a barra superior  |
| `Shift + Play` | Mudar para a próxima fonte de mídia |
| `Super + Shift + Backspace` | Alternar os espaçamentos entre janelas |
| `Super + Ctrl + Alt + F` | Alternar a área de trabalho em tela cheia (barra superior + espaçamentos entre janelas) |

## Lembretes

| Tecla de atalho                  | Função              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Definir um lembrete  |
| `Super + Ctrl + Alt + R` | Ver todos os lembretes  |
| `Super + Ctrl + Shift + R` | Limpar todos os lembretes  |

## Avisos

| Tecla de atalho                  | Função              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Mostrar a hora como notificação  |
| `Super + Ctrl + Alt + B` | Mostrar a bateria como notificação  |
| `Super + Ctrl + Alt + W` | Alternar o clima como notificação  |

## Tmux

A maioria das teclas de atalho do Tmux começa com a tecla de prefixo: pressione-a, solte e depois pressione a próxima tecla. O prefixo é `Ctrl + Space` (`Ctrl + B` também funciona). Você pode alterar essas teclas de atalho em `~/.config/tmux/tmux.conf`. Veja [terminal](25-terminal.md#tmux) para saber o que é o Tmux.

### Painéis

| Tecla de atalho                  | Função              |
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

| Tecla de atalho                  | Função              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nova janela |
| `Prefix + k` | Encerrar a janela |
| `Prefix + r` | Renomear a janela |
| `Alt + 1-9` | Ir para uma janela específica |
| `Alt + Arrow Left/Right` | Mover-se entre janelas |
| `Alt + Shift + Arrow Left/Right` | Mover a janela para a esquerda/direita |

### Sessões

| Tecla de atalho                  | Função              |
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

| Tecla de atalho                  | Função              |
| ----------------------- | --------------------- |
| `Prefix + [` | Entrar no modo de cópia |
| `v` | Começar a seleção (no modo de cópia) |
| `y` | Copiar a seleção (no modo de cópia) |

### Geral

| Tecla de atalho                  | Função              |
| ----------------------- | --------------------- |
| `Prefix + q` | Recarregar a configuração |
| `Prefix + ?` | Mostrar as teclas de atalho do Tmux |
| `Prefix + :` | Prompt de comando |

### Funções de layout do Tmux

Essas funções precisam ser executadas dentro de uma sessão do Tmux. Veja [funções de layout do Tmux](25-terminal.md#tmux-layout-functions) para saber como cada uma fica.

| Comando | Função |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Criar layout de desenvolvimento com editor, IA e terminal |
| `tdlm <ai> [<second_ai>]` | Criar layout de desenvolvimento por subdiretório |
| `tds` | Criar quadrado de desenvolvimento com editor, observador de diff, terminal e opencode |
| `tsl <count> <command>` | Criar layout swarm com vários painéis |

## Terminal Ghostty

O Ghostty é um dos [terminais](25-terminal.md) que você pode instalar usando _Instalar > Terminal_ no menu Omarchy.

| Tecla de atalho                  | Função              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nova divisão abaixo |
| `Ctrl + Shift + O` | Nova divisão ao lado |
| `Ctrl + Alt + Arrows` | Mover-se entre divisões |
| `Super + Ctrl + Shift + Arrows` | Redimensionar a divisão em 10 linhas |
| `Super + Ctrl + Shift + Alt + Arrows` | Redimensionar a divisão em 100 linhas |
| `Ctrl + Shift + T` | Nova aba  |
| `Ctrl + Shift + Arrows` | Mover-se entre abas |
| `Alt + Numbers` | Ir para uma aba específica |
| `Shift + Pg Up/Down` | Rolar o histórico |
| `Ctrl + Left mouse` | Abrir o link no navegador |

## Gerenciador de arquivos

| Tecla de atalho              | Função                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Ir para o caminho                     |
| `Space`               | Visualizar o arquivo (as setas navegam) |
| `Alt + Up`       | Subir para a pasta pai        |

## Neovim (com lazyvim)

### Navegação

| Tecla de atalho                   | Função                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Mostrar as opções de comando            |
| `Space Space`              | Abrir arquivo via busca fuzzy      |
| `Space E`                  | Alternar a barra lateral                  |
| `Space G G`                | Mostrar os controles do git               |
| `Space S G`                | Buscar no conteúdo dos arquivos             |
| `Ctrl + W W`               | Pular entre a barra lateral e o editor |
| `Ctrl + Left/right arrow`  | Alterar o tamanho da barra lateral          |
| `Shift + H`                      | Ir para a aba de arquivo da esquerda             |
| `Shift + L`                      | Ir para a aba de arquivo da direita            |
| `Space B D`                | Fechar a aba de arquivo                  |

### Na barra lateral

| Tecla de atalho                   | Função                        |
| ------------------------ | ------------------------------- |
| `A`                        | Adicionar novo arquivo no diretório pai      |
| `Shift + A`                | Adicionar novo subdiretório no diretório pai    |
| `D`                        | Excluir o arquivo/diretório destacado     |
| `M`                        | Mover o arquivo/diretório destacado       |
| `R`                        | Renomear o arquivo/diretório destacado     |
| `?`                        | Mostrar ajuda para todos os comandos      |

[Veja todas as teclas de atalho do Neovim configuradas pelo LazyVim](https://www.lazyvim.org/keymaps).

## Emojis rápidos

Você pode usar `Super + Ctrl + E` para mostrar um seletor de emojis completo que digita sua escolha direto no aplicativo em que você está, ou pode usar estas opções de acesso rápido. Pressione `Shift + CapsLock`, solte e depois digite as duas teclas seguintes.

| Tecla de atalho       | EM | Dica       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | smile      |
| `Shift + CapsLock M C` | 😂 | cry        |
| `Shift + CapsLock M L` | 😍 | love       |
| `Shift + CapsLock M V` | ✌️ | victory    |
| `Shift + CapsLock M H` | ❤️ | heart      |
| `Shift + CapsLock M Y` | 👍 | yes        |
| `Shift + CapsLock M N` | 👎 | no         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | wish       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | kiss       |
| `Shift + CapsLock M E` | 🙄 | eyeroll    |
| `Shift + CapsLock M I` | 😉 | wink       |
| `Shift + CapsLock M P` | 🙏 | pray |
| `Shift + CapsLock M D` | 🤤 | drool      |
| `Shift + CapsLock M M` | 💰 | money      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | toast      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | greeting |
| `Shift + CapsLock M A` |💪 | arm |
| `Shift + CapsLock M B` |🤯 | blowing |

## Completações rápidas

| Tecla de atalho       | Completação       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (travessão)   |
| `Shift + CapsLock Space N` | Seu nome (como inserido na configuração)  |
| `Shift + CapsLock Space E` | Seu e-mail (como inserido na configuração)  |

Você pode adicionar mais por conta própria editando `~/.XCompose`, depois executando `omarchy restart xcompose` no terminal para que as alterações sejam reconhecidas.
