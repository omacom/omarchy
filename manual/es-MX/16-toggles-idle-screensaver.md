# Interruptores, inactividad y el salvapantallas

Mucho de lo que cambias día a día no es realmente un ajuste. Es un modo que activas por una hora y luego desactivas: luz nocturna mientras trabajas hasta tarde, no molestar mientras estás presentando, mantenerte despierto mientras ves algo. Omarchy los llama interruptores, y todos funcionan igual: un atajo, una entrada de menú y un comando, todos apuntando al mismo interruptor.

Este capítulo también cubre qué pasa cuando te alejas: el salvapantallas, el bloqueo por inactividad y la pantalla de bloqueo.

### El menú de interruptores

`Super + Ctrl + O` abre _Activar > Interruptores_ directamente, o puedes llegar ahí desde el menú de Omarchy (`Super + Space`). Los interruptores de cómo se ve el escritorio están junto a él, en _Apariencia_.

Desde la terminal, los mismos interruptores son `omarchy toggle <thing>`. Ejecuta `omarchy toggle` solo para ver todo el grupo.

| Interruptor | Atajo | Comando |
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
| Suspensión | — | `omarchy toggle suspend` |
| GPU híbrida | — | `omarchy device gpu hybrid` |

Los interruptores del touchpad, la pantalla táctil y la GPU híbrida están en _Activar > Hardware_ (`Super + Ctrl + H`) en lugar de en Interruptores, ya que solo aparecen cuando realmente tienes ese hardware. Un touchpad o una pantalla táctil que apagues permanecerá apagado después de un reinicio.

_Apariencia_ contiene la barra superior (en _Barra de menú_) y las animaciones, además de algunas cosas que no son comandos `omarchy toggle` pero se comportan igual: el porcentaje de batería en la barra superior, el diseño predeterminado del espacio de trabajo y, en _Ventanas_, los espacios entre ventanas (`Super + Shift + Backspace`) y la proporción cuadrada de 1 ventana (`Super + Ctrl + Backspace`).

Cuando el escritorio no tiene una GPU con la que dibujar y tiene que dibujar con la CPU, como en las Mac cuya GPU aún no es compatible, en la mayoría de las máquinas virtuales o cuando un controlador de gráficos no se carga, Omarchy desactiva las animaciones, el desenfoque y las sombras durante esa sesión y te lo avisa una vez con una notificación. _Apariencia > Activar animaciones_ los vuelve a activar, y Omarchy también recuerda eso para sesiones posteriores.

Para comprobar un interruptor desde un script, usa `omarchy toggle enabled`, que responde con su código de salida:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

La mayoría de los interruptores son un archivo de marca en `~/.local/state/omarchy/toggles/`. Las marcas se nombran según el estado apagado (`screensaver-off`, `suspend-off`, `bar-off`), así que su presencia significa que la función está desactivada.

### Indicadores en la barra superior

