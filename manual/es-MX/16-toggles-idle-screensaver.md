# Interruptores, inactividad y el protector de pantalla

Mucho de lo que cambias a diario en realidad no es un ajuste. Es un modo que activas por una hora y luego desactivas: luz nocturna mientras trabajas hasta tarde, no molestar mientras haces una presentación, mantener despierto mientras ves algo. Omarchy los llama interruptores, y todos funcionan igual: una tecla de acceso rápido, una opción en un menú y un comando, todos sobre el mismo interruptor.

Este capítulo también cubre lo que pasa cuando te alejas: el protector de pantalla, el bloqueo por inactividad y la pantalla de bloqueo.

### El menú de interruptores

`Super + Ctrl + O` abre directamente _Activar > Alternar_, o puedes llegar ahí desde el menú de Omarchy (`Super + Space`). Los interruptores sobre cómo se ve el escritorio están junto a él, en _Apariencia_.

Desde la terminal, los mismos interruptores son `omarchy toggle <thing>`. Ejecuta `omarchy toggle` por sí solo para ver todo el grupo.

| Interruptor | Tecla de acceso rápido | Comando |
| ------ | ------ | ------- |
| Luz nocturna | — | `omarchy toggle nightlight` |
| Silenciar notificaciones | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Mantener despierto (sin bloqueo por inactividad) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Captura de fallos | — | `omarchy toggle crash-capture` |
| Protector de pantalla | — | `omarchy toggle screensaver` |
| Sincronización de tema de [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Barra superior | `Super + Shift + Space` | `omarchy toggle bar` |
| Escritorio a pantalla completa (sin barra, sin espacios) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animaciones, desenfoque y sombras | — | `omarchy toggle animations` |
| Panel táctil | tecla `Touchpad Toggle` | `omarchy device touchpad` |
| Pantalla táctil | — | `omarchy device touchscreen` |
| Suspender | — | `omarchy toggle suspend` |
| GPU híbrida | — | `omarchy device gpu hybrid` |

Los interruptores del panel táctil, la pantalla táctil y la GPU híbrida están en _Activar > Hardware_ (`Super + Ctrl + H`) y no en Alternar, porque solo aparecen cuando realmente tienes ese hardware. Un panel táctil o una pantalla táctil que apagas permanece apagado después de un reinicio.

_Apariencia_ contiene la barra superior (en _Barra de menú_) y las animaciones, además de algunas cosas que no son comandos de `omarchy toggle` pero se comportan igual: el porcentaje de batería en la barra superior, el diseño predeterminado del espacio de trabajo y, en _Ventanas_, los espacios entre ventanas (`Super + Shift + Backspace`) y la proporción cuadrada de 1 ventana (`Super + Ctrl + Backspace`).

Cuando el escritorio no tiene una GPU con la que dibujar y tiene que dibujar con la CPU, como en Macs cuya GPU aún no es compatible, en la mayoría de las máquinas virtuales o cuando un controlador de gráficos no carga, Omarchy desactiva las animaciones, el desenfoque y las sombras durante esa sesión y te lo avisa una vez con una notificación. _Apariencia > Animaciones activadas_ los trae de vuelta, y Omarchy también lo recuerda para sesiones posteriores.

Para consultar un interruptor desde un script, usa `omarchy toggle enabled`, que responde con su código de salida:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

La mayoría de los interruptores son un archivo de marca en `~/.local/state/omarchy/toggles/`. Las marcas se nombran por el estado desactivado (`screensaver-off`, `suspend-off`, `bar-off`), así que su presencia significa que la función está desactivada.

### Indicadores en la barra superior

Cuando un modo está activado, aparece un pequeño glifo en el centro de la barra superior, junto al reloj. Haz clic en él para desactivar el modo. Consulta [indicadores](09-the-top-bar.md#indicators) para saber qué significa cada uno y cómo mantenerlos siempre visibles.

### Luz nocturna

La luz nocturna calienta la pantalla a 4000K, y al activarla de nuevo vuelve a 6500K. Actívala desde el menú de interruptores (`Super + Ctrl + O`) o con `omarchy toggle nightlight`. La controla un programa llamado hyprsunset, que el interruptor inicia por ti si aún no está en ejecución.

Por defecto, la pantalla se queda intacta hasta que pides calidez. Si prefieres que cambie según el reloj, abre _Configuración > Config > Hyprsunset_ y reemplaza el perfil con un perfil por hora:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Luego inicia hyprsunset al iniciar sesión agregando `o.launch_on_start("hyprsunset")` a `~/.config/hypr/autostart.lua`. El par 4000K/6500K que usa el interruptor es fijo, así que _Configuración > Config > Hyprsunset_ también es donde vas si quieres otra temperatura.

### No molestar

`Super + Ctrl + Alt + ,` silencia las notificaciones, y el indicador de la campana tachada se queda en la barra superior mientras está activado. Nada se pierde: las notificaciones silenciadas se retienen, y `Super + Shift + Alt + ,` vuelve a mostrar las últimas en pantalla. Consulta [silenciar las notificaciones](12-notices.md#silencing-notifications) para saber qué sigue pasando.

### Inactividad

Cuando dejas de usar la máquina, el protector de pantalla inicia después de dos minutos y medio y la pantalla se bloquea después de cinco. Los tiempos están en un bloque `idle` de nivel superior en `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Ambos números son segundos contados desde el momento en que entraste en inactividad, no uno desde el otro. Así que, con los valores predeterminados, la pantalla de bloqueo toma el control a los cinco minutos, haya aparecido o no el protector de pantalla. Guarda el archivo y la shell recoge los nuevos tiempos de inmediato.

Si descartas el protector de pantalla antes del plazo de bloqueo, eso cuenta como actividad y el bloqueo pendiente se cancela. No te bloquea por echarle un vistazo a tu máquina.

Para dejar de bloquear por inactividad por completo, `Super + Ctrl + I` (o `omarchy toggle idle`) activa mantener despierto, y el indicador de la taza de café aparece en la barra superior. Ese es el que debes activar antes de una presentación larga o una compilación que quieres ver. Actívalo de nuevo para volver a la normalidad. `omarchy toggle idle status` imprime el estado actual como JSON si lo necesitas desde un script.

Esto tiene que ver con el bloqueo y el protector de pantalla, no con la energía. La suspensión y la hibernación tienen su propia configuración en [suspensión del sistema](37-system-sleep.md).

### El protector de pantalla

El protector de pantalla de Omarchy es arte ASCII que pasa por efectos de texto aleatorios, una instancia por monitor. Cualquier tecla, clic, desplazamiento o movimiento del ratón lo cierra.

Puedes iniciarlo cuando quieras desde _Sistema > Protector de pantalla_ (`Super + Esc` abre el menú Sistema), lo que lo fuerza a aparecer incluso si desactivaste el protector de pantalla por inactividad. Por defecto no tiene una tecla de acceso rápido propia.

`omarchy toggle screensaver` es lo que desactiva el de inactividad, si prefieres pasar directo de trabajar a bloqueado.

El logotipo que dibuja puedes cambiarlo en _Apariencia > Marca > Protector de pantalla_. Sube un png o svg y Omarchy lo convierte a ASCII. Consulta [marca](42-branding.md).

Ese se llama Terminal Effects, y es el predeterminado, pero no es el único. Elige _Medusa_ en _Apariencia > Protector de pantalla_ para ver medusas translúcidas nadando hacia la luz, con los colores de tu tema. Al elegir uno, se muestra de inmediato.

_Instalar_, debajo de la lista, agrega uno desde un repositorio git (`omarchy screensaver install <url>`), y _Actualizar_ y _Eliminar_ aparecen una vez que tienes algunos tuyos. O pídele a tu agente que haga uno desde cero: pide tostadoras voladoras, un campo de estrellas o lo que recuerdes con cariño, y la skill omarchy-make-screensaver se encarga a partir de ahí. Un protector de pantalla que hizo otra persona es código que se ejecuta en tu máquina, como un [complemento](46-shell-plugins.md), así que instala solo de personas en las que confíes. En una máquina sin GPU con la que dibujar, como la mayoría de las máquinas virtuales, Omarchy muestra Terminal Effects sin importar cuál hayas elegido.

### La pantalla de bloqueo

`Super + Ctrl + L` bloquea la máquina. Eso ejecuta la pantalla de bloqueo de la shell de Omarchy, apaga la pantalla, restablece la distribución de tu teclado a la primera para que no escribas tu contraseña en el alfabeto equivocado y, si lo tienes en ejecución, bloquea 1Password al salir.

La pantalla de bloqueo acepta una contraseña, y también aceptará una huella dactilar una vez que hayas configurado una. Eso, y las demás formas de autenticarte, están cubiertos en [autenticación por hardware](38-hardware-authentication.md).

`omarchy lock screen layout` elige cómo se ve: `field` para solo el campo de contraseña, `clock` para un reloj grande sobre él, `corner` para un reloj pequeño en la esquina, o `splash` para la misma pantalla que desbloquea tu unidad. `omarchy lock screen blur off` deja el fondo de pantalla nítido, y `omarchy-shell lock preview` muestra el resultado sin bloquear. Algunos temas traen una pantalla de bloqueo propia, y la tuya vuelve cuando cambias al siguiente tema. Si eliges otra apariencia sobre ella, `omarchy lock screen layout theme` vuelve a la del tema.
