# Ferramentas de Desenvolvimento

## Editores Alternativos

O Omarchy vem com o Plain como editor padrão nas novas instalações e com o [Neovim](https://neovim.io/) pré-instalado, mas se você quiser algo um pouco mais popular e familiar, pode abrir o Omarchy Menu (`Super + Space`) e ver as opções em _Instalar > Editor_. Temos VSCode, Grok Build (antigo Cursor), Zed, Sublime Text, Helix, Vim e Emacs listados lá. Se você não encontrar o que procura, dê uma olhada em _Instalar > Pacote_ e veja se ele não está em um pacote do Arch (e, se não estiver, tente _Instalar > AUR_ para verificar o AUR).

O editor `vi` original também está disponível de fábrica. Execute `vi filename` para editar um arquivo no terminal.

A correspondência de tema é oferecida para `VSCode`, `Grok Build`, `VSCodium` e `Helix`.

Você pode definir o editor padrão de todo o sistema em `Setup > Defaults > Editor`.

## Ambiente

O Omarchy permite configurar uma grande variedade de ambientes de desenvolvimento pela seção _Instalar > Desenvolvimento_ do Omarchy Menu (`Super + Space`). Você encontrará, é claro, o _Ruby on Rails_, mas também os três principais ambientes de execução para JavaScript (Node.js, Bun, Deno), além de frameworks PHP populares como Laravel e Symfony. Ah, e também há Go, Rust, Python, Java, Elixir (com Phoenix), .NET, OCaml, Zig, Clojure e Scala. É uma seleção bem ampla!

A maioria desses ambientes é gerenciada pelo [Mise](https://mise.jdx.dev/). É uma ferramenta que permite instalar e executar várias versões de uma linguagem de programação na mesma máquina. É como o rbenv ou o rvm para Ruby ou o virtualenv para Python, mas funciona para um monte de ambientes diferentes.

Para instalar, digamos, o Ruby, você executaria `mise use -g ruby`, que instalará o Ruby e o definirá como o padrão global. Ou, se o seu projeto tiver um arquivo .ruby-version, basta executar `mise i` na raiz desse projeto.

## Ferramentas de CLI pré-instaladas

`uv`, Node.js e `playwright-cli` (para os agentes controlarem um navegador, usando o Chrome instalado) já vêm instalados como pacotes, e o `omarchy update` os mantém atualizados com o restante do sistema. O [Hunk](https://github.com/modem-dev/hunk) e as CLIs do GitHub, Basecamp, Cloudflare e HEY estão a uma escolha de distância em _Instalar > CLI_, e os [agentes de programação](17-ai.md) em _Instalar > AI > CLI_.

O mise gerencia apenas os ambientes de execução que você configura em _Instalar > Desenvolvimento_; o Omarchy não instala nada por meio dele por conta própria. Execute `omarchy update` para atualizá-los com o restante do Omarchy; o alias `mup` atualiza apenas as ferramentas gerenciadas pelo mise. Para adicionar outra ferramenta à sua própria configuração, use `mise use -g <tool>`.

## Docker

O [Docker](https://www.docker.com/) dispensa apresentações. Ele permite executar contêineres isolados, e o Omarchy instala tudo o que é necessário para executá-lo bem, incluindo o próprio Docker e o [Docker Compose](https://docs.docker.com/compose/).

Por padrão, o seu usuário *não* está no grupo `docker`. Esse grupo é, na prática, root sem senha — qualquer coisa nele pode executar `docker run -v /:/host` e tomar conta da máquina —, então um único script ou dependência maliciosa executando como você estaria, de outra forma, a um comando de distância do root. Por isso, na linha de comando, você executa o Docker com `sudo` (`sudo docker ps`, `sudo docker compose up`), e as ferramentas gráficas que se comunicam com o daemon — a VM do Windows — pedem autorização quando precisam. Se você quiser de volta a conveniência de uma configuração sem grupo e entender o custo disso, ative-a em **Configuração > Segurança > Sudoless Docker** (ou execute `omarchy-setup-security-sudoless-docker`), que adiciona você ao grupo `docker` depois de um aviso; aí o `docker` simples e o alias `d` voltam a funcionar sem `sudo`.

Você pode configurar os bancos de dados comuns para desenvolvimento local no Docker usando _Instalar > Desenvolvimento > Docker DB_ no menu do Omarchy.

## GitHub CLI

A [GitHub CLI](https://cli.github.com/) é o `gh`, para trabalhar com repositórios, issues e pull requests a partir do terminal. _Configuração > Git_ a instala quando você escolhe entrar no GitHub por lá: ela abre a página de novo token do GitHub com o nome do seu computador e os escopos certos já preenchidos, então você só precisa gerar o token e colá-lo de volta. Ou instale-a separadamente em _Instalar > CLI > GitHub_. Depois, `gh repo clone org/repo` clona um repositório; execute `gh --help` para explorar os comandos dela.

O [Lazygit](https://github.com/jesseduffield/lazygit) vem pré-instalado para trabalhar com o próprio Git.
