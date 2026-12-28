# Creando tu propio tema

Un tema es una carpeta en `~/.config/omarchy/themes`. Su corazón es un archivo de colores, `colors.toml`, que Omarchy convierte en configuraciones coincidentes para cada app que tematiza. Mientras tu tema esté dentro de esa carpeta, está incluido en el menú de selección de temas.

Hay tres formas de crear uno:

- **Con un agente.** Elige _Vibe Studios > Theme_ en el panel de agentes, abre Theme Studio desde el lanzador de apps, o ejecuta `omarchy studio theme`, y describe un aspecto, un estado de ánimo o un lugar. Theme Studio dibuja el tema como un escritorio mientras tu agente trabaja en él. Haz clic en el escritorio para ver el menú y los paneles, y de nuevo para ver solo el fondo de pantalla, cambia cualquier color o fondo de pantalla tú mismo, y presiona _Apply theme_ cuando te guste. Marca _A full theme_ para obtener uno con todo lo que un tema puede contener: claro y oscuro, esquinas de ventana, espacios y bordes, animaciones, terminales transparentes, menús, cursores y logotipos. _In this theme_ muestra lo que tiene un tema y agrega lo que le falta, así que uno simple puede crecer después.
- **A mano.** Copia uno de los temas existentes como base (busca en `/usr/share/omarchy/themes`), luego ajústalo a tu gusto.
- **Con Aether.** La aplicación Aether incluida te permite crear un tema nuevo usando una encantadora GUI para jugar con los colores y buscar fondos. Iníciala desde la cuadrícula de apps con `Super + Alt + Space`.

### Qué tematiza colors.toml

El archivo principal que tienes que ajustar es `colors.toml`. Define el conjunto de colores que se usa para generar configuraciones para:

- Toda la shell de Omarchy (barra superior, menú, notificaciones, OSD y pantalla de bloqueo) y Hyprland
- La terminal (Foot/Alacritty/Ghostty/Kitty) y btop
- Chrome y otros navegadores Chromium
- Neovim, Helix, VSCode y Obsidian
- Apps Qt, los iconos de apps, el método de entrada y el selector de compartir pantalla
- La retroiluminación del teclado
- Varias herramientas de IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Modo claro

Si estás creando un tema en modo claro, establece `mode = "light"` en la parte superior de tu `colors.toml`. Luego se emparejará automáticamente con el modo claro para todas las apps. (Dejar un archivo vacío llamado `light.mode` en la raíz de tu tema también funciona.)

### Pantallas de arranque e inicio de sesión

La pantalla que pide la contraseña de la unidad al arrancar, y la pantalla de inicio de sesión, dibujan el logotipo de Omarchy en el color `accent` de tu tema sobre su `background`, con el campo de contraseña en su `foreground` y `red` para una contraseña incorrecta. No hay nada extra que enviar para ellas, pero un tema puede: un `splash/unlock.png` toma el lugar del logotipo, y un `splash/shutdown.png` el icono de la pantalla de apagado. Dibújalos como pixel art de hasta 320 por 200 píxeles y 16 colores. Los más grandes se reducen a eso. Un `unlock.png` o `preview-unlock.png` junto a `colors.toml` no se usa. En Mac con Apple Silicon, la pantalla de contraseña de la unidad conserva el aspecto predeterminado de Omarchy sea cual sea el tema.

### Sonido de inicio

Un tema puede saludarte con un sonido cuando inicias sesión. Agrega un `startup.mp3`, `startup.ogg` o `startup.wav` de unos dos segundos a la raíz de tu tema; cualquier cosa que pase de dos segundos y medio se corta. Los sonidos de inicio están desactivados hasta que los activas en _Appearance > Sounds > Startup_, que también reproduce el sonido del tema actual para que puedas escucharlo. Para escucharlo de nuevo, ejecuta `omarchy theme startup sound play`.

### Iconos, cursores, un protector de pantalla y fuentes

Un tema puede ir más allá de los colores y traer los suyos propios de cada uno. Se muestran mientras tu tema está activo, y lo que la gente había elegido vuelve con el siguiente:

- `icons/` contiene iconos de apps, organizados como [un conjunto de iconos](39-themes.md).
- `cursors/` contiene cursores del mouse, organizados como un conjunto de cursores.
- `screensaver/` contiene un `screensaver.mp4` que se reproduce en bucle, o un shader `screensaver.frag` para que lo dibuje la tarjeta gráfica.
- `fonts/` contiene fuentes para la barra, los menús y las notificaciones. `family`, el nombre de la fuente, y `file`, su archivo en la carpeta, eligen uno: bajo `[font]` en `shell.toml` para un tema con un `colors.toml`, o bajo `[shell.font]` para uno con un `theme.toml`, que contiene todo el tema y toma el lugar de `colors.toml`. La terminal conserva la fuente que la gente eligió, a menos que un `theme.toml` tenga un `font` bajo `[terminal]`.

