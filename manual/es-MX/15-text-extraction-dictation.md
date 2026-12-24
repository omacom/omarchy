# Extracción de texto y dictado

Dos maneras de obtener texto sin escribirlo: extraerlo de cualquier cosa en pantalla, o decirlo en voz alta.

### Extracción de texto

Presiona `Super + Ctrl + Print Screen` para seleccionar una región en la pantalla para la extracción de texto. Tesseract, un motor de OCR (reconocimiento de texto) de código abierto, convertirá rápidamente esa selección en texto y lo colocará en el portapapeles. Luego solo presionas `Super + V` para pegar. También está en _Trigger > Capture_ en el menú de Omarchy, junto con el resto de las [herramientas de captura](14-screenshots-recording.md).

Esto es muy útil para extraer domicilios de pies de página en imágenes o números de teléfono incrustados en encabezados de sitios web.

![Una notificación que confirma que el texto de la selección se copió al portapapeles](images/text-extraction.webp)

### Dictado

Mantén presionada `Right Alt` y habla, y el texto dictado aparece en el área de entrada enfocada cuando sueltas la tecla. O presiona `Alt + Space` para empezar a dictar y de nuevo para detenerte.

Se admiten tres backends de dictado (los programas que hacen la transcripción), y las mismas teclas de acceso rápido funcionan con todos. Elige uno en _Setup > Defaults > Dictation_ en el menú de Omarchy. Al seleccionar un backend, se instala si es necesario y se establece como el predeterminado para el dictado.

| Backend | Cómo funciona | Configuración |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | El predeterminado en instalaciones nuevas, usa procesamiento en la nube sin descargas de modelos sin conexión | Su propia ventana de configuración, donde eliges procesamiento en la nube o local. Se mantiene actualizado con `omarchy update` |
| [Voxtype](https://voxtype.io/) | Se ejecuta en tu computadora. Carga un modelo básico en inglés que ocupa 150MB | Cambia el modelo con `voxtype setup model`, y otros ajustes en `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Se ejecuta en tu computadora. Descarga su modelo de voz durante la configuración y se ejecuta como el servicio de usuario `hex.service` | Abre su ventana desde el ícono de la bandeja en la barra superior o ejecutando `hex` para cambiar el modelo y otros ajustes |

Ejecuta `omarchy default dictation` para ver cuál está seleccionado.

Algunas cosas que debes saber sobre las teclas:

- `Right Alt` también inicia el dictado cuando se usa junto con otro modificador, así que usa `Left Alt` para las teclas de acceso rápido que necesiten Alt.
- En distribuciones de teclado donde `Right Alt` es AltGr, incluso cuando esa distribución es una a la que cambias, mantenla presionada sola por un momento para dictar. AltGr presionada junto con otra tecla sigue escribiendo su carácter.
- Al seleccionar Superwhisper, se desactiva su propia tecla de acceso rápido de mantener presionado y su alternancia se establece en `Ctrl + Alt + Space`, lo que la mantiene separada de las teclas de grabación de Omarchy. Superwhisper requiere al menos una tecla de acceso rápido de grabación propia, y su tecla de cancelación sigue disponible. No se necesita ninguna configuración de Superwhisper en `~/.config/hypr/`.
- Si configuraste el dictado antes de que `Alt + Space` se convirtiera en el predeterminado, es posible que todavía tengas `F9` para pulsar para hablar o `Super + Ctrl + X` para alternar el dictado. El panel de agentes también usa `Super + Ctrl + X`. Para liberar esas teclas para las aplicaciones y el panel, elimina cualquier asignación heredada de dictado en _Setup > Keyboard > Keybindings_.

Para tus propias teclas de acceso rápido y scripts, usa `omarchy dictation start`, `omarchy dictation stop` y `omarchy dictation toggle`. El backend seleccionado se encarga de la grabación y la transcripción.

### Agregar otro backend

Los backends adicionales pueden integrarse sin modificar Omarchy:

- Proporciona un ejecutable llamado `omarchy-dictation-<backend>` en `PATH` que acepte `start`, `stop` y `toggle` y regrese de inmediato, con un estado distinto de cero en caso de error. `stop` debe tener éxito cuando el proveedor esté inactivo o no disponible.
- Proporciona `omarchy-install-dictation-<backend>` para la configuración; `omarchy default dictation <backend>` lo ejecuta. Configura el proveedor y llama a `omarchy-dictation-use <backend>` después de una configuración exitosa, lo que detiene el backend anterior y guarda la selección.
- Los nombres de backend usan letras minúsculas, dígitos y guiones.
- Agrega una entrada al menú Defaults mediante una extensión del menú de Omarchy para llamar a ese selector.
- La integración opcional con el escritorio puede residir en `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
