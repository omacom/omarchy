# Fondos

Cada tema incluye su propio conjunto de fondos. Presiona `Super + Ctrl + W` para elegir entre los de tu tema actual. Un tema sin fondos propios obtiene uno generado a partir de sus colores: el logotipo de Omarchy en el color de acento del tema sobre su color de fondo.

## Agregar los tuyos

Los fondos adicionales se guardan por tema, así que uno que agregues solo aparece con el tema al que lo agregaste. Para agregar uno:

1. Ve a _Instalar > Estilo > Fondo_ en el menú de Omarchy (`Super + Space`). Eso abre la carpeta donde se guardan los fondos de tu tema actual.
2. Presiona `Super + Shift + F` para abrir otro administrador de archivos, busca tu fondo y cópialo ahí.
3. Presiona `Super + Ctrl + W` y ya estará incluido entre las opciones.

Agregar uno propio a un tema que no tenía ninguno reemplaza el fondo con el logotipo generado.

Puedes encontrar una enorme colección de fondos geniales y seleccionados en [dharmx/walls](https://github.com/dharmx/walls).

## Fondos en video

Los fondos también pueden ser videos, no solo imágenes fijas. Coloca un archivo `mp4`, `m4v`, `mov`, `webm`, `mkv` o `avi` en la misma carpeta y aparecerá junto a las imágenes.

Los videos los reproduce el motor de fondos de pantalla OWE. Decodifica el video una sola vez para todos los monitores, reproduce su sonido por la salida de audio predeterminada y detiene la reproducción cuando nada puede verlo. Un fondo en video sigue consumiendo mucha más energía que uno fijo.

La pantalla de bloqueo muestra un fotograma fijo de un fondo en video, igual que muestra un fotograma fijo de un GIF animado.

## Introducciones y bucles

Un tema puede darle a un fondo fijo dos tipos de video complementario. Ninguno aparece en el selector de fondos.

| | Intro | Loop |
| --- | --- | --- |
| Qué es | Un video corto que se reproduce una vez y luego vuelve a la imagen fija | Una versión silenciosa de la misma imagen que sigue en movimiento y se muestra en lugar de la imagen fija |
| Archivo para `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Cuándo se reproduce | Al arrancar, al cambiar a un tema con ese fondo seleccionado y al elegir ese fondo. No al actualizar un tema. | Todo el tiempo, después de la intro si hay una. Con batería, se muestra la imagen fija en su lugar, y el bucle vuelve en cuanto conectas el equipo. |

Elegir _Apariencia > Animaciones desactivadas_ desactiva tanto las intros como los bucles, y Omarchy lo hace por defecto en una máquina virtual. Para desactivar solo las intros, ejecuta `omarchy theme bg intro toggle`.
