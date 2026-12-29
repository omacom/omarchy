# Atajos de teclado

Esta es la referencia de todos los atajos de teclado que configura Omarchy. No necesitas aprenderla de memoria: `Super + K` muestra todos los atajos principales en pantalla (`Super + Alt + K` para los de Tmux y `Super + Ctrl + K` para los de Herdr). Si apenas estás empezando, lee primero [ventanas y áreas de trabajo](08-navigation.md).

Super es la tecla Windows en un teclado de PC y Command en uno de Mac.

## Cómo están organizados los atajos de teclado

Cada atajo de teclado vive en un plano, definido por sus modificadores, y cada plano tiene una sola función. Eso evita que los atajos se mezclen entre sí y significa que normalmente puedes adivinar dónde vive cada cosa.

| Plano | Qué va ahí | Ejemplos |
| --- | --- | --- |
| `Super + key` | El sistema: ventanas, áreas de trabajo, diseños y menús principales | `Super + Space` menú de Omarchy, `Super + W` cerrar ventana, `Super + F` pantalla completa |
| `Super + Shift + key` | Aplicaciones | `Super + Shift + B` navegador, `Super + Shift + E` correo electrónico, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Paneles y menús del sistema | `Super + Ctrl + A` audio, `Super + Ctrl + N` red, `Super + Ctrl + C` menú de captura |
| `Super + Ctrl + Alt + key` | Acciones rápidas y avisos | `Super + Ctrl + Alt + T` mostrar la hora, `Super + Ctrl + Alt + B` batería, `Super + Ctrl + Alt + C` captura de pantalla |

Agregar `Alt` a un atajo te da una variante de lo mismo, nunca algo sin relación:

- `Super + Shift + B` abre el navegador; `Super + Shift + Alt + B` abre una ventana privada
- `Super + Shift + E` abre el correo electrónico; `Super + Shift + Alt + E` inicia uno nuevo
- `Super + F` pasa a pantalla completa; `Super + Alt + F` pasa a ancho completo
- `Super + Ctrl + C` abre el menú de captura; `Super + Ctrl + Alt + C` se salta el menú y toma una captura de pantalla

Al agregar un atajo de teclado:

1. Elige el plano según lo que hace y luego elige la tecla.
2. No muevas un atajo existente para hacer espacio. Busca una tecla libre en el plano correcto.
3. Usa `Alt` solo para una variante del atajo sin él.

Unos cuantos atajos rompen estas reglas porque son convenientes. `Shift` con una flecha o `Tab` mueve o invierte en lugar de abrir una aplicación, y `Print`, las teclas multimedia, `Alt + Tab` y `Ctrl + Alt + Del` funcionan como en cualquier otro lugar. Son excepciones, no patrones para copiar.

Si un atajo predeterminado no te conviene (por ejemplo, quieres `Super + Shift + S` para capturas de pantalla como en Windows), cámbialo en _Setup > Keyboard > Keybindings_ en el menú de Omarchy.

## Navegación

Consulta [ventanas y áreas de trabajo](08-navigation.md) para ver un recorrido por estos.

### Menús y ayuda

| Atajo | Función |
| --- | --- |
| `Super + Space` | Menú de Omarchy (aplicaciones y todo lo demás) |
| `Super + Alt + Space` | Cuadrícula de aplicaciones |
| `Super + D` | Iniciar o dejar de hablar con Omi (di "stop" para terminar) |
| `Super + Escape` | Menú del sistema (suspender, reiniciar, etc.) |
| `Super + Ctrl + L` | Bloquear computadora |
| `Super + K` | Mostrar todos los atajos de teclado |
| `Super + Alt + K` | Mostrar atajos de tmux |
| `Super + Ctrl + K` | Mostrar atajos de herdr |
| `Super + I` | Cambiar idioma de entrada (con más de una distribución o método de entrada) |
| `Super + Shift + I` | Volver al idioma de entrada anterior |

### Ventanas y foco

