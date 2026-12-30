# Crea tu propio tema

Un tema es una carpeta en `~/.config/omarchy/themes`. Su corazón es un archivo de colores, `colors.toml`, que Omarchy convierte en configuraciones a juego para cada app a la que le da tema. Mientras tu tema esté dentro de esa carpeta, aparecerá en el menú de selección de temas.

Hay tres formas de crear uno:

- **Con un agente.** Elige _Vibe Studios > Tema_ en el panel de agentes, abre Theme Studio desde el lanzador de apps o ejecuta `omarchy studio theme`, y describe un aspecto, un ambiente o un lugar. Theme Studio dibuja el tema como un escritorio mientras tu agente trabaja en él. Haz clic en el escritorio para ver el menú y los paneles, y otra vez para ver solo el fondo de pantalla, cambia tú mismo cualquier color o fondo de pantalla y presiona _Aplicar tema_ cuando te guste. Marca _Un tema completo_ para obtener uno con todo lo que un tema puede contener: claro y oscuro, esquinas de las ventanas, espacios y bordes, animaciones, terminales transparentes, menús, cursores y logotipos. _En este tema_ muestra qué tiene un tema y agrega lo que le falta, así que uno simple puede crecer después.
- **A mano.** Copia uno de los temas existentes como base (busca en `/usr/share/omarchy/themes`) y luego ajústalo a tu gusto.
- **Con Aether.** La aplicación Aether incluida te permite crear un tema nuevo con una GUI muy agradable para jugar con los colores y buscar fondos. Ábrela desde la cuadrícula de apps con `Super + Alt + Space`.

### Qué abarca colors.toml

El archivo principal que tienes que ajustar es `colors.toml`. Define el conjunto de colores que se usa para generar configuraciones para:

- Todo el shell de Omarchy (barra superior, menú, notificaciones, OSD y pantalla de bloqueo) y Hyprland
- La terminal (Foot/Alacritty/Ghostty/Kitty) y btop
- Chrome y otros navegadores Chromium
- Neovim, Helix, VSCode y Obsidian
- Apps Qt, los iconos de las apps, el método de entrada y el selector para compartir pantalla
- La retroiluminación del teclado
- Varias herramientas de IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Modo claro

Si vas a crear un tema en modo claro, establece `mode = "light"` al principio de tu `colors.toml`. Así se emparejará automáticamente con el modo claro en todas las apps. (También funciona dejar un archivo vacío llamado `light.mode` en la raíz de tu tema).

### Pantallas de arranque e inicio de sesión

La pantalla que pide la contraseña del disco al arrancar y la pantalla de inicio de sesión dibujan el logotipo de Omarchy en el color `accent` de tu tema sobre su `background`, con el campo de contraseña en su `foreground` y `red` para una contraseña incorrecta. No hay nada extra que incluir para ellas, pero un tema puede: un `splash/unlock.png` toma el lugar del logotipo, y un `splash/shutdown.png` el del icono de la pantalla de apagado. Las imágenes pequeñas de hasta 320 por 200 píxeles se tratan como pixel art y se amplían en pasos enteros; las imágenes más grandes se renderizan con suavidad a resolución completa (hasta 1920 por 1200 para desbloqueo y 960 por 540 para apagado). Para hacer que una se mueva, agrega sus siguientes fotogramas junto a ella como `unlock-2.png`, `unlock-3.png` y así sucesivamente (o `shutdown-2.png`), hasta 16 del mismo tamaño: la imagen de desbloqueo se reproduce mientras se desbloquea el disco, y la de apagado hasta que el equipo se apaga. Un `unlock.png` o un `preview-unlock.png` junto a `colors.toml` no se usa. En Macs con Apple Silicon, la pantalla de contraseña del disco mantiene el aspecto predeterminado de Omarchy sea cual sea el tema.

### Sonido de inicio

Un tema puede recibirte con un sonido cuando inicias sesión. Agrega un `startup.mp3`, `startup.ogg` o `startup.wav` de unos dos segundos a la raíz de tu tema; todo lo que pase de dos segundos y medio se corta. Los sonidos de inicio están desactivados hasta que los activas en _Apariencia > Sonidos > Inicio_, que también reproduce el sonido del tema actual para que puedas escucharlo. Para escucharlo de nuevo, ejecuta `omarchy theme startup sound play`.

### Iconos, cursores, un protector de pantalla y fuentes

Un tema puede ir más allá de los colores y traer los suyos propios de cada uno. Se muestran mientras tu tema está activo, y lo que la gente había elegido por su cuenta regresa con el siguiente:

