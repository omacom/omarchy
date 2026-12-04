# GUIs

## Files

Files (Folio) es el administrador de archivos gráfico. `Super + Shift + F` lo abre, y `Super + Shift + Alt + F` lo abre en el directorio en el que está tu terminal, lo que te ahorra muchos clics. `Ctrl + L` te permite escribir una ruta, y presionar `Space` sobre cualquier archivo lo muestra en una vista previa a tamaño completo sin abrirlo.

Conecta una memoria USB o una tarjeta SD y se monta automáticamente, así que simplemente aparece en la barra lateral. Para cualquier cosa más avanzada —formatear una unidad, revisar el estado SMART, crear particiones— abre _Disks_ desde el lanzador de aplicaciones (`Super + Space`).

Una unidad cifrada pide su contraseña cuando se conecta. Para que una se desbloquee sola, agrégale un archivo de clave con `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` y coloca ese archivo de clave en `~/.config/omarchy/drive-keys/<UUID>`, con el nombre del UUID que `lsblk -dno UUID /dev/sdX1` imprime para la partición cifrada, y legible solo por ti (`chmod 600`). Si ese archivo de clave no está o es rechazado, se te pide la contraseña como de costumbre.

El doble clic sigue valores predeterminados sensatos: las imágenes, los videos y la música se abren en Omaview, los PDF en Document Viewer, Markdown en Omawrite y el texto plano en tu editor, Plain a menos que elijas otro en _Setup > Defaults > Editor_.

## Disktree

