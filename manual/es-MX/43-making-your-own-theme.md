# Crear tu propio tema

Puedes agregar tus propios temas a `~/.config/omarchy/themes`. Solo copia uno de los existentes como base (busca en `/usr/share/omarchy/themes`) y luego ajústalo a tu gusto. Mientras tu tema esté dentro de esa carpeta, se incluirá en el menú de selección de temas.

El archivo principal que tienes que ajustar es `colors.toml`. Eso define el conjunto de colores que luego se usa para generar configuraciones para la terminal (Foot/Alacritty/Ghostty/Kitty), btop, Chrome y otros navegadores Chromium, Hyprland, Neovim, Helix, VSCode, Obsidian, las apps Qt, la retroiluminación del teclado, el método de entrada, el selector para compartir pantalla, los iconos de las apps, varias herramientas de IA (Claude, Pi, Hermes, T3 Code, Herdr) y todo el shell de Omarchy (barra superior, menú, notificaciones, OSD y pantalla de bloqueo).

También puedes usar la aplicación Aether incluida para crear un tema nuevo usando una bonita interfaz GUI para jugar con los colores y buscar fondos. Solo ábrela desde la cuadrícula de apps con `Super + Alt + Space`.

### Qué puede contener un tema instalado

Un tema que escribes tú mismo en `~/.config/omarchy/themes` puede contener lo que quieras: es tu máquina y tu archivo, y Omarchy aplica todo.

Un tema que instalas desde el repo de otra persona con `omarchy theme install` conserva todo lo que es color y pierde el puñado de archivos que ejecutarían código en tu máquina: cualquier archivo `.lua`, las configuraciones de terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) y `vscode.json`. Un `hyprland.lua` de un tema es Lua que tu compositor ejecuta al iniciar sesión, una configuración de terminal nombra el programa que inicia tu terminal y `vscode.json` nombra una extensión de VSCode para instalar. Instalar el tema de alguien debería cambiar cómo se ve tu escritorio, nunca qué ejecuta.

Todo lo demás sigue funcionando exactamente como lo escribió el autor del tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, los fondos y las vistas previas se conservan todos. Solo lo que se descartó se regenera desde `colors.toml` en tu máquina.

Omarchy distingue entre ambos según si el tema tiene su propio repo de git dentro, que es lo que `omarchy theme install` deja al clonarlo. Así, un tema que escribiste sigue siendo tuyo y uno que bajaste de internet se queda solo en colores.

### Modo claro

Si estás haciendo un tema en modo claro, establece `mode = "light"` en la parte superior de tu `colors.toml`. Entonces se emparejará automáticamente con el modo claro en todas las apps. (La forma antigua de dejar un archivo vacío llamado `light.mode` en la raíz de tu tema también sigue funcionando.)

### Pantallas de arranque e inicio de sesión

La pantalla que pide la contraseña del disco al arrancar y la pantalla de inicio de sesión dibujan el logo de Omarchy en el color `accent` de tu tema sobre su `background`, con el campo de contraseña en su `foreground` y `red` para una contraseña incorrecta. No hay nada extra que incluir para ellas: Omarchy ya no usa el `unlock.png` ni el `preview-unlock.png` de un tema. En las Macs con Apple Silicon, la pantalla de contraseña del disco mantiene el aspecto predeterminado de Omarchy sea cual sea el tema.

### Aplicar temas a apps que Omarchy no cubre

Si usas una app que no está en esa lista, puedes enseñarle a Omarchy a aplicarle un tema tú mismo con una plantilla. Deja un archivo en `~/.config/omarchy/themed/` con el nombre de la configuración que genera más una extensión `.tpl`, y escribe la configuración con `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` a `{{ color15 }}` y el resto de la paleta como marcadores. Cada vez que cambias de tema, el archivo se regenera con los colores de ese tema.

Hay un `alacritty.toml.tpl.sample` totalmente comentado en esa carpeta para que lo copies: enumera todas las variables que puedes usar, además de los modificadores `_strip` y `_rgb` para apps que quieren sus colores sin el `#` o como RGB decimal. Tus plantillas tienen prioridad sobre las propias de Omarchy, así que también puedes usar esto para anular cómo se aplica el tema a una app integrada.

### Distribuir tu tema

Si quieres distribuir tu tema para que otros puedan usarlo, necesitas ponerlo en un servidor git público, como GitHub. Luego la gente puede instalarlo usando _Instalar > Estilo > Tema_ en el menú de Omarchy usando esa URL. Se recomienda que sigas la convención de nombres `omarchy-[themename]-theme`, ya que el tema se mostrará correctamente como solo `[themename]` en el menú de selección de temas después de la instalación.

Ese `[themename]` restante se convierte en el nombre del directorio del tema, así que tiene que ser uno que Omarchy pueda manejar de forma segura: debe empezar con una letra, un dígito o un guion bajo, y el resto puede contener letras, dígitos, `.`, `_`, `+` y `-`. Las mayúsculas se convierten a minúsculas por ti, pero cualquier otra cosa —un espacio, una comilla, un carácter que no es del inglés— se rechaza al momento de la instalación en lugar de convertirse en un nombre de directorio. Así que `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` y `omarchy-c++-theme` se instalan sin problema.

Recuerda que una vez que se instala desde un repo, cualquier `.lua`, configuración de terminal o `vscode.json` que incluya se descartará, así que no construyas el tema alrededor de eso.

Puedes hacer que tu tema se agregue a [la página de temas extra](https://omarchy.org/themes/) enviando un pull request a [el repo omarchy-site](https://github.com/omacom-io/omarchy-site).
