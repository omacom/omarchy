# Funciones de shell

Omarchy viene con un conjunto de funciones de shell: comandos cortos que escribes en la terminal para simplificar tareas comunes y envolver llamadas con parámetros enrevesados.

## Compresión

- `compress [file/dir]`: Crea un archivo tar.gz a partir del archivo/directorio.
- `decompress [file.tar.gz]`: Expande un archivo tar.gz.

## Unidades

- `iso2sd [image.iso]`: Crea un dispositivo de arranque en una tarjeta SD usando el archivo iso referenciado y eligiendo el dispositivo de forma interactiva.
- `format-drive [device] [name]`: Formatea un disco entero con una sola partición exFAT (que también funciona en Windows y macOS). Ejecútalo sin argumentos para ver los dispositivos disponibles. ¡Ten cuidado!

## Disposiciones de desarrollo

Layouts de desarrollo instantáneos de varios paneles para Tmux. Consulta [Funciones de layout de Tmux](25-terminal.md#tmux-layout-functions) para ver cómo se ve cada uno.

- `tdl [ai]`: Crea un Tmux Dev Layout con tu editor, un agente de IA y una terminal. Usa los alias de agente, como `tdl c` para opencode o `tdl cx` para Claude Code, o pasa un segundo agente para ejecutar ambos, como `tdl c cx`. Configura un editor de terminal como Neovim en _Configurar > Predeterminados > Editor_ para tenerlo en el panel izquierdo; Plain se abre en su propia ventana.
- `tds`: Crea un Tmux Dev Square con Neovim, monitoreo de diferencias (mediante `hunk diff --watch`), terminal y opencode. Instala Hunk desde _Instalar > CLI_ y OpenCode desde _Instalar > IA > CLI_ primero.
- `tdlm [ai]`: Crea una ventana `tdl` para cada subdirectorio del directorio actual.
- `tsl [count] [command]`: Crea un enjambre de paneles distribuidos en una cuadrícula, todos ejecutando el mismo comando (ideal para agentes de IA).

Los mismos layouts están disponibles para [Herdr](29-tuis.md#herdr) como `hdl`, `hds`, `hdlm` y `hsl`.

## Worktrees de Git

Un worktree es una segunda copia de trabajo del mismo repositorio en su propio directorio, para que puedas trabajar en dos ramas a la vez.

- `ga [branch]`: Crea un nuevo worktree y una rama junto al repositorio actual y entra directamente en él.
- `gd`: Quita el worktree actual y su rama (pide confirmación primero).

## Observadores de rsync

- `rsw [source] [destination]`: Inicia un observador en segundo plano que copia el origen al destino con rsync cada vez que algo cambia. El destino puede ser un host remoto, como `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Lista todos los observadores activos.
- `dsw`: Detiene todos los observadores activos.

## Reenvío de puertos SSH

Ideal para desarrollar web contra una máquina remota con las ventajas del contexto seguro de localhost.

- `fip`: Reenvía uno o más puertos desde un host remoto a localhost vía SSH.
- `dip`: Desconecta uno o más puertos reenviados.
- `lip`: Lista todos los reenvíos de puertos SSH activos.

Supón que inicias un servidor de desarrollo en el puerto `3000` en un ordenador accesible como `nyc-dev`, entonces puedes ejecutar `fip nyc-dev 3000` para reenviar ese puerto, de modo que `localhost:3000` en realidad llegue a `nyc-dev:3000`, pero sin necesidad de certificados SSL para establecer el contexto seguro necesario para probar web sockets o cosas por el estilo.

## Reconexión SSH

`ssh` en sí está envuelto en una función que limpia la terminal si una conexión se cae mientras un Tmux, Herdr o editor remoto se ha apoderado de ella, y luego se reconecta automáticamente cuando una sesión interactiva se interrumpe (`Ctrl + C` detiene el ciclo de reintentos).
