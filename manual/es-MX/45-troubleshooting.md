# Solución de problemas

### ¡Rompí mi sistema con una actualización!

Primero intenta [revertir tu sistema](47-system-snapshots.md) a la versión anterior a tu actualización reciente. Si eso no funciona, usa `omarchy-debug` para compartir tu problema en #omarchy-help en Discord. Y si todo eso falla, puedes reinstalar las configuraciones y los paquetes predeterminados usando `omarchy-reinstall`.

### ¿Por qué algunas aplicaciones se ven tan grandes en mi pantalla?

Omarchy asume una pantalla de alta resolución a 2x para las aplicaciones GTK y X11, así que establece `GDK_SCALE` en 2 hasta que elijas una escala en el panel de pantalla (`Super + Ctrl + D`). Si estás en una pantalla a 1x y las aplicaciones GTK o X11 se ven enormes, elige 1x para ella en el panel de pantalla, o agrega `hl.env("GDK_SCALE", "1")` a `~/.config/hypr/monitors.lua` (y luego reinicia cualquier aplicación que se vea enorme). Consulta [el manual sobre monitores](33-monitors.md).

Para Spotify, puedes usar `Ctrl + Minus` para reducir la interfaz (y `Ctrl + Plus` para hacerla más grande).

### ¿Por qué dejaron de funcionar todos mis atajos con la tecla Super?

En algunas laptops ASUS ROG y TUF, `Fn + Super` es una combinación fácil de pasar por alto que activa un bloqueo de la tecla Windows a nivel de firmware (pensado para jugar, para que no salgas de un juego por accidente). Nada en pantalla te avisa que pasó. Mientras el bloqueo está activo, Super no emite absolutamente nada, así que todos los atajos de Omarchy que usan Super simplemente dejan de funcionar, y parece que Hyprland se rompió.

Presiona `Fn + Super` una vez antes de meterte a revisar `~/.config/hypr/`, y si eso no hace que Super vuelva, presiónala otra vez para no dejar el bloqueo activo. Esto no es Fn-lock, que solo cambia lo que hace la fila de teclas F.

### Mi Wi-Fi, Bluetooth, audio o trackpad dejó de funcionar de repente

Antes de reiniciar, intenta reiniciar por separado el subsistema que está fallando. _Actualizar > Hardware_ en el menú de Omarchy tiene Wi-Fi, Bluetooth, Audio y Trackpad, y recargar uno de esos resuelve la mayoría de las situaciones de "funcionaba hace cinco minutos": unos audífonos Bluetooth que no se quieren volver a conectar, un trackpad que dejó de funcionar después de una suspensión o el sonido que desapareció cuando desconectaste un monitor.

### ¿Por qué no se escucha nada en mis bocinas externas?

Probablemente porque no están configuradas como la salida principal. Haz clic en el ícono de la bocina en el lado derecho de la barra y se abrirá la ventana emergente de volumen, donde puedes elegir el dispositivo de salida (y también mezclar el volumen por aplicación).

### Las bocinas de mi laptop suenan raro

En algunas laptops, Omarchy aplica automáticamente un ajuste de bocinas que corrige la respuesta de frecuencia de las bocinas integradas. `omarchy audio tuning status` te dice si hay uno activo en tu máquina, y `omarchy audio tuning off` lo desactiva si prefieres escuchar las bocinas sin ningún ajuste.

### ¿Por qué no puedo iniciar sesión ni usar sudo con mi contraseña?

Probablemente la escribiste mal diez veces y te bloquearon. El bloqueo se quita solo después de dos minutos. Si no puedes esperar, y esto está pasando en la pantalla de bloqueo, puedes presionar `CTRL + ALT + F2` para abrir una nueva TTY donde puedes iniciar sesión como root, y luego ejecutar `faillock --reset --user [your-username]`. Eso restablecerá el bloqueo y ya quedas listo.

### Mi contraseña es aceptada, pero regreso a la pantalla de inicio de sesión

Un archivo de entorno de sesión dañado puede impedir que el escritorio inicie incluso cuando tu contraseña es correcta. Esto vale especialmente la pena revisarlo después de editar `~/.config/uwsm/env.d/`.

Presiona `Ctrl + Alt + F2`, inicia sesión con tu nombre de usuario y contraseña normales, e inspecciona el journal de usuario del arranque actual:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Busca un error que nombre uno de tus archivos de entorno, como `bad substitution`, justo antes de un mensaje que diga que no se encontró la marca de salida del entorno. Mueve ese archivo fuera de `env.d` antes de intentar iniciar sesión de nuevo. Por ejemplo, si el error nombra `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM omite un archivo con un error de sintaxis, pero un error fatal que solo aparece mientras el archivo se ejecuta, como `bad substitution`, todavía puede impedir que el escritorio inicie. Revertir a una instantánea del sistema no repara estos archivos, porque `/home` no se revierte.

Una vez que puedas iniciar sesión, corrige la copia guardada antes de volver a moverla. `sh -n` detecta errores de sintaxis sin ejecutar el archivo, pero no puede detectar todos los errores que ocurren cuando se carga. Mantén abierta una terminal que sí funcione mientras pruebas los cambios.

### ¿Por qué no aparecen las solicitudes de autorización de 1Password para 1Password SSH Agent / CLI?

Esto puede pasar por 2 razones:

Para que aparezca la solicitud de aprobación completa, Ajustes > Avanzado > Usar aceleración por hardware debe estar activado. _Nota: Esto requiere reiniciar para empezar a funcionar._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

O si no has abierto 1Password desde que encendiste la computadora, la solicitud no aparecerá.
