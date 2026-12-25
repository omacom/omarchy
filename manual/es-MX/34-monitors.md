# Monitores

Casi todo lo relacionado con tus pantallas se configura en un solo lugar: el panel de pantalla en la barra superior, que abres haciendo clic en el ícono de pantalla o presionando `Super + Ctrl + D`. Ahí configuras la escala, el brillo, la resolución, la frecuencia de actualización, la rotación y la posición de cada monitor, además del tamaño del texto para todo el escritorio. Este capítulo cubre el panel, las teclas de acceso rápido que lo acompañan y el archivo de configuración para las pocas cosas que el panel no alcanza a cubrir.

![El panel de pantalla con un control deslizante de tamaño de texto, botones de escala de 1x a 4x y un diseño de dos monitores](images/monitors-display-panel.webp)

### Escala

La escala es qué tan grande se dibuja todo. Omarchy deja que Hyprland elija una escala para cada monitor, así una pantalla de menor densidad no se ve forzada a 2x. Si la elección no es de tu gusto, digamos en un 4K de 27" o 32", cámbiala:

- Elige una escala en el panel de pantalla (`Super + Ctrl + D`), o
- Recorre las principales (1x, 1.25x, 1.5x, 2x, 3x, 4x) con `Super + /` para subir y `Super + Alt + /` para bajar.

De cualquier forma, el cambio se aplica solo al monitor en el que estás enfocado, así la pantalla de una laptop y una pantalla externa pueden tener cada una su propia escala.

Tus elecciones en el panel se guardan por monitor físico en `~/.local/state/omarchy/monitors/settings`, así persisten después de un reinicio y siguen al monitor al puerto o dock al que lo conectes después.

#### Cuando algunas apps salen demasiado grandes

Las apps GTK y X11 son la excepción a la escala por monitor. Comparten una sola escala para todas las pantallas, definida por una variable de entorno llamada `GDK_SCALE`, y al principio se dibujan para una pantalla 2x hasta que eliges una escala en el panel de pantalla. Así que en una pantalla de 1080p o 1440p pueden salir demasiado grandes.

La solución es elegir 1x para ese monitor en el panel, y luego cerrar y volver a abrir las apps que están demasiado grandes, ya que el cambio solo llega a las aplicaciones que se inician después. (¡Puedes cerrar todas las ventanas a la vez con `Ctrl + Alt + Del`!)

Una vez que elegiste una escala, `GDK_SCALE` sigue al monitor con la escala más baja, así que con dos pantallas diferentes, estas apps salen un poco pequeñas en la más densa en lugar de demasiado grandes en la otra.

### Hacer el texto más grande o más chico

La escala del monitor cambia el tamaño de todo. Si lo único que quieres es _texto_ más grande o más chico, usa el control deslizante de tamaño de texto en el panel de pantalla, o el comando que hay detrás:

```
omarchy display text size 14
```

Eso toma un tamaño en píxeles entre 9 y 20, y mueve la shell de Omarchy, las aplicaciones GTK y tu terminal al mismo tiempo, así todo el escritorio se mantiene en proporción. Ejecútalo sin ningún argumento para ver en qué punto estás, y `omarchy display text size reset` para volver al valor predeterminado. Foot es el único rezagado: no tiene forma de recargar su configuración, así que las terminales en ejecución conservan su tamaño anterior hasta que abras una nueva.

### Controlar el brillo

El brillo del monitor se controla con las teclas de función dedicadas para subir/bajar el brillo. Mantén presionado `Shift` mientras las presionas para ir al brillo máximo o mínimo. Las teclas controlan la pantalla en la que estás enfocado, así que los monitores externos se ajustan de la misma forma que la pantalla de la laptop, ya sea a través de una retroiluminación del kernel que el monitor expone o mediante DDC/CI (el estándar para controlar un monitor a través de su cable).

### Extender y duplicar pantallas de laptop

Cuando conectas una pantalla externa a tu laptop, la pantalla se extiende automáticamente. Puedes cambiar eso a duplicación en su lugar con _Extend_ | _Mirror_ en el panel de pantalla, _Trigger > Hardware_ en el menú de Omarchy, o `Super + Ctrl + Alt + Delete`. Esto es especialmente útil si esa pantalla externa es un proyector, y quieres mostrar algo mientras trabajas.

Cuando estás extendiendo, cerrar la tapa de la laptop apaga automáticamente la pantalla interna, y abrir la tapa la vuelve a encender. También puedes controlar esto manualmente usando _Trigger > Hardware_ en el menú de Omarchy o `Super + Ctrl + Delete`.

