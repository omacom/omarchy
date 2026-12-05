# La barra superior

La franja en la parte superior de tu pantalla es la barra de Omarchy. No es una barra de estado añadida, sino parte del shell de Omarchy, el único proceso de larga duración de Quickshell que también dibuja el menú, las notificaciones, las ventanas emergentes OSD y la pantalla de bloqueo. Por eso combina perfectamente con todo lo demás y un panel se abre al instante en lugar de iniciar una app nueva.

También es la única parte del escritorio que siempre está en pantalla, así que vale la pena saber qué hacen todos esos pequeños glifos.

## Qué trae por defecto

La barra tiene tres secciones. A la izquierda está el logo de Omarchy (el lanzador del menú) y los indicadores de espacios de trabajo. En el centro tienes los indicadores de estado, el reloj, Elsewhen (un reloj mundial), el clima y un distintivo de actualización de Omarchy. A la derecha: la bandeja del sistema, la distribución de teclado (cuando hay más de una distribución o método de entrada configurado), agentes, bluetooth, audio, red, pantalla y energía.

Algunos solo aparecen cuando tienen algo que decir. La distribución de teclado aparece solo si configuraste más de una distribución o método de entrada. El distintivo de actualización aparece solo cuando hay una actualización de Omarchy esperando. Dos widgets más están a la derecha y solo aparecen cuando aplican: un widget de cámara mientras tu webcam está en uso, con gamma, contraste y saturación para su imagen, y un widget de Shure MV7+ mientras ese micrófono está conectado.

## Al hacer clic por ahí

Casi todos los widgets hacen algo con el clic izquierdo, derecho y central, y varios responden al desplazamiento. Esta es la parte que la gente se pierde: gran parte de lo bueno se esconde en los botones derecho y central.

| Widget | Izquierda | Derecha | Central / desplazamiento |
| --- | --- | --- | --- |
| Menú | Menú de Omarchy | Nuevo terminal | — |
| Espacios de trabajo | Enfoca ese espacio de trabajo en este monitor | — | Desplazamiento: espacio de trabajo siguiente/anterior |
| Reloj | Ventana emergente de calendario | Cambia el formato de la etiqueta en ciclo | Central: selector de zona horaria |
| Reloj mundial | Panel de reloj mundial | Actualizar | Central: actualizar |
| Clima | Ventana emergente de pronóstico | Clima completo como notificación | Central: actualizar |
| Audio | Panel de audio | Silenciar | Central: panel · desplazamiento: volumen |
| Micrófono | Silencia el micrófono | — | Central: panel de audio · desplazamiento: volumen de entrada |
| Red | Panel de red | — | — |
| Bluetooth | Panel de Bluetooth | Alterna el radio | — |
| Pantalla | Panel de pantalla | — | Desplazamiento: brillo |
| Energía | Panel de energía | Alterna el porcentaje de batería | — |
| Multimedia | Reproducir/pausar | Ventana emergente de portada | Central: siguiente · desplazamiento: anterior/siguiente |
| Agentes | Panel de agentes | Inicia tu agente | Central: actualizar el uso |
| Bandeja | Pasa el cursor para mostrar el cajón | Clic derecho en el chevron para gestionar | — |
| Actualización de Omarchy | Ejecuta la actualización | — | — |

No todo lo que está en esa tabla viene en tu barra desde el inicio. El widget de multimedia (MPRIS con reproducción actual, con pista y artista en desplazamiento) y el widget de micrófono ya vienen incluidos pero están desactivados por defecto: agrégalos si los quieres, como se describe abajo.

## Los paneles

Al hacer clic en un ícono de la barra se abre un panel, que es una ventana emergente completa con controles deslizantes, listas y navegación con teclado, no una descripción emergente. Cada uno también tiene una tecla de acceso rápido, así que nunca tienes que atinarle a un glifo de 16 píxeles:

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
| `Super + Ctrl + 1-9` | Alterna el enésimo panel en la sección derecha |

Los paneles no son solo lecturas. Son donde realmente haces la cosa:

