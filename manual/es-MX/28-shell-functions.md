# Funciones de shell

Omarchy viene con un conjunto de funciones de shell: comandos cortos que escribes en la terminal para simplificar tareas comunes y envolver llamadas con parámetros enrevesados.

## Compresión

- `compress [file/dir]`: Crea un archivo tar.gz a partir del archivo/directorio.
- `decompress [file.tar.gz]`: Expande un archivo tar.gz.

## Unidades

- `iso2sd [image.iso]`: Crea una unidad de arranque en una tarjeta SD usando el archivo iso referenciado y eligiendo la unidad de forma interactiva.
- `format-drive [device] [name]`: Formatea un disco completo con una sola partición exFAT (que también funciona en Windows y macOS). Ejecútalo sin argumentos para ver las unidades disponibles. ¡Ten cuidado!

## Layouts de desarrollo

Layouts de desarrollo instantáneos de varios paneles para Tmux. Consulta [Funciones de layout de Tmux](25-terminal.md#tmux-layout-functions) para ver cómo se ve cada uno.

- `tdl [ai]`: Crea un Tmux Dev Layout con tu editor, un agente de IA y una terminal. Usa los alias de agente, como `tdl c` para opencode o `tdl cx` para Claude Code, o pasa un segundo agente para ejecutar ambos, como `tdl c cx`. Configura un editor de terminal como Neovim en _Setup > Defaults > Editor_ para tenerlo en el panel izquierdo; Plain se abre en su propia ventana.
- `tds`: Crea un Tmux Dev Square con Neovim, monitoreo de diferencias (mediante `hunk diff --watch`), terminal y opencode. Instala Hunk desde _Install > CLI_ y OpenCode desde _Install > AI > CLI_ primero.
- `tdlm [ai]`: Crea una ventana `tdl` para cada subdirectorio del directorio actual.
- `tsl [count] [command]`: Crea un enjambre de paneles distribuidos en una cuadrícula, todos ejecutando el mismo comando (ideal para agentes de IA).

Los mismos layouts están disponibles para [Herdr](29-tuis.md#herdr) como `hdl`, `hds`, `hdlm` y `hsl`.

## Worktrees de Git

Un worktree es una segunda copia de trabajo del mismo repositorio en su propio directorio, para que puedas trabajar en dos ramas a la vez.

- `ga [branch]`: Crea un nuevo worktree y una rama junto al repositorio actual y salta a él.
- `gd`: Elimina el worktree actual y su rama (pide confirmación primero).

## Monitores de Rsync

- `rsw [source] [destination]`: Inicia un monitor en segundo plano que sincroniza con rsync el origen al destino cada vez que algo cambia. El destino puede ser un host remoto, como `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Lista todos los monitores activos.
- `dsw`: Detiene todos los monitores activos.

## Reenvío de puertos SSH

Ideal para desarrollar web con privilegios de contexto seguro de localhost contra una máquina remota.

- `fip`: Reenvía uno o más puertos de un host remoto a localhost vía SSH.
- `dip`: Desconecta uno o más puertos reenviados.
- `lip`: Lista todos los reenvíos de puertos SSH activos.

Supón que inicias un servidor de desarrollo en el puerto `3000` en una máquina accesible como `nyc-dev`; entonces puedes ejecutar `fip nyc-dev 3000` para reenviar ese puerto, de modo que `localhost:3000` en realidad llegue a `nyc-dev:3000`, pero sin necesidad de certificados SSL para establecer el contexto seguro necesario para probar web sockets o cosas por el estilo.

## Reconexión SSH

`ssh` en sí está envuelto en una función que limpia la terminal si una conexión se cae mientras un Tmux, Herdr o editor remoto se ha apoderado de ella, y luego se reconecta automáticamente cuando una sesión interactiva se interrumpe (`Ctrl + C` detiene el ciclo de reintentos).