Cuando la unidad se llena y no tienes idea de qué se la está comiendo, abre [Disktree](https://github.com/tobi/disktree) desde el lanzador de aplicaciones (`Super + Space`). Muestra un mapa de árbol gráfico de tu directorio personal. Los bloques más grandes ocupan más espacio; entra a los directorios con el teclado o el mouse, marca lo que debe irse y revisa tus selecciones antes de eliminar cualquier cosa. Ejecuta `disktree --disk` para escanear todo el disco.

## Obsidian

[Obsidian](https://obsidian.md/) es una aplicación para tomar notas gratuita y muy extensible que usa archivos Markdown simples para el almacenamiento.

Obsidian es gratuito para todos los fines, incluidos el uso personal, comercial y sin fines de lucro.

Obsidian también ofrece un [complemento comercial para la sincronización](https://obsidian.md/sync) con aplicaciones móviles en iOS y Android. (https://obsidian.md/pricing).

Abres Obsidian con `Super + Shift + O`. Para usar la sincronización de temas, debes seleccionar el tema `Omarchy` en los ajustes.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) es la sencillísima aplicación de escritura en Markdown propia de Omarchy. Sin bóvedas, sin complementos, solo tú y las palabras.

Abres Omawrite con `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) es el sencillísimo editor de texto propio de Omarchy para archivos de configuración, con teclas normales como `Ctrl + S`, `Ctrl + Z` y `Ctrl + F`. Es el editor predeterminado en las instalaciones nuevas, así que es lo que abre los archivos de configuración y de texto a menos que elijas otro en _Setup > Defaults > Editor_.

Abres Plain con `Super + Shift + N`, o como _Text Editor_ mediante el lanzador de aplicaciones (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) crea imágenes, videoclips y canciones en tu propia máquina con los [modelos locales](17-ai.md#local-models) de Omarchy. Describe una imagen y mírala aparecer, luego cámbiala diciendo qué debería cambiar.

Abres Fantasi mediante el lanzador de aplicaciones (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) reproduce música sin fin en el género que elijas, creada en tu propia máquina por el modelo local de música.

Abres Flowtunes mediante el lanzador de aplicaciones (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) es una herramienta básica de edición de imágenes, ideal para recortar, redimensionar y otras manipulaciones básicas. Solo no esperes una alternativa a Photoshop. ¡Pero igual tiene Magic Wand y capas!

Abres Pinta mediante el lanzador de aplicaciones (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) es una aplicación de temas que puede extraer colores de una imagen de fondo y convertirlos en un tema completo y cohesivo. Es la forma más fácil de [crear tu propio tema](43-making-your-own-theme.md).

Abres Aether mediante el lanzador de aplicaciones (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) te permite enviar archivos a otros dispositivos en la misma red que ejecuten la aplicación, como AirDrop de Apple. Pero es multiplataforma, así que puedes enviar archivos desde y hacia Windows, macOS, Android, iOS y, por supuesto, Linux.

Puedes abrir el menú Share con `Super + Ctrl + S` o en _Trigger > Share_ en el menú de Omarchy. Te da cuatro opciones:

- **Clipboard** envía lo que hayas copiado como un archivo de texto. Ideal para pasar un enlace o un fragmento a tu teléfono sin enviarte un correo a ti mismo.
- **File** abre un selector de archivos donde puedes seleccionar varios a la vez.
- **Folder** envía un directorio completo.
- **Receive** abre LocalSend propiamente para que otro dispositivo pueda enviarte algo.

Lo mismo funciona desde la terminal con `omarchy share clipboard`, `omarchy share file [path]` y `omarchy share folder [path]`. Omite la ruta y obtendrás el selector.

También puedes enviar directamente desde el administrador de archivos: haz clic derecho en cualquier selección en Files y compártela con LocalSend.

El firewall de Omarchy está cerrado por defecto excepto por el puerto de LocalSend, así que esto funciona desde el primer momento en una instalación nueva. Consulta [seguridad](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) es una suite ofimática completa con procesador de textos, hoja de cálculo, presentaciones, aplicación de dibujo y más. Es compatible con archivos de Microsoft Office, así que es una gran forma de poder abrir esos documentos de Word.

Abres LibreOffice mediante el lanzador de aplicaciones (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) es la sencillísima aplicación de presentaciones propia de Omarchy. Tu presentación es un solo archivo Markdown con sus imágenes y videos junto a él: escribe cada diapositiva debajo de una vista previa en vivo, arrastra las diapositivas para ordenarlas y luego presenta a pantalla completa o exporta a PDF y PowerPoint. Incluso adopta tu tema de Omarchy.

Abres Hype mediante el lanzador de aplicaciones (`Super + Space`). Presiona `?` dentro de la aplicación para ver todos los atajos.

## Signed

[Signed](https://github.com/omacom/signed) es la sencillísima forma propia de Omarchy de firmar PDF y rellenarlos. Coloca tu firma guardada, texto y la fecha de hoy en cualquier lugar de una página, y luego guarda una copia firmada junto al original. Consulta [Rellenar PDF](27-filling-out-pdfs.md) para saber cómo.

Abres Signed mediante el lanzador de aplicaciones (`Super + Space`), o abre un PDF con él desde el administrador de archivos.

## Game Vibes

Game Vibes, en el lanzador de aplicaciones (`Super + Space`), es donde viven los jueguitos de Omarchy: Checkmate, un juego de ajedrez 3D contra un amigo o el oponente integrado; Cards, solitario Klondike; Death Wish, un juego de plataformas de precisión perfecta de diez cuartos llenos de púas y sierras; y Neon Swarm, un shooter arcade. Cada uno es una sola página web que sigue tu tema. Elige uno con las flechas y `Enter`, y vuelve a la lista con `Esc` desde la pantalla de título de un juego o `Q` mientras está en pausa. Se abre a pantalla completa: `Super + F` lo convierte en ventana, y `Super + W` lo cierra. Presiona `N` en la lista para empezar una partida nueva con tu agente, o `V` en un juego para abrirlo con el chat del agente a un lado y seguir trabajando en él en vivo.

Los juegos que creas con un agente también aparecen aquí: elige _Make something cool → Game_ en el panel de agentes y describe uno, o nombra un juego que ya esté en Game Vibes para seguir trabajando en él. El agente lo copia en `~/Games/vibes`, donde es tuyo para cambiarlo, y lo abre cuando termina. Puedes hacer esa copia tú mismo con `omarchy games vibes copy <game>`. Un juego que alguien más comparte se instala como un tema: elige _Install > Gaming > Game Vibes_ y pega su dirección git, o ejecuta `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ vuelve a quitar uno, y _Update > Game Vibes Games_ obtiene las versiones nuevas. Los juegos usan la copia de three.js que viene con Omarchy, así que se juegan sin conexión.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) es la sencillísima calculadora propia de Omarchy, que se abre en una ventana flotante.

Abres Omacalc con `Super + Shift + Q` (o la tecla de calculadora, si tu teclado tiene una).

## Signal

[Signal](https://signal.org/) es el pionero de la mensajería con cifrado E2E, y una gran opción de comunicación para cualquiera que prefiera no pasar por uno de los grandes conglomerados tecnológicos.

Abres Signal con `Super + Shift + G`. No forma parte de la instalación base, así que la primera vez que presiones eso, Omarchy te ofrecerá instalártelo (también está en _Install > Service_ en el menú de Omarchy).

## Omaview

[Omaview](https://github.com/omacom/omaview) es el sencillísimo visor de imágenes y reproductor multimedia propio de Omarchy: una ventana para tus fotos, videos y música. Abre una foto y las teclas de flecha recorren el resto de su carpeta, `N` y `P` lo hacen para cualquier cosa, y `Ctrl + M` muestra toda la carpeta como una cuadrícula. También muestra fotos HEIC, AVIF y JPEG XL, y retoma donde te quedaste en cualquier contenido largo.

Presiona `F` para pantalla completa, `E` para editar una imagen en Omasnap o recortar un video en Omacut, `Ctrl + P` para imprimir una imagen y `Delete` para mover un archivo a la Papelera (`Ctrl + Z` lo trae de vuelta). Presiona `?` dentro de la aplicación para ver todos los atajos.

Abres Omaview como _Media Viewer_ mediante el lanzador de aplicaciones (`Super + Space`), o simplemente haz doble clic en una imagen, un video o una canción en el administrador de archivos.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) es el sencillísimo recortador de video propio de Omarchy. Cuando todo lo que necesitas es cortar el inicio y el final de un clip, le gana a abrir un editor de video completo.

Abres Omacut mediante el lanzador de aplicaciones (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) es la sencillísima grabadora con cámara web propia de Omarchy. Elige tu cámara y tu micrófono una vez, luego presiona `Space` para grabar, y otra vez para pausar y reanudar la misma toma. Siempre graba a la resolución más alta de tu cámara, con un medidor de micrófono en vivo para que puedas revisar tus niveles antes de empezar.

Detén la toma y se abre de inmediato en un editor integrado. Haz doble clic en un clip para dividirlo, arrastra los controles para recortar cada parte y elimina las partes que no quieras. Luego guárdalo como MP4. Tu grabación original se conserva hasta que la descartes, así que siempre puedes volver y cortarla de otra forma.

Abres Monologue mediante el lanzador de aplicaciones (`Super + Space`).
