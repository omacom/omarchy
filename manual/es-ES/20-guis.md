# Aplicaciones de escritorio

Estas son las aplicaciones gráficas que vienen con Omarchy, para las cosas que prefieres no hacer en una terminal. La mayoría se inicia desde el menú de Omarchy (`Super + Space`, luego escribe el nombre), y las que usarás a diario tienen su propio atajo de teclado. Los navegadores tienen [su propio capítulo](18-browsers.md), al igual que las [aplicaciones web](19-web-apps.md) y las [aplicaciones de terminal](29-tuis.md).

## Archivos y discos

### Files

Files (Folio) es el administrador de archivos gráfico. `Super + Shift + F` lo abre, y `Super + Shift + Alt + F` lo abre en el directorio en el que está tu terminal, lo que te ahorra un montón de clics. `Ctrl + L` te permite escribir una ruta, y pulsar `Space` sobre cualquier archivo lo previsualiza a tamaño completo sin abrirlo.

![Files mostrando la carpeta Pictures en columnas con una vista previa y los detalles de la imagen seleccionada](images/guis-folio.webp)

Conecta una memoria USB o una tarjeta SD y se monta automáticamente, así que simplemente aparece en la barra lateral. Para algo más avanzado —formatear una unidad, revisar el estado SMART, crear particiones— inicia _Disks_ desde el menú de Omarchy (`Super + Space`). SMART es el informe de estado propio de la unidad.

Una unidad cifrada pide su contraseña cuando se conecta. Para que una se desbloquee por sí sola:

1. Agrégale un archivo de clave con `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Encuentra el UUID de la partición cifrada con `lsblk -dno UUID /dev/sdX1`.
3. Pon el archivo de clave en `~/.config/omarchy/drive-keys/<UUID>`, legible solo por ti (`chmod 600`).

Si ese archivo de clave falta o es rechazado, se te pedirá la contraseña como de costumbre.

Al hacer doble clic se siguen los valores predeterminados sensatos: las imágenes, los vídeos y la música se abren en Omaview, los PDF en Document Viewer, Markdown en Omawrite, y el texto sin formato en tu editor, Plain a menos que elijas otro en _Configurar > Predeterminados > Editor_.

#### Otras ordenadores, recursos compartidos de red y teléfonos

Las máquinas de tu red de [Tailscale](36-networking.md#tailscale) aparecen por sí solas en la barra lateral de Files, y se abren por SFTP. Esa es la forma más fácil de llegar a tus propias ordenadores.

Un recurso compartido de Windows o un NAS requiere primero un comando en una terminal. Omarchy incluye lo necesario para montarlos, pero Files no tiene un botón para eso:

```
gio mount smb://nas.local/photos
```

Pide un nombre de usuario y una contraseña si el recurso compartido los requiere. El recurso compartido aparece entonces como una carpeta en `/run/user/$UID/gvfs/`, que puedes abrir en Files presionando `Ctrl + L` y escribiendo esa ruta, y fijar con `Ctrl + P` para que la próxima vez esté a un clic. NFS funciona de la misma manera con `nfs://server/path`. `gio mount -u smb://nas.local/photos` lo desconecta.

Un teléfono Android funciona de la misma manera por cable USB. Pon el teléfono en _File transfer_ cuando pregunte para qué es el cable, luego ejecuta `gio mount -li` para ver su dirección (empieza con `mtp://`), móntala con `gio mount`, y su almacenamiento aparecerá en la misma carpeta.

Los iPhone no son compatibles por cable. Usa [LocalSend](#localsend) en su lugar, que funciona con cualquier teléfono en el mismo Wi-Fi y no necesita ningún cable.

#### Abrir un archivo en una aplicación diferente

Para abrir un archivo en algo distinto a lo predeterminado, haz clic derecho en él en Files (o pulsa `Alt + Enter`) y elige abrirlo con otra aplicación.

Tu navegador, terminal y editor se eligen en _Configurar > Predeterminados_ en el menú de Omarchy, y todas las aplicaciones siguen esa elección.

Para cualquier otro tipo de archivo, cambias el valor predeterminado desde una terminal. Digamos que quieres que los PDF se abran en Chrome en lugar de Document Viewer:

1. Pregunta qué tipo de archivo es: `xdg-mime query filetype ~/Documents/report.pdf` responde `application/pdf`.
2. Encuentra el nombre de la aplicación: `ls /usr/share/applications ~/.local/share/applications` enumera todas las aplicaciones como un archivo `.desktop`, y el de Chrome es `google-chrome.desktop`.
3. Junta ambos: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` muestra lo que está configurado en este momento.

### Disktree

Cuando la unidad se llena y no tienes idea de qué la está consumiendo, inicia [Disktree](https://github.com/tobi/disktree) desde el menú de Omarchy (`Super + Space`). Muestra un mapa de árbol gráfico de tu carpeta personal. Los bloques más grandes ocupan más espacio; entra en las carpetas con el teclado o el ratón, marca lo que debe desaparecer y revisa tus selecciones antes de eliminar cualquier cosa. Ejecuta `disktree --disk` para escanear todo el disco.

## Escritura y oficina

### Plain

[Plain](https://github.com/omacom/plain) es el editor de texto propio de Omarchy, increíblemente simple, para archivos de configuración, con teclas normales como `Ctrl + S`, `Ctrl + Z` y `Ctrl + F`. Es el editor predeterminado en las instalaciones nuevas, así que es lo que abre los archivos de configuración y de texto a menos que elijas otro en _Configurar > Predeterminados > Editor_.

![Plain editando un archivo de configuración Lua con una lista de archivos en la barra lateral](images/guis-plain.webp)

Inicias Plain con `Super + Shift + N`, o como _Text Editor_ mediante el menú de Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) es la aplicación de escritura en Markdown simplísima y propia de Omarchy. Sin bóvedas, sin complementos, solo tú y las palabras.

Inicias Omawrite con `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) es una aplicación de notas gratuita y muy extensible que usa archivos Markdown simples para el almacenamiento.

