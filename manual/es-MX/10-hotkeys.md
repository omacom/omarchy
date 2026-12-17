# Atajos de teclado

Esta es la referencia de todos los atajos de teclado que configura Omarchy. No necesitas aprenderla de memoria: `Super + K` muestra todos los atajos principales en la pantalla (`Super + Alt + K` para los de Tmux y `Super + Ctrl + K` para los de Herdr). Si vas empezando, lee primero [ventanas y espacios de trabajo](08-navigation.md).

Super es la tecla Windows en un teclado de PC y Command en uno de Mac.

## Cómo están organizados los atajos de teclado

Cada atajo de teclado vive en un plano, definido por sus modificadores, y cada plano tiene un solo trabajo. Eso evita que los atajos se mezclen entre sí, y significa que por lo general puedes adivinar dónde vive cada cosa.

| Plano | Qué vive ahí | Ejemplos |
| --- | --- | --- |
| `Super + key` | El sistema: ventanas, espacios de trabajo, diseños y menús principales | `Super + Space` menú de Omarchy, `Super + W` cerrar ventana, `Super + F` pantalla completa |
| `Super + Shift + key` | Apps | `Super + Shift + B` navegador, `Super + Shift + E` correo, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Paneles y menús del sistema | `Super + Ctrl + A` audio, `Super + Ctrl + N` red, `Super + Ctrl + C` menú de captura |
| `Super + Ctrl + Alt + key` | Acciones rápidas y avisos | `Super + Ctrl + Alt + T` mostrar la hora, `Super + Ctrl + Alt + B` batería, `Super + Ctrl + Alt + C` captura de pantalla |

Agregar `Alt` a un atajo te da una variante de lo mismo, nunca algo sin relación:

- `Super + Shift + B` abre el navegador; `Super + Shift + Alt + B` abre una ventana privada
- `Super + Shift + E` abre el correo; `Super + Shift + Alt + E` empieza uno nuevo
- `Super + F` pasa a pantalla completa; `Super + Alt + F` pasa a ancho completo
- `Super + Ctrl + C` abre el menú de captura; `Super + Ctrl + Alt + C` se salta el menú y toma una captura de pantalla

Al agregar un atajo de teclado:

1. Elige el plano según lo que hace, luego elige la tecla.
2. No muevas un atajo existente para hacer espacio. Busca una tecla libre en el plano correcto.
3. Usa `Alt` solo para una variante del atajo sin él.

Unos pocos atajos rompen estas reglas porque son convenientes. `Shift` con una flecha o `Tab` mueve o invierte en lugar de abrir una app, y `Print`, las teclas multimedia, `Alt + Tab` y `Ctrl + Alt + Del` funcionan como en todos lados. Son excepciones, no patrones para copiar.

Si un atajo predeterminado no te conviene (por ejemplo, quieres `Super + Shift + S` para capturas de pantalla como en Windows), vuelve a asignarlo en _Setup > Keyboard > Keybindings_ en el menú de Omarchy.

## Navegación

Consulta [ventanas y espacios de trabajo](08-navigation.md) para un recorrido de estos.

### Menús y ayuda

| Atajo | Función |
| --- | --- |
| `Super + Space` | Menú de Omarchy (apps y todo lo demás) |
| `Super + Alt + Space` | Cuadrícula de apps |
| `Super + D` | Iniciar o detener el diálogo con el agente (di "stop" para terminar) |
| `Super + Escape` | Menú del sistema (suspender, reiniciar, etc.) |
| `Super + Ctrl + L` | Bloquear la computadora |
| `Super + K` | Mostrar todos los atajos de teclado |
| `Super + Alt + K` | Mostrar atajos de tmux |
| `Super + Ctrl + K` | Mostrar atajos de herdr |
| `Super + I` | Cambiar el idioma de entrada (con más de una distribución o método de entrada) |
| `Super + Shift + I` | Volver al idioma de entrada anterior |

### Ventanas y foco

