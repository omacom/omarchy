# Herramientas de desarrollo

Omarchy está hecho para programar. Este capítulo cubre los editores, los entornos de lenguajes, Docker y las herramientas de Git que ya están instalados o que están a una selección de distancia en el menú de Omarchy.

## Editores alternativos

Omarchy incluye [Plain](20-guis.md#plain) como el editor predeterminado en las instalaciones nuevas y [Neovim](30-neovim.md) preinstalado, pero si quieres algo un poco más convencional y familiar, abre el menú de Omarchy (`Super + Space`) y revisa las opciones en _Instalar > Editor_: VSCode, Grok Build (antes Cursor), Zed, Sublime Text, Helix, Vim y Emacs.

Si no encuentras lo que buscas, revisa _Instalar > Paquete_ para ver si hay un paquete de Arch para eso, y si no, prueba _Instalar > AUR_ para buscar en AUR, el Arch User Repository de paquetes creados por la comunidad. Consulta [otros paquetes](17-other-packages.md).

El editor original `vi` también viene incluido de serie. Ejecuta `vi filename` para editar un archivo en la terminal.

Se ofrece coincidencia de tema para `VSCode`, `Grok Build`, `VSCodium` y `Helix`.

Puedes establecer el editor predeterminado para todo el sistema en _Configurar > Predeterminados > Editor_.

## Entorno

Omarchy permite configurar un montón de entornos de desarrollo desde la sección _Instalar > Desarrollo_ del menú de Omarchy (`Super + Space`). Por supuesto encontrarás _Ruby on Rails_, pero también los tres principales runtimes de JavaScript (Node.js, Bun, Deno), así como frameworks populares de PHP como Laravel y Symfony. Ah, y también están Go, Rust, Python, Java, Elixir (con Phoenix), .NET, OCaml, Zig, Clojure y Scala. ¡Es una selección muy amplia!

La mayoría de estos entornos se gestionan con [Mise](https://mise.jdx.dev/). Con ella puedes instalar y ejecutar varias versiones de un lenguaje de programación en el mismo ordenador. Es como rbenv o rvm para Ruby o virtualenv para Python, pero funciona para un montón de entornos distintos.

Para instalar, digamos, Ruby por tu cuenta, ejecutarías `mise use -g ruby`, lo que instalará Ruby y lo establecerá como el predeterminado global. O, si tu proyecto tiene un archivo `.ruby-version`, simplemente puedes ejecutar `mise i` en la raíz de ese proyecto.

Mise solo gestiona los runtimes que configuras desde _Instalar > Desarrollo_ o con `mise use` por tu cuenta; Omarchy no instala nada a través de él por sí solo. `omarchy update` los actualiza junto con el resto de Omarchy, y el alias `mup` actualiza solo las herramientas gestionadas por Mise.

## Herramientas CLI preinstaladas

`uv`, Node.js y `playwright-cli` (para que los agentes controlen el navegador con el Chrome instalado) vienen instalados como paquetes. `omarchy update` los mantiene al día con el resto del sistema. Puedes instalar [Hunk](https://github.com/modem-dev/hunk) y las CLI de GitHub, Basecamp, Cloudflare y HEY desde _Instalar > CLI_. Los [agentes de programación](32-ai.md) están en _Instalar > IA > CLI_.

## Docker

[Docker](https://www.docker.com/) casi no necesita presentación. Sirve para ejecutar contenedores aislados, y Omarchy instala todo lo necesario para que funcione bien, incluido el propio Docker y [Docker Compose](https://docs.docker.com/compose/).

En la línea de comandos ejecutas Docker con `sudo`: `sudo docker ps`, `sudo docker compose up`. Las herramientas gráficas que se comunican con Docker, como la [Windows VM](24-windows-vm.md), piden autorización cuando la necesitan.

Eso es porque, por defecto, tu usuario *no* está en el grupo `docker`. Ese grupo es, en la práctica, root sin contraseña: cualquier cosa en él puede ejecutar `docker run -v /:/host` y apoderarse de la máquina, así que un solo script o dependencia maliciosa que se ejecute como tú estaría, de otro modo, a un comando de distancia de ser root.

Si quieres la comodidad de ejecutar Docker sin `sudo` y entiendes el compromiso, actívalo desde _Configurar > Seguridad > Docker sin sudo_ (o ejecuta `omarchy security sudoless docker`), lo que te añade al grupo `docker` después de una advertencia. Entonces `docker` a secas y el alias `d` funcionan sin `sudo`.

Puedes configurar las bases de datos comunes para desarrollo local en Docker usando _Instalar > Desarrollo > Docker DB_ en el menú de Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) es `gh`, para trabajar con repositorios, issues y pull requests desde la terminal. _Configurar > Git_ lo instala cuando eliges iniciar sesión en GitHub ahí: abre la página de nuevo token de GitHub con el nombre de tu ordenador y los permisos correctos ya completados, así que solo tienes que generar el token y pegarlo de vuelta. O instálalo por separado desde _Instalar > CLI > GitHub_. Después, `gh repo clone org/repo` clona un repositorio; ejecuta `gh --help` para explorar sus comandos.

[Lazygit](29-tuis.md#lazygit) viene preinstalado para trabajar con el propio Git.
