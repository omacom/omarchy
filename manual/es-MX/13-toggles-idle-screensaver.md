# Interruptores, inactividad y el protector de pantalla

Mucho de lo que cambias a diario no es en realidad un ajuste. Es un modo que activas por una hora y luego desactivas: luz nocturna mientras trabajas hasta tarde, no molestar mientras presentas, mantenerte despierto mientras ves algo. Omarchy los llama interruptores, y todos funcionan igual: una tecla de acceso rápido, una entrada de menú y un comando, todos sobre el mismo interruptor.

### El menú de interruptores

`Super + Ctrl + O` abre directamente _Activar > Interruptores_, o puedes llegar ahí caminando desde el menú de Omarchy (`Super + Space`). Todo lo que hay en esa lista es un interruptor que puedes activar o desactivar sin pensar en dónde vive el estado. Los interruptores de cómo se ve el escritorio están junto a él, en _Apariencia_.

Desde la terminal, los mismos interruptores son `omarchy toggle <thing>`. Ejecuta `omarchy toggle` por sí solo para ver todo el grupo.

| Interruptor | Tecla de acceso rápido | Comando |
| ------ | ------ | ------- |
| Luz nocturna | — | `omarchy toggle nightlight` |
| Silenciar notificaciones | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Mantenerse despierto (sin bloqueo por inactividad) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Captura de fallos | — | `omarchy toggle crash-capture` |
| Protector de pantalla | — | `omarchy toggle screensaver` |
| Sincronización de tema de [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Barra de menú | `Super + Shift + Space` | `omarchy toggle bar` |
| Escritorio a pantalla completa (sin barra, sin huecos) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animaciones, desenfoque y sombras | — | `omarchy toggle animations` |
| Panel táctil | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Pantalla táctil | — | `omarchy device touchscreen` |
| Suspender | — | `omarchy toggle suspend` |
| GPU híbrida | — | `omarchy device gpu hybrid` |

Los interruptores del panel táctil, la pantalla táctil y la GPU híbrida viven en _Activar > Hardware_ (`Super + Ctrl + H`) y no en Interruptores, ya que solo aparecen cuando de verdad tienes ese hardware. Los del panel táctil y la pantalla táctil sobreviven a una recarga de Hyprland: el nombre del dispositivo desactivado se guarda en un pequeño archivo de estado que Hyprland lee al iniciar para volver a desactivarlo.

_Apariencia_ contiene la barra de menú y las animaciones, además de algunas cosas que no son comandos de `omarchy toggle` pero se comportan igual: el porcentaje de batería en la barra, la distribución predeterminada de los espacios de trabajo y, en _Ventanas_, los huecos entre ventanas (`Super + Shift + Backspace`) y la proporción cuadrada para 1 ventana (`Super + Ctrl + Backspace`).

Cuando Hyprland no tiene una GPU con la cual dibujar y renderiza con la CPU (llvmpipe), como en las Mac cuya GPU aún no tiene soporte, en la mayoría de las máquinas virtuales o cuando un controlador gráfico no se carga, Omarchy desactiva las animaciones, el desenfoque y las sombras durante esa sesión y te lo avisa una vez con una notificación. _Apariencia > Animaciones activadas_ los vuelve a activar, y Omarchy también lo recuerda para sesiones posteriores.

La mayoría de estos son solo un archivo indicador en `~/.local/state/omarchy/toggles/`. Si quieres condicionar un script según uno de ellos, `omarchy-toggle-enabled` te da un código de salida en lugar de obligarte a ir a buscarlo:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Los indicadores se nombran por el estado desactivado — `screensaver-off`, `suspend-off`, `bar-off` —, así que su presencia significa que la función está desactivada.

### Indicadores en la barra

Cuando un modo está activo, aparece un pequeño glifo en el centro de la barra superior, junto al reloj. Ese es el widget de indicadores, y contiene la grabación de pantalla, los recordatorios pendientes, la luz nocturna, no molestar y mantenerse despierto, además de advertencias mientras estén activos sudo sin contraseña o el inicio de sesión sin contraseña, o mientras alguien esté conectado a una sesión remota.

Los indicadores inactivos están ocultos. Pasa el cursor justo al lado de los activos, donde estarían los ocultos, y aparecerán atenuados, para que puedas hacer clic en uno y activarlo sin conocer su tecla de acceso rápido. Al hacer clic en uno activo, se desactiva. Si prefieres verlos todos todo el tiempo, establece `alwaysShow` en `true` en la entrada `omarchy.indicators` de `~/.config/omarchy/shell.json`: consulta [la barra superior](05-the-top-bar.md) para saber cómo se configuran los widgets de la barra.

### Luz nocturna

La luz nocturna calienta la pantalla a 4000K, y al volver a activarla regresa a 6500K. Actívala desde el menú de interruptores (`Super + Ctrl + O`) o con `omarchy toggle nightlight`. La controla hyprsunset, que el interruptor inicia por ti si aún no está en ejecución.

Por defecto, hyprsunset no le hace absolutamente nada a tu pantalla. `~/.config/hypr/hyprsunset.conf` viene con un perfil de identidad precisamente para que la pantalla se quede intacta hasta que pidas calidez. Si prefieres que cambie según la hora, reemplázalo por un perfil de tiempo:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Luego haz que hyprsunset inicie al iniciar sesión agregando `o.launch_on_start("hyprsunset")` a `~/.config/hypr/autostart.lua`. El par 4000K/6500K que usa el interruptor es fijo, así que el archivo de configuración es el lugar al que debes ir si quieres una temperatura distinta.

### No molestar

`Super + Ctrl + Alt + ,` silencia las notificaciones. Mientras está activo no aparece ninguna notificación emergente, y el indicador de la campana tachada permanece en la barra para recordarte por qué el escritorio se quedó callado.

Pero no se pierde nada. Las notificaciones silenciadas se retienen: vuelve a poner las últimas en pantalla con `Super + Shift + Alt + ,`. Consulta [avisos](10-notices.md) para el resto.

Tres tipos de mensajes sí logran pasar: los avisos de confirmación propios de Omarchy por algo que acabas de hacer ("Theme changed", "Screenshot saved"), las alertas críticas enviadas desde la línea de comandos y los códigos de verificación. Las aplicaciones de chat que marcan todo como crítico para imponerse frente a ti no cuentan.

### Inactividad

El shell de Omarchy es el dueño del comportamiento por inactividad, y los tiempos están en un bloque `idle` de nivel superior en `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Ambos números son segundos contados desde el momento en que quedaste inactivo, no uno desde el otro. Así que, con los valores predeterminados, el protector de pantalla aparece después de dos minutos y medio y la pantalla de bloqueo toma el control a los cinco minutos, haya aparecido o no el protector de pantalla. Guarda el archivo y el shell adoptará los nuevos tiempos de inmediato.

Si descartas el protector de pantalla antes de que venza el plazo de bloqueo, eso cuenta como actividad y el bloqueo pendiente se cancela. No te vas a quedar bloqueado por echarle un vistazo a tu computadora.

Para dejar de bloquear por inactividad por completo, `Super + Ctrl + I` —o `omarchy toggle idle`— activa mantenerse despierto, y el indicador de la taza de café aparece en la barra. Ese es el que debes activar antes de una presentación larga o de una compilación que quieres vigilar. Actívalo de nuevo para volver a la normalidad. `omarchy toggle idle status` imprime el estado actual como JSON si lo necesitas desde un script.

Esto es sobre el bloqueo y el protector de pantalla, no sobre la energía. La suspensión y la hibernación tienen su propia configuración en [suspensión del sistema](36-system-sleep.md).

### El protector de pantalla

El protector de pantalla de Omarchy es arte ASCII que pasa por efectos de texto aleatorios, una instancia por monitor. Cualquier tecla o movimiento del mouse lo cierra.

Puedes iniciarlo bajo demanda desde _Sistema > Protector de pantalla_ (`Super + Esc`), lo que lo fuerza a aparecer incluso si desactivaste el protector de pantalla por inactividad. Por defecto no tiene ninguna tecla de acceso rápido asignada.

`omarchy toggle screensaver` es lo que desactiva el de inactividad, si prefieres pasar directo de trabajar a estar bloqueado. Cualquier tecla, clic, desplazamiento o movimiento del mouse lo cierra.

El logotipo que dibuja puedes cambiarlo tú, en _Apariencia > Identidad visual > Protector de pantalla_. Sube un png o svg y Omarchy lo convertirá a ASCII. Consulta [identidad visual](41-branding.md).

### La pantalla de bloqueo

`Super + Ctrl + L` bloquea la computadora. Eso ejecuta la pantalla de bloqueo del shell de Omarchy, deja la pantalla en negro, restablece la distribución de tu teclado a la primera para que no escribas tu contraseña en el alfabeto equivocado y, si lo tienes en ejecución, bloquea 1Password al salir.

La pantalla de bloqueo acepta una contraseña, y también aceptará una huella digital una vez que hayas configurado una. Eso, y las demás formas de autenticación, se cubren en [autenticación por hardware](37-hardware-authentication.md).
