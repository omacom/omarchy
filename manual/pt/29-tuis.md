# Aplicações de Terminal

Uma TUI (terminal user interface) é uma aplicação de ecrã inteiro que é executada dentro do terminal e é controlada a partir do teclado. O Omarchy aposta nelas porque são rápidas, seguem o teu tema e funcionam da mesma forma por SSH. Estas são as que vêm instaladas.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) é uma alternativa encantadora a algo como a aplicação GitHub Desktop, e é executada dentro do terminal.

Podes executá-la diretamente, indo a qualquer diretório gerido pelo Git e executando `lazygit`. Ou podes executá-la dentro do [Neovim](30-neovim.md), onde pode ser iniciada com `Space G G`.

Saltas entre os diferentes painéis com `Tab`. No painel Files, selecionas ficheiros para staging com `Space`, e depois podes criar um novo commit com `c`. Podes ver todos os comandos disponíveis com `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) é um belo gestor de recursos que mostra a utilização da memória, da CPU, do disco e da rede. Também lista todos os processos ativos e permite-te geri-los.

O Omarchy chama-lhe Activity Monitor (o Gestor de Tarefas, se vens do Windows), e podes iniciá-lo a partir do lançador de aplicações ou premindo `Super + Shift + T`. Abre como uma janela flutuante, que podes colocar em mosaico com `Super + T`.

## Herdr

[Herdr](https://herdr.dev) é um gestor de espaços de trabalho de terminal feito para executar [agentes](32-ai.md) de programação. Dá-te espaços de trabalho, separadores e painéis, e mantém-nos todos a executar numa sessão persistente da qual te podes desligar e à qual podes voltar mais tarde, muito como o [Tmux](25-terminal.md#tmux).

Inicia-o (ou volta a ligar-te à tua sessão existente) a partir do lançador de aplicações ou com `Super + Ctrl + Return`. O Omarchy inclui uma configuração do Herdr que espelha a sua configuração do Tmux, por isso a tecla de prefixo também aqui é `Ctrl + Space`. Podes consultar todos os atalhos de teclado com `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) mostra informações do sistema, como a versão do kernel, o tempo de atividade, o tema, a CPU, a memória e muito mais. É um sucessor da popular ferramenta neofetch.

O Omarchy incluiu isto como _System > About_ no menu do Omarchy (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) é um leitor de música de terminal retro inspirado no Winamp 2.x, completo com estações de rádio integradas para lo-fi beats. Inicia-o com `Super + Shift + Alt + M`, ou a partir do menu do Omarchy em _Apps_. Prime `?` para veres a lista completa de teclas.

## E quanto ao Wi-Fi e ao Bluetooth?

Não vais encontrar TUIs para Wi-Fi e Bluetooth. Essas tarefas pertencem aos painéis na [barra superior](09-the-top-bar.md#the-panels). Clica no ícone de Wi-Fi na barra superior (ou prime `Super + Ctrl + N`) para veres redes e ligares-te, e clica no ícone de Bluetooth (ou prime `Super + Ctrl + B`) para emparelhares e ligares dispositivos. Consulta [rede](36-networking.md) para saberes mais.

## Adicionar as tuas próprias

Qualquer programa de terminal pode receber o tratamento completo de aplicação. Vai a _Install > TUI_ no menu do Omarchy (`Super + Space`), dá-lhe um nome, um comando de arranque, um estilo de janela e um ícone, e ele aparecerá no lançador de aplicações como qualquer outra aplicação. Podes removê-lo novamente em _Remove > TUI_.
