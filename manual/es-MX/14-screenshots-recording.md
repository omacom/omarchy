# Capturas de pantalla y grabación

Todo lo que puedes capturar de la pantalla depende de la tecla `Print Screen`. La tecla por sí sola toma una foto, y los modificadores toman una grabación, un color o el texto dentro de una región. Si tu teclado no tiene una tecla `Print Screen`, `Super + Ctrl + Alt + C` toma la misma captura de pantalla, y `Super + Ctrl + C` abre todo el conjunto como un menú.

| Atajo de teclado | Función |
| ------ | -------- |
| `Print Screen` | Captura de pantalla |
| `Super + Ctrl + Alt + C` | Captura de pantalla |
| `Alt + Print Screen` | Grabación de pantalla (o detener la que está en curso) |
| `Super + Shift + Ctrl + Alt + C` | Grabación de pantalla sin audio, sin pasar por el menú (presiona de nuevo para detener) |
| `Super + Print Screen` | Selector de color |
| `Super + Ctrl + Print Screen` | Extraer texto de una región |
| `Super + Ctrl + C` | Menú de captura |
| `Super + Ctrl + .` | Transcodificar una foto o un video |

## Capturas de pantalla

Presiona `Print Screen` (o `Super + Ctrl + Alt + C`) y Omasnap, la herramienta de capturas de pantalla de Omarchy, captura el monitor enfocado antes de que aparezca su superposición, para que nada se mueva debajo de ti mientras apuntas. Arrastra una región libre, haz clic en una ventana para capturarla o haz clic en un espacio vacío para capturar todo el monitor. Presiona `S` antes de dibujar para capturar una región con desplazamiento. ¿Cambiaste de opinión? Presiona la misma tecla de nuevo para cerrar Omasnap.

Después de seleccionar un área, Omasnap guarda la captura, la copia al portapapeles y muestra una notificación con su miniatura, como lo hace una grabación de pantalla guardada. Elige Abrir para ver la captura guardada en tu visor de imágenes, o Editar para anotarla.

El editor de anotaciones puede dibujar flechas, líneas, formas, resaltados, marcadores numerados, texto y tachaduras seguras. También puede recortar o quitar parte de la imagen, extraer su texto y agregar un fondo. En el editor, presiona `Return` para copiar y guardar el PNG terminado, `Ctrl + C` para copiarlo sin guardarlo, o `Ctrl + S` para guardarlo sin copiarlo.

Las capturas de pantalla guardadas llegan a `~/Pictures/Screenshots` de forma predeterminada, con un nombre como `screenshot-2026-08-13_14-22-05-firefox.png`. Define la variable de entorno `OMASNAP_SCREENSHOT_DIR` para usar otro directorio. Consulta [las preguntas frecuentes](51-faq.md) para saber dónde poner las variables de entorno. Omasnap crea el directorio cuando guarda la primera captura. Define `[output] autosave = false` en `~/.config/omasnap/omasnap.conf` para desactivar el guardado automático; entonces las capturas solo se copian y se muestran en una vista previa durante 7 segundos que puedes mantener en pantalla con su botón de fijar o con `Ctrl + P`.

Desde la terminal, `omarchy screenshot` abre la misma superposición, y puedes elegir su modo inicial: `omarchy capture screenshot region`, `windows`, `fullscreen` o `scroll`. Un segundo argumento de `copy` o `save` envía la captura directo a ese destino. Para editar antes de la salida, usa `omarchy screenshot --editor=overlay` para un editor de pantalla completa o `omarchy screenshot --editor=window` para una ventana separada.

### Controlar el selector con el teclado

Mientras la selección está activa, no tienes que usar el mouse para nada:

| Tecla | Función |
| --- | -------- |
| `S` | Activar o desactivar el modo de región con desplazamiento |
| `Super + Arrow keys` | Moverse entre ventanas en el modo Ventana |
| `Return` | Capturar la ventana resaltada |
| `Ctrl + A` | Capturar el monitor enfocado completo |
| `R` | Restaurar la última región dibujada en esta sesión |
| `Esc` | Cerrar Omasnap |

Estas combinaciones solo existen mientras Omasnap está abierto, así que no pueden chocar con nada de tu propia configuración.

## Grabación de pantalla

`Alt + Print Screen` abre _Trigger > Captura > Grabación de pantalla_, que pregunta qué quieres en la pista de audio: sin audio, audio del escritorio, escritorio más micrófono, o escritorio más micrófono más cámara web. Esta última opción solo aparece si de verdad tienes una cámara conectada. Elige una y el selector de grabación de Omarchy te permite arrastrar una región o hacer clic en una ventana o monitor. Para saltarte el menú y grabar sin audio de inmediato, presiona `Super + Shift + Ctrl + Alt + C`.

El resultado es un MP4 en `~/Videos`, con un nombre como `screenrecording-2026-08-13_14-22-05.mp4`. Define `OMARCHY_SCREENRECORD_DIR` para cambiar eso, pero ten en cuenta que, a diferencia del directorio de capturas de pantalla, este ya tiene que existir, o la grabación se negará a iniciar.

