# Archivos de configuración (Dotfiles)

Casi todo en Omarchy está establecido en archivos de texto plano, y cambiar tu configuración significa editar uno de ellos. En Linux se llaman dotfiles, porque viven en carpetas ocultas cuyos nombres empiezan con un punto. Hay dos lugares que debes conocer:

- `~/.config` guarda tus archivos, para tus cambios. Las actualizaciones los dejan en paz, excepto en la rara ocasión en que una actualización tiene que restaurar una configuración a su original, y entonces tu versión se conserva junto a ella como un archivo `.bak.<timestamp>`.
- `/usr/share/omarchy` guarda los valores predeterminados propios de Omarchy. No edites estos: pertenecen al paquete de Omarchy, así que tus cambios simplemente se sobrescribirán en la siguiente actualización. Para cambiar un valor predeterminado, anula su valor en `~/.config` en su lugar.

La forma más fácil de entrar es el menú de Omarchy (`Super + Space`): _Configurar > Teclado > Atajos de teclado_, _Configurar > Entrada_ y _Configurar > Configuración > [archivo]_ abren las configuraciones clave en tu editor (Plain en instalaciones nuevas, Neovim en máquinas instaladas antes de 4.6; cámbialo en _Configurar > Predeterminados > Editor_). Cuando editas un archivo de esta manera, todo lo que necesita reiniciarse se reinicia por ti cuando cierras el editor.

### Los archivos clave

