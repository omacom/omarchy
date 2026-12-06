# Ferramentas de desenvolvimento

O Omarchy foi feito para programar. Este capítulo aborda os editores, os ambientes de linguagem, o Docker e as ferramentas Git que já vêm instalados ou estão a uma escolha de distância no menu do Omarchy.

## Editores alternativos

O Omarchy vem com o [Plain](20-guis.md#plain) como editor padrão nas novas instalações e com o [Neovim](30-neovim.md) pré-instalado, mas, se você quiser algo um pouco mais convencional e familiar, abra o menu do Omarchy (`Super + Space`) e veja as opções em _Install > Editor_: VSCode, Grok Build (antigo Cursor), Zed, Sublime Text, Helix, Vim e Emacs.

Se você não encontrar o que procura, confira _Install > Package_ para ver se existe um pacote do Arch para ele e, se não existir, tente _Install > AUR_ para verificar o AUR, o Arch User Repository de pacotes feitos pela comunidade. Veja [outros pacotes](17-other-packages.md).

O editor `vi` original também está disponível de fábrica. Execute `vi filename` para editar um arquivo no terminal.

A correspondência de tema é oferecida para `VSCode`, `Grok Build`, `VSCodium` e `Helix`.

Você pode definir o editor padrão de todo o sistema em _Setup > Defaults > Editor_.

## Ambiente

O Omarchy permite configurar uma grande variedade de ambientes de desenvolvimento pela seção _Install > Development_ do menu do Omarchy (`Super + Space`). Você encontrará, é claro, o _Ruby on Rails_, mas também os três principais runtimes para JavaScript (Node.js, Bun, Deno), além de frameworks PHP populares como Laravel e Symfony. Ah, e também há Go, Rust, Python, Java, Elixir (com Phoenix), .NET, OCaml, Zig, Clojure e Scala. É uma seleção bem ampla!

A maioria desses ambientes é gerenciada pelo [Mise](https://mise.jdx.dev/). É uma ferramenta que permite instalar e executar várias versões de uma linguagem de programação na mesma máquina. É como o rbenv ou o rvm para Ruby ou o virtualenv para Python, mas funciona para um monte de ambientes diferentes.

Para instalar, digamos, o Ruby por conta própria, você executaria `mise use -g ruby`, que instala o Ruby e o define como padrão global. Ou, se o seu projeto tiver um arquivo `.ruby-version`, basta executar `mise i` na raiz desse projeto.

O Mise gerencia apenas os runtimes que você configura em _Install > Development_ ou com `mise use` por conta própria; o Omarchy não instala nada por meio dele sozinho. O `omarchy update` os atualiza junto com o resto do Omarchy, e o alias `mup` atualiza apenas as ferramentas gerenciadas pelo Mise.

## Ferramentas CLI pré-instaladas

`uv`, Node.js e `playwright-cli` (para agentes controlarem um navegador, usando o Chrome instalado) já vêm instalados como pacotes, e o `omarchy update` os mantém atualizados junto com o resto do sistema. O [Hunk](https://github.com/modem-dev/hunk) e as CLIs de GitHub, Basecamp, Cloudflare e HEY estão a uma escolha de distância em _Install > CLI_, e os [agentes de programação](32-ai.md) em _Install > AI > CLI_.

## Docker

O [Docker](https://www.docker.com/) dispensa apresentações. Ele permite executar contêineres isolados, e o Omarchy instala tudo o que é necessário para executá-lo bem, incluindo o próprio Docker e o [Docker Compose](https://docs.docker.com/compose/).

Na linha de comando, você executa o Docker com `sudo`: `sudo docker ps`, `sudo docker compose up`. As ferramentas gráficas que se comunicam com o Docker, como a [Windows VM](24-windows-vm.md), pedem autorização quando precisam.

Isso acontece porque, por padrão, seu usuário *não* está no grupo `docker`. Esse grupo é, na prática, root sem senha: qualquer coisa nele pode executar `docker run -v /:/host` e tomar conta da máquina, então um único script ou dependência mal-intencionada executada como você estaria, de outra forma, a um comando de distância do root.

Se você quer a conveniência de executar o Docker sem `sudo` e entende o compromisso envolvido, ative isso em _Setup > Security > Sudoless Docker_ (ou execute `omarchy security sudoless docker`), que adiciona você ao grupo `docker` depois de um aviso. Depois disso, o `docker` simples e o alias `d` funcionam sem `sudo`.

Você pode configurar os bancos de dados comuns para desenvolvimento local no Docker usando _Install > Development > Docker DB_ no menu do Omarchy.

## GitHub CLI

O [GitHub CLI](https://cli.github.com/) é o `gh`, para trabalhar com repositórios, issues e pull requests a partir do terminal. O _Setup > Git_ o instala quando você escolhe entrar no GitHub por lá: ele abre a página de novo token do GitHub com o nome do seu computador e os escopos certos já preenchidos, então você só precisa gerar o token e colá-lo de volta. Ou instale-o separadamente em _Install > CLI > GitHub_. Depois, `gh repo clone org/repo` clona um repositório; execute `gh --help` para explorar seus comandos.

O [Lazygit](29-tuis.md#lazygit) vem pré-instalado para trabalhar com o próprio Git.
