# Extracción de texto y dictado

Dos maneras de obtener texto sin escribirlo: sacarlo de cualquier cosa en pantalla o hablarlo.

### Extracción de texto

Presiona `Super + Ctrl + Print Screen` para seleccionar una región en la pantalla para extraer texto. Tesseract, un motor de OCR (reconocimiento de texto) de código abierto, convertirá rápidamente esa selección en texto y lo pondrá en el portapapeles. Luego solo presiona `Super + V` para pegar. También está en _Trigger > Capture_ en el menú de Omarchy, con el resto de las [herramientas de captura](14-screenshots-recording.md).

Esto es muy útil para copiar direcciones de pies de imagen o números de teléfono incrustados en titulares de sitios web.

![Una notificación que confirma que el texto de la selección se copió al portapapeles](images/text-extraction.webp)

### Dictado

Mantén presionado `Right Alt` y habla, y el texto dictado aparece en el área de entrada activa. O presiona `Alt + Space` para empezar a dictar y otra vez para detenerlo.

Se admiten dos motores de dictado (los programas que hacen la transcripción) y las mismas teclas de acceso rápido funcionan con ambos. Elige uno en _Setup > Dictation > Engine_ en el menú de Omarchy. Al seleccionar un motor, se instala si hace falta y queda como predeterminado para el dictado.

| Motor | Cómo funciona | Configuración |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | El predeterminado en instalaciones nuevas en todos los demás idiomas, donde presionar `Alt + Space` por primera vez lo instala (una descarga de 65MB). Usa procesamiento en la nube sin descargas de modelos sin conexión | Su propia ventana de configuración, donde eliges procesamiento en la nube o local. Se mantiene actualizado con `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | El predeterminado en instalaciones nuevas en árabe, chino, neerlandés, inglés, francés, alemán, griego, italiano, japonés, coreano, polaco, portugués, español y vietnamita, y detecta por sí solo cuál de ellos hablas. Funciona por completo en tu computadora, sin cuenta ni servicio en segundo plano. Una descarga de 430MB, más unos 440MB en Intel Panther Lake, donde se ejecuta en la NPU. También quita los "eh" y los falsos inicios | Nada que configurar. Escribe todo de una vez cuando te detienes, o mientras hablas con _Setup > Dictation > Live_. Los nombres en la ventana en la que dictas salen bien, porque lee la ventana mientras hablas, sin guardar ni enviar nada. Enumera otros nombres y términos que capta mal en _Setup > Dictation > Words_, uno por línea. Mientras escucha, la música y los videos se pausan, aparece un icono de micrófono en la barra superior y un resplandor sigue tu voz a lo largo de la parte inferior de la ventana |

Ejecuta `omarchy default dictation` para ver cuál está seleccionado.

Algunas cosas que debes saber sobre las teclas:

- `Right Alt` también inicia el dictado cuando se usa junto con otro modificador, así que usa `Left Alt` para los atajos que necesitan Alt.
- En distribuciones de teclado donde `Right Alt` es AltGr, incluso cuando esa distribución es una a la que cambias, mantenlo presionado solo por un momento para dictar. AltGr presionado junto con otra tecla sigue escribiendo su carácter.
- Al seleccionar Superwhisper se desactiva su propia tecla de mantener presionado y su propia alternancia se establece en `Ctrl + Alt + Space`, para mantenerla separada de las teclas de grabación de Omarchy. Superwhisper requiere al menos una tecla de grabación propia, y su tecla de cancelación sigue disponible. No se necesita ninguna configuración de Superwhisper en `~/.config/hypr/`.
- Si configuraste el dictado antes de que `Alt + Space` se volviera el predeterminado, es posible que todavía tengas `F9` para presionar para hablar o `Super + Ctrl + X` para activar o desactivar el dictado. El panel de agentes también usa `Super + Ctrl + X`. Para liberar esas teclas para las aplicaciones y el panel, elimina cualquier asignación heredada de dictado en _Setup > Keyboard > Keybindings_.

Para tus propios atajos y scripts, usa `omarchy dictation start`, `omarchy dictation stop` y `omarchy dictation toggle`. El motor seleccionado se encarga de la grabación y la transcripción.

### Agregar otro motor

Los motores adicionales pueden integrarse sin cambiar Omarchy:

- Proporciona un ejecutable llamado `omarchy-dictation-<backend>` en el `PATH` que acepte `start`, `stop` y `toggle` y regrese de inmediato, con un estado distinto de cero en caso de error. `stop` debe tener éxito cuando el proveedor está inactivo o no disponible.
- Proporciona `omarchy-install-dictation-<backend>` para la configuración; `omarchy default dictation <backend>` lo ejecuta. Configura el proveedor y llama a `omarchy-dictation-use <backend>` después de una configuración exitosa, lo que detiene el motor anterior y guarda la selección.
- Los nombres de los motores usan letras minúsculas, dígitos y guiones.
- Agrega una entrada de menú en `setup.dictation.engine` mediante una extensión del menú de Omarchy para llamar a ese selector.
- La integración opcional con el escritorio puede estar en `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
