# Conmutadores, inactividad y el protector de pantalla

Mucho de lo que cambias en el día a día no es realmente una configuración. Es un modo que activas durante una hora y luego vuelves a desactivar: luz nocturna cuando trabajas hasta tarde, no molestar cuando estás presentando, permanecer despierto cuando estás viendo algo. Omarchy los llama interruptores, y todos funcionan de la misma manera: una combinación de teclas, una entrada del menú y un comando, todos actúan sobre el mismo interruptor.

Este capítulo también cubre lo que ocurre cuando te alejas: el protector de pantalla, el bloqueo por inactividad y la pantalla de bloqueo.

### El menú de conmutadores

`Super + Ctrl + O` abre _Activar > Alternar_ directamente, o puedes llegar ahí desde el menú de Omarchy (`Super + Space`). Los interruptores sobre cómo se ve el escritorio están junto a él, en _Apariencia_.

Desde la terminal, los mismos interruptores son `omarchy toggle <thing>`. Ejecuta `omarchy toggle` por sí solo para ver todo el grupo.

| Interruptor | Tecla rápida | Comando |
| ------ | ------ | ------- |
| Luz nocturna | — | `omarchy toggle nightlight` |
| Silenciar notificaciones | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Permanecer despierto (sin bloqueo por inactividad) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Captura de fallos | — | `omarchy toggle crash-capture` |
| Protector de pantalla | — | `omarchy toggle screensaver` |
| Sincronización de tema de [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Barra superior | `Super + Shift + Space` | `omarchy toggle bar` |
| Escritorio a pantalla completa (sin barra, sin huecos) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animaciones, desenfoque y sombras | — | `omarchy toggle animations` |
| Panel táctil | tecla `Touchpad Toggle` | `omarchy device touchpad` |
| Pantalla táctil | — | `omarchy device touchscreen` |
| Suspender | — | `omarchy toggle suspend` |
| GPU híbrida | — | `omarchy device gpu hybrid` |

Los interruptores del panel táctil, la pantalla táctil y la GPU híbrida están en _Activar > Hardware_ (`Super + Ctrl + H`) en lugar de en Alternar, ya que solo aparecen cuando realmente tienes ese hardware. Un panel táctil o una pantalla táctil que apagas permanece apagado después de un reinicio.

_Apariencia_ contiene la barra superior (en _Barra de menú_) y las animaciones, además de algunas cosas que no son comandos de `omarchy toggle` pero se comportan igual: el porcentaje de batería en la barra superior, la distribución predeterminada del espacio de trabajo y, en _Ventanas_, los huecos entre ventanas (`Super + Shift + Backspace`) y el aspecto cuadrado con 1 ventana (`Super + Ctrl + Backspace`).

Cuando el escritorio no tiene una GPU con la que dibujar y tiene que dibujar con la CPU, como en las Mac cuya GPU aún no tiene soporte, en la mayoría de las máquinas virtuales o cuando un controlador gráfico no se carga, Omarchy desactiva las animaciones, el desenfoque y las sombras durante esa sesión y te lo avisa una vez con una notificación. _Apariencia > Activar animaciones_ los vuelve a activar, y Omarchy también recuerda eso para sesiones posteriores.

Para comprobar un interruptor desde un script, usa `omarchy toggle enabled`, que responde con su código de salida:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

La mayoría de los interruptores son un archivo de marca en `~/.local/state/omarchy/toggles/`. Las marcas se nombran según el estado desactivado (`screensaver-off`, `suspend-off`, `bar-off`), así que su presencia significa que la función está desactivada.

### Indicadores en la barra superior

Cuando un modo está activado, aparece un pequeño glifo en el centro de la barra superior, junto al reloj. Haz clic en él para volver a desactivar el modo. Consulta [indicadores](09-the-top-bar.md#indicators) para saber qué significa cada uno y cómo mantenerlos siempre visibles.

### Luz nocturna

La luz nocturna calienta la pantalla a 4000K, y al volver a desactivarla vuelve a 6500K. Actívala desde el menú de interruptores (`Super + Ctrl + O`) o con `omarchy toggle nightlight`. La controla un programa llamado hyprsunset, que el interruptor inicia por ti si aún no está en ejecución.

Por defecto, la pantalla permanece intacta hasta que pides calidez. Si prefieres que cambie según el reloj, abre _Configurar > Configuración > Hyprsunset_ y reemplaza el perfil con un perfil por horario:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Luego haz que hyprsunset inicie al iniciar sesión añadiendo `o.launch_on_start("hyprsunset")` a `~/.config/hypr/autostart.lua`. El par 4000K/6500K que usa el interruptor es fijo, así que _Configurar > Configuración > Hyprsunset_ también es donde debes ir si quieres una temperatura distinta.

### No molestar

`Super + Ctrl + Alt + ,` silencia las notificaciones, y el indicador de la campana tachada permanece en la barra superior mientras está activado. No se pierde nada: las notificaciones silenciadas se retienen, y `Super + Shift + Alt + ,` vuelve a mostrar las últimas en pantalla. Consulta [silenciar notificaciones](12-notices.md#silencing-notifications) para saber qué sigue pasando.

### Inactividad

Cuando dejas de usar la máquina, el protector de pantalla se inicia después de dos minutos y medio y la pantalla se bloquea después de cinco. Los tiempos están en un bloque `idle` de nivel superior en `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Ambos números son segundos contados desde el momento en que entraste en inactividad, no uno desde el otro. Así que, con los valores predeterminados, la pantalla de bloqueo toma el control a los cinco minutos, haya aparecido o no el protector de pantalla. Guarda el archivo y el shell adopta los nuevos tiempos de inmediato.

Si cierras el protector de pantalla antes de que se cumpla el plazo de bloqueo, eso cuenta como actividad y el bloqueo pendiente se cancela. No te vas a quedar bloqueado por echarle un vistazo a tu máquina.

Para dejar de bloquear por inactividad por completo, `Super + Ctrl + I` (o `omarchy toggle idle`) activa permanecer despierto, y el indicador de la taza de café aparece en la barra superior. Ese es el que debes pulsar antes de una presentación larga o una compilación que quieres observar. Púlsalo de nuevo para volver a la normalidad. `omarchy toggle idle status` imprime el estado actual como JSON si lo necesitas desde un script.

Esto va del bloqueo y el protector de pantalla, no de la energía. La suspensión y la hibernación tienen su propia configuración en [suspensión del sistema](37-system-sleep.md).

### El protector de pantalla

El protector de pantalla de Omarchy es arte ASCII que pasa por efectos de texto aleatorios, una instancia por monitor. Cualquier tecla, clic, desplazamiento o movimiento del ratón lo cierra.

Puedes iniciarlo cuando quieras desde _Sistema > Protector de pantalla_ (`Super + Esc` abre el menú Sistema), lo que lo fuerza a aparecer incluso si desactivaste el protector de pantalla por inactividad. Por defecto no tiene su propia combinación de teclas.

`omarchy toggle screensaver` es lo que desactiva el de inactividad, si prefieres pasar directamente de trabajar a bloqueado.

El logotipo que dibuja lo puedes cambiar tú, en _Apariencia > Marca > Protector de pantalla_. Sube un png o svg y Omarchy lo convierte a ASCII. Consulta [marca](42-branding.md).

### La pantalla de bloqueo

`Super + Ctrl + L` bloquea la máquina. Eso ejecuta la pantalla de bloqueo del shell de Omarchy, apaga la pantalla, restablece la distribución de tu teclado a la primera para que no escribas tu contraseña en el alfabeto equivocado y, si lo tienes en ejecución, bloquea 1Password al salir.

La pantalla de bloqueo acepta una contraseña, y también aceptará una huella digital una vez que hayas configurado una. Eso, y las demás formas de autenticarte, se explican en [autenticación por hardware](38-hardware-authentication.md).