| Atajo | Función |
| --- | --- |
| `Super + W` or `Super + Q` | Cerrar ventana |
| `Ctrl + Alt + Del` | Cerrar todas las ventanas |
| `Super + M` | Minimizar ventana al dock |
| `Super + T` | Alternar ventana entre mosaico/flotante |
| `Super + J` | Alternar posición de la ventana (horizontal/vertical) |
| `Super + O` | Alternar la ventana emergente a sticky'n'floating |
| `Super + F` | Pantalla completa |
| `Super + Alt + F` | Ancho completo |
| `Super + Ctrl + F` | Pantalla completa dentro de la ventana |
| `Super + Arrow` | Mover el foco a la ventana en la dirección de la flecha, cruzando al monitor de ese lado en el borde de la pantalla |
| `Super + Shift + Arrow` | Intercambiar ventana con otra en la dirección de la flecha, incluida una en el monitor de ese lado |
| `Super + Left Mouse` | Arrastrar la ventana |
| `Super + Right Mouse` | Cambiar el tamaño de la ventana |
| `Alt + Tab` | Avanzar entre las ventanas del área de trabajo activa |
| `Alt + Shift + Tab` | Retroceder entre las ventanas del área de trabajo activa |

### Diseños

| Atajo | Función |
| --- | --- |
| `Super + L` | Recorrer los diseños dwindle, floating y scrolling |
| `Super + Alt + L` | Recorrer los diseños en sentido inverso |

### Áreas de trabajo

| Atajo | Función |
| --- | --- |
| `Super + 1…9/0` | Ir a un área de trabajo específica (0 es 10) en el monitor con foco |
| `Super + Tab` | Ir al siguiente área de trabajo en el monitor con foco |
| `Super + Shift + Tab` | Ir al área de trabajo anterior en el monitor con foco |
| `Super + Ctrl + Tab` | Ir al área de trabajo previa en el monitor con foco |
| `Super + Shift + 1…9/0` | Mover la ventana a un área de trabajo en el monitor con foco |
| `Super + Shift + Alt + 1…9/0` | Mover la ventana a un área de trabajo en el monitor con foco sin seguirla |
| `Super + Scroll Wheel` | Desplazarse por las áreas de trabajo en el monitor con foco |
| `Super + S` | Alternar el scratchpad completo |
| `Super + Alt + S` | Mover la ventana al scratchpad completo |
| `Super + U` | Mostrar u ocultar el área de trabajo de agentes, donde los agentes trabajan sin estorbarte |
| `Super + the key above Tab` (acento grave en distribuciones de EE. UU.) | Alternar la consola Quake |
| `Super + Shift + the key above Tab` (acento grave en distribuciones de EE. UU.) | Mover la ventana a la consola Quake |

En un panel táctil, los gestos con tres y cuatro dedos cambian de área de trabajo, mueven ventanas y abren el menú y la consola Quake; consulta [teclado, mouse y panel táctil](35-keyboard-mouse-trackpad.md) para ver los gestos.

### Monitores y zoom

| Atajo | Función |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Mover la ventana al monitor en esa dirección |
| `Super + Shift + Alt + Arrows` | Mover el área de trabajo al monitor en esa dirección |
| `Ctrl + Alt + Tab`| Avanzar el foco entre monitores |
| `Ctrl + Alt + Shift + Tab`| Retroceder el foco entre monitores |
| `Super + /` | Avanzar entre las opciones de escala del monitor |
| `Super + Alt + /` | Retroceder entre las opciones de escala del monitor |
| `Super + Ctrl + Z` | Acercar la pantalla (repite para acercar más) |
| `Super + Ctrl + Alt + Z` | Alejar la pantalla por completo |

### Cambiar el tamaño de las ventanas

| Atajo | Función |
| --- | --- |
| `Super + Minus` | Expandir la ventana a la izquierda |
| `Super + Equal` | Encoger la ventana a la izquierda |
| `Super + Shift + Minus` | Encoger la ventana hacia arriba |
| `Super + Shift + Equal` | Expandir la ventana hacia abajo |
| `Super + Alt + Minus/Equal` | El mismo cambio de tamaño en pasos más pequeños |
| `Super + Ctrl + Minus/Equal` | El mismo cambio de tamaño en pasos más grandes |
| `Super + Alt + Home` | Guardar el ancho de la ventana |
| `Super + Home` | Restaurar el ancho guardado de la ventana |

