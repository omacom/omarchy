# Solución de problemas

Este capítulo es para cuando algo no funciona. Busca tu síntoma abajo. Para preguntas de «¿cómo hago...?», consulta [las preguntas frecuentes](51-faq.md).

Si tu problema no está aquí, ejecuta `omarchy debug` en una terminal. Elige _Subir registro_ y comparte el enlace en #omarchy-help en [Discord](https://omarchy.org/discord). Si no tienes conexión, elige _Guardar en el directorio actual_ y comparte el registro cuando vuelvas a conectarte.

## Instalación y arranque

### La memoria USB no arranca

Apaga **Secure Boot** en la configuración UEFI —la pantalla de configuración del firmware, también llamada BIOS— antes de arrancar desde la memoria, pero deja **TPM 2.0** encendido. El instalador no puede iniciar con Secure Boot encendido. [Vuelves a configurar Secure Boot](49-security.md#secure-boot) una vez que Omarchy esté instalado. Consulta [Instalar Omarchy](02-getting-started.md).

### No puedo escribir la contraseña del disco al arrancar

Probablemente estás usando un teclado Bluetooth. La contraseña del disco no se puede ingresar desde uno al arrancar, igual que no puedes usar un teclado Bluetooth para entrar al BIOS en una PC. Usa un teclado con cable o con un receptor USB de 2.4GHz. Consulta [Instalar Omarchy](02-getting-started.md).

### Windows desapareció del menú de arranque

Ejecuta `omarchy boot backend` para ver qué gestor de arranque tienes. Con `systemd-boot`, mantén presionada `Space` mientras la computadora arranca para mostrar el menú y, si Windows no aparece en la lista, elige Windows Boot Manager desde el propio menú de arranque de tu computadora. Con `limine`, ejecuta `limine-scan` para agregar Windows. Consulta [arranque dual](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows pide una clave de recuperación de BitLocker

Eso pasa cuando Windows con BitLocker se inicia desde el menú de arranque de Omarchy. Inícialo desde el propio menú de arranque de tu computadora. Consulta [arranque dual](04-dual-boot-install.md#turning-bitlocker-back-on).

### La configuración de Secure Boot falla o muestra un error

Consulta la [tabla de solución de problemas de Secure Boot](49-security.md#troubleshooting).

## Actualizaciones

### Una actualización rompió mi sistema

Regresa a la instantánea tomada justo antes de la actualización: consulta [instantáneas del sistema](48-system-snapshots.md). Si eso no lo arregla, ejecuta `omarchy debug`, elige _Subir registro_ y comparte el enlace en #omarchy-help en [Discord](https://omarchy.org/discord). Como último recurso, `omarchy reinstall` restablece todos los paquetes y configuraciones predeterminados, y sobrescribe tus propios cambios de configuración. Consulta [restablecer los valores predeterminados](44-dotfiles.md#resetting-to-the-defaults).

## Inicio de sesión

### Mi contraseña es rechazada al iniciar sesión o con sudo

Probablemente la escribiste mal diez veces y tu cuenta quedó bloqueada. El bloqueo se quita solo después de dos minutos.

Si tienes otra cuenta de administrador, presiona `Ctrl + Alt + F2` para iniciar sesión con ella en una consola de texto y ejecuta `sudo faillock --reset --user <your-username>`. Si no, espera a que se quite el bloqueo antes de intentarlo de nuevo.

### Mi contraseña es aceptada, pero regreso a la pantalla de inicio de sesión

Un archivo de entorno de sesión dañado puede impedir que el escritorio inicie, aunque tu contraseña sea correcta. Vale mucho la pena revisar esto si acabas de editar `~/.config/uwsm/env.d/`.

Presiona `Ctrl + Alt + F2`, inicia sesión con tu nombre de usuario y contraseña normales, y revisa el registro de usuario del arranque actual:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Busca un error que nombre uno de tus archivos de entorno y mueve ese archivo fuera de `env.d` antes de intentar iniciar sesión otra vez. Por ejemplo, si el error nombra `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Un error fatal mientras se ejecuta una sobrescritura puede impedir que el escritorio inicie. Al regresar a una instantánea del sistema, estos archivos en `/home` se quedan como están.

Una vez que puedas iniciar sesión, arregla la copia guardada antes de regresarla. `bash -n` detecta errores de sintaxis sin ejecutar el archivo. Mantén abierta una terminal que sí funcione mientras pruebas los cambios.

### El escritorio no arranca, o la máquina tiene muy poca memoria para él

Tiny es Omarchy sin todo excepto el gestor de ventanas. Obtienes Hyprland con tus atajos de teclado y ventanas reales, una barra de estado pequeña con los espacios de trabajo, el reloj y la batería, y un lanzador pequeño en `Super + Space` que abre aplicaciones y reinicia o apaga. La barra superior, los paneles, las notificaciones y las animaciones permanecen apagados.

Lo querrías en dos casos: como una forma de volver a entrar cuando el escritorio completo no arranca, o para usar una máquina con muy poca memoria —una laptop de 2 GB, una Raspberry Pi— o una que deba dar toda su memoria a un solo trabajo, como un modelo local.

Para entrar por un solo arranque, cuando el escritorio no funciona:

1. Abre el menú de arranque mientras la computadora arranca. En systemd-boot, mantén presionada `Space`. En Limine, presiona cualquier tecla en cuanto aparezca. (`omarchy boot backend` te dijo cuál tienes, cuando todo funcionaba; si no lo sabes, prueba ambos).
2. En systemd-boot, elige _Tiny Omarchy_. En Limine, presiona `e` en la entrada de Omarchy y agrega `omarchy.tiny` al final de la línea de comandos del kernel.
3. Inicia sesión, abre una terminal y arregla lo que no funciona. El siguiente arranque vuelve a ser el escritorio completo.

Para permanecer en Tiny hasta que digas lo contrario:

1. Abre el menú Sistema (`Super + Escape`), mantén presionado `Ctrl`, y _Reiniciar_ se convierte en _Reiniciar en Tiny_. O ejecuta `omarchy system tiny on`.
2. Para regresar, ejecuta `omarchy system tiny off`, que reinicia en el escritorio completo.

`omarchy system tiny status` te dice en cuál estás y en cuál será el próximo arranque.

Algunas cosas funcionan diferente en Tiny, porque las partes que normalmente se encargan de ellas no están en ejecución:

- Al bloquear con `Super + Ctrl + L`, cerrar la tapa o suspender, se cierra tu sesión y vuelves a la pantalla de inicio de sesión. Nada se bloquea cuando la máquina está inactiva, pero en una laptop la pantalla se apaga después de diez minutos sin escribir ni mover el puntero —desplazarse, hacer clic o tocar por sí solo no cuenta— y cualquier tecla la vuelve a encender. Los videos y los juegos la mantienen encendida.
- No hay notificaciones.
- El Wi-Fi y el Bluetooth se configuran desde la terminal: `nmtui` para Wi-Fi, y `omarchy bluetooth start` para encender Bluetooth antes de usar `omarchy bluetooth`.
- Todo lo que normalmente mostraría un aviso para pedir la contraseña necesita `sudo` en una terminal.
- Los temas se cambian con `omarchy theme set`.

## Teclado y pantalla

### Todos mis atajos de teclado con Super dejaron de funcionar

En algunas laptops ASUS ROG y TUF, `Fn + Super` es una combinación fácil de pasar por alto que activa o desactiva un bloqueo de la tecla Windows en el firmware —pensado para jugar, para que no salgas de un juego por accidente—. Nada en la pantalla te avisa que pasó. Mientras el bloqueo está activo, Super no emite nada en absoluto, así que todos los atajos de Omarchy que usan Super simplemente dejan de funcionar, y parece que Hyprland se rompió.

Presiona `Fn + Super` una vez antes de ponerte a revisar `~/.config/hypr/` y, si eso no hace que Super vuelva, presiónala otra vez para no dejar el bloqueo activado. Esto no es Fn-lock, que solo cambia lo que hace la fila de teclas F.

### Algunas aplicaciones se ven demasiado grandes o demasiado pequeñas en mi pantalla

Las aplicaciones GTK y X11 comparten una sola escala en todas las pantallas. Con varias pantallas conectadas, las aplicaciones pueden verse pequeñas en la que tiene mayor densidad. Si las aplicaciones se ven demasiado grandes, busca una sobrescritura de `GDK_SCALE` en `~/.config/hypr/monitors.lua`. Elige una escala para tu pantalla en el panel de pantalla (`Super + Ctrl + D`) y reinicia las aplicaciones afectadas. Consulta [monitores](34-monitors.md#when-some-apps-come-out-oversized).

Para Spotify, puedes usar `Ctrl + Minus` para reducir la interfaz —y `Ctrl + Plus` para ampliarla—.

## Hardware

### ¿Todo mi hardware funciona?

Ejecuta `omarchy rollcall` en una terminal. Revisa las cosas que suelen faltar en hardware nuevo o poco común, y dice si pasa, falla u se omite en cada caso, con el motivo:

| Comprobación | Pasa cuando |
| --- | --- |
| `wifi` | El adaptador Wi-Fi tiene un controlador y NetworkManager puede usarlo |
| `bluetooth` | El controlador Bluetooth tiene un controlador y está encendido |
| `audio-output` | Las bocinas o los audífonos llegan al sistema de sonido |
| `audio-input` | El micrófono integrado también —en laptops— |
| `panel` | La pantalla integrada está conectada —en laptops— |
| `backlight` | El brillo de la pantalla integrada se puede ajustar —en laptops— |
| `touchpad` | El touchpad integrado es detectado —en laptops— |
| `graphics` | El escritorio lo dibuja la GPU, no la CPU |
| `battery` | Se puede leer la carga y el estado de salud de la batería |
| `services` | Ningún servicio del sistema ha fallado |

El hardware que tu máquina no tiene se omite, y también una radio que tú mismo apagaste. El hardware que sí está ahí, pero sin un controlador que funcione, es una falla.

Nombra las comprobaciones para ejecutar solo algunas, como `omarchy rollcall wifi bluetooth`. No cambia nada y no necesita contraseña.

El reporte omite todo lo personal, como nombres de redes, números de serie y tu nombre de usuario, así que puedes pegarlo directamente en un [issue de GitHub](https://github.com/omacom/omarchy/issues) o en #omarchy-help en Discord.

### El Wi-Fi, Bluetooth, el audio o el trackpad simplemente dejaron de funcionar

Antes de reiniciar, intenta reiniciar por separado la parte que está fallando. _Actualizar > Hardware_ en el menú de Omarchy (`Super + Space`) tiene Wi-Fi, Bluetooth, Audio y Trackpad, y recargar uno de esos resuelve la mayoría de las situaciones de «funcionaba hace cinco minutos»: unos audífonos Bluetooth que no se vuelven a conectar, un trackpad que dejó de responder después de una suspensión, o el sonido que desapareció cuando desconectaste un monitor.

### Mis bocinas externas no suenan

Probablemente porque no están configuradas como la salida principal. Haz clic en el ícono de bocina del lado derecho de la barra superior: se abre el panel de volumen, donde puedes elegir el dispositivo de salida —y también mezclar los volúmenes por aplicación—.

### Las bocinas de mi laptop suenan raras

En algunas laptops, Omarchy aplica automáticamente un ajuste de bocinas que corrige la respuesta en frecuencia de las bocinas integradas. `omarchy audio tuning status` te dice si hay uno activo en tu máquina, y `omarchy audio tuning off` lo apaga si prefieres escuchar las bocinas sin corrección.

### La suspensión o la hibernación no funcionan de forma confiable

No todo el hardware duerme bien. Puedes ocultar la suspensión con `omarchy toggle suspend` y quitar la hibernación con `omarchy hibernation remove`. Consulta [energía, suspensión e hibernación](37-system-sleep.md).

### La cámara de mi Mac con Intel no aparece

Su firmware se descarga una vez que la Mac ha estado en línea. Consulta [la cámara FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplicaciones

### Los avisos de autorización de 1Password para el agente SSH o la CLI no aparecen

Hay dos posibles motivos:

1. La aceleración por hardware está apagada. Para que aparezca el aviso completo de aprobación, _Configuración > Avanzado > Usar aceleración por hardware_ debe estar activado en 1Password. Esto requiere reiniciar para empezar a funcionar.
2. No has abierto 1Password desde que arrancó la computadora. Ábrelo y los avisos aparecerán.

![Configuración avanzada de 1Password con Usar aceleración por hardware marcado](images/troubleshooting-1password.webp)