La grabación funciona con gpu-screen-recorder, que codifica en la GPU a 60fps y recurre a la CPU si no le queda de otra. Todo lo que sea más grande que 4K se graba en 4K, para que el archivo se reproduzca en todas partes. En las GPU que no admite, como las de Apple Silicon, Omarchy graba con wf-recorder en su lugar.

Mientras grabas, aparece un pequeño indicador en la barra superior. Haz clic en él para detener. También puedes detener con `Alt + Print Screen` de nuevo, o con la entrada _Detener grabación de pantalla_ en _Trigger > Captura > Grabación de pantalla_, que solo aparece mientras algo se está grabando de verdad.

Al detener se hace un poco de limpieza antes de entregarte el archivo: se recorta el primer fotograma y, si hay audio, su volumen se nivela (a -14 LUFS) y el chasquido del mero inicio se silencia. Luego aparece una notificación con una miniatura de la grabación. Elige _Abrir_ para reproducir el archivo en Omaview, o _Recortar_ para ajustarlo en Omacut.

### La superposición de la cámara web

Cuando grabas con una cámara web, la cámara aparece como una ventana vertical fijada y recortada en la esquina inferior derecha de lo que estés grabando. Si está encima de algo que necesitas, cambia su tamaño sobre la marcha:

| Atajo de teclado | Función |
| ------ | -------- |
| `Super + Alt + [` | Hacer más pequeña la superposición de la cámara web |
| `Super + Alt + ]` | Hacer más grande la superposición de la cámara web |

Hay tres tamaños (pequeño, mediano y grande) y los atajos de teclado avanzan entre ellos. El mediano es el predeterminado. Son proporcionales a la grabación, así que la cámara ocupa la misma parte del fotograma ya sea que grabes un monitor de 1080p o uno de 6K. Y si grabaste una región en lugar de una pantalla completa, la superposición se ancla a la esquina de esa región en lugar de a la del monitor, para que se quede dentro de la toma.

También puedes llamarla directamente con `omarchy capture webcam resize small`, o `reset` para volver al tamaño mediano.

## Compartir tu pantalla en una llamada

Cuando presionas el botón de compartir en una videollamada, ya sea en Google Meet, Zoom, Teams o Slack en el navegador o como aplicación web, Omarchy abre su propio selector y pregunta qué debería ver el otro lado. Sigue tu tema y muestra una vista previa de cada opción.

1. Empieza a compartir desde la llamada, igual que lo harías en cualquier otro sistema.
2. Elige qué compartir: una de tus pantallas (esa es la pestaña en la que se abre el selector), una sola ventana o una región que arrastras.
3. Haz clic en la vista previa. Un solo clic es suficiente.

Deja de compartir desde la propia llamada.

El mismo selector aparece para cualquier otra aplicación que pida capturar tu pantalla.

## Texto, códigos QR y colores

`Super + Ctrl + Print Screen` selecciona una región y pone el texto que contiene en el portapapeles. Eso está cubierto en [extracción de texto](15-text-extraction-dictation.md#text-extraction).

_Trigger > Captura > Código QR_ hace el mismo truco para los códigos QR. Selecciona la región con el código y el valor decodificado va al portapapeles. Solo busca códigos QR, no otros códigos de barras.

El valor decodificado va al portapapeles y a ningún otro lado. No se imprime, no está en la notificación y no se queda en el [historial del portapapeles](11-unified-clipboard-history.md#clipboard-history). Los códigos QR suelen llevar secretos, como el código de configuración de la autenticación de dos factores, y no quieres eso en un registro. Pegar sigue funcionando sin problema.

`Super + Print Screen` (o _Trigger > Captura > Color_) convierte el cursor en un cuentagotas. Haz clic en cualquier cosa en pantalla y el color llega al portapapeles. Presiona el atajo de teclado de nuevo para salir sin elegir.

## Transcodificar antes de compartir

Una grabación de pantalla en 4K o un HEIC en bruto de tu teléfono a menudo es demasiado grande para enviarla así nada más. `Super + Ctrl + .` (o _Trigger > Transcodificar_) arregla eso. Te ofrece un selector de archivos con búsqueda difusa sobre `~/Pictures` y `~/Videos`, y luego pide un formato y un tamaño.

Las fotos van a jpg o png en calidad alta, media o baja, que limitan el ancho a 3160, 2160 y 1080 píxeles. Los videos van a mp4 o a un gif animado en 4k, 1080p o 720p. El archivo convertido se escribe junto al original con la resolución en el nombre (`demo-1080p.mp4`), y la ruta se copia al portapapeles como un URI de archivo, para que puedas pegarlo directamente en una aplicación que acepte archivos soltados.

También funciona desde la terminal, si ya sabes lo que quieres: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. También está `omarchy transcode ascii`, que convierte una imagen en arte ASCII. Ese sirve sobre todo para [la identidad de marca](42-branding.md).

## Enviarlo a algún lugar

Una vez que tienes el archivo, `Super + Ctrl + S` abre el menú Compartir y lo envía a otro dispositivo en tu red mediante LocalSend. Consulta [LocalSend](20-guis.md#localsend) para eso.
