# La barra superior

La franja que va a lo largo de la parte superior de tu pantalla es la barra superior. Muestra tus espacios de trabajo, el reloj y el estado del sonido, la red, la batería y el resto, y cada icono en ella abre un panel donde cambias esas cosas. Es la única pieza del escritorio que siempre está en pantalla, así que vale la pena saber qué hacen todos esos pequeños glifos.

La barra superior es parte del shell de Omarchy, el único programa que también dibuja el menú, las notificaciones, las ventanas emergentes de volumen y brillo, y la pantalla de bloqueo. Por eso combina perfectamente con todo lo demás y por eso un panel se abre al instante en lugar de iniciar una nueva aplicación.

## Qué tiene por defecto

La barra superior tiene tres secciones:

- **Izquierda:** el logotipo de Omarchy (que abre el menú de Omarchy) y los indicadores de espacios de trabajo.
- **Centro:** los [indicadores](#indicators) de estado, el reloj, Elsewhen (un reloj mundial), el clima y una insignia de actualización de Omarchy.
- **Derecha:** la bandeja del sistema (iconos de las aplicaciones en ejecución), la distribución del teclado, los agentes, Bluetooth, el audio, la red, la pantalla y la energía.

![La izquierda de la barra superior: el logotipo de Omarchy y los números de los espacios de trabajo](images/top-bar-left.webp)
![El centro de la barra superior: los indicadores de estado, el reloj, el reloj mundial y el clima](images/top-bar-center.webp)

![La derecha de la barra superior: la bandeja, luego los agentes, Bluetooth, el audio, la pantalla, la red y la energía](images/top-bar-right.webp)

Algunos de esos solo aparecen cuando tienen algo que decir:

- La distribución del teclado aparece solo si configuraste más de una distribución o método de entrada.
- La insignia de actualización aparece solo cuando hay una actualización de Omarchy esperando.
- Un widget de cámara aparece a la derecha mientras tu cámara web está en uso, con gamma, contraste y saturación para su imagen.
- Un widget de Shure MV7+ aparece a la derecha mientras ese micrófono está conectado.

## Hacer clic por ahí

Casi todos los widgets hacen algo con el clic izquierdo, derecho y central, y varios responden al desplazamiento. Esta es la parte que la gente se pierde: en los botones derecho y central es donde se esconde mucho de lo bueno.

| Widget | Izquierdo | Derecho | Central / desplazamiento |
| --- | --- | --- | --- |
| Menú | Menú de Omarchy | Nueva terminal | — |
| Espacios de trabajo | Enfocar ese espacio de trabajo en este monitor | — | Desplazamiento: espacio de trabajo siguiente/anterior |
| Reloj | Ventana emergente de calendario | Cambiar el formato de la etiqueta en ciclo | Central: selector de zona horaria |
| Reloj mundial | Panel de reloj mundial | Actualizar | Central: actualizar |
| Clima | Ventana emergente de pronóstico | Clima completo como una notificación | Central: actualizar |
| Audio | Panel de audio | Silenciar | Central: panel · desplazamiento: volumen |
| Micrófono | Silenciar el micrófono | — | Central: panel de audio · desplazamiento: volumen de entrada |
| Red | Panel de red | — | — |
| Bluetooth | Panel de Bluetooth | Activar o desactivar la radio | — |
| Pantalla | Panel de pantalla | — | Desplazamiento: brillo |
| Energía | Panel de energía | Mostrar u ocultar el porcentaje de batería | — |
| Multimedia | Reproducir/pausar | Ventana emergente de portada | Central: siguiente · desplazamiento: anterior/siguiente |
| Agentes | Panel de agentes | Iniciar tu agente | Central: actualizar el uso |
| Bandeja | Pasar el cursor para revelar el cajón | Clic derecho en el cheurón para administrarlo | — |
| Actualización de Omarchy | Ejecutar la actualización | — | — |

No todo lo que está en esa tabla está en tu barra superior desde el primer momento. El widget de multimedia (lo que se está reproduciendo ahora, con una pista y un artista que se desplazan) y el widget de micrófono están integrados, pero desactivados por defecto. Agrégalos si los quieres, como se describe en [reorganizar la barra](#rearranging-the-bar).

## Los paneles

Al hacer clic en un icono de la barra superior se abre un panel, que es una ventana emergente en forma, con controles deslizantes, listas y navegación con el teclado, en lugar de una descripción emergente. Cada uno también tiene una tecla de acceso rápido, así que nunca tienes que apuntar a un glifo de 16 píxeles:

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
| `Super + Ctrl + 1-9` | Activar o desactivar el enésimo panel en la sección derecha |

Bluetooth, Audio, Display y Power también están en el menú de Omarchy en _Setup > Hardware_, y Wi-Fi en _Setup > Network_, cada uno mientras su icono esté en la barra.

Los paneles no son solo lecturas. Son donde realmente haces la cosa:

- **Audio** tiene un control deslizante de volumen maestro, un selector de dispositivo de salida y una mezcladora por aplicación, así que puedes bajar el volumen de esa única pestaña del navegador sin tocar todo lo demás.
- **Network** busca redes Wi-Fi, muestra la intensidad de la señal, se conecta y te deja elegir un proveedor de DNS.
- **Bluetooth** enumera tus dispositivos con conectar/desconectar y los niveles de batería. Emparejar uno nuevo se trata en [sonido y Bluetooth](#sound-and-bluetooth).
- **Power** muestra la carga, el tamaño y la salud de tu batería, y cuánta batería usó la última suspensión. Grafica las últimas 24 horas de nivel de batería y tiempo conectado a la corriente (pasa el cursor sobre una hora para ver qué usó) junto con tu tiempo de pantalla encendida. También limita la carga para cuidar la batería (con una carga única al 100% para cuando viajas) y cambia los perfiles de energía (recuerda una elección separada para batería y AC).
- **Display** muestra una pantalla a la vez, con su brillo, tamaño de texto, escala, resolución y frecuencia de actualización. Con más de una pantalla, un mapa abajo las muestra todas con sus tamaños relativos: arrastra una junto a otra para acomodarlas, haz clic derecho en una para girarla, o cambia toda la configuración entre Extend y Mirror. Consulta [monitores](34-monitors.md) para ver más.
- **Clock** abre una cuadrícula mensual con números de semana ISO y avance de mes.
- **World clock** mantiene una fila por ciudad, con su clima y cómo va su día. La búsqueda encuentra pueblos además de zonas horarias, así que Fort Lauderdale es Fort Lauderdale y no Nueva York. Si la línea de arriba nombra la ciudad equivocada, haz clic en ella y di dónde estás. Elige un lugar en otra zona horaria y el reloj del sistema también se mueve ahí, lo cual es útil cuando viajas. Pasa el cursor sobre una ciudad y haz clic en el botón de persona para decir quién vive ahí: nombres simples, o identificadores de GitHub con `@` para traer también sus rostros.

Cada panel también acepta el teclado además del mouse: las flechas se mueven, `Return` activa, `Tab` pasa al panel vecino y `Esc` cierra.

`Super + Ctrl + 1-9` cuenta los paneles de izquierda a derecha en la sección derecha, saltándose la bandeja porque no tiene un panel propio. Así que el número coincide con el icono al que apuntarías.

### Tailscale y Dropbox

Dos widgets más aparecen en la barra superior solo cuando instalas el servicio correspondiente desde _Install > Service_, y ambos hacen más que informar el estado. Consulta [aplicaciones y servicios comerciales](22-commercial-apps-services.md) para ver los servicios en sí.

El panel de **Tailscale** conecta y desconecta tu tailnet (la red privada que Tailscale crea con tus máquinas), cambia entre cuentas y elige un nodo de salida, una máquina por la que sale tu tráfico de internet (tanto tus propias máquinas como las regiones de Mullvad aparecen en esa lista).

También explora tus máquinas. Con una seleccionada, `s` le envía archivos a través de Taildrop, la transferencia de archivos de Tailscale, que es la forma más rápida de mover un archivo a tu teléfono u otra laptop. `c` copia la IP de la máquina, `n` su nombre y `d` su nombre DNS completo. También hay un botón de enviar en cada fila de máquina, si prefieres hacer clic. Lo mismo desde la terminal es `omarchy tailscale send <machine> [file...]`. Consulta [redes](36-networking.md) para ver más.

El panel de **Dropbox** se encarga del inicio de sesión, muestra cuánto almacenamiento has usado y enumera los archivos sincronizados recientemente.

Al eliminar cualquiera de los dos servicios, su widget también desaparece de la barra superior.

## Sonido y Bluetooth

Dos paneles cubren todo lo relacionado con lo que escuchas y lo que te escucha: Audio en `Super + Ctrl + A` y Bluetooth en `Super + Ctrl + B`. Ambos también se abren desde sus iconos en la barra superior.

### Conectar audífonos, bocinas, mouses y teclados Bluetooth

1. Pon el dispositivo en modo de emparejamiento. Normalmente es una presión larga en su botón de encendido o de Bluetooth hasta que una luz parpadea.
2. Abre el panel de Bluetooth con `Super + Ctrl + B`. Busca en cuanto se abre. Si Bluetooth está desactivado, actívalo primero en el panel.
3. Encuentra el dispositivo en _AVAILABLE_ y pulsa _Pair_.

Eso es todo. El dispositivo sube a _CONNECTED_ y, a partir de ahí, se reconecta solo cuando está encendido cerca. Se queda en el panel en _PAIRED_ mientras está lejos, donde puedes _Connect_ para conectarlo manualmente, _Disconnect_ para desconectarlo u _Forget_ para olvidarlo y empezar de nuevo.

Si el sonido sigue saliendo de la laptop después de que los audífonos se conectan, elígelos como salida en el panel de Audio.

### Elegir de dónde sale el sonido y a dónde entra

El panel de Audio tiene tres partes:

- _OUTPUT_ tiene el volumen y todos los lugares a donde puede ir el sonido: las bocinas de la laptop, los audífonos, un monitor por HDMI, una bocina Bluetooth. Haz clic en uno para enviar todo ahí, incluido lo que ya se está reproduciendo. Los AirPods con cancelación de ruido también muestran aquí su batería y tres modos de escucha: _Noiseless_ bloquea el mundo, _Adaptive_ se ajusta a él y _Transparent_ lo deja entrar.
- _INPUT_ hace lo mismo con los micrófonos.
- _SOURCES_ enumera cada aplicación que está haciendo sonido en este momento con un volumen propio, así que puedes bajar una pestaña del navegador o un juego sin tocar el resto. Solo aparece mientras algo se está reproduciendo.

En el teclado, las teclas de volumen y silencio hacen lo que esperarías, y `Alt` con subir o bajar el volumen se mueve en pasos más finos. `Shift + Mute` salta a la siguiente salida, que es la forma rápida de alternar entre bocinas y audífonos. La tecla de silencio del micrófono silencia el micrófono.

### Desde la terminal

| Comando | Qué hace |
| --- | --- |
| `omarchy bluetooth status` | Si Bluetooth está activado y qué está conectado |
| `omarchy bluetooth on`, `off`, `toggle` | La radio de Bluetooth, recordada entre reinicios |
| `omarchy bluetooth scan` | Buscar dispositivos cercanos |
| `omarchy bluetooth pair "AirPods Pro"` | Emparejar, confiar y conectar un dispositivo, por nombre o dirección |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Lo mismo que los botones del panel |
| `omarchy audio output switch` | Saltar a la siguiente salida |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volumen, o `+1` y `-1` para pasos finos |
| `omarchy audio input mute` | Silenciar o reactivar el micrófono |

Si el sonido o Bluetooth dejan de funcionar por completo, consulta [solución de problemas](50-troubleshooting.md).

## Indicadores

El pequeño grupo en el centro es el widget de indicadores. Estos son glifos de estado para los modos que activaste: no molestar, luz nocturna, un [recordatorio](13-reminders.md) en cola, una grabación de pantalla activa y mantenerse despierto, además de advertencias, en rojo en la mayoría de los temas, mientras el sudo sin contraseña o el [inicio de sesión sin contraseña](49-security.md#passwordless-login) están activados. Se encienden cuando el modo está activo y en los demás casos no estorban. Pasa el cursor justo al lado de ellos, donde estarían los inactivos, y esos aparecen atenuados, así que puedes hacer clic en uno para activarlo sin saber su tecla de acceso rápido. Al hacer clic en uno activo, se desactiva de nuevo. Uno más es solo de estado: una sesión remota se enciende en rojo mientras alguien está conectado a esta máquina a través de gliff. Los modos en sí se tratan en [interruptores](16-toggles-idle-screensaver.md).

Mientras [Omarchy Dictation](15-text-extraction-dictation.md) está escuchando, aparece un micrófono en la barra. Haz clic en él para detener la grabación y pegar el texto.

Si prefieres que siempre estén visibles, establece `alwaysShow` en `true` en la entrada `omarchy.indicators` en [el archivo de configuración](#the-config-file). Y si solo te importan algunos de ellos, enumera los que quieres en `items`: `["Dnd", "Reminder", "NightLight"]`. Puedes tener más de un widget de indicadores, así que diferentes secciones pueden mostrar diferentes subconjuntos.

## Reorganizar la barra

No tienes que abrir un archivo de configuración para mover las cosas. Lo haces con el mouse:

- **Mover la barra.** Agarra un pedazo vacío de la barra alrededor del centro y arrástralo hacia otro borde de la pantalla, y la barra se mueve ahí. Izquierda, derecha, arriba o abajo funcionan, y cada widget se adapta (las barras verticales recurren a formas compactas de solo iconos). Un clic sostenido inicia el mismo arrastre.
- **Cambiar su fondo.** Haz doble clic izquierdo en ese mismo espacio vacío para cambiar el fondo de la barra en ciclo, de transparente a cristalino a opaco.
- **Mover un widget.** Arrastra cualquier widget para reordenarlo o lanzarlo a otra sección. Los demás widgets se abren para hacer espacio donde va a caer.

La mitad de la barra es una caja: lo que sea que esté en ella se queda centrado como un solo grupo, y los widgets a cada lado cuelgan de sus bordes. Mientras arrastras un widget, la caja se muestra como un contorno, o como una línea a través de la barra cuando está vacía, y puedes soltar dentro de ella o junto a ella. Cuando una soltada caería en la caja, la caja crece para recibir el widget.

Un widget que quieres tener cerca pero no siempre a la vista puede ir en el cajón de la bandeja: arrástralo sobre la bandeja y el cajón se abre para recibirlo. Se queda ahí después de los iconos de las aplicaciones, aparece cuando aparece el cajón y mantiene su cajón abierto mientras su panel está abierto. Arrástralo de vuelta a la barra para regresarlo.

Si prefieres elegir desde un menú, _Appearance > Menu Bar_ tiene la posición, y _Background_ elige cómo se dibuja la barra: _Opaque_, _Glassy_ (transparente, con lo que está detrás borroso) o _Clear_.

Las mismas cosas tienen comandos, que es lo que quieres para una configuración de [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Para agregar o quitar un widget por completo, usa los comandos de plugins. `omarchy plugin list` imprime cada widget que el shell conoce con su id, y luego:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Una barra de tareas o una barra de menús

Hay tres widgets más integrados y desactivados por defecto, para una barra que funciona como la de la computadora de la que vienes. Se muestran en una barra en la parte superior o inferior.

| Widget | Qué es | Cómo activarlo |
| --- | --- | --- |
| Lista de ventanas | Las ventanas del espacio de trabajo por icono y título. Haz clic en una para enfocarla, o para minimizar la que estás usando; el clic central la cierra | `omarchy plugin enable omarchy.window-list` |
| Barra de menús | Menús para la aplicación que estás usando y sus ventanas, y uno para el sistema cuando el menú de Omarchy no está en la barra | `omarchy plugin enable omarchy.menu-bar` |
| Título de pantalla | La versión de Omarchy y la memoria libre | `omarchy plugin enable omarchy.screen-title` |

La lista de ventanas y la barra de menús también traen de vuelta las ventanas minimizadas. Sin ninguna de las dos, un dock que está desactivado aparece mientras una ventana está minimizada.

El menú de Omarchy puede llevar una palabra junto a su logotipo, como Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Ocultar la barra

`Super + Shift + Space` oculta la barra y la vuelve a mostrar. Los paneles y las teclas de acceso rápido siguen funcionando, solo recuperas los píxeles. También está en el menú en _Appearance > Menu Bar > Hide_.

## El archivo de configuración

Todo se guarda en `~/.config/omarchy/shell.json`, bajo la clave `bar`. Aquí hay una versión recortada:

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

Cada widget es una entrada en uno de los cinco arreglos de diseño, y su configuración va en línea en esa entrada. No hay un archivo de configuración separado ni un subobjeto `config`. El `format`, el `formatAlt` (a lo que cambia el clic derecho en ciclo) y el `verticalFormat` del reloj viven justo ahí en `{ "id": "omarchy.clock" }`.

`center` es la caja en la mitad de la barra: todo lo que está en ella se centra en la pantalla como un solo grupo. `centerBegin` y `centerEnd` cuelgan de cada lado de la caja, que es como el reloj se queda justo en el centro aun cuando el clima y la insignia de actualización van y vienen. Pon más de un widget en `center` y se centran juntos; déjalo vacío y `centerBegin` y `centerEnd` se encuentran en la mitad de la barra.

Una regla que vale la pena interiorizar: **una vez que tienes tu propio `shell.json`, es el que cuenta**. Hasta que personalizas algo, el shell lee el archivo por defecto de Omarchy. En el momento en que arrastras un widget, ejecutas `omarchy bar` o editas el archivo tú mismo, es tuyo. Omarchy no mezcla sus valores por defecto en tu archivo, así que los nuevos widgets por defecto en futuras versiones de Omarchy no aparecerán en tu barra automáticamente. `omarchy bar defaults` restaura el diseño incluido cuando quieres empezar de cero.

El mismo archivo también guarda tus tiempos de inactividad en el nivel superior, fuera de la clave `bar`. Consulta [inactividad](16-toggles-idle-screensaver.md#idle).
