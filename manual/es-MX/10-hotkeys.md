# Atajos de teclado

Esta es la referencia de cada atajo de teclado que configura Omarchy. No necesitas aprenderla de memoria: `Super + K` muestra todos los atajos de teclado principales en pantalla (`Super + Alt + K` para los de Tmux y `Super + Ctrl + K` para los de Herdr). Si vas empezando, lee primero [ventanas y espacios de trabajo](08-navigation.md).

Super es la tecla Windows en un teclado de PC y Command en uno de Mac.

## Cómo están organizados los atajos de teclado

Cada atajo de teclado se ubica en un plano, definido por sus modificadores, y cada plano tiene una función. Eso evita que los atajos se confundan entre sí, y significa que por lo general puedes adivinar dónde está cada cosa.

| Plano | Qué se ubica ahí | Ejemplos |
| --- | --- | --- |
| `Super + key` | El sistema: ventanas, espacios de trabajo, diseños y menús principales | `Super + Space` menú de Omarchy, `Super + W` cerrar ventana, `Super + F` pantalla completa |
| `Super + Shift + key` | Aplicaciones | `Super + Shift + B` navegador, `Super + Shift + E` correo electrónico, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Paneles y menús del sistema | `Super + Ctrl + A` audio, `Super + Ctrl + N` red, `Super + Ctrl + C` menú de captura |
| `Super + Ctrl + Alt + key` | Acciones rápidas y avisos | `Super + Ctrl + Alt + T` mostrar la hora, `Super + Ctrl + Alt + B` batería, `Super + Ctrl + Alt + C` captura de pantalla |

Agregar `Alt` a un atajo te da una variante de lo mismo, nunca algo sin relación:

- `Super + Shift + B` abre el navegador; `Super + Shift + Alt + B` abre una ventana privada
- `Super + Shift + E` abre el correo electrónico; `Super + Shift + Alt + E` empieza uno nuevo
- `Super + F` entra a pantalla completa; `Super + Alt + F` entra a ancho completo
- `Super + Ctrl + C` abre el menú de captura; `Super + Ctrl + Alt + C` se salta el menú y toma una captura de pantalla

Cuando agregues un atajo de teclado:

1. Elige el plano según lo que hace, y luego elige la tecla.
2. No muevas un atajo existente para hacer espacio. Busca una tecla libre en el plano correcto.
3. Usa `Alt` solo para una variante del atajo sin `Alt`.

Algunos atajos rompen estas reglas porque son prácticos. `Shift` con una flecha o `Tab` mueve o invierte en lugar de abrir una aplicación, y `Print`, las teclas multimedia, `Alt + Tab` y `Ctrl + Alt + Del` funcionan como en cualquier otro lado. Son excepciones, no patrones para copiar.

Si un atajo predeterminado no te conviene (por ejemplo, si quieres `Super + Shift + S` para capturas de pantalla como en Windows), cambia su asignación en _Setup > Keyboard > Keybindings_ en el menú de Omarchy.

## Navegación

Consulta [ventanas y espacios de trabajo](08-navigation.md) para ver un recorrido por estos atajos.

### Menús y ayuda

| Atajo de teclado | Función |
| --- | --- |
| `Super + Space` | Menú de Omarchy (aplicaciones y todo lo demás) |
| `Super + Alt + Space` | Cuadrícula de aplicaciones |
| `Super + D` | Iniciar o detener el diálogo con el agente (di "stop" para terminar) |
| `Super + Escape` | Menú del sistema (suspender, reiniciar, etc.) |
| `Super + Ctrl + L` | Bloquear la computadora |
| `Super + K` | Mostrar todos los atajos de teclado |
| `Super + Alt + K` | Mostrar los atajos de teclado de tmux |
| `Super + Ctrl + K` | Mostrar los atajos de teclado de herdr |
| `Super + I` | Cambiar el idioma de entrada (con más de una distribución o método de entrada) |
| `Super + Shift + I` | Volver al idioma de entrada anterior |

### Ventanas y foco

