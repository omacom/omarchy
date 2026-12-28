# Extracción de texto y dictado

Dos formas de obtener texto sin escribirlo: extráelo de cualquier cosa en la pantalla o dilo en voz alta.

### Extracción de texto

Presiona `Super + Ctrl + Print Screen` para seleccionar una región de la pantalla para la extracción de texto. Tesseract, un motor de OCR (reconocimiento de texto) de código abierto, convertirá rápidamente esa selección en texto y la colocará en el portapapeles. Luego solo presiona `Super + V` para pegar. También está en _Activar > Captura_ en el menú de Omarchy, con el resto de las [herramientas de captura](14-screenshots-recording.md).

Esto es muy útil para copiar direcciones de los pies de las imágenes o números de teléfono incrustados en los encabezados de sitios web.

![Una notificación que confirma que el texto de la selección se copió al portapapeles](images/text-extraction.webp)

### Dictado

Mantén presionado `Right Alt` y habla, y el texto dictado aparecerá en el área de entrada activa cuando lo sueltes. O presiona `Alt + Space` para empezar a dictar y de nuevo para detenerte.

Hay cuatro backends de dictado compatibles (los programas que hacen la transcripción), y los mismos atajos funcionan con todos. Elige uno en _Configuración > Predeterminados > Dictado_ en el menú de Omarchy. Al seleccionar un backend, se instala si es necesario y se establece como el predeterminado para el dictado.

| Backend | Cómo funciona | Configuración |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | El predeterminado en instalaciones nuevas, con procesamiento en la nube y sin descargas de modelos sin conexión | Su propia ventana de configuración, donde eliges procesamiento en la nube o local. Se mantiene actualizado con `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Se ejecuta por completo en tu computadora, sin cuenta ni servicio en segundo plano. Una descarga de 430MB, más unos 440MB extra en Intel Panther Lake, donde se ejecuta en la NPU. También elimina los "um" y los inicios en falso | Nada que configurar. Mientras escucha, se muestra un ícono de micrófono en la barra superior y un resplandor sigue tu voz en la parte inferior de la ventana |
| [Voxtype](https://voxtype.io/) | Se ejecuta en tu computadora. Carga un modelo básico en inglés que ocupa 150MB | Cambia el modelo con `voxtype setup model`, y otros ajustes en `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Se ejecuta en tu computadora. Descarga su modelo de voz durante la configuración y se ejecuta como el servicio de usuario `hex.service` | Abre su ventana desde el ícono de la bandeja en la barra superior o ejecutando `hex` para cambiar el modelo y otros ajustes |

Ejecuta `omarchy default dictation` para ver cuál está seleccionado.

Algunas cosas que debes saber sobre las teclas:

- `Right Alt` también inicia el dictado cuando se usa junto con otro modificador, así que usa `Left Alt` para los atajos que necesiten Alt.
- En las distribuciones de teclado donde `Right Alt` es AltGr, incluso cuando esa distribución es una a la que cambias, mantenla presionada sola por un momento para dictar. AltGr presionada junto con otra tecla sigue escribiendo su carácter.
- Al seleccionar Superwhisper se desactiva su propio atajo de mantener presionado y su alternancia se establece en `Ctrl + Alt + Space`, para mantenerla separada de las teclas de grabación de Omarchy. Superwhisper requiere al menos un atajo de grabación propio, y su atajo de cancelación sigue disponible. No se necesita ninguna configuración de Superwhisper en `~/.config/hypr/`.
- Si configuraste el dictado antes de que `Alt + Space` se convirtiera en el predeterminado, es posible que todavía tengas `F9` para pulsar para hablar o `Super + Ctrl + X` para activar o desactivar el dictado. El panel de agentes también usa `Super + Ctrl + X`. Para liberar esas teclas para las aplicaciones y el panel, elimina cualquier asignación antigua de dictado en _Configuración > Teclado > Atajos de teclado_.

Para tus propios atajos y scripts, usa `omarchy dictation start`, `omarchy dictation stop` y `omarchy dictation toggle`. El backend seleccionado se encarga de la grabación y la transcripción.

### Agregar otro backend

Se pueden integrar backends adicionales sin modificar Omarchy:

- Proporciona un ejecutable llamado `omarchy-dictation-<backend>` en `PATH` que acepte `start`, `stop` y `toggle` y regrese de inmediato, con un estado distinto de cero en caso de error. `stop` debe completarse correctamente cuando el proveedor esté inactivo o no disponible.
- Proporciona `omarchy-install-dictation-<backend>` para la configuración; `omarchy default dictation <backend>` lo ejecuta. Este configura el proveedor y llama a `omarchy-dictation-use <backend>` después de una configuración correcta, lo que detiene el backend anterior y guarda la selección.
- Los nombres de los backends usan letras minúsculas, dígitos y guiones.
- Agrega una entrada al menú Predeterminados mediante una extensión del menú de Omarchy para llamar a ese selector.
- La integración opcional con el escritorio puede residir en `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