- **Audio** tiene un control principal de volumen, un selector de dispositivo de salida y un mezclador por app, para que puedas bajarle a esa única pestaña del navegador sin tocar todo lo demás.
- **Red** busca redes Wi-Fi, muestra la intensidad de la señal, se conecta y te deja elegir un proveedor de DNS.
- **Bluetooth** lista tus dispositivos con conectar/desconectar y niveles de batería.
- **Energía** muestra la carga, el tamaño y la salud de tu batería, grafica las últimas 24 horas de nivel de batería y tiempo conectado a la corriente (pasa el cursor sobre una hora para ver qué usó) junto con tu tiempo con la pantalla encendida, muestra cuánta batería usó la última suspensión, limita la carga para cuidar la batería (con una carga única hasta el 100% para cuando viajas) y cambia los perfiles de energía (recuerda una elección separada para batería y AC).
- **Pantalla** muestra una pantalla a la vez, con su brillo, tamaño del texto, escala, resolución y tasa de refresco. Con más de una pantalla, un mapa abajo las muestra todas en sus tamaños relativos: arrastra una junto a otra para ordenarlas, haz clic derecho en una para rotarla o cambia toda la configuración entre Extender y Duplicar. Consulta [monitores](33-monitors.md) para conocer la historia completa.
- **Reloj** abre una cuadrícula mensual con números de semana ISO y desplazamiento por meses.
- **Reloj mundial** mantiene una fila por ciudad, con su clima y cómo va su día. La búsqueda encuentra pueblos además de zonas horarias, así que Fort Lauderdale es Fort Lauderdale y no Nueva York. Si la línea de arriba nombra la ciudad equivocada, haz clic en ella y di dónde estás; elige un lugar en otra zona horaria y el reloj del sistema también se moverá ahí, lo cual es útil cuando viajas. Pasa el cursor sobre una ciudad y haz clic en el botón de la persona para decir quién vive ahí: nombres simples, o identificadores de GitHub con `@` para traer también sus caras.

Todos los paneles admiten tanto el teclado como el mouse: las flechas se mueven, Return activa, Tab pasa al panel vecino y Escape cierra.

`Super + Ctrl + 1-9` cuenta los paneles de izquierda a derecha en la sección derecha, saltándose la bandeja porque no tiene un panel propio. Así, el número coincide con el ícono al que apuntarías.

### Tailscale y Dropbox

Dos widgets más aparecen en la barra solo cuando instalas el servicio correspondiente desde **Instalar → Servicio**, y vale la pena conocerlos porque hacen más que informar el estado.

El panel de **Tailscale** conecta y desconecta la tailnet, cambia entre cuentas y elige un nodo de salida (tanto tus propias máquinas como las regiones de Mullvad aparecen en esa lista). También explora tus máquinas y, con una seleccionada, `s` le envía archivos mediante Taildrop, que es la forma más rápida de mover un archivo a tu teléfono u otra laptop. `c` copia la IP de la máquina, `n` su nombre y `d` su nombre completo de DNS. También hay un botón de enviar en cada fila de máquina, por si prefieres hacer clic. Lo mismo desde la terminal es `omarchy tailscale send <machine> [file...]`.

El panel de **Dropbox** gestiona el inicio de sesión, muestra cuánto almacenamiento has usado y lista los archivos sincronizados recientemente.

Quitar cualquiera de los dos servicios también quita su widget de la barra.

## Indicadores

