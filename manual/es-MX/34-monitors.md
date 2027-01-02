# Monitores

Casi todo lo relacionado con tus pantallas se configura en un solo lugar: el panel de pantalla en la barra superior, que abres haciendo clic en el ícono de pantalla o presionando `Super + Ctrl + D`. Ahí configuras la escala, el brillo, la resolución, la frecuencia de actualización, la rotación y la posición de cada monitor, además del tamaño del texto para todo el escritorio. Este capítulo cubre el panel, las teclas rápidas que lo acompañan y el archivo de configuración para las pocas cosas que el panel no alcanza a cubrir.

![El panel de pantalla con un control deslizante de tamaño de texto, botones de escala de 1x a 4x y un diseño de dos monitores](images/monitors-display-panel.webp)

### Escalado

La escala define qué tan grande se dibuja todo. Omarchy deja que Hyprland elija una escala para cada monitor, así una pantalla de menor densidad no queda forzada a 2x. Si la elección no te convence, por ejemplo en un 4K de 27" o 32", cámbiala:

- Elige una escala en el panel de pantalla (`Super + Ctrl + D`), o
- Recorre las principales (1x, 1.25x, 1.5x, 2x, 3x, 4x) con `Super + /` para subir y `Super + Alt + /` para bajar.

De cualquier forma, el cambio se aplica solo al monitor en el que tienes el foco, así la pantalla de la laptop y una pantalla externa pueden tener cada una su propia escala.

Tus elecciones en el panel se guardan por monitor físico en `~/.local/state/omarchy/monitors/settings`, así se conservan después de reiniciar y acompañan al monitor al puerto o dock al que lo conectes después.

#### Cuando algunas aplicaciones se ven demasiado grandes

Las aplicaciones GTK y X11 comparten una sola escala para todas las pantallas. Omarchy establece `GDK_SCALE` a partir de la escala más baja de los monitores conectados, redondeada a un número entero, incluso antes de que abras el panel de pantalla. En dos pantallas distintas, esas aplicaciones pueden verse un poco chicas en la más densa.

Si la escala automática no es la correcta para tu pantalla, elige una escala en el panel y reinicia las aplicaciones que se vean mal. Si las aplicaciones abiertas desde el lanzador siguen usando la escala anterior, cierra sesión y vuelve a iniciarla. También puedes establecer `GDK_SCALE` con una línea como `hl.env("GDK_SCALE", "1")` en `~/.config/hypr/monitors.lua`. Una escala guardada en el panel para un monitor conectado tiene prioridad.

### Hacer el texto más grande o más chico

El escalado del monitor cambia el tamaño de todo. Si lo único que quieres es un _texto_ más grande o más chico, usa el control deslizante de tamaño de texto en el panel de pantalla, o el comando que hay detrás:

```
omarchy display text size 14
```

Ese comando acepta un tamaño en píxeles entre 9 y 20, y mueve el shell de Omarchy, las aplicaciones GTK y tu terminal al mismo tiempo, así todo el escritorio mantiene su proporción. Ejecútalo sin argumentos para ver en qué punto estás, y `omarchy display text size reset` para volver al valor predeterminado. Foot es el único rezagado: no tiene forma de recargar su configuración, así que las terminales abiertas mantienen su tamaño anterior hasta que abras una nueva.

### Controlar el brillo

El brillo del monitor se controla con las teclas de función dedicadas para subir y bajar el brillo. Mantén presionada `Shift` mientras las presionas para ir al brillo máximo o mínimo. Las teclas controlan la pantalla en la que tienes el foco, así los monitores externos se ajustan de la misma forma que la pantalla de la laptop, ya sea a través de una luz de fondo del kernel que el monitor expone o mediante DDC/CI (el estándar para controlar un monitor a través de su cable).

### Extender y duplicar pantallas de laptop

Cuando conectas una pantalla externa a tu laptop, la pantalla se extiende automáticamente. Puedes cambiar eso para duplicarla en su lugar con _Extend_ | _Mirror_ en el panel de pantalla, _Trigger > Hardware_ en el menú de Omarchy, o `Super + Ctrl + Alt + Delete`. Esto es especialmente útil si esa pantalla externa es un proyector y quieres mostrar algo mientras trabajas.

Cuando estás extendiendo, cerrar la tapa de la laptop apaga automáticamente la pantalla interna, y abrir la tapa la vuelve a encender. También puedes controlarlo manualmente usando _Trigger > Hardware_ en el menú de Omarchy o `Super + Ctrl + Delete`.

Lo que hace cerrar la tapa depende de la energía y las pantallas:

