# Ferramentas de Desenvolvimento

Omarchy é feito para programar. Este capítulo aborda os editores, os ambientes de linguagem, o Docker e as ferramentas de Git que já estão instalados ou estão a uma escolha de distância no menu do Omarchy.

## Editores Alternativos

O Omarchy vem com o [Plain](20-guis.md#plain) como editor padrão nas novas instalações e com o [Neovim](30-neovim.md) pré-instalado, mas, se você quiser algo um pouco mais popular e familiar, abra o menu do Omarchy (`Super + Space`) e veja as opções em _Instalar > Editor_: VSCode, Grok Build (antes Cursor), Zed, Sublime Text, Helix, Vim e Emacs.

Se você não encontrar o que procura, confira _Instalar > Pacote_ para ver se há um pacote do Arch para ele e, se não houver, experimente _Instalar > AUR_ para consultar o AUR, o repositório de pacotes feitos pela comunidade do Arch. Veja [outros pacotes](17-other-packages.md).

O editor `vi` original também está disponível de fábrica. Execute `vi filename` para editar um arquivo no terminal.

A correspondência de tema é oferecida para `VSCode`, `Grok Build`, `VSCodium` e `Helix`.

Você pode definir o editor padrão de todo o sistema em _Configuração > Padrões > Editor_.

## Ambiente

O Omarchy permite configurar um monte de ambientes de desenvolvimento pela seção _Instalar > Desenvolvimento_ do menu do Omarchy (`Super + Space`). Você vai encontrar, é claro, o _Ruby on Rails_, mas também os três principais runtimes de JavaScript (Node.js, Bun, Deno), além de frameworks PHP populares como Laravel e Symfony. Ah, e também tem Go, Rust, Python, Java, Elixir (com Phoenix), .NET, OCaml, Zig, Clojure e Scala. É uma seleção bem ampla!

A maioria desses ambientes é gerenciada pelo [Mise](https://mise.jdx.dev/). É uma ferramenta que permite instalar e executar várias versões de uma linguagem de programação na mesma máquina. É como o rbenv ou o rvm para Ruby ou o virtualenv para Python, mas funciona para um monte de ambientes diferentes.

Para instalar, digamos, o Ruby por conta própria, você executaria `mise use -g ruby`, o que instala o Ruby e o define como padrão global. Ou, se o seu projeto tiver um arquivo `.ruby-version`, é só executar `mise i` na raiz desse projeto.

O Mise só gerencia os runtimes que você configura em _Instalar > Desenvolvimento_ ou com `mise use` por conta própria; o Omarchy não instala nada por meio dele sozinho. O `omarchy update` os atualiza junto com o restante do Omarchy, e o alias `mup` atualiza apenas as ferramentas gerenciadas pelo Mise.

## Ferramentas de CLI pré-instaladas

`uv`, Node.js e `playwright-cli` (para os agentes controlarem um navegador usando o Chrome instalado) vêm instalados como pacotes, e o `omarchy update` os mantém atualizados junto com o restante do sistema. [Hunk](https://github.com/modem-dev/hunk) e as CLIs do GitHub, Basecamp, Cloudflare e HEY estão a uma escolha de distância em _Instalar > CLI_, e os [agentes de codificação](32-ai.md) em _Instalar > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) dispensa apresentações. Ele permite executar contêineres isolados, e o Omarchy instala tudo o que é necessário para executá-lo bem, incluindo o próprio Docker e o [Docker Compose](https://docs.docker.com/compose/).

Na linha de comando, você executa o Docker com `sudo`: `sudo docker ps`, `sudo docker compose up`. As ferramentas gráficas que se comunicam com o Docker, como a [Windows VM](24-windows-vm.md), pedem autorização quando precisam.

Isso acontece porque, por padrão, seu usuário *não* está no grupo `docker`. Esse grupo é, na prática, root sem senha: qualquer coisa nele pode executar `docker run -v /:/host` e tomar conta da máquina, então um único script ou dependência maliciosa executado como você estaria, de outra forma, a um comando de distância do root.

Se você quiser a conveniência de executar o Docker sem `sudo` e entender o compromisso envolvido, ative isso em _Configuração > Segurança > Docker sem sudo_ (ou execute `omarchy setup security sudoless docker`), o que adiciona você ao grupo `docker` depois de um aviso. Depois disso, o `docker` puro e o alias `d` funcionam sem `sudo`.

Você pode configurar os bancos de dados comuns para desenvolvimento local no Docker usando _Instalar > Desenvolvimento > Docker DB_ no menu do Omarchy.

## GitHub CLI

O [GitHub CLI](https://cli.github.com/) é o `gh`, para trabalhar com repositórios, issues e pull requests a partir do terminal. _Configuração > Git_ o instala quando você escolhe entrar no GitHub por lá: ele abre a página de novo token do GitHub com o nome do seu computador e os escopos certos já preenchidos, então você só precisa gerar o token e colá-lo de volta. Ou instale-o separadamente em _Instalar > CLI > GitHub_. Depois, `gh repo clone org/repo` clona um repositório; execute `gh --help` para explorar os comandos dele.

O [Lazygit](29-tuis.md#lazygit) já vem pré-instalado para trabalhar com o próprio Git.
