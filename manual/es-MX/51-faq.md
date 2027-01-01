# Preguntas frecuentes

Respuestas cortas a las preguntas que la gente hace en sus primeras semanas, con un enlace al capítulo que cuenta la historia completa. Si algo está roto en lugar de ser desconocido, consulta [Solución de problemas](50-troubleshooting.md).

## Primer día

### ¿Cómo abro el menú o inicio una aplicación?

Presiona `Super + Space`. Eso abre el menú de Omarchy, que también es el lanzador de aplicaciones: empieza a escribir el nombre de una aplicación y presiona `Enter`. `Super + Alt + Space` muestra todas las aplicaciones en una cuadrícula. Consulta [ventanas y espacios de trabajo](08-navigation.md).

### ¿Cómo cierro una ventana?

`Super + W`. Consulta [ventanas y espacios de trabajo](08-navigation.md) para mover, redimensionar y todo lo demás.

### ¿Cómo veo todos los atajos de teclado?

`Super + K` muestra todos los principales en pantalla. Consulta [atajos de teclado](10-hotkeys.md) para ver la referencia completa.

### ¿Cómo instalo una aplicación?

Elige _Install > Package_ en el menú de Omarchy y escribe su nombre. Si no está ahí, prueba _Install > AUR_. Consulta [instalar y eliminar software](17-other-packages.md).

### ¿Cómo me deshago de todo el software extra?

Si no quieres programas como Obsidian o LibreOffice ni ninguna de las demás cosas preinstaladas, puedes eliminarlas muy fácilmente:

- **Un paquete a la vez:** ejecuta _Remove > Package_ para ver todos los paquetes instalados. Selecciona los que quieras eliminar con `Tab` y luego elimina todo lo que hayas seleccionado con `Return`.
- **Aplicaciones web:** usa _Remove > Web App_ para eliminar cualquiera de las aplicaciones web preinstaladas que no quieras.
- **Todo de una vez:** ejecuta _Remove > Preinstalls_ para barrer con todos los extras preinstalados (aplicaciones web, TUIs y aplicaciones opcionales) de una sola vez. Los atajos de teclado que las abrían desaparecen con ellas, así que te queda una lista limpia de asignaciones para llenarla con las tuyas en _Setup > Keyboard > Keybindings_.

### ¿Cómo deshago una actualización que salió mal?

Vuelve a arrancar desde la instantánea que Omarchy tomó antes de la actualización. Consulta [instantáneas del sistema](48-system-snapshots.md).

### ¿Cómo cambio mi contraseña?

_Update > Password_ en el menú de Omarchy cambia tu contraseña de inicio de sesión y la contraseña del disco al mismo tiempo. Consulta [seguridad](49-security.md#changing-your-passwords).

### ¿Cómo ejecuto Omarchy junto a Windows?

Consulta [arranque dual con Windows](04-dual-boot-install.md). Para ejecutar Windows dentro de Omarchy, consulta [Windows VM](24-windows-vm.md).

## Teclado, reloj y región

### ¿Cómo cambio entre diseños de teclado?

Elige los diseños que quieras en _Setup > Keyboard > Layouts_ en el menú de Omarchy, luego presiona `Super + I` para recorrerlos y `Super + Shift + I` para retroceder. La barra superior muestra tu diseño actual una vez que tienes más de uno, y también puedes hacer clic en él para cambiar. Consulta [Teclado, Mouse, Trackpad](35-keyboard-mouse-trackpad.md).

### ¿Cómo cambio el formato del reloj a 12 horas?

Haz clic derecho en el reloj de la barra superior para recorrer los formatos comunes, incluidos los de 12 horas. También puedes establecer el formato directamente:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Esto mostrará domingo 10:55 AM.

### ¿Cómo cambio mi zona horaria?

Ejecuta _Setup > Region > Timezone_ en el menú de Omarchy y elige de la lista. Cuando viajas, Omarchy detecta que la hora local es diferente y te ofrece cambiarla. Si la zona horaria es correcta pero el reloj se desvió, _Update > Time_ reinicia la sincronización de la hora por ti.

## Red y discos

### ¿Cómo cambio mi DNS, comparto mi Wi-Fi o reviso la velocidad de mi conexión?

DNS está en _Setup > Network > DNS_, _Setup > Network > QR Code_ muestra un código que un teléfono puede escanear para unirse a tu Wi-Fi, y _Trigger > Speed Test > Network_ mide tu conexión. Consulta [redes](36-networking.md).

### ¿Cómo reviso qué tan rápido es mi disco?

_Trigger > Speed Test > Disk_ mide la velocidad de lectura y escritura en vivo en tu unidad, o `omarchy disk speedtest` desde la terminal.

## Impresoras y pantallas

### ¿Cómo agrego una impresora?

La impresión ya está configurada y funcionando desde el primer momento, pero las impresoras en la red no aparecen solas, así que agregas cada una tú mismo:

1. Abre _Print Settings_ desde la cuadrícula de aplicaciones (`Super + Alt + Space`).
2. Elige _Add_ y dale un momento para buscar. Una impresora conectada por USB y la mayoría de las impresoras de red se detectan automáticamente.
3. Si la tuya no está en la lista, elige _Network Printer > Internet Printing Protocol (ipp)_ e ingresa su dirección. La pantalla de la impresora o su página web te dirá cuál es, normalmente algo como `192.168.1.50` con una cola de `ipp/print`.
4. Elige _Forward_ y selecciona un controlador. Una impresora moderna funciona mejor con el perfil sin controlador _IPP Everywhere_, y una más antigua necesita el controlador propio del modelo.

Haz clic derecho en una impresora y elige _Set as Default_ para seleccionar cuál usarán primero tus aplicaciones, y _Properties_ para configurar el tamaño de papel, la impresión a doble cara y la calidad.

Imprimir a un archivo PDF funciona sin ninguna impresora.

### ¿Cómo hago que funcionen las bocinas + la cámara web en mi Apple Studio Display?

Uno pensaría que todo debería funcionar con solo conectar el USB-C, pero desafortunadamente no es así. La solución que encontré para que funcione de forma confiable es usar [el cable WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Entonces las bocinas y la cámara web funcionan de maravilla.

El control de brillo para pantallas Apple (tanto Studio como XDR) ya viene integrado, en las teclas normales de brillo del teclado. Consulta [monitores](34-monitors.md#apple-displays).

## Archivos

### ¿Cómo cambio dónde se guardan las capturas de pantalla o las grabaciones de pantalla?

Las capturas de pantalla guardadas van a `~/Pictures/Screenshots` de forma predeterminada. Para usar otro directorio, agrega esto a un archivo dentro de `~/.config/uwsm/env.d/` (como `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Puedes hacer lo mismo para las grabaciones de pantalla usando `OMARCHY_SCREENRECORD_DIR`.

Omasnap, la herramienta de capturas de pantalla, crea su directorio de capturas automáticamente. Crea tú mismo el directorio de grabaciones de pantalla y luego reinicia Omarchy para que cualquiera de los dos cambios surta efecto.
