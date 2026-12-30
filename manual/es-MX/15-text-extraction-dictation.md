# Extracción de texto y dictado

Dos formas de obtener texto sin escribirlo: extraerlo de cualquier cosa en la pantalla o decirlo.

### Extracción de texto

Presiona `Super + Ctrl + Print Screen` para seleccionar una región de la pantalla para la extracción de texto. Tesseract, un motor de OCR (reconocimiento de texto) de código abierto, convertirá rápidamente esa selección en texto y la colocará en el portapapeles. Después solo presionas `Super + V` para pegar. También está en _Activar > Captura_ en el menú de Omarchy, con el resto de las [herramientas de captura](14-screenshots-recording.md).

Esto es muy útil para extraer direcciones de pies de página en imágenes o números de teléfono incrustados en titulares de sitios web.

![Una notificación que confirma que el texto de la selección se copió al portapapeles](images/text-extraction.webp)

### Dictado

Mantén presionado `Right Alt` y habla, y el texto dictado aparecerá en el área de entrada activa. O presiona `Alt + Space` para empezar a dictar y de nuevo para detenerte.

Se admiten cuatro backends de dictado (los programas que hacen la transcripción), y los mismos atajos funcionan con todos. Elige uno en _Configuración > Dictado > Motor_ en el menú de Omarchy. Al seleccionar un backend, se instala si es necesario y se convierte en el predeterminado para el dictado.

| Backend | Cómo funciona | Configuración |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | El predeterminado en instalaciones nuevas en todos los demás idiomas, con procesamiento en la nube sin descargas de modelos sin conexión | Su propia ventana de configuración, donde eliges procesamiento en la nube o local. Se mantiene actualizado con `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | El predeterminado en instalaciones nuevas en árabe, chino, neerlandés, inglés, francés, alemán, griego, italiano, japonés, coreano, polaco, portugués, español y vietnamita, y detecta por sí mismo cuál de ellos hablas. Funciona por completo en tu máquina, sin cuenta ni servicio en segundo plano. Una descarga de 430MB, más unos 440MB en Intel Panther Lake, donde se ejecuta en la NPU. También elimina los "um" y los falsos arranques | Nada que configurar. Escribe todo de una vez cuando te detienes, o mientras hablas con _Configuración > Dictado > En vivo_. Anota los nombres y términos que interpreta mal en _Configuración > Dictado > Palabras_, uno por línea. Mientras escucha, la música y los videos se pausan, aparece un ícono de micrófono en la barra superior y un resplandor sigue tu voz a lo largo de la parte inferior de la ventana |
| [Voxtype](https://voxtype.io/) | Funciona en tu máquina. Carga un modelo básico en inglés que ocupa 150MB | Cambia el modelo con `voxtype setup model`, y otros ajustes en `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funciona en tu máquina. Descarga su modelo de voz durante la configuración y se ejecuta como el servicio de usuario `hex.service` | Abre su ventana desde el ícono de la bandeja en la barra superior o ejecutando `hex` para cambiar el modelo y otros ajustes |

Ejecuta `omarchy default dictation` para ver cuál está seleccionado.

Algunas cosas que debes saber sobre las teclas:

- `Right Alt` también inicia el dictado cuando se usa junto con otro modificador, así que usa `Left Alt` para los atajos que necesitan Alt.
- En distribuciones de teclado donde `Right Alt` es AltGr, incluso cuando cambias a una distribución así, mantenla presionada sola por un momento para dictar. AltGr presionada junto con otra tecla sigue escribiendo su carácter.
- Al seleccionar Superwhisper se desactiva su propio atajo de mantener presionado y su alternancia se establece en `Ctrl + Alt + Space`, para mantenerla separada de las teclas de grabación de Omarchy. Superwhisper requiere al menos un atajo de grabación propio, y su atajo de cancelación sigue disponible. No se necesita ninguna configuración de Superwhisper en `~/.config/hypr/`.
- Si configuraste el dictado antes de que `Alt + Space` se convirtiera en el predeterminado, es posible que todavía tengas `F9` para pulsar para hablar o `Super + Ctrl + X` para alternar el dictado. El panel de agentes también usa `Super + Ctrl + X`. Para liberar esas teclas para las aplicaciones y el panel, elimina cualquier asignación heredada de dictado en _Configuración > Teclado > Atajos de teclado_.

Para tus propios atajos y scripts, usa `omarchy dictation start`, `omarchy dictation stop` y `omarchy dictation toggle`. El backend seleccionado se encarga de la grabación y la transcripción.

### Agregar otro backend

Se pueden integrar backends adicionales sin modificar Omarchy:

- Proporciona un ejecutable llamado `omarchy-dictation-<backend>` en el `PATH` que acepte `start`, `stop` y `toggle` y responda de inmediato, con un estado distinto de cero en caso de error. `stop` debe tener éxito cuando el proveedor está inactivo o no está disponible.
- Proporciona `omarchy-install-dictation-<backend>` para la configuración; `omarchy default dictation <backend>` lo ejecuta. Configura el proveedor y llama a `omarchy-dictation-use <backend>` tras una configuración exitosa, lo que detiene el backend anterior y guarda la selección.
- Los nombres de los backends usan letras minúsculas, dígitos y guiones.
- Agrega una entrada de menú en `setup.dictation.engine` mediante una extensión del menú de Omarchy para llamar a ese selector.
- La integración opcional con el escritorio puede residir en `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
