# Cómo crear tu propio tema

Un tema es una carpeta en `~/.config/omarchy/themes`. Su corazón es un solo archivo de colores, `colors.toml`, que Omarchy convierte en configuraciones a juego para cada aplicación a la que le aplica un tema. Mientras tu tema esté dentro de esa carpeta, aparecerá en el menú de selección de temas.

Hay tres maneras de crear uno:

- **Con un agente.** Elige _Vibe Studios > Theme_ en el panel de agentes, abre Theme Studio desde el lanzador de aplicaciones o ejecuta `omarchy studio theme`, y describe un aspecto, un estado de ánimo o un lugar. Theme Studio dibuja el tema como un escritorio mientras tu agente trabaja en él. Haz clic en el escritorio para ver el menú y los paneles, y otra vez para ver solo el fondo de pantalla, cambia tú mismo cualquier color o fondo de pantalla, y pulsa _Apply theme_ cuando te guste. Marca _A full theme_ para obtener uno con todo lo que un tema puede incluir: claro y oscuro, esquinas de las ventanas, espacios y bordes, animaciones, terminales con transparencia, menús, cursores y logotipos. _In this theme_ muestra lo que ya tiene un tema y agrega lo que le falta, para que uno sencillo pueda crecer después.
- **A mano.** Copia uno de los temas existentes como base (busca en `/usr/share/omarchy/themes`) y luego ajústalo a tu gusto.
- **Con Aether.** La aplicación Aether, ya incluida, te permite crear un tema nuevo con una bonita interfaz gráfica para jugar con los colores y buscar fondos. Ábrela desde la cuadrícula de aplicaciones con `Super + Alt + Space`.

### A qué le aplica un tema `colors.toml`

El archivo principal que tienes que ajustar es `colors.toml`. Define el conjunto de colores que se usa para generar las configuraciones de:

- Todo el shell de Omarchy (barra superior, menú, notificaciones, OSD y pantalla de bloqueo) y Hyprland
- La terminal (Foot/Alacritty/Ghostty/Kitty) y btop
- Chrome y otros navegadores Chromium
- Neovim, Helix, VSCode y Obsidian
- Las aplicaciones Qt, los iconos de las aplicaciones, el método de entrada y el selector para compartir pantalla
- La retroiluminación del teclado
- Varias herramientas de IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Modo claro

Si estás creando un tema en modo claro, establece `mode = "light"` al principio de tu `colors.toml`. Así se emparejará automáticamente con el modo claro en todas las aplicaciones. (También funciona si dejas un archivo vacío llamado `light.mode` en la raíz de tu tema.)

### Pantallas de arranque e inicio de sesión

La pantalla que pide la contraseña del disco al arrancar y la pantalla de inicio de sesión dibujan el logotipo de Omarchy en el color `accent` de tu tema sobre su `background`, con el campo de la contraseña en su `foreground` y `red` para una contraseña incorrecta. No hay nada extra que debas incluir para ellas, pero un tema sí puede hacerlo: un `splash/unlock.png` ocupa el lugar del logotipo, y un `splash/shutdown.png`, el del icono de la pantalla de apagado. Las imágenes pequeñas de hasta 320 por 200 píxeles se tratan como pixel art y se amplían por pasos enteros; las imágenes más grandes se muestran sin problemas a resolución completa (hasta 1920 por 1200 para el desbloqueo y 960 por 540 para el apagado). Para que una se mueva, agrega sus siguientes fotogramas junto a ella como `unlock-2.png`, `unlock-3.png` y así sucesivamente (o `shutdown-2.png`), hasta 16 del mismo tamaño: la imagen de desbloqueo se reproduce mientras se desbloquea el disco, y la de apagado, hasta que la máquina se apaga. Un `unlock.png` o `preview-unlock.png` junto a `colors.toml` no se usa. En las Mac con Apple Silicon, la pantalla de la contraseña del disco mantiene el aspecto predeterminado de Omarchy sea cual sea el tema.

### Sonido de inicio

Un tema puede recibirte con un sonido cuando inicias sesión. Agrega un `startup.mp3`, `startup.ogg` o `startup.wav` de unos dos segundos a la raíz de tu tema; todo lo que pase de dos segundos y medio se cortará. Los sonidos de inicio están desactivados hasta que los activas en _Appearance > Sounds > Startup_, donde también se reproduce el sonido del tema actual para que puedas escucharlo. Para escucharlo de nuevo, ejecuta `omarchy theme startup sound play`.

### Iconos, cursores, un protector de pantalla y fuentes

Un tema puede ir más allá de los colores y traer los suyos propios de cada cosa. Se muestran mientras tu tema está activo, y lo que cada quien había elegido por su cuenta regresa con el siguiente:

- `icons/` contiene iconos de aplicaciones, organizados como [un conjunto de iconos](39-themes.md). Para usar un conjunto que Omarchy ya tiene, nómbralo en `theme.toml` en su lugar: `name = "Cutout"` bajo `[icons]`. Si tienes ambos, tus iconos van encima de ese conjunto.
- `cursors/` contiene cursores del mouse, organizados como un conjunto de cursores.
- `screensaver/` contiene un `screensaver.mp4` que se repite en bucle, o un shader `screensaver.frag` para que lo dibuje la tarjeta gráfica.
- `fonts/` contiene fuentes para la barra, los menús y las notificaciones. `family`, el nombre de la fuente, y `file`, su archivo dentro de la carpeta, sirven para elegir una: bajo `[font]` en `shell.toml` si es un tema con un `colors.toml`, o bajo `[shell.font]` si es uno con un `theme.toml`, que contiene todo el tema y ocupa el lugar de `colors.toml`. La terminal conserva la fuente que cada quien eligió, a menos que un `theme.toml` tenga un `font` bajo `[terminal]`.

### Aplicar temas a aplicaciones que Omarchy no cubre

Si usas una aplicación que no está en la lista de arriba, tú mismo puedes enseñarle a Omarchy a aplicarle un tema con una plantilla. Deja un archivo en `~/.config/omarchy/themed/` con el nombre de la configuración que genera más la extensión `.tpl`, y escribe la configuración usando `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` a `{{ color15 }}` y el resto de la paleta como marcadores. Cada vez que cambias de tema, el archivo se regenera con los colores de ese tema.

En esa carpeta hay un `alacritty.toml.tpl.sample` totalmente comentado para que lo copies. Enumera todas las variables que puedes usar, más los modificadores `_strip` y `_rgb` para las aplicaciones que quieren sus colores sin el `#` o como RGB decimal. Tus plantillas tienen prioridad sobre las de Omarchy, así que también puedes usarlas para cambiar cómo se aplica el tema a una aplicación integrada.

### Cómo distribuir tu tema

Para compartir tu tema, súbelo a un servidor git público, como GitHub. Luego la gente podrá instalarlo usando _Appearance > Theme > Install_ en el menú de Omarchy (`Super + Space`) con esa URL.

Nombra el repositorio `omarchy-[themename]-theme`, y el tema se mostrará correctamente solo como `[themename]` en el menú de selección de temas después de instalarlo. Ese `[themename]` se convierte en el nombre del directorio del tema, así que hay reglas para él:

- Debe empezar con una letra, un dígito o un guion bajo.
- El resto puede contener letras, dígitos, `.`, `_`, `+` y `-`.
- Las mayúsculas se convierten a minúsculas por ti.
- Cualquier otra cosa, como un espacio, una comilla o un carácter no inglés, se rechaza al momento de instalar.

Así que `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` y `omarchy-c++-theme` se instalan sin problema.

Puedes hacer que tu tema se agregue a [la página de temas extra](https://omarchy.org/themes/) enviando un pull request al [repositorio omarchy-site](https://github.com/omacom-io/omarchy-site).

### Qué puede contener un tema instalado

Instalar el tema de alguien más debe cambiar cómo se ve tu escritorio, nunca lo que ejecuta. Por eso Omarchy trata de forma distinta a los dos tipos de tema:

- **Un tema que escribes tú mismo** en `~/.config/omarchy/themes` puede contener lo que quieras. Es tu máquina y tu archivo, y Omarchy lo aplica todo.
- **Un tema instalado desde el repositorio de otra persona** con `omarchy theme install` conserva todo lo que es color y pierde el puñado de archivos que ejecutarían código en tu máquina.

Qué se elimina de un tema instalado, y por qué:

| Archivo | Por qué se elimina |
| --- | --- |
| Cualquier archivo `.lua` | El `hyprland.lua` de un tema es Lua que tu compositor ejecuta al iniciar sesión |
| Las configuraciones de la terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Una configuración de terminal nombra el programa que inicia tu terminal |
| `vscode.json` | Nombra una extensión de VSCode para instalar |

A menos que el tema tenga un `theme.toml`, todo lo demás sigue funcionando exactamente como lo escribió el autor del tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, los fondos, las vistas previas y cualquier icono, cursor, protector de pantalla y fuente se conservan. Solo lo que se eliminó se regenera desde `colors.toml` en tu máquina. Así que, si vas a distribuir un tema, no lo construyas alrededor de esos archivos. Pon ese mismo aspecto en un `theme.toml` y funcionará para todos los que lo instalen.

Omarchy distingue ambos tipos según si el tema tiene su propio repositorio git dentro, que es lo que `omarchy theme install` deja atrás cuando lo clona.

## Un solo archivo para todo el tema

Un `theme.toml` puede contenerlo todo: los colores, qué tanta transparencia tienen las terminales, la disposición de las ventanas, los espacios, las esquinas, las sombras, las animaciones, las barras de título y los marcos de las imágenes, la barra, el menú y los paneles, los cursores del mouse y el logotipo de About. También puede organizar la barra, el dock y los iconos en el escritorio, y los tuyos regresan cuando cambias a otro tema. Entonces solo quedan las imágenes junto a él, y los archivos antiguos se ignoran. También puede contener una versión clara y una oscura del tema:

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

Cambia entre ellas con `omarchy theme mode light` y `omarchy theme mode dark`. [Aquí está la lista de todos los ajustes](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
