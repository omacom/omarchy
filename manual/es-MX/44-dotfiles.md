# Archivos de configuración (Dotfiles)

Casi todo en Omarchy se configura en archivos de texto plano, y cambiar tu configuración significa editar uno de ellos. En Linux se les llama dotfiles, porque viven en carpetas ocultas cuyos nombres empiezan con un punto. Hay dos lugares que debes conocer:

- `~/.config` guarda tus archivos, para tus cambios. Las actualizaciones los dejan en paz, excepto en la rara ocasión en que una actualización tiene que restaurar una configuración a su estado original, y entonces tu versión se conserva junto a ella como un archivo `.bak.<timestamp>`.
- `/usr/share/omarchy` guarda los valores predeterminados propios de Omarchy. No edites estos: pertenecen al paquete de Omarchy, así que tus cambios simplemente se sobrescribirán en la siguiente actualización. Para cambiar un valor predeterminado, sobrescribe su valor en `~/.config` en su lugar.

La forma más fácil de entrar es el menú de Omarchy (`Super + Space`): _Configuración > Teclado > Atajos de teclado_, _Configuración > Hardware > Entrada_ y _Configuración > Configuración > [archivo]_ abren las configuraciones clave en tu editor (Plain en instalaciones nuevas, Neovim en máquinas instaladas antes de la 4.6; cámbialo en _Configuración > Valores predeterminados > Editor_). Cuando editas un archivo de esta forma, todo lo que necesita reiniciarse se reinicia por ti cuando cierras el editor.

### Los archivos clave

