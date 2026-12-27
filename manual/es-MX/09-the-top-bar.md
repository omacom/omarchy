# La barra superior

La franja que va a lo largo de la parte superior de tu pantalla es la barra superior. Muestra tus espacios de trabajo, el reloj y el estado del sonido, la red, la batería y todo lo demás, y cada icono de la barra abre un panel donde cambias esas cosas. Es la única parte del escritorio que siempre está en pantalla, así que vale la pena saber qué hacen todos esos glifos pequeños.

La barra superior forma parte del shell de Omarchy, el único programa que también dibuja el menú, las notificaciones, las ventanas emergentes de volumen y brillo y la pantalla de bloqueo. Por eso combina perfectamente con todo lo demás y por eso un panel se abre al instante en lugar de iniciar una aplicación nueva.

## Qué trae por defecto

La barra superior tiene tres secciones:

- **Izquierda:** el logo de Omarchy (que abre el menú de Omarchy) y los indicadores de espacios de trabajo.
- **Centro:** los [indicadores](#indicators) de estado, el reloj, Elsewhen (un reloj mundial), el clima y una insignia de actualización de Omarchy.
- **Derecha:** la bandeja del sistema (iconos de las aplicaciones en ejecución), la distribución del teclado, los agentes, bluetooth, audio, red, pantalla y energía.

![La parte izquierda de la barra superior: el logo de Omarchy y los números de los espacios de trabajo](images/top-bar-left.webp)
![El centro de la barra superior: los indicadores de estado, el reloj, el reloj mundial y el clima](images/top-bar-center.webp)

![La parte derecha de la barra superior: la bandeja, luego los agentes, bluetooth, audio, pantalla, red y energía](images/top-bar-right.webp)

Algunos de esos elementos solo aparecen cuando tienen algo que decir:

- La distribución del teclado aparece solo si configuraste más de una distribución o método de entrada.
- La insignia de actualización aparece solo cuando hay una actualización de Omarchy esperando.
- Un widget de cámara aparece a la derecha mientras tu cámara web está en uso, con gamma, contraste y saturación para su imagen.
- Un widget de Shure MV7+ aparece a la derecha mientras ese micrófono está conectado.

## Al hacer clic

Casi todos los widgets hacen algo con el clic izquierdo, derecho y central, y varios responden a la rueda del mouse. Esta es la parte que la gente se pierde: en los botones derecho y central se esconde mucho de lo bueno.

| Widget | Clic izquierdo | Clic derecho | Clic central / rueda |
| --- | --- | --- | --- |
| Menú | Menú de Omarchy | Nueva terminal | — |
| Espacios de trabajo | Enfocar ese espacio de trabajo en este monitor | — | Rueda: espacio de trabajo siguiente/anterior |
| Reloj | Ventana emergente del calendario | Recorrer el formato de la etiqueta | Central: selector de zona horaria |
| Reloj mundial | Panel del reloj mundial | Actualizar | Central: actualizar |
| Clima | Ventana emergente del pronóstico | Clima completo como notificación | Central: actualizar |
| Audio | Panel de audio | Silenciar | Central: panel · rueda: volumen |
| Micrófono | Silenciar el micrófono | — | Central: panel de audio · rueda: volumen de entrada |
| Red | Panel de red | — | — |
| Bluetooth | Panel de Bluetooth | Activar o desactivar la radio | — |
| Pantalla | Panel de pantalla | — | Rueda: brillo |
| Energía | Panel de energía | Mostrar u ocultar el porcentaje de batería | — |
| Multimedia | Reproducir/pausar | Ventana emergente de la portada | Central: siguiente · rueda: anterior/siguiente |
| Agentes | Panel de agentes | Abrir tu agente | Central: actualizar el uso |
| Bandeja | Pasar el cursor para revelar el cajón | Clic derecho en el cheurón para administrarlo | — |
| Actualización de Omarchy | Ejecutar la actualización | — | — |

No todo lo de esa tabla está en tu barra superior desde el inicio. El widget de multimedia (lo que se está reproduciendo ahora, con la pista y el artista desplazándose) y el widget de micrófono están integrados, pero desactivados por defecto. Agrégalos si los quieres, como se describe en [reorganizar la barra](#rearranging-the-bar).

## Los paneles

Al hacer clic en un icono de la barra superior se abre un panel, que es una ventana emergente en forma, con controles deslizantes, listas y navegación con el teclado, y no una simple descripción emergente. Cada uno también tiene una tecla de acceso rápido, así que nunca tienes que apuntarle a un glifo de 16 píxeles:

| Tecla de acceso rápido | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Red |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Pantalla |
| `Super + Ctrl + P` | Energía |
| `Super + Ctrl + Alt + D` | Calendario |
| `Super + Ctrl + Alt + E` | Reloj mundial |
| `Super + Ctrl + X` | Agentes |
| `Super + Ctrl + 1-9` | Alternar el panel n.º en la sección derecha |

Bluetooth, Audio, Pantalla y Energía también están en el menú de Omarchy bajo _Configuración > Hardware_, y Wi-Fi bajo _Configuración > Red_, cada uno mientras su icono esté en la barra.

Los paneles no son solo lecturas. Son donde realmente haces las cosas:

- **Audio** tiene un control deslizante de volumen maestro, un selector de dispositivo de salida y una mezcladora por aplicación, así que puedes bajarle el volumen a esa única pestaña del navegador sin tocar todo lo demás.
- **Red** busca Wi-Fi, muestra la intensidad de la señal, se conecta y te deja elegir un proveedor de DNS.
- **Bluetooth** enumera tus dispositivos con conectar/desconectar y niveles de batería. Emparejar uno nuevo se explica en [sonido y Bluetooth](#sound-and-bluetooth).
- **Energía** muestra la carga, el tamaño y la salud de tu batería, y cuánta batería usó la última suspensión. Grafica las últimas 24 horas del nivel de batería y del tiempo conectado a la corriente (pasa el cursor sobre una hora para ver cuánto usó) junto con tu tiempo de pantalla encendida. También limita la carga para cuidar la batería (con una carga completa única al 100% para cuando viajas) y cambia los perfiles de energía (recuerda una elección distinta para batería y para AC).
- **Pantalla** muestra una pantalla a la vez, con su brillo, tamaño del texto, escala, resolución y frecuencia de actualización. Con más de una pantalla, un mapa abajo las muestra todas con sus tamaños relativos: arrastra una junto a otra para acomodarlas, haz clic derecho en una para girarla, o cambia toda la configuración entre _Extender_ y _Duplicar_. Consulta [monitores](34-monitors.md) para ver más.
- **Reloj** abre una cuadrícula mensual con números de semana ISO y cambio de mes.
- **Reloj mundial** mantiene una fila por ciudad, con su clima y cómo va su día. La búsqueda encuentra pueblos además de zonas horarias, así que Fort Lauderdale es Fort Lauderdale y no Nueva York. Si la línea de arriba indica la ciudad equivocada, haz clic en ella y di dónde estás. Elige un lugar en otra zona horaria y el reloj del sistema también se mueve ahí, lo que resulta práctico cuando viajas. Pasa el cursor sobre una ciudad y haz clic en el botón de la persona para decir quién vive ahí: nombres simples, o cuentas de GitHub con `@` para traer también sus fotos.

Todos los paneles aceptan el teclado además del mouse: las flechas se mueven, `Return` activa, `Tab` pasa al panel vecino y `Esc` cierra.

`Super + Ctrl + 1-9` cuenta los paneles de izquierda a derecha en la sección derecha, saltándose la bandeja porque no tiene un panel propio. Así que el número coincide con el icono al que le apuntarías.

### Tailscale y Dropbox

Otros dos widgets aparecen en la barra superior solo cuando instalas el servicio correspondiente desde _Instalar > Servicio_, y ambos hacen más que reportar el estado. Consulta [aplicaciones y servicios comerciales](22-commercial-apps-services.md) para ver los servicios mismos.

El panel de **Tailscale** conecta y desconecta tu tailnet (la red privada que Tailscale crea con tus máquinas), cambia entre cuentas y elige un nodo de salida, una máquina por la que sale tu tráfico de internet (tanto tus propias máquinas como las regiones de Mullvad aparecen en esa lista).

También explora tus máquinas. Con una seleccionada, `s` le envía archivos por Taildrop, la transferencia de archivos de Tailscale, que es la forma más rápida de mover un archivo a tu teléfono o a otra laptop. `c` copia la IP de la máquina, `n` su nombre y `d` su nombre DNS completo. También hay un botón de enviar en cada fila de máquina, por si prefieres hacer clic. Lo mismo desde la terminal es `omarchy tailscale send <machine> [file...]`. Consulta [redes](36-networking.md) para ver más.

El panel de **Dropbox** se encarga del inicio de sesión, muestra cuánto almacenamiento usaste y enumera los archivos sincronizados recientemente.

Quitar cualquiera de los dos servicios también quita su widget de la barra superior.

## Sonido y Bluetooth

Dos paneles cubren todo lo que tiene que ver con lo que oyes y lo que te oye: Audio con `Super + Ctrl + A` y Bluetooth con `Super + Ctrl + B`. Ambos también se abren desde sus iconos en la barra superior.

### Conectar audífonos, bocinas, mouses y teclados Bluetooth

1. Pon el dispositivo en modo de emparejamiento. Normalmente eso significa mantener presionado su botón de encendido o de Bluetooth hasta que una luz parpadee.
2. Abre el panel de Bluetooth con `Super + Ctrl + B`. Empieza a buscar en cuanto se abre. Si Bluetooth está apagado, enciéndelo primero en el panel.
3. Encuentra el dispositivo bajo _DISPONIBLES_ y pulsa _Emparejar_.

Eso es todo. El dispositivo sube a _CONECTADO_ y, a partir de ahí, se reconecta solo cuando está encendido cerca. Se queda en el panel bajo _EMPAREJADOS_ mientras está lejos, donde puedes _Conectar_ a mano, _Desconectar_ o _Olvidar_ para empezar de nuevo.

Si el sonido sigue saliendo de la laptop después de que se conectan los audífonos, elígelos como salida en el panel de Audio.

### Elegir de dónde sale el sonido y a dónde entra

El panel de Audio tiene tres partes:

- _SALIDA_ tiene el volumen y todos los lugares a donde puede ir el sonido: las bocinas de la laptop, los audífonos, un monitor por HDMI, una bocina Bluetooth. Haz clic en uno para enviar todo ahí, incluido lo que ya se está reproduciendo. Los AirPods con cancelación de ruido también muestran aquí su batería y tres modos de escucha: _Sin ruido_ bloquea el mundo, _Adaptativo_ se ajusta a él y _Transparente_ lo deja pasar.
- _ENTRADA_ hace lo mismo con los micrófonos.
- _FUENTES_ enumera cada aplicación que está produciendo sonido en este momento con un volumen propio, así que puedes bajarle a una pestaña del navegador o a un juego sin tocar lo demás. Solo aparece mientras algo se está reproduciendo.

En el teclado, las teclas de volumen y silencio hacen lo que esperarías, y `Alt` con subir o bajar el volumen se mueve en pasos más finos. `Shift + Mute` salta a la siguiente salida, que es la forma rápida de alternar entre bocinas y audífonos. La tecla de silencio del micrófono silencia el micrófono.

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

El grupito del centro es el widget de indicadores. Son glifos de estado para los modos que activaste: no molestar, luz nocturna, un [recordatorio](13-reminders.md) en cola, una grabación de pantalla activa y mantenerse despierto, además de advertencias en rojo mientras estén activados sudo sin contraseña o el [inicio de sesión sin contraseña](49-security.md#passwordless-login). Se encienden cuando el modo está activo y, si no, se quedan fuera del camino. Pasa el cursor justo al lado de ellos, donde estarían los inactivos, y esos aparecen atenuados, así que puedes hacer clic en uno para activarlo sin saber su tecla de acceso rápido. Hacer clic en uno activo lo vuelve a desactivar. Uno más es solo de estado: una sesión remota se enciende en rojo mientras alguien está conectado a esta máquina por medio de gliff. Los modos mismos se explican en [interruptores](16-toggles-idle-screensaver.md).

Si prefieres que siempre estén visibles, establece `alwaysShow` en `true` en la entrada `omarchy.indicators` del [archivo de configuración](#the-config-file). Y si solo te importan algunos de ellos, enumera los que quieres en `items`: `["Dnd", "Reminder", "NightLight"]`. Puedes tener más de un widget de indicadores, así que distintas secciones pueden mostrar distintos subconjuntos.

## Reorganizar la barra

No tienes que abrir un archivo de configuración para mover las cosas. Lo haces con el mouse:

- **Mover la barra.** Agarra un espacio vacío de la barra alrededor del centro y arrástralo hacia otro borde de la pantalla, y la barra se mueve ahí. Izquierda, derecha, arriba o abajo funcionan, y todos los widgets se adaptan (las barras verticales usan formas compactas de solo iconos). Mantener presionado el clic inicia el mismo arrastre.
- **Cambiar su fondo.** Haz doble clic izquierdo en ese mismo espacio vacío para recorrer el fondo de la barra de transparente a cristalino a opaco.
- **Mover un widget.** Arrastra cualquier widget para reordenarlo o lanzarlo a otra sección. Los demás widgets se separan para hacerle espacio donde va a caer.

El centro de la barra es una caja: todo lo que está en ella se mantiene centrado como un solo grupo, y los widgets a ambos lados cuelgan de sus bordes. Mientras arrastras un widget, la caja se muestra como un contorno, o como una línea que cruza la barra cuando está vacía, y puedes soltar dentro de ella o a su lado. Cuando una soltada caería en la caja, la caja crece para recibir el widget.

Un widget que quieres tener cerca pero no siempre a la vista puede ir en el cajón de la bandeja: arrástralo a la bandeja y el cajón se abre para recibirlo. Se queda ahí después de los iconos de las aplicaciones, aparece siempre que aparece el cajón y mantiene su cajón abierto mientras su panel está abierto. Arrástralo de vuelta a la barra para regresarlo.

Si prefieres elegir desde un menú, _Apariencia > Barra de menús_ tiene la posición, y _Fondo_ elige cómo se dibuja la barra: _Opaco_, _Cristalino_ (transparente, con lo que hay detrás borroso) o _Transparente_.

Las mismas cosas tienen comandos, que es lo que quieres para una configuración de [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Para agregar o quitar un widget por completo, usa los comandos de plugin. `omarchy plugin list` imprime todos los widgets que el shell conoce con su id, y luego:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Una barra de tareas o una barra de menús

Hay otros tres widgets integrados y desactivados por defecto, para una barra que funciona como la de la computadora de la que vienes. Aparecen en una barra en la parte superior o inferior.

| Widget | Qué es | Cómo activarlo |
| --- | --- | --- |
| Lista de ventanas | Las ventanas del espacio de trabajo por icono y título. Haz clic en una para enfocarla, o para minimizar en la que estás; el clic central la cierra | `omarchy plugin enable omarchy.window-list` |
| Barra de menús | Menús para la aplicación en la que estás y sus ventanas, y uno para el sistema cuando el menú de Omarchy no está en la barra | `omarchy plugin enable omarchy.menu-bar` |
| Título de pantalla | La versión de Omarchy y la memoria libre | `omarchy plugin enable omarchy.screen-title` |

La lista de ventanas y la barra de menús también traen de vuelta las ventanas minimizadas, así que con cualquiera de las dos activada puedes apagar el dock y seguir minimizando.

El menú de Omarchy puede llevar una palabra junto a su logo, como Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Ocultar la barra

`Super + Shift + Space` apaga la barra y la vuelve a encender. Los paneles y las teclas de acceso rápido siguen funcionando, solo recuperas los píxeles. También está en el menú bajo _Apariencia > Barra de menús > Ocultar_.

## El archivo de configuración

Todo se guarda en `~/.config/omarchy/shell.json`, bajo la clave `bar`. Aquí tienes una versión recortada:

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

Cada widget es una entrada en uno de los cinco arreglos de diseño, y su configuración está en línea en esa entrada. No hay un archivo de configuración separado ni un subobjeto `config`. El `format` del reloj, `formatAlt` (a lo que cambia el clic derecho) y `verticalFormat` viven justo ahí en `{ "id": "omarchy.clock" }`.

`center` es la caja del centro de la barra: todo lo que está en ella se centra en la pantalla como un solo grupo. `centerBegin` y `centerEnd` cuelgan a ambos lados de la caja, y así es como el reloj se mantiene justo en el centro aunque el clima y la insignia de actualización vayan y vengan. Pon más de un widget en `center` y se centran juntos; déjalo vacío y `centerBegin` y `centerEnd` se encuentran en el centro de la barra.

Una regla que vale la pena interiorizar: **una vez que tienes tu propio `shell.json`, ese es el que cuenta**. Hasta que personalizas algo, el shell lee el archivo por defecto de Omarchy. En el momento en que arrastras un widget, ejecutas `omarchy bar` o editas el archivo tú mismo, es tuyo. Omarchy no mezcla sus valores por defecto en tu archivo, así que los nuevos widgets por defecto de futuras versiones de Omarchy no aparecerán en tu barra automáticamente. `omarchy bar defaults` regresa el diseño incluido cuando quieras empezar de cero.

El mismo archivo también guarda tus tiempos de inactividad en el nivel superior, fuera de la clave `bar`. Consulta [inactividad](16-toggles-idle-screensaver.md#idle).
