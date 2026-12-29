# Herramientas de shell

Además de las herramientas estándar de Linux, Omarchy también incluye un montón de herramientas de shell mejoradas. Estas son las principales.

## fzf

[fzf](https://junegunn.github.io/fzf/) te permite buscar archivos de forma difusa mediante el alias `ff`. Ve a cualquier directorio, escribe `ff` y podrás buscar de forma difusa cualquier archivo en ese árbol, mientras ves una vista previa de los archivos que vas acotando en el lado derecho.

Puedes usar `Ctrl + R` para usar fzf y buscar de forma difusa en tu historial de comandos.

Neovim tiene el mismo tipo de buscador difuso de archivos integrado en `Space Space`.

El manual completo se puede consultar mediante `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) es un reemplazo para cd. Recuerda los directorios en los que has estado, así que puedes saltar a ellos más fácilmente la próxima vez. Digamos que haces `cd ~/.config/omarchy` una vez. La próxima vez, puedes simplemente hacer `cd omarchy` (o incluso solo `cd oma`), y Zoxide te llevará directamente ahí.

El manual completo se puede consultar mediante `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) busca el contenido de los archivos usando `rg <pattern> <path>`, como `rg Controller app/` para encontrar todas las menciones de `Controller` en el directorio app.

Esta herramienta también la usa Neovim cuando escribes `Space S G`.

El manual completo se puede consultar mediante `man rg`.

## eza

[eza](https://eza.rocks/) es un reemplazo para ls. Te da listados de directorios con más información, color e íconos. Por defecto, eza tiene el alias ls. También puedes usar `lt` para obtener un listado con dos niveles de anidamiento. `lsa` te da un listado que incluye archivos ocultos. Y `lta`, un listado anidado con archivos ocultos.

El manual completo se puede consultar mediante `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) es un reemplazo para `find` más fácil de usar. Usa `fd person.rb` para encontrar un archivo llamado `person.rb` dentro del árbol actual. `fd person.rb /` buscará en todo el sistema de archivos. `fd person.rb / -H` busca en todo el sistema de archivos, incluidos los directorios ocultos.

El manual completo se puede consultar mediante `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) es `cat` con resaltado de sintaxis, números de línea y paginación. Ejecuta `bat somefile.rb` y verás por qué es difícil volver atrás. También está trabajando en silencio para ti en otros lados: es lo que da color a tus páginas man y lo que renderiza las vistas previas en `ff`.

El manual completo se puede consultar mediante `man bat`.

## tldr

[tldr](https://tldr.sh/) es el antídoto contra las páginas man que abren con tres pantallas de historia antes de mostrarte un solo ejemplo. `tldr tar` te da el puñado de invocaciones que en realidad querías.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) descarga video de YouTube y cientos de otros sitios. `yt-dlp <url>` descarga la mejor calidad disponible en el directorio actual.

El manual completo se puede consultar mediante `man yt-dlp`.

## try

[try](https://github.com/tobi/try) facilita la gestión de experimentos de programación con directorios con fecha. Todos los experimentos viven en `~/Work/tries` y puedes acceder a ellos mediante `try`.

Omarchy no agrega automáticamente el directorio `bin/` de un proyecto a `PATH`. Ejecuta las herramientas locales de proyecto en las que confíes con una ruta relativa explícita, como `bin/rails` o `./bin/dev`.