Obsidian es gratuito para todos los fines, incluido el uso personal, comercial y sin fines de lucro. También ofrece un [complemento comercial para sincronizar](https://obsidian.md/sync) con aplicaciones móviles en iOS y Android (consulta los [precios](https://obsidian.md/pricing)).

Inicias Obsidian con `Super + Shift + O`. Para que siga tu tema de Omarchy, selecciona el tema de Omarchy mediante _Appearance > Themes_ dentro de la aplicación.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) es un paquete de oficina completo con procesador de textos, hojas de cálculo, presentaciones, aplicación de dibujo y más. Es compatible con archivos de Microsoft Office, así que es una excelente manera de poder abrir esos documentos de Word.

Inicias LibreOffice mediante el menú de Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) es la aplicación de presentaciones propia de Omarchy. Tu presentación es un solo archivo Markdown con sus imágenes y vídeos junto a él: escribe cada diapositiva debajo de una vista previa en vivo, arrastra las diapositivas para ordenarlas y luego preséntala en pantalla completa o expórtala a PDF y PowerPoint. Incluso adopta tu tema de Omarchy.

![Hype editando una diapositiva, con miniaturas de diapositivas a la izquierda y el Markdown de la diapositiva debajo de la vista previa](images/guis-hype.webp)

Inicias Hype mediante el menú de Omarchy (`Super + Space`). Pulsa `?` dentro de la aplicación para ver todos los atajos de teclado.

### Signed

[Signed](https://github.com/omacom/signed) es la manera propia de Omarchy de firmar PDF y llenarlos. Pon tu firma guardada, texto y la fecha de hoy donde quieras en una página, y luego guarda una copia firmada junto al original. Consulta [Llenar PDF](21-filling-out-pdfs.md) para saber cómo.

![Signed con un contrato de alquiler llenado con fechas y una firma](images/guis-signed.webp)

Inicias Signed mediante el menú de Omarchy (`Super + Space`), o abres un PDF con la aplicación desde el gestor de archivos.

## Imágenes, vídeo y música

### Omaview

[Omaview](https://github.com/omacom/omaview) es el visor de imágenes y reproductor multimedia propio de Omarchy: una ventana para tus fotos, vídeos y música. Abre una foto y las teclas de flecha avanzan por el resto de su carpeta, `N` y `P` lo hacen para cualquier cosa, y `Ctrl + M` muestra toda la carpeta como una cuadrícula. También muestra fotos HEIC, AVIF y JPEG XL, y retoma donde lo dejaste en cualquier cosa larga.

![Omaview mostrando una carpeta de imágenes como una cuadrícula de miniaturas](images/guis-omaview.webp)

Pulsa `F` para pantalla completa, `E` para editar una imagen en Omasnap o recortar un vídeo en Omacut, `Ctrl + P` para imprimir una imagen y `Delete` para mover un archivo a la Papelera (`Ctrl + Z` lo trae de vuelta). Pulsa `?` dentro de la aplicación para ver todos los atajos de teclado.

Inicias Omaview como _Media Viewer_ mediante el menú de Omarchy (`Super + Space`), o simplemente haz doble clic en una imagen, un vídeo o una canción en el gestor de archivos.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) es el recortador de vídeo propio de Omarchy. Cuando todo lo que necesitas es cortar el inicio y el final de un clip, supera a abrir un editor de vídeo completo.

Inicias Omacut mediante el menú de Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) es la grabadora de cámara web propia de Omarchy. Elige tu cámara y micrófono una vez, luego pulsa `Space` para grabar, y otra vez para pausar y reanudar la misma toma. Siempre graba a la resolución más alta de tu cámara, con un medidor de micrófono en vivo para que puedas revisar tus niveles antes de empezar.

Detén la toma y se abrirá de inmediato en un editor integrado. Haz doble clic en un clip para dividirlo, arrastra los controles para recortar cada pieza y elimina las partes que no quieres. Luego guárdalo como un MP4. Tu grabación original se conserva hasta que la descartes, así que siempre puedes volver y cortarla de otra manera.

Inicias Monologue mediante el menú de Omarchy (`Super + Space`).

### Pinta

