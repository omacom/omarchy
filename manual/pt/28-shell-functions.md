# Funções da Shell

O Omarchy traz um conjunto de funções da shell: comandos curtos que escreve no terminal e que simplificam tarefas comuns e encapsulam chamadas de parâmetros complicadas.

## Compressão

- `compress [file/dir]`: Criar um arquivo tar.gz a partir do ficheiro/dir.
- `decompress [file.tar.gz]`: Expandir um ficheiro tar.gz.

## Unidades

- `iso2sd [image.iso]`: Criar uma unidade de arranque num cartão SD a partir do ficheiro iso indicado, escolhendo a unidade interativamente.
- `format-drive [device] [name]`: Formatar um disco inteiro com uma única partição exFAT (que também funciona no Windows e no macOS). Execute-o sem argumentos para ver as unidades disponíveis. Tenha cuidado!

## Layouts de desenvolvimento

Layouts de desenvolvimento instantâneos com vários painéis para o Tmux. Consulte [Funções de layout do Tmux](25-terminal.md#tmux-layout-functions) para ver o aspeto de cada um.

- `tdl [ai]`: Criar um Tmux Dev Layout com o seu editor, um agente de IA e um terminal. Utilize os aliases dos agentes, como `tdl c` para o opencode ou `tdl cx` para o Claude Code, ou passe um segundo agente para executar ambos, como `tdl c cx`. Defina um editor de terminal como o Neovim em _Setup > Defaults > Editor_ para o ter no painel da esquerda; o Plain abre na sua própria janela.
- `tds`: Criar um Tmux Dev Square com o Neovim, monitorização de diffs (através de `hunk diff --watch`), um terminal e o opencode. Instale primeiro o Hunk em _Install > CLI_ e o OpenCode em _Install > AI > CLI_.
- `tdlm [ai]`: Criar uma janela `tdl` para cada subdiretório no diretório atual.
- `tsl [count] [command]`: Criar um conjunto de painéis dispostos em grelha, todos a executar o mesmo comando (ótimo para agentes de IA).

Os mesmos layouts estão disponíveis para o [Herdr](29-tuis.md#herdr) como `hdl`, `hds`, `hdlm` e `hsl`.

## Worktrees do Git

Uma worktree é um segundo checkout do mesmo repositório no seu próprio diretório, para poder trabalhar em dois branches ao mesmo tempo.

- `ga [branch]`: Criar uma nova worktree e um novo branch ao lado do repositório atual e saltar para dentro dela.
- `gd`: Remover a worktree atual e o respetivo branch (pede confirmação primeiro).

## Watchers do Rsync

- `rsw [source] [destination]`: Iniciar um watcher em segundo plano que faz rsync da origem para o destino sempre que alguma coisa muda. O destino pode ser um host remoto, como `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Listar todos os watchers ativos.
- `dsw`: Parar todos os watchers ativos.

## Reencaminhamento de portas SSH

Ideal para fazer desenvolvimento web com privilégios de contexto seguro do localhost numa máquina remota.

- `fip`: Reencaminhar uma ou mais portas de um host remoto para o localhost através de SSH.
- `dip`: Desligar uma ou mais portas reencaminhadas.
- `lip`: Listar todos os reencaminhamentos de portas SSH ativos.

Imagine que inicia um servidor de desenvolvimento na porta `3000` numa máquina acessível como `nyc-dev`; depois pode executar `fip nyc-dev 3000` para reencaminhar essa porta, de modo que `localhost:3000` chegue efetivamente a `nyc-dev:3000`, mas sem precisar de certificados SSL para estabelecer o contexto seguro necessário para testar web sockets e coisas do género.

## Reconexão SSH

O próprio `ssh` está encapsulado numa função que limpa o terminal se uma ligação cair enquanto um Tmux, um Herdr ou um editor remoto tiver tomado conta dele, e depois reconecta-se automaticamente quando uma sessão interativa cai (`Ctrl + C` para o ciclo de tentativas).