| Atajo de teclado | Función |
| --- | --- |
| `Super + W` or `Super + Q` | Cerrar ventana |
| `Ctrl + Alt + Del` | Cerrar todas las ventanas |
| `Super + M` | Minimizar la ventana al dock |
| `Super + T` | Alternar la ventana entre mosaico y flotante |
| `Super + J` | Alternar la posición de la ventana (horizontal/vertical) |
| `Super + O` | Alternar la ventana emergente a sticky'n'floating |
| `Super + F` | Entrar a pantalla completa |
| `Super + Alt + F` | Entrar a ancho completo |
| `Super + Ctrl + F` | Entrar a pantalla completa dentro de la ventana |
| `Super + Arrow` | Mover el foco a la ventana en la dirección de la flecha, y cruzar al monitor de ese lado en el borde de la pantalla |
| `Super + Shift + Arrow` | Intercambiar la ventana con otra en la dirección de la flecha, incluida una en el monitor de ese lado |
| `Super + Left Mouse` | Arrastrar la ventana |
| `Super + Right Mouse` | Cambiar el tamaño de la ventana |
| `Alt + Tab` | Avanzar entre las ventanas del espacio de trabajo activo |
| `Alt + Shift + Tab` | Retroceder entre las ventanas del espacio de trabajo activo |

### Diseños

| Atajo de teclado | Función |
| --- | --- |
| `Super + L` | Recorrer los diseños dwindle, floating y scrolling |
| `Super + Alt + L` | Recorrer los diseños en orden inverso |

### Espacios de trabajo

| Atajo de teclado | Función |
| --- | --- |
| `Super + 1…9/0` | Ir a un espacio de trabajo específico (0 es 10) en el monitor con el foco |
| `Super + Tab` | Ir al siguiente espacio de trabajo en el monitor con el foco |
| `Super + Shift + Tab` | Ir al espacio de trabajo anterior en el monitor con el foco |
| `Super + Ctrl + Tab` | Ir al espacio de trabajo previo en el monitor con el foco |
| `Super + Shift + 1…9/0` | Mover la ventana a un espacio de trabajo en el monitor con el foco |
| `Super + Shift + Alt + 1…9/0` | Mover la ventana a un espacio de trabajo en el monitor con el foco sin seguirla |
| `Super + Scroll Wheel` | Desplazarse por los espacios de trabajo en el monitor con el foco |
| `Super + S` | Activar o desactivar el scratchpad completo |
| `Super + Alt + S` | Mover la ventana al scratchpad completo |
| `Super + the key above Tab` (grave on US layouts) | Activar o desactivar la consola Quake |
| `Super + Shift + the key above Tab` (grave on US layouts) | Mover la ventana a la consola Quake |

En un panel táctil, los gestos con tres y cuatro dedos cambian de espacio de trabajo, mueven ventanas y abren el menú y la consola Quake; consulta [teclado, mouse y trackpad](35-keyboard-mouse-trackpad.md) para ver los gestos.

### Monitores y zoom

| Atajo de teclado | Función |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Mover la ventana al monitor en esa dirección |
| `Super + Shift + Alt + Arrows` | Mover el espacio de trabajo al monitor en esa dirección |
| `Ctrl + Alt + Tab`| Avanzar el foco entre monitores |
| `Ctrl + Alt + Shift + Tab`| Retroceder el foco entre monitores |
| `Super + /` | Avanzar entre las opciones de escala del monitor |
| `Super + Alt + /` | Retroceder entre las opciones de escala del monitor |
| `Super + Ctrl + Z` | Acercar la pantalla (repite para acercar más) |
| `Super + Ctrl + Alt + Z` | Alejar la pantalla por completo |

### Cambio de tamaño de las ventanas

| Atajo de teclado | Función |
| --- | --- |
| `Super + Minus` | Expandir la ventana a la izquierda |
| `Super + Equal` | Encoger la ventana a la izquierda |
| `Super + Shift + Minus` | Encoger la ventana hacia arriba |
| `Super + Shift + Equal` | Expandir la ventana hacia abajo |
| `Super + Alt + Minus/Equal` | El mismo cambio de tamaño en pasos más pequeños |
| `Super + Ctrl + Minus/Equal` | El mismo cambio de tamaño en pasos más grandes |
| `Super + Alt + Home` | Guardar el ancho de la ventana |
| `Super + Home` | Restaurar el ancho guardado de la ventana |

