# Herramientas de shell

Además de las herramientas estándar de Linux, Omarchy también incluye un montón de herramientas mejoradas para la shell, la línea de comandos en la que escribes en la terminal. Estas son las principales.

| Herramienta | Qué hace |
| --- | --- |
| `ff` (fzf) | Buscar archivos con búsqueda difusa |
| `cd` (Zoxide) | Saltar a directorios en los que ya estuviste |
| `rg` (ripgrep) | Buscar en el contenido de los archivos |
| `ls` (eza) | Listar directorios |
| `fd` | Encontrar archivos por nombre |
| `bat` | Mostrar un archivo con resaltado de sintaxis |
| `tldr` | Ejemplos cortos para cualquier comando |
| `yt-dlp` | Descargar vídeo |
| `try` | Mantener en orden tus experimentos de programación |

## fzf

[fzf](https://junegunn.github.io/fzf/) te ofrece búsqueda difusa de archivos con el alias `ff`. Ve a cualquier directorio, escribe `ff` y podrás buscar de forma difusa cualquier archivo en ese árbol, mientras ves una vista previa de los archivos que vas acotando en el lado derecho.

Puedes pulsar `Ctrl + R` para buscar de forma difusa en tu historial de comandos con fzf.

Neovim tiene el mismo tipo de buscador difuso de archivos integrado en `Space Space`.

El manual completo se puede consultar con `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) es un sustituto de cd. Recuerda los directorios en los que has estado, para que puedas saltar a ellos más fácilmente la próxima vez. Digamos que haces `cd ~/.config/omarchy` una vez. La próxima vez, puedes simplemente hacer `cd omarchy` (o incluso solo `cd oma`), y Zoxide te llevará directo ahí.

El manual completo se puede consultar con `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) busca el contenido de los archivos usando `rg <pattern> <path>`, como `rg Controller app/` para encontrar todas las menciones de `Controller` en el directorio app.

Esta herramienta también la usa Neovim cuando escribes `Space S G`.

El manual completo se puede consultar con `man rg`.

## eza

[eza](https://eza.rocks/) es un reemplazo de ls. Te da listados de directorios con más información, color e iconos. De forma predeterminada, `ls` es un alias de eza. También puedes usar `lt` para obtener un listado de dos niveles de anidamiento. `lsa` te da un listado que incluye archivos ocultos. Y `lta` un listado anidado con archivos ocultos.

El manual completo se puede consultar con `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) es una alternativa a `find` más fácil de usar. Usa `fd person.rb` para encontrar un archivo llamado `person.rb` dentro del árbol actual. `fd person.rb /` buscará en todo el sistema de archivos. `fd person.rb / -H` busca en todo el sistema de archivos, incluidos los directorios ocultos.

El manual completo se puede consultar con `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) es `cat` con resaltado de sintaxis, números de línea y paginación. Ejecuta `bat somefile.rb` y verás por qué es difícil volver atrás. También trabaja para ti en silencio en otros lugares: es lo que da color a tus páginas man (los manuales que abres con `man`) y lo que renderiza las vistas previas en `ff`.

El manual completo se puede consultar con `man bat`.

## tldr

[tldr](https://tldr.sh/) es el antídoto contra las páginas de manual que empiezan con tres pantallas de historia antes de mostrarte un solo ejemplo. `tldr tar` te da el puñado de invocaciones que en realidad querías.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) descarga vídeo de YouTube y cientos de otros sitios. `yt-dlp <url>` descarga en el directorio actual la mejor calidad disponible.

El manual completo se puede consultar con `man yt-dlp`.

## try

[try](https://github.com/tobi/try) facilita organizar experimentos de programación en directorios con la fecha en el nombre. Todos los experimentos viven en `~/Work/tries` y puedes acceder a ellos con `try`.

## Directorios bin del proyecto

Omarchy no añade el directorio `bin/` de un proyecto a `PATH` automáticamente. Ejecuta las herramientas locales de confianza de un proyecto con una ruta relativa explícita, como `bin/rails` o `./bin/dev`.
