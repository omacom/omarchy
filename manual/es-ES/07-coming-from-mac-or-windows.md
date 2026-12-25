# Si vienes de Mac o Windows

Si llevas años en macOS o Windows, tus dedos saben cien cosas que tu cerebro ya olvidó que aprendió. Este capítulo es la capa de traducción: a dónde van esos instintos en Omarchy. Las funciones en sí se tratan a fondo en otras partes. Esto es solo el mapa.

### Super es el centro de todo

Toda la memoria muscular que construiste alrededor de Cmd o de la tecla de Windows se transfiere a una sola tecla: Super. Es la tecla de Windows en un teclado de PC, y es el ancla de casi todos los atajos de teclado en Omarchy.

Tu reflejo de Spotlight, Raycast o el menú Inicio se convierte en `Super + Space`. Eso abre el menú de Omarchy, que lanza aplicaciones, cambia ajustes, instala software, captura la pantalla y prácticamente todo lo demás. Empieza a escribir para filtrar. `Super + Alt + Space` muestra todas las aplicaciones en una sola cuadrícula, como hace Launchpad. Consulta [ventanas y espacios de trabajo](08-navigation.md).

### Sin iconos en el escritorio, y el dock no estorba

No hay iconos que acomodar en el escritorio. Sí hay un dock, pero se oculta cuando un espacio de trabajo tiene una ventana, hasta que llevas el puntero a su borde de la pantalla (el inferior, a menos que lo muevas). Consulta [el dock](08-navigation.md#the-dock).

Las aplicaciones arrancan desde un atajo o desde el menú: `Super + Return` para la terminal, `Super + Shift + Return` para el navegador, y `Super + K` para una lista de todo lo que está asignado.

La única pieza persistente de la UI es [la barra superior](09-the-top-bar.md), que cubre lo que antes hacían por ti la barra de menús, la bandeja del sistema y el Centro de notificaciones. Casi todos los widgets de esa barra hacen algo con clic izquierdo, derecho y central.

### Las ventanas se colocan solas

El mayor cambio de mentalidad: no arrastras ventanas ni las ajustas a mitades de la pantalla. Abres una ventana y ocupa toda la pantalla. Abres una segunda y se dividen la pantalla. Nunca tienes que sacar una ventana de debajo de otra, porque las ventanas no se solapan.

Cuando de verdad necesitas una ventana flotante, `Super + T` saca la ventana activa del mosaico (y la devuelve). Pero primero dale una oportunidad real al mosaico. Es el corazón de todo esto. [Ventanas y espacios de trabajo](08-navigation.md) te guía paso a paso.

Los espacios de trabajo te resultarán familiares: son los Spaces de macOS o los escritorios virtuales de Windows, excepto que estos sí los vas a usar, porque `Super + 1/2/3/4` salta directo a uno y `Super + Shift + 1/2/3/4` envía ahí la ventana activa. Sin retraso de animación, solo saltos instantáneos. Esto significa que, si antes estabas acostumbrado a eso, quizá ni siquiera necesites varios monitores.

### Copiar y pegar simplemente funciona

En Mac tenías Cmd + C en todas partes. En Windows tenías Ctrl + C en todas partes, excepto en la terminal, donde mata tu programa. Omarchy te da `Super + C`, `Super + X` y `Super + V`, y funcionan en todas partes, incluida la terminal. No tienes que aprender un reflejo distinto para la shell.

Gente de Windows: su historial del portapapeles con Win + V vive en `Super + Ctrl + V`, y guarda imágenes además de texto. Consulta [portapapeles](11-unified-clipboard-history.md).

### La tabla de traducción

| Lo que buscas | En Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / menú Inicio | `Super + Space`, el menú de Omarchy |
| AirDrop | LocalSend, mediante `Super + Ctrl + S`. Consulta [aplicaciones de escritorio](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` o `Print Screen`. Consulta [capturas de pantalla y grabación](14-screenshots-recording.md) |
| Compartir pantalla en una llamada | Inícialo desde la llamada y luego elige una pantalla, ventana o región. Consulta [compartir tu pantalla en una llamada](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Impresoras y escáneres | _Print Settings_ en la cuadrícula de aplicaciones (`Super + Alt + Space`). Consulta [¿cómo añado una impresora?](51-faq.md#how-do-i-add-a-printer) |
| Centro de notificaciones | Historial de notificaciones en `Super + Shift + Alt + ,` |
| Time Machine (para el sistema) | [instantáneas del sistema](48-system-snapshots.md) automáticas en cada actualización |
| App Store / descargar un instalador | _Instalar_ en el menú, o `omarchy pkg add`. Consulta [otros paquetes](17-other-packages.md) |
| Configuración del sistema / Panel de control | _Configurar_ en el menú, que edita archivos de configuración sin formato. Consulta [dotfiles](44-dotfiles.md) |
| Finder / Explorador de archivos | Files, en `Super + Shift + F`. Consulta [aplicaciones de escritorio](20-guis.md#files) |
| Safari / Edge | Google Chrome en `Super + Shift + Return`; elige otro en _Configurar > Predeterminados > Navegador_. Consulta [navegadores](18-browsers.md) |
| Vista Previa / Fotos | Omaview para imágenes, vídeo y música, Document Viewer para PDFs. Consulta [aplicaciones de escritorio](20-guis.md#omaview) |
| TextEdit / Bloc de notas | Plain, en `Super + Shift + N`; elige otro en _Configurar > Predeterminados > Editor_ |

### Algunas cosas sí son diferentes de verdad

Muchos ajustes viven en archivos de texto que editas, no en paneles por los que haces clic. Suena primitivo hasta que te das cuenta de que significa que cada ajuste se puede ver, copiar a tu siguiente máquina y poner bajo control de versiones. El menú _Configurar_ te lleva directo al archivo correcto y reinicia lo que haya que reiniciar cuando terminas.

Las actualizaciones llegan con un solo comando, _Actualizar > Omarchy_, que actualiza Omarchy mismo y todos los paquetes del sistema, y antes crea una instantánea. Nada de actualizadores por aplicación molestándote al azar. Consulta [actualizaciones](47-updates.md).

El software viene de un gestor de paquetes, no de instaladores descargados. Consulta [otros paquetes](17-other-packages.md).

Y cuando cierras una ventana, la aplicación realmente se cierra. No hay ese limbo de macOS donde el programa sigue corriendo sin ventanas. `Super + W` (o `Super + Q`, si esa es la memoria de tus dedos con la que llegaste) significa que desapareció.

### En hardware Mac

Omarchy funciona bien en Mac con Intel, y en Mac con M1, M2 y M3 con Omarchy para Apple Silicon. Consulta [compatibilidad con Mac](05-mac-support.md). Y el teclado te trata bien: Omarchy no remapea nada, y Linux interpreta la tecla Command como Super, así que Super queda justo donde siempre estuvo Cmd. Tu pulgar ni siquiera notará el cambio.

### Dale dos semanas

Los instintos se transfieren más rápido de lo que crees. Hojea una vez el capítulo de [atajos de teclado](10-hotkeys.md), y cada vez que te quedes en blanco con una combinación, pulsa `Super + K`. Te las muestra todas. Ese es el único atajo que realmente tienes que memorizar.