[Pinta](https://www.pinta-project.com/) es una herramienta básica de edición de imágenes que es excelente para recortar, cambiar el tamaño y hacer otras manipulaciones básicas. Simplemente no esperes una alternativa a Photoshop. ¡Pero igual tiene Magic Wand y capas!

Inicias Pinta mediante el menú de Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) crea imágenes, clips de vídeo y canciones en tu propia máquina con los [modelos locales](32-ai.md#local-models) de Omarchy. Describe una imagen y mírala aparecer, luego cámbiala diciendo qué debería cambiar.

![Fantasi mostrando una imagen generada con resultados anteriores a un lado](images/guis-fantasi.webp)

Inicias Fantasi mediante el menú de Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) reproduce música sin fin en el género que elijas, creada en tu propia máquina por el modelo local de música.

![Flowtunes reproduciendo una melodía lo-fi con una forma de onda y controles de reproducción](images/guis-flowtunes.webp)

Inicias Flowtunes mediante el menú de Omarchy (`Super + Space`).

## Compartir y mensajería

### LocalSend

[LocalSend](https://localsend.org/) te permite enviar archivos a otros dispositivos en la misma red que ejecuten la aplicación, como AirDrop de Apple. Sin embargo, es multiplataforma, así que puedes enviar archivos hacia y desde Windows, macOS, Android, iOS y, por supuesto, Linux.

Puedes abrir el menú Share con `Super + Ctrl + S` o en _Activar > Compartir_ en el menú de Omarchy. Te da cuatro opciones:

- **Clipboard** envía lo que hayas copiado como un archivo de texto. Es ideal para pasar un enlace o un fragmento a tu teléfono sin enviártelo por correo.
- **File** abre un selector de archivos donde puedes elegir varios a la vez.
- **Folder** envía un directorio completo.
- **Receive** abre LocalSend propiamente para que otro dispositivo pueda enviarte algo.

Lo mismo funciona desde la terminal con `omarchy share clipboard`, `omarchy share file [path]` y `omarchy share folder [path]`. Omite la ruta y obtendrás el selector.

También puedes enviar directamente desde el administrador de archivos: haz clic derecho en cualquier selección en Files y compártela con LocalSend.

El firewall de Omarchy está cerrado de forma predeterminada, excepto por el puerto de LocalSend, así que esto funciona de inmediato en una instalación nueva. Consulta [seguridad](49-security.md).

### Signal

[Signal](https://signal.org/) es el pionero de la mensajería cifrada de extremo a extremo, y una excelente opción de comunicación para cualquiera que prefiera no pasar por uno de los grandes conglomerados tecnológicos.

Inicias Signal con `Super + Shift + G`. No forma parte de la instalación base, así que la primera vez que presiones eso, Omarchy te ofrecerá instalarlo (también está en _Instalar > Servicio_ en el menú de Omarchy).

## Utilidades y juegos

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) es la calculadora propia de Omarchy, que se abre en una ventana flotante.

Inicias Omacalc con `Super + Shift + Q` (o con la tecla de calculadora, si tu teclado tiene una).

### Aether

[Aether](https://github.com/bjarneo/aether) es una aplicación de temas que puede extraer colores de una imagen de fondo y convertirlos en un tema completo y cohesivo. Es la manera más fácil de [crear tu propio tema](43-making-your-own-theme.md).

Inicias Aether mediante el menú de Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, en el menú de Omarchy (`Super + Space`), es donde viven los jueguitos de Omarchy. Cada uno es una sola página web que sigue tu tema:

![El lanzador de Game Vibes con Cards seleccionado y más juegos a la derecha](images/guis-game-vibes.webp)

- **Checkmate** es un juego de ajedrez 3D contra un amigo o el oponente integrado.
- **Cards** es el solitario Klondike.
- **Death Wish** es un juego de plataformas de precisión de píxeles con diez salas llenas de pinchos y sierras.
- **Neon Swarm** es un shooter arcade.

Game Vibes se abre en pantalla completa: `Super + F` lo convierte en una ventana, y `Super + W` lo cierra.

| Tecla | Función |
| --- | --- |
| Flechas y `Return` | Elegir un juego |
| `Esc` desde la pantalla de título de un juego, o `Q` mientras está en pausa | Volver a la lista |
| `N` en la lista | Empezar un juego nuevo con tu [agente](32-ai.md) |
| `V` en un juego | Abrirlo con el chat del agente al lado y seguir trabajando en él en vivo |

Los juegos que creas con un agente también aparecen aquí: elige _Make something cool > Game_ en el panel de agentes y describe uno, o nombra un juego ya presente en Game Vibes para seguir trabajando en él. El agente lo copia en `~/Games/vibes`, donde es tuyo para cambiarlo, y lo abre cuando termina. Puedes hacer esa copia tú mismo con `omarchy games vibes copy <game>`.

Un juego que alguien más comparte se instala como un tema: elige _Instalar > Juegos > Game Vibes_ y pega su dirección git, o ejecuta `omarchy games vibes install <git-repo-url>`. _Quitar > Juegos_ elimina uno de nuevo, y _Actualizar > Juegos de Game Vibes_ obtiene versiones nuevas. Los juegos usan la copia de three.js que viene con Omarchy, así que funcionan sin conexión.