- `icons/` guarda los iconos de las apps, organizados como [un conjunto de iconos](39-themes.md).
- `cursors/` guarda los cursores del mouse, organizados como un conjunto de cursores.
- `screensaver/` guarda un `screensaver.mp4` que se repite en bucle, o un shader `screensaver.frag` para que lo dibuje la tarjeta gráfica.
- `fonts/` guarda las fuentes para la barra, los menús y las notificaciones. `family`, el nombre de la fuente, y `file`, su archivo en la carpeta, eligen una: bajo `[font]` en `shell.toml` para un tema con un `colors.toml`, o bajo `[shell.font]` para uno con un `theme.toml`, que contiene todo el tema y toma el lugar de `colors.toml`. La terminal conserva la fuente que la gente eligió, a menos que un `theme.toml` tenga un `font` bajo `[terminal]`.

### Dar tema a apps que Omarchy no cubre

Si usas una app que no está en la lista de arriba, puedes enseñarle a Omarchy a darle tema tú mismo con una plantilla. Deja un archivo en `~/.config/omarchy/themed/` con el nombre de la configuración que genera más una extensión `.tpl`, y escribe la configuración con `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hasta `{{ color15 }}`, y el resto de la paleta como marcadores de posición. Cada vez que cambias de tema, el archivo se regenera con los colores de ese tema.

Hay un `alacritty.toml.tpl.sample` totalmente comentado en esa carpeta para que copies de él. Enumera todas las variables que puedes usar, además de los modificadores `_strip` y `_rgb` para apps que quieren sus colores sin el `#` o como RGB decimal. Tus plantillas tienen prioridad sobre las propias de Omarchy, así que también puedes usar esto para sobrescribir cómo se le da tema a una app integrada.

### Distribuir tu tema

Para compartir tu tema, ponlo en un servidor git público, como GitHub. Luego la gente puede instalarlo con _Apariencia > Tema > Instalar_ en el menú de Omarchy (`Super + Space`) con esa URL.

Nombra el repositorio `omarchy-[themename]-theme`, y el tema se muestra correctamente como solo `[themename]` en el menú de selección de temas después de la instalación. Ese `[themename]` se convierte en el nombre del directorio del tema, así que hay reglas para él:

- Debe empezar con una letra, un dígito o un guion bajo.
- El resto puede contener letras, dígitos, `.`, `_`, `+` y `-`.
- Las mayúsculas se convierten a minúsculas por ti.
- Cualquier otra cosa, como un espacio, una comilla o un carácter que no sea del inglés, se rechaza al momento de la instalación.

Así que `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` y `omarchy-c++-theme` se instalan sin problema.

Puedes hacer que tu tema se agregue a [la página de temas extra](https://omarchy.org/themes/) enviando un pull request a [el repositorio omarchy-site](https://github.com/omacom-io/omarchy-site).

### Qué puede contener un tema instalado

Instalar el tema de alguien más debería cambiar cómo se ve tu escritorio, nunca qué ejecuta. Así que Omarchy trata los dos tipos de tema de forma distinta:

- **Un tema que escribes tú mismo** en `~/.config/omarchy/themes` puede contener lo que quieras. Es tu equipo y tu archivo, y Omarchy aplica todo.
- **Un tema instalado desde el repositorio de otra persona** con `omarchy theme install` conserva todo lo que es color, y pierde el puñado de archivos que ejecutarían código en tu equipo.

Qué se elimina de un tema instalado, y por qué:

| Archivo | Por qué se elimina |
| --- | --- |
| Cualquier archivo `.lua` | El `hyprland.lua` de un tema es Lua que tu compositor ejecuta al iniciar sesión |
| Las configuraciones de la terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Una configuración de terminal nombra el programa que inicia tu terminal |
| `vscode.json` | Nombra una extensión de VSCode para instalar |

A menos que el tema tenga un `theme.toml`, todo lo demás sigue funcionando exactamente como lo escribió el autor del tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, los fondos, las vistas previas y cualquier icono, cursor, protector de pantalla y fuente se conservan todos. Solo lo que se eliminó se regenera desde `colors.toml` en tu equipo. Así que, si vas a distribuir un tema, no lo construyas alrededor de esos archivos. Pon los mismos aspectos en un `theme.toml` en su lugar, y funcionarán para todos los que lo instalen.

Omarchy distingue los dos tipos según si el tema tiene su propio repositorio git dentro, que es lo que `omarchy theme install` deja atrás cuando clona.

## Un solo archivo para todo el tema

Un `theme.toml` puede contener todo: los colores, qué tan transparentes son las terminales, la disposición de las ventanas, los espacios, las esquinas, las sombras, las animaciones, las barras de título y los marcos de las imágenes, la barra, el menú y los paneles, los cursores del mouse y el logotipo en Acerca de. También puede organizar la barra, el dock y los iconos en el escritorio, y los tuyos regresan cuando cambias a otro tema. Entonces solo las imágenes quedan junto a él, y los archivos anteriores se ignoran. También puede contener una versión clara y una oscura del tema:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Cambia entre ellos con `omarchy theme mode light` y `omarchy theme mode dark`. [Todos los ajustes están listados aquí](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
