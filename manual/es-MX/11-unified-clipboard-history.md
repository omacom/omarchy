# Portapapeles

Omarchy te da un conjunto de atajos de teclado para el portapapeles que funciona (casi) en todas partes, incluida la terminal, además de un historial del portapapeles que guarda tanto texto como imágenes.

| Atajo de teclado | Función |
| ------- | ----------- |
| `Super + A` | Seleccionar todo |
| `Super + C` | Copiar |
| `Super + X` | Cortar |
| `Super + V` | Pegar |
| `Super + Ctrl + V` | Historial del portapapeles |

Normalmente en Linux necesitas `Ctrl + Shift + C/V` para copiar y pegar en la terminal y `Ctrl + C/V` para hacerlo en todas las demás aplicaciones. ¡Eso es difícil de aprender para cualquiera que no haya nacido y crecido en Linux! También lo es el cambio de Super a Ctrl si vienes de Mac. Estos atajos unificados resuelven ambos problemas.

Usa `Super + A` y luego `Super + C` para copiar todo el contenido de un campo de texto enfocado u otra aplicación que admita `Ctrl + A`. En una terminal, `Ctrl + A` mueve el cursor al inicio de la línea de comandos en lugar de seleccionar su texto.

_Ten en cuenta que la mayoría de los [agentes de código](32-ai.md) usan `Ctrl + V` para pegar imágenes, pero `Super + V` para pegar texto._

### Historial del portapapeles

`Super + Ctrl + V` abre el historial del portapapeles, que proporciona el shell de Omarchy y funciona tanto para texto como para imágenes.

| Tecla | Función |
| --- | --- |
| `Return` | Pegar la entrada directamente en la aplicación en la que estabas |
| `Shift + Return` | Solo copiarla al portapapeles |
| `Alt + Return` | Abrirla |
| `Delete` | Eliminarla del historial |
| `Shift + Delete` | Borrar todo el historial |

![El historial del portapapeles con las copias recientes y una vista previa de la seleccionada](images/clipboard-history.webp)

También puedes buscar en el historial con solo empezar a escribir:

![El historial del portapapeles reducido a una sola entrada al escribir "reminder"](images/clipboard-history-search.webp)
