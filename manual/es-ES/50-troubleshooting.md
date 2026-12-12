# Resolución de problemas

Este capítulo es para cuando algo está roto. Busca tu síntoma abajo. Para preguntas de "cómo hago...", consulta [las preguntas frecuentes](51-faq.md).

Si tu problema no está aquí, ejecuta `omarchy debug` en una terminal. Elige _Upload log_ y comparte el enlace en #omarchy-help en [Discord](https://omarchy.org/discord). Si no tienes conexión, elige _Save in current directory_ y comparte el registro cuando vuelvas a tener conexión.

## Instalación y arranque

### La memoria USB no arranca

Apaga **Secure Boot** en los ajustes UEFI (la pantalla de configuración del firmware, también llamada BIOS) antes de arrancar desde la memoria, pero deja **TPM 2.0** encendido. El instalador no puede iniciar con Secure Boot encendido. Vuelves a [configurar Secure Boot](49-security.md#secure-boot) una vez que Omarchy está instalado. Consulta [Instalar Omarchy](02-getting-started.md).

### No puedo escribir la contraseña del disco al arrancar

Probablemente estás usando un teclado Bluetooth. No puedes escribir la contraseña del disco desde uno al arrancar, igual que no puedes usar un teclado Bluetooth para entrar al BIOS en una PC. Usa un teclado con cable o con un receptor de 2.4GHz. Consulta [Instalar Omarchy](02-getting-started.md).

### Windows desapareció del menú de arranque

Ejecuta `omarchy boot backend` para ver qué cargador de arranque tienes. Con `systemd-boot`, mantén pulsado `Space` mientras el ordenador arranca para mostrar el menú, y si Windows no aparece en la lista, elige Windows Boot Manager desde el menú de arranque propio de tu ordenador. Con `limine`, ejecuta `limine-scan` para añadir Windows. Consulta [arranque dual](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows pide una clave de recuperación de BitLocker

Eso pasa cuando Windows con BitLocker se inicia desde el menú de arranque de Omarchy. Inícialo desde el menú de arranque propio de tu ordenador. Consulta [arranque dual](04-dual-boot-install.md#turning-bitlocker-back-on).

### La configuración de Secure Boot falla o muestra un error

Consulta la [tabla de solución de problemas de Secure Boot](49-security.md#troubleshooting).

## Actualizaciones

### Una actualización rompió mi sistema

Vuelve a la instantánea tomada justo antes de la actualización: consulta [instantáneas del sistema](48-system-snapshots.md). Si eso no lo arregla, ejecuta `omarchy debug`, elige _Upload log_ y comparte el enlace en #omarchy-help en [Discord](https://omarchy.org/discord). Como último recurso, `omarchy reinstall` restaura todos los paquetes y configuraciones predeterminados, y sobrescribe tus propios cambios de configuración. Consulta [restablecer los valores predeterminados](44-dotfiles.md#resetting-to-the-defaults).

## Inicio de sesión

### Mi contraseña es rechazada al iniciar sesión o con sudo

Probablemente la escribiste mal diez veces y te bloquearon. El bloqueo se quita solo después de dos minutos.

Si tienes otra cuenta de administrador, pulsa `Ctrl + Alt + F2` para iniciar sesión con ella en una consola de texto y ejecuta `sudo faillock --reset --user <your-username>`. Si no, espera a que se quite el bloqueo antes de intentarlo de nuevo.

### Mi contraseña es aceptada, pero regreso a la pantalla de inicio de sesión

Un archivo del entorno de la sesión dañado puede impedir que el escritorio arranque, incluso si tu contraseña es correcta. Vale la pena revisar esto especialmente después de editar `~/.config/uwsm/env.d/`.

Pulsa `Ctrl + Alt + F2`, inicia sesión con tu nombre de usuario y contraseña normales, e inspecciona el journal de usuario del arranque actual:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Busca un error que nombre uno de tus archivos de entorno, como `bad substitution`, justo antes de un mensaje que indica que no se encontró la marca de salida del entorno. Mueve ese archivo fuera de `env.d` antes de intentar iniciar sesión de nuevo. Por ejemplo, si el error nombra `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, el gestor de sesión que inicia el escritorio, omite un archivo con un error de sintaxis, pero un error fatal que solo aparece mientras el archivo se ejecuta, como `bad substitution`, todavía puede impedir que el escritorio inicie. Volver a una instantánea del sistema no repara estos archivos, porque `/home` no se revierte.

En cuanto puedas iniciar sesión, arregla la copia guardada antes de devolverla a su sitio. `sh -n` detecta errores de sintaxis sin ejecutar el archivo, pero no puede detectar todos los errores que ocurren cuando se carga con source. Mantén abierta una terminal que funcione mientras pruebas los cambios.

### El escritorio no inicia, o la máquina tiene muy poca memoria para él

Tiny es Omarchy sin nada más que el gestor de ventanas. Tienes Hyprland con tus atajos y ventanas reales, una pequeña barra de estado con los espacios de trabajo, el reloj y la batería, y un pequeño lanzador en `Super + Space` que abre aplicaciones y reinicia o apaga. La barra superior, los paneles, las notificaciones y las animaciones permanecen apagados.

Lo quieres en dos casos: como una forma de volver a entrar cuando el escritorio completo no arranca, o para usar una máquina con muy poca memoria (un portátil de 2 GB, una Raspberry Pi) o una que debe dar toda su memoria a una sola tarea, como un modelo local.

Para entrar por un solo arranque, cuando el escritorio está roto:

1. Abre el menú de arranque cuando el ordenador inicie. En systemd-boot, mantén pulsado `Space`. En Limine, pulsa cualquier tecla en cuanto aparezca. (`omarchy boot backend` te dijo cuál tienes, cuando las cosas funcionaban; si no lo sabes, prueba ambos.)
2. En systemd-boot, elige _Tiny Omarchy_. En Limine, pulsa `e` en la entrada de Omarchy y añade `omarchy.tiny` al final de la línea de comandos del kernel.
3. Inicia sesión, abre una terminal y arregla lo que está roto. El siguiente arranque vuelve a ser el escritorio completo.

Para quedarte en Tiny hasta que digas lo contrario:

1. Abre el menú System (`Super + Escape`), mantén pulsado `Ctrl`, y _Reboot_ se convierte en _Reboot into Tiny_. O ejecuta `omarchy system tiny on`.
2. Para volver, ejecuta `omarchy system tiny off`, que reinicia al escritorio completo.

`omarchy system tiny status` te dice en cuál estás y cuál será el próximo arranque.

Algunas cosas funcionan diferente en Tiny, porque las partes que normalmente las hacen no están en ejecución:

- Bloquear con `Super + Ctrl + L`, cerrar la tapa o suspender cierra tu sesión y te lleva a la pantalla de inicio de sesión. Nada se bloquea cuando la máquina está inactiva, pero en un portátil la pantalla se apaga después de diez minutos sin escribir ni mover el puntero (desplazar, hacer clic o tocar por sí solo no cuenta), y cualquier tecla la vuelve a encender. Los vídeos y los juegos la mantienen encendida.
- No hay notificaciones.
- Wi-Fi y Bluetooth se configuran desde la terminal: `nmtui` para Wi-Fi, y `omarchy bluetooth start` para encender Bluetooth antes de usar `omarchy bluetooth`.
- Todo lo que mostraría una solicitud de contraseña necesita `sudo` en una terminal.
- Los temas se cambian con `omarchy theme set`.

## Teclado y pantalla

### Todos mis atajos con Super dejaron de funcionar

En algunos portátiles ASUS ROG y TUF, `Fn + Super` es una combinación fácil de pasar por alto que activa o desactiva un bloqueo de la tecla Windows en el firmware (pensado para jugar, para que no salgas de un juego por accidente). Nada en la pantalla te avisa que pasó. Mientras el bloqueo está activo, Super no emite nada en absoluto, así que todos los atajos de Omarchy que usan Super simplemente dejan de funcionar, y parece que Hyprland se rompió.

Pulsa `Fn + Super` una vez antes de ponerte a revisar `~/.config/hypr/`, y si eso no hace que Super vuelva, presiónalo otra vez para no dejar el bloqueo activo. Esto no es Fn-lock, que solo cambia lo que hace la fila de teclas F.

### Algunas aplicaciones se ven enormes en mi pantalla

Las aplicaciones GTK y X11 empiezan dibujadas para una pantalla 2x. Si estás en una pantalla 1x, elige 1x para ella en el panel de pantalla (`Super + Ctrl + D`), y luego reinicia cualquier aplicación que se vea demasiado grande. Consulta [monitores](34-monitors.md#when-some-apps-come-out-oversized).

Para Spotify, puedes usar `Ctrl + Minus` para reducir la interfaz (y `Ctrl + Plus` para ampliarla).

## Hardware

### ¿Todo mi hardware funciona?

Ejecuta `omarchy rollcall` en una terminal. Revisa las cosas que suelen faltar en hardware nuevo o inusual, y dice pass, fail o skip para cada una, con el motivo:

| Revisión | Pasa cuando |
| --- | --- |
| `wifi` | El adaptador Wi-Fi tiene un driver y NetworkManager puede usarlo |
| `bluetooth` | El controlador Bluetooth tiene un driver y está encendido |
| `audio-output` | Las altavoces o los auriculares llegan al sistema de sonido |
| `audio-input` | El micrófono integrado también (portátiles) |
| `panel` | La pantalla integrada está conectada (portátiles) |
| `backlight` | Se puede ajustar el brillo de la pantalla integrada (portátiles) |
| `touchpad` | El touchpad integrado es detectado (portátiles) |
| `graphics` | El escritorio lo dibuja la GPU, no la CPU |
| `battery` | Se pueden leer la carga y la salud de la batería |
| `services` | Ningún servicio del sistema ha fallado |

El hardware que tu máquina no tiene se omite, y también una radio que tú mismo apagaste. El hardware que está ahí sin un driver que funcione es una falla.

Nombra las revisiones para ejecutar solo algunas, como `omarchy rollcall wifi bluetooth`. No cambia nada y no necesita contraseña.

El informe omite todo lo personal, como nombres de red, números de serie y tu nombre de usuario, así que puedes pegarlo directamente en un [issue de GitHub](https://github.com/omacom/omarchy/issues) o en #omarchy-help en Discord.

### Wi-Fi, Bluetooth, el audio o el trackpad simplemente dejaron de funcionar

Antes de reiniciar, intenta reiniciar solo la pieza problemática. _Actualizar > Hardware_ en el menú de Omarchy (`Super + Space`) tiene Wi-Fi, Bluetooth, Audio y Trackpad, y recargar uno de ellos resuelve la mayoría de las situaciones de "funcionaba hace cinco minutos": unos auriculares Bluetooth que no se vuelven a conectar, un trackpad que quedó muerto después de una suspensión, sonido que desapareció cuando desconectaste un monitor.

### Mis altavoces externas no suenan

Probablemente porque no están configuradas como la salida principal. Haz clic en el icono de bocina en el lado derecho de la barra superior, y se abre el panel de volumen donde puedes elegir el dispositivo de salida (y también mezclar los volúmenes por aplicación).

### Las altavoces de mi portátil suenan mal

En algunos portátiles, Omarchy aplica automáticamente un ajuste de altavoces que corrige la respuesta de frecuencia de los altavoces integrados. `omarchy audio tuning status` te dice si uno está activo en tu máquina, y `omarchy audio tuning off` lo apaga si prefieres escuchar los altavoces tal cual.

### La suspensión o la hibernación no funcionan de forma confiable

No todo el hardware duerme bien. Puedes ocultar la suspensión con `omarchy toggle suspend` y quitar la hibernación con `omarchy hibernation remove`. Consulta [energía, suspensión e hibernación](37-system-sleep.md).

### La cámara de mi Mac Intel no aparece

Su firmware se descarga una vez que la Mac ha estado en línea. Consulta [la cámara FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplicaciones

### No aparecen las solicitudes de autorización de 1Password para el agente SSH o la CLI

Hay dos posibles motivos:

1. La aceleración por hardware está apagada. Para que aparezca la solicitud de aprobación completa, _Settings > Advanced > Use Hardware Acceleration_ debe estar activado en 1Password. Esto requiere un reinicio para empezar a funcionar.
2. No has abierto 1Password desde que arrancaste. Ábrelo, y las solicitudes aparecen.

![Configuración avanzada de 1Password con Use Hardware Acceleration marcado](images/troubleshooting-1password.webp)