Al cambiar el tamaño se usan las dos teclas a la derecha del 0, sea lo que sea que tu teclado tenga impreso en ellas: `-` y `=` en teclados de EE. UU., `+` y `´` en danés y sueco, `+` y `\` en noruego, `ß` y `´` en alemán, `'` y `¡` en español, y `-` y `^` en japonés (JIS). `Super + K` las muestra tal como las imprime tu teclado. En JIS, `Super + ^` es `Super + Equal`, mientras que `Super + Shift + -` (que escribe `=`) es `Super + Shift + Minus`. La escala del monitor y el gestor de contraseñas usan `/`; en las distribuciones que escriben `/` solo con Shift, como la mayoría de las europeas, usan en cambio la tecla a la izquierda de Shift derecho (`-` en danés y alemán).

### Grupos de ventanas

| Atajo | Función |
| --- | --- |
| `Super + G` | Alternar la agrupación de ventanas |
| `Super + Alt + G` | Sacar la ventana de la agrupación |
| `Super + Alt + Tab` | Recorrer las ventanas de la agrupación |
| `Super + Alt + Shift + Tab` | Retroceder entre las ventanas de la agrupación |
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
| `Super + Ctrl + 1-9`           | Alternar el panel de la barra por posición    |
| `Super + Ctrl + S` | Menú para compartir (vía LocalSend) |
| `Super + Ctrl + C` | Menú de captura (captura de pantalla, grabación, selector de color) |
| `Super + Ctrl + O` | Menú de interruptores |
| `Super + Ctrl + H` | Menú de hardware |
| `Super + Ctrl + E` | Selector de emojis |
| `Super + Ctrl + .` | Transcodificar multimedia |
| `Super + Shift + Ctrl + A` | Iniciar tu agente predeterminado |
| `Power` key | Menú del sistema |
| `Super + Shift + Copilot` key | Menú de Omarchy |

## Ajustes

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Brillo máximo de la pantalla |
| `Shift + Brightness Down` | Brillo mínimo de la pantalla |
| `Alt + Brightness Up/Down` | Cambios precisos de brillo del 1% |
| `Alt + Volume Up/Down` | Cambios precisos de volumen del 1% |
| `Keyboard Brightness Up/Down` | Retroiluminación del teclado más/menos brillante |
| `Keyboard Backlight` | Recorrer los niveles de retroiluminación del teclado |
| `Ctrl + Brightness Up/Down` | Retroiluminación del teclado más/menos brillante, en teclados sin sus propias teclas |
| `Mic Mute` | Silenciar el micrófono |
| `Shift + Mute` | Cambiar la salida de audio |
| `Touchpad Toggle` | Encender o apagar el panel táctil |
| `Display` key | Recorrer el diseño del área de trabajo |
| `Alt + Play` | Siguiente pista |
| `Alt + Shift + Play` | Pista anterior |