| Atajo | Función |
| --- | --- |
| `Super + W` or `Super + Q` | Cerrar ventana |
| `Ctrl + Alt + Del` | Cerrar todas las ventanas |
| `Super + M` | Minimizar ventana al dock |
| `Super + T` | Alternar ventana entre mosaico y flotante |
| `Super + J` | Alternar posición de la ventana (horizontal/vertical) |
| `Super + O` | Activar o desactivar que la ventana salte a sticky'n'floating |
| `Super + F` | Pasar a pantalla completa |
| `Super + Alt + F` | Pasar a ancho completo |
| `Super + Ctrl + F` | Pasar a pantalla completa dentro de la ventana |
| `Super + Arrow` | Mover el foco a la ventana en la dirección de la flecha, cruzando al monitor de ese lado en el borde de la pantalla |
| `Super + Shift + Arrow` | Intercambiar ventana con otra en la dirección de la flecha, incluida una en el monitor de ese lado |
| `Super + Left Mouse` | Arrastrar la ventana |
| `Super + Right Mouse` | Cambiar el tamaño de la ventana |
| `Alt + Tab` | Avanzar entre las ventanas del espacio de trabajo activo |
| `Alt + Shift + Tab` | Retroceder entre las ventanas del espacio de trabajo activo |

### Diseños

| Atajo | Función |
| --- | --- |
| `Super + L` | Recorrer los diseños dwindle, floating y scrolling |
| `Super + Alt + L` | Recorrer los diseños en orden inverso |

### Espacios de trabajo

| Atajo | Función |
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
| `Super + U` | Mostrar u ocultar el espacio de trabajo de los agentes, donde los agentes trabajan sin estorbarte |
| `Super + the key above Tab` (acento grave en distribuciones de EE. UU.) | Activar o desactivar la consola Quake |
| `Super + Shift + the key above Tab` (acento grave en distribuciones de EE. UU.) | Mover la ventana a la consola Quake |

En un touchpad, los gestos con tres y cuatro dedos cambian de espacio de trabajo, mueven ventanas y abren el menú y la consola Quake; consulta [teclado, mouse y trackpad](35-keyboard-mouse-trackpad.md) para ver los gestos.

### Monitores y zoom

| Atajo | Función |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Mover la ventana al monitor en esa dirección |
| `Super + Shift + Alt + Arrows` | Mover el espacio de trabajo al monitor en esa dirección |
| `Ctrl + Alt + Tab`| Avanzar el foco entre monitores |
| `Ctrl + Alt + Shift + Tab`| Retroceder el foco entre monitores |
| `Super + /` | Avanzar entre las opciones de escala del monitor |
| `Super + Alt + /` | Retroceder entre las opciones de escala del monitor |
| `Super + Ctrl + Z` | Acercar la pantalla (repetir para acercar más) |
| `Super + Ctrl + Alt + Z` | Alejar la pantalla por completo |

### Cambiar el tamaño de las ventanas

| Atajo | Función |
| --- | --- |
| `Super + Minus` | Expandir ventana a la izquierda |
| `Super + Equal` | Encoger ventana a la izquierda |
| `Super + Shift + Minus` | Encoger ventana hacia arriba |
| `Super + Shift + Equal` | Expandir ventana hacia abajo |
| `Super + Alt + Minus/Equal` | El mismo cambio de tamaño en pasos más pequeños |
| `Super + Ctrl + Minus/Equal` | El mismo cambio de tamaño en pasos más grandes |
| `Super + Alt + Home` | Guardar el ancho de la ventana |
| `Super + Home` | Restaurar el ancho guardado de la ventana |

El cambio de tamaño usa las dos teclas a la derecha del 0, sin importar lo que tu teclado imprima en ellas: `-` y `=` en teclados de EE. UU., `+` y `´` en danés y sueco, `+` y `\` en noruego, `ß` y `´` en alemán, `'` y `¡` en español, y `-` y `^` en japonés (JIS). `Super + K` las muestra como las imprime tu teclado. En JIS, `Super + ^` es `Super + Equal`, mientras que `Super + Shift + -` (que escribe `=`) es `Super + Shift + Minus`. La escala del monitor y el administrador de contraseñas usan `/`; en distribuciones que escriben `/` solo con Shift, como la mayoría de las europeas, usan en su lugar la tecla a la izquierda de Shift derecho (`-` en danés y alemán).

### Grupos de ventanas

| Atajo | Función |
| --- | --- |
| `Super + G` | Activar o desactivar la agrupación de ventanas |
| `Super + Alt + G` | Sacar la ventana de la agrupación |
| `Super + Alt + Tab` | Recorrer las ventanas de la agrupación |
| `Super + Alt + Shift + Tab` | Recorrer hacia atrás las ventanas de la agrupación |
| `Super + Alt + Scroll Wheel` | Recorrer las ventanas de la agrupación |
| `Super + Alt + 1/2/3/4/5` | Ir a una ventana específica de la agrupación |
| `Super + Alt + Arrow` | Mover la ventana a la agrupación en la dirección de la flecha, incluida una en el monitor de ese lado |
| `Super + Ctrl + Left/Right` | Moverse entre ventanas dentro de un grupo en mosaico |