El pequeño grupo en el centro es el widget de indicadores. Son glifos de estado para los modos que activaste: no molestar, luz nocturna, un [recordatorio](09-reminders.md) en cola, una grabación de pantalla activa y mantenerse despierto, además de advertencias rojas mientras sudo sin contraseña o el [inicio de sesión sin contraseña](48-security.md#passwordless-login) están activados. Se encienden cuando el modo está activo y, si no, no estorban: pasa el cursor justo al lado de ellos, donde estarían los inactivos, para echarles un vistazo. Al hacer clic en un indicador se alterna ese modo. Uno más es solo de estado: una sesión remota se enciende en rojo mientras alguien está conectado a esta máquina a través de gliff.

Si prefieres que siempre estén visibles, establece `alwaysShow` en `true` en el widget. Y si solo te importan algunos, lista los que quieres en `items`: `["Dnd", "Reminder", "NightLight"]`. Puedes tener más de un widget de indicadores, para que diferentes secciones muestren diferentes subconjuntos.

## Reorganizar la barra

La barra se configura sola. No tienes que abrir un archivo de configuración para mover cosas.

Agarra un espacio vacío de la barra alrededor del centro y arrástralo hacia otro borde de la pantalla, y la barra se moverá ahí: izquierda, derecha, arriba o abajo funcionan, y todos los widgets se adaptan (las barras verticales recurren a formas compactas solo con íconos). Hacer clic y mantener también inicia el mismo arrastre. Haz doble clic izquierdo en ese mismo espacio vacío para cambiar el fondo de la barra de transparente a cristalino y a opaco. Y arrastra cualquier widget para reordenarlo o lanzarlo a otra sección; los demás widgets se separan para hacerle espacio donde va a caer.

El centro de la barra es una caja: lo que contenga se mantiene centrado como un solo grupo, y los widgets a cada lado cuelgan de sus bordes. Mientras arrastras un widget, la caja se muestra como un contorno, o como una línea a lo largo de la barra cuando está vacía, y puedes soltar dentro de ella o a su lado. Cuando al soltar caería en la caja, la caja crece para recibir al widget.

Un widget que quieres tener cerca pero no siempre a la vista puede ir al cajón de la bandeja: arrástralo a la bandeja y el cajón se abrirá para recibirlo. Ahí se queda después de los íconos de las apps, aparece siempre que aparece el cajón y mantiene su cajón abierto mientras su panel está arriba. Arrástralo de nuevo a la barra para volver a ponerlo.

Si prefieres elegir desde un menú, **Apariencia → Barra de menús** tiene la posición, y **Fondo de la barra** elige cómo se dibuja la barra: **Barra opaca**, **Barra cristalina** (transparente, con lo que está detrás difuminado) o **Barra transparente**.

Las mismas cosas tienen comandos, que es lo que quieres para una configuración con [dotfiles](31-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Para agregar o quitar un widget por completo, usa los comandos de plugins. `omarchy plugin list` imprime todos los widgets que el shell conoce con su id, y luego:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Ocultar la barra

`Super + Shift + Space` alterna la barra para apagarla y volver a encenderla sin matar el shell: los paneles y las teclas de acceso rápido siguen funcionando, solo recuperas los píxeles. También está en el menú en **Apariencia → Barra de menús → Ocultar barra**.

## El archivo de configuración

Todo se guarda en `~/.config/omarchy/shell.json`, bajo la clave `bar`. Aquí está una versión recortada:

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

Cada widget es una entrada en uno de los cinco arreglos de diseño, y su configuración va en línea en esa entrada: no hay un archivo de configuración separado ni un subobjeto `config`. El `format`, el `formatAlt` (a lo que cambia el clic derecho en ciclo) y el `verticalFormat` del reloj viven justo ahí, en `{ "id": "omarchy.clock" }`.

`center` es la caja en el centro de la barra: todo lo que contiene se centra en la pantalla como un solo grupo. `centerBegin` y `centerEnd` cuelgan a cada lado de la caja, y así es como el reloj se mantiene perfectamente centrado aunque el clima y el distintivo de actualización van y vienen. Pon más de un widget en `center` y se centrarán juntos; déjalo vacío y `centerBegin` y `centerEnd` se encuentran en el centro de la barra.

Una regla que vale la pena interiorizar: **una vez que tienes tu propio `shell.json`, es canónico**. Hasta que personalices algo, el shell lee el archivo predeterminado de Omarchy. En el momento en que arrastras un widget, ejecutas `omarchy bar` o editas el archivo tú mismo, es tuyo: no hay una fusión profunda, así que los nuevos widgets predeterminados en futuras versiones de Omarchy no aparecerán automáticamente en tu barra. `omarchy bar defaults` vuelve a poner el diseño original cuando quieras empezar de cero.

El mismo archivo también guarda tus tiempos de inactividad en el nivel superior, fuera de la clave `bar`: `idle.screensaver` e `idle.lock`, ambos en segundos desde que quedaste inactivo. Así, el protector de pantalla predeterminado se activa a los 150 segundos y el bloqueo a los 300.
