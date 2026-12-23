# Aplicaciones de escritorio

Estas son las aplicaciones gráficas que vienen con Omarchy, para las cosas que prefieres no hacer en una terminal. La mayoría se inicia desde el menú de Omarchy (`Super + Space`, luego escribe el nombre), y las que usarás a diario tienen su propio atajo de teclado. Los navegadores tienen [su propio capítulo](18-browsers.md), al igual que las [aplicaciones web](19-web-apps.md) y las [aplicaciones de terminal](29-tuis.md).

## Archivos y discos

### Files

Files (Folio) es el administrador de archivos gráfico. `Super + Shift + F` lo abre, y `Super + Shift + Alt + F` lo abre en el directorio en el que está tu terminal, lo que ahorra muchos clics. `Ctrl + L` te permite escribir una ruta, y presionar `Space` sobre cualquier archivo lo previsualiza a tamaño completo sin abrirlo.

![Files mostrando la carpeta Pictures en columnas con una vista previa y los detalles de la imagen seleccionada](images/guis-folio.webp)

Conecta una memoria USB o una tarjeta SD y se monta automáticamente, así que simplemente aparece en la barra lateral. Para algo más complejo — formatear una unidad, revisar el estado SMART, crear particiones — inicia _Disks_ desde el menú de Omarchy (`Super + Space`). SMART es el informe de estado propio de la unidad.

Una unidad cifrada pide su contraseña cuando se conecta. Para que una se desbloquee sola:

1. Agrégale un archivo de clave con `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Encuentra el UUID de la partición cifrada con `lsblk -dno UUID /dev/sdX1`.
3. Coloca el archivo de clave en `~/.config/omarchy/drive-keys/<UUID>`, legible solo por ti (`chmod 600`).

Si ese archivo de clave falta o es rechazado, se te pedirá la contraseña como de costumbre.

Al hacer doble clic se siguen valores predeterminados sensatos: las imágenes, los videos y la música se abren en Omaview, los PDF en Document Viewer, Markdown en Omawrite, y el texto sin formato en tu editor, Plain a menos que elijas otro en _Setup > Defaults > Editor_.

#### Otras computadoras, recursos compartidos en red y teléfonos

Las máquinas de tu red de [Tailscale](36-networking.md#tailscale) aparecen solas en la barra lateral de Files, y se abren por SFTP. Esa es la forma más fácil de llegar a tus propias computadoras.

Un recurso compartido de Windows o un NAS requiere primero un comando en una terminal. Omarchy incluye lo necesario para montarlos, pero Files no tiene un botón para eso:

```
gio mount smb://nas.local/photos
```

Pide un nombre de usuario y una contraseña si el recurso compartido los requiere. El recurso compartido aparece entonces como una carpeta en `/run/user/$UID/gvfs/`, que puedes abrir en Files presionando `Ctrl + L` y escribiendo esa ruta, y fijar con `Ctrl + P` para que la próxima vez esté a un clic. NFS funciona de la misma manera con `nfs://server/path`. `gio mount -u smb://nas.local/photos` lo desconecta.

Un teléfono Android funciona de la misma manera por un cable USB. Pon el teléfono en _File transfer_ cuando pregunte para qué es el cable, luego ejecuta `gio mount -li` para ver su dirección (empieza con `mtp://`), monta esa dirección con `gio mount`, y su almacenamiento aparece en la misma carpeta.

Los iPhone no son compatibles por cable. Usa [LocalSend](#localsend) en su lugar, que funciona con cualquier teléfono en la misma red Wi-Fi y no necesita ningún cable.

#### Abrir un archivo en una aplicación diferente

Para abrir un archivo en algo distinto de lo predeterminado, haz clic derecho en él en Files (o presiona `Alt + Enter`) y elige abrirlo con otra aplicación.

Tu navegador, terminal y editor se eligen en _Setup > Defaults_ en el menú de Omarchy, y todas las aplicaciones siguen esa elección.

Para cualquier otro tipo de archivo, cambias el predeterminado desde una terminal. Digamos que quieres que los PDF se abran en Chrome en lugar de Document Viewer:

1. Pregunta qué tipo de archivo es: `xdg-mime query filetype ~/Documents/report.pdf` responde `application/pdf`.
2. Encuentra el nombre de la aplicación: `ls /usr/share/applications ~/.local/share/applications` enumera cada aplicación como un archivo `.desktop`, y el de Chrome es `google-chrome.desktop`.
3. Junta los dos: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` muestra lo que está configurado en este momento.

### Disktree

Cuando la unidad se llena y no tienes idea de qué la está consumiendo, inicia [Disktree](https://github.com/tobi/disktree) desde el menú de Omarchy (`Super + Space`). Muestra un mapa de árbol gráfico de tu directorio principal. Los bloques más grandes ocupan más espacio; entra en los directorios con el teclado o el mouse, marca lo que debe desaparecer, y revisa tus selecciones antes de eliminar cualquier cosa. Ejecuta `disktree --disk` para escanear todo el disco.

## Escritura y oficina

### Plain

[Plain](https://github.com/omacom/plain) es el editor de texto propio de Omarchy, totalmente simple, para archivos de configuración, con teclas normales como `Ctrl + S`, `Ctrl + Z` y `Ctrl + F`. Es el editor predeterminado en las instalaciones nuevas, así que es lo que abre los archivos de configuración y de texto a menos que elijas otro en _Setup > Defaults > Editor_.

![Plain editando un archivo de configuración de Lua con una lista de archivos en la barra lateral](images/guis-plain.webp)

Inicias Plain con `Super + Shift + N`, o como _Text Editor_ a través del menú de Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) es la aplicación propia de Omarchy, totalmente simple, para escribir en Markdown. Sin bóvedas, sin plugins, solo tú y las palabras.

Inicias Omawrite con `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) es una aplicación gratuita y muy extensible para tomar notas que usa archivos simples de Markdown para el almacenamiento.