El cambio de tamaño usa las dos teclas a la derecha del 0, sin importar lo que tu teclado tenga impreso en ellas: `-` y `=` en los teclados de EE. UU., `+` y `´` en los daneses y suecos, `+` y `\` en los noruegos, `ß` y `´` en los alemanes, `'` y `¡` en los españoles, y `-` y `^` en los japoneses (JIS). `Super + K` las muestra tal como las imprime tu teclado. En JIS, `Super + ^` es `Super + Equal`, mientras que `Super + Shift + -` (que escribe `=`) es `Super + Shift + Minus`. La escala del monitor y el administrador de contraseñas usan `/`; en las distribuciones que escriben `/` solo con Shift, como la mayoría de las europeas, usan en su lugar la tecla a la izquierda de Shift derecho (`-` en las danesas y alemanas).

### Grupos de ventanas

| Atajo de teclado | Función |
| --- | --- |
| `Super + G` | Activar o desactivar la agrupación de ventanas |
| `Super + Alt + G` | Sacar la ventana de la agrupación |
| `Super + Alt + Tab` | Recorrer las ventanas del grupo |
| `Super + Alt + Shift + Tab` | Retroceder entre las ventanas del grupo |
| `Super + Alt + Scroll Wheel` | Recorrer las ventanas del grupo |
| `Super + Alt + 1/2/3/4/5` | Ir a una ventana específica del grupo |
| `Super + Alt + Arrow` | Mover la ventana al grupo en la dirección de la flecha, incluida una en el monitor de ese lado |
| `Super + Ctrl + Left/Right` | Moverse entre las ventanas dentro de un grupo en mosaico |

## Controles del sistema

| Atajo de teclado                  | Función              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Panel de audio    |
| `Super + Ctrl + B`           | Panel de Bluetooth    |
| `Super + Ctrl + N`           | Panel de Wi-Fi/red    |
| `Super + Ctrl + D`           | Panel de pantalla    |
| `Super + Ctrl + P`           | Panel de energía    |
| `Super + Ctrl + X`           | Panel de agentes    |
| `Super + Ctrl + Alt + D`           | Panel de calendario    |
| `Super + Ctrl + Alt + E`           | Panel de reloj mundial    |
| `Super + Ctrl + 1-9`           | Activar o desactivar el panel de la barra según su posición    |
| `Super + Ctrl + S` | Menú para compartir (mediante LocalSend) |
| `Super + Ctrl + C` | Menú de captura (captura de pantalla, grabación, selector de color) |
| `Super + Ctrl + O` | Menú de interruptores |
| `Super + Ctrl + H` | Menú de hardware |
| `Super + Ctrl + E` | Selector de emojis |
| `Super + Ctrl + .` | Transcodificar archivos multimedia |
| `Super + Shift + Ctrl + A` | Iniciar tu agente predeterminado |
| `Power` key | Menú del sistema |
| `Super + Shift + Copilot` key | Menú de Omarchy |

## Ajustes

| Atajo de teclado                  | Función              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Brillo máximo de la pantalla |
| `Shift + Brightness Down` | Brillo mínimo de la pantalla |
| `Alt + Brightness Up/Down` | Cambios precisos de brillo del 1 % |
| `Alt + Volume Up/Down` | Cambios precisos de volumen del 1 % |
| `Keyboard Brightness Up/Down` | Retroiluminación del teclado más brillante o más tenue |
| `Keyboard Backlight` | Recorrer los niveles de retroiluminación del teclado |
| `Ctrl + Brightness Up/Down` | Retroiluminación del teclado más brillante o más tenue, en teclados sin teclas propias para ello |
| `Mic Mute` | Silenciar el micrófono |
| `Shift + Mute` | Cambiar la salida de audio |
| `Touchpad Toggle` | Encender o apagar el panel táctil |
| `Display` key | Recorrer el diseño del espacio de trabajo |
| `Alt + Play` | Pista siguiente |
| `Alt + Shift + Play` | Pista anterior |

## Abrir aplicaciones

