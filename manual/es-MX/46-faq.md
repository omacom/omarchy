# Preguntas frecuentes

### ¿Cómo cambio entre distribuciones de teclado?

Elige las distribuciones que quieres en _Configuración > Teclado > Entradas de teclado_ en el menú de Omarchy, luego presiona `Super + I` para recorrerlas y `Super + Shift + I` para retroceder. La barra muestra tu distribución actual una vez que tienes más de una, y también puedes hacer clic en ella para cambiar. Consulta [Teclado, mouse, trackpad](34-keyboard-mouse-trackpad.md) para más información.

### ¿Cómo cambio el formato del reloj a 12 horas?

Haz clic derecho en el reloj de la barra para recorrer los formatos comunes, incluidos los de 12 horas. También puedes establecer el formato directamente:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Esto mostrará domingo 10:55 AM.

### ¿Cómo cambio mi zona horaria?

Ejecuta _Configuración > Región > Zona horaria_ en el menú de Omarchy y elige de la lista. Si la zona horaria es correcta pero el reloj se desfasó, _Actualizar > Hora_ reinicia la sincronización horaria por ti.

### ¿Cómo cambio mi DNS, comparto mi Wi-Fi o reviso la velocidad de mi conexión?

Todo eso está en [redes](35-networking.md).

### ¿Cómo reviso qué tan rápido es mi disco?

_Disparador > Prueba de velocidad > Prueba de velocidad de disco_ mide la velocidad de lectura y escritura en vivo de tu unidad, o `omarchy disk speedtest` desde la terminal.

### ¿Cómo agrego una impresora?

La impresión ya está configurada y funcionando desde el inicio, y agregas cada impresora tú mismo desde _Configuración de impresión_ en el lanzador de aplicaciones (`Super + Alt + Space`).

Elige _Agregar_ y dale un momento para buscar: una impresora conectada por USB y la mayoría de las impresoras de red se encuentran por ti. Si la tuya no está en la lista, elige _Impresora de red > Internet Printing Protocol (ipp)_ e ingresa su dirección: la pantalla de la propia impresora o su página web te dirá cuál es, normalmente algo como `192.168.1.50` con una cola de `ipp/print`. Luego _Adelante_ ofrece un controlador, donde una impresora moderna funciona mejor con el perfil sin controlador _IPP Everywhere_ y una más antigua requiere el controlador propio del modelo.

Haz clic derecho en una impresora y elige _Establecer como predeterminada_ para elegir cuál usarán primero tus aplicaciones, y _Propiedades_ para establecer el tamaño de papel, la impresión a doble cara y la calidad.

La detección automática, donde las impresoras de la red aparecen sin agregarlas, está desactivada temporalmente mientras se está rediseñando, y por eso el primer paso anterior te toca a ti y no es automático. Imprimir a un archivo PDF funciona sin ninguna impresora.

### ¿Cómo cambio dónde se guardan las capturas de pantalla o las grabaciones de pantalla?

Las capturas de pantalla guardadas van a `~/Pictures/Screenshots` por defecto. Para usar otro directorio, agrega esto a un archivo en `~/.config/uwsm/env.d/` (como `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Puedes hacer lo mismo para las grabaciones de pantalla usando `OMARCHY_SCREENRECORD_DIR`.

Omasnap crea su directorio de capturas de pantalla automáticamente. Crea tú mismo el directorio de grabaciones de pantalla y luego reinicia Omarchy para que cualquiera de los cambios de entorno surta efecto.

### ¿Cómo hago que funcionen las bocinas + la webcam en mi Apple Studio Display?

Uno pensaría que todo debería funcionar nomás conectando el USB C, pero por desgracia no es así. La solución que encontré para que funcione de forma confiable es usar [el cable WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Luego las bocinas y la webcam funcionan de maravilla.

Recuerda que en Omarchy tienes control de brillo integrado para las pantallas Apple (tanto la Studio como la XDR) usando los botones normales de brillo del teclado.

### ¿Cómo me deshago de todo el software extra?

Si no quieres programas como Obsidian o LibreOffice ni ninguna de las demás cosas preinstaladas, puedes eliminarlas muy fácilmente.

Ejecuta _Eliminar > Paquete_ para ver todos los paquetes instalados. Luego puedes seleccionar cualquier paquete que quieras eliminar con tab y empezar a eliminar todo lo seleccionado con return.

Y puedes usar _Eliminar > Aplicación web_ desde el menú de Omarchy para eliminar cualquiera de las aplicaciones web preinstaladas que no quieras.

O ejecuta _Eliminar > Preinstalados_ para barrer con todos los extras preinstalados —aplicaciones web, TUIs y aplicaciones opcionales— de una sola vez. Los atajos de teclado que los lanzaban desaparecen con ellos, así que te queda una pizarra limpia de atajos para llenarla con los tuyos en `~/.config/hypr/bindings.lua`.

---

Para errores y cosas que no funcionan, consulta [la sección de Solución de problemas](45-troubleshooting.md).
