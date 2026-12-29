# Crea tu propio tema

Un tema es una carpeta en `~/.config/omarchy/themes`. Su corazón es un archivo de colores, `colors.toml`, que Omarchy convierte en configuraciones a juego para cada app a la que le aplica un tema. Mientras tu tema esté dentro de esa carpeta, queda incluido en el menú de selección de temas.

Hay tres formas de crear uno:

- **Con un agente.** Elige _Vibe Studios > Theme_ en el panel de agentes, abre Theme Studio desde el lanzador de aplicaciones o ejecuta `omarchy studio theme`, y describe un estilo, un ambiente o un lugar. Theme Studio dibuja el tema como un escritorio mientras tu agente trabaja en él. Haz clic en el escritorio para ver el menú y los paneles, y otra vez para ver solo el fondo de pantalla, cambia tú mismo cualquier color o fondo de pantalla y presiona _Apply theme_ cuando te guste. Marca _A full theme_ para obtener uno con todo lo que un tema puede contener: claro y oscuro, esquinas de las ventanas, espacios y bordes, animaciones, terminales transparentes, menús, cursores y logotipos. _In this theme_ muestra lo que un tema tiene y agrega lo que le falta, así que uno simple puede crecer después.
- **A mano.** Copia uno de los temas existentes como base (busca en `/usr/share/omarchy/themes`), y luego ajústalo a tu gusto.
- **Con Aether.** La aplicación incluida Aether te permite crear un nuevo tema usando una GUI muy agradable para jugar con los colores y buscar fondos. Iníciala desde la cuadrícula de aplicaciones con `Super + Alt + Space`.

### A qué le aplica un tema `colors.toml`

El archivo principal que tienes que ajustar es `colors.toml`. Define el conjunto de colores que se usa para generar las configuraciones de:

- Todo el shell de Omarchy (barra superior, menú, notificaciones, OSD y pantalla de bloqueo) y Hyprland
- La terminal (Foot/Alacritty/Ghostty/Kitty) y btop
- Chrome y otros navegadores Chromium
- Neovim, Helix, VSCode y Obsidian
- Las apps Qt, los íconos de las aplicaciones, el método de entrada y el selector para compartir pantalla
- La retroiluminación del teclado
- Varias herramientas de IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Modo claro

Si vas a crear un tema en modo claro, coloca `mode = "light"` al principio de tu `colors.toml`. Así se emparejará automáticamente con el modo claro en todas las apps. (También funciona soltar un archivo vacío llamado `light.mode` en la raíz de tu tema).

### Pantallas de arranque e inicio de sesión

La pantalla que pide la contraseña del disco al arrancar y la pantalla de inicio de sesión dibujan el logotipo de Omarchy en el color `accent` de tu tema sobre su `background`, con el campo de contraseña en su `foreground` y `red` para una contraseña incorrecta. No hay nada extra que enviar para ellas, pero un tema puede hacerlo: un `splash/unlock.png` ocupa el lugar del logotipo, y un `splash/shutdown.png`, el ícono de la pantalla de apagado. Las imágenes pequeñas de hasta 320 por 200 píxeles se tratan como pixel art y se amplían en pasos enteros; las imágenes más grandes se renderizan sin problemas a resolución completa (hasta 1920 por 1200 para el desbloqueo y 960 por 540 para el apagado). Un `unlock.png` o `preview-unlock.png` junto a `colors.toml` no se usa. En las Mac con Apple Silicon, la pantalla de contraseña del disco conserva el aspecto predeterminado de Omarchy sin importar el tema.

### Sonido de inicio

Un tema puede recibirte con un sonido cuando inicias sesión. Agrega un `startup.mp3`, `startup.ogg` o `startup.wav` de unos dos segundos a la raíz de tu tema; lo que pase de dos segundos y medio se corta. Los sonidos de inicio están desactivados hasta que los activas en _Appearance > Sounds > Startup_, donde también se reproduce el sonido del tema actual para que puedas escucharlo. Para escucharlo de nuevo, ejecuta `omarchy theme startup sound play`.

### Íconos, cursores, un protector de pantalla y fuentes

Un tema puede ir más allá de los colores y traer los suyos propios de cada cosa. Se muestran mientras tu tema está activo, y lo que cada quien había elegido por su cuenta regresa con el siguiente:

