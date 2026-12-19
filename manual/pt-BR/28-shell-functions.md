# Funções do shell

O Omarchy vem com um conjunto de funções do shell: comandos curtos que você digita no terminal e que simplificam tarefas comuns e encapsulam chamadas de parâmetros complicadas.

## Compactação

- `compress [file/dir]`: Crie um arquivo tar.gz a partir do arquivo/diretório.
- `decompress [file.tar.gz]`: Expanda um arquivo tar.gz.

## Discos

- `iso2sd [image.iso]`: Crie uma unidade inicializável em um cartão SD usando o arquivo iso referenciado e escolhendo a unidade interativamente.
- `format-drive [device] [name]`: Formate um disco inteiro com uma única partição exFAT (que também funciona no Windows e no macOS). Execute-o sem argumentos para ver as unidades disponíveis. Tenha cuidado!

## Layouts de desenvolvimento

Layouts de desenvolvimento instantâneos com vários painéis para o Tmux. Consulte [Funções de layout do Tmux](25-terminal.md#tmux-layout-functions) para ver como cada um deles é.

- `tdl [ai]`: Crie um Tmux Dev Layout com seu editor, um agente de IA e um terminal. Use os apelidos dos agentes, como `tdl c` para o opencode ou `tdl cx` para o Claude Code, ou passe um segundo agente para executar os dois, como `tdl c cx`. Defina um editor de terminal como o Neovim em _Setup > Defaults > Editor_ para colocá-lo no painel esquerdo; o Plain abre em sua própria janela.
- `tds`: Crie um Tmux Dev Square com Neovim, acompanhamento de diff (via `hunk diff --watch`), terminal e opencode. Instale primeiro o Hunk em _Install > CLI_ e o OpenCode em _Install > AI > CLI_.
- `tdlm [ai]`: Crie uma janela `tdl` para cada subdiretório no diretório atual.
- `tsl [count] [command]`: Crie um enxame de painéis organizados em grade, todos executando o mesmo comando (ótimo para agentes de IA).

Os mesmos layouts estão disponíveis para o [Herdr](29-tuis.md#herdr) como `hdl`, `hds`, `hdlm` e `hsl`.

## Worktrees do Git

Uma worktree é um segundo checkout do mesmo repositório em seu próprio diretório, para que você possa trabalhar em duas branches ao mesmo tempo.

- `ga [branch]`: Crie uma nova worktree e uma nova branch ao lado do repositório atual e entre nela.
- `gd`: Remova a worktree atual e a branch dela (pede confirmação primeiro).

## Watchers do Rsync

- `rsw [source] [destination]`: Inicie um watcher em segundo plano que faz rsync da origem para o destino sempre que algo muda. O destino pode ser um host remoto, como `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Liste todos os watchers ativos.
- `dsw`: Pare todos os watchers ativos.

## Encaminhamento de portas SSH

Ideal para fazer desenvolvimento web com privilégios de contexto seguro do localhost em uma máquina remota.

- `fip`: Encaminhe uma ou mais portas de um host remoto para o localhost via SSH.
- `dip`: Desconecte uma ou mais portas encaminhadas.
- `lip`: Liste todos os encaminhamentos de porta SSH ativos.

Digamos que você inicie um servidor de desenvolvimento na porta `3000` em uma máquina acessível como `nyc-dev`; então, você pode executar `fip nyc-dev 3000` para encaminhar essa porta, de modo que `localhost:3000` na verdade alcance `nyc-dev:3000`, mas sem a necessidade de certificados SSL para estabelecer o contexto seguro necessário para testar web sockets ou coisas do tipo.

## Reconexão SSH

O próprio `ssh` está encapsulado em uma função que limpa o terminal se uma conexão cair enquanto um Tmux, Herdr ou editor remoto tiver assumido o controle dele, e depois reconecta automaticamente quando uma sessão interativa cai (`Ctrl + C` interrompe o loop de novas tentativas).
