# Extracción de texto y dictado

Dos maneras de obtener texto sin escribirlo: extraerlo de cualquier cosa que aparezca en pantalla o dictarlo.

### Extracción de texto

Presiona `Super + Ctrl + Print Screen` para seleccionar una región de la pantalla y extraer su texto. Tesseract, un motor de OCR (reconocimiento de texto) de código abierto, convertirá rápidamente esa selección en texto y lo colocará en el portapapeles. Después solo tienes que presionar `Super + V` para pegarlo. También está en _Trigger > Capture_ del menú de Omarchy, junto con el resto de las [herramientas de captura](14-screenshots-recording.md).

Esto es muy útil para obtener direcciones de los pies de las imágenes o números de teléfono incrustados en los titulares de sitios web.

![Una notificación que confirma que el texto de la selección se copió al portapapeles](images/text-extraction.webp)

### Dictado

Mantén presionado `Right Alt` y habla, y el texto dictado aparecerá en el campo de entrada activo cuando sueltes la tecla. O presiona `Alt + Space` para empezar a dictar y otra vez para detenerte.

Hay cuatro backends de dictado compatibles (los programas que realizan la transcripción), y las mismas teclas rápidas funcionan con todos. Elige uno en _Setup > Defaults > Dictation_ del menú de Omarchy. Al seleccionar un backend, este se instala si es necesario y queda como predeterminado para el dictado.

| Backend | Cómo funciona | Configuración |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | El predeterminado en instalaciones nuevas en todos los demás idiomas, con procesamiento en la nube y sin descargas de modelos para uso sin conexión | Su propia ventana de configuración, donde eliges el procesamiento en la nube o local. Se mantiene actualizado mediante `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | El predeterminado en instalaciones nuevas en árabe, chino, neerlandés, inglés, francés, alemán, griego, italiano, japonés, coreano, polaco, portugués, español y vietnamita, y detecta por sí mismo cuál de ellos estás hablando. Funciona por completo en tu computadora, sin cuenta ni servicio en segundo plano. Una descarga de 430MB, más unos 440MB adicionales en Intel Panther Lake, donde se ejecuta en la NPU. También elimina los «um» y los falsos inicios | Nada que configurar. Mientras escucha, la música y los videos se pausan, aparece un ícono de micrófono en la barra superior y un resplandor sigue tu voz a lo largo de la parte inferior de la ventana |
| [Voxtype](https://voxtype.io/) | Funciona en tu computadora. Carga un modelo básico de inglés que ocupa 150MB | Cambia el modelo con `voxtype setup model` y otros ajustes en `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funciona en tu computadora. Descarga su modelo de voz durante la configuración y se ejecuta como el servicio de usuario `hex.service` | Abre su ventana desde el ícono de la bandeja del sistema en la barra superior o ejecutando `hex` para cambiar el modelo y otros ajustes |

Ejecuta `omarchy default dictation` para ver cuál está seleccionado.

Algunas cosas que debes saber sobre las teclas:

- `Right Alt` también inicia el dictado cuando se usa junto con otro modificador, así que usa `Left Alt` para las teclas rápidas que necesiten Alt.
- En las distribuciones de teclado donde `Right Alt` es AltGr, incluso cuando cambias a una distribución así, mantenlo presionado por sí solo un momento para dictar. AltGr presionado junto con otra tecla sigue escribiendo su carácter.
- Al seleccionar Superwhisper, se desactiva su propia tecla rápida de mantener presionado y su propio interruptor se establece en `Ctrl + Alt + Space`, para mantenerlo separado de las teclas de grabación de Omarchy. Superwhisper requiere al menos una tecla rápida de grabación propia, y su tecla rápida de cancelación sigue disponible. No se necesita ninguna configuración de Superwhisper en `~/.config/hypr/`.
- Si configuraste el dictado antes de que `Alt + Space` se convirtiera en la opción predeterminada, es posible que todavía tengas `F9` para pulsar para hablar o `Super + Ctrl + X` para activar o desactivar el dictado. El panel de agentes también usa `Super + Ctrl + X`. Para liberar esas teclas para las apps y el panel, elimina cualquier asignación heredada de dictado en _Setup > Keyboard > Keybindings_.

Para tus propias teclas rápidas y scripts, usa `omarchy dictation start`, `omarchy dictation stop` y `omarchy dictation toggle`. El backend seleccionado se encarga de la grabación y la transcripción.

### Agregar otro backend

Se pueden integrar backends adicionales sin modificar Omarchy:

- Proporciona un ejecutable llamado `omarchy-dictation-<backend>` en `PATH` que acepte `start`, `stop` y `toggle` y responda con rapidez, con un estado distinto de cero en caso de error. `stop` debe completarse correctamente cuando el proveedor esté inactivo o no disponible.
- Proporciona `omarchy-install-dictation-<backend>` para la configuración; `omarchy default dictation <backend>` lo ejecuta. Este configura el proveedor y llama a `omarchy-dictation-use <backend>` después de una configuración correcta, lo que detiene el backend anterior y guarda la selección.
- Los nombres de los backends usan letras minúsculas, dígitos y guiones.
- Agrega una entrada al menú Defaults mediante una extensión del menú de Omarchy para llamar a ese selector.
- La integración opcional con el escritorio puede residir en `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