- `icons/` guarda íconos de aplicaciones, organizados como [un conjunto de íconos](39-themes.md).
- `cursors/` guarda cursores del mouse, organizados como un conjunto de cursores.
- `screensaver/` guarda un `screensaver.mp4` que se repite, o un shader `screensaver.frag` para que lo dibuje la tarjeta gráfica.
- `fonts/` guarda fuentes para la barra, los menús y las notificaciones. `family`, el nombre de la fuente, y `file`, su archivo en la carpeta, eligen una: bajo `[font]` en `shell.toml` para un tema con un `colors.toml`, o bajo `[shell.font]` para uno con un `theme.toml`, que contiene todo el tema y ocupa el lugar de `colors.toml`. La terminal conserva la fuente que cada quien eligió, a menos que un `theme.toml` tenga un `font` bajo `[terminal]`.

### Aplicar temas a apps que Omarchy no cubre

Si usas una app que no está en la lista anterior, puedes enseñarle a Omarchy a aplicarle un tema tú mismo con una plantilla. Suelta un archivo en `~/.config/omarchy/themed/` con el nombre de la configuración que genera más una extensión `.tpl`, y escribe la configuración con `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` a `{{ color15 }}` y el resto de la paleta como marcadores. Cada vez que cambias de tema, el archivo se regenera con los colores de ese tema.

En esa carpeta hay un `alacritty.toml.tpl.sample` totalmente comentado para que lo copies. Enumera todas las variables que puedes usar, además de los modificadores `_strip` y `_rgb` para las apps que quieren sus colores sin el `#` o como RGB decimal. Tus plantillas tienen prioridad sobre las de Omarchy, así que también puedes usar esto para anular cómo se le aplica un tema a una app integrada.

### Distribuir tu tema

Para compartir tu tema, súbelo a un servidor git público, como GitHub. Luego la gente puede instalarlo usando _Appearance > Theme > Install_ en el menú de Omarchy (`Super + Space`) con esa URL.

Nombra el repo `omarchy-[themename]-theme`, y el tema se mostrará correctamente solo como `[themename]` en el menú de selección de temas después de la instalación. Ese `[themename]` se convierte en el nombre del directorio del tema, así que hay reglas para él:

- Debe empezar con una letra, un dígito o un guion bajo.
- El resto puede contener letras, dígitos, `.`, `_`, `+` y `-`.
- Las mayúsculas se convierten a minúsculas por ti.
- Cualquier otra cosa, como un espacio, una comilla o un carácter no inglés, se rechaza al momento de la instalación.

Así que `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` y `omarchy-c++-theme` se instalan sin problemas.

Puedes hacer que tu tema se agregue a [la página de temas extra](https://omarchy.org/themes/) enviando un pull request al [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Lo que puede contener un tema instalado

Instalar el tema de alguien más debería cambiar el aspecto de tu escritorio, nunca lo que ejecuta. Así que Omarchy trata los dos tipos de tema de forma distinta:

- **Un tema que escribes tú mismo** en `~/.config/omarchy/themes` puede contener lo que quieras. Es tu máquina y tu archivo, y Omarchy aplica todo.
- **Un tema instalado desde el repo de otra persona** con `omarchy theme install` conserva todo lo que es color y pierde el puñado de archivos que ejecutarían código en tu máquina.

Qué se elimina de un tema instalado, y por qué:

| Archivo | Por qué se elimina |
| --- | --- |
| Cualquier archivo `.lua` | El `hyprland.lua` de un tema es Lua que tu compositor ejecuta al iniciar sesión |
| Las configuraciones de terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Una configuración de terminal nombra el programa que inicia tu terminal |
| `vscode.json` | Nombra una extensión de VSCode para instalar |

A menos que el tema tenga un `theme.toml`, todo lo demás sigue funcionando exactamente como lo escribió el autor del tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, los fondos, las vistas previas y cualquier ícono, cursor, protector de pantalla y fuente se conservan. Solo lo que se eliminó se regenera a partir de `colors.toml` en tu máquina. Así que, si vas a distribuir un tema, no lo construyas alrededor de esos archivos. Pon el mismo aspecto en un `theme.toml` y funcionará para todos los que lo instalen.

Omarchy distingue los dos tipos según si el tema tiene su propio repo git dentro de él, que es lo que `omarchy theme install` deja atrás cuando clona.

## Un solo archivo para todo el tema

Un `theme.toml` puede contener todo: los colores, qué tan transparentes son las terminales, la distribución de las ventanas, los espacios, las esquinas, las sombras, las animaciones, las barras de título y los marcos de las imágenes, la barra, el menú y los paneles, los cursores del mouse y el logotipo en About. También puede organizar la barra, el dock y los íconos en el escritorio, y los tuyos regresan cuando cambias a otro tema. Entonces solo las imágenes quedan junto a él, y los archivos anteriores se ignoran. También puede contener una versión clara y una oscura del tema:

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

Cambia entre ellas con `omarchy theme mode light` y `omarchy theme mode dark`. [Todos los ajustes están enumerados aquí](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
