# Extracción de texto y dictado

Dos formas de obtener texto sin escribirlo: extráelo de cualquier cosa en pantalla, o háblalo.

### Extracción de texto

Presiona `Super + Ctrl + Print Screen` para seleccionar una región en la pantalla y extraer su texto. Tesseract, un motor de OCR (reconocimiento de texto) de código abierto, convertirá rápidamente esa selección en texto y lo colocará en el portapapeles. Después solo presiona `Super + V` para pegarlo. También está en _Trigger > Capture_ en el menú de Omarchy, junto con el resto de las [herramientas de captura](14-screenshots-recording.md).

Esto es muy útil para extraer domicilios de pies de página en imágenes o números de teléfono incrustados en encabezados de sitios web.

![Una notificación que confirma que el texto de la selección se copió al portapapeles](images/text-extraction.webp)

### Dictado

Mantén presionado `Right Alt` y habla, y el texto dictado aparecerá en el área de entrada activa cuando lo sueltes. O presiona `Alt + Space` para empezar a dictar y otra vez para detenerte.

Hay cuatro backends de dictado compatibles (los programas que hacen la transcripción), y las mismas teclas rápidas funcionan con todos. Elige uno en _Setup > Defaults > Dictation_ en el menú de Omarchy. Al seleccionar un backend, este se instala si es necesario y se convierte en el predeterminado para el dictado.

| Backend | Cómo funciona | Configuración |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | El predeterminado en instalaciones nuevas, usa procesamiento en la nube sin descargas de modelos sin conexión | Su propia ventana de configuración, donde eliges procesamiento en la nube o local. Se mantiene actualizado mediante `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Funciona por completo en tu computadora, sin cuenta ni servicio en segundo plano. Una descarga de 420MB. También elimina los «um» y los falsos arranques, solo en inglés | Nada que configurar. Mientras escucha, aparece un ícono de micrófono en la barra superior y un resplandor sigue tu voz en la parte inferior de la ventana |
| [Voxtype](https://voxtype.io/) | Funciona en tu computadora. Carga un modelo básico de inglés que ocupa 150MB | Cambia el modelo con `voxtype setup model`, y otros ajustes en `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funciona en tu computadora. Descarga su modelo de voz durante la configuración y se ejecuta como el servicio de usuario `hex.service` | Abre su ventana desde el ícono de la bandeja del sistema en la barra superior o ejecutando `hex` para cambiar el modelo y otros ajustes |

Ejecuta `omarchy default dictation` para ver cuál está seleccionado.

Algunas cosas que debes saber sobre las teclas:

- `Right Alt` también inicia el dictado cuando se usa junto con otro modificador, así que usa `Left Alt` para las teclas rápidas que necesiten Alt.
- En distribuciones de teclado donde `Right Alt` es AltGr, incluso cuando esa distribución es una a la que cambias, mantenlo presionado solo por un momento para dictar. AltGr presionado junto con otra tecla sigue escribiendo su carácter.
- Al seleccionar Superwhisper se desactiva su propia tecla rápida de mantener presionado y su propia tecla de alternancia se establece en `Ctrl + Alt + Space`, para mantenerla separada de las teclas de grabación de Omarchy. Superwhisper requiere al menos una tecla rápida de grabación propia, y su tecla rápida de cancelación sigue disponible. No se necesita ninguna configuración de Superwhisper en `~/.config/hypr/`.
- Si configuraste el dictado antes de que `Alt + Space` se convirtiera en el predeterminado, es posible que todavía tengas `F9` para pulsar para hablar o `Super + Ctrl + X` para activar o desactivar el dictado. El panel de agentes también usa `Super + Ctrl + X`. Para liberar esas teclas para las aplicaciones y el panel, elimina cualquier asignación heredada de dictado en _Setup > Keyboard > Keybindings_.

Para tus propias teclas rápidas y scripts, usa `omarchy dictation start`, `omarchy dictation stop` y `omarchy dictation toggle`. El backend seleccionado se encarga de la grabación y la transcripción.

### Agregar otro backend

Se pueden integrar backends adicionales sin modificar Omarchy:

- Proporciona un ejecutable llamado `omarchy-dictation-<backend>` en `PATH` que acepte `start`, `stop` y `toggle` y responda de inmediato, con un código de salida distinto de cero si falla. `stop` debe tener éxito cuando el proveedor esté inactivo o no disponible.
- Proporciona `omarchy-install-dictation-<backend>` para la configuración; `omarchy default dictation <backend>` lo inicia. Este configura el proveedor y llama a `omarchy-dictation-use <backend>` después de una configuración correcta, lo que detiene el backend anterior y guarda la selección.
- Los nombres de los backends usan letras minúsculas, dígitos y guiones.
- Agrega una entrada en el menú Defaults mediante una extensión del menú de Omarchy para llamar a ese selector.
- La integración opcional con el escritorio puede residir en `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
