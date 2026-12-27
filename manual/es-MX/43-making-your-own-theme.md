# Crea tu propio tema

Un tema es una carpeta en `~/.config/omarchy/themes`. Su corazón es un archivo de colores, `colors.toml`, que Omarchy convierte en configuraciones que combinan para cada app a la que le aplica un tema. Mientras tu tema esté dentro de esa carpeta, aparecerá en el menú de selección de temas.

Hay tres formas de crear uno:

- **Con un agente.** Elige _Vibe Studios > Tema_ en el panel de agentes, abre Theme Studio desde el lanzador de apps o ejecuta `omarchy studio theme`, y describe un aspecto, un ambiente o un lugar. Theme Studio dibuja el tema como un escritorio mientras tu agente trabaja en él. Haz clic en el escritorio para ver el menú y los paneles, y otra vez para ver solo el fondo de pantalla, cambia tú mismo cualquier color o fondo de pantalla, y pulsa _Aplicar tema_ cuando te guste. Marca _Un tema completo_ para obtener uno con todo lo que un tema puede contener: claro y oscuro, esquinas de las ventanas, huecos y bordes, animaciones, terminales transparentes, menús, cursores y logos. _En este tema_ muestra lo que un tema tiene y agrega lo que le falta, así que uno sencillo puede crecer después.
- **A mano.** Copia uno de los temas existentes como base (busca en `/usr/share/omarchy/themes`), luego ajústalo a tu gusto.
- **Con Aether.** La aplicación Aether incluida te permite crear un tema nuevo con una GUI preciosa para jugar con los colores y buscar fondos. Ábrela desde la cuadrícula de apps con `Super + Alt + Space`.

### A qué le aplica un tema colors.toml

El archivo principal que tienes que ajustar es `colors.toml`. Define el conjunto de colores que se usa para generar configuraciones para:

- Toda la shell de Omarchy (barra superior, menú, notificaciones, OSD y pantalla de bloqueo) y Hyprland
- La terminal (Foot/Alacritty/Ghostty/Kitty) y btop
- Chrome y otros navegadores Chromium
- Neovim, Helix, VSCode y Obsidian
- Las apps Qt, los iconos de las apps, el método de entrada y el selector para compartir pantalla
- La retroiluminación del teclado
- Varias herramientas de IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Modo claro

Si estás creando un tema en modo claro, establece `mode = "light"` en la parte superior de tu `colors.toml`. Entonces se emparejará automáticamente con el modo claro en todas las apps. (También funciona soltar un archivo vacío llamado `light.mode` en la raíz de tu tema).

### Pantallas de arranque e inicio de sesión

La pantalla que pide la contraseña del disco al arrancar y la pantalla de inicio de sesión dibujan el logo de Omarchy con el color `accent` de tu tema sobre su `background`, con el campo de contraseña en su `foreground` y `red` para una contraseña incorrecta. No tienes que incluir nada extra para ellas, y el `unlock.png` o el `preview-unlock.png` de un tema no se usa. En las Mac con Apple Silicon, la pantalla de la contraseña del disco conserva el aspecto predeterminado de Omarchy sea cual sea el tema.

### Sonido de inicio

Un tema puede recibirte con un sonido cuando inicias sesión. Agrega un `startup.mp3`, `startup.ogg` o `startup.wav` de unos dos segundos a la raíz de tu tema; todo lo que pase de dos segundos y medio se corta. Los sonidos de inicio están desactivados hasta que los activas en _Apariencia > Sonidos > Inicio_, que también reproduce el sonido del tema actual para que puedas escucharlo. Para escucharlo otra vez, ejecuta `omarchy theme startup sound play`.

### Iconos, cursores, un protector de pantalla y fuentes

Un tema puede ir más allá de los colores y traer los suyos propios de cada uno. Se muestran mientras tu tema está activo, y lo que cada quien había elegido vuelve con el siguiente:

- `icons/` guarda iconos de apps, organizados como [un conjunto de iconos](39-themes.md).
- `cursors/` guarda cursores del mouse, organizados como un conjunto de cursores.
- `screensaver/` guarda un `screensaver.mp4` que se repite en bucle, o un shader `screensaver.frag` para que lo dibuje la tarjeta gráfica.
- `fonts/` guarda fuentes para la barra, los menús y las notificaciones. `family`, el nombre de la fuente, y `file`, su archivo en la carpeta, eligen una: bajo `[font]` en `shell.toml` para un tema con un `colors.toml`, o bajo `[shell.font]` para uno con un `theme.toml`, que contiene todo el tema y ocupa el lugar de `colors.toml`. La terminal conserva la fuente que cada quien eligió.

