# Toggles, inactividad y el salvapantallas

Mucho de lo que cambias en el día a día no es realmente un ajuste. Es un modo que activas por una hora y luego desactivas: luz nocturna mientras trabajas hasta tarde, no molestar mientras haces una presentación, mantenerse despierto mientras ves algo. Omarchy llama toggles a esos modos, y todos funcionan igual: un atajo de teclado, una entrada de menú y un comando, todos sobre el mismo interruptor.

Este capítulo también cubre qué pasa cuando te alejas: el salvapantallas, el bloqueo por inactividad y la pantalla de bloqueo.

### El menú de toggles

`Super + Ctrl + O` abre _Trigger > Toggle_ directamente, o puedes llegar ahí desde el menú de Omarchy (`Super + Space`). Los interruptores para la apariencia del escritorio están junto a él, en _Appearance_.

Desde la terminal, los mismos interruptores son `omarchy toggle <thing>`. Ejecuta `omarchy toggle` por sí solo para ver todo el grupo.

| Toggle | Atajo de teclado | Comando |
| ------ | ------ | ------- |
| Luz nocturna | — | `omarchy toggle nightlight` |
| Silenciar notificaciones | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Mantenerse despierto (sin bloqueo por inactividad) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Captura de fallos | — | `omarchy toggle crash-capture` |
| Salvapantallas | — | `omarchy toggle screensaver` |
| Sincronización de tema de [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Barra superior | `Super + Shift + Space` | `omarchy toggle bar` |
| Escritorio a pantalla completa (sin barra, sin espacios) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animaciones, desenfoque y sombras | — | `omarchy toggle animations` |
| Touchpad | tecla `Touchpad Toggle` | `omarchy device touchpad` |
| Pantalla táctil | — | `omarchy device touchscreen` |
| Suspender | — | `omarchy toggle suspend` |
| GPU híbrida | — | `omarchy device gpu hybrid` |

Los interruptores del touchpad, la pantalla táctil y la GPU híbrida están en _Trigger > Hardware_ (`Super + Ctrl + H`) en lugar de estar en Toggle, ya que solo aparecen cuando realmente tienes ese hardware. Un touchpad o una pantalla táctil que apagues se quedará apagado después de un reinicio.

_Appearance_ incluye la barra superior (en _Menu Bar_) y las animaciones, además de algunas cosas que no son comandos `omarchy toggle` pero se comportan igual: el porcentaje de batería en la barra superior, la distribución predeterminada de los espacios de trabajo y, en _Windows_, los espacios entre ventanas (`Super + Shift + Backspace`) y la proporción cuadrada de 1 ventana (`Super + Ctrl + Backspace`).

Cuando el escritorio no tiene una GPU con la cual dibujar y tiene que dibujar con la CPU, como en las Mac cuya GPU aún no es compatible, en la mayoría de las máquinas virtuales o cuando un controlador de gráficos no se carga, Omarchy apaga las animaciones, el desenfoque y las sombras durante esa sesión y te avisa una vez con una notificación. _Appearance > Animations On_ los vuelve a activar, y Omarchy también lo recuerda para sesiones posteriores.

Para comprobar un toggle desde un script, usa `omarchy toggle enabled`, que responde con su código de salida:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

La mayoría de los toggles son un archivo de marca en `~/.local/state/omarchy/toggles/`. Las marcas se nombran según el estado apagado (`screensaver-off`, `suspend-off`, `bar-off`), así que su presencia significa que la función está desactivada.

### Indicadores en la barra superior

Cuando un modo está activado, aparece un glifo pequeño en el centro de la barra superior, junto al reloj. Haz clic en él para desactivar el modo. Consulta [indicadores](09-the-top-bar.md#indicators) para saber qué significa cada uno y cómo mantenerlos siempre visibles.

### Luz nocturna

La luz nocturna calienta la pantalla a 4000K, y al alternarla de nuevo vuelve a 6500K. Actívala desde el menú de toggles (`Super + Ctrl + O`) o con `omarchy toggle nightlight`. La controla un programa llamado hyprsunset, que el toggle inicia por ti si aún no está en ejecución.

Por defecto, la pantalla permanece intacta hasta que pides ese tono cálido. Si prefieres que cambie según la hora, abre _Setup > Config > Hyprsunset_ y reemplaza el perfil con un perfil por hora:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Luego inicia hyprsunset al iniciar sesión agregando `o.launch_on_start("hyprsunset")` a `~/.config/hypr/autostart.lua`. El par 4000K/6500K que usa el toggle es fijo, así que _Setup > Config > Hyprsunset_ también es a donde debes ir si quieres una temperatura diferente.

### No molestar

`Super + Ctrl + Alt + ,` silencia las notificaciones, y el indicador de la campana tachada permanece en la barra superior mientras está activado. No se pierde nada: las notificaciones silenciadas se retienen, y `Super + Shift + Alt + ,` vuelve a mostrar las últimas en pantalla. Consulta [silenciar notificaciones](12-notices.md#silencing-notifications) para saber qué sí pasa.

### Inactividad

Cuando dejas de usar la máquina, el salvapantallas inicia después de dos minutos y medio y la pantalla se bloquea después de cinco. Los tiempos están en un bloque `idle` de nivel superior en `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Ambos números son segundos contados desde el momento en que quedaste inactivo, no uno desde el otro. Así que, con los valores predeterminados, la pantalla de bloqueo toma el control a los cinco minutos, haya aparecido o no el salvapantallas. Guarda el archivo y el shell adopta los nuevos tiempos de inmediato.

Si descartas el salvapantallas antes de que se cumpla el plazo de bloqueo, eso cuenta como actividad y el bloqueo pendiente se cancela. No te vas a quedar bloqueado por echarle un vistazo a tu máquina.

Para dejar de bloquear por inactividad por completo, `Super + Ctrl + I` (o `omarchy toggle idle`) activa mantenerse despierto, y el indicador de la taza de café aparece en la barra superior. Ese es el que debes presionar antes de una presentación larga o de una compilación que quieras vigilar. Presiónalo otra vez para volver a la normalidad. `omarchy toggle idle status` imprime el estado actual como JSON si lo necesitas desde un script.

Esto trata del bloqueo y el salvapantallas, no de la energía. La suspensión y la hibernación tienen su propia configuración en [suspensión del sistema](37-system-sleep.md).

### El salvapantallas

El salvapantallas de Omarchy es arte ASCII sometido a efectos de texto aleatorios, una instancia por monitor. Cualquier tecla, clic, desplazamiento o movimiento del mouse lo cierra.

Puedes iniciarlo bajo demanda desde _System > Screensaver_ (`Super + Esc` abre el menú System), lo que lo obliga a aparecer incluso si desactivaste el salvapantallas por inactividad. Por defecto no tiene un atajo de teclado propio.

`omarchy toggle screensaver` es lo que apaga el de inactividad, si prefieres pasar directo de trabajar a bloqueado.

El logo que dibuja es tuyo para cambiarlo, en _Appearance > Branding > Screensaver_. Sube un png o svg y Omarchy lo convierte a ASCII. Consulta [marca](42-branding.md).

Ese se llama Terminal Effects, y es el predeterminado, pero no es el único. Elige _Medusa_ en _Appearance > Screensaver_ para ver medusas translúcidas nadando hacia la luz, con los colores de tu tema. Al elegir uno, se muestra de inmediato.

_Install_, debajo de la lista, agrega uno desde un repositorio de git (`omarchy screensaver install <url>`), y _Update_ y _Remove_ aparecen una vez que tienes algunos propios. O pídele a tu agente que haga uno desde cero: pídele tostadoras voladoras, un campo de estrellas o lo que recuerdes con cariño, y la skill omarchy-make-screensaver se encarga a partir de ahí. Un salvapantallas hecho por otra persona es código que se ejecuta en tu máquina, como un [plugin](46-shell-plugins.md), así que instala solo de personas en las que confíes. En una máquina sin GPU con la cual dibujar, como la mayoría de las máquinas virtuales, Omarchy muestra Terminal Effects elijas lo que elijas.

### La pantalla de bloqueo

`Super + Ctrl + L` bloquea la máquina. Eso ejecuta la pantalla de bloqueo del shell de Omarchy, apaga la pantalla, restablece la distribución de tu teclado a la primera para que no escribas tu contraseña en el alfabeto equivocado y, si lo tienes en ejecución, bloquea 1Password al salir.

La pantalla de bloqueo acepta una contraseña, y también aceptará una huella digital una vez que hayas configurado una. Eso, y las demás formas de autenticarte, se cubren en [autenticación por hardware](38-hardware-authentication.md).
