# Preguntas frecuentes

Respuestas cortas a las preguntas que hace la gente en sus primeras semanas, con un enlace al capítulo que tiene la historia completa. Si algo está roto en lugar de ser desconocido, consulta [Solución de problemas](50-troubleshooting.md).

## Primer día

### ¿Cómo abro el menú o inicio una app?

Presiona `Super + Space`. Eso abre el menú de Omarchy, que también es el lanzador de aplicaciones: empieza a escribir el nombre de una app y presiona `Enter`. `Super + Alt + Space` muestra todas las apps como una cuadrícula. Consulta [ventanas y espacios de trabajo](08-navigation.md).

### ¿Cómo cierro una ventana?

`Super + W`. Consulta [ventanas y espacios de trabajo](08-navigation.md) para mover, cambiar de tamaño y todo lo demás.

### ¿Cómo veo todos los atajos de teclado?

`Super + K` muestra todos los principales en pantalla. Consulta [atajos de teclado](10-hotkeys.md) para la referencia completa.

### ¿Cómo instalo una app?

Elige _Install > Package_ en el menú de Omarchy y escribe su nombre. Si no está ahí, prueba _Install > AUR_. Consulta [instalar y quitar software](17-other-packages.md).

### ¿Cómo me deshago de todo el software extra?

Si no quieres programas como Obsidian o LibreOffice o cualquiera de las demás cosas preinstaladas, puedes quitarlo muy fácilmente:

- **Un paquete a la vez:** ejecuta _Remove > Package_ para ver cada paquete que está instalado. Selecciona cualquiera que quieras quitar con `Tab`, luego quita todo lo que hayas seleccionado con `Return`.
- **Apps web:** usa _Remove > Web App_ para quitar cualquiera de las apps web preinstaladas que no quieras.
- **Todo de una vez:** ejecuta _Remove > Preinstalls_ para sacar de una vez todos los extras preinstalados (apps web, TUIs y aplicaciones opcionales). Los atajos de teclado que las abrían desaparecen con ellas, así que te queda una lista limpia de asignaciones para llenarla con las tuyas en _Setup > Keyboard > Keybindings_.

### ¿Cómo deshago una actualización que salió mal?

Vuelve a arrancar con la instantánea que Omarchy tomó antes de la actualización. Consulta [instantáneas del sistema](48-system-snapshots.md).

### ¿Cómo cambio mi contraseña?

_Update > Password_ en el menú de Omarchy cambia tu contraseña de inicio de sesión y la contraseña del disco juntas. Consulta [seguridad](49-security.md#changing-your-passwords).

### ¿Cómo ejecuto Omarchy junto a Windows?

Consulta [arranque dual con Windows](04-dual-boot-install.md). Para ejecutar Windows dentro de Omarchy en su lugar, consulta [VM de Windows](24-windows-vm.md).

## Teclado, reloj y región

### ¿Cómo cambio entre distribuciones de teclado?

Elige las distribuciones que quieras en _Setup > Keyboard > Layouts_ en el menú de Omarchy, luego presiona `Super + I` para recorrerlas y `Super + Shift + I` para volver. La barra superior muestra tu distribución actual una vez que tienes más de una, y también puedes hacer clic en ella para cambiar. Consulta [Teclado, Mouse, Trackpad](35-keyboard-mouse-trackpad.md).

### ¿Cómo cambio el formato del reloj a 12 horas?

Haz clic derecho en el reloj en la barra superior para recorrer los formatos comunes, incluidos los de 12 horas. También puedes establecer el formato directamente:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Esto mostrará domingo 10:55 AM.

### ¿Cómo cambio mi zona horaria?

Ejecuta _Setup > Region > Timezone_ en el menú de Omarchy y elige de la lista. Si la zona horaria es correcta pero el reloj mismo se desfasó, _Update > Time_ reinicia la sincronización de la hora por ti.

## Red y discos

### ¿Cómo cambio mi DNS, comparto mi Wi-Fi o reviso la velocidad de mi conexión?

DNS está en _Setup > Network > DNS_, _Setup > Network > QR Code_ muestra un código que un teléfono puede escanear para unirse a tu Wi-Fi, y _Trigger > Speed Test > Network_ mide tu conexión. Consulta [redes](36-networking.md).

### ¿Cómo reviso qué tan rápido es mi disco?

_Trigger > Speed Test > Disk_ mide la velocidad de lectura y escritura en vivo en tu unidad, o `omarchy disk speedtest` desde la terminal.

## Impresoras y pantallas

### ¿Cómo agrego una impresora?

La impresión ya está configurada y funcionando desde el inicio, pero las impresoras en la red no aparecen solas, así que agregas cada una tú mismo:

1. Abre _Print Settings_ desde la cuadrícula de apps (`Super + Alt + Space`).
2. Elige _Add_ y dale un momento para buscar. Una impresora conectada por USB y la mayoría de las impresoras de red se encuentran automáticamente.
3. Si la tuya no está en la lista, elige _Network Printer > Internet Printing Protocol (ipp)_ e ingresa su dirección. La propia pantalla de la impresora o su página web te dirá cuál es, normalmente algo como `192.168.1.50` con una cola de `ipp/print`.
4. Elige _Forward_ y selecciona un controlador. Una impresora moderna funciona mejor con el perfil sin controlador _IPP Everywhere_, y una más antigua quiere el controlador propio del modelo.

Haz clic derecho en una impresora y elige _Set as Default_ para escoger cuál es la primera a la que recurren tus apps, y _Properties_ para establecer el tamaño de papel, la impresión a doble cara y la calidad.

Imprimir a un archivo PDF funciona sin ninguna impresora.

### ¿Cómo hago que funcionen las bocinas + la cámara web en mi Apple Studio Display?

Pensarías que todo debería funcionar nomás conectando el USB-C, pero desafortunadamente no es así. La solución que encontré para que funcione de forma confiable es usar [el cable WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Entonces las bocinas y la cámara web funcionan de maravilla.

El control de brillo para las pantallas Apple (tanto Studio como XDR) ya viene integrado, con las teclas normales de brillo del teclado. Consulta [monitores](34-monitors.md#apple-displays).

## Archivos

### ¿Cómo cambio dónde se guardan las capturas de pantalla o las grabaciones de pantalla?

Las capturas de pantalla guardadas van a `~/Pictures/Screenshots` por defecto. Para usar otro directorio, agrega esto a un archivo en `~/.config/uwsm/env.d/` (como `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Puedes hacer lo mismo para las grabaciones de pantalla usando `OMARCHY_SCREENRECORD_DIR`.

Omasnap, la herramienta de capturas de pantalla, crea su directorio de capturas de pantalla automáticamente. Crea el directorio de grabaciones de pantalla tú mismo, luego reinicia Omarchy para que cualquiera de los dos cambios surta efecto.
