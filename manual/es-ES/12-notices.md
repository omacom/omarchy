# Notificaciones y avisos

Las notificaciones de las apps y del propio Omarchy llegan a la esquina superior derecha de la pantalla enfocada. Los avisos son notificaciones que pides con un atajo de teclado: la fecha y la hora, el estado de la batería y el clima actual.

## Notificaciones

Las notificaciones de la misma app o sitio se apilan en un mazo, para que un canal de Slack muy activo no saque de la pantalla el error de tu compilación. Pasa el cursor sobre un mazo para desplegarlo en abanico; nada nuevo se desliza bajo tu puntero mientras estás leyendo. Haz clic en una tarjeta para saltar al lugar del que vino. Haz clic derecho, clic central o pulsa la ✕ para descartarla.

Las tarjetas ofrecen lo que trae cada notificación: _Copiar código_ para los códigos de verificación (que se mantienen fuera del [historial del portapapeles](11-unified-clipboard-history.md) y se borran después de un minuto), además de los botones que proporcione la app. Los enlaces en el texto de una notificación se abren al hacer clic en ellos.

### Atajos de teclado para notificaciones

| Atajo | Función |
| --- | --- |
| `Super + ,` | Descarta la notificación más reciente, o abre aquello a lo que apunta cuando ofrece esa opción |
| `Super + Alt + ,` | Descarta solo la última |
| `Super + Shift + ,` | Descarta todas |
| `Super + Shift + Alt + ,` | Abre el historial |
| `Super + Ctrl + ,` | Controla las notificaciones con el teclado |
| `Super + Ctrl + Alt + ,` | Silencia las notificaciones, o deja de silenciarlas |

`Super + Ctrl + ,` te permite usar las notificaciones sin el ratón. La notificación más reciente queda seleccionada y sus botones numerados: pulsa un número para usar uno, `Return` para hacer clic en la notificación, `↑` y `↓` para moverte entre notificaciones, `Delete` para descartar una y `Esc` para devolver el control al teclado. También se suelta por sí solo después de unos segundos sin actividad.

### Silenciar notificaciones

`Super + Ctrl + Alt + ,` silencia las notificaciones (no molestar). Mientras está activado no aparece nada, y el indicador de la campana tachada permanece en la barra superior para recordarte por qué el escritorio se ha quedado en silencio. También está en _Activar > Alternar_ en el menú de Omarchy, junto con los demás [interruptores](16-toggles-idle-screensaver.md).

Tres tipos de mensajes sí logran pasar: las confirmaciones del propio Omarchy por algo que acabas de hacer ("Tema cambiado", "Captura de pantalla guardada"), las alertas críticas enviadas desde la línea de comandos y los códigos de verificación. Las apps de chat que marcan todo como crítico para abrirse paso a la fuerza frente a ti no cuentan.

Las notificaciones se retienen de la misma manera mientras una ventana está en pantalla completa en esa pantalla, para que un juego o un vídeo no se interrumpa.

Pero nada se pierde. Vuelve a poner las últimas en pantalla, retenidas o no, con `Super + Shift + Alt + ,`. El historial se conserva durante un día.

## Avisos por atajo de teclado

### Fecha y hora

`Super + Ctrl + Alt + T`

![Un aviso que muestra el día, la hora, la fecha y el número de semana](images/notice-datetime.webp)

### Tiempo

`Super + Ctrl + Alt + W`

![Un aviso del clima con la temperatura actual, el viento, la humedad y un pronóstico de tres días](images/notice-weather.webp)

La ubicación se detecta a partir de tu dirección IP, que por lo general es lo bastante cercana, pero no siempre. Puedes precisarla con `omarchy weather location --set Malibu`, o afinarla del todo añadiendo coordenadas: `omarchy weather location --set Malibu 34.0259,-118.7798`. Ejecuta `omarchy weather location` por sí solo para ver dónde cree que estás, y `--clear` para volver a la detección automática.

Las unidades (°C o °F) siguen el país del lugar fijado cuando hay uno guardado, y elegir una sugerencia de búsqueda guarda su país por ti. Desde la terminal, pasa un código de país de dos letras: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` mantiene Melbourne en °C incluso cuando el idioma de tu sistema es inglés de Estados Unidos. Sin un país guardado, las unidades siguen el país que informa el servicio meteorológico, y luego el idioma y los formatos de tu sistema.

### Batería

`Super + Ctrl + Alt + B`

![Un aviso que muestra el porcentaje de batería, el tiempo para la carga completa y el consumo de energía](images/notice-battery.webp)
