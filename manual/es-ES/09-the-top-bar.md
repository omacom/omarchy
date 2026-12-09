# La barra superior

La franja a lo largo de la parte superior de tu pantalla es la barra superior. Muestra tus espacios de trabajo, el reloj y el estado del sonido, la red, la batería y todo lo demás, y cada icono en ella abre un panel donde cambias esas cosas. Es la única pieza del escritorio que siempre está en pantalla, así que vale la pena saber qué hacen todos esos glifos diminutos.

La barra superior es parte de la shell de Omarchy, el único programa que también dibuja el menú, las notificaciones, las ventanas emergentes de volumen y brillo y la pantalla de bloqueo. Por eso combina a la perfección con todo lo demás y por eso un panel se abre al instante en lugar de iniciar una app nueva.

## Qué trae por defecto

La barra superior tiene tres secciones:

- **Izquierda:** el logotipo de Omarchy (que abre el menú de Omarchy) y los indicadores de espacios de trabajo.
- **Centro:** los [indicadores](#indicators) de estado, el reloj, Elsewhen (un reloj mundial), el clima y una insignia de actualización de Omarchy.
- **Derecha:** la bandeja del sistema (iconos de las apps en ejecución), la distribución del teclado, agentes, bluetooth, audio, red, pantalla y energía.

![La izquierda de la barra superior: el logotipo de Omarchy y los números de los espacios de trabajo](images/top-bar-left.webp)
![El centro de la barra superior: indicadores de estado, el reloj, el reloj mundial y el clima](images/top-bar-center.webp)

![La derecha de la barra superior: la bandeja, luego agentes, bluetooth, audio, pantalla, red y energía](images/top-bar-right.webp)

Algunos de esos solo aparecen cuando tienen algo que decir:

- La distribución del teclado aparece solo si configuraste más de una distribución o método de entrada.
- La insignia de actualización aparece solo cuando hay una actualización de Omarchy esperando.
- Un widget de cámara aparece a la derecha mientras tu cámara web está en uso, con gama, contraste y saturación para su imagen.
- Un widget de Shure MV7+ aparece a la derecha mientras ese micrófono está conectado.

## Hacer clic por todas partes

Casi todos los widgets hacen algo con el clic izquierdo, derecho y central, y varios responden a la rueda del ratón. Esta es la parte que la gente se pierde: en los botones derecho y central es donde se esconde mucho de lo bueno.

| Componente | Izquierdo | Derecho | Central / desplazamiento |
| --- | --- | --- | --- |
| Menú | Menú de Omarchy | Terminal nueva | — |
| Espacios de trabajo | Enfocar ese espacio de trabajo en este monitor | — | Desplazamiento: espacio de trabajo siguiente/anterior |
| Reloj | Ventana emergente del calendario | Alternar el formato de la etiqueta | Central: selector de zona horaria |
| Reloj mundial | Panel del reloj mundial | Actualizar | Central: actualizar |
| Tiempo | Ventana emergente del pronóstico | Tiempo completo como notificación | Central: actualizar |
| Audio | Panel de audio | Silenciar | Central: panel · desplazamiento: volumen |
| Micrófono | Silenciar el micrófono | — | Central: panel de audio · desplazamiento: volumen de entrada |
| Red | Panel de red | — | — |
| Bluetooth | Panel de Bluetooth | Activar/desactivar la radio | — |
| Pantalla | Panel de pantalla | — | Desplazamiento: brillo |
| Energía | Panel de energía | Activar/desactivar el porcentaje de batería | — |
| Multimedia | Reproducir/pausar | Ventana emergente de la portada | Central: siguiente · desplazamiento: anterior/siguiente |
| Agentes | Panel de agentes | Iniciar tu agente | Central: actualizar el uso |
| Bandeja | Pasa el ratón para mostrar el cajón | Clic derecho en los chevrones para administrar | — |
| Actualización de Omarchy | Ejecutar la actualización | — | — |

No todo lo de esa tabla está en tu barra superior desde el principio. El widget multimedia (qué se está reproduciendo ahora, con una pista y un artista que se desplazan) y el widget del micrófono están integrados, pero desactivados por defecto. Agrégalos si los quieres, como se describe en [reorganizar la barra](#rearranging-the-bar).

## Los paneles

Al hacer clic en un icono de la barra superior se abre un panel, que es una ventana emergente en serio con controles deslizantes, listas y navegación con el teclado, no una descripción emergente. Cada uno también tiene un atajo, así que nunca tienes que apuntarle a un glifo de 16 píxeles:

| Atajo de teclado | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Red |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Pantalla |
| `Super + Ctrl + P` | Energía |
| `Super + Ctrl + Alt + D` | Calendario |
| `Super + Ctrl + Alt + E` | Reloj mundial |
| `Super + Ctrl + X` | Agentes |
| `Super + Ctrl + 1-9` | Activar/desactivar el enésimo panel en la sección derecha |

Los paneles no son meros indicadores. Son donde de verdad se actúa:

- **Audio** tiene un control deslizante de volumen principal, un selector de dispositivo de salida y un mezclador por app, para que puedas bajarle a esa única pestaña del navegador sin tocar todo lo demás.
- **Red** busca Wi-Fi, muestra la intensidad de la señal, se conecta y te permite elegir un proveedor de DNS.
- **Bluetooth** enumera tus dispositivos con conectar/desconectar y niveles de batería. Emparejar uno nuevo se trata en [sonido y Bluetooth](#sound-and-bluetooth).
- **Energía** muestra la carga, el tamaño y la salud de tu batería, y cuánta batería consumió la última suspensión. Grafica las últimas 24 horas de nivel de batería y tiempo con energía (pasa el cursor sobre una hora para ver qué consumió) junto con tu tiempo de pantalla encendida. También limita la carga para cuidar la batería (con una carga única al 100 % para cuando viajas) y cambia los perfiles de energía (recuerda una elección distinta para batería y para corriente alterna).
- **Pantalla** muestra una pantalla a la vez, con su brillo, tamaño del texto, escala, resolución y frecuencia de actualización. Con más de una pantalla, un mapa abajo las muestra todas con sus tamaños relativos: arrastra una junto a otra para acomodarlas, haz clic derecho en una para girarla o cambia toda la configuración entre Extender y Duplicar. Consulta [monitores](34-monitors.md) para saber más.
- **Reloj** abre una cuadrícula mensual con números de semana ISO y navegación por meses.
- **Reloj mundial** mantiene una fila por ciudad, con su clima y cómo va su día. La búsqueda encuentra pueblos además de zonas horarias, así que Fort Lauderdale es Fort Lauderdale y no Nueva York. Si la línea de arriba nombra la ciudad equivocada, haz clic en ella y di dónde estás. Elige un lugar en otra zona horaria y el reloj del sistema también se mueve ahí, lo cual es útil cuando viajas. Pasa el cursor sobre una ciudad y haz clic en el botón de la persona para decir quién vive ahí: nombres simples, o identificadores de GitHub con `@` para traer también sus caras.

Cada panel también acepta el teclado además del ratón: las flechas se mueven, `Return` activa, `Tab` pasa al panel vecino y `Esc` cierra.

`Super + Ctrl + 1-9` cuenta los paneles de izquierda a derecha en la sección derecha, saltándose la bandeja porque no tiene panel propio. Así que el número coincide con el icono al que apuntarías.

### Tailscale y Dropbox

Aparecen dos widgets más en la barra superior solo cuando instalas el servicio correspondiente desde _Instalar > Servicio_, y ambos hacen más que reportar el estado. Consulta [aplicaciones y servicios comerciales](22-commercial-apps-services.md) para conocer los servicios en sí.

El panel de **Tailscale** conecta y desconecta tu tailnet (la red privada que Tailscale crea con tus máquinas), cambia entre cuentas y elige un nodo de salida, una máquina por la que sale tu tráfico de internet (tanto tus propias máquinas como las regiones de Mullvad aparecen en esa lista).

También explora tus máquinas. Con una seleccionada, `s` le envía archivos por Taildrop, la transferencia de archivos de Tailscale, que es la manera más rápida de mover un archivo a tu teléfono o a otra portátil. `c` copia la IP de la máquina, `n` su nombre y `d` su nombre DNS completo. También hay un botón de envío en cada fila de máquina, por si prefieres hacer clic. Lo mismo desde la terminal es `omarchy tailscale send <machine> [file...]`. Consulta [redes](36-networking.md) para saber más.

El panel de **Dropbox** gestiona el inicio de sesión, muestra cuánto almacenamiento has usado y enumera los archivos sincronizados recientemente.

Quitar cualquiera de los dos servicios también retira su widget de la barra superior.

## Sonido y Bluetooth

Dos paneles cubren todo lo relacionado con lo que oyes y lo que te oye: Audio con `Super + Ctrl + A` y Bluetooth con `Super + Ctrl + B`. Ambos también se abren desde sus iconos en la barra superior.

### Conectar auriculares, altavoces, ratones y teclados Bluetooth

1. Pon el dispositivo en modo de emparejamiento. Normalmente eso es mantener pulsado su botón de encendido o de Bluetooth hasta que parpadee una luz.
2. Abre el panel de Bluetooth con `Super + Ctrl + B`. Busca en cuanto se abre. Si Bluetooth está apagado, enciéndelo primero en el panel.
3. Encuentra el dispositivo bajo _DISPONIBLES_ y pulsa _Emparejar_.

Eso es todo. El dispositivo sube a _CONECTADOS_ y, a partir de ahí, se reconecta solo cuando se enciende cerca. Se queda en el panel bajo _EMPAREJADOS_ mientras está lejos, donde puedes _Conectar_ manualmente, _Desconectar_ o _Olvidar_ para empezar de nuevo.

Si el sonido sigue saliendo de el portátil después de que se conectan los auriculares, elígelos como salida en el panel de Audio.

### Elegir por dónde sale y por dónde entra el sonido

El panel de Audio tiene tres partes:

- _SALIDA_ tiene el volumen y todos los lugares por los que puede salir el sonido: las altavoces de el portátil, auriculares, un monitor por HDMI, una bocina Bluetooth. Haz clic en uno para enviar todo ahí, incluido lo que ya se está reproduciendo.
- _ENTRADA_ hace lo mismo con los micrófonos.
- _FUENTES_ enumera cada app que está emitiendo sonido ahora mismo con un volumen propio, para que puedas bajarle a una pestaña del navegador o a un juego sin tocar el resto. Solo aparece mientras algo se está reproduciendo.

En el teclado, las teclas de volumen y silencio hacen lo que esperas, y `Alt` con volumen arriba o abajo se mueve en pasos más finos. `Shift + Mute` salta a la siguiente salida, que es la manera rápida de alternar entre altavoces y auriculares. La tecla de silencio del micrófono silencia el micrófono.

### Desde la terminal

| Comando | Qué hace |
| --- | --- |
| `omarchy bluetooth status` | Si Bluetooth está encendido y qué está conectado |
| `omarchy bluetooth on`, `off`, `toggle` | La radio Bluetooth, recordada entre reinicios |
| `omarchy bluetooth scan` | Buscar dispositivos cercanos |
| `omarchy bluetooth pair "AirPods Pro"` | Emparejar, confiar y conectar un dispositivo, por nombre o dirección |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Lo mismo que los botones del panel |
| `omarchy audio output switch` | Saltar a la siguiente salida |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volumen, o `+1` y `-1` para pasos finos |
| `omarchy audio input mute` | Silenciar o reactivar el micrófono |

Si el sonido o Bluetooth deja de funcionar por completo, consulta [solución de problemas](50-troubleshooting.md).

## Indicadores

El pequeño grupo en el centro es el widget de indicadores. Son glifos de estado para los modos que activaste: no molestar, luz nocturna, un [recordatorio](13-reminders.md) en cola, una grabación de pantalla activa y mantenerse despierto, además de advertencias rojas mientras sudo sin contraseña o el [inicio de sesión sin contraseña](49-security.md#passwordless-login) esté activado. Se encienden cuando el modo está activo y en caso contrario no estorban. Pasa el cursor justo al lado de ellos, donde se colocarían los inactivos, y esos aparecen atenuados, para que puedas hacer clic en uno y activarlo sin saber su atajo. Hacer clic en uno activo lo vuelve a desactivar. Uno más es solo de estado: una sesión remota se enciende en rojo mientras alguien está conectado a esta máquina a través de gliff. Los modos en sí se tratan en [conmutadores](16-toggles-idle-screensaver.md).

Si prefieres que siempre estén visibles, establece `alwaysShow` en `true` en la entrada `omarchy.indicators` en [el archivo de configuración](#the-config-file). Y si solo te importan algunos de ellos, enumera los que quieres en `items`: `["Dnd", "Reminder", "NightLight"]`. Puedes tener más de un widget de indicadores, para que distintas secciones muestren distintos subconjuntos.

## Reordenar la barra

No tienes que abrir un archivo de configuración para mover las cosas. Lo haces con el ratón:

- **Mover la barra.** Agarra un pedazo vacío de la barra alrededor del centro y arrástralo hacia otro borde de la pantalla, y la barra se mueve ahí. Izquierda, derecha, arriba o abajo funcionan, y cada widget se adapta (las barras verticales recurren a formas compactas de solo iconos). Mantener pulsado el clic inicia el mismo arrastre.
- **Cambiar su fondo.** Haz doble clic izquierdo en ese mismo espacio vacío para recorrer el fondo de la barra de transparente a cristalino a opaco.
- **Mover un widget.** Arrastra cualquier widget para reordenarlo o lanzarlo a otra sección. Los demás widgets se separan para hacer espacio donde va a caer.

El centro de la barra es una caja: lo que sea que esté en ella permanece centrado como un solo grupo, y los componentes a cada lado cuelgan de sus bordes. Mientras arrastras un componente, la caja se muestra como un contorno, o una línea a través de la barra cuando está vacía, y puedes soltar dentro de ella o junto a ella. Cuando el componente vaya a soltarse dentro de la caja, esta crece para acogerlo.

Un componente que quieres cerca pero no siempre a la vista puede ir en el cajón de la bandeja: arrástralo a la bandeja y el cajón se abre para recibirlo. Se coloca ahí después de los iconos de las aplicaciones, y aparece siempre que se abre el cajón y mantiene su cajón abierto mientras su panel está abierto. Arrástralo de vuelta a la barra para devolverlo.

Si prefieres elegir desde un menú, _Apariencia > Barra superior_ tiene la posición, y _Fondo de la barra_ elige cómo se dibuja la barra: _Barra opaca_, _Barra cristalina_ (translúcida, con lo que hay detrás desenfocado) o _Barra transparente_.

Todo esto también se puede hacer con comandos, que es lo que quieres para una configuración de [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Para añadir o quitar un componente por completo, usa los comandos de complementos. `omarchy plugin list` muestra cada componente que conoce el shell con su id, y luego:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Ocultar la barra

`Super + Shift + Space` oculta la barra y la vuelve a mostrar. Los paneles y los atajos siguen funcionando, solo recuperas los píxeles. También está en el menú bajo _Apariencia > Barra superior > Ocultar barra_.

## El archivo de configuración

Todo se guarda en `~/.config/omarchy/shell.json`, bajo la clave `bar`. Esta es una versión recortada:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Cada widget es una entrada en uno de los cinco arreglos de disposición, y su configuración va en línea en esa entrada. No hay un archivo de configuración aparte ni un subobjeto `config`. El `format`, el `formatAlt` del reloj (a lo que el clic derecho recorre) y el `verticalFormat` viven justo ahí en `{ "id": "omarchy.clock" }`.

`center` es la caja en el centro de la barra: todo lo que está en ella se centra en la pantalla como un solo grupo. `centerBegin` y `centerEnd` cuelgan de cada lado de la caja, que es como el reloj se queda justo en el centro aun cuando el tiempo y la insignia de actualización van y vienen. Pon más de un componente en `center` y se centran juntos; déjalo vacío y `centerBegin` y `centerEnd` se encuentran en el centro de la barra.

Una regla que vale la pena interiorizar: **en cuanto tienes tu propio `shell.json`, ese es el que cuenta**. Hasta que personalizas algo, la shell lee el archivo por defecto de Omarchy. En el momento en que arrastras un widget, ejecutas `omarchy bar` o editas el archivo tú mismo, es tuyo. Omarchy no fusiona sus valores por defecto en tu archivo, así que los nuevos widgets por defecto en futuras versiones de Omarchy no aparecerán en tu barra automáticamente. `omarchy bar defaults` regresa la disposición de fábrica cuando quieras empezar de cero.

El mismo archivo también guarda tus tiempos de inactividad en el nivel superior, fuera de la clave `bar`. Consulta [inactividad](16-toggles-idle-screensaver.md#idle).