### Tematizar apps que Omarchy no cubre

Si usas una app que no está en la lista anterior, puedes enseñarle a Omarchy a tematizarla tú mismo con una plantilla. Deja un archivo en `~/.config/omarchy/themed/` nombrado según la configuración que genera más una extensión `.tpl`, y escribe la configuración con `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` a `{{ color15 }}`, y el resto de la paleta como marcadores. Cada vez que cambias de tema, el archivo se regenera con los colores de ese tema.

Hay un `alacritty.toml.tpl.sample` totalmente comentado en esa carpeta para copiar de él. Enumera cada variable que puedes usar, más los modificadores `_strip` y `_rgb` para apps que quieren sus colores sin el `#` o como RGB decimal. Tus plantillas tienen prioridad sobre las propias de Omarchy, así que también puedes usar esto para anular cómo se tematiza una app integrada.

### Distribuir tu tema

Para compartir tu tema, ponlo en un servidor git público, como GitHub. Luego la gente puede instalarlo usando _Appearance > Theme > Install_ en el menú de Omarchy (`Super + Space`) con esa URL.

Nombra el repositorio `omarchy-[themename]-theme`, y el tema se muestra correctamente como solo `[themename]` en el menú de selección de temas después de la instalación. Ese `[themename]` se convierte en el nombre del directorio del tema, así que hay reglas para él:

- Debe comenzar con una letra, un dígito o un guion bajo.
- El resto puede contener letras, dígitos, `.`, `_`, `+` y `-`.
- Las mayúsculas se convierten a minúsculas por ti.
- Cualquier otra cosa, como un espacio, una comilla o un carácter no inglés, se rechaza al momento de la instalación.

Así que `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` y `omarchy-c++-theme` se instalan sin problemas.

Puedes hacer que tu tema se agregue a [la página de temas extra](https://omarchy.org/themes/) enviando un pull request al [repositorio omarchy-site](https://github.com/omacom-io/omarchy-site).

### Qué puede contener un tema instalado

Instalar el tema de alguien más debería cambiar el aspecto de tu escritorio, nunca lo que ejecuta. Así que Omarchy trata los dos tipos de tema de forma diferente:

- **Un tema que escribes tú mismo** en `~/.config/omarchy/themes` puede contener lo que quieras. Es tu máquina y tu archivo, y Omarchy aplica todo.
- **Un tema instalado desde el repositorio de otra persona** con `omarchy theme install` conserva todo lo que es color, y pierde el puñado de archivos que ejecutarían código en tu máquina.

Lo que se descarta de un tema instalado, y por qué:

| Archivo | Por qué se descarta |
| --- | --- |
| Cualquier archivo `.lua` | Un `hyprland.lua` de un tema es Lua que tu compositor ejecuta al iniciar sesión |
| Las configuraciones de terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Una configuración de terminal nombra el programa que inicia tu terminal |
| `vscode.json` | Nombra una extensión de VSCode para instalar |

A menos que el tema tenga un `theme.toml`, todo lo demás sigue funcionando exactamente como lo escribió el autor del tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, los fondos, las vistas previas, y cualquier icono, cursor, protector de pantalla y fuente se conservan todos. Solo lo que se descartó se regenera desde `colors.toml` en tu máquina. Así que si estás distribuyendo un tema, no lo construyas alrededor de esos archivos. Pon los mismos aspectos en un `theme.toml` en su lugar, y funcionan para todos los que lo instalen.

Omarchy distingue los dos tipos según si el tema tiene su propio repositorio git dentro de él, que es lo que `omarchy theme install` deja atrás cuando clona.

## Un archivo para todo el tema

Un `theme.toml` puede contener todo: los colores, qué tan transparentes son las terminales, el diseño de las ventanas, espacios, esquinas, sombras, animaciones, barras de título y marcos de imágenes, la barra, el menú y los paneles, los cursores del mouse y el logotipo en About. También puede organizar la barra, el dock y los iconos en el escritorio, y los tuyos vuelven cuando cambias a otro tema. Luego solo las imágenes quedan junto a él, y los archivos más antiguos se ignoran. También puede contener una versión clara y una oscura del tema:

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

Cambia entre ellos con `omarchy theme mode light` y `omarchy theme mode dark`. [Cada configuración está enumerada aquí](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
