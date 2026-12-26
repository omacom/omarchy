# Crear tu propio tema

Un tema es una carpeta en `~/.config/omarchy/themes`. Su corazón es un archivo de colores, `colors.toml`, que Omarchy convierte en configuraciones a juego para cada app que tematiza. Mientras tu tema esté dentro de esa carpeta, aparecerá en el menú de selección de temas.

Hay tres formas de crear uno:

- **Con un agente.** Elige _Vibe Studios > Theme_ en el panel de agentes, abre Theme Studio desde el lanzador de apps o ejecuta `omarchy studio theme`, y describe un aspecto, un ambiente o un lugar. Theme Studio dibuja el tema como un escritorio mientras tu agente trabaja en él. Haz clic en el escritorio para ver el fondo de pantalla sin ventanas, cambia tú mismo cualquier color o fondo de pantalla y pulsa _Aplicar tema_ cuando te guste.
- **A mano.** Copia uno de los temas existentes como base (busca en `/usr/share/omarchy/themes`) y luego ajústalo a tu gusto.
- **Con Aether.** La aplicación Aether incluida te permite crear un tema nuevo con una GUI preciosa para jugar con los colores y buscar fondos. Iníciala desde la cuadrícula de apps con `Super + Alt + Space`.

### Qué tematiza colors.toml

El archivo principal que tienes que ajustar es `colors.toml`. Define el conjunto de colores que se usa para generar configuraciones para:

- Toda la shell de Omarchy (barra superior, menú, notificaciones, OSD y pantalla de bloqueo) y Hyprland
- La terminal (Foot/Alacritty/Ghostty/Kitty) y btop
- Chrome y otros navegadores Chromium
- Neovim, Helix, VSCode y Obsidian
- Las apps Qt, los iconos de las apps, el método de entrada y el selector para compartir pantalla
- La retroiluminación del teclado
- Varias herramientas de IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Modo claro

Si estás creando un tema en modo claro, establece `mode = "light"` al principio de tu `colors.toml`. Entonces se emparejará automáticamente con el modo claro en todas las apps. (Dejar un archivo vacío llamado `light.mode` en la raíz de tu tema también funciona).

### Pantallas de arranque e inicio de sesión

La pantalla que pide la contraseña del disco al arrancar y la pantalla de inicio de sesión dibujan el logotipo de Omarchy en el color `accent` de tu tema sobre su `background`, con el campo de contraseña en su `foreground` y `red` para una contraseña incorrecta. No hay nada extra que tengas que incluir para ellas, y el `unlock.png` o `preview-unlock.png` de un tema no se usa. En las Mac con Apple Silicon, la pantalla de la contraseña del disco mantiene el aspecto predeterminado de Omarchy sea cual sea el tema.

### Tematizar apps que Omarchy no cubre

Si usas una app que no está en la lista anterior, puedes enseñarle a Omarchy a tematizarla tú mismo con una plantilla. Deja un archivo en `~/.config/omarchy/themed/` con el nombre de la configuración que genera más la extensión `.tpl`, y escribe la configuración con `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hasta `{{ color15 }}` y el resto de la paleta como marcadores. Cada vez que cambies de tema, el archivo se regenera con los colores de ese tema.

Hay un `alacritty.toml.tpl.sample` totalmente comentado en esa carpeta para que lo copies. Enumera todas las variables que puedes usar, además de los modificadores `_strip` y `_rgb` para apps que quieren sus colores sin el `#` o como RGB decimal. Tus plantillas tienen prioridad sobre las propias de Omarchy, así que también puedes usar esto para anular cómo se tematiza una app integrada.

### Distribuir tu tema

Para compartir tu tema, súbelo a un servidor git público, como GitHub. Luego la gente podrá instalarlo usando _Apariencia > Tema > Instalar_ en el menú de Omarchy (`Super + Space`) con esa URL.

Ponle al repo el nombre `omarchy-[themename]-theme`, y el tema se mostrará correctamente solo como `[themename]` en el menú de selección de temas después de la instalación. Ese `[themename]` se convierte en el nombre del directorio del tema, así que hay reglas para él:

- Debe empezar con una letra, un dígito o un guion bajo.
- El resto puede contener letras, dígitos, `.`, `_`, `+` y `-`.
- Las mayúsculas se convierten a minúsculas por ti.
- Cualquier otra cosa, como un espacio, una comilla o un carácter que no sea del inglés, se rechaza al momento de la instalación.

Así que `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` y `omarchy-c++-theme` se instalan sin problema.

Puedes hacer que tu tema se añada a [la página de temas extra](https://omarchy.org/themes/) enviando un pull request al [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Qué puede contener un tema instalado

Instalar el tema de alguien más debería cambiar el aspecto de tu escritorio, nunca lo que ejecuta. Así que Omarchy trata los dos tipos de tema de forma distinta:

- **Un tema que escribes tú mismo** en `~/.config/omarchy/themes` puede contener lo que quieras. Es tu máquina y tu archivo, y Omarchy aplica todo.
- **Un tema instalado desde el repo de otra persona** con `omarchy theme install` conserva todo lo que es color y pierde el puñado de archivos que ejecutarían código en tu máquina.

Qué se descarta de un tema instalado y por qué:

| Archivo | Por qué se descarta |
| --- | --- |
| Cualquier archivo `.lua` | El `hyprland.lua` de un tema es Lua que tu compositor ejecuta al iniciar sesión |
| Las configuraciones de terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Una configuración de terminal nombra el programa que inicia tu terminal |
| `vscode.json` | Nombra una extensión de VSCode que se va a instalar |

Todo lo demás sigue funcionando exactamente como lo escribió el autor del tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, los fondos y las vistas previas se conservan todos. Solo lo que se descartó se regenera desde `colors.toml` en tu máquina. Así que si vas a distribuir un tema, no lo construyas alrededor de esos archivos.

Omarchy distingue los dos tipos según si el tema tiene su propio repo git dentro, que es lo que `omarchy theme install` deja atrás cuando clona.
