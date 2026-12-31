# Extracción de texto y dictado

Dos formas de obtener texto sin escribirlo: sacarlo de cualquier cosa que esté en pantalla, o decirlo en voz alta.

### Extracción de texto

Presiona `Super + Ctrl + Print Screen` para seleccionar una región de la pantalla para extraer texto. Tesseract, un motor de OCR (reconocimiento de texto) de código abierto, convertirá rápidamente esa selección en texto y la pondrá en el portapapeles. Luego solo tienes que presionar `Super + V` para pegar. También está en _Trigger > Capture_ en el menú de Omarchy, junto con el resto de las [herramientas de captura](14-screenshots-recording.md).

Es muy útil para copiar direcciones de los pies de imágenes o números de teléfono incrustados en titulares de sitios web.

![Una notificación que confirma que el texto de la selección se copió al portapapeles](images/text-extraction.webp)

### Dictado

Mantén presionado `Right Alt` y habla, y el texto dictado aparecerá en el área de entrada activa. O presiona `Alt + Space` para empezar a dictar y otra vez para detenerte.

Se admiten tres backends de dictado (los programas que se encargan de transcribir), y los mismos atajos de teclado funcionan con todos. Elige uno en _Setup > Dictation > Engine_ en el menú de Omarchy. Al seleccionar un backend, se instala si hace falta y queda como predeterminado para el dictado.

| Backend | Cómo funciona | Configuración |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Es el predeterminado en instalaciones nuevas en todos los demás idiomas, donde presionar `Alt + Space` por primera vez lo instala (una descarga de 65MB). Usa procesamiento en la nube sin descargas de modelos para uso sin conexión | Su propia ventana de configuración, donde eliges procesamiento en la nube o local. Se mantiene actualizado con `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Es el predeterminado en instalaciones nuevas en árabe, chino, neerlandés, inglés, francés, alemán, griego, italiano, japonés, coreano, polaco, portugués, español y vietnamita, y detecta por sí mismo cuál de ellos estás hablando. Funciona por completo en tu equipo, sin cuenta ni servicio en segundo plano. Una descarga de 430MB, más unos 440MB en Intel Panther Lake, donde se ejecuta en la NPU. También quita los «um» y los arranques en falso | Nada que configurar. Escribe todo de golpe cuando te detienes, o mientras hablas con _Setup > Dictation > Live_. Los nombres que aparecen en la ventana en la que dictas salen bien, porque lee la ventana mientras hablas, sin guardar ni enviar nada. Agrega otros nombres y términos que reconoce mal en _Setup > Dictation > Words_, uno por línea. Mientras escucha, la música y los videos se pausan, aparece un ícono de micrófono en la barra superior y un resplandor sigue tu voz a lo largo de la parte inferior de la ventana |
| [Hex](https://anoma.ly/hex/) | Funciona en tu equipo. Descarga su modelo de voz durante la configuración y se ejecuta como el servicio de usuario `hex.service` | Abre su ventana desde el ícono de la bandeja en la barra superior o ejecutando `hex` para cambiar el modelo y otros ajustes |

Ejecuta `omarchy default dictation` para ver cuál está seleccionado.

Algunas cosas que debes saber sobre las teclas:

- `Right Alt` también inicia el dictado cuando se usa junto con otro modificador, así que usa `Left Alt` para los atajos que necesitan Alt.
- En las distribuciones de teclado donde `Right Alt` es AltGr, incluso cuando esa distribución es una a la que cambias, mantenlo presionado solo por un momento para dictar. AltGr presionado junto con otra tecla sigue escribiendo su carácter.
- Al seleccionar Superwhisper, se desactiva su propio atajo para mantener presionado y su propio atajo de activación se establece en `Ctrl + Alt + Space`, para mantenerlo separado de las teclas de grabación de Omarchy. Superwhisper requiere al menos un atajo de grabación propio, y su atajo de cancelación sigue disponible. No se necesita ninguna configuración de Superwhisper en `~/.config/hypr/`.
- Si configuraste el dictado antes de que `Alt + Space` se volviera el predeterminado, es posible que todavía tengas `F9` para pulsar para hablar o `Super + Ctrl + X` para activar y desactivar el dictado. El panel de agentes también usa `Super + Ctrl + X`. Para liberar esas teclas para las apps y el panel, elimina cualquier asignación de dictado heredada en _Setup > Keyboard > Keybindings_.

Para tus propios atajos y scripts, usa `omarchy dictation start`, `omarchy dictation stop` y `omarchy dictation toggle`. El backend seleccionado se encarga de la grabación y la transcripción.

### Agregar otro backend

Se pueden integrar backends adicionales sin modificar Omarchy:

- Proporciona un ejecutable llamado `omarchy-dictation-<backend>` en `PATH` que acepte `start`, `stop` y `toggle` y responda de inmediato, con un estado distinto de cero en caso de error. `stop` debe ejecutarse correctamente cuando el proveedor está inactivo o no está disponible.
- Proporciona `omarchy-install-dictation-<backend>` para la configuración; `omarchy default dictation <backend>` lo ejecuta. Configura el proveedor y llama a `omarchy-dictation-use <backend>` después de una configuración exitosa, lo que detiene el backend anterior y guarda la selección.
- Los nombres de los backends usan letras minúsculas, dígitos y guiones.
- Agrega una entrada de menú en `setup.dictation.engine` mediante una extensión del menú de Omarchy para llamar a ese selector.
- La integración opcional con el escritorio puede estar en `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