| Archivo                  | Propósito              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | La configuración principal de Hyprland. Carga los valores predeterminados de Omarchy más tus archivos de anulación siguientes. [Más información sobre las configuraciones de Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Tus propios atajos de teclado y anulaciones de los valores predeterminados. |
| `~/.config/hypr/monitors.lua` | Configuración del monitor que el panel del monitor no cubre, como la rotación, modos adicionales o mantener un monitor apagado. |
| `~/.config/hypr/input.lua` | Controla la distribución de tu teclado y la configuración de tu mouse y trackpad. |
| `~/.config/hypr/looknfeel.lua` | Controla los espacios, los bordes, las animaciones y el resto de la apariencia. |
| `~/.config/hypr/autostart.lua` | Controla los procesos adicionales que se inician con la sesión. |
| `~/.config/omarchy/shell.json` | Controla el shell de Omarchy: la posición de la barra, el diseño y los widgets, además de los tiempos del protector de pantalla, el bloqueo y la inactividad. |
| `~/.config/foot/foot.ini` | Controla tu terminal (foot es la predeterminada). |
| `~/.XCompose` | Define tus emojis de acceso rápido y el autocompletado de nombre/correo electrónico. Asegúrate de ejecutar `omarchy restart xcompose` después de hacer cambios. |

Si terminas haciendo muchos cambios para ajustar tu propia configuración, es buena idea respaldar todos estos dotfiles. [Stow es una excelente manera de hacerlo](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Restablecer a los valores predeterminados

Si haces un desastre con tu configuración, hay tres niveles para deshacer, de leve a drástico:

| Qué | Cómo | Qué hace |
| --- | --- | --- |
| Una configuración | _Actualizar > Configuración_ en el menú de Omarchy | Restablece la configuración que elijas al valor predeterminado de Omarchy |
| Todas las configuraciones | `omarchy reinstall configs` | Restablece cada configuración al valor predeterminado |
| Configuraciones y paquetes | `omarchy reinstall` | Reinstala todos los paquetes predeterminados de Omarchy, te pone en el canal stable (edge en Apple Silicon), degrada cualquier paquete que sea demasiado nuevo y restablece todos los archivos de configuración |

Las tres sobrescriben tus propios cambios en las configuraciones que restablecen, así que copia primero todo lo que quieras conservar.

Si el problema vino de una actualización y no de tus propias ediciones, [vuelve a una instantánea](48-system-snapshots.md) en su lugar.

### Cambiar un atajo de teclado

Puedes cambiar casi cualquier valor predeterminado desde `~/.config`, como los atajos de teclado predeterminados. Edita `~/.config/hypr/bindings.lua` para, por ejemplo, reemplazar [Obsidian](https://obsidian.md/) con [Joplin](https://joplinapp.org/) (instálalo con `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` elimina el atajo existente antes de añadir su reemplazo. Toma los mismos argumentos que `o.bind`, incluidos los ayudantes de lanzamiento y las opciones de atajo. Usa `o.bind` para añadir un atajo, o `hl.unbind` para eliminar uno sin reemplazarlo.

### Iniciar tus propias aplicaciones con la sesión

Si quieres que algo se ejecute cada vez que inicies sesión, como un demonio de sincronización, una app de chat o tu propio script, ponlo en `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Eso inicia el comando como parte de la sesión, así que se limpia correctamente cuando vuelves a cerrar sesión.

### Añadir tus propias exportaciones de shell, funciones y alias

Omarchy incluye un montón de alias ergonómicos y funciones útiles, pero es muy común querer añadir los tuyos. Añade alias, funciones y exportaciones en `~/.bashrc`. Este archivo no se sobrescribirá con las actualizaciones. Si quieres cambiar cualquiera de los valores predeterminados de Omarchy, también puedes hacerlo aquí de forma segura.

### Establecer variables de entorno para el escritorio

Las variables que todo el escritorio debería ver, no solo tu terminal, pertenecen a los archivos bajo `~/.config/uwsm/env.d/` (UWSM es el gestor de sesión que inicia el escritorio). Estos archivos se ejecutan antes de que inicie tu escritorio, así que un error de shell en uno puede regresarte a la pantalla de inicio de sesión. Mantén abierta una terminal que funcione mientras los editas. Para deshabilitar una anulación, muévela fuera de `env.d`. Consulta [recuperación de inicio de sesión](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) si un cambio impide iniciar sesión.

### Añadir tus propias entradas al menú

El menú de Omarchy (`Super + Space`) se puede ampliar con tus propias entradas editando `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Las entradas se identifican con un id con puntos, y el id es lo que las coloca en el árbol, así que `personal` aparece en el menú raíz y `personal.notes` aparece dentro de él:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Reutiliza un id existente y sobrescribirás esa entrada en lugar de añadir una nueva. El archivo viene con todos los campos disponibles documentados como comentarios.

### Ejecutar scripts en eventos del sistema

Omarchy dispara hooks en unos cuantos momentos, y puedes colgar tus propios scripts de ellos. Viven en `~/.config/omarchy/hooks/<event>.d/`, un directorio por evento, y cada archivo allí que no termine en `.sample` se ejecuta con bash, como tu usuario, cuando ocurre el evento:

| Evento | Cuándo se ejecuta |
| ----- | ------------ |
| `post-boot` | Justo después de que el escritorio ha iniciado |
| `post-update` | Cerca del final de `omarchy update`, después de los paquetes, las migraciones y los reinicios de servicios, antes de que se actualicen las herramientas de mise |
| `pre-refresh-pacman` | Después de que `omarchy refresh pacman` vuelve a sincronizar la configuración de paquetes, antes de que actualice los paquetes; un cambio de canal lo ejecuta durante ese mismo paso de actualización |
| `theme-set` | Después de un cambio de tema (nombre del tema en `$1`) |
| `font-set` | Después de un cambio de fuente (nombre de la fuente en `$1`) |
| `battery-low` | Cuando la batería se está agotando (porcentaje en `$1`) |

Cada uno de esos directorios ya contiene un archivo `.sample` que muestra la forma de un hook. Quita el `.sample` del nombre para ponerlo a trabajar. Para instalar un script que escribiste en otro lugar, usa `omarchy hook install post-boot ~/my-hook`, que lo copia y lo hace ejecutable.

Dos notas para los hooks de paquetes:

- `pre-refresh-pacman` es donde pertenecen los repositorios personalizados o las líneas `IgnorePkg`, ya que se ejecuta antes de la transacción de paquetes.
- Un hook que usa `sudo` no volverá a pedir tu contraseña: `post-update` se ejecuta mientras la autorización sudo de `omarchy update` aún está fresca, y `pre-refresh-pacman` se ejecuta justo después de que `omarchy refresh pacman` ha usado sudo por sí mismo.

### Trastear con Omarchy mismo

Mira, esta es tu ordenador. Puedes hacer lo que quieras con ella. Pero si insistes en cambiar los archivos internos de Omarchy, no edites `/usr/share/omarchy`. Cambia al canal dev mediante _Actualizar > Canal > Dev_ en su lugar. Eso vincula Omarchy a una copia git del código fuente en `~/omarchy`, que puedes cambiar a tu antojo. ¡Aquí nadie va a decirte qué hacer!