## Controles del sistema

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Panel de audio    |
| `Super + Ctrl + B`           | Panel de Bluetooth    |
| `Super + Ctrl + N`           | Panel de Wi-Fi/red    |
| `Super + Ctrl + D`           | Panel de pantalla    |
| `Super + Ctrl + P`           | Panel de energía    |
| `Super + Ctrl + X`           | Panel de agentes    |
| `Super + Ctrl + Alt + D`           | Panel de calendario    |
| `Super + Ctrl + Alt + E`           | Panel de reloj mundial    |
| `Super + Ctrl + 1-9`           | Activar o desactivar un panel de la barra según su posición    |
| `Super + Ctrl + S` | Menú para compartir (vía LocalSend) |
| `Super + Ctrl + C` | Menú de captura (captura de pantalla, grabación, selector de color) |
| `Super + Ctrl + O` | Menú de interruptores |
| `Super + Ctrl + H` | Menú de hardware |
| `Super + Ctrl + E` | Selector de emojis |
| `Super + Ctrl + .` | Transcodificar medios |
| `Super + Shift + Ctrl + A` | Iniciar tu agente predeterminado |
| Tecla `Power` | Menú del sistema |
| Tecla `Super + Shift + Copilot` | Menú de Omarchy |

## Ajustes

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Brillo máximo de la pantalla |
| `Shift + Brightness Down` | Brillo mínimo de la pantalla |
| `Alt + Brightness Up/Down` | Cambios precisos de brillo del 1% |
| `Alt + Volume Up/Down` | Cambios precisos de volumen del 1% |
| `Keyboard Brightness Up/Down` | Retroiluminación del teclado más brillante o más tenue |
| `Keyboard Backlight` | Recorrer los niveles de retroiluminación del teclado |
| `Ctrl + Brightness Up/Down` | Retroiluminación del teclado más brillante o más tenue, en teclados sin sus propias teclas |
| `Mic Mute` | Silenciar el micrófono |
| `Shift + Mute` | Cambiar la salida de audio |
| `Touchpad Toggle` | Encender o apagar el touchpad |
| Tecla `Display` | Recorrer el diseño del espacio de trabajo |
| `Alt + Play` | Siguiente pista |
| `Alt + Shift + Play` | Pista anterior |

