# Funções da shell

O Omarchy traz um conjunto de funções da shell para simplificar tarefas comuns e encapsular chamadas de parâmetros complicadas.

## Compressão

- `compress [file/dir]`: Criar um ficheiro comprimido tar.gz a partir do ficheiro/dir.
- `decompress [file.tar.gz]`: Expandir um ficheiro tar.gz.

## Unidades

- `iso2sd [image.iso]`: Criar uma unidade de arranque num cartão SD com o ficheiro iso indicado, escolhendo a unidade de forma interativa.
- `format-drive [device] [name]`: Formatar um disco inteiro com uma única partição exFAT (que também funciona no Windows e no macOS). Executar sem argumentos para ver as unidades disponíveis. Tenha cuidado!

## Layouts de desenvolvimento

Layouts de desenvolvimento instantâneos com vários painéis para o tmux:

- `tdl [ai]`: Criar um Tmux Dev Layout com o seu editor, um agente de IA e um terminal. Utilizar os aliases dos agentes, como `tdl c` para o opencode ou `tdl cx` para o Claude Code, ou passar um segundo agente para executar ambos, como `tdl c cx`. Definir um editor de terminal como o Neovim em _Setup > Defaults > Editor_ para o ter no painel da esquerda; o Plain abre na sua própria janela.
- `tds`: Criar um Tmux Dev Square com o Neovim, acompanhamento de diffs (através de `hunk diff --watch`), um terminal e o opencode. Instalar primeiro o Hunk a partir de _Install > CLI_ e o OpenCode a partir de _Install > AI > CLI_.
- `tdlm [ai]`: Criar uma janela `tdl` para cada subdiretório do diretório atual.
- `tsl [count] [command]`: Criar um enxame de painéis dispostos em grelha, todos a executar o mesmo comando (ótimo para agentes de IA).

Os mesmos layouts estão disponíveis para o Herdr como `hdl`, `hds`, `hdlm` e `hsl`.

## Worktrees do Git

- `ga [branch]`: Criar uma nova worktree e um novo branch ao lado do repositório atual e saltar para dentro dela.
- `gd`: Remover a worktree atual e o respetivo branch (pede confirmação primeiro).

## Watchers do Rsync

- `rsw [source] [destination]`: Iniciar um watcher em segundo plano que faz rsync da origem para o destino sempre que alguma coisa muda. O destino pode ser um anfitrião remoto, como `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Listar todos os watchers ativos.
- `dsw`: Parar todos os watchers ativos.

## Encaminhamento de portas SSH

Ideal para fazer desenvolvimento web com privilégios de contexto seguro do localhost contra uma máquina remota.

- `fip`: Encaminhar uma ou mais portas de um anfitrião remoto para o localhost através de SSH.
- `dip`: Desligar uma ou mais portas encaminhadas.
- `lip`: Listar todos os encaminhamentos de portas SSH ativos.

Imagine que inicia um servidor de desenvolvimento na porta `3000` numa máquina acessível como `nyc-dev`; pode então executar `fip nyc-dev 3000` para encaminhar essa porta, de modo que `localhost:3000` chega realmente a `nyc-dev:3000`, mas sem precisar de certificados SSL para estabelecer o contexto seguro necessário para testar web sockets e coisas do género.

## Reconexão SSH

O próprio `ssh` está envolvido numa função que limpa o terminal se uma ligação cair enquanto um tmux, Herdr ou editor remoto o tiver tomado, e depois volta a ligar automaticamente quando uma sessão interativa cai (Ctrl-C para o ciclo de novas tentativas).
