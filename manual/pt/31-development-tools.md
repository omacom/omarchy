# Ferramentas de Desenvolvimento

O Omarchy foi feito para programar. Este capítulo aborda os editores, os ambientes de linguagem, o Docker e as ferramentas Git que já vêm instalados ou estão a uma escolha de distância no menu do Omarchy.

## Editores Alternativos

O Omarchy inclui o [Plain](20-guis.md#plain) como editor predefinido nas instalações novas e o [Neovim](30-neovim.md) pré-instalado, mas se quiseres algo um pouco mais convencional e familiar, abre o menu do Omarchy (`Super + Space`) e vê as opções em _Install > Editor_: VSCode, Grok Build (anteriormente Cursor), Zed, Sublime Text, Helix, Vim e Emacs.

Se não encontrares o que procuras, verifica em _Install > Package_ se existe um pacote Arch para isso e, se não existir, experimenta _Install > AUR_ para consultares o AUR, o Arch User Repository de pacotes feitos pela comunidade. Vê [outros pacotes](17-other-packages.md).

O editor `vi` original também está disponível de origem. Executa `vi filename` para editares um ficheiro no terminal.

A correspondência de temas é oferecida para `VSCode`, `Grok Build`, `VSCodium` e `Helix`.

Podes definir o editor predefinido para todo o sistema em _Setup > Defaults > Editor_.

## Ambiente

O Omarchy permite configurares toda uma série de ambientes de desenvolvimento através da secção _Install > Development_ do menu do Omarchy (`Super + Space`). Claro que encontras o _Ruby on Rails_, mas também os três principais runtimes de JavaScript (Node.js, Bun, Deno), bem como frameworks PHP populares como o Laravel e o Symfony. Ah, e também há Go, Rust, Python, Java, Elixir (com Phoenix), .NET, OCaml, Zig, Clojure e Scala. É uma seleção muito abrangente!

A maioria destes ambientes é gerida pelo [Mise](https://mise.jdx.dev/). É uma ferramenta que te permite instalar e executar várias versões de uma linguagem de programação na mesma máquina. É como o rbenv ou o rvm para Ruby ou o virtualenv para Python, mas funciona para montes de ambientes diferentes.

Para instalares, por exemplo, o Ruby por conta própria, executas `mise use -g ruby`, o que instala o Ruby e o define como predefinição global. Ou, se o teu projeto tiver um ficheiro `.ruby-version`, podes simplesmente executar `mise i` na raiz desse projeto.

O Mise só gere os runtimes que configurares em _Install > Development_ ou com `mise use` por conta própria; o Omarchy não instala nada através dele por si só. O `omarchy update` atualiza-os juntamente com o resto do Omarchy, e o alias `mup` atualiza apenas as ferramentas geridas pelo Mise.

## Ferramentas CLI pré-instaladas

O `uv`, o Node.js e o `playwright-cli` (para os agentes controlarem um navegador, utilizando o Chrome instalado) vêm instalados como pacotes, e o `omarchy update` mantém-nos atualizados juntamente com o resto do sistema. O [Hunk](https://github.com/modem-dev/hunk) e as CLI do GitHub, Basecamp, Cloudflare e HEY estão a uma escolha de distância em _Install > CLI_, e os [agentes de programação](32-ai.md) em _Install > AI > CLI_.

## Docker

O [Docker](https://www.docker.com/) dispensa apresentações. Permite executar contentores isolados, e o Omarchy instala tudo o que é necessário para o executar bem, incluindo o próprio Docker e o [Docker Compose](https://docs.docker.com/compose/).

Na linha de comandos, executas o Docker com `sudo`: `sudo docker ps`, `sudo docker compose up`. As ferramentas gráficas que comunicam com o Docker, como a [Windows VM](24-windows-vm.md), pedem autorização quando precisam dela.

Isso acontece porque, por predefinição, o teu utilizador *não* está no grupo `docker`. Esse grupo é, na prática, root sem palavra-passe: qualquer coisa nele pode executar `docker run -v /:/host` e tomar conta da máquina, por isso um único script ou dependência maliciosa a correr como tu ficaria, de outra forma, a um comando de distância do root.

Se quiseres a comodidade de executar o Docker sem `sudo` e perceberes o compromisso, ativa-o em _Setup > Security > Sudoless Docker_ (ou executa `omarchy setup security sudoless docker`), o que te adiciona ao grupo `docker` depois de um aviso. A partir daí, o `docker` simples e o alias `d` funcionam sem `sudo`.

Podes configurar as bases de dados comuns para desenvolvimento local no Docker através de _Install > Development > Docker DB_ no menu do Omarchy.

## GitHub CLI

O [GitHub CLI](https://cli.github.com/) é o `gh`, para trabalhares com repositórios, issues e pull requests a partir do terminal. O _Setup > Git_ instala-o quando optas por iniciar sessão no GitHub aí: abre a página de novo token do GitHub com o nome do teu computador e os âmbitos certos já preenchidos, por isso só tens de gerar o token e colá-lo de volta. Ou instala-o separadamente em _Install > CLI > GitHub_. Depois, `gh repo clone org/repo` clona um repositório; executa `gh --help` para explorares os comandos dele.

O [Lazygit](29-tuis.md#lazygit) vem pré-instalado para trabalhares com o próprio Git.