## Abrir aplicaciones

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Terminal de Tmux |
| `Super + Ctrl + Return` | Herdr (gestor de agentes) |
| `Super + Shift + Return` or `Super + Shift + B`  | Navegador    |
| `Super + Shift + Alt + B`           | Navegador (privado/incógnito)    |
| `Super + Shift + F`           | Gestor de archivos    |
| `Super + Shift + Alt + F`           | Gestor de archivos en el cwd de la terminal    |
| `Super + Shift + M`           | Música (Spotify)    |
| `Super + Shift + Alt + M`           | Música (cliamp)    |
| `Super + Shift + /`           | Gestor de contraseñas (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Calculadora (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, una vez instalado)    |
| `Super + Shift + T`           | Actividad (btop)    |
| `Super + Shift + N`           | Editor (Plain, o el predeterminado que hayas elegido)  |
| `Super + Shift + C`           | Calendario ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | Correo electrónico ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Nuevo correo electrónico ([HEY](https://hey.com/))  |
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
| `Super + Shift + Alt + X`           | X (nueva publicación) |
| `Super + Shift + Y`           | YouTube |

Cambia o agrega atajos de teclado en _Setup > Keyboard > Keybindings_.

En la edición para China, los atajos de los servicios que no funcionan en China continental van a sus equivalentes locales: `Super + Shift + A` abre DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap y `Super + Shift + X` Weibo. Los atajos de Spotify, Signal, HEY, WhatsApp, Google Messages y Google Photos quedan sin asignar ahí.

## Portapapeles universal

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Super + A`           | Seleccionar todo en aplicaciones que admiten `Ctrl + A`    |
| `Super + C`           | Copiar    |
| `Super + X`           | Cortar (no en la terminal)    |
| `Super + V`           | Pegar    |
| `Super + Ctrl + V`           | Gestor del portapapeles    |

Estos funcionan en todas partes, incluida la terminal. Consulta [portapapeles](11-unified-clipboard-history.md).

## Captura

| Atajo              | Función                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Captura de pantalla                      |
| `Super + Ctrl + Alt + C`            | Captura de pantalla (la misma captura, para teclados sin tecla Print Screen) |
| `Super + Ctrl + C` | Menú de captura |
| `Alt + Print Screen`            | Grabación de pantalla                     |
| `Super + Shift + Ctrl + Alt + C` | Grabación de pantalla sin audio, saltándose el menú (vuelve a presionarlo para detenerla) |
| `Super + Print Screen` | Selector de color |
| `Super + Ctrl + Print Screen` | Extracción de texto al portapapeles |
| `Super + Alt + [` | Hacer más pequeña la superposición de la cámara web mientras grabas |
| `Super + Alt + ]` | Hacer más grande la superposición de la cámara web mientras grabas |
| `Alt + Shift + L` | Copiar la URL actual desde la aplicación web o el navegador |
| `Alt + Shift + D` | Descargar el video de la página actual a `~/Videos` |
| `Alt + Space` | Iniciar/detener el dictado (requiere _Setup > Defaults > Dictation_) |
| `Right Alt` | Mantén presionado para dictar (requiere _Setup > Defaults > Dictation_) |

Con las grabaciones de pantalla, el atajo primero pregunta qué audio quieres y luego empieza a grabar. Vuelve a presionarlo para detenerlo. Consulta [capturas de pantalla y grabación](14-screenshots-recording.md) para ver los detalles.

Todas las opciones de captura también están disponibles en _Trigger > Capture_ en el menú de Omarchy (`Super + Space`).

## Notificaciones

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Super + ,` | Actuar sobre la notificación más reciente: abrirla o presionar su único botón, elegir entre sus opciones o descartarla cuando no tenga ninguna  |
| `Super + Shift + ,` | Descartar todas las notificaciones |
| `Super + Ctrl + ,` | Controlar las notificaciones con el teclado  |
| `Super + Alt + ,` | Descartar la notificación más reciente  |
| `Super + Shift + Alt + ,` | Abrir el historial de notificaciones  |
| `Super + Ctrl + Alt + ,` | Alternar silenciar las notificaciones  |

## Estilo

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Elegir un tema nuevo (también `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Elegir el fondo del tema (también `Super + Ctrl + Space`) |
| `Super + Backspace` | Alternar la transparencia en una ventana |
| `Super + Ctrl + Backspace` | Alternar el aspecto cuadrado de una sola ventana |

Agrega tus propias imágenes de fondo con _Appearance > Background > Install_ en el menú de Omarchy.

Todas las opciones de estilo también están disponibles en _Appearance_ en el menú de Omarchy (`Super + Space`).

## Interruptores

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Alternar el bloqueo en inactividad |
| `Super + Ctrl + Delete` | Alternar el encendido/apagado de la pantalla de la laptop |
| `Super + Ctrl + Alt + Delete` | Alternar la duplicación de la pantalla de la laptop |
| `Super + Shift + Space` | Alternar la barra superior  |
| `Shift + Play` | Cambiar a la siguiente fuente multimedia |
| `Super + Shift + Backspace` | Alternar los huecos entre ventanas |
| `Super + Ctrl + Alt + F` | Alternar el escritorio a pantalla completa (barra superior + huecos entre ventanas) |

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
| `Super + Ctrl + Alt + W` | Alternar el clima como notificación  |

## Tmux

La mayoría de los atajos de Tmux empiezan con la tecla prefijo: presiónala, suéltala y luego presiona la siguiente tecla. El prefijo es `Ctrl + Space` (`Ctrl + B` también funciona). Puedes cambiar estos atajos en `~/.config/tmux/tmux.conf`. Consulta [terminal](25-terminal.md#tmux) para saber qué es Tmux.

### Paneles

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Prefix + v` | Dividir el panel al lado (vertical) |
| `Prefix + h` | Dividir el panel abajo (horizontal) |
| `Prefix + x` | Cerrar el panel |
| `Prefix + z` | Alternar el zoom del panel (pantalla completa) |
| `Alt + Return` | Dividir el panel abajo (sin prefijo) |
| `Alt + Shift + Return` | Dividir el panel al lado (sin prefijo) |
| `Alt + Escape` | Cerrar el panel (sin prefijo) |
| `Ctrl + Alt + Arrows` | Moverse entre paneles |
| `Ctrl + Alt + Shift + Arrows` | Cambiar el tamaño de los paneles |

### Ventanas

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nueva ventana |
| `Prefix + k` | Cerrar ventana |
| `Prefix + r` | Renombrar ventana |
| `Alt + 1-9` | Ir a una ventana específica |
| `Alt + Arrow Left/Right` | Moverse entre ventanas |
| `Alt + Shift + Arrow Left/Right` | Mover la ventana a la izquierda/derecha |

### Sesiones

| Atajo                  | Función              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nueva sesión |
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
| `Prefix + :` | Indicador de comandos |

### Funciones de diseño de Tmux

Estas funciones deben ejecutarse dentro de una sesión de Tmux. Consulta [funciones de diseño de Tmux](25-terminal.md#tmux-layout-functions) para ver cómo se ve cada una.

| Comando | Función |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Crear un diseño de desarrollo con editor, IA y terminal |
| `tdlm <ai> [<second_ai>]` | Crear un diseño de desarrollo por subdirectorio |
| `tds` | Crear un cuadrado de desarrollo con editor, observador de diff, terminal y opencode |
| `tsl <count> <command>` | Crear un diseño de enjambre con múltiples paneles |

## Terminal Ghostty

Ghostty es una de las [terminales](25-terminal.md) que puedes instalar usando _Install > Terminal_ en el menú de Omarchy.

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

## Gestor de archivos

| Atajo              | Función                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Ir a la ruta                     |
| `Space`               | Vista previa del archivo (las flechas navegan) |
| `Alt + Up`       | Subir a la carpeta superior        |

## Neovim (con lazyvim)

### Navegación

| Atajo                   | Función                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Mostrar opciones de comandos            |
| `Space Space`              | Abrir un archivo mediante búsqueda difusa      |
| `Space E`                  | Alternar la barra lateral                  |
| `Space G G`                | Mostrar los controles de git               |
| `Space S G`                | Buscar contenido del archivo             |
| `Ctrl + W W`               | Saltar entre la barra lateral y el editor |
| `Ctrl + Left/right arrow`  | Cambiar el tamaño de la barra lateral          |
| `Shift + H`                      | Ir a la pestaña de archivo de la izquierda             |
| `Shift + L`                      | Ir a la pestaña de archivo de la derecha            |
| `Space B D`                | Cerrar la pestaña de archivo                  |

### En la barra lateral

| Atajo                   | Función                        |
| ------------------------ | ------------------------------- |
| `A`                        | Agregar un nuevo archivo en el directorio superior      |
| `Shift + A`                | Agregar un nuevo subdirectorio en el directorio superior    |
| `D`                        | Eliminar el archivo/directorio resaltado     |
| `M`                        | Mover el archivo/directorio resaltado       |
| `R`                        | Renombrar el archivo/directorio resaltado     |
| `?`                        | Mostrar ayuda de todos los comandos      |

[Consulta todos los atajos de Neovim configurados por LazyVim](https://www.lazyvim.org/keymaps).

## Emojis rápidos

Puedes usar `Super + Ctrl + E` para mostrar un selector de emojis completo que escribe tu elección directamente en la aplicación que estás usando, o puedes usar estas opciones de acceso rápido. Presiona `Shift + CapsLock`, suéltalo y luego escribe las dos teclas siguientes.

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
| `Shift + CapsLock M X` | 🎉 | celebrar |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | brindis      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | saludo |
| `Shift + CapsLock M A` |💪 | brazo |
| `Shift + CapsLock M B` |🤯 | explotando |

## Completados rápidos

| Atajo       | Completado       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (raya)   |
| `Shift + CapsLock Space N` | Tu nombre (como lo ingresaste durante la configuración)  |
| `Shift + CapsLock Space E` | Tu correo electrónico (como lo ingresaste durante la configuración)  |

Puedes agregar más por tu cuenta editando `~/.XCompose` y luego ejecutando `omarchy restart xcompose` en la terminal para que se apliquen los cambios.