| Atajo de teclado                  | Función              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Terminal de Tmux |
| `Super + Ctrl + Return` | Herdr (administrador de agentes) |
| `Super + Shift + Return` or `Super + Shift + B`  | Navegador    |
| `Super + Shift + Alt + B`           | Navegador (privado/de incógnito)    |
| `Super + Shift + F`           | Administrador de archivos    |
| `Super + Shift + Alt + F`           | Administrador de archivos en el cwd de la terminal    |
| `Super + Shift + M`           | Música (Spotify)    |
| `Super + Shift + Alt + M`           | Música (cliamp)    |
| `Super + Shift + /`           | Administrador de contraseñas (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Calculadora (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, una vez instalado)    |
| `Super + Shift + T`           | Actividad (btop)    |
| `Super + Shift + N`           | Editor (Plain, o el predeterminado que hayas elegido)  |
| `Super + Shift + C`           | Calendario ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | Correo electrónico ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Correo electrónico nuevo ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | IA (ChatGPT)  |
| `Super + Shift + Alt + A`           | IA (Grok)  |
| `Super + Shift + G`           | Mensajería (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Mensajería (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Mensajería (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Escritura (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (publicación nueva) |
| `Super + Shift + Y`           | YouTube |

Cambia o agrega atajos de teclado en _Setup > Keyboard > Keybindings_.

En la edición para China, los atajos de teclado de los servicios que no funcionan en China continental abren sus equivalentes locales: `Super + Shift + A` abre DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap y `Super + Shift + X` Weibo. Ahí, los atajos de Spotify, Signal, HEY, WhatsApp, Google Messages y Google Photos quedan sin asignar.

## Portapapeles universal

| Atajo de teclado                  | Función              |
| ----------------------- | --------------------- |
| `Super + A`           | Seleccionar todo en las aplicaciones que admiten `Ctrl + A`    |
| `Super + C`           | Copiar    |
| `Super + X`           | Cortar (no en la terminal)    |
| `Super + V`           | Pegar    |
| `Super + Ctrl + V`           | Administrador del portapapeles    |

Estos funcionan en todas partes, incluida la terminal. Consulta [portapapeles](11-unified-clipboard-history.md).

## Captura

| Atajo de teclado              | Función                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Captura de pantalla                      |
| `Super + Ctrl + Alt + C`            | Captura de pantalla (la misma captura, para teclados sin tecla Print Screen) |
| `Super + Ctrl + C` | Menú de captura |
| `Alt + Print Screen`            | Grabación de pantalla                     |
| `Super + Shift + Ctrl + Alt + C` | Grabación de pantalla sin audio, sin pasar por el menú (presiónala de nuevo para detenerla) |
| `Super + Print Screen` | Selector de color |
| `Super + Ctrl + Print Screen` | Extracción de texto al portapapeles |
| `Super + Alt + [` | Hacer más pequeña la superposición de la cámara web mientras grabas |
| `Super + Alt + ]` | Hacer más grande la superposición de la cámara web mientras grabas |
| `Alt + Shift + L` | Copiar la URL actual de la aplicación web o del navegador |
| `Alt + Shift + D` | Descargar el video de la página actual a `~/Videos` |
| `Alt + Space` | Iniciar o detener el dictado (requiere _Setup > Defaults > Dictation_) |
| `Right Alt` | Mantener presionada para dictar (requiere _Setup > Defaults > Dictation_) |

Con las grabaciones de pantalla, el atajo primero pregunta qué audio quieres y luego empieza a grabar. Presiónalo de nuevo para detenerlo. Consulta [capturas de pantalla y grabación](14-screenshots-recording.md) para ver los detalles.

Todas las opciones de captura también están disponibles en _Trigger > Capture_ en el menú de Omarchy (`Super + Space`).

## Notificaciones

| Atajo de teclado                  | Función              |
| ----------------------- | --------------------- |
| `Super + ,` | Actuar sobre la notificación más reciente: abrirla o presionar su único botón, elegir entre sus opciones o descartarla cuando no tenga ninguna  |
| `Super + Shift + ,` | Descartar todas las notificaciones |
| `Super + Ctrl + ,` | Controlar las notificaciones con el teclado  |
| `Super + Alt + ,` | Descartar la notificación más reciente  |
| `Super + Shift + Alt + ,` | Abrir el historial de notificaciones  |
| `Super + Ctrl + Alt + ,` | Activar o desactivar el silencio de las notificaciones  |

## Estilo

| Atajo de teclado                  | Función              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Elegir un tema nuevo (también `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Elegir el fondo del tema (también `Super + Ctrl + Space`) |
| `Super + Backspace` | Activar o desactivar la transparencia en una ventana |
| `Super + Ctrl + Backspace` | Activar o desactivar la proporción cuadrada de una sola ventana |

Agrega tus propias imágenes de fondo con _Install > Style > Background_ en el menú de Omarchy.

Todas las opciones de estilo también están disponibles en _Appearance_ en el menú de Omarchy (`Super + Space`).

## Interruptores

| Atajo de teclado                  | Función              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Activar o desactivar el bloqueo por inactividad |
| `Super + Ctrl + Delete` | Activar o desactivar la pantalla de la laptop |
| `Super + Ctrl + Alt + Delete` | Activar o desactivar la duplicación de la pantalla de la laptop |
| `Super + Shift + Space` | Activar o desactivar la barra superior  |
| `Shift + Play` | Cambiar a la siguiente fuente multimedia |
| `Super + Shift + Backspace` | Activar o desactivar los espacios entre ventanas |
| `Super + Ctrl + Alt + F` | Activar o desactivar el escritorio a pantalla completa (barra superior y espacios entre ventanas) |

## Recordatorios

| Atajo de teclado                  | Función              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Crear un recordatorio  |
| `Super + Ctrl + Alt + R` | Ver todos los recordatorios  |
| `Super + Ctrl + Shift + R` | Borrar todos los recordatorios  |

## Avisos

| Atajo de teclado                  | Función              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Mostrar la hora como notificación  |
| `Super + Ctrl + Alt + B` | Mostrar la batería como notificación  |
| `Super + Ctrl + Alt + W` | Activar o desactivar el clima como notificación  |

## Tmux

La mayoría de los atajos de Tmux empiezan con la tecla prefijo: presiónala, suéltala y luego presiona la siguiente tecla. El prefijo es `Ctrl + Space` (`Ctrl + B` también funciona). Puedes cambiar estos atajos en `~/.config/tmux/tmux.conf`. Consulta [terminal](25-terminal.md#tmux) para saber qué es Tmux.

### Paneles

| Atajo de teclado                  | Función              |
| ----------------------- | --------------------- |
| `Prefix + v` | Dividir el panel al lado (vertical) |
| `Prefix + h` | Dividir el panel abajo (horizontal) |
| `Prefix + x` | Cerrar el panel |
| `Prefix + z` | Activar o desactivar el zoom del panel (pantalla completa) |
| `Alt + Return` | Dividir el panel abajo (sin prefijo) |
| `Alt + Shift + Return` | Dividir el panel al lado (sin prefijo) |
| `Alt + Escape` | Cerrar el panel (sin prefijo) |
| `Ctrl + Alt + Arrows` | Moverse entre paneles |
| `Ctrl + Alt + Shift + Arrows` | Cambiar el tamaño de los paneles |

### Ventanas

| Atajo de teclado                  | Función              |
| ----------------------- | --------------------- |
| `Prefix + c` | Ventana nueva |
| `Prefix + k` | Cerrar ventana |
| `Prefix + r` | Cambiar el nombre de la ventana |
| `Alt + 1-9` | Ir a una ventana específica |
| `Alt + Arrow Left/Right` | Moverse entre ventanas |
| `Alt + Shift + Arrow Left/Right` | Mover la ventana a la izquierda o a la derecha |

### Sesiones

| Atajo de teclado                  | Función              |
| ----------------------- | --------------------- |
| `Prefix + C` | Sesión nueva |
| `Prefix + K` | Cerrar la sesión |
| `Prefix + R` | Cambiar el nombre de la sesión |
| `Prefix + N` | Sesión siguiente |
| `Prefix + P` | Sesión anterior |
| `Alt + Arrow Up/Down` | Moverse entre sesiones |
| `Prefix + s` | Listar las sesiones |
| `Prefix + d` | Desconectarse de la sesión |

### Modo de copia (estilo vi)

| Atajo de teclado                  | Función              |
| ----------------------- | --------------------- |
| `Prefix + [` | Entrar al modo de copia |
| `v` | Iniciar la selección (en modo de copia) |
| `y` | Copiar la selección (en modo de copia) |

### General

| Atajo de teclado                  | Función              |
| ----------------------- | --------------------- |
| `Prefix + q` | Recargar la configuración |
| `Prefix + ?` | Mostrar los atajos de teclado de Tmux |
| `Prefix + :` | Línea de comandos |

### Funciones de diseño de Tmux

Estas funciones se deben ejecutar dentro de una sesión de Tmux. Consulta [funciones de diseño de Tmux](25-terminal.md#tmux-layout-functions) para ver cómo es cada una.

| Comando | Función |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Crear un diseño de desarrollo con editor, IA y terminal |
| `tdlm <ai> [<second_ai>]` | Crear un diseño de desarrollo por subdirectorio |
| `tds` | Crear un cuadrado de desarrollo con editor, monitor de diferencias, terminal y opencode |
| `tsl <count> <command>` | Crear un diseño en enjambre con varios paneles |

## Terminal Ghostty

Ghostty es una de las [terminales](25-terminal.md) que puedes instalar con _Install > Terminal_ en el menú de Omarchy.

| Atajo de teclado                  | Función              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nueva división abajo |
| `Ctrl + Shift + O` | Nueva división al lado |
| `Ctrl + Alt + Arrows` | Moverse entre divisiones |
| `Super + Ctrl + Shift + Arrows` | Cambiar el tamaño de la división en 10 líneas |
| `Super + Ctrl + Shift + Alt + Arrows` | Cambiar el tamaño de la división en 100 líneas |
| `Ctrl + Shift + T` | Pestaña nueva  |
| `Ctrl + Shift + Arrows` | Moverse entre pestañas |
| `Alt + Numbers` | Ir a una pestaña específica |
| `Shift + Pg Up/Down` | Desplazarse por el historial |
| `Ctrl + Left mouse` | Abrir el enlace en el navegador |

## Administrador de archivos

| Atajo de teclado              | Función                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Ir a la ruta                     |
| `Space`               | Vista previa del archivo (las flechas navegan) |
| `Alt + Up`       | Subir a la carpeta principal        |

## Neovim (con lazyvim)

### Navegación

| Atajo de teclado                   | Función                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Mostrar las opciones de comandos            |
| `Space Space`              | Abrir un archivo con búsqueda difusa      |
| `Space E`                  | Activar o desactivar la barra lateral                  |
| `Space G G`                | Mostrar los controles de git               |
| `Space S G`                | Buscar en el contenido del archivo             |
| `Ctrl + W W`               | Saltar entre la barra lateral y el editor |
| `Ctrl + Left/right arrow`  | Cambiar el tamaño de la barra lateral          |
| `Shift + H`                      | Ir a la pestaña de archivo de la izquierda             |
| `Shift + L`                      | Ir a la pestaña de archivo de la derecha            |
| `Space B D`                | Cerrar la pestaña de archivo                  |

### En la barra lateral

| Atajo de teclado                   | Función                        |
| ------------------------ | ------------------------------- |
| `A`                        | Agregar un archivo nuevo en el directorio principal      |
| `Shift + A`                | Agregar un subdirectorio nuevo en el directorio principal    |
| `D`                        | Eliminar el archivo o directorio resaltado     |
| `M`                        | Mover el archivo o directorio resaltado       |
| `R`                        | Cambiar el nombre del archivo o directorio resaltado     |
| `?`                        | Mostrar la ayuda de todos los comandos      |

[Consulta todos los atajos de teclado de Neovim configurados por LazyVim](https://www.lazyvim.org/keymaps).

## Emojis rápidos

Puedes usar `Super + Ctrl + E` para mostrar un selector de emojis completo que escribe tu elección directamente en la aplicación en la que estás, o puedes usar estas opciones de acceso rápido. Presiona `Shift + CapsLock`, suéltalo y luego escribe las dos teclas siguientes.

| Atajo de teclado       | EM | Pista       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | sonrisa      |
| `Shift + CapsLock M C` | 😂 | llanto        |
| `Shift + CapsLock M L` | 😍 | amor       |
| `Shift + CapsLock M V` | ✌️ | victoria    |
| `Shift + CapsLock M H` | ❤️ | corazón      |
| `Shift + CapsLock M Y` | 👍 | sí        |
| `Shift + CapsLock M N` | 👎 | no         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | deseo       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | beso       |
| `Shift + CapsLock M E` | 🙄 | poner los ojos en blanco    |
| `Shift + CapsLock M I` | 😉 | guiño       |
| `Shift + CapsLock M P` | 🙏 | rezar |
| `Shift + CapsLock M D` | 🤤 | babear      |
| `Shift + CapsLock M M` | 💰 | dinero      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | brindis      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | saludo |
| `Shift + CapsLock M A` |💪 | brazo |
| `Shift + CapsLock M B` |🤯 | explotar |

## Completados rápidos

| Atajo de teclado       | Completado       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Tu nombre (como lo ingresaste durante la configuración)  |
| `Shift + CapsLock Space E` | Tu correo electrónico (como lo ingresaste durante la configuración)  |

Puedes agregar más por tu cuenta si editas `~/.XCompose` y luego ejecutas `omarchy restart xcompose` en la terminal para que se apliquen los cambios.
