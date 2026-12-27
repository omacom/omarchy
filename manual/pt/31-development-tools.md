# Ferramentas de Desenvolvimento

O Omarchy foi feito para programar. Este capítulo aborda os editores, os ambientes de linguagens, o Docker e as ferramentas Git que já estão instalados ou estão a um passo de distância no menu do Omarchy.

## Editores Alternativos

O Omarchy inclui o [Plain](20-guis.md#plain) como editor predefinido nas novas instalações e o [Neovim](30-neovim.md) pré-instalado, mas se quiser algo um pouco mais convencional e familiar, abra o menu do Omarchy (`Super + Space`) e veja as opções em _Instalar > Editor_: VSCode, Grok Build (anteriormente Cursor), Zed, Sublime Text, Helix, Vim e Emacs.

Se não encontrar o que procura, consulte _Instalar > Pacote_ para ver se existe um pacote Arch para isso e, se não existir, experimente _Instalar > AUR_ para verificar a AUR, o Arch User Repository de pacotes feitos pela comunidade. Consulte [outros pacotes](17-other-packages.md).

O editor `vi` original também está disponível de imediato. Execute `vi filename` para editar um ficheiro no terminal.

A correspondência de temas é oferecida para `VSCode`, `Grok Build`, `VSCodium` e `Helix`.

Pode definir o editor predefinido de todo o sistema em _Configuração > Predefinições > Editor_.

## Ambiente

O Omarchy permite configurar uma grande variedade de ambientes de desenvolvimento através da secção _Instalar > Desenvolvimento_ do menu do Omarchy (`Super + Space`). Encontra, claro, o _Ruby on Rails_, mas também os três principais runtimes para JavaScript (Node.js, Bun, Deno), bem como frameworks PHP populares como o Laravel e o Symfony. Ah, e também há Go, Rust, Python, Java, Elixir (com Phoenix), .NET, OCaml, Zig, Clojure e Scala. É uma seleção muito abrangente!

A maioria destes ambientes é gerida pelo [Mise](https://mise.jdx.dev/). É uma ferramenta que permite instalar e executar várias versões de uma linguagem de programação na mesma máquina. É como o rbenv ou o rvm para Ruby ou o virtualenv para Python, mas funciona para uma série de ambientes diferentes.

Para instalar, por exemplo, o Ruby por si próprio, executaria `mise use -g ruby`, que instala o Ruby e o define como predefinição global. Ou, se o seu projeto tiver um ficheiro `.ruby-version`, basta executar `mise i` na raiz desse projeto.

O Mise só gere os runtimes que configurar a partir de _Instalar > Desenvolvimento_ ou com `mise use` por si próprio; o Omarchy não instala nada através dele por iniciativa própria. O `omarchy update` atualiza-os com o resto do Omarchy, e o alias `mup` atualiza apenas as ferramentas geridas pelo Mise.

## Ferramentas CLI pré-instaladas

O `uv`, o Node.js e o `playwright-cli` (para os agentes conduzirem um navegador, a utilizar o Chrome instalado) vêm instalados como pacotes, e o `omarchy update` mantém-nos atualizados com o resto do sistema. O [Hunk](https://github.com/modem-dev/hunk) e as CLI do GitHub, Basecamp, Cloudflare e HEY estão a um passo de distância em _Instalar > CLI_, e os [agentes de programação](32-ai.md) em _Instalar > IA > CLI_.

## Docker

O [Docker](https://www.docker.com/) dispensa apresentações. Permite executar contentores isolados, e o Omarchy instala tudo o que é necessário para o executar bem, incluindo o próprio Docker e o [Docker Compose](https://docs.docker.com/compose/).

Na linha de comandos, executa o Docker com `sudo`: `sudo docker ps`, `sudo docker compose up`. As ferramentas gráficas que comunicam com o Docker, como a [VM Windows](24-windows-vm.md), pedem autorização quando precisam dela.

Isso acontece porque, por predefinição, o seu utilizador *não* está no grupo `docker`. Esse grupo equivale, na prática, a root sem palavra-passe: qualquer coisa nele pode executar `docker run -v /:/host` e tomar conta da máquina, por isso um único script ou dependência maliciosa que seja executado em seu nome ficaria, de outra forma, a um comando de obter root.

Se quiser a comodidade de executar o Docker sem `sudo` e compreender o compromisso, ative-a em _Configuração > Segurança > Docker sem sudo_ (ou execute `omarchy security sudoless docker`), que o adiciona ao grupo `docker` após um aviso. Depois, o `docker` simples e o alias `d` funcionam sem `sudo`.

Pode configurar as bases de dados comuns para desenvolvimento local no Docker utilizando _Instalar > Desenvolvimento > Docker DB_ no menu do Omarchy.

## GitHub CLI

O [GitHub CLI](https://cli.github.com/) é o `gh`, para trabalhar com repositórios, issues e pull requests a partir do terminal. _Configuração > Git_ instala-o quando optar por iniciar sessão no GitHub aí: abre a página de novo token do GitHub com o nome do seu computador e os âmbitos corretos já preenchidos, para que só tenha de gerar o token e colá-lo de volta. Ou instale-o separadamente em _Instalar > CLI > GitHub_. Depois, `gh repo clone org/repo` clona um repositório; execute `gh --help` para explorar os seus comandos.

O [Lazygit](29-tuis.md#lazygit) está pré-instalado para trabalhar com o próprio Git.