## Iniciar apps

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Terminal de Tmux |
| `Super + Ctrl + Return` | Herdr (administrador de agentes) |
| `Super + Shift + Return` or `Super + Shift + B`  | Navegador    |
| `Super + Shift + Alt + B`           | Navegador (privado/incógnito)    |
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
| `Super + Shift + E`           | Correo ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Correo nuevo ([HEY](https://hey.com/))  |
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

En la edición para China, los atajos de los servicios que no funcionan en China continental van a sus equivalentes locales: `Super + Shift + A` abre DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap y `Super + Shift + X` Weibo. Los atajos de Spotify, Signal, HEY, WhatsApp, Google Messages y Google Photos quedan sin asignar ahí.

## Portapapeles universal

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Super + A`           | Seleccionar todo en apps que admiten `Ctrl + A`    |
| `Super + C`           | Copiar    |
| `Super + X`           | Cortar (no en la terminal)    |
| `Super + V`           | Pegar    |
| `Super + Ctrl + V`           | Administrador del portapapeles    |

Estos funcionan en todas partes, incluida la terminal. Consulta [portapapeles](11-unified-clipboard-history.md).

## Captura

| Atajo              | Función                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Captura de pantalla                      |
| `Super + Ctrl + Alt + C`            | Captura de pantalla (la misma captura, para teclados sin tecla Print Screen) |
| `Super + Ctrl + C` | Menú de captura |
| `Alt + Print Screen`            | Grabación de pantalla                     |
| `Super + Shift + Ctrl + Alt + C` | Grabación de pantalla sin audio, sin pasar por el menú (presiona de nuevo para detenerla) |
| `Super + Print Screen` | Selector de color |
| `Super + Ctrl + Print Screen` | Extracción de texto al portapapeles |
| `Super + Alt + [` | Hacer más pequeña la superposición de la webcam mientras grabas |
| `Super + Alt + ]` | Hacer más grande la superposición de la webcam mientras grabas |
| `Alt + Shift + L` | Copiar la URL actual desde una webapp o el navegador |
| `Alt + Shift + D` | Descargar el video de la página actual a `~/Videos` |
| `Alt + Space` | Iniciar o detener el dictado (requiere _Setup > Defaults > Dictation_) |
| `Right Alt` | Mantener presionado para dictar (requiere _Setup > Defaults > Dictation_) |

Con las grabaciones de pantalla, el atajo primero pregunta qué audio quieres y luego empieza a grabar. Presiónalo de nuevo para detenerla. Consulta [capturas de pantalla y grabación](14-screenshots-recording.md) para ver los detalles.

Todas las opciones de captura también están disponibles en _Trigger > Capture_ en el menú de Omarchy (`Super + Space`).

## Notificaciones

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Super + ,` | Actuar sobre la notificación más reciente: abrirla o presionar su único botón, elegir entre sus opciones, o descartarla cuando no tenga ninguna  |
| `Super + Shift + ,` | Descartar todas las notificaciones |
| `Super + Ctrl + ,` | Controlar las notificaciones con el teclado  |
| `Super + Alt + ,` | Descartar la notificación más reciente  |
| `Super + Shift + Alt + ,` | Abrir el historial de notificaciones  |
| `Super + Ctrl + Alt + ,` | Activar o desactivar el silencio de notificaciones  |

## Estilo

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Elegir un tema nuevo (también `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Elegir el fondo del tema (también `Super + Ctrl + Space`) |
| `Super + Backspace` | Activar o desactivar la transparencia en una ventana |
| `Super + Ctrl + Backspace` | Activar o desactivar la proporción cuadrada para una sola ventana |

Agrega tus propias imágenes de fondo con _Install > Style > Background_ en el menú de Omarchy.

Todas las opciones de estilo también están disponibles en _Appearance_ en el menú de Omarchy (`Super + Space`).

## Interruptores

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Activar o desactivar el bloqueo por inactividad |
| `Super + Ctrl + Delete` | Encender o apagar la pantalla de la laptop |
| `Super + Ctrl + Alt + Delete` | Activar o desactivar la duplicación de la pantalla de la laptop |
| `Super + Shift + Space` | Mostrar u ocultar la barra superior  |
| `Shift + Play` | Cambiar a la siguiente fuente de medios |
| `Super + Shift + Backspace` | Activar o desactivar los espacios entre ventanas |
| `Super + Ctrl + Alt + F` | Activar o desactivar el escritorio en pantalla completa (barra superior + espacios entre ventanas) |

## Recordatorios

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Crear un recordatorio  |
| `Super + Ctrl + Alt + R` | Ver todos los recordatorios  |
| `Super + Ctrl + Shift + R` | Borrar todos los recordatorios  |

## Avisos

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Mostrar la hora como notificación  |
| `Super + Ctrl + Alt + B` | Mostrar la batería como notificación  |
| `Super + Ctrl + Alt + W` | Mostrar u ocultar el clima como notificación  |

## Tmux

La mayoría de los atajos de Tmux empiezan con la tecla prefijo: presiónala, suéltala y luego presiona la siguiente tecla. El prefijo es `Ctrl + Space` (`Ctrl + B` también funciona). Puedes cambiar estos atajos en `~/.config/tmux/tmux.conf`. Consulta [terminal](25-terminal.md#tmux) para saber qué es Tmux.

### Paneles

| Atajo                  | Función              |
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

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Prefix + c` | Ventana nueva |
| `Prefix + k` | Cerrar ventana |
| `Prefix + r` | Renombrar ventana |
| `Alt + 1-9` | Ir a una ventana específica |
| `Alt + Arrow Left/Right` | Moverse entre ventanas |
| `Alt + Shift + Arrow Left/Right` | Mover la ventana a la izquierda o a la derecha |

### Sesiones

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Prefix + C` | Sesión nueva |
| `Prefix + K` | Cerrar sesión |
| `Prefix + R` | Renombrar sesión |
| `Prefix + N` | Siguiente sesión |
| `Prefix + P` | Sesión anterior |
| `Alt + Arrow Up/Down` | Moverse entre sesiones |
| `Prefix + s` | Listar sesiones |
| `Prefix + d` | Desconectarse de la sesión |

### Modo de copia (estilo vi)

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Prefix + [` | Entrar al modo de copia |
| `v` | Iniciar la selección (en modo de copia) |
| `y` | Copiar la selección (en modo de copia) |

### General

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Prefix + q` | Recargar la configuración |
| `Prefix + ?` | Mostrar los atajos de Tmux |
| `Prefix + :` | Línea de comandos |

### Funciones de diseño de Tmux

Estas funciones deben ejecutarse dentro de una sesión de Tmux. Consulta [funciones de diseño de Tmux](25-terminal.md#tmux-layout-functions) para ver cómo se ve cada una.

| Comando | Función |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Crear un diseño de desarrollo con editor, IA y terminal |
| `tdlm <ai> [<second_ai>]` | Crear un diseño de desarrollo por subdirectorio |
| `tds` | Crear un cuadrado de desarrollo con editor, monitor de diff, terminal y opencode |
| `tsl <count> <command>` | Crear un diseño en enjambre de varios paneles |

## Terminal Ghostty

Ghostty es una de las [terminales](25-terminal.md) que puedes instalar desde _Install > Terminal_ en el menú de Omarchy.

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nueva división abajo |
| `Ctrl + Shift + O` | Nueva división al lado |
| `Ctrl + Alt + Arrows` | Moverse entre divisiones |
| `Super + Ctrl + Shift + Arrows` | Cambiar el tamaño de la división en 10 líneas |
| `Super + Ctrl + Shift + Alt + Arrows` | Cambiar el tamaño de la división en 100 líneas |
| `Ctrl + Shift + T` | Nueva pestaña  |
| `Ctrl + Shift + Arrows` | Moverse entre pestañas |
| `Alt + Numbers` | Ir a una pestaña específica |
| `Shift + Pg Up/Down` | Desplazarse por el historial |
| `Ctrl + Left mouse` | Abrir el enlace en el navegador |

## Administrador de archivos

| Atajo              | Función                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Ir a la ruta                     |
| `Space`               | Vista previa del archivo (las flechas navegan) |
| `Alt + Up`       | Subir a la carpeta padre        |

## Neovim (con lazyvim)

### Navegación

| Atajo                   | Función                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Mostrar opciones de comandos            |
| `Space Space`              | Abrir archivo con búsqueda difusa      |
| `Space E`                  | Mostrar u ocultar la barra lateral                  |
| `Space G G`                | Mostrar controles de git               |
| `Space S G`                | Buscar contenido del archivo             |
| `Ctrl + W W`               | Saltar entre la barra lateral y el editor |
| `Ctrl + Left/right arrow`  | Cambiar el tamaño de la barra lateral          |
| `Shift + H`                      | Ir a la pestaña del archivo de la izquierda             |
| `Shift + L`                      | Ir a la pestaña del archivo de la derecha            |
| `Space B D`                | Cerrar la pestaña del archivo                  |

### Mientras estás en la barra lateral

| Atajo                   | Función                        |
| ------------------------ | ------------------------------- |
| `A`                        | Agregar un archivo nuevo en el directorio padre      |
| `Shift + A`                | Agregar un subdirectorio nuevo en el directorio padre    |
| `D`                        | Eliminar el archivo o directorio resaltado     |
| `M`                        | Mover el archivo o directorio resaltado       |
| `R`                        | Renombrar el archivo o directorio resaltado     |
| `?`                        | Mostrar la ayuda de todos los comandos      |

[Consulta todos los atajos de teclado de Neovim configurados por LazyVim](https://www.lazyvim.org/keymaps).

## Emojis rápidos

Puedes usar `Super + Ctrl + E` para mostrar un selector completo de emojis que escribe tu elección directo en la app en la que estás, o puedes usar estas opciones de acceso rápido. Presiona `Shift + CapsLock`, suéltalo y luego escribe las dos teclas que siguen.

| Atajo       | EM | Pista       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | sonrisa      |
| `Shift + CapsLock M C` | 😂 | llanto        |
| `Shift + CapsLock M L` | 😍 | amor       |
| `Shift + CapsLock M V` | ✌️ | victoria    |
| `Shift + CapsLock M H` | ❤️ | corazón      |
| `Shift + CapsLock M Y` | 👍 | sí        |
| `Shift + CapsLock M N` | 👎 | no         |
| `Shift + CapsLock M F` | 🖕 | chingar       |
| `Shift + CapsLock M W` | 🤞 | deseo       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | beso       |
| `Shift + CapsLock M E` | 🙄 | ojos en blanco    |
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
| `Shift + CapsLock M B` |🤯 | explosión |

## Completados rápidos

| Atajo       | Completado       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (raya)   |
| `Shift + CapsLock Space N` | Tu nombre (como lo ingresaste en la configuración)  |
| `Shift + CapsLock Space E` | Tu correo (como lo ingresaste en la configuración)  |

Puedes agregar más por tu cuenta editando `~/.XCompose`, luego ejecuta `omarchy restart xcompose` en la terminal para que los cambios se apliquen.
