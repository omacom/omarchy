# Herramientas de desarrollo

Omarchy está hecho para programar. Este capítulo cubre los editores, los entornos de lenguaje, Docker y las herramientas de Git que ya están instalados o que están a una selección de distancia en el menú de Omarchy.

## Editores alternativos

Omarchy incluye [Plain](20-guis.md#plain) como el editor predeterminado en las instalaciones nuevas y [Neovim](30-neovim.md) preinstalado, pero si quieres algo un poco más convencional y familiar, abre el menú de Omarchy (`Super + Space`) y revisa las opciones en _Install > Editor_: VSCode, Grok Build (antes Cursor), Zed, Sublime Text, Helix, Vim y Emacs.

Si no encuentras lo que buscas, revisa _Install > Package_ para ver si hay un paquete de Arch para ello, y si no, prueba _Install > AUR_ para consultar el AUR, el Arch User Repository de paquetes creados por la comunidad. Consulta [otros paquetes](17-other-packages.md).

El editor `vi` original también está disponible desde el inicio. Ejecuta `vi filename` para editar un archivo en la terminal.

Se ofrece la coincidencia de tema para `VSCode`, `Grok Build`, `VSCodium` y `Helix`.

Puedes configurar el editor predeterminado de todo el sistema en _Setup > Defaults > Editor_.

## Entorno

Omarchy permite configurar una gran cantidad de entornos de desarrollo mediante la sección _Install > Development_ del menú de Omarchy (`Super + Space`). Por supuesto que encontrarás _Ruby on Rails_, pero también los tres principales entornos de ejecución para JavaScript (Node.js, Bun, Deno), así como frameworks populares de PHP como Laravel y Symfony. Ah, y también hay Go, Rust, Python, Java, Elixir (con Phoenix), .NET, OCaml, Zig, Clojure y Scala. ¡Es una selección muy amplia!

La mayoría de estos entornos los gestiona [Mise](https://mise.jdx.dev/). Es una herramienta que te permite instalar y ejecutar múltiples versiones de un lenguaje de programación en la misma computadora. Es como rbenv o rvm para Ruby o virtualenv para Python, pero funciona para un montón de entornos diferentes.

Para instalar, digamos, Ruby por tu cuenta, ejecutarías `mise use -g ruby`, que instalará Ruby y lo establecerá como el predeterminado global. O, si tu proyecto tiene un archivo `.ruby-version`, puedes simplemente ejecutar `mise i` en la raíz de ese proyecto.

Mise solo gestiona los entornos de ejecución que configuras desde _Install > Development_ o con `mise use` por tu cuenta; Omarchy no instala nada a través de él por sí solo. `omarchy update` los actualiza con el resto de Omarchy, y el alias `mup` actualiza solo las herramientas gestionadas por Mise.

## Herramientas CLI preinstaladas

`uv`, Node.js y `playwright-cli` (para que los agentes controlen un navegador, usando el Chrome instalado) vienen instalados como paquetes, y `omarchy update` los mantiene actualizados con el resto del sistema. [Hunk](https://github.com/modem-dev/hunk) y las CLI de GitHub, Basecamp, Cloudflare y HEY están a una selección de distancia en _Install > CLI_, y los [agentes de código](32-ai.md) en _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) apenas necesita presentación. Te permite ejecutar contenedores aislados, y Omarchy instala todo lo necesario para ejecutarlo bien, incluido Docker mismo y [Docker Compose](https://docs.docker.com/compose/).

En la línea de comandos ejecutas Docker con `sudo`: `sudo docker ps`, `sudo docker compose up`. Las herramientas gráficas que se comunican con Docker, como la [Windows VM](24-windows-vm.md), piden autorización cuando la necesitan.

Eso es porque, de forma predeterminada, tu usuario *no* está en el grupo `docker`. Ese grupo es, en la práctica, root sin contraseña: cualquier cosa que esté en él puede ejecutar `docker run -v /:/host` y tomar control de la computadora, así que un solo script o dependencia maliciosa que se ejecute como tú estaría, de otro modo, a un solo comando de ser root.

Si quieres la comodidad de ejecutar Docker sin `sudo` y entiendes el compromiso, actívalo desde _Setup > Security > Sudoless Docker_ (o ejecuta `omarchy setup security sudoless docker`), lo que te agrega al grupo `docker` después de una advertencia. Entonces `docker` a secas y el alias `d` funcionan sin `sudo`.

Puedes configurar las bases de datos comunes para el desarrollo local en Docker usando _Install > Development > Docker DB_ en el menú de Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) es `gh`, para trabajar con repositorios, issues y pull requests desde la terminal. _Setup > Git_ lo instala cuando eliges iniciar sesión en GitHub ahí: abre la página de nuevo token de GitHub con el nombre de tu computadora y los alcances correctos ya llenados, así que solo generas el token y lo pegas de vuelta. O instálalo por separado desde _Install > CLI > GitHub_. Luego `gh repo clone org/repo` clona un repositorio; ejecuta `gh --help` para explorar sus comandos.

[Lazygit](29-tuis.md#lazygit) viene preinstalado para trabajar con Git en sí.