Lo que hace cerrar la tapa depende de la energía y las pantallas:

| Situación | Al cerrar la tapa |
| --- | --- |
| Conectada a la corriente, con pantalla externa conectada | La laptop se mantiene despierta, incluso si la pantalla externa se desconecta brevemente |
| Conectada a la corriente, sin pantalla externa | La laptop se bloquea, pero no se suspende |
| Con batería | La laptop se suspende como de costumbre |

### Organizar varias pantallas

El panel de pantalla dibuja tus pantallas donde están colocadas: arrastra una contra el costado de otra para moverla ahí, y la disposición se guarda junto con los demás ajustes de cada monitor.

Para cualquier cosa que el panel no cubra, agrega entradas `hl.monitor` a `~/.config/hypr/monitors.lua`. El archivo viene con ejemplos comentados para mantener un monitor apagado, modos que el panel no ofrece, color de 10 bits y frecuencia de actualización variable, y [la documentación de monitores de Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) tiene el resto. También puedes echarle un vistazo a [Hyprmon](https://github.com/erans/hyprmon/), si quieres una TUI que te ayude con la posición de varias pantallas.

Omarchy nunca edita `monitors.lua`, y las elecciones hechas en el panel tienen prioridad sobre cualquier regla para el mismo monitor en ese archivo. Si prefieres configurar tus monitores por completo en ese archivo, agrégale `omarchy_monitor_panel_settings = false`, y los cambios del panel durarán solo hasta que Hyprland se recargue.

### Moverse entre pantallas

Las teclas de flecha funcionan entre monitores que comparten un borde en tu diseño. Las pantallas que solo se tocan en una esquina, o que tienen un espacio entre ellas, no son vecinas, así que usa `Ctrl + Alt + Tab` para pasar de una a otra.

| Tecla de acceso rápido | Entre monitores |
| --- | --- |
| `Super + Arrow` | Mueve el foco al monitor de ese lado una vez que ya no queda ninguna ventana en esa dirección |
| `Super + Shift + Arrow` | Intercambia con una ventana en el monitor de ese lado |
| `Super + Alt + Arrow` | Mueve la ventana a un grupo en el monitor de ese lado |
| `Super + Shift + Ctrl + Arrow` | Mueve la ventana al monitor de ese lado, al área de trabajo que está mostrando |
| `Super + Shift + Alt + Arrow` | Mueve el área de trabajo al monitor de ese lado, conservando su número si está libre |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Mueve el foco al monitor siguiente o anterior, sin importar el diseño |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Se quedan en el monitor en el que estás |

### Áreas de trabajo en cada monitor

Cada monitor tiene sus propias áreas de trabajo 1 a 10, así que `Super + 1` siempre significa la primera área de trabajo del monitor en el que estás.

Solo necesitas el resto de esto si escribes [reglas de áreas de trabajo](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) de Hyprland o reglas de ventanas para un monitor específico. Tras bambalinas, Hyprland sigue numerando las áreas de trabajo entre todos los monitores: tu pantalla de laptop (o primer monitor) recibe 1–10, el siguiente monitor 11–20, y así sucesivamente, y cada monitor conserva su bloque cada vez que lo conectas. Usa esos números en tus reglas, así el área de trabajo 12 es la segunda área de trabajo de tu segundo monitor. `~/.local/state/omarchy/monitors/workspaces` enumera qué bloque tiene cada monitor.

### Pantallas Apple

Si estás usando una pantalla Apple, las teclas normales de brillo del teclado también funcionan automáticamente cuando estás enfocado en ella. Esto se hace a través de la retroiluminación del kernel cuando la pantalla expone una, y a través del comando `asdcontrol` en caso contrario.

En máquinas Intel, conéctate a pantallas Apple usando un cable Thunderbolt normal. En otras máquinas sin Thunderbolt, por lo general tendrás que usar un [cable DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) para que funcione. Ese cable también es lo que hace que las bocinas y la webcam de una Studio Display funcionen de forma confiable.

Si estás usando una pantalla Apple 6K XDR, es posible que veas una pantalla fantasma en tu listado de `hyprctl monitors`. Puedes desactivar esto con algo como `hl.monitor({ output = "DP-2", disabled = true })` en `~/.config/hypr/monitors.lua`.

### Qué monitor comprar

Omarchy está en su mejor momento en una pantalla clase retina con capacidad 2x. Esto es lo que necesitas para obtener esas fuentes de programador bonitas y nítidas, y es para lo que están optimizadas casi todas las laptops premium nuevas con pantallas de alta resolución. En el escritorio, eso significa un 5K de 27" [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) o un 6K de 32" [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