Obsidian es gratuito para todos los fines, incluido el uso personal, comercial y sin fines de lucro. También ofrece un [complemento comercial de sincronización](https://obsidian.md/sync) con aplicaciones móviles en iOS y Android (consulta los [precios](https://obsidian.md/pricing)).

Inicias Obsidian con `Super + Shift + O`. Para que siga tu tema de Omarchy, selecciona el tema Omarchy en _Appearance > Themes_ dentro de la aplicación.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) es un paquete de oficina completo con procesador de textos, hoja de cálculo, presentaciones, aplicación de dibujo y más. Es compatible con archivos de Microsoft Office, así que es una excelente manera de poder abrir esos documentos de Word.

Inicias LibreOffice a través del menú de Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) es la aplicación de presentaciones propia de Omarchy. Tu presentación es un solo archivo de Markdown con sus imágenes y videos junto a él: escribe cada diapositiva debajo de una vista previa en vivo, arrastra las diapositivas para ordenarlas, luego presenta en pantalla completa o exporta a PDF y PowerPoint. Incluso adopta tu tema de Omarchy.

![Hype editando una diapositiva, con miniaturas de diapositivas a la izquierda y el Markdown de la diapositiva debajo de la vista previa](images/guis-hype.webp)

Inicias Hype a través del menú de Omarchy (`Super + Space`). Presiona `?` dentro de la aplicación para ver todos los atajos de teclado.

### Signed

[Signed](https://github.com/omacom/signed) es la forma propia de Omarchy de firmar PDF y llenarlos. Coloca tu firma guardada, texto y la fecha de hoy en cualquier lugar de una página, luego guarda una copia firmada junto al original. Consulta [Llenar PDF](21-filling-out-pdfs.md) para saber cómo.

![Signed con un contrato de renta llenado con fechas y una firma](images/guis-signed.webp)

Inicias Signed a través del menú de Omarchy (`Super + Space`), o abre un PDF con él desde el administrador de archivos.

## Imágenes, video y música

### Omaview

[Omaview](https://github.com/omacom/omaview) es el visor de imágenes y reproductor multimedia propio de Omarchy: una ventana para tus fotos, videos y música. Abre una foto y las teclas de flecha avanzan por el resto de su carpeta, `N` y `P` lo hacen para cualquier cosa, y `Ctrl + M` muestra toda la carpeta como una cuadrícula. También muestra fotos HEIC, AVIF y JPEG XL, y retoma donde lo dejaste en cualquier contenido largo.

![Omaview mostrando una carpeta de imágenes como una cuadrícula de miniaturas](images/guis-omaview.webp)

Presiona `F` para pantalla completa, `E` para editar una imagen en Omasnap o recortar un video en Omacut, `Ctrl + P` para imprimir una imagen, y `Delete` para mover un archivo a la Papelera (`Ctrl + Z` lo trae de vuelta). Presiona `?` dentro de la aplicación para ver todos los atajos de teclado.

Inicias Omaview como _Media Viewer_ a través del menú de Omarchy (`Super + Space`), o simplemente haz doble clic en una imagen, un video o una canción en el administrador de archivos.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) es el recortador de video propio de Omarchy. Cuando lo único que necesitas es cortar el inicio y el final de un clip, supera a abrir un editor de video completo.

Inicias Omacut a través del menú de Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) es la grabadora de webcam propia de Omarchy. Elige tu cámara y micrófono una vez, luego presiona `Space` para grabar, y otra vez para pausar y reanudar la misma toma. Siempre graba a la resolución más alta de tu cámara, con un medidor de micrófono en vivo para que puedas revisar tus niveles antes de empezar.

Detén la toma y se abre de inmediato en un editor integrado. Haz doble clic en un clip para dividirlo, arrastra los controles para recortar cada pieza, y elimina las partes que no quieres. Luego guárdalo como un MP4. Tu grabación original se conserva hasta que la descartes, así que siempre puedes volver y cortarla de otra manera.

