# Fondos

Cada tema trae su propio conjunto de fondos. Presiona `Super + Ctrl + W` para elegir entre los de tu tema actual. Un tema sin fondos propios recibe uno dibujado a partir de sus colores: el logo de Omarchy en el color de acento del tema sobre su color de fondo.

## Agregar los tuyos

Los fondos extra se guardan por tema, así que uno que agregues aparece solo con el tema al que lo agregaste. Para agregar uno:

1. Ve a _Apariencia > Fondo > Instalar_ en el menú de Omarchy (`Super + Space`). Eso abre la carpeta donde se guardan los fondos de tu tema actual.
2. Presiona `Super + Shift + F` para abrir otro administrador de archivos, busca tu fondo y cópialo ahí.
3. Presiona `Super + Ctrl + W`, y ya quedará incluido entre las opciones.

Agregar uno tuyo a un tema que no tenía ninguno reemplaza el fondo dibujado con el logo.

Puedes encontrar una colección enorme de fondos geniales y bien seleccionados en [dharmx/walls](https://github.com/dharmx/walls).

## Fondos de video

Los fondos pueden ser videos además de imágenes fijas. Suelta un archivo `mp4`, `m4v`, `mov`, `webm`, `mkv` o `avi` en la misma carpeta y aparecerá junto a las imágenes.

Los videos los reproduce el motor de fondos de pantalla OWE. Decodifica el video una sola vez para todos los monitores, reproduce su sonido por la salida de audio predeterminada y detiene la reproducción cuando nada puede verlo. Un fondo de pantalla de video sigue consumiendo mucha más energía que uno fijo.

La pantalla de bloqueo muestra un fotograma fijo de un fondo de video, igual que muestra un fotograma fijo de un GIF animado.

## Intros y bucles

Un tema puede darle a un fondo fijo dos tipos de video complementario. Ninguno de los dos aparece en el selector de fondos.

| | Intro | Bucle |
| --- | --- | --- |
| Qué es | Un video corto que se reproduce una vez y luego regresa a la imagen fija | Una versión tranquila de la misma imagen que se sigue moviendo y se muestra en lugar de la fija |
| Archivo para `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Cuándo se reproduce | Al arrancar, al cambiar a un tema con ese fondo seleccionado y al elegir ese fondo. No al actualizar un tema. | Todo el tiempo, después de la intro si hay una. Con batería, se muestra la imagen fija en su lugar, y el bucle regresa en cuanto te conectas a la corriente. |

Elegir _Apariencia > Desactivar animaciones_ apaga tanto las intros como los bucles, y Omarchy hace esto de manera predeterminada en una máquina virtual. Para desactivar solo las intros, ejecuta `omarchy theme bg intro toggle`.
