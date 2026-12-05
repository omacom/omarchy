# Monitores

Omarchy está en su mejor momento en una pantalla clase retina con capacidad 2x. Esto es lo que necesitas para obtener esas fuentes de programador bonitas y nítidas. Es para lo que están optimizadas casi todas las laptops premium nuevas con pantallas de alta resolución. Es lo que querrías usar en una de 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) o de 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).

Omarchy deja que Hyprland elija una escala para cada monitor, así que una pantalla de menor densidad no se ve forzada a 2x. Si la elección no es de tu agrado, digamos en una 4K de 27" o 32", elige una escala fraccionaria desde el panel de pantalla en la barra superior (`Super + Ctrl + D`), o establece el valor predeterminado para todos los monitores abriendo `~/.config/hypr/monitors.lua` y cambiando a la recomendación para esa combinación:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

Las aplicaciones GTK y X11 son la excepción: al principio se dibujan para una pantalla 2x hasta que eliges una escala en el panel de pantalla. Si usas una pantalla de 1080p o 1440p y salen demasiado grandes, elige 1x en el panel, o configúralo tú mismo:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

Los cambios a `GDK_SCALE` se aplican a las aplicaciones iniciadas después del cambio (y GTK solo acepta números enteros, así que mantenlo en el entero más cercano a la escala de tu monitor). Así que asegúrate de cerrar las ventanas demasiado grandes que tengas después del cambio (¡o cierra todas las ventanas con `Ctrl + Alt + Del`!).

También puedes recorrer rápidamente las principales proporciones de escalado del monitor (1x, 1.25x, 1.6x, 2x, 3x, 4x) usando `Super + /` para subir y `Super + Alt + /` para bajar, o elige una desde el panel de pantalla en la barra superior. Estas solo cambian el monitor en el que tienes el foco, así que la pantalla de una laptop y una pantalla externa pueden tener cada una su propia escala. El panel también establece el brillo, la resolución, la tasa de refresco y la rotación de cada monitor, y tiene el control deslizante de tamaño de texto que se describe más abajo. Tus elecciones se guardan para ese monitor físico en `~/.local/state/omarchy/monitors/settings`, así que persisten después de reiniciar y siguen al monitor a cualquier puerto o dock al que lo conectes después. Tienen prioridad sobre cualquier regla para el mismo monitor en `~/.config/hypr/monitors.lua`, que Omarchy nunca edita. Si prefieres configurar tus monitores por completo en ese archivo, agrega `omarchy_monitor_panel_settings = false` a ese archivo, y los cambios del panel durarán solo hasta que Hyprland se recargue. Como `GDK_SCALE` es un solo valor para todas las pantallas, una escala elegida lo establece a partir del monitor con la escala más baja, así que las aplicaciones X11 salen un poco pequeñas en la pantalla más densa en lugar de demasiado grandes en la otra.

### Hacer el texto más grande o más pequeño

El escalado del monitor cambia el tamaño de todo. Si lo único que quieres es _texto_ más grande o más pequeño, hay un solo control para eso:

```
omarchy display text size 14
```

Eso acepta un tamaño en píxeles entre 9 y 20, y mueve juntos el shell de Omarchy, las aplicaciones GTK y tu terminal, para que todo el escritorio se mantenga en proporción. Ejecútalo sin ningún argumento para ver dónde estás, y `omarchy display text size reset` para volver al valor predeterminado. Foot es el único rezagado: no tiene forma de recargar su configuración, así que las terminales en ejecución mantienen su tamaño anterior hasta que abres una nueva.

### Extender y duplicar pantallas de laptop

Cuando conectas una pantalla externa a tu laptop, la pantalla se extiende automáticamente. Pero puedes cambiar eso para duplicarla en su lugar con _Extender_ | _Duplicar_ en el panel de pantalla en la barra superior, _Trigger > Hardware_ en el menú de Omarchy, o `Super + Ctrl + Alt + Delete`. Esto es especialmente útil si esa pantalla externa es un proyector y quieres mostrar algo mientras trabajas.