Inicias Monologue a través del menú de Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) crea imágenes, clips de video y canciones en tu propia computadora con los [modelos locales](32-ai.md#local-models) de Omarchy. Describe una imagen y mírala aparecer, luego cámbiala diciendo qué debe cambiar.

![Fantasi mostrando una imagen generada con resultados anteriores a un lado](images/guis-fantasi.webp)

Inicias Fantasi a través del menú de Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) reproduce música sin fin en el género que elijas, creada en tu propia computadora por el modelo de música local.

![Flowtunes reproduciendo una melodía lo-fi con una forma de onda y controles de reproducción](images/guis-flowtunes.webp)

Inicias Flowtunes a través del menú de Omarchy (`Super + Space`).

## Compartir y mensajería

### LocalSend

[LocalSend](https://localsend.org/) te permite enviar archivos a otros dispositivos en la misma red que ejecuten la aplicación, como AirDrop de Apple. Sin embargo, es multiplataforma, así que puedes enviar archivos hacia y desde Windows, macOS, Android, iOS y, por supuesto, Linux.

Puedes abrir el menú Share con `Super + Ctrl + S` o en _Trigger > Share_ en el menú de Omarchy. Te da cuatro opciones:

- **Clipboard** envía lo que hayas copiado como un archivo de texto. Ideal para pasar un enlace o un fragmento a tu teléfono sin enviarte un correo a ti mismo.
- **File** abre un selector de archivos donde puedes seleccionar varios a la vez.
- **Folder** envía un directorio completo.
- **Receive** abre LocalSend propiamente para que otro dispositivo pueda enviarte algo.

Lo mismo funciona desde la terminal con `omarchy share clipboard`, `omarchy share file [path]` y `omarchy share folder [path]`. Deja la ruta fuera y obtienes el selector.

También puedes enviar directamente desde el administrador de archivos: haz clic derecho en cualquier selección en Files y compártela con LocalSend.

El firewall de Omarchy está cerrado de forma predeterminada excepto por el puerto de LocalSend, así que esto funciona desde el primer momento en una instalación nueva. Consulta [seguridad](49-security.md).

### Signal

[Signal](https://signal.org/) es el pionero de la mensajería con cifrado de extremo a extremo, y una excelente opción de comunicación para cualquiera que prefiera no pasar por uno de los grandes conglomerados tecnológicos.

Inicias Signal con `Super + Shift + G`. No forma parte de la instalación base, así que la primera vez que presiones eso, Omarchy te ofrecerá instalarlo por ti (también está en _Install > Service_ en el menú de Omarchy).

## Utilidades y juegos

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) es la calculadora propia de Omarchy, que se abre en una ventana flotante.

Inicias Omacalc con `Super + Shift + Q` (o la tecla de calculadora, si tu teclado tiene una).

### Aether

[Aether](https://github.com/bjarneo/aether) es una aplicación de temas que puede extraer colores de una imagen de fondo y convertirlos en un tema completo y cohesivo. Es la forma más fácil de [crear tu propio tema](43-making-your-own-theme.md).

Inicias Aether a través del menú de Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, en el menú de Omarchy (`Super + Space`), es donde viven los jueguitos de Omarchy. Cada uno es una sola página web que sigue tu tema:

![El iniciador de Game Vibes con Cards seleccionado y más juegos a la derecha](images/guis-game-vibes.webp)

- **Checkmate** es un juego de ajedrez en 3D contra un amigo o el oponente integrado.
- **Cards** es solitario Klondike.
- **Death Wish** es un juego de plataformas de precisión de píxel con diez cuartos llenos de púas y sierras.
- **Neon Swarm** es un shooter arcade.

Game Vibes se abre en pantalla completa: `Super + F` lo convierte en ventana, y `Super + W` lo cierra.

| Tecla | Función |
| --- | --- |
| Flechas y `Return` | Elegir un juego |
| `Esc` desde la pantalla de título de un juego, o `Q` mientras está en pausa | Volver a la lista |
| `N` en la lista | Iniciar un juego nuevo con tu [agente](32-ai.md) |
| `V` en un juego | Abrirlo con el chat del agente al lado y seguir trabajando en él en vivo |

Los juegos que creas con un agente también aparecen aquí: elige _Make something cool > Game_ en el panel de agentes y describe uno, o nombra un juego que ya esté en Game Vibes para seguir trabajando en él. El agente lo copia en `~/Games/vibes`, donde es tuyo para cambiarlo, y lo abre cuando termina. Puedes hacer esa copia tú mismo con `omarchy games vibes copy <game>`.

Un juego que alguien más comparte se instala como un tema: elige _Install > Gaming > Game Vibes_ y pega su dirección de git, o ejecuta `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ quita uno de nuevo, y _Update > Game Vibes Games_ obtiene las versiones nuevas. Los juegos usan la copia de three.js que viene con Omarchy, así que se juegan sin conexión.
