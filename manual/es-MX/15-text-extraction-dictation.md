# Extracción de texto y dictado

Dos formas de obtener texto sin escribirlo: extraerlo de cualquier cosa en pantalla, o dictarlo con tu voz.

### Extracción de texto

Presiona `Super + Ctrl + Print Screen` para seleccionar una región de la pantalla de la que extraer texto. Tesseract, un motor de OCR (reconocimiento de texto) de código abierto, convertirá rápidamente esa selección en texto y la pondrá en el portapapeles. Después solo presiona `Super + V` para pegar. También está en _Trigger > Capture_ en el menú de Omarchy, junto con el resto de las [herramientas de captura](14-screenshots-recording.md).

Esto es muy útil para copiar direcciones de pies de imagen o números de teléfono incrustados en titulares de sitios web.

![Una notificación que confirma que el texto de la selección se copió al portapapeles](images/text-extraction.webp)

### Dictado

Mantén presionado `Right Alt` y habla, y el texto dictado aparecerá en el área de entrada activa cuando sueltes la tecla. O presiona `Alt + Space` para empezar a dictar y otra vez para detenerte.

Se admiten cuatro backends de dictado (los programas que hacen la transcripción), y los mismos atajos funcionan con todos. Elige uno en _Setup > Defaults > Dictation_ en el menú de Omarchy. Al seleccionar un backend, se instala si es necesario y queda como el predeterminado para el dictado.

| Backend | Cómo funciona | Configuración |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | El predeterminado en instalaciones nuevas, con procesamiento en la nube y sin descarga de modelos sin conexión | Su propia ventana de configuración, donde eliges procesamiento en la nube o local. Se mantiene actualizado con `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Funciona por completo en tu computadora, sin cuenta ni servicio en segundo plano. Una descarga de 420MB. También elimina los "um" y los falsos arranques, solo en inglés | Nada que configurar. Aparece un ícono de micrófono en la barra superior mientras escucha |
| [Voxtype](https://voxtype.io/) | Funciona en tu computadora. Carga un modelo base en inglés que ocupa 150MB | Cambia el modelo con `voxtype setup model`, y otros ajustes en `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funciona en tu computadora. Descarga su modelo de voz durante la configuración y se ejecuta como el servicio de usuario `hex.service` | Abre su ventana desde el ícono de la bandeja en la barra superior o ejecutando `hex` para cambiar el modelo y otros ajustes |

Ejecuta `omarchy default dictation` para ver cuál está seleccionado.

Algunas cosas que debes saber sobre las teclas:

- `Right Alt` también inicia el dictado cuando se usa junto con otro modificador, así que usa `Left Alt` para los atajos que necesitan Alt.
- En distribuciones de teclado donde `Right Alt` es AltGr, incluso cuando esa distribución es una a la que cambias, mantenla presionada sola por un momento para dictar. AltGr presionada junto con otra tecla sigue escribiendo su carácter.
- Al seleccionar Superwhisper, se desactiva su propio atajo de mantener presionado y su propio atajo de alternancia se establece en `Ctrl + Alt + Space`, para mantenerlo separado de las teclas de grabación de Omarchy. Superwhisper requiere al menos un atajo de grabación propio, y su atajo de cancelación sigue disponible. No se necesita ninguna configuración de Superwhisper en `~/.config/hypr/`.
- Si configuraste el dictado antes de que `Alt + Space` se convirtiera en el predeterminado, es posible que todavía tengas `F9` para presionar para hablar o `Super + Ctrl + X` para activar o desactivar el dictado. El panel de agentes también usa `Super + Ctrl + X`. Para liberar esas teclas para las aplicaciones y el panel, elimina cualquier asignación heredada de dictado en _Setup > Keyboard > Keybindings_.

Para tus propios atajos y scripts, usa `omarchy dictation start`, `omarchy dictation stop` y `omarchy dictation toggle`. El backend seleccionado se encarga de la grabación y la transcripción.

### Agregar otro backend

Los backends adicionales pueden integrarse sin modificar Omarchy:

- Proporciona un ejecutable llamado `omarchy-dictation-<backend>` en `PATH` que acepte `start`, `stop` y `toggle` y termine de inmediato, con un estado distinto de cero en caso de error. `stop` debe ejecutarse correctamente cuando el proveedor está inactivo o no está disponible.
- Proporciona `omarchy-install-dictation-<backend>` para la configuración; `omarchy default dictation <backend>` lo inicia. Configura el proveedor y llama a `omarchy-dictation-use <backend>` tras una configuración correcta, lo que detiene el backend anterior y guarda la selección.
- Los nombres de los backends usan letras minúsculas, dígitos y guiones.
- Agrega una entrada al menú Defaults mediante una extensión del menú de Omarchy para llamar a ese selector.
- La integración opcional con el escritorio puede estar en `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
