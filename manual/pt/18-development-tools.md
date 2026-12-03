# Ferramentas de Desenvolvimento

## Editores Alternativos

O Omarchy vem com o Plain como editor predefinido nas instalações novas e com o [Neovim](https://neovim.io/) pré-instalado, mas se quiser algo um pouco mais convencional e familiar, pode executar o Omarchy Menu (`Super + Space`) e ver as opções em _Install > Editor_. Temos lá o VSCode, o Grok Build (anteriormente Cursor), o Zed, o Sublime Text, o Helix, o Vim e o Emacs. Se não encontrar o que procura, consulte _Install > Package_ e veja se não está num pacote Arch (e, se não estiver, experimente _Install > AUR_ para consultar a AUR).

O editor `vi` original também está disponível de origem. Execute `vi filename` para editar um ficheiro no terminal.

A correspondência de temas é oferecida para o `VSCode`, o `Grok Build`, o `VSCodium` e o `Helix`.

Pode definir o editor predefinido para todo o sistema em `Setup > Defaults > Editor`.

## Ambiente

O Omarchy suporta a configuração de uma grande variedade de ambientes de desenvolvimento através da secção _Install > Development_ do Omarchy Menu (`Super + Space`). Encontrará, claro, o _Ruby on Rails_, mas também os três principais runtimes para JavaScript (Node.js, Bun, Deno), bem como frameworks PHP populares como o Laravel e o Symfony. Ah, e também há Go, Rust, Python, Java, Elixir (com Phoenix), .NET, OCaml, Zig, Clojure e Scala. É uma seleção mesmo muito abrangente!

A maioria destes ambientes é gerida pelo [Mise](https://mise.jdx.dev/). É uma ferramenta que lhe permite instalar e executar várias versões de uma linguagem de programação na mesma máquina. É como o rbenv ou o rvm para Ruby, ou o virtualenv para Python, mas funciona para uma série de ambientes diferentes.

Para instalar, por exemplo, o Ruby, executaria `mise use -g ruby`, o que instala o Ruby e o define como predefinição global. Ou, se o seu projeto tiver um ficheiro .ruby-version, pode simplesmente executar `mise i` na raiz desse projeto.

## Ferramentas CLI pré-instaladas

O `uv`, o Node.js e o `playwright-cli` (para os agentes controlarem um browser, utilizando o Chrome instalado) vêm instalados como pacotes, e o `omarchy update` mantém-nos atualizados juntamente com o resto do sistema. O [Hunk](https://github.com/modem-dev/hunk) e as CLI do GitHub, do Basecamp, da Cloudflare e do HEY estão a uma escolha de distância em _Install > CLI_, e os [agentes de programação](17-ai.md) em _Install > AI > CLI_.

O mise gere apenas os runtimes que configurar a partir de _Install > Development_; o Omarchy não instala nada através dele por iniciativa própria. Execute `omarchy update` para os atualizar juntamente com o resto do Omarchy; o alias `mup` atualiza apenas as ferramentas geridas pelo mise. Para adicionar outra ferramenta à sua própria configuração, utilize `mise use -g <tool>`.

## Docker

O [Docker](https://www.docker.com/) dispensa apresentações. Permite-lhe executar contentores isolados, e o Omarchy instala tudo o que é necessário para o executar bem, incluindo o próprio Docker e o [Docker Compose](https://docs.docker.com/compose/).

Por predefinição, o seu utilizador *não* está no grupo `docker`. Esse grupo é, na prática, root sem palavra-passe — qualquer coisa nele pode executar `docker run -v /:/host` e tomar conta da máquina —, por isso um único script ou dependência maliciosa executado com o seu utilizador ficaria, de outra forma, a um comando de distância do root. Assim, na linha de comandos, executa o Docker com `sudo` (`sudo docker ps`, `sudo docker compose up`), e as ferramentas gráficas que comunicam com o daemon — a VM do Windows — pedem autorização quando dela precisam. Se quiser recuperar a conveniência de uma configuração sem grupo e compreender o compromisso envolvido, ative-a em **Setup > Security > Sudoless Docker** (ou execute `omarchy-setup-security-sudoless-docker`), o que o adiciona ao grupo `docker` após um aviso; depois, o `docker` simples e o alias `d` voltam a funcionar sem `sudo`.

Pode configurar as bases de dados comuns para desenvolvimento local no Docker utilizando _Install > Development > Docker DB_ no menu do Omarchy.

## GitHub CLI

A [GitHub CLI](https://cli.github.com/) é o `gh`, para trabalhar com repositórios, issues e pull requests a partir do terminal. O _Setup > Git_ instala-a quando optar por iniciar sessão no GitHub aí: abre a nova página de tokens do GitHub com o nome do seu computador e os âmbitos certos já preenchidos, por isso só tem de gerar o token e colá-lo de volta. Ou instale-a isoladamente a partir de _Install > CLI > GitHub_. Depois, `gh repo clone org/repo` clona um repositório; execute `gh --help` para explorar os seus comandos.

O [Lazygit](https://github.com/jesseduffield/lazygit) vem pré-instalado para trabalhar com o próprio Git.
