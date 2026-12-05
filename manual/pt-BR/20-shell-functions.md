# Funções do Shell

O Omarchy vem com um conjunto de funções do shell para simplificar tarefas comuns e encapsular chamadas de parâmetros complicadas.

## Compressão

- `compress [file/dir]`: Cria um arquivo tar.gz a partir do arquivo/diretório.
- `decompress [file.tar.gz]`: Expande um arquivo tar.gz.

## Unidades

- `iso2sd [image.iso]`: Cria uma unidade inicializável em um cartão SD usando o arquivo iso referenciado e escolhendo a unidade interativamente.
- `format-drive [device] [name]`: Formata um disco inteiro com uma única partição exFAT (que funciona no Windows e no macOS também). Execute sem argumentos para ver as unidades disponíveis. Tenha cuidado!

## Layouts de desenvolvimento

Layouts de desenvolvimento multipainel instantâneos para tmux:

- `tdl [ai]`: Cria um Tmux Dev Layout com seu editor, um agente de IA e um terminal. Use os aliases de agente, como `tdl c` para opencode ou `tdl cx` para Claude Code, ou passe um segundo agente para executar ambos, como `tdl c cx`. Defina um editor de terminal como o Neovim em _Setup > Defaults > Editor_ para colocá-lo no painel esquerdo; o Plain abre em sua própria janela.
- `tds`: Cria um Tmux Dev Square com Neovim, monitoramento de diff (via `hunk diff --watch`), terminal e opencode. Instale o Hunk em _Install > CLI_ e o OpenCode em _Install > AI > CLI_ primeiro.
- `tdlm [ai]`: Cria uma janela `tdl` para cada subdiretório no diretório atual.
- `tsl [count] [command]`: Cria um enxame de painéis lado a lado em uma grade, todos executando o mesmo comando (ótimo para agentes de IA).

Os mesmos layouts estão disponíveis para o Herdr como `hdl`, `hds`, `hdlm` e `hsl`.

## Worktrees do Git

- `ga [branch]`: Cria uma nova worktree e branch ao lado do repositório atual e entra nela.
- `gd`: Remove a worktree atual e sua branch (pede confirmação primeiro).

## Observadores do Rsync

- `rsw [source] [destination]`: Inicia um observador em segundo plano que faz rsync da origem para o destino sempre que algo muda. O destino pode ser um host remoto, como `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Lista todos os observadores ativos.
- `dsw`: Para todos os observadores ativos.

## Encaminhamento de portas SSH

Ideal para fazer desenvolvimento web com privilégios de contexto seguro do localhost em uma máquina remota.

- `fip`: Encaminha uma ou mais portas de um host remoto para o localhost via SSH.
- `dip`: Desconecta uma ou mais portas encaminhadas.
- `lip`: Lista todos os encaminhamentos de portas SSH ativos.

Digamos que você inicie um servidor de desenvolvimento na porta `3000` em uma máquina acessível como `nyc-dev`, então você pode executar `fip nyc-dev 3000` para encaminhar essa porta, de modo que `localhost:3000` realmente alcance `nyc-dev:3000`, mas sem a necessidade de certificados SSL para estabelecer o contexto seguro necessário para testar web sockets ou algo semelhante.

## Reconexão SSH

O próprio `ssh` é envolvido em uma função que limpa o terminal se uma conexão cair enquanto um tmux, Herdr ou editor remoto tiver assumido o controle dele, e então reconecta automaticamente quando uma sessão interativa cai (Ctrl-C interrompe o loop de tentativas).
