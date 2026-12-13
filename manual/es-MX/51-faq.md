# Preguntas frecuentes

Respuestas cortas a las preguntas que la gente hace en sus primeras semanas, con un enlace al capítulo que tiene la historia completa. Si algo está roto en lugar de ser desconocido, consulta [Solución de problemas](50-troubleshooting.md).

## Primer día

### ¿Cómo abro el menú o inicio una app?

Presiona `Super + Space`. Eso abre el menú de Omarchy, que también es el lanzador de aplicaciones: empieza a escribir el nombre de una app y presiona `Enter`. `Super + Alt + Space` muestra todas las apps en una cuadrícula. Consulta [ventanas y espacios de trabajo](08-navigation.md).

### ¿Cómo cierro una ventana?

`Super + W`. Consulta [ventanas y espacios de trabajo](08-navigation.md) para mover, redimensionar y el resto.

### ¿Cómo veo todos los atajos de teclado?

`Super + K` muestra todos los principales en pantalla. Consulta [atajos de teclado](10-hotkeys.md) para la referencia completa.

### ¿Cómo instalo una app?

Elige _Instalar > Paquete_ en el menú de Omarchy y escribe su nombre. Si no está ahí, prueba _Instalar > AUR_. Consulta [instalación y eliminación de software](17-other-packages.md).

### ¿Cómo me deshago de todo el software extra?

Si no quieres programas como Obsidian o LibreOffice ni ninguna de las demás cosas preinstaladas, puedes eliminarlas muy fácilmente:

- **Un paquete a la vez:** ejecuta _Eliminar > Paquete_ para ver cada paquete que está instalado. Selecciona con `Tab` los que quieras eliminar, luego elimina todo lo que seleccionaste con `Return`.
- **Aplicaciones web:** usa _Eliminar > Aplicación web_ para eliminar cualquiera de las aplicaciones web preinstaladas que no quieras.
- **Todo de una vez:** ejecuta _Eliminar > Preinstalados_ para sacar todos los extras preinstalados (aplicaciones web, TUIs y aplicaciones opcionales) de un jalón. Los atajos de teclado que las abrían desaparecen con ellas, así que te quedas con una pizarra limpia de asignaciones para llenarla con las tuyas en _Configuración > Teclado > Atajos de teclado_.

### ¿Cómo deshago una actualización que salió mal?

Vuelve a arrancar desde la instantánea que Omarchy tomó antes de la actualización. Consulta [instantáneas del sistema](48-system-snapshots.md).

### ¿Cómo cambio mi contraseña?

_Actualizar > Contraseña_ en el menú de Omarchy cambia tu contraseña de inicio de sesión y la contraseña del disco a la vez. Consulta [seguridad](49-security.md#changing-your-passwords).

### ¿Cómo ejecuto Omarchy junto a Windows?

Consulta [arranque dual con Windows](04-dual-boot-install.md). Para ejecutar Windows dentro de Omarchy en su lugar, consulta [Windows VM](24-windows-vm.md).

## Teclado, reloj y región

### ¿Cómo cambio entre distribuciones de teclado?

Elige las distribuciones que quieras en _Configuración > Teclado > Entradas de teclado_ en el menú de Omarchy, luego presiona `Super + I` para recorrerlas y `Super + Shift + I` para regresar. La barra superior muestra tu distribución actual una vez que tienes más de una, y también puedes hacer clic en ella para cambiar. Consulta [Teclado, mouse y trackpad](35-keyboard-mouse-trackpad.md).

### ¿Cómo cambio el formato del reloj a 12 horas?

Haz clic derecho en el reloj de la barra superior para recorrer los formatos comunes, incluidos los de 12 horas. También puedes establecer el formato directamente:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Esto mostrará domingo 10:55 AM.

### ¿Cómo cambio mi zona horaria?

Ejecuta _Configuración > Región > Zona horaria_ en el menú de Omarchy y elige de la lista. Si la zona horaria es correcta pero el reloj en sí se desfasó, _Actualizar > Hora_ reinicia la sincronización horaria por ti.

## Red y discos

### ¿Cómo cambio mi DNS, comparto mi Wi-Fi o reviso la velocidad de mi conexión?

DNS está en _Configuración > Red > DNS_, _Configuración > Red > Código QR_ muestra un código que un teléfono puede escanear para unirse a tu Wi-Fi, y _Activar > Prueba de velocidad > Prueba de velocidad de red_ mide tu conexión. Consulta [redes](36-networking.md).

### ¿Cómo reviso qué tan rápido es mi disco?

_Activar > Prueba de velocidad > Prueba de velocidad de disco_ mide la velocidad de lectura y escritura en vivo en tu unidad, o `omarchy disk speedtest` desde la terminal.

## Impresoras y pantallas

### ¿Cómo agrego una impresora?

La impresión está configurada y funcionando desde el inicio, pero las impresoras en la red no aparecen solas, así que agregas cada una tú mismo:

1. Abre _Configuración de impresión_ desde la cuadrícula de apps (`Super + Alt + Space`).
2. Elige _Agregar_ y dale un momento para buscar. Una impresora conectada por USB, y la mayoría de las impresoras de red, se encuentran por ti.
3. Si la tuya no está en la lista, elige _Impresora de red > Internet Printing Protocol (ipp)_ e ingresa su dirección. La propia pantalla de la impresora o su página web te dirá cuál es, normalmente algo como `192.168.1.50` con una cola de `ipp/print`.
4. Elige _Siguiente_ y selecciona un controlador. Una impresora moderna funciona mejor con el perfil sin controlador _IPP Everywhere_, y una más antigua quiere el controlador propio de su modelo.

Haz clic derecho en una impresora y elige _Establecer como predeterminada_ para seleccionar cuál toman tus apps primero, y _Propiedades_ para establecer el tamaño de papel, dúplex y calidad.

Imprimir a un archivo PDF funciona sin ninguna impresora.

### ¿Cómo hago que funcionen las bocinas + webcam en mi Apple Studio Display?

Pensarías que todo debería funcionar con solo conectar el USB-C, pero lamentablemente no es el caso. La solución que encontré para que funcione de manera confiable es usar [el cable WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Entonces las bocinas y la webcam funcionan de maravilla.

El control de brillo para las pantallas de Apple (tanto Studio como XDR) está integrado, en las teclas normales de brillo del teclado. Consulta [monitores](34-monitors.md#apple-displays).

## Archivos

### ¿Cómo cambio dónde se guardan las capturas de pantalla o las grabaciones de pantalla?

Las capturas de pantalla guardadas van a `~/Pictures/Screenshots` de forma predeterminada. Para usar otro directorio, agrega esto a un archivo dentro de `~/.config/uwsm/env.d/` (como `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Puedes hacer lo mismo para las grabaciones de pantalla usando `OMARCHY_SCREENRECORD_DIR`.

Omasnap, la herramienta de capturas de pantalla, crea su directorio de capturas de pantalla automáticamente. Crea tú mismo el directorio de grabaciones de pantalla, luego reinicia Omarchy para que cualquiera de los dos cambios surta efecto.