### Aplicar temas a apps que Omarchy no cubre

Si usas una app que no está en la lista de arriba, puedes enseñarle a Omarchy a aplicarle un tema tú mismo con una plantilla. Suelta un archivo en `~/.config/omarchy/themed/` con el nombre de la configuración que genera más la extensión `.tpl`, y escribe la configuración con `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` a `{{ color15 }}`, y el resto de la paleta como marcadores. Cada vez que cambias de tema, el archivo se regenera con los colores de ese tema.

En esa carpeta hay un `alacritty.toml.tpl.sample` totalmente comentado para que lo copies. Enumera cada variable que puedes usar, además de los modificadores `_strip` y `_rgb` para apps que quieren sus colores sin el `#` o como RGB decimal. Tus plantillas tienen prioridad sobre las de Omarchy, así que también puedes usar esto para anular cómo se le aplica el tema a una app integrada.

### Distribuir tu tema

Para compartir tu tema, ponlo en un servidor git público, como GitHub. Luego la gente puede instalarlo con _Apariencia > Tema > Instalar_ en el menú de Omarchy (`Super + Space`) con esa URL.

Nombra el repositorio `omarchy-[themename]-theme`, y el tema se mostrará correctamente solo como `[themename]` en el menú de selección de temas después de instalarlo. Ese `[themename]` se convierte en el nombre del directorio del tema, así que hay reglas para él:

- Debe empezar con una letra, un dígito o un guion bajo.
- El resto puede contener letras, dígitos, `.`, `_`, `+` y `-`.
- Las mayúsculas se convierten a minúsculas por ti.
- Cualquier otra cosa, como un espacio, una comilla o un carácter ajeno al inglés, se rechaza al momento de instalar.

Así, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` y `omarchy-c++-theme` se instalan sin problema.

Puedes hacer que tu tema se agregue a [la página de temas extra](https://omarchy.org/themes/) enviando un pull request a [el repositorio omarchy-site](https://github.com/omacom-io/omarchy-site).

### Qué puede contener un tema instalado

Instalar el tema de alguien debería cambiar cómo se ve tu escritorio, nunca qué ejecuta. Por eso Omarchy trata los dos tipos de tema de forma distinta:

- **Un tema que escribes tú mismo** en `~/.config/omarchy/themes` puede contener lo que quieras. Es tu máquina y tu archivo, y Omarchy aplica todo.
- **Un tema instalado desde el repositorio de otra persona** con `omarchy theme install` conserva todo lo que es color y pierde el puñado de archivos que ejecutarían código en tu máquina.

Qué se elimina de un tema instalado, y por qué:

| Archivo | Por qué se elimina |
| --- | --- |
| Cualquier archivo `.lua` | El `hyprland.lua` de un tema es Lua que tu compositor ejecuta al iniciar sesión |
| Las configuraciones de la terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Una configuración de terminal nombra el programa que inicia tu terminal |
| `vscode.json` | Nombra una extensión de VSCode para instalar |

Salvo que el tema tenga un `theme.toml`, todo lo demás sigue funcionando exactamente como lo escribió el autor del tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, los fondos, las vistas previas y cualquier icono, cursor, protector de pantalla y fuente se conservan. Solo lo que se eliminó se regenera desde `colors.toml` en tu máquina. Así que si vas a distribuir un tema, no lo construyas alrededor de esos archivos. Pon los mismos aspectos en un `theme.toml` en su lugar, y funcionarán para todos los que lo instalen.

Omarchy distingue los dos tipos según si el tema tiene su propio repositorio git dentro, que es lo que `omarchy theme install` deja atrás cuando clona.

## Un solo archivo para todo el tema

Un `theme.toml` puede contener todo: los colores, qué tan transparentes son las terminales, la disposición de las ventanas, los huecos, las esquinas, las sombras y las animaciones, la barra, el menú y los paneles, los cursores del mouse y el logo en Acerca de. Luego solo las imágenes quedan junto a él, y los archivos anteriores se ignoran. También puede contener una versión clara y una versión oscura del tema:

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