| Archivo | Propósito |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | La configuración principal de Hyprland. Carga los valores predeterminados de Omarchy más tus archivos de sobrescritura de abajo. [Más información sobre las configuraciones de Hyprland](https://wiki.hypr.land/Configuring/). |
| `~/.config/hypr/bindings.lua` | Tus propios atajos de teclado y sobrescrituras de los valores predeterminados. |
| `~/.config/hypr/monitors.lua` | Ajustes de monitor que el panel de monitores no cubre, como la rotación, modos extra o mantener un monitor apagado. |
| `~/.config/hypr/input.lua` | Controla la distribución de tu teclado y los ajustes del mouse y el trackpad. |
| `~/.config/hypr/looknfeel.lua` | Controla los espacios, los bordes, las animaciones y el resto de la apariencia. |
| `~/.config/hypr/autostart.lua` | Controla los procesos extra que se inician con la sesión. |
| `~/.config/omarchy/shell.json` | Controla la shell de Omarchy: la posición de la barra, la distribución y los widgets, además del protector de pantalla, el bloqueo y los tiempos de inactividad. |
| `~/.config/foot/foot.ini` | Controla tu terminal (foot es la predeterminada). |
| `~/.XCompose` | Define tus emoji de acceso rápido y el autocompletado de nombre/correo electrónico. Asegúrate de ejecutar `omarchy restart xcompose` después de hacer cambios. |

Si terminas haciendo muchos cambios para ajustar tu propia configuración, es buena idea respaldar todos estos dotfiles. [Stow es una excelente forma de hacerlo](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Restablecer los valores predeterminados

Si haces un desastre con tu configuración, hay tres niveles para deshacer, de leve a drástico:

| Qué | Cómo | Qué hace |
| --- | --- | --- |
| Una configuración | _Actualizar > Configuración_ en el menú de Omarchy | Restablece la configuración que elijas al valor predeterminado de Omarchy |
| Todas las configuraciones | `omarchy reinstall configs` | Restablece cada configuración a su valor predeterminado |
| Configuraciones y paquetes | `omarchy reinstall` | Reinstala todos los paquetes predeterminados de Omarchy, te pone en el canal estable (edge en Apple Silicon), baja a una versión anterior cualquier paquete que sea demasiado nuevo y restablece todos los archivos de configuración |

Los tres sobrescriben tus propios cambios en las configuraciones que restablecen, así que primero copia todo lo que quieras conservar.

Si el problema vino de una actualización y no de tus propias ediciones, [regresa a una instantánea](48-system-snapshots.md) en su lugar.

### Cambiar un atajo de teclado

Puedes cambiar casi cualquier valor predeterminado desde `~/.config`, como los atajos de teclado predeterminados. Edita `~/.config/hypr/bindings.lua` para, por ejemplo, reemplazar [Obsidian](https://obsidian.md/) por [Joplin](https://joplinapp.org/) (instálalo con `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` elimina el atajo existente antes de agregar su reemplazo. Acepta los mismos argumentos que `o.bind`, incluidas las funciones auxiliares de lanzamiento y las opciones de atajos. Usa `o.bind` para agregar un atajo, o `hl.unbind` para eliminar uno sin reemplazarlo.

### Iniciar tus propias apps con la sesión

Si quieres que algo se ejecute cada vez que inicies sesión, como un daemon de sincronización, una app de chat o tu propio script, ponlo en `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Eso inicia el comando como parte de la sesión, así que se limpia correctamente cuando vuelves a cerrar sesión.

### Agregar tus propias exportaciones, funciones y alias de shell

Omarchy incluye un montón de alias ergonómicos y funciones útiles, pero es muy común querer agregar los tuyos. Agrega alias, funciones y exportaciones en `~/.bashrc`. Este archivo no se sobrescribirá con las actualizaciones. Si quieres cambiar alguno de los valores predeterminados de Omarchy, también puedes hacerlo aquí sin problema.

### Configurar variables de entorno para el escritorio

Las variables que todo el escritorio debe ver, incluidas las apps gráficas, pertenecen a los archivos bajo `~/.config/uwsm/env.d/`. El asistente de sesión de Omarchy lee estos archivos de Bash antes de iniciar Hyprland. Mantén abierta una terminal que funcione mientras los editas. Para desactivar una sobrescritura, muévela fuera de `env.d`. Consulta [recuperación de inicio de sesión](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) si un cambio impide iniciar sesión.

### Agregar tus propias entradas al menú

El menú de Omarchy (`Super + Space`) se puede ampliar con tus propias filas editando `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Las entradas se identifican por un id con puntos, y el id es lo que las ubica en el árbol, así que `personal` aparece en el menú raíz y `personal.notes` aparece dentro de él:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Reutiliza un id existente y sobrescribirás esa fila en lugar de agregar una nueva. El archivo incluye todos los campos disponibles documentados como comentarios.

### Ejecutar scripts en eventos del sistema

Omarchy dispara hooks en unos cuantos momentos, y puedes colgar tus propios scripts de ellos. Viven en `~/.config/omarchy/hooks/<event>.d/`, un directorio por evento, y cada archivo ahí dentro que no termine en `.sample` se ejecuta con bash, como tu usuario, cuando ocurre el evento:

| Evento | Cuándo se ejecuta |
| ----- | ------------ |
| `post-boot` | Justo después de que se inició el escritorio |
| `post-update` | Cerca del final de `omarchy update`, después de los paquetes, las migraciones y los reinicios de servicios, antes de que se actualicen las herramientas de mise |
| `pre-refresh-pacman` | Después de que `omarchy refresh pacman` vuelve a sincronizar la configuración de paquetes, antes de que actualice los paquetes; un cambio de canal lo ejecuta durante ese mismo paso de actualización |
| `theme-set` | Después de un cambio de tema (nombre del tema en `$1`) |
| `font-set` | Después de un cambio de fuente (nombre de la fuente en `$1`) |
| `battery-low` | Cuando la batería está baja (porcentaje en `$1`) |

Cada uno de esos directorios ya contiene un archivo `.sample` que muestra la forma de un hook. Quita el `.sample` del nombre para ponerlo a trabajar. Para instalar un script que escribiste en otro lugar, usa `omarchy hook install post-boot ~/my-hook`, que lo copia ahí y lo hace ejecutable.

Dos notas para los hooks de paquetes:

- `pre-refresh-pacman` es donde pertenecen los repositorios personalizados o las líneas `IgnorePkg`, ya que se ejecuta antes de la transacción de paquetes.
- Un hook que usa `sudo` no volverá a pedirte tu contraseña: `post-update` se ejecuta mientras la autorización de sudo de `omarchy update` todavía está vigente, y `pre-refresh-pacman` se ejecuta justo después de que `omarchy refresh pacman` ya usó sudo.

### Hackear Omarchy en sí

Mira, esta es tu computadora. Puedes hacer lo que quieras con ella. Pero si insistes en cambiar los archivos internos de Omarchy, no edites `/usr/share/omarchy`. Mejor cámbiate al canal dev mediante _Actualizar > Canal > Dev_. Eso vincula Omarchy a un checkout de git del código fuente en `~/omarchy`, que puedes cambiar a tu antojo. ¡Aquí nadie te va a decir qué hacer!