Cuando un modo está activado, aparece un pequeño glifo en el centro de la barra superior, junto al reloj. Haz clic en él para volver a desactivar el modo. Consulta [indicadores](09-the-top-bar.md#indicators) para saber qué significa cada uno y cómo mantenerlos siempre visibles.

### Luz nocturna

La luz nocturna calienta la pantalla a 4000K, y al activarla de nuevo vuelve a 6500K. Actívala desde el menú de interruptores (`Super + Ctrl + O`) o con `omarchy toggle nightlight`. La controla un programa llamado hyprsunset, que el interruptor inicia por ti si aún no está en ejecución.

Por defecto, la pantalla no se toca hasta que pides calidez. Si prefieres que cambie según el reloj, abre _Configuración > Config > Hyprsunset_ y reemplaza el perfil con un perfil por hora:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Luego inicia hyprsunset al iniciar sesión agregando `o.launch_on_start("hyprsunset")` a `~/.config/hypr/autostart.lua`. El par 4000K/6500K que usa el interruptor es fijo, así que _Configuración > Config > Hyprsunset_ también es donde vas si quieres otra temperatura.

### No molestar

`Super + Ctrl + Alt + ,` silencia las notificaciones, y el indicador de la campana tachada permanece en la barra superior mientras está activado. No se pierde nada: las notificaciones silenciadas se retienen, y `Super + Shift + Alt + ,` vuelve a mostrar las últimas en pantalla. Consulta [silenciar notificaciones](12-notices.md#silencing-notifications) para saber qué sigue pasando.

### Inactividad

Cuando dejas de usar la máquina, el salvapantallas se inicia después de dos minutos y medio y la pantalla se bloquea después de cinco. Los tiempos están en un bloque `idle` de nivel superior en `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Ambos números son segundos contados desde el momento en que entraste en inactividad, no uno desde el otro. Así que, con los valores predeterminados, la pantalla de bloqueo toma el control a los cinco minutos, haya funcionado o no el salvapantallas. Guarda el archivo y el shell adopta los nuevos tiempos de inmediato.

Si descartas el salvapantallas antes del plazo de bloqueo, eso cuenta como actividad y el bloqueo pendiente se cancela. No te quedas bloqueado por echar un vistazo a tu máquina.

Para dejar de bloquear por inactividad por completo, `Super + Ctrl + I` (o `omarchy toggle idle`) activa mantenerse despierto, y el indicador de la taza de café aparece en la barra superior. Ese es el que debes presionar antes de una presentación larga o una compilación que quieres observar. Presiónalo de nuevo para volver a la normalidad. `omarchy toggle idle status` imprime el estado actual como JSON si lo necesitas desde un script.

Esto trata del bloqueo y el salvapantallas, no de la energía. La suspensión y la hibernación tienen su propia configuración en [suspensión del sistema](37-system-sleep.md).

### El salvapantallas

El salvapantallas de Omarchy es arte ASCII que pasa por efectos de texto aleatorios, una instancia por monitor. Cualquier tecla, clic, desplazamiento o movimiento del mouse lo cierra.

Puedes iniciarlo bajo demanda desde _Sistema > Salvapantallas_ (`Super + Esc` abre el menú Sistema), lo que lo fuerza aunque hayas desactivado el salvapantallas por inactividad. Por defecto no tiene su propio atajo.

`omarchy toggle screensaver` es lo que desactiva el de inactividad, si prefieres pasar directo del trabajo al bloqueo.

El logotipo que dibuja es tuyo para cambiarlo, en _Apariencia > Marca > Salvapantallas_. Sube un png o svg y Omarchy lo convierte a ASCII. Consulta [identidad visual](42-branding.md).

Ese se llama Terminal Effects, y es el predeterminado, pero no es el único. Elige _Medusa_ en _Apariencia > Salvapantallas_ para ver medusas translúcidas nadando hacia la luz, con los colores de tu tema. Al elegir uno, se muestra de inmediato.

_Instalar_ debajo de la lista agrega uno desde un repositorio git (`omarchy screensaver install <url>`), y _Actualizar_ y _Eliminar_ aparecen una vez que tienes algunos propios. O haz que tu agente cree uno desde cero: pide tostadoras voladoras, un campo de estrellas o lo que recuerdes con cariño, y la skill omarchy-make-screensaver lo lleva desde ahí. Un salvapantallas hecho por otra persona es código que se ejecuta en tu máquina, como un [plugin](46-shell-plugins.md), así que instala solo de personas en las que confíes. En una máquina sin GPU con la que dibujar, como la mayoría de las máquinas virtuales, Omarchy muestra Terminal Effects sea lo que sea que hayas elegido.

### La pantalla de bloqueo

`Super + Ctrl + L` bloquea la máquina. Eso ejecuta la pantalla de bloqueo desde el shell de Omarchy, apaga la pantalla, restablece tu distribución de teclado a la primera para que no escribas tu contraseña en el alfabeto equivocado y, si lo tienes en ejecución, bloquea 1Password al salir.

La pantalla de bloqueo acepta una contraseña, y también aceptará una huella digital una vez que hayas configurado una. Eso, y las demás formas de autenticarte, se cubren en [autenticación por hardware](38-hardware-authentication.md).

`omarchy lock screen layout` elige cómo se ve: `field` para solo el campo de contraseña, `clock` para un reloj grande sobre él, `corner` para un reloj pequeño en la esquina, o `splash` para la misma pantalla que desbloquea tu unidad. `omarchy lock screen blur off` deja el fondo de pantalla nítido, y `omarchy-shell lock preview` muestra el resultado sin bloquear. Algunos temas traen su propia pantalla de bloqueo, y la tuya vuelve cuando cambias al siguiente tema.