| Situación | Al cerrar la tapa |
| --- | --- |
| Conectada a la corriente, pantalla externa conectada | La laptop se mantiene despierta, incluso si la pantalla externa se desconecta brevemente |
| Conectada a la corriente, sin pantalla externa | La laptop se bloquea, pero no se duerme |
| Con batería | La laptop se suspende como de costumbre |

### Organizar varias pantallas

El panel de pantalla dibuja tus pantallas donde están colocadas: arrastra una contra el lado de otra para moverla ahí, y la disposición se guarda junto con los demás ajustes de cada monitor.

Para todo lo que el panel no cubre, agrega entradas `hl.monitor` a `~/.config/hypr/monitors.lua`. El archivo incluye ejemplos comentados para mantener un monitor apagado, modos que el panel no ofrece, color de 10 bits y frecuencia de actualización variable, y [la documentación de monitores de Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) tiene el resto. También puedes echarle un vistazo a [Hyprmon](https://github.com/erans/hyprmon/), si quieres un TUI que te ayude con la posición de varias pantallas.

Omarchy nunca edita `monitors.lua`, y las elecciones hechas en el panel tienen prioridad sobre cualquier regla para el mismo monitor en ese archivo. Si prefieres configurar tus monitores por completo en ese archivo, agrega `omarchy_monitor_panel_settings = false` a ese archivo, y los cambios del panel durarán solo hasta que Hyprland se recargue.

### Moverse entre pantallas

Las teclas de flecha funcionan entre monitores que comparten un borde en tu disposición. Las pantallas que solo se tocan en una esquina, o que tienen un hueco entre ellas, no son vecinas, así que usa `Ctrl + Alt + Tab` para moverte entre ellas.

| Tecla rápida | Entre monitores |
| --- | --- |
| `Super + Arrow` | Mueve el foco al monitor de ese lado una vez que ya no queda ninguna ventana en esa dirección |
| `Super + Shift + Arrow` | Intercambia con una ventana en el monitor de ese lado |
| `Super + Alt + Arrow` | Mueve la ventana a un grupo en el monitor de ese lado |
| `Super + Shift + Ctrl + Arrow` | Mueve la ventana al monitor de ese lado, al espacio de trabajo que está mostrando |
| `Super + Shift + Alt + Arrow` | Mueve el espacio de trabajo al monitor de ese lado, conservando su número si está libre |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Mueve el foco al monitor siguiente o anterior, sea cual sea la disposición |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Se quedan en el monitor en el que estás |

### Espacios de trabajo en cada monitor

Cada monitor tiene sus propios espacios de trabajo del 1 al 10, así que `Super + 1` siempre significa el primer espacio de trabajo del monitor en el que estás.

Solo necesitas el resto de esto si escribes [reglas de espacios de trabajo](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) de Hyprland o reglas de ventanas para un monitor específico. Tras bambalinas, Hyprland sigue numerando los espacios de trabajo entre todos los monitores: tu pantalla de laptop (o primer monitor) recibe 1–10, el siguiente monitor 11–20, y así sucesivamente, y cada monitor conserva su bloque cada vez que lo conectas. Usa esos números en tus reglas, así el espacio de trabajo 12 es el segundo espacio de trabajo de tu segundo monitor. `~/.local/state/omarchy/monitors/workspaces` muestra qué bloque tiene cada monitor.

### Pantallas Apple

Si usas una pantalla Apple, las teclas normales de brillo del teclado también funcionan automáticamente cuando tienes el foco en ella. Esto se hace a través de la luz de fondo del kernel cuando la pantalla expone una, y a través del comando `asdcontrol` en caso contrario.

En máquinas Intel, conéctate a pantallas Apple usando un cable Thunderbolt normal. En otras máquinas sin Thunderbolt, normalmente tendrás que usar un [cable DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) para que funcione. Ese cable también es lo que hace que las bocinas y la cámara web de una Studio Display funcionen de forma confiable.

Si usas una pantalla Apple 6K XDR, es posible que veas una pantalla fantasma en tu listado de `hyprctl monitors`. Puedes desactivarla con algo como `hl.monitor({ output = "DP-2", disabled = true })` en `~/.config/hypr/monitors.lua`.

### Qué monitor comprar

Omarchy está en su mejor momento con una pantalla clase retina compatible con 2x. Esto es lo que necesitas para obtener esas fuentes de programador bonitas y nítidas, y es para lo que están optimizadas casi todas las laptops premium nuevas con pantallas de alta resolución. En una computadora de escritorio, eso significa un [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) de 27" 5K, o un [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) de 32" 6K.