Cuando estás extendiendo, cerrar la tapa de la laptop apagará automáticamente la pantalla interna. Abrir la tapa la volverá a encender. También puedes controlar esto manualmente usando _Trigger > Hardware_ en el menú de Omarchy o `Super + Ctrl + Delete`.

Mientras la laptop está conectada a la corriente, cerrar la tapa nunca la pone a dormir, así que una laptop en un dock se mantiene despierta incluso si la pantalla externa se desconecta brevemente. Sin ninguna pantalla externa conectada, cerrar la tapa estando conectada a la corriente solo la bloquea. Con batería, cerrar la tapa la suspende como de costumbre.

### Organizar varias pantallas

Hyprland funciona muy bien con varias pantallas. El panel de pantalla en la barra superior las dibuja donde están ubicadas: arrastra una contra el lado de otra para moverla ahí, y la disposición se guarda junto con los demás ajustes de cada monitor. Para cualquier cosa que el panel no cubra, lee más sobre cómo acomodarlas en [la documentación de monitores de Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/). En Omarchy, estas van en `~/.config/hypr/monitors.lua` como entradas `hl.monitor` — el archivo viene con ejemplos comentados para mantener un monitor apagado, modos que el panel no ofrece, color de 10 bits y tasa de refresco variable.

Cada monitor tiene sus propios espacios de trabajo del 1 al 10, así que `Super + 1` siempre significa el primer espacio de trabajo del monitor en el que estás. Detrás de escena, Hyprland sigue numerando los espacios de trabajo entre todos los monitores: tu pantalla de laptop (o primer monitor) recibe 1–10, el siguiente monitor 11–20, y así sucesivamente, y cada monitor conserva su bloque cada vez que lo conectas. Usa esos números si escribes [reglas de espacios de trabajo](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) o reglas de ventana para un monitor específico, para que el espacio de trabajo 12 sea el segundo espacio de trabajo de tu segundo monitor. `~/.local/state/omarchy/monitors/workspaces` enumera qué bloque tiene cada monitor.

Las teclas de flecha funcionan entre monitores que comparten un borde en tu disposición. Las pantallas que solo se tocan en una esquina, o que tienen un espacio entre ellas, no son vecinas, así que usa `Ctrl + Alt + Tab` para moverte entre ellas.

| Atajo de teclado | Entre monitores |
| --- | --- |
| `Super + Arrow` | Mueve el foco al monitor de ese lado una vez que ya no queda ninguna ventana en esa dirección |
| `Super + Shift + Arrow` | Intercambia con una ventana en el monitor de ese lado |
| `Super + Alt + Arrow` | Mueve la ventana a un grupo en el monitor de ese lado |
| `Super + Shift + Ctrl + Arrow` | Mueve la ventana al monitor de ese lado, al espacio de trabajo que está mostrando |
| `Super + Shift + Alt + Arrow` | Mueve el espacio de trabajo al monitor de ese lado, conservando su número si está libre |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Mueve el foco al monitor siguiente o anterior, sea cual sea la disposición |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Permanecen en el monitor en el que estás |

También puedes echar un vistazo a [Hyprmon](https://github.com/erans/hyprmon/), si quieres una TUI que te ayude con el posicionamiento de varias pantallas.

### Controlar el brillo

El brillo del monitor se controla con las teclas de función dedicadas para subir/bajar el brillo. Si mantienes presionada Shift mientras presionas estas, irás al brillo máximo o mínimo. Las teclas controlan la pantalla en la que tienes el foco, así que los monitores externos que hablan DDC/CI se ajustan de la misma forma que la pantalla de la laptop.

### Pantallas Apple

Si usas una pantalla Apple, las teclas normales de brillo del teclado también funcionarán automáticamente si tienes el foco en la pantalla Apple. Esto se hace mediante el comando `asdcontrol`.

Ten en cuenta que si usas una pantalla Apple 6K XDR, es posible que veas una pantalla fantasma en tu listado de `hyprctl monitors`. Puedes apagarla con algo como `hl.monitor({ output = "DP-2", disabled = true })` en `~/.config/hypr/monitors.lua`.

En máquinas Intel, deberías conectar las pantallas Apple usando un cable Thunderbolt normal. En otras máquinas sin Thunderbolt, normalmente tendrás que usar un [cable DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) para que funcione.
